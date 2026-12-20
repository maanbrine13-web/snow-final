@echo off
cd /d "%~dp0"
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js is not installed. Install the LTS version from https://nodejs.org , then double-click this file again.
  pause
  exit /b
)
echo Step 1 of 2: installing (first time only, a few minutes)...
call npm ci
if errorlevel 1 call npm install
echo Step 2 of 2: rendering the video (about 10-30 minutes)...
set GL=angle
set CONCURRENCY=2
call node ci\render.mjs
if errorlevel 1 (
  echo Graphics mode failed, retrying in safe mode (slower)...
  set GL=swangle
  call node ci\render.mjs
)
echo.
echo DONE. Your video is in the "out" folder: snow-falls-upward.mp4
pause
