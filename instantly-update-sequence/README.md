# Instantly Update Sequence Skill

This skill enables Claude to update existing email sequences (campaigns) in Instantly.ai using their API v2. It supports multiple types of updates including adding leads, modifying email copy, and changing campaign settings.

## Files

- **SKILL.md** - Main skill instructions that Claude uses
- **README.md** - This file
- **examples/** - Example request files for different update types

## Usage

### Using the Slash Command

Simply invoke the skill with:

```
/instantly-update-sequence
```

Or with a campaign name:

```
/instantly-update-sequence Product Launch Outreach
```

### What Can Be Updated

1. **Add Leads**: Add contacts to an existing campaign
2. **Update Email Copy**: Modify subject lines, body content, or entire email steps
3. **Modify Settings**: Change schedule, timezone, campaign name, or status
4. **Multiple Updates**: Any combination of the above

## Example Use Cases

### Adding Leads

```
User: Add these contacts to the "Agency Outreach" campaign:
- john@example.com (John Smith, CEO at Acme)
- jane@doe.com (Jane Doe, CTO at TechCo)

/instantly-update-sequence
```

Claude will:
1. Find the "Agency Outreach" campaign
2. Format the leads with campaign_id
3. Add them via the bulk leads endpoint
4. Confirm success

### Updating Email Content

```
User: In the "Product Launch" campaign, change email 2's subject to "Following up on our product launch"

/instantly-update-sequence Product Launch
```

Claude will:
1. Get the campaign details
2. Update the subject line for step 1 (0-indexed)
3. Patch the campaign
4. Show the old vs new subject

### Changing Schedule

```
User: Update the "Q1 Campaign" to only send Monday-Friday, 9am-5pm Eastern time

/instantly-update-sequence Q1 Campaign
```

Claude will:
1. Find the campaign
2. Update the schedule settings
3. Confirm the new timing

### Multiple Updates

```
User: For the "Cold Outreach" campaign:
1. Change the first email subject to "Quick question"
2. Add bob@company.com to the campaign

/instantly-update-sequence
```

Claude will handle both updates in sequence.

## Context-Aware Updates

Claude will try to infer what you want to update based on your conversation. Keywords it looks for:

- **Leads**: "add leads", "upload contacts", "import", "add people"
- **Copy**: "change subject", "update email", "modify body", "rewrite"
- **Settings**: "change schedule", "update timezone", "rename campaign"

If it's unclear, Claude will ask what you want to update.

## API Details

### Endpoints Used

1. **List Campaigns**: `GET /api/v2/campaigns?search={name}`
2. **Get Campaign**: `GET /api/v2/campaigns/{id}`
3. **Update Campaign**: `PATCH /api/v2/campaigns/{id}`
4. **Add Leads**: `POST /api/v2/leads`

### Authentication

Uses `INSTANTLY_API_KEY` from `.env` file with Bearer token authentication.

## Important Limits & Rules

- **Max Leads per Request**: 500
- **Custom Variables**: Values must be string, number, boolean, or null (no objects/arrays)
- **Sequences**: Only the first element in the sequences array is used
- **Days Field**: Must have at least one day specified
- **Timezone**: Must use valid IANA timezone (e.g., "America/Chicago")

## Troubleshooting

### Campaign Not Found
- Verify the campaign name is correct
- Check if the campaign exists in Instantly
- Try searching with partial name

### Invalid Lead Format
- Ensure each lead has an email field
- Check that custom_variables values are valid types
- Verify campaign_id is included

### Schedule Update Fails
- Ensure days object has at least one day set to true
- Use valid timezone from IANA database
- Check timing format is "HH:MM"

### PATCH Fails
- When updating sequences, send the complete sequences array
- Ensure all required fields are present
- Check for valid JSON structure

## Resources

- [Instantly API Documentation](https://developer.instantly.ai/)
- [Interactive API Explorer](https://developer.instantly.ai/api/v2)
- [Campaign Endpoint Docs](https://developer.instantly.ai/api/v2/campaign)
- [Lead Endpoint Docs](https://developer.instantly.ai/api/v2/lead)
