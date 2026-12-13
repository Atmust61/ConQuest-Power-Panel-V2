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
set /p "shutdown=Choose: "

if "%shutdown%"=="0" exit
if "%shutdown%"=="1" call :function Shutdown
if "%shutdown%"=="2" call :function Sleeping
if "%shutdown%"=="3" call :function Restart
if "%shutdown%"=="4" shutdown /l

:function
  set "identity=%~1"
  if "%~1" equ "Shutdown" set "message=Shutting Down"
  if "%~1" equ "Sleeping" set "message=Sleeping
  if "%~1" equ "Restart" (
    set "message=Restarting"
    set "identity=%identity% "
  )

  cls
  echo / ---------------------- \
  echo ^|   %~1 Timer       ^|
  echo \ ---------------------- /

  echo      (1) Now
  echo (2) 1 Min  (3) 2 Mins
  echo (4) 5 Mins (5) 10 Mins
  echo      (0) Back
  echo.
  echo ----------------------

   rem    v--- make sure the quote goes here
  set /p "minutesToAction=Choose Time: "

  if "%minutesToAction%"=="1" echo %message% & shutdown /s /f /t 3
  if "%minutesToAction%"=="2" echo %message% in {1} Minute... & shutdown /s /f /t 60
  if "%minutesToAction%"=="3" echo %message% in {2} Minutes... & shutdown /s /f /t 120
  if "%minutesToAction%"=="4" echo %message% in {5} Minutes... & shutdown /s /f /t 300
  if "%minutesToAction%"=="5" echo %message% in {10} Minutes... & shutdown /s /f /t 600
  if not defined IS_MINIMIZED (
    set "IS_MINIMIZED=1"
    start "" /min "%~dpnx0" %*
    exit
  )
goto :eof