# Removing Windows Search

This repo contains two scripts to remove and return windows search UI through the registry. 

It does not remove windows indexing. 

## Benefits of Removing

Windows Search UI uses webview2. Even with web searching disabled, windows search constantly keeps about 7 webview process in memory, taking about 200 mb. Removing windows search stops these processes in memory. Note: you might need to kill the processes on inital script run.


## Bypass

Bypassing policy might needed as running this in powershell might trigger security blocks

```powershell

powershell.exe -ExecutionPolicy Bypass -File .\Enable-WindowsSearchUI.ps1
powershell.exe -ExecutionPolicy Bypass -File .\Disable-WindowsSearchUI.ps1

```

## PowerShell profile functions

`src\pwsh.profile.txt` contains copy-pasteable functions for `$PROFILE`:

Open `$PROFILE`, then copy and paste the contents of
`src\pwsh.profile.txt` into it. To open the profile in Notepad:

```powershell
notepad $PROFILE
```

After restarting PowerShell, use:

```powershell
Disable-WindowsSearchUI
Enable-WindowsSearchUI
```

The functions request administrator privileges automatically and refresh computer
Group Policy. They do not stop Windows Search indexing or terminate Search/WebView2
processes.
