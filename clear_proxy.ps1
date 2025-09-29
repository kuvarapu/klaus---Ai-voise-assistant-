# Script to permanently clear proxy settings
# This script clears proxy environment variables and ensures they don't interfere with applications

Write-Host "Clearing proxy settings..." -ForegroundColor Green

# Clear current session proxy environment variables
$env:HTTP_PROXY = $null
$env:HTTPS_PROXY = $null
$env:NO_PROXY = $null
$env:http_proxy = $null
$env:https_proxy = $null
$env:no_proxy = $null

# Check if proxy is enabled in registry
$proxySettings = Get-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Internet Settings" -ErrorAction SilentlyContinue
if ($proxySettings.ProxyEnable -eq 1) {
    Write-Host "Disabling system proxy settings in registry..." -ForegroundColor Yellow
    Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Internet Settings" -Name ProxyEnable -Value 0
    Write-Host "System proxy disabled." -ForegroundColor Green
} else {
    Write-Host "System proxy is already disabled." -ForegroundColor Green
}

# Remove any proxy server settings if they exist
if ($proxySettings.ProxyServer) {
    Write-Host "Clearing proxy server settings..." -ForegroundColor Yellow
    Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Internet Settings" -Name ProxyServer -Value ""
    Write-Host "Proxy server settings cleared." -ForegroundColor Green
}

# Create a permanent environment variable script that will run at startup
$startupPath = "$env:APPDATA\Microsoft\Windows\Start Menu\Programs\Startup\clear_proxy_env.bat"
$batContent = @"
@echo off
setx HTTP_PROXY ""
setx HTTPS_PROXY ""
setx NO_PROXY ""
"@

Write-Host "Creating startup script to permanently clear proxy environment variables..." -ForegroundColor Yellow
$batContent | Out-File -FilePath $startupPath -Encoding ASCII -Force
Write-Host "Startup script created at: $startupPath" -ForegroundColor Green

# Also clear the system-wide environment variables
Write-Host "Clearing system-wide proxy environment variables..." -ForegroundColor Yellow
[System.Environment]::SetEnvironmentVariable("HTTP_PROXY", $null, [System.EnvironmentVariableTarget]::User)
[System.Environment]::SetEnvironmentVariable("HTTPS_PROXY", $null, [System.EnvironmentVariableTarget]::User)
[System.Environment]::SetEnvironmentVariable("NO_PROXY", $null, [System.EnvironmentVariableTarget]::User)
[System.Environment]::SetEnvironmentVariable("http_proxy", $null, [System.EnvironmentVariableTarget]::User)
[System.Environment]::SetEnvironmentVariable("https_proxy", $null, [System.EnvironmentVariableTarget]::User)
[System.Environment]::SetEnvironmentVariable("no_proxy", $null, [System.EnvironmentVariableTarget]::User)
Write-Host "System-wide proxy environment variables cleared." -ForegroundColor Green

Write-Host "All proxy settings have been cleared successfully!" -ForegroundColor Green
Write-Host "The settings will persist across system restarts." -ForegroundColor Green