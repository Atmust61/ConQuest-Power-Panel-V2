@echo off
color 0a
title ConQuest: Power Panel
cls

echo / ----------------------- \
echo ^| ConQuest: {power} Panel ^|
echo \ ----------------------- /

echo (1) Shutdown (2) Sleep
echo (3) Restart (4) Log Out
echo      (0) Exit
echo.
echo -----------------------
set /p shutdown="Choose: "

if "%shutdown%"=="0" exit
if "%shutdown%"=="1" goto SHUTDWN
if "%shutdown%"=="2" goto SLEP
if "%shutdown%"=="3" goto RESTRT
if "%shutdown%"=="4" shutdown /l

:SHUTDWN
cls
echo / ---------------------- \
echo ^|   Shutdown Timer       ^|
echo \ ---------------------- /

echo      (1) Now
echo (2) 1 Min  (3) 2 Mins
echo (4) 5 Mins (5) 10 Mins
echo      (0) Back
echo.
echo ----------------------
set /p timea="Choose Time: "

if "%timea%"=="1" echo Shutting Down... & shutdown /s /f /t 3
if "%timea%"=="2" echo Shutting Down in {1} Minute... & shutdown /s /f /t 60
if "%timea%"=="3" echo Shutting Down in {2} Minutes... & shutdown /s /f /t 120
if "%timea%"=="4" echo Shutting Down in {5} Minutes... & shutdown /s /f /t 300
if "%timea%"=="5" echo Shutting Down in {10} Minutes... & shutdown /s /f /t 600
if not defined IS_MINIMIZED (
    set "IS_MINIMIZED=1"
    start "" /min "%~dpnx0" %*
    exit
)

:SLEP
cls
echo / ---------------------- \
echo ^|   Sleeping Timer       ^|
echo \ ---------------------- /

echo      (1) Now
echo (2) 1 Min  (3) 2 Mins
echo (4) 5 Mins (5) 10 Mins
echo      (0) Back
echo.
echo ----------------------
set /p timea="Choose Time: "

if "%timea%"=="1" echo Sleeping... & shutdown /s /f /t 3
if "%timea%"=="2" echo Sleeping in {1} Minute... & shutdown /h /t 60
if "%timea%"=="3" echo Sleeping in {2} Minutes... & shutdown /h /t 120
if "%timea%"=="4" echo Sleeping in {5} Minutes... & shutdown /h /t 300
if "%timea%"=="5" echo Sleeping in {10} Minutes... & shutdown /h /t 600
if not defined IS_MINIMIZED (
    set "IS_MINIMIZED=1"
    start "" /min "%~dpnx0" %*
    exit
)

:RESTRT
cls
echo / ---------------------- \
echo ^|     Restart Timer      ^|
echo \ ---------------------- /

echo      (1) Now
echo (2) 1 Min  (3) 2 Mins
echo (4) 5 Mins (5) 10 Mins
echo      (0) Back
echo.
echo ----------------------
set /p timea="Choose Time: "

if "%timea%"=="1" echo Restarting... & shutdown /r /f /t 3
if "%timea%"=="2" echo Restarting in {1} Minute... & shutdown /r /f /t 60
if "%timea%"=="3" echo Restarting in {2} Minutes... & shutdown /r /f /t 120
if "%timea%"=="4" echo Restarting in {5} Minutes... & shutdown /r /f /t 300
if "%timea%"=="5" echo Restarting in {10} Minutes... & shutdown /r /f /t 600
if not defined IS_MINIMIZED (
    set "IS_MINIMIZED=1"
    start "" /min "%~dpnx0" %*
    exit
)

