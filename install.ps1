param(
    [string]$TargetDirectory
)

$ErrorActionPreference = 'Stop'

if (-not $TargetDirectory) {
    if ($env:OS -eq 'Windows_NT') {
        $TargetDirectory = Join-Path $env:APPDATA 'helix'
    } elseif ($env:XDG_CONFIG_HOME) {
        $TargetDirectory = Join-Path $env:XDG_CONFIG_HOME 'helix'
    } else {
        $TargetDirectory = Join-Path (Join-Path $HOME '.config') 'helix'
    }
}

$files = @('config.toml', 'languages.toml', 'themes/vs2022_dark.toml')
$backupDirectory = $null

foreach ($file in $files) {
    $source = Join-Path $PSScriptRoot $file
    if (-not (Test-Path -LiteralPath $source -PathType Leaf)) {
        throw "Missing package file: $source"
    }
}

foreach ($file in $files) {
    $source = Join-Path $PSScriptRoot $file
    $destination = Join-Path $TargetDirectory $file
    if (Test-Path -LiteralPath $destination -PathType Leaf) {
        if ((Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash -eq
            (Get-FileHash -LiteralPath $destination -Algorithm SHA256).Hash) {
            continue
        }

        if (-not $backupDirectory) {
            $backupDirectory = Join-Path $TargetDirectory ('.backup-' + [guid]::NewGuid().ToString('N'))
        }
        $backup = Join-Path $backupDirectory $file
        New-Item -ItemType Directory -Path (Split-Path -Parent $backup) -Force | Out-Null
        Copy-Item -LiteralPath $destination -Destination $backup
    }

    New-Item -ItemType Directory -Path (Split-Path -Parent $destination) -Force | Out-Null
    Copy-Item -LiteralPath $source -Destination $destination
}

Write-Host "Helix settings installed in $TargetDirectory"
if ($backupDirectory) {
    Write-Host "Previous settings saved in $backupDirectory"
}
