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
