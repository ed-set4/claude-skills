#!/bin/bash

# Helper script to get a specific campaign's details
# Usage: ./get-campaign.sh <campaign-id>

set -e

# Check if campaign ID is provided
if [ -z "$1" ]; then
    echo "Error: Campaign ID required"
    echo "Usage: ./get-campaign.sh <campaign-id>"
    exit 1
fi

CAMPAIGN_ID="$1"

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

echo "Getting campaign details for: $CAMPAIGN_ID"
echo ""

# Make the API call
curl -X GET "https://api.instantly.ai/api/v2/campaigns/$CAMPAIGN_ID" \
  -H "Authorization: Bearer $INSTANTLY_API_KEY" \
  -H "Content-Type: application/json" \
  -s | jq '.'

echo ""
echo "Done!"
