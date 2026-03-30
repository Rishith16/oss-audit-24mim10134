#!/bin/bash
# Script 5: Open Source Manifesto Generator
# Author: Ayeti Rishith | Course: Open Source Software

echo "Answer three questions to generate your manifesto."
echo ""

read -p "1. Name one open-source tool you use every day: " TOOL
read -p "2. In one word, what does 'freedom' mean to you? " FREEDOM
read -p "3. Name one thing you would build and share freely: " BUILD

DATE=$(date '+%d %B %Y')
OUTPUT="manifesto_$(whoami).txt"

{
echo "Open Source Manifesto"
echo "----------------------"
echo "Author : $(whoami)"
echo "Date   : $DATE"
echo ""
echo "I use $TOOL every day, not just as a tool but as a reminder of what open source represents."
echo "For me, freedom means $FREEDOM — the ability to learn, modify, and share without restrictions."
echo "If given the opportunity, I would build $BUILD and make it freely available so others can use,"
echo "improve, and learn from it, just as I have learned from the work of others."
echo ""
echo "Open source is not just about code — it is about collaboration, trust, and collective progress."
echo "I believe knowledge should not be locked away but shared to empower innovation and growth."
} > "$OUTPUT"

echo ""
echo "Manifesto saved to $OUTPUT"
echo "----------------------------------------"
cat "$OUTPUT"