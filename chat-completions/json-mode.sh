#!/bin/bash

# Rahyana API - JSON Mode Example
# 
# This example demonstrates how to use JSON mode with the Rahyana API
# to get structured JSON responses from the AI.
#
# Usage:
#   Set your API key: export RAHYANA_API_KEY="your_api_key_here"
#   Run: ./json-mode.sh

set -e  # Exit on error

# Configuration - Support environment variable or placeholder
API_KEY="${RAHYANA_API_KEY:-YOUR_API_KEY_HERE}"
BASE_URL="${RAHYANA_BASE_URL:-https://rahyana.ir/api/v1}"

# Validate API key
if [ "$API_KEY" = "YOUR_API_KEY_HERE" ]; then
  echo "⚠️  Warning: Using placeholder API key. Set RAHYANA_API_KEY environment variable." >&2
fi

echo "🚀 Testing JSON Mode with cURL"
echo "=============================="

echo ""
echo "Requesting JSON response..."
curl -X POST "${BASE_URL}/chat/completions" \
  -H "Authorization: Bearer ${API_KEY}" \
  -H "Content-Type: application/json" \
  -H "HTTP-Referer: https://example-app.com" \
  -H "X-Title: Rahyana JSON Mode Example" \
  -d '{
    "model": "google/gemini-2.0-flash-001",
    "messages": [
      {
        "role": "user",
        "content": "یک شیء JSON معتبر با ساختار زیر برگردانید: {\"name\": \"علی احمدی\", \"age\": 30, \"job\": \"برنامه‌نویس\", \"skills\": [\"JavaScript\", \"Python\", \"React\"], \"location\": \"تهران\"}. هیچ متن اضافی قبل یا بعد از JSON ننویسید."
      }
    ],
    "response_format": {
      "type": "json_object"
    },
    "stream": false,
    "temperature": 0.1,
    "max_tokens": 200
  }' | jq '.' || echo "Error: Failed to parse JSON response"

echo ""
echo "✅ JSON mode example completed!"

