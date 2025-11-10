# Deploy to Hugging Face Space

Your Space is ready at: https://huggingface.co/spaces/Revrse/sub200

## Quick Deploy Steps

### Option 1: Using Git (Recommended)

1. **Add the Hugging Face remote:**
   ```bash
   git remote add huggingface https://huggingface.co/spaces/Revrse/sub200
   ```

2. **Add and commit all files:**
   ```bash
   git add .
   git commit -m "Add sub200 TTS app with Gradio interface"
   ```

3. **Push to Hugging Face:**
   ```bash
   git push huggingface main
   ```

   **Note:** When prompted for password, use a Hugging Face access token with write permissions.
   - Generate token: https://huggingface.co/settings/tokens

### Option 2: Using Hugging Face Web Interface

1. Go to https://huggingface.co/spaces/Revrse/sub200
2. Click "Files and versions" tab
3. Click "Add file" → "Upload files"
4. Upload these files:
   - `app.py`
   - `requirements.txt`
   - `README.md`
   - `download_models.py`
   - `SPACE_SETUP.md`
   - `models/` directory (optional - models will download automatically)

## Required Files

Make sure these files are in your repository:
- ✅ `app.py` - Main Gradio application
- ✅ `requirements.txt` - Python dependencies
- ✅ `README.md` - Space metadata and description
- ✅ `download_models.py` - Model download script
- ✅ `models/` - Model files (optional, will download automatically)

## After Deployment

1. The Space will build automatically (takes 5-10 minutes)
2. Check the "Logs" tab for build progress
3. Once built, your app will be live at: https://huggingface.co/spaces/Revrse/sub200

## Verify GPU Configuration

1. Go to Space settings
2. Under "Hardware", select **"Zero GPU (H200)"**
3. Save settings

## Troubleshooting

### Build Fails
- Check `requirements.txt` for syntax errors
- Verify all dependencies are compatible
- Check logs for specific errors

### GPU Not Working
- Confirm "Zero GPU (H200)" is selected in settings
- Check that `@spaces.GPU` decorator is on Coqui TTS function
- Verify `spaces` package is in requirements.txt

### Models Not Loading
- Models download automatically on first use
- Check internet connection
- Verify model paths in code

## Next Steps

After deployment:
1. Test all TTS engines
2. Verify GPU allocation works for Coqui TTS
3. Check auto-play functionality
4. Monitor resource usage

