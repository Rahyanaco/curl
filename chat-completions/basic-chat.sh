#!/bin/bash

# Rahyana API - Basic Chat Completion Example
# 
# This example demonstrates how to send a simple text message to the Rahyana API
# and receive a response using the chat completions endpoint.
#
# Usage:
#   Set your API key: export RAHYANA_API_KEY="your_api_key_here"
#   Run: ./basic-chat.sh

set -e  # Exit on error

# تنظیمات - Support environment variable or placeholder
API_KEY="${RAHYANA_API_KEY:-YOUR_API_KEY_HERE}"  # کلید API خود را اینجا قرار دهید یا از متغیر محیطی RAHYANA_API_KEY استفاده کنید
BASE_URL="${RAHYANA_BASE_URL:-https://rahyana.ir/api/v1}"

# Validate API key
if [ "$API_KEY" = "YOUR_API_KEY_HERE" ]; then
  echo "⚠️  Warning: Using placeholder API key. Set RAHYANA_API_KEY environment variable." >&2
fi

echo "🚀 Testing Rahyana API with cURL"
echo "================================"

# Basic Chat Completion
# Note: Comments removed from JSON - JSON does not support comments
echo ""
echo "1. Testing basic chat completion..."
curl -X POST "${BASE_URL}/chat/completions" \
  -H "Authorization: Bearer ${API_KEY}" \
  -H "Content-Type: application/json" \
  -H "HTTP-Referer: https://example-app.com" \
  -H "X-Title: Rahyana API Example" \
  -d '{
    "model": "openai/gpt-4o",
    "messages": [
      {
        "role": "user",
        "content": "سلام! چطور می‌تونم از API شما استفاده کنم؟"
      }
    ],
    "stream": false,
    "temperature": 0.7,
    "max_tokens": 150
  }' | jq '.' || echo "Error: Failed to parse JSON response"

echo ""
echo "2. Testing streaming chat completion..."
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
echo "3. Testing image analysis..."
curl -X POST "${BASE_URL}/chat/completions" \
  -H "Authorization: Bearer ${API_KEY}" \
  -H "Content-Type: application/json" \
  -H "HTTP-Referer: https://example-app.com" \
  -H "X-Title: Rahyana Image Analysis Example" \
  -d '{
    "model": "openai/gpt-4o",
    "messages": [
      {
        "role": "user",
        "content": [
          {
            "type": "text",
            "text": "این تصویر چه چیزی را نشان می‌دهد؟"
          },
          {
            "type": "image_url",
            "image_url": {
              "url": "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA60e6kgAAAABJRU5ErkJggg=="
            }
          }
        ]
      }
    ],
    "stream": false,
    "temperature": 0.7,
    "max_tokens": 200
  }' | jq '.' || echo "Error: Failed to parse JSON response"

echo ""
echo "4. Testing web search..."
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
echo "5. Testing JSON mode..."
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
        "content": "یک شیء JSON معتبر با ساختار زیر برگردانید: {\"name\": \"علی احمدی\", \"age\": 30, \"job\": \"برنامه‌نویس\"}. هیچ متن اضافی قبل یا بعد از JSON ننویسید."
      }
    ],
    "response_format": {
      "type": "json_object"
    },
    "stream": false,
    "temperature": 0.1,
    "max_tokens": 100
  }' | jq '.' || echo "Error: Failed to parse JSON response"

echo ""
echo "✅ All cURL examples completed!"
