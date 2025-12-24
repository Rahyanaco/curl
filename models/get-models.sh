#!/bin/bash

# Rahyana API - Get Models Example
# 
# This example demonstrates how to retrieve the list of available models
# from the Rahyana API.
#
# Usage:
#   Set your API key: export RAHYANA_API_KEY="your_api_key_here"
#   Run: ./get-models.sh

set -e  # Exit on error

# Configuration - Support environment variable or placeholder
API_KEY="${RAHYANA_API_KEY:-YOUR_API_KEY_HERE}"
BASE_URL="${RAHYANA_BASE_URL:-https://rahyana.ir/api/v1}"

# Validate API key
if [ "$API_KEY" = "YOUR_API_KEY_HERE" ]; then
  echo "⚠️  Warning: Using placeholder API key. Set RAHYANA_API_KEY environment variable." >&2
fi

echo "🚀 Testing Get Models with cURL"
echo "==============================="

echo ""
echo "Getting all available models..."
curl -X GET "${BASE_URL}/models" \
  -H "Authorization: Bearer ${API_KEY}" \
  -H "Content-Type: application/json" \
  -H "HTTP-Referer: https://example-app.com" \
  -H "X-Title: Rahyana Models Example" \
  | jq '.' || echo "Error: Failed to parse JSON response"

echo ""
echo "✅ Get models example completed!"

