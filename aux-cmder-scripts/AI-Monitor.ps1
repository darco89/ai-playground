# ============================================================
# 1. Initialize Cmder PowerShell environment
# ============================================================

$cmderProfile = Join-Path $env:ConEmuDir '..\profile.ps1'
if (Test-Path -LiteralPath $cmderProfile) {
    Import-Module -Name $cmderProfile
}

# ============================================================
# 2. Launch Ubuntu monitoring script
# ============================================================

#$scriptDir = '/mnt/k/Arco/Dev/Projects/ai_models/aux-scripts/llama-monitor.sh'
#$monitorCommand = "source $aliasMonitorLlama "
$aliasMonitorLlama = 'llama-monitor'

wsl.exe --distribution Ubuntu --cd /home/kaputzz --exec bash -lic $aliasMonitorLlama