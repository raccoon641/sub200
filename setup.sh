#!/bin/bash

# sub200 Setup Script
# This script helps set up the sub200 TTS server

echo "🎙️  sub200 Setup Script"
echo "======================"
echo ""

# Check Python version
echo "Checking Python version..."
python3 --version || { echo "❌ Python 3 is required but not found. Please install Python 3.8+"; exit 1; }
echo "✓ Python found"
echo ""

# Create virtual environment
echo "Creating virtual environment..."
if [ ! -d "venv" ]; then
    python3 -m venv venv
    echo "✓ Virtual environment created"
else
    echo "✓ Virtual environment already exists"
fi
echo ""

# Activate virtual environment
echo "Activating virtual environment..."
source venv/bin/activate
echo "✓ Virtual environment activated"
echo ""

# Install Python dependencies
echo "Installing Python dependencies..."
pip install --upgrade pip
pip install -r requirements.txt
echo "✓ Python dependencies installed"
echo ""

# Check for TTS engines
echo "Checking for TTS engines..."
echo ""

# Check eSpeak
if command -v espeak &> /dev/null; then
    echo "✓ eSpeak is installed"
else
    echo "⚠ eSpeak is not installed"
    echo "  Install with: brew install espeak (macOS) or sudo apt-get install espeak (Linux)"
fi

# Check Piper
if command -v piper &> /dev/null; then
    echo "✓ Piper is installed"
else
    echo "⚠ Piper is not installed"
    echo "  Install with: brew install piper (macOS) or sudo apt-get install piper-tts (Linux)"
fi

# Check Coqui TTS
python3 -c "import TTS" 2>/dev/null && echo "✓ Coqui TTS is installed" || echo "⚠ Coqui TTS is not installed (optional)"

echo ""
echo "======================"
echo "✅ Setup complete!"
echo ""
echo "To start the server, run:"
echo "  source venv/bin/activate"
echo "  python app.py"
echo ""
echo "Then open http://localhost:8000 in your browser"
echo ""

