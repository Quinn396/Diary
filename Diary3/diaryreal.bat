@echo off
setlocal enabledelayedexpansion
title Diary2

set "FOLDER=Diary2"
if not exist "%FOLDER%" mkdir "%FOLDER%"

:: Create password if missing or empty
if not exist "%FOLDER%\password.txt" (
    goto setpass
)

for /f "usebackq delims=" %%a in ("%FOLDER%\password.txt") do set "saved=%%a"

if "!saved!"=="" goto setpass

goto login

:setpass
cls
echo =================
echo      Diary2
echo =================
echo Create your password:
set /p pass=Password: 
> "%FOLDER%\password.txt" echo !pass!
echo Saved!
pause
goto login

:login
cls
echo =================
echo      Diary2
echo =================
set /p enter=Enter password: 

for /f "usebackq delims=" %%a in ("%FOLDER%\password.txt") do set "saved=%%a"

if "!enter!"=="!saved!" goto diary

echo ERROR: Wrong password!
pause
goto login


:diary
cls
echo =================
echo      Diary2
echo =================
echo 1. Write entry
echo 2. Read diary
echo 3. Exit
echo.
set /p c=

if "!c!"=="1" goto write
if "!c!"=="2" goto read
if "!c!"=="3" exit
goto diary


:write
cls
echo Write entry:
set /p text=
echo %date% %time% - !text!>>"%FOLDER%\Diary2.txt"
echo Saved!
pause
goto diary


:read
cls
if exist "%FOLDER%\Diary2.txt" (
    type "%FOLDER%\Diary2.txt"
) else (
    echo No entries yet!
)
pause
goto diary