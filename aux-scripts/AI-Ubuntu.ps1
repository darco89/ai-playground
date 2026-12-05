$cmderProfile = Join-Path $env:ConEmuDir '..\profile.ps1'

if (Test-Path -LiteralPath $cmderProfile) {
    Import-Module -Name $cmderProfile
}

$startupScript = '/mnt/k/Arco/Dev/Projects/ai_models/aux-scripts/ubuntu-startup.sh'
$ubuntuCommand = "source $startupScript"

Write-Host ''
Write-Host 'Hello! Welcome to your Ubuntu console.' -ForegroundColor Cyan
Write-Host ''
Write-Host 'Installed WSL distributions:'
wsl.exe --list --verbose
Write-Host ''
Write-Host ''
Write-Host 'Launching Ubuntu...' -ForegroundColor Green
            & wsl.exe --distribution Ubuntu --cd /home/kaputzz --exec bash -lic $ubuntuCommand