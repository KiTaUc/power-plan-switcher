param([string]$SchemeGuid,[switch]$Apply)
$plans=powercfg /L; if(-not $SchemeGuid){ Write-Host 'Доступные планы:'; $plans; exit }
if($plans -notmatch [regex]::Escape($SchemeGuid)){ throw "GUID не найден среди доступных планов: $SchemeGuid" }
Write-Host "Предпросмотр переключения на $SchemeGuid"; if(-not $Apply){ Write-Host 'Добавьте -Apply для активации.'; exit }
$before=(powercfg /GETACTIVESCHEME); $log="$env:USERPROFILE\PowerPlanSwitcher.log"; "$(Get-Date -Format o) BEFORE: $before"|Add-Content $log; powercfg /SETACTIVE $SchemeGuid; "$(Get-Date -Format o) AFTER: $(powercfg /GETACTIVESCHEME)"|Add-Content $log; Write-Host "План активирован. Журнал: $log"
