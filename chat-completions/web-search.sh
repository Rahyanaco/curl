#!/bin/bash

# Rahyana API - Web Search Example
# 
# This example demonstrates how to use web search functionality with the Rahyana API
# for getting real-time information from the internet.
#
# Usage:
#   Set your API key: export RAHYANA_API_KEY="your_api_key_here"
#   Run: ./web-search.sh

set -e  # Exit on error

# Configuration - Support environment variable or placeholder
API_KEY="${RAHYANA_API_KEY:-YOUR_API_KEY_HERE}"
BASE_URL="${RAHYANA_BASE_URL:-https://rahyana.ir/api/v1}"

# Validate API key
if [ "$API_KEY" = "YOUR_API_KEY_HERE" ]; then
  echo "⚠️  Warning: Using placeholder API key. Set RAHYANA_API_KEY environment variable." >&2
fi

echo "🚀 Testing Web Search with cURL"
echo "==============================="

echo ""
echo "Performing web search..."
curl -X POST "${BASE_URL}/chat/completions" \
  -H "Authorization: Bearer ${API_KEY}" \
  -H "Content-Type: application/json" \
  -H "HTTP-Referer: https://example-app.com" \
  -H "X-Title: Rahyana Web Search Example" \
  -d '{
    "model": "google/gemini-2.0-flash-001",
    "messages": [
      {
        "role": "user",
        "content": "آخرین اخبار درباره هوش مصنوعی در سال 2024 چیست؟"
      }
    ],
    "web_search_options": {
      "search": true
    },
    "stream": false,
    "temperature": 0.7,
    "max_tokens": 300
  }' | jq '.' || echo "Error: Failed to parse JSON response"

echo ""
echo "✅ Web search example completed!"

