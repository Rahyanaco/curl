#!/bin/bash

# Rahyana API - Streaming Chat Completion Example
# 
# This example demonstrates how to use streaming responses for real-time
# chat interactions with the Rahyana API using Server-Sent Events (SSE).
#
# Usage:
#   Set your API key: export RAHYANA_API_KEY="your_api_key_here"
#   Run: ./streaming-chat.sh

set -e  # Exit on error

# Configuration - Support environment variable or placeholder
API_KEY="${RAHYANA_API_KEY:-YOUR_API_KEY_HERE}"
BASE_URL="${RAHYANA_BASE_URL:-https://rahyana.ir/api/v1}"

# Validate API key
if [ "$API_KEY" = "YOUR_API_KEY_HERE" ]; then
  echo "⚠️  Warning: Using placeholder API key. Set RAHYANA_API_KEY environment variable." >&2
fi

echo "🚀 Testing Streaming Chat Completion with cURL"
echo "=============================================="

echo ""
echo "Streaming response:"
echo "==================="

curl -X POST "${BASE_URL}/chat/completions" \
  -H "Authorization: Bearer ${API_KEY}" \
  -H "Content-Type: application/json" \
  -H "HTTP-Referer: https://example-app.com" \
  -H "X-Title: Rahyana Streaming Example" \
  --no-buffer \
  -d '{
    "model": "openai/gpt-4o",
    "messages": [
      {
        "role": "user",
        "content": "یک داستان کوتاه درباره هوش مصنوعی بنویس"
      }
    ],
    "stream": true,
    "temperature": 0.8,
    "max_tokens": 300
  }' || echo "Error: Streaming request failed"

echo ""
echo "✅ Streaming example completed!"

