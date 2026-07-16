@echo off
setlocal EnableExtensions
rem ============================================================
rem  Life - frosted-glass MTG life counter launcher
rem  Opens the counter in a clean app window (Chrome or Edge),
rem  or falls back to your default browser.
rem  Keep this .bat in the same folder as mtg-life-counter.html
rem ============================================================

set "HTML=%~dp0mtg-life-counter.html"

if not exist "%HTML%" (
  echo Could not find mtg-life-counter.html next to this launcher.
  pause
  exit /b 1
)

rem Build a file:/// URL (forward slashes)
set "URL=%HTML:\=/%"
set "URL=file:///%URL%"

rem --- Try Chrome in app mode (chromeless window) ---
for %%P in (
  "%ProgramFiles%\Google\Chrome\Application\chrome.exe"
  "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
  "%LocalAppData%\Google\Chrome\Application\chrome.exe"
) do (
  if exist "%%~P" (
    start "" "%%~P" --app="%URL%"
    exit /b 0
  )
)

rem --- Try Edge in app mode ---
for %%P in (
  "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
  "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
) do (
  if exist "%%~P" (
    start "" "%%~P" --app="%URL%"
    exit /b 0
  )
)

rem --- Fall back to default browser ---
start "" "%HTML%"
exit /b 0
