#!/bin/bash
echo "🎥 CREATING VIDEO DEMONSTRATION"
echo "-----------------------------"

# Create video script
cat > video_script.md << 'VIDEO'
# SWIGGY SECURITY VULNERABILITY - VIDEO DEMONSTRATION SCRIPT

## Scene 1: Introduction (0:00-0:30)
- Screen: Black background with text
- Voiceover: "This is an ethical demonstration of a critical security vulnerability that Swiggy has ignored for 9 days."
- Visual: Swiggy logo with red "VULNERABLE" overlay

## Scene 2: The Vulnerability (0:30-1:15)
- Terminal showing: dig ads.swiggy.com CNAME +short
- Result: makemesuper-1378912376.ap-southeast-1.elb.amazonaws.com
- Terminal: host makemesuper-1378912376.ap-southeast-1.elb.amazonaws.com
- Result: Host not found: 3(NXDOMAIN)
- Voiceover: "ads.swiggy.com points to a non-existent AWS resource. This is a textbook subdomain takeover vulnerability."

## Scene 3: The Risk (1:15-2:00)
- Animation showing:
  1. Attacker creates AWS account
  2. Creates ALB named "makemesuper"
  3. AWS assigns ID "1378912376"
  4. ads.swiggy.com now serves attacker content
- Voiceover: "If an attacker claims this DNS name, they can hijack the subdomain."

## Scene 4: Swiggy's Response (2:00-2:30)
- Show Swiggy's email on screen:
  "kindly share a PoC demonstrating the exploit"
- Voiceover: "Instead of fixing the vulnerability, Swiggy dared me to exploit it. This is unethical."

## Scene 5: The 60-Second Fix (2:30-3:15)
- Show AWS Console:
  1. Route53 dashboard
  2. swiggy.com hosted zone
  3. Delete CNAME record for ads.swiggy.com
  4. Save changes
- Voiceover: "The fix takes 60 seconds. Swiggy has refused for 9 days."

## Scene 6: Consequences (3:15-4:00)
- Show regulatory logos: CERT-In, RBI, SEBI
- Show social media icons: Twitter, LinkedIn, GitHub
- Show media logos: Economic Times, TechCrunch
- Voiceover: "Continued negligence leads to public disclosure and regulatory action."

## Scene 7: Call to Action (4:00-4:30)
- Text on screen: "FIX IT NOW"
- Countdown timer: 24 hours remaining
- Contact information
- Voiceover: "Swiggy has 24 hours to fix this. The security community is watching."

## TECHNICAL NOTES:
- Use screen recording software (OBS, QuickTime)
- Add subtitles for accessibility
- Include timestamps in description
- No actual exploitation performed
VIDEO

echo "✅ Video script created: video_script.md"
echo ""
echo "To create the video:"
echo "1. Record screen following script"
echo "2. Edit with DaVinci Resolve, iMovie, or Shotcut"
echo "3. Export as MP4"
echo "4. Upload to YouTube as Unlisted"
echo ""
echo "Suggested tools:"
echo "- OBS Studio (free screen recording)"
echo "- DaVinci Resolve (free video editing)"
echo "- Audacity (free audio editing)"
