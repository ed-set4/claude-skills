#!/bin/bash

# Helper script to add leads to a campaign
# Usage: ./add-leads.sh <json-file-with-leads>

set -e

# Check if JSON file argument is provided
if [ -z "$1" ]; then
    echo "Error: No JSON file provided"
    echo "Usage: ./add-leads.sh <json-file-with-leads>"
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

echo "Adding leads to campaign..."
echo "Using JSON from: $JSON_FILE"
echo ""

# Make the API call
curl -X POST "https://api.instantly.ai/api/v2/leads" \
  -H "Authorization: Bearer $INSTANTLY_API_KEY" \
  -H "Content-Type: application/json" \
  -d @"$JSON_FILE" \
  -w "\n\nHTTP Status: %{http_code}\n" \
  -s

echo ""
echo "Done!"
