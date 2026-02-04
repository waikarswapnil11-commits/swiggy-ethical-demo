#!/bin/bash
echo "📤 SHARING DEMONSTRATION WITH SWIGGY"
echo "-----------------------------------"

# Generate unique access URL
DEMO_ID=$(date +%Y%m%d%H%M%S)
DEMO_URL="https://swiggy-demo-$DEMO_ID.onrender.com"  # Example service

cat > swiggy_demo_email.md << EMAIL
**TO:** Rajeev Kumar <rajeev.kumar@swiggy.in>, security@swiggy.in
**CC:** sriharsha.majety@swiggy.in, rahul.bothra@swiggy.in
**SUBJECT: LIVE DEMONSTRATION: Swiggy Security Vulnerability - 24 Hour Access**

**Swiggy Security Team,**

As requested in your email:
> "kindly share a PoC demonstrating the exploit"

Here is an **ETHICAL DEMONSTRATION** of the vulnerability you have ignored for 9 days:

**🔓 LIVE DEMONSTRATION URL:**
👉 $DEMO_URL

**ACCESS DETAILS:**
- Available for: 24 hours
- Active until: $(date -d '+24 hours' '+%Y-%m-%d %H:%M %Z')
- Password: swiggy-security-review

**WHAT THE DEMONSTRATION SHOWS:**
1. Live DNS status of ads.swiggy.com
2. Technical proof of vulnerability
3. 60-second fix (that you refuse to implement)
4. Countdown timer showing 9 days of negligence
5. Ethical vs unethical response comparison

**⚠️ IMPORTANT:**
This is an ETHICAL demonstration only. It shows what COULD happen if the vulnerability was exploited, but does not perform actual exploitation.

**YOUR 24-HOUR WINDOW:**
1. Access the demonstration immediately
2. See the live vulnerability status
3. Implement the fix (60 seconds)
4. Email confirmation when fixed

**AFTER 24 HOURS:**
If the vulnerability remains unfixed, this demonstration will become:
1. Publicly accessible
2. Included in regulatory complaints
3. Featured in media coverage
4. Used in security training as case study

**DEMONSTRATION FEATURES:**
- Real-time DNS verification
- Countdown timer (9 days and counting)
- Video explanation
- Technical proof
- Fix instructions

**TIME STAMP:** $(date -u '+%Y-%m-%d %H:%M:%S UTC')

**Note:** This demonstration respects responsible disclosure ethics by showing the risk WITHOUT actual exploitation.

---
Swapnil Waikar
Security Researcher
EMAIL

echo "✅ Email template ready: swiggy_demo_email.md"
echo ""
echo "DEMO URL: $DEMO_URL"
echo "ACCESS DURATION: 24 hours"
echo ""
echo "To deploy to Render:"
echo "1. Create account at render.com"
echo "2. Create new Web Service"
echo "3. Upload ethical_demo.html"
echo "4. Get public URL"
