@echo off
rem Быстрый запуск сырой сборки без создания дистрибутива.
setlocal
call "%~dp0env.bat.example"
start "" "%~dp0.build\qt\Lab17_PlatformDemo\PlatformDemo.exe"
