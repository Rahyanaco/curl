#!/bin/bash

# Rahyana API - Legacy Completions Example
# 
# This example demonstrates how to use the legacy completions endpoint
# for simple text completion tasks.
#
# Usage:
#   Set your API key: export RAHYANA_API_KEY="your_api_key_here"
#   Run: ./legacy-completions.sh

set -e  # Exit on error

# Configuration - Support environment variable or placeholder
API_KEY="${RAHYANA_API_KEY:-YOUR_API_KEY_HERE}"
BASE_URL="${RAHYANA_BASE_URL:-https://rahyana.ir/api/v1}"

# Validate API key
if [ "$API_KEY" = "YOUR_API_KEY_HERE" ]; then
  echo "⚠️  Warning: Using placeholder API key. Set RAHYANA_API_KEY environment variable." >&2
fi

echo "🚀 Testing Legacy Completions with cURL"
echo "======================================="

echo ""
echo "1. Basic legacy completion..."
curl -X POST "${BASE_URL}/completions" \
  -H "Authorization: Bearer ${API_KEY}" \
  -H "Content-Type: application/json" \
  -H "HTTP-Referer: https://example-app.com" \
  -H "X-Title: Rahyana Legacy Completions Example" \
  -d '{
    "model": "openai/gpt-4o",
    "prompt": "در دنیای هوش مصنوعی،",
    "max_tokens": 100,
    "temperature": 0.7,
    "stop": ["\n", "###"]
  }' | jq '.' || echo "Error: Failed to parse JSON response"

echo ""
echo "✅ Legacy completions example completed!"

