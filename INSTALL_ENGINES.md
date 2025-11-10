# Installing Additional TTS Engines

This guide shows you how to install additional TTS engines for sub200.

## Currently Available Engines

The app now supports these TTS engines:

1. **eSpeak** ✅ (Already installed)
2. **Piper TTS** - Ultra low latency
3. **Coqui TTS** - High quality neural TTS
4. **Google TTS (gTTS)** - Online, requires internet
5. **pyttsx3** - Offline, uses system voices
6. **Edge TTS** - Microsoft Edge TTS (free, online)

## Installation Instructions

### 1. Edge TTS (Recommended - Free, High Quality, Online)

```bash
source venv/bin/activate
pip install edge-tts
```

**Pros:**
- Free and high quality
- Multiple voices available
- No model downloads needed
- Works online

**Cons:**
- Requires internet connection

### 2. Google TTS (gTTS) - Online

```bash
source venv/bin/activate
pip install gtts
```

**Pros:**
- Easy to use
- Good quality
- Free

**Cons:**
- Requires internet connection
- Rate limits may apply

### 3. pyttsx3 - Offline System Voices

```bash
source venv/bin/activate
pip install pyttsx3
```

**Pros:**
- Works offline
- Uses system voices (macOS, Windows, Linux)
- No internet required

**Cons:**
- Quality depends on system voices
- Limited voice options

### 4. Coqui TTS - High Quality Neural TTS

```bash
source venv/bin/activate
pip install TTS
```

**Note:** This is a large package and may take time to install. It also requires:
- More disk space (~2GB+)
- First run will download models

**Pros:**
- Very high quality
- Multiple models available
- Works offline after model download

**Cons:**
- Large installation size
- Slower generation
- Requires model downloads

### 5. Piper TTS - Ultra Low Latency

**Option A: Install via Homebrew (macOS)**
```bash
brew install piper
```

**Option B: Install Python library**
```bash
source venv/bin/activate
pip install piper-tts
```

**Note:** You'll need to download Piper voice models separately. See [Piper documentation](https://github.com/rhasspy/piper) for details.

**Pros:**
- Ultra low latency
- High quality
- Works offline

**Cons:**
- Requires model downloads
- Setup can be complex

## Quick Install All (Recommended)

For the best experience, install Edge TTS (free, high quality):

```bash
cd /Users/prateek/Documents/personal/sub200
source venv/bin/activate
pip install edge-tts
```

Then restart the server and you'll have access to Edge TTS in the UI!

## Verifying Installation

After installing engines, check if they're available:

```bash
curl http://localhost:8000/api/health
```

Or visit `http://localhost:8000` and check the "Engine Status" section in the UI.

## Restarting the Server

After installing new engines, restart the server:

```bash
# Stop the server (Ctrl+C if running in foreground)
# Or kill it:
pkill -f "uvicorn app:app"

# Start it again
source venv/bin/activate
uvicorn app:app --host 0.0.0.0 --port 8000 --reload
```

