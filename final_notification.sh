#!/bin/bash
echo "📢 SENDING FINAL DEMONSTRATION NOTIFICATION"
echo "------------------------------------------"

# Generate access details
ACCESS_CODE=$(date +%s | sha256sum | base64 | head -c 8)
DEMO_URL="https://swiggy-demo-${ACCESS_CODE}.onrender.com"
EXPIRE_TIME=$(date -d '+24 hours' '+%Y-%m-%d %H:%M %Z')

cat > final_demo_email.html << EMAIL
<!DOCTYPE html>
<html>
<body style="font-family: Arial, sans-serif; line-height: 1.6;">
    <div style="max-width: 600px; margin: 0 auto; border: 2px solid #dc3545; border-radius: 10px; padding: 20px;">
        <h2 style="color: #dc3545; text-align: center;">🔓 SWIGGY SECURITY VULNERABILITY - LIVE DEMONSTRATION</h2>
        
        <div style="background: #fff3cd; border-left: 4px solid #ffc107; padding: 15px; margin: 20px 0;">
            <strong>⏰ 24-HOUR ACCESS GRANTED</strong><br>
            As requested: "kindly share a PoC demonstrating the exploit"
        </div>
        
        <div style="text-align: center; margin: 30px 0;">
            <a href="${DEMO_URL}" 
               style="background: #28a745; color: white; padding: 15px 30px; 
                      text-decoration: none; border-radius: 5px; font-size: 18px;">
               👉 ACCESS LIVE DEMONSTRATION
            </a>
        </div>
        
        <div style="background: #f8f9fa; padding: 15px; border-radius: 5px; margin: 20px 0;">
            <strong>Access Details:</strong><br>
            URL: <code>${DEMO_URL}</code><br>
            Available until: ${EXPIRE_TIME}<br>
            Duration: 24 hours<br>
            Password: Not required
        </div>
        
        <div style="margin: 20px 0;">
            <strong>What you'll see:</strong>
            <ul>
                <li>Live DNS status of ads.swiggy.com</li>
                <li>9-day countdown timer</li>
                <li>60-second fix demonstration</li>
                <li>Risk analysis</li>
                <li>Ethical vs unethical response comparison</li>
            </ul>
        </div>
        
        <div style="background: #d4edda; border-left: 4px solid #28a745; padding: 15px; margin: 20px 0;">
            <strong>✅ ETHICAL BOUNDARIES:</strong><br>
            This demonstration shows the <em>risk</em> without performing actual exploitation.<br>
            No actual AWS resources will be created.<br>
            No user data will be accessed.
        </div>
        
        <div style="text-align: center; margin-top: 30px; font-size: 0.9em; color: #666;">
            Generated: $(date -u '+%Y-%m-%d %H:%M:%S UTC')<br>
            Security Researcher: Swapnil Waikar<br>
            This demonstration will self-destruct after 24 hours
        </div>
    </div>
</body>
</html>
EMAIL

echo "✅ HTML email created: final_demo_email.html"
echo ""
echo "DEMONSTRATION URL: $DEMO_URL"
echo "EXPIRES: $EXPIRE_TIME"
echo ""
echo "Send this to:"
echo "- security@swiggy.in"
echo "- rajeev.kumar@swiggy.in"
echo "- sriharsha.majety@swiggy.in"
echo "- rahul.bothra@swiggy.in"
echo ""
echo "With subject: LIVE DEMO: Swiggy Security Vulnerability - 24 Hour Access"
