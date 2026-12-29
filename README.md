# Helix settings

Personal Helix configuration: the `vs2022_dark` theme, editor settings, and language definitions.

## Install

Install [Helix](https://helix-editor.com/) and PowerShell, clone this repository, and run from its directory:

```powershell
.\install.ps1
```

On Windows, the script installs to `%APPDATA%\helix`. On Linux and macOS with PowerShell, it installs to `$XDG_CONFIG_HOME/helix` if set, otherwise `~/.config/helix`. Run it again after pulling updates. Existing files that differ are backed up under `.backup-<id>` in the target directory; matching files are left alone. Other Helix files are untouched.

To install into a different directory:

```powershell
.\install.ps1 -TargetDirectory 'C:\path\to\helix'
```

The theme inherits Helix's built-in `dark_plus` theme; a current Helix installation is required. Language-server tools are not included.
