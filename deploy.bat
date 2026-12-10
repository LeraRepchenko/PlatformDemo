@echo off
rem Пересборка и сборка самодостаточной папки dist\windows.
setlocal
call "%~dp0env.bat.example"

set BUILD_DIR=.build\qt\Lab17_PlatformDemo
set DIST_DIR=dist\windows

cmake --build "%BUILD_DIR%"
if errorlevel 1 goto :error

if not exist "%DIST_DIR%" mkdir "%DIST_DIR%"
copy /y "%BUILD_DIR%\PlatformDemo.exe" "%DIST_DIR%\" >nul
windeployqt --release --compiler-runtime --dir "%DIST_DIR%" "%DIST_DIR%\PlatformDemo.exe"
if errorlevel 1 goto :error

echo.
echo Готово. Запускай двойным щелчком: %DIST_DIR%\PlatformDemo.exe
start "" "%DIST_DIR%\PlatformDemo.exe"
pause
exit /b 0

:error
echo.
echo Сборка или развёртывание завершились с ошибкой.
pause
exit /b 1
