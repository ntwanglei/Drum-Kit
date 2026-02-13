@echo off
echo ============================================
echo   DrumKit — Windows .exe Builder
echo ============================================
echo.

:: Check Python
python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python is not installed or not in PATH.
    echo Download it from https://www.python.org/downloads/
    echo Make sure to check "Add Python to PATH" during install.
    pause
    exit /b 1
)

echo [1/3] Installing dependencies...
pip install pywebview pyinstaller
if errorlevel 1 (
    echo ERROR: pip install failed.
    pause
    exit /b 1
)

echo.
echo [2/3] Copying drumkit.html...
copy /Y "..\drumkit.html" "drumkit.html" >nul
if errorlevel 1 (
    echo ERROR: Could not find ..\drumkit.html
    echo Make sure drumkit.html is in the parent folder.
    pause
    exit /b 1
)

echo.
echo [3/3] Building DrumKit.exe...
pyinstaller --onefile --noconsole --name DrumKit --add-data "drumkit.html;." drumkit_app.py
if errorlevel 1 (
    echo ERROR: PyInstaller build failed.
    pause
    exit /b 1
)

:: Clean up copied html
del "drumkit.html" >nul 2>&1

echo.
echo ============================================
echo   BUILD SUCCESSFUL!
echo.
echo   Find your .exe at:
echo     dist\DrumKit.exe
echo.
echo   Share this single file with friends.
echo   They just double-click it to run!
echo ============================================
echo.
pause
