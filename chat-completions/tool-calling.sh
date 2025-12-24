#!/bin/bash

# Rahyana API - Tool Calling Example
# 
# This example demonstrates how to use tool calling functionality with the Rahyana API
# to enable the AI to call external functions and tools.
#
# Usage:
#   Set your API key: export RAHYANA_API_KEY="your_api_key_here"
#   Run: ./tool-calling.sh

set -e  # Exit on error

# Configuration - Support environment variable or placeholder
API_KEY="${RAHYANA_API_KEY:-YOUR_API_KEY_HERE}"
BASE_URL="${RAHYANA_BASE_URL:-https://rahyana.ir/api/v1}"

# Validate API key
if [ "$API_KEY" = "YOUR_API_KEY_HERE" ]; then
  echo "⚠️  Warning: Using placeholder API key. Set RAHYANA_API_KEY environment variable." >&2
fi

echo "🚀 Testing Tool Calling with cURL"
echo "=================================="

echo ""
echo "Requesting tool calls..."
curl -X POST "${BASE_URL}/chat/completions" \
  -H "Authorization: Bearer ${API_KEY}" \
  -H "Content-Type: application/json" \
  -H "HTTP-Referer: https://example-app.com" \
  -H "X-Title: Rahyana Tool Calling Example" \
  -d '{
    "model": "openai/gpt-4o",
    "messages": [
      {
        "role": "user",
        "content": "آب و هوای تهران چطور است؟ همچنین 15 + 27 را محاسبه کنید و زمان فعلی را بگویید."
      }
    ],
    "tools": [
      {
        "type": "function",
        "function": {
          "name": "get_weather",
          "description": "دریافت اطلاعات آب و هوا برای یک شهر",
          "parameters": {
            "type": "object",
            "properties": {
              "location": {
                "type": "string",
                "description": "نام شهر"
              }
            },
            "required": ["location"]
          }
        }
      },
      {
        "type": "function",
        "function": {
          "name": "calculate",
          "description": "محاسبه عبارت ریاضی",
          "parameters": {
            "type": "object",
            "properties": {
              "expression": {
                "type": "string",
                "description": "عبارت ریاضی برای محاسبه"
              }
            },
            "required": ["expression"]
          }
        }
      },
      {
        "type": "function",
        "function": {
          "name": "get_time",
          "description": "دریافت زمان و تاریخ فعلی",
          "parameters": {
            "type": "object",
            "properties": {},
            "required": []
          }
        }
      }
    ],
    "tool_choice": "auto",
    "stream": false,
    "temperature": 0.7,
    "max_tokens": 500
  }' | jq '.' || echo "Error: Failed to parse JSON response"

echo ""
echo "✅ Tool calling example completed!"

