#!/bin/bash
# Enable Flutter in PATH for this session
export PATH="$PATH:/Users/shyam/flut_sdk/flutter/bin"

echo "🚀 Starting Plant-Twin Frontend for Web..."
cd plant_twin
flutter pub get
flutter run -d web-server --web-port 51152 --web-hostname 127.0.0.1
