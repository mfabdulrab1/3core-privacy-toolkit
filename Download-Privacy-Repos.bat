@echo off
setlocal EnableDelayedExpansion
title Download Privacy Repos - 3 Core
echo ================================================
echo   Downloading to D:\3CorePrivacy
echo   Safe to re-run: finished repos are skipped,
echo   interrupted downloads resume automatically.
echo ================================================
echo.
if not exist "D:\3CorePrivacy" mkdir "D:\3CorePrivacy"
set DONE=0
set FAIL=0

call :get agent-skill-auditor nopeakbar/agent-skill-auditor
call :get software-audit-skill luigimorel/software-audit-skill
call :get tons-of-skills-marketplace jeremylongshore/tons-of-skills-marketplace

echo.
echo ================================================
echo   Finished: !DONE! of 3 downloaded and unpacked.
if !FAIL! GTR 0 echo   !FAIL! failed - just run this file again to resume.
echo   Folder: D:\3CorePrivacy
echo ================================================
start "" "D:\3CorePrivacy"
pause
exit /b

:get
set NAME=%~1
set REPO=%~2
if exist "D:\3CorePrivacy\%NAME%\README.md" (
  echo [skip] %NAME% already done.
  set /a DONE+=1
  exit /b
)
echo.
echo [downloading] %NAME%  ^(%REPO%^)
curl.exe -L --retry 5 --retry-delay 3 -C - -o "D:\3CorePrivacy\%NAME%.zip" "https://api.github.com/repos/%REPO%/zipball"
if errorlevel 1 (
  echo [FAILED] %NAME% download error. Re-run to resume.
  set /a FAIL+=1
  exit /b
)
echo [unpacking] %NAME% ...
powershell -NoProfile -Command "Expand-Archive -LiteralPath 'D:\3CorePrivacy\%NAME%.zip' -DestinationPath 'D:\3CorePrivacy\_tmp_%NAME%' -Force; $inner = Get-ChildItem 'D:\3CorePrivacy\_tmp_%NAME%' | Select-Object -First 1; if (Test-Path 'D:\3CorePrivacy\%NAME%') { Remove-Item 'D:\3CorePrivacy\%NAME%' -Recurse -Force }; Move-Item $inner.FullName 'D:\3CorePrivacy\%NAME%'; Remove-Item 'D:\3CorePrivacy\_tmp_%NAME%' -Recurse -Force; Remove-Item 'D:\3CorePrivacy\%NAME%.zip' -Force"
if exist "D:\3CorePrivacy\%NAME%\README.md" (
  echo [done] %NAME%
  set /a DONE+=1
) else (
  echo [FAILED] %NAME% unpack error. Re-run to retry.
  set /a FAIL+=1
)
exit /b
