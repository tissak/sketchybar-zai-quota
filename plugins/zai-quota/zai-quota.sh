#!/bin/bash
# Description: Z.ai GLM Coding Plan token usage monitor
# Dependencies: curl, jq

CONFIG_DIR="$HOME/.config/zai-quota"
CONFIG_FILE="$CONFIG_DIR/config"

# Fallback for standalone testing (SketchyBar sets NAME automatically)
NAME="${NAME:-zai}"

API_URL="https://api.z.ai/api/monitor/usage/quota/limit"

# Check if this is first run - create config directory
if [[ ! -d "$CONFIG_DIR" ]]; then
  mkdir -p "$CONFIG_DIR"
fi

# Check if config file exists and has API key
if [[ ! -f "$CONFIG_FILE" ]]; then
  touch "$CONFIG_FILE"
  sketchybar --set "$NAME" label="setup" icon.color=0xFFFF9500
  echo "setup"  # For standalone testing
  exit 0
fi

# Read API key from config
API_KEY=$(grep -E "^API_KEY=" "$CONFIG_FILE" 2>/dev/null | cut -d'=' -f2- | tr -d '"' | tr -d "'")

if [[ -z "$API_KEY" ]]; then
  sketchybar --set "$NAME" label="set key" icon.color=0xFFFF9500
  echo "set key (edit ~/.config/zai-quota/config)"
  exit 0
fi

# Fetch quota data from API
RESPONSE=$(curl -s --max-time 10 \
  -H "Authorization: Bearer $API_KEY" \
  -H "Content-Type: application/json" \
  "$API_URL" 2>/dev/null)

if [[ $? -ne 0 ]] || [[ -z "$RESPONSE" ]]; then
  sketchybar --set "$NAME" label="err" icon.color=0xFFFF0000
  echo "err (API request failed)"
  exit 0
fi

# Extract 5h token usage percentage from response
# Response format: {"data":{"limits":[{"type":"TOKENS_LIMIT","unit":3,"number":5,"percentage":22}]}}
# unit: 3 with number: 5 = 5-hour window
PERCENT_USED=$(echo "$RESPONSE" | jq -r '.data.limits[] | select(.type == "TOKENS_LIMIT" and .unit == 3) | .percentage' 2>/dev/null)

if [[ -z "$PERCENT_USED" ]] || [[ "$PERCENT_USED" == "null" ]]; then
  sketchybar --set "$NAME" label="n/a" icon.color=0xFF999999
  echo "n/a (could not parse response)"
  exit 0
fi

# Round to integer
PERCENT_USED_INT=$(echo "$PERCENT_USED" | cut -d. -f1)

# Set color based on usage percentage (higher = worse)
if [[ $PERCENT_USED_INT -gt 75 ]]; then
  COLOR="0xFFFF0000"      # Red - critical
elif [[ $PERCENT_USED_INT -gt 50 ]]; then
  COLOR="0xFFFFFF00"      # Yellow - warning
else
  COLOR="0xFF00FF00"      # Green - good
fi

sketchybar --set "$NAME" label="${PERCENT_USED_INT}%" icon.color="$COLOR"
echo "${PERCENT_USED_INT}% used (5h window)"
