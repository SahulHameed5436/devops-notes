#!/bin/bash
# Starts a simple Python backend on port 9000
mkdir -p ~/backend
echo "<h1>Backend app server (port 9000)</h1>" > ~/backend/index.html
cd ~/backend
nohup python3 -m http.server 9000 > /dev/null 2>&1 &
echo "Backend started on port 9000"
