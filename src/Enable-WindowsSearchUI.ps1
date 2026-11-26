# Enable-WindowsSearchUI.ps1
# Restores the Windows Search UI to its default/unconfigured policy state.
# This removes the DisableSearch policy value rather than setting it to 0.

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

if (Test-Path $registryPath) {
    $value = Get-ItemProperty `
        -Path $registryPath `
        -Name $valueName `
        -ErrorAction SilentlyContinue

    if ($null -ne $value) {
        Remove-ItemProperty `
            -Path $registryPath `
            -Name $valueName `
            -Force

        Write-Host "DisableSearch policy removed." -ForegroundColor Green
    }
    else {
        Write-Host "DisableSearch policy is already absent."
    }
}
else {
    Write-Host "Windows Search policy key does not exist; Search UI is already unconfigured."
}

Write-Host "Refreshing Computer Group Policy..."
gpupdate.exe /target:computer /force

Write-Host ""
Write-Host "A sign-out or reboot may be required before the Search UI returns."
