# Instantly New Sequence Skill

This skill enables Claude to create new email sequences (campaigns) in Instantly.ai using their API v2.

## Files

- **SKILL.md** - Main skill instructions that Claude uses
- **example-request.json** - Example JSON request showing the expected format
- **create-sequence.sh** - Helper bash script to make API calls (optional)
- **README.md** - This file

## Usage

### Using the Slash Command

Simply invoke the skill with:

```
/instantly-new-sequence
```

Or with a campaign name:

```
/instantly-new-sequence Product Launch Outreach
```

Claude will:
1. Load the API key from `.env`
2. Try to infer campaign details from the conversation context
3. Ask for any missing information (email content, subject lines, etc.)
4. Create the sequence in Instantly
5. Confirm success and provide the campaign ID

### Context-Aware Creation

Claude can extract sequence information from your conversation. For example:

```
I need to create an outreach campaign called "Agency Outreach" with 3 emails:

Email 1 (immediate):
Subject: Quick question about [pain point]
Body: Hi {{firstName}}, noticed your agency and wanted to reach out...

Email 2 (3 days later):
Subject: Following up
Body: Hi {{firstName}}, just circling back...

Email 3 (5 days after email 2):
Subject: Final follow-up
Body: Hi {{firstName}}, this will be my last email...

/instantly-new-sequence
```

Claude will parse this information and create the sequence without asking additional questions.

## API Details

- **Endpoint**: `POST https://api.instantly.ai/api/v2/campaigns`
- **Authentication**: Bearer token from `INSTANTLY_API_KEY` in `.env`
- **Documentation**: https://developer.instantly.ai/

## Variables Supported

Instantly supports these personalization variables:
- `{{firstName}}` - Contact's first name
- `{{lastName}}` - Contact's last name
- `{{email}}` - Contact's email
- `{{companyName}}` - Contact's company
- Custom variables can also be used

## Example Request Structure

See `example-request.json` for a complete example, but here's the basic structure:

```json
{
  "name": "Campaign Name",
  "campaign_schedule": {
    "schedules": [{
      "name": "Business Hours",
      "timing": { "from": "09:00", "to": "17:00" },
      "days": {
        "monday": true,
        "tuesday": true,
        "wednesday": true,
        "thursday": true,
        "friday": true
      },
      "timezone": "America/Chicago"
    }]
  },
  "sequences": [{
    "steps": [
      {
        "type": "email",
        "delay": 0,
        "variants": [{
          "subject": "Subject line",
          "body": "Email body"
        }]
      }
    ]
  }]
}
```

## Troubleshooting

### API Key Not Found
Make sure `INSTANTLY_API_KEY` exists in the `.env` file in the playground directory.

### Invalid Request
Check that:
- Email steps have `type: "email"` (only supported type)
- First email has `delay: 0`
- Sequences array has exactly one element
- All required fields are present
- **Days field is not empty** - must have at least one day specified
- **Timezone is valid** - use values like "America/Chicago" (not "America/New_York")

### Rate Limits
Instantly API v2 has rate limits. If you get a 429 error, wait a moment and try again.

## Resources

- [Instantly API Documentation](https://developer.instantly.ai/)
- [Interactive API Explorer](https://developer.instantly.ai/api/v2)
- [Campaign Endpoint Docs](https://developer.instantly.ai/api/v2/campaign)
