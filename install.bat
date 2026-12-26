@echo off
setlocal
set "SRC=%~dp0typemoon"
if not exist "%SRC%\fsn2\data\root\data\locale\us\epk" goto badfolder
if "%~1"=="" (set "TARGET=%LOCALAPPDATA%") else set "TARGET=%~1"
echo.
echo Installing Mirror Moon patch - mature-explicit
echo   from: "%SRC%"
echo   to:   "%TARGET%\typemoon"
echo.
echo Make sure the game is closed, then press any key to install...
pause >nul
if not exist "%TARGET%\typemoon" mkdir "%TARGET%\typemoon"
xcopy "%SRC%" "%TARGET%\typemoon" /E /I /Y /R /Q /C
set "EPK=%TARGET%\typemoon\fsn2\data\root\data\locale\us\epk"
set N=0
for /f %%a in ('dir /b /a-d "%EPK%\*.epk" 2^>nul ^| find /c /v ""') do set N=%%a
echo.
echo Installed %N% .epk files (expected 717) into:
echo   "%EPK%"
echo To revert, delete "%TARGET%\typemoon".
echo Done.
pause
exit /b 0
:badfolder
echo.
echo ERROR: run this from inside the build folder.
echo Expected to find: "%SRC%\fsn2\data\root\data\locale\us\epk"
pause
exit /b 1
