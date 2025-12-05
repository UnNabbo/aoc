@echo off

where jai >nul 2>nul
if errorlevel 1 (
    echo Error: 'jai' command not found, if you do not have access to the compiler then i'm sorry you cannot compile this program.
    exit /b 1
)

set day=%1
if "%day%"=="" (
    echo You did not specify a day to compile
    exit /b 1
)

jai 2025/day%day%/main.jai -quiet +Autorun
