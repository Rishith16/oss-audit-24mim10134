#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: [Your Name] | Course: Open Source Software

PACKAGE="python3"

if command -v $PACKAGE &>/dev/null; then
    echo "$PACKAGE is installed."
    python3 --version
else
    echo "$PACKAGE is NOT installed."
fi


case $PACKAGE in
    python3) echo "Python: a language that democratized programming and open collaboration" ;;  
    httpd)   echo "Apache: the web server that built the open internet" ;;  
    mysql)   echo "MySQL: open source at the heart of millions of applications" ;;  
    vlc)     echo "VLC: media freedom without restrictions or codecs paywalls" ;;  
esac