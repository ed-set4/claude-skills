---
name: instantly-new-sequence
description: Creates a new email sequence (campaign) in Instantly.ai. Use when the user wants to create an email campaign, outreach sequence, or follow-up sequence in Instantly.
disable-model-invocation: true
argument-hint: [campaign-name] (optional)
---

# Create Instantly Sequence

This skill creates a new email sequence (campaign) in Instantly.ai using their API v2.

## Authentication

The Instantly.ai API key is stored in the `.env` file in the playground directory as `INSTANTLY_API_KEY`.

## API Information

- **Endpoint**: `POST https://api.instantly.ai/api/v2/campaigns`
- **Authentication**: Bearer token (use the API key from .env)
- **Headers**:
  - `Authorization: Bearer <API_KEY>`
  - `Content-Type: application/json`

## Required Parameters

Try to infer these from the conversation context. If you cannot determine them, ask the user:

1. **Campaign Name** (`name`): The name of the campaign/sequence
2. **Email Steps** (`sequences[0].steps`): Array of email steps in the sequence
   - Each step must have:
     - `type`: Always "email" (only supported type)
     - `delay`: Number of days to wait before sending (0 for first email)
     - `variants`: Array of email variants with:
       - `subject`: Email subject line (can use variables like {{firstName}})
       - `body`: Email body content (can use variables like {{firstName}}, {{lastName}}, {{companyName}}, etc.)

## Optional Parameters

These have reasonable defaults but can be customized:

1. **Schedule** (`campaign_schedule`):
   - `schedules[0].name`: Schedule name (default: "Default Schedule")
   - `schedules[0].timing.from`: Start time (default: "09:00")
   - `schedules[0].timing.to`: End time (default: "17:00")
   - `schedules[0].timezone`: Timezone (default: "America/Chicago") - must be from accepted values
   - `schedules[0].days`: Days of week - REQUIRED, must have at least one day. Default: monday through friday

## Example Request Body

```json
{
  "name": "Outbound Campaign",
  "campaign_schedule": {
    "schedules": [
      {
        "name": "Business Hours",
        "timing": {
          "from": "09:00",
          "to": "17:00"
        },
        "days": {
          "monday": true,
          "tuesday": true,
          "wednesday": true,
          "thursday": true,
          "friday": true
        },
        "timezone": "America/Chicago"
      }
    ]
  },
  "sequences": [
    {
      "steps": [
        {
          "type": "email",
          "delay": 0,
          "variants": [
            {
              "subject": "Quick question for {{firstName}}",
              "body": "Hi {{firstName}},\n\nI noticed {{companyName}} and thought you might be interested in...\n\nBest,\nYour Name"
            }
          ]
        },
        {
          "type": "email",
          "delay": 3,
          "variants": [
            {
              "subject": "Following up",
              "body": "Hi {{firstName}},\n\nJust wanted to follow up on my previous email...\n\nBest,\nYour Name"
            }
          ]
        }
      ]
    }
  ]
}
```

## Important Notes

1. **Variables**: Instantly supports personalization variables like `{{firstName}}`, `{{lastName}}`, `{{companyName}}`, `{{email}}`, and custom variables
2. **Sequences Array**: Although this is an array, only the first element is used. Always provide exactly one sequence object
3. **Step Type**: Must always be "email" - it's the only supported type currently
4. **Delay**: First email should have delay: 0, subsequent emails should have appropriate delay in days
5. **Days Field**: CRITICAL - The `days` field cannot be empty. Must specify at least one day (e.g., `{"monday": true, "tuesday": true, ...}`)
6. **Timezone**: Must use accepted timezone values (e.g., "America/Chicago", "America/Los_Angeles", "Etc/GMT+5"). Some common timezones like "America/New_York" may not work - test with "America/Chicago" for Central Time

## Workflow

When this skill is invoked:

1. **Load API Key**: Read the `INSTANTLY_API_KEY` from the `.env` file in the playground directory
2. **Gather Information**: Try to determine campaign details from the conversation context:
   - Look for campaign name, email content, subject lines, follow-up timing
   - Check if the user has mentioned specific email templates or sequences
   - If not enough context, ask the user for:
     - Campaign name
     - Number of emails in sequence
     - Subject and body for each email
     - Delay between emails (in days)
3. **Create Request**: Build the JSON request body following the structure above
4. **Make API Call**: Use curl to POST to the Instantly API
5. **Handle Response**:
   - On success: Confirm the campaign was created and provide the campaign ID
   - On error: Show the error message and help troubleshoot

## Example Usage

```
User: Create a new sequence in Instantly called "Product Launch Outreach" with 2 emails
```

You should:
1. Read the API key from .env
2. Ask for the email content if not provided
3. Create a sequence with appropriate defaults
4. Execute the API call
5. Confirm success

## API Documentation

For reference, the full Instantly API v2 documentation is available at:
- Main docs: https://developer.instantly.ai/
- Campaign endpoint: https://developer.instantly.ai/api/v2/campaign
- Interactive API explorer: https://developer.instantly.ai/api/v2
