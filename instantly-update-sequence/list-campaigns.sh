#!/bin/bash

# Helper script to list/search Instantly campaigns
# Usage: ./list-campaigns.sh [search-term]

set -e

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

# Build URL with optional search parameter
BASE_URL="https://api.instantly.ai/api/v2/campaigns"

if [ -n "$1" ]; then
    URL="${BASE_URL}?search=${1}&limit=50"
    echo "Searching campaigns for: $1"
else
    URL="${BASE_URL}?limit=50"
    echo "Listing all campaigns..."
fi

echo ""

# Make the API call
curl -X GET "$URL" \
  -H "Authorization: Bearer $INSTANTLY_API_KEY" \
  -H "Content-Type: application/json" \
  -s | jq '.'

echo ""
echo "Done!"
