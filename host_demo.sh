#!/bin/bash
echo "🌐 HOSTING ETHICAL DEMONSTRATION"
echo "-------------------------------"

# Check if Python is available
if command -v python3 &> /dev/null; then
    echo "Starting HTTP server on port 8080..."
    echo ""
    echo "ACCESS THE DEMO AT:"
    echo "👉 http://localhost:8080/ethical_demo.html"
    echo ""
    echo "To make publicly accessible:"
    echo "1. Use ngrok: ngrok http 8080"
    echo "2. Use serveo: ssh -R 80:localhost:8080 serveo.net"
    echo "3. Deploy to GitHub Pages"
    echo ""
    echo "Press Ctrl+C to stop server"
    echo ""
    python3 -m http.server 8080
elif command -v php &> /dev/null; then
    echo "Starting PHP server on port 8080..."
    php -S localhost:8080
else
    echo "No server found. Opening browser locally..."
    xdg-open ethical_demo.html 2>/dev/null || open ethical_demo.html 2>/dev/null
fi
