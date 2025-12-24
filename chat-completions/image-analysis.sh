#!/bin/bash

# Rahyana API - Image Analysis Example
# 
# This example demonstrates how to analyze images using the Rahyana API
# with base64-encoded image data.
#
# Usage:
#   Set your API key: export RAHYANA_API_KEY="your_api_key_here"
#   Run: ./image-analysis.sh

set -e  # Exit on error

# Configuration - Support environment variable or placeholder
API_KEY="${RAHYANA_API_KEY:-YOUR_API_KEY_HERE}"
BASE_URL="${RAHYANA_BASE_URL:-https://rahyana.ir/api/v1}"

# Validate API key
if [ "$API_KEY" = "YOUR_API_KEY_HERE" ]; then
  echo "⚠️  Warning: Using placeholder API key. Set RAHYANA_API_KEY environment variable." >&2
fi

# Sample base64-encoded image (1x1 pixel red PNG)
SAMPLE_IMAGE_BASE64="iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA60e6kgAAAABJRU5ErkJggg=="

echo "🚀 Testing Image Analysis with cURL"
echo "===================================="

echo ""
echo "Analyzing image..."
curl -X POST "${BASE_URL}/chat/completions" \
  -H "Authorization: Bearer ${API_KEY}" \
  -H "Content-Type: application/json" \
  -H "HTTP-Referer: https://example-app.com" \
  -H "X-Title: Rahyana Image Analysis Example" \
  -d "{
    \"model\": \"openai/gpt-4o\",
    \"messages\": [
      {
        \"role\": \"user\",
        \"content\": [
          {
            \"type\": \"text\",
            \"text\": \"این تصویر چه چیزی را نشان می‌دهد؟ جزئیات را توضیح دهید.\"
          },
          {
            \"type\": \"image_url\",
            \"image_url\": {
              \"url\": \"data:image/png;base64,${SAMPLE_IMAGE_BASE64}\"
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
echo "✅ Image analysis example completed!"

