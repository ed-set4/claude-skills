#!/bin/bash

# Helper script to update a campaign
# Usage: ./update-campaign.sh <campaign-id> <json-file>

set -e

# Check if arguments are provided
if [ -z "$1" ] || [ -z "$2" ]; then
    echo "Error: Campaign ID and JSON file required"
    echo "Usage: ./update-campaign.sh <campaign-id> <json-file>"
    exit 1
fi

CAMPAIGN_ID="$1"
JSON_FILE="$2"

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

echo "Updating campaign: $CAMPAIGN_ID"
echo "Using JSON from: $JSON_FILE"
echo ""

# Make the API call
curl -X PATCH "https://api.instantly.ai/api/v2/campaigns/$CAMPAIGN_ID" \
  -H "Authorization: Bearer $INSTANTLY_API_KEY" \
  -H "Content-Type: application/json" \
  -d @"$JSON_FILE" \
  -w "\n\nHTTP Status: %{http_code}\n" \
  -s

echo ""
echo "Done!"
