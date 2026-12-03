@echo off
rem ------------------------------------------------------------------
rem  Starts a local web server for the 3D apartment walkthrough and
rem  opens it in your browser at http://localhost:8000
rem  Close this window to stop the server.
rem ------------------------------------------------------------------
cd /d "%~dp0"
set PORT=8000

where python >nul 2>nul
if %errorlevel%==0 (
  echo Starting server with Python on http://localhost:%PORT% ...
  start "" /min cmd /c "timeout /t 2 /nobreak >nul && start http://localhost:%PORT%/"
  python -m http.server %PORT%
  goto :eof
)

where py >nul 2>nul
if %errorlevel%==0 (
  echo Starting server with Python on http://localhost:%PORT% ...
  start "" /min cmd /c "timeout /t 2 /nobreak >nul && start http://localhost:%PORT%/"
  py -m http.server %PORT%
  goto :eof
)

where npx >nul 2>nul
if %errorlevel%==0 (
  echo Starting server with Node.js on http://localhost:%PORT% ...
  start "" /min cmd /c "timeout /t 2 /nobreak >nul && start http://localhost:%PORT%/"
  npx --yes serve -l %PORT% .
  goto :eof
)

echo.
echo Neither Python nor Node.js was found.
echo Install one of them (python.org or nodejs.org), or simply open index.html in Google Chrome.
echo.
pause
