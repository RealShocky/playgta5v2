$ErrorActionPreference = 'Stop'
$action = New-ScheduledTaskAction -Execute 'C:\Python313\python.exe' `
  -Argument '"P:\GTA\repo\serve_local.py" --port 8100 --host 0.0.0.0 --root "P:\GTA\repo\GrandV-assets\mirror\playgta5.com"' `
  -WorkingDirectory 'P:\GTA\repo'
$settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries `
  -StartWhenAvailable -ExecutionTimeLimit ([TimeSpan]::Zero) `
  -RestartInterval ([TimeSpan]::FromMinutes(1)) -RestartCount 999
Register-ScheduledTask -TaskName 'GTA Mirror Server' `
  -Action $action -Trigger (New-ScheduledTaskTrigger -AtStartup) `
  -Settings $settings -User "$env:USERDOMAIN\$env:USERNAME" -RunLevel Limited -Force | Out-Null
Start-ScheduledTask -TaskName 'GTA Mirror Server'
Write-Host 'GTA Mirror Server task registered and started.'