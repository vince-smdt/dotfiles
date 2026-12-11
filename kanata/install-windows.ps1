$action    = New-ScheduledTaskAction -Execute "conhost.exe" -Argument "--headless `"$env:USERPROFILE\.cargo\bin\kanata.exe`" -c `"$env:USERPROFILE\.config\kanata\kanata.kbd`""
$trigger   = New-ScheduledTaskTrigger -AtLogOn -User "$env:USERDOMAIN\$env:USERNAME"
$principal = New-ScheduledTaskPrincipal -UserId "$env:USERDOMAIN\$env:USERNAME" -RunLevel Highest -LogonType Interactive
$settings  = New-ScheduledTaskSettingsSet -ExecutionTimeLimit 0 -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries
Register-ScheduledTask -TaskName "kanata" -Action $action -Trigger $trigger -Principal $principal -Settings $settings -Force

Stop-Process -Name kanata -ErrorAction SilentlyContinue
Start-ScheduledTask -TaskName "kanata"
