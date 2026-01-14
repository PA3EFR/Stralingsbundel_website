@echo off
REM 🚀 Lokale Test Script voor Stralingsbundel Simulatie (Windows)

echo 🔍 Lokale Test Script voor Stralingsbundel Simulatie
echo ==================================================

REM Check of bestanden aanwezig zijn
echo Controleren van bestanden...

if not exist "index.html" (
    echo ❌ ERROR: index.html niet gevonden!
    pause
    exit /b 1
)

if not exist "assets" (
    echo ❌ ERROR: assets map niet gevonden!
    pause
    exit /b 1
)

if not exist "assets\index-ChlY-94h.js" (
    echo ❌ ERROR: JavaScript bestand niet gevonden!
    pause
    exit /b 1
)

if not exist "assets\index-ewVS3IfG.css" (
    echo ❌ ERROR: CSS bestand niet gevonden!
    pause
    exit /b 1
)

echo ✅ Alle bestanden gevonden!

REM Start lokale server
echo.
echo 🌐 Starting lokale server op poort 8000...
echo 📱 Open je browser op: http://localhost:8000
echo.
echo 💡 Tips voor testing:
echo    - Test alle 4 de sliders
echo    - Check of grafiek real-time update
echo    - Controleer verschil berekening
echo    - Test op verschillende schermgroottes
echo.
echo 🛑 Druk Ctrl+C om te stoppen
echo.

REM Probeer Python 3 eerst, dan Python 2
python --version >nul 2>&1
if %errorlevel%==0 (
    python -m http.server 8000
) else (
    echo ❌ ERROR: Python niet gevonden. 
    echo 💡 Installeer Python van https://python.org om lokaal te testen.
    echo 💡 Alternatief: Upload bestanden direct naar je server.
    pause
)
