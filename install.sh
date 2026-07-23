#!/usr/bin/env bash
# onetoeight Essentials — Agent Profile Installer
# Creates all 8 Hermes profiles, copies SOUL.md, skill, and curriculum files
# Usage: ./install.sh

set -e

ESSENTIALS=(
  "silence:Silence & Stillness"
  "body:Body as Temple"
  "scripture:Scripture & Wisdom"
  "nature:Nature Connection"
  "digital:Digital Self-Defence"
  "life:Life Skills"
  "community:Real Community"
  "character:Tested Character"
)

echo "onetoeight Essentials — Agent Profile Installer"
echo "==============================================="
echo ""

# Check Hermes is installed
if ! command -v hermes &> /dev/null; then
  echo "ERROR: Hermes Agent is not installed."
  echo "Install it first: https://hermes-agent.nousresearch.com/docs"
  exit 1
fi

# Find Hermes home directory
HERMES_HOME=$(hermes config path 2>/dev/null | xargs dirname 2>/dev/null || echo "$HOME/.hermes")
PROFILES_DIR="$HERMES_HOME/profiles"

echo "Hermes home: $HERMES_HOME"
echo "Profiles dir: $PROFILES_DIR"
echo ""

# Script directory (where this install.sh lives)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

for entry in "${ESSENTIALS[@]}"; do
  IFS=':' read -r name title <<< "$entry"
  
  echo "[$name] $title"
  
  # Check if profile already exists
  if [ -d "$PROFILES_DIR/$name" ]; then
    echo "  -> Profile already exists, updating..."
  else
    # Create the profile
    hermes profile create "$name" --no-skills --description "onetoeight Essential: $title" 2>/dev/null || {
      echo "  -> ERROR: Could not create profile '$name'"
      continue
    }
  fi
  
  # Copy SOUL.md
  if [ -f "$SCRIPT_DIR/$name/SOUL.md" ]; then
    cp "$SCRIPT_DIR/$name/SOUL.md" "$PROFILES_DIR/$name/SOUL.md"
    echo "  -> SOUL.md copied"
  else
    echo "  -> WARNING: No SOUL.md found for $name"
  fi
  
  # Copy the personalised learning skill
  if [ -d "$SCRIPT_DIR/skill" ]; then
    mkdir -p "$PROFILES_DIR/$name/skills"
    rm -rf "$PROFILES_DIR/$name/skills/onetoeight-essential"
    cp -r "$SCRIPT_DIR/skill" "$PROFILES_DIR/$name/skills/onetoeight-essential"
    echo "  -> Learning skill installed"
  fi
  
  # Copy curriculum file for this essential
  if [ -f "$SCRIPT_DIR/curriculum/$name.md" ]; then
    mkdir -p "$PROFILES_DIR/$name/curriculum"
    cp "$SCRIPT_DIR/curriculum/$name.md" "$PROFILES_DIR/$name/curriculum/$name.md"
    echo "  -> Curriculum file copied"
  else
    echo "  -> WARNING: No curriculum file for $name"
  fi
  
  # Copy .env from default profile if the new profile doesn't have one
  if [ ! -f "$PROFILES_DIR/$name/.env" ] && [ -f "$HERMES_HOME/.env" ]; then
    cp "$HERMES_HOME/.env" "$PROFILES_DIR/$name/.env"
    echo "  -> .env copied from default profile"
  fi
  
  echo ""
done

echo "==============================================="
echo "All 8 essential profiles installed!"
echo ""
echo "Next steps:"
echo "  1. Run the full local setup (model + dependencies):"
echo "     ./setup.sh"
echo ""
echo "  2. Start any essential agent:"
echo "     hermes -p silence chat"
echo ""
echo "  3. List all profiles:"
echo "     hermes profile list"
echo ""
echo "Learn more: https://hub.onetoeight.guide/afterschool-agent.html"
