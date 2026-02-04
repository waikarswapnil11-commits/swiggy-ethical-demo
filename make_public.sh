#!/bin/bash
echo "🔗 MAKING DEMO PUBLICLY ACCESSIBLE"
echo "---------------------------------"

if ! command -v ngrok &> /dev/null; then
    echo "Installing ngrok..."
    # Download ngrok (example for Linux)
    wget https://bin.equinox.io/c/bNyj1mQVY4c/ngrok-v3-stable-linux-amd64.tgz
    tar xvf ngrok-v3-stable-linux-amd64.tgz
    chmod +x ngrok
    echo "Please create ngrok account and add authtoken"
    echo "Visit: https://dashboard.ngrok.com/get-started/setup"
fi

echo "Starting ngrok tunnel..."
echo "Public URL will appear below"
echo ""
./ngrok http 8080
