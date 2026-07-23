#!/usr/bin/env bash
# onetoeight Essentials — Local Model & Dependencies Setup
# Downloads LiquidAI/LFM2-700M and installs everything needed
# to run the essential agents fully locally with zero cloud costs.
#
# Usage: ./setup.sh
#
# What this does:
#   1. Creates a Python virtual environment
#   2. Installs PyTorch (CPU), transformers, sentencepiece, edge-tts
#   3. Downloads LiquidAI/LFM2-700M (~1.4 GB) from Hugging Face
#   4. Verifies the model loads and generates text
#   5. Configures each Hermes profile to use the local model
#
# Requirements:
#   - Python 3.10+ (3.11 recommended)
#   - ~4 GB free disk space (model + dependencies)
#   - Internet connection (for download only; runs offline after)
#   - Hermes Agent installed (https://hermes-agent.nousresearch.com/docs)

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VENV_DIR="$SCRIPT_DIR/.venv"
MODEL_DIR="$SCRIPT_DIR/models"
MODEL_NAME="LiquidAI/LFM2-700M"

echo "onetoeight Essentials — Local Setup"
echo "===================================="
echo ""

# --- Step 1: Check Python ---
echo "[1/6] Checking Python..."
PYTHON=""
for cmd in python3.11 python3 python; do
  if command -v "$cmd" &> /dev/null; then
    ver=$("$cmd" -c "import sys; print(f'{sys.version_info.major}.{sys.version_info.minor}')")
    major=$(echo "$ver" | cut -d. -f1)
    minor=$(echo "$ver" | cut -d. -f2)
    if [ "$major" -ge 3 ] && [ "$minor" -ge 10 ]; then
      PYTHON="$cmd"
      echo "  Found $cmd (Python $ver)"
      break
    fi
  fi
done

if [ -z "$PYTHON" ]; then
  echo "  ERROR: Python 3.10+ not found. Install it from https://python.org"
  exit 1
fi

# --- Step 2: Create virtual environment ---
echo ""
echo "[2/6] Creating virtual environment..."
if [ -d "$VENV_DIR" ]; then
  echo "  venv already exists at $VENV_DIR"
else
  "$PYTHON" -m venv "$VENV_DIR"
  echo "  Created venv at $VENV_DIR"
fi

# Activate venv
if [[ "$OSTYPE" == "msys" || "$OSTYPE" == "win32" || "$OSTYPE" == "cygwin" ]]; then
  source "$VENV_DIR/Scripts/activate"
else
  source "$VENV_DIR/bin/activate"
fi

# --- Step 3: Install dependencies ---
echo ""
echo "[3/6] Installing dependencies (PyTorch CPU, transformers, piper-tts, ffmpeg)..."
echo "  This may take a few minutes on first run..."

# Install ffmpeg for OGG/MP3 conversion (needed for Piper -> Telegram/Discord delivery)
if command -v ffmpeg &> /dev/null; then
  echo "  ffmpeg already installed."
elif command -v apt-get &> /dev/null; then
  sudo apt-get install -y ffmpeg
elif command -v brew &> /dev/null; then
  brew install ffmpeg
elif command -v choco &> /dev/null; then
  choco install ffmpeg
elif command -v winget &> /dev/null; then
  winget install Gyan.FFmpeg
else
  echo "  WARNING: ffmpeg not found. Install it manually for OGG/MP3 output."
  echo "  Windows: winget install Gyan.FFmpeg or choco install ffmpeg"
  echo "  Mac: brew install ffmpeg"
  echo "  Linux: sudo apt install ffmpeg"
fi

pip install --quiet --upgrade pip
pip install --quiet torch --index-url https://download.pytorch.org/whl/cpu
pip install --quiet transformers accelerate sentencepiece
pip install --quiet piper-tts
echo "  Dependencies installed."

# --- Step 4: Download the LLM model ---
echo ""
echo "[4/7] Downloading $MODEL_NAME (~1.4 GB)..."
echo "  This only happens once. After download, everything runs offline."

