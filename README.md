# Power Plan Switcher

> Показывает и переключает планы электропитания Windows с предпросмотром и журналом изменения.

![Превью Power Plan Switcher](docs/preview.svg)

## Зачем это нужно

Явно переключать режим питания под работу, поездку или производительные задачи.

## Быстрый старт

Откройте PowerShell. По умолчанию утилита только показывает план действия и не меняет систему.

~~~powershell
Set-ExecutionPolicy -Scope Process Bypass
.\src\power-plan-switcher.ps1 [-SchemeGuid GUID] [-Apply]
~~~

Чтобы применить показанное изменение, добавьте параметр `-Apply` только после проверки предпросмотра.

## Безопасность

Утилита работает локально, не отправляет данные в сеть и использует только встроенные механизмы Windows. Если сценарий меняет настройки, он создаёт локальную резервную копию либо предоставляет явный путь отката. Подробные правила — в [SAFETY.md](SAFETY.md).

## Проверка

На Windows выполните:

~~~powershell
Install-Module PSScriptAnalyzer -Force -Scope CurrentUser
Invoke-ScriptAnalyzer -Path src -Recurse -Severity Error
.\tests\Test-Static.ps1
~~~

## Лицензия

[MIT](LICENSE)
