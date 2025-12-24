#!/bin/bash

# Rahyana API - Audio Processing Example
# 
# This example demonstrates how to process audio files using the Rahyana API
# with input_audio format (base64 encoded audio data).
#
# Usage:
#   Set your API key: export RAHYANA_API_KEY="your_api_key_here"
#   Run: ./audio-processing.sh

set -e  # Exit on error

# Configuration - Support environment variable or placeholder
API_KEY="${RAHYANA_API_KEY:-YOUR_API_KEY_HERE}"
BASE_URL="${RAHYANA_BASE_URL:-https://rahyana.ir/api/v1}"

# Validate API key
if [ "$API_KEY" = "YOUR_API_KEY_HERE" ]; then
  echo "⚠️  Warning: Using placeholder API key. Set RAHYANA_API_KEY environment variable." >&2
fi

# Sample WAV file base64 (1 second of silence)
SAMPLE_AUDIO_BASE64="UklGRjQAAABXQVZFZm10IBAAAAABAAEAQB8AAEAfAAABAAgAZGF0YQAAAAA="

echo "🚀 Testing Audio Processing with cURL"
echo "====================================="

echo ""
echo "1. Processing audio with input_audio (base64)..."
curl -X POST "${BASE_URL}/chat/completions" \
  -H "Authorization: Bearer ${API_KEY}" \
  -H "Content-Type: application/json" \
  -H "HTTP-Referer: https://example-app.com" \
  -H "X-Title: Rahyana Audio Processing Example" \
  -d "{
    \"model\": \"google/gemini-2.0-flash-001\",
    \"messages\": [
      {
        \"role\": \"user\",
        \"content\": [
          {
            \"type\": \"text\",
            \"text\": \"این فایل صوتی را رونویسی کنید و محتوای آن را توضیح دهید.\"
          },
          {
            \"type\": \"input_audio\",
            \"input_audio\": {
              \"data\": \"${SAMPLE_AUDIO_BASE64}\",
              \"format\": \"wav\"
            }
          }
        ]
      }
    ],
    \"stream\": false,
    \"temperature\": 0.7,
    \"max_tokens\": 200
  }" | jq '.' || echo "Error: Failed to parse JSON response"

echo ""
echo "✅ Audio processing example completed!"

