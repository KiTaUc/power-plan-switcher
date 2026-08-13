# Участие в разработке

Спасибо за интерес к проекту. Перед pull request кратко опишите проблему, не смешивайте несвязанные изменения и убедитесь, что предпросмотр сценария не меняет системные настройки.

На Windows выполните локальные проверки:

~~~powershell
Install-Module PSScriptAnalyzer -Force -Scope CurrentUser
Invoke-ScriptAnalyzer -Path src -Recurse -Severity Error
.\tests\Test-Static.ps1
.\tests\Test-Preview.ps1
~~~

Изменения, затрагивающие реестр, настройки пользователя или запуск процессов, должны сохранять безопасный режим предпросмотра без параметра `-Apply`.
