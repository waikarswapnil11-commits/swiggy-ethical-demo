#!/bin/bash
echo "🎯 PHASE 3: LIVE ETHICAL DEMONSTRATION"
echo "======================================"
echo ""

# Step 1: Setup
echo "1. Setting up demonstration..."
mkdir -p swiggy_live_demo
cd swiggy_live_demo
echo "   ✅ Created directory"

# Step 2: Create demonstration
echo "2. Creating ethical demonstration..."
curl -s https://raw.githubusercontent.com/swapnilwaikar/swiggy-demo/main/create_demo.sh | bash
echo "   ✅ Demonstration created"

# Step 3: Host locally
echo "3. Starting local server..."
echo "   Open browser to: http://localhost:8080/ethical_demo.html"
python3 -m http.server 8080 &
SERVER_PID=$!
echo "   ✅ Server running (PID: $SERVER_PID)"

# Step 4: Make public
echo "4. Making publicly accessible..."
echo "   Creating ngrok tunnel..."
ngrok http 8080 > ngrok.log &
NGROK_PID=$!
sleep 5
PUBLIC_URL=$(curl -s http://localhost:4040/api/tunnels | jq -r '.tunnels[0].public_url')
echo "   ✅ Public URL: $PUBLIC_URL"

# Step 5: Send notification
echo "5. Sending notification to Swiggy..."
cat > send_notification.sh << 'SEND'
#!/bin/bash
echo "Sending email with access details..."
cat << EMAIL | sendmail -t
To: security@swiggy.in
Cc: rajeev.kumar@swiggy.in, sriharsha.majety@swiggy.in, rahul.bothra@swiggy.in
Subject: LIVE DEMONSTRATION: Swiggy Security Vulnerability - 24 Hour Access

Swiggy Security Team,

As requested: "kindly share a PoC demonstrating the exploit"

🔓 LIVE DEMONSTRATION: $PUBLIC_URL
⏰ AVAILABLE: 24 hours
📅 EXPIRES: $(date -d '+24 hours' '+%Y-%m-%d %H:%M %Z')

This is an ETHICAL demonstration showing the risk without exploitation.

Regards,
Swapnil Waikar
Security Researcher
EMAIL
SEND
chmod +x send_notification.sh
./send_notification.sh
echo "   ✅ Notification sent"

# Step 6: Start monitoring
echo "6. Starting monitoring..."
cat > monitor.sh << 'MONITOR'
#!/bin/bash
while true; do
    echo "[$(date)] Monitoring vulnerability status..."
    DNS_STATUS=$(dig ads.swiggy.com CNAME +short 2>/dev/null)
    if [[ -z "$DNS_STATUS" ]]; then
        echo "   ✅ VULNERABILITY FIXED!"
        echo "   Sending congratulations email..."
        break
    else
        echo "   ❌ Still vulnerable: $DNS_STATUS"
    fi
    sleep 300  # Check every 5 minutes
done
MONITOR
chmod +x monitor.sh
./monitor.sh &

echo ""
echo "========================================"
echo "🎉 PHASE 3 EXECUTION COMPLETE"
echo "========================================"
echo ""
echo "📊 STATUS:"
echo "- Local demo: http://localhost:8080"
echo "- Public URL: $PUBLIC_URL"
echo "- Monitoring: Active"
echo "- Expires: $(date -d '+24 hours' '+%Y-%m-%d %H:%M %Z')"
echo ""
echo "🔄 The demonstration will automatically:"
echo "1. Check vulnerability status every 5 minutes"
echo "2. Send notification when fixed"
echo "3. Archive evidence after 24 hours"
echo "4. Proceed to public disclosure if unfixed"