# Check if model already downloaded
if [ -d "$MODEL_DIR" ] && [ "$(ls -A "$MODEL_DIR" 2>/dev/null)" ]; then
  echo "  Model directory already exists at $MODEL_DIR"
  echo "  Skipping download. Delete $MODEL_DIR to re-download."
else
  mkdir -p "$MODEL_DIR"
  python -c "
from huggingface_hub import snapshot_download
import os
snapshot_download(
    repo_id='$MODEL_NAME',
    local_dir=os.path.join('$MODEL_DIR', 'LFM2-700M'),
    local_dir_use_symlinks=False
)
print('  Model downloaded successfully.')
"
fi

# --- Step 5: Download Piper TTS voice ---
echo ""
echo "[5/7] Downloading Piper TTS voice (en_US-lessac-medium, ~60 MB)..."
PIPER_VOICE_DIR="$SCRIPT_DIR/piper-voices/en/en_US/lessac/medium"
PIPER_VOICE_FILE="$PIPER_VOICE_DIR/en_US-lessac-medium.onnx"

if [ -f "$PIPER_VOICE_FILE" ]; then
  echo "  Piper voice already exists. Skipping."
else
  mkdir -p "$PIPER_VOICE_DIR"
  python -c "
from huggingface_hub import hf_hub_download
import os
voice_dir = '$PIPER_VOICE_DIR'
for f in ['en_US-lessac-medium.onnx', 'en_US-lessac-medium.onnx.json']:
    path = 'en/en_US/lessac/medium/' + f
    hf_hub_download(repo_id='rhasspy/piper-voices', filename=path, local_dir=os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(voice_dir)))))
    print(f'  Downloaded: {f}')
"
fi

# --- Step 6: Verify model loads ---
echo ""
echo "[6/7] Verifying model loads and generates text..."
python -c "
import torch
from transformers import AutoTokenizer, AutoModelForCausalLM
import os

model_path = os.path.join('$MODEL_DIR', 'LFM2-700M')
print(f'  Loading model from {model_path}...')

tokenizer = AutoTokenizer.from_pretrained(model_path)
model = AutoModelForCausalLM.from_pretrained(model_path, torch_dtype=torch.float32)

prompt = 'The capital of Australia is'
inputs = tokenizer(prompt, return_tensors='pt')
with torch.no_grad():
    outputs = model.generate(**inputs, max_new_tokens=20, do_sample=False)
result = tokenizer.decode(outputs[0], skip_special_tokens=True)
print(f'  Test generation: \"{result}\"')
print('  Model verified OK.')
"

# --- Step 7: Configure Hermes profiles ---
echo ""
echo "[7/7] Configuring Hermes profiles for local model..."

HERMES_HOME=$(hermes config path 2>/dev/null | xargs dirname 2>/dev/null || echo "$HOME/.hermes")
PROFILES_DIR="$HERMES_HOME/profiles"
ESSENTIALS=(silence body scripture nature digital life community character)

for name in "${ESSENTIALS[@]}"; do
  if [ -d "$PROFILES_DIR/$name" ]; then
    # Set the model provider to local/custom pointing at LFM2
    hermes -p "$name" config set model.provider custom 2>/dev/null || true
    hermes -p "$name" config set model.model "$MODEL_DIR/LFM2-700M" 2>/dev/null || true
    echo "  [$name] configured for local model"
  else
    echo "  [$name] profile not found — run ./install.sh first"
  fi
done

echo ""
echo "===================================="
echo "Setup complete!"
echo ""
echo "Your essential agents can now run fully locally:"
echo "  hermes -p silence chat"
echo ""
echo "Everything runs offline after this setup."
echo "No API keys. No cloud costs. No accounts."
echo ""
echo "Model: $MODEL_DIR/LFM2-700M"
echo "Venv:  $VENV_DIR"
echo ""
echo "To use a different (cloud) model instead:"
echo "  hermes -p silence setup"
echo ""
echo "Learn more: https://github.com/boktoday/onetoeight-essentials"
