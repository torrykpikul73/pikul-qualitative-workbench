#!/bin/sh
cd "$(dirname "$0")/app"
python3 -m http.server 8000
