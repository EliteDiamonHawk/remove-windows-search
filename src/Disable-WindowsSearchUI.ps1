# Disable-WindowsSearchUI.ps1
# Disables the Windows Search UI via the DisableSearch policy.
# Windows Search indexing (WSearch/SearchIndexer.exe) is not disabled.

$ErrorActionPreference = "Stop"

# Relaunch as Administrator if needed.
$principal = New-Object Security.Principal.WindowsPrincipal(
    [Security.Principal.WindowsIdentity]::GetCurrent()
)

if (-not $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Host "Requesting administrator privileges..."
    Start-Process powershell.exe `
        -Verb RunAs `
        -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`""
    exit
}

$registryPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Windows Search"
$valueName = "DisableSearch"

if (-not (Test-Path $registryPath)) {
    New-Item -Path $registryPath -Force | Out-Null
}

New-ItemProperty `
    -Path $registryPath `
    -Name $valueName `
    -PropertyType DWord `
    -Value 1 `
    -Force | Out-Null

Write-Host "Windows Search UI policy disabled." -ForegroundColor Green
Write-Host "Windows Search indexing remains enabled."

Write-Host "Refreshing Computer Group Policy..."
gpupdate.exe /target:computer /force

Write-Host ""
Write-Host "A sign-out or reboot may be required before the Search UI fully disappears."
