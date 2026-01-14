#!/bin/bash
# 🚀 Lokale Test Script voor Stralingsbundel Simulatie

echo "🔍 Lokale Test Script voor Stralingsbundel Simulatie"
echo "=================================================="

# Check of bestanden aanwezig zijn
echo "Controleren van bestanden..."

if [ ! -f "index.html" ]; then
    echo "❌ ERROR: index.html niet gevonden!"
    exit 1
fi

if [ ! -d "assets" ]; then
    echo "❌ ERROR: assets map niet gevonden!"
    exit 1
fi

if [ ! -f "assets/index-ChlY-94h.js" ]; then
    echo "❌ ERROR: JavaScript bestand niet gevonden!"
    exit 1
fi

if [ ! -f "assets/index-ewVS3IfG.css" ]; then
    echo "❌ ERROR: CSS bestand niet gevonden!"
    exit 1
fi

echo "✅ Alle bestanden gevonden!"

# Start lokale server
echo ""
echo "🌐 Starting lokale server op poort 8000..."
echo "📱 Open je browser op: http://localhost:8000"
echo ""
echo "💡 Tips voor testing:"
echo "   - Test alle 4 de sliders"
echo "   - Check of grafiek real-time update"
echo "   - Controleer verschil berekening"
echo "   - Test op verschillende schermgroottes"
echo ""
echo "🛑 Druk Ctrl+C om te stoppen"
echo ""

# Start Python HTTP server
if command -v python3 &> /dev/null; then
    python3 -m http.server 8000
elif command -v python &> /dev/null; then
    python -m http.server 8000
else
    echo "❌ ERROR: Python niet gevonden. Installeer Python om lokaal te testen."
    echo "💡 Alternatief: Upload bestanden direct naar je server."
fi
