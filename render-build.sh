#!/usr/bin/env bash
# Exit on error
set -o errexit

# Create a directory for Chrome
mkdir -p /opt/render/project/.render/chrome

# Download and install Chrome
wget -q -O - https://dl.google.com/linux/linux_signing_key.pub | apt-key add -
echo "deb [arch=amd64] http://dl.google.com/linux/chrome/deb/ stable main" >> /etc/apt/sources.list.d/google-chrome.list
apt-get update -y
apt-get install -y google-chrome-stable

# Install ChromeDriver
CHROME_VERSION=$(google-chrome --version | cut -d " " -f3 | cut -d "." -f1-3)
wget -O /tmp/chromedriver.zip https://chromedriver.storage.googleapis.com/$(curl -s https://chromedriver.storage.googleapis.com/LATEST_RELEASE_${CHROME_VERSION})/chromedriver_linux64.zip
unzip /tmp/chromedriver.zip -d /opt/render/project/.render/chrome/
chmod +x /opt/render/project/.render/chrome/chromedriver
