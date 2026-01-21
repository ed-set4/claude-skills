#!/bin/bash

# Helper script to create an Instantly sequence
# Usage: ./create-sequence.sh <json-file>

set -e

# Check if JSON file argument is provided
if [ -z "$1" ]; then
    echo "Error: No JSON file provided"
    echo "Usage: ./create-sequence.sh <json-file>"
    exit 1
fi

JSON_FILE="$1"

# Check if JSON file exists
if [ ! -f "$JSON_FILE" ]; then
    echo "Error: File $JSON_FILE not found"
    exit 1
fi

# Load environment variables from .env file
if [ -f ".env" ]; then
    export $(cat .env | grep -v '^#' | xargs)
else
    echo "Error: .env file not found"
    exit 1
fi

# Check if API key is set
if [ -z "$INSTANTLY_API_KEY" ]; then
    echo "Error: INSTANTLY_API_KEY not found in .env file"
    exit 1
fi

# Make the API call
echo "Creating Instantly sequence..."
echo "Using JSON from: $JSON_FILE"
echo ""

curl -X POST "https://api.instantly.ai/api/v2/campaigns" \
  -H "Authorization: Bearer $INSTANTLY_API_KEY" \
  -H "Content-Type: application/json" \
  -d @"$JSON_FILE" \
  -w "\n\nHTTP Status: %{http_code}\n" \
  -s

echo ""
echo "Done!"
