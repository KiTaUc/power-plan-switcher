$source=Get-Content "$PSScriptRoot\..\src\power-plan-switcher.ps1" -Raw
if($source.Length -lt 250){throw 'Сценарий слишком короткий.'}
if($source -notmatch 'param'){throw 'Не найдены параметры сценария.'}
if($source -notmatch 'Write-Host'){throw 'Не найден вывод для пользователя.'}
Write-Host 'Статическая проверка пройдена.'
