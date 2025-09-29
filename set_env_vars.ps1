# Script to set up proper environment variables for the LiveKit Klaus project
# This ensures that the application has all the necessary environment variables without relying on .env file

Write-Host "Setting up environment variables for LiveKit Klaus project..." -ForegroundColor Green

# Read variables from .env file
$envFile = Join-Path $PSScriptRoot ".env"
if (Test-Path $envFile) {
    Write-Host "Reading variables from .env file..." -ForegroundColor Yellow
    $envContent = Get-Content $envFile
    
    foreach ($line in $envContent) {
        if ($line -match '^\s*([^#][^=]+)=(.*)$') {
            $key = $matches[1].Trim()
            $value = $matches[2].Trim()
            
            # Set for current session
            Set-Item -Path "env:$key" -Value $value
            
            # Set permanently for user
            [System.Environment]::SetEnvironmentVariable($key, $value, [System.EnvironmentVariableTarget]::User)
            
            Write-Host "Set environment variable: $key" -ForegroundColor Green
        }
    }
} else {
    Write-Host "Warning: .env file not found at $envFile" -ForegroundColor Red
    Write-Host "Please create a .env file with your configuration variables." -ForegroundColor Red
    exit 1
}

# Ensure no proxy settings are interfering
Write-Host "Ensuring no proxy settings are interfering..." -ForegroundColor Yellow
$env:HTTP_PROXY = $null
$env:HTTPS_PROXY = $null
$env:NO_PROXY = $null
[System.Environment]::SetEnvironmentVariable("HTTP_PROXY", $null, [System.EnvironmentVariableTarget]::User)
[System.Environment]::SetEnvironmentVariable("HTTPS_PROXY", $null, [System.EnvironmentVariableTarget]::User)
[System.Environment]::SetEnvironmentVariable("NO_PROXY", $null, [System.EnvironmentVariableTarget]::User)

Write-Host "Environment variables have been set up successfully!" -ForegroundColor Green
Write-Host "The settings will persist across PowerShell sessions." -ForegroundColor Green

# Display current environment variables for the project
Write-Host "`nCurrent environment variables for the project:" -ForegroundColor Cyan
Get-ChildItem env: | Where-Object { 
    $_.Name -eq "LIVEKIT_URL" -or 
    $_.Name -eq "LIVEKIT_API_KEY" -or 
    $_.Name -eq "LIVEKIT_API_SECRET" -or 
    $_.Name -eq "GOOGLE_API_KEY" -or
    $_.Name -eq "OPENAI_API_KEY" -or
    $_.Name -eq "GMAIL_USER" -or
    $_.Name -eq "GMAIL_APP_PASSWORD"
} | Format-Table -AutoSize