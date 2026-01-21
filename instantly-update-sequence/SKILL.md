---
name: instantly-update-sequence
description: Updates an existing email sequence (campaign) in Instantly.ai. Can update email copy, add/manage leads, modify schedule settings, or any combination. Use when the user wants to modify, update, or add to an existing Instantly campaign.
disable-model-invocation: true
argument-hint: [campaign-name-or-id] (optional)
---

# Update Instantly Sequence

This skill updates an existing email sequence (campaign) in Instantly.ai using their API v2. It can handle multiple types of updates:
- Add leads to a campaign
- Update email copy/content in sequences
- Modify campaign settings (schedule, name, etc.)
- Any combination of the above

## Authentication

The Instantly.ai API key is stored in the `.env` file in the playground directory as `INSTANTLY_API_KEY`.

## Workflow Overview

1. **Find the Campaign**: Search for or identify the target campaign
2. **Determine Update Type**: Infer what the user wants to update based on context
3. **Gather Information**: Collect necessary data for the update
4. **Execute Updates**: Make the appropriate API calls
5. **Confirm Changes**: Report success and show what was updated

## API Endpoints Used

### 1. List/Search Campaigns
- **Endpoint**: `GET https://api.instantly.ai/api/v2/campaigns`
- **Parameters**:
  - `search`: Search by campaign name
  - `limit`: Number of results (default: 50)
  - `status`: Filter by status (1 = active, 2 = paused, etc.)
- **Use**: Find campaign ID from campaign name

### 2. Get Campaign Details
- **Endpoint**: `GET https://api.instantly.ai/api/v2/campaigns/{id}`
- **Use**: Get full campaign details before updating

### 3. Update Campaign (Settings/Copy)
- **Endpoint**: `PATCH https://api.instantly.ai/api/v2/campaigns/{id}`
- **Body**: JSON with fields to update
- **Can Update**:
  - `name`: Campaign name
  - `campaign_schedule`: Schedule settings (timing, days, timezone)
  - `sequences`: Email content and steps
  - `status`: Campaign status

### 4. Add Leads (Bulk)
- **Endpoint**: `POST https://api.instantly.ai/api/v2/leads`
- **Body**: Array of leads (max 500 at once)
- **Lead Structure**:
  ```json
  {
    "email": "contact@example.com",
    "first_name": "John",
    "last_name": "Doe",
    "campaign_id": "campaign-uuid",
    "custom_variables": {
      "companyName": "Acme Inc",
      "role": "CEO"
    }
  }
  ```

## Update Scenarios

### Scenario 1: Adding Leads

**User Intent**: "Add these leads to the campaign" or "Upload contacts to sequence"

**Steps**:
1. Find campaign by name or use provided ID
2. Gather lead data (from conversation, CSV mention, etc.)
3. Format leads with required fields (email, campaign_id)
4. POST to `/api/v2/leads` endpoint
5. Report how many leads were added

**Important**:
- Email is required for each lead
- Max 500 leads per request
- `custom_variables` values must be string, number, boolean, or null (no objects/arrays)
- Can include `verify_leads_on_import: true` to verify emails

### Scenario 2: Updating Email Copy

**User Intent**: "Change the subject line" or "Update email 2 in the sequence"

**Steps**:
1. Get current campaign details with GET
2. Identify which email(s) to update (step index)
3. Modify the `sequences[0].steps[n].variants[0]` fields
4. PATCH the entire campaign with updated sequences
5. Show old vs new copy

**Sequences Structure**:
```json
{
  "sequences": [
    {
      "steps": [
        {
          "type": "email",
          "delay": 0,
          "variants": [
            {
              "subject": "New subject",
              "body": "New body"
            }
          ]
        }
      ]
    }
  ]
}
```

### Scenario 3: Updating Schedule Settings

**User Intent**: "Change sending hours" or "Update timezone"

**Steps**:
1. Get current campaign details
2. Modify `campaign_schedule` object
3. PATCH campaign with updated schedule
4. Confirm new settings

**Schedule Structure**:
```json
{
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
  }
}
```

### Scenario 4: Multiple Updates

**User Intent**: "Update the subject line AND add these leads"

**Steps**:
1. Identify all update types needed
2. Execute them in order:
   - First: Update campaign settings/copy (PATCH)
   - Then: Add leads (POST)
3. Report all changes made

## Context Inference

Try to determine the update type from context:

**Leads Keywords**: "add leads", "upload contacts", "import emails", "add people", "include these contacts"

**Copy Keywords**: "change subject", "update email", "modify body", "rewrite", "fix typo", "change wording"

**Settings Keywords**: "change schedule", "update timezone", "modify timing", "change days", "rename campaign"

**If Unclear**: Ask the user what they want to update using these options:
1. Add leads to the campaign
2. Update email copy/content
3. Modify campaign settings (name, schedule, etc.)
4. Multiple updates

## Important Notes

1. **Campaign Identification**:
   - If user provides campaign name, search for it first
   - If multiple matches, show list and ask which one
   - If user provides UUID, use directly

2. **Days Field**: Cannot be empty - must specify at least one day

3. **Timezone**: Must use valid values like "America/Chicago", "America/Los_Angeles", "Etc/GMT+5"

4. **Sequences Array**: Only the first element is used. Always update `sequences[0]`

5. **Lead Limits**: Maximum 500 leads per bulk add request

6. **Custom Variables**: Values must be string, number, boolean, or null (no nested objects/arrays)

7. **Partial Updates**: PATCH only sends fields you want to change, but for sequences you need to send the complete sequences array

## Example Workflows

### Example 1: Add Leads from Context

```
User: Add john@example.com and jane@example.com to the "Product Launch" campaign

Steps:
1. Search for "Product Launch" campaign
2. Get campaign ID
3. Format leads: [
     {"email": "john@example.com", "campaign_id": "xxx"},
     {"email": "jane@example.com", "campaign_id": "xxx"}
   ]
4. POST to /api/v2/leads
5. Confirm: "Added 2 leads to Product Launch campaign"
```

### Example 2: Update Email Subject

```
User: Change the subject line of email 1 in "Summer Sale" to "Limited Time Offer"

Steps:
1. Search for "Summer Sale" campaign
2. GET campaign details
3. Update sequences[0].steps[0].variants[0].subject
4. PATCH campaign with updated sequences
5. Confirm: "Updated email 1 subject from 'X' to 'Limited Time Offer'"
```

### Example 3: Change Schedule

```
User: Update the "Q4 Outreach" campaign to only send on weekdays from 9-5 Pacific time

Steps:
1. Search for "Q4 Outreach"
2. GET campaign details
3. Update campaign_schedule with:
   - timing: {from: "09:00", to: "17:00"}
   - days: {monday: true, tuesday: true, wednesday: true, thursday: true, friday: true}
   - timezone: "America/Los_Angeles"
4. PATCH campaign
5. Confirm new schedule settings
```

## Error Handling

- **Campaign Not Found**: Search returned 0 results → Ask user to verify campaign name
- **Multiple Campaigns**: Search returned multiple → Show list, ask user to choose
- **Invalid Lead Data**: Missing email → Skip lead and report issue
- **API Rate Limit**: 429 error → Wait and retry or inform user
- **Invalid Timezone**: 400 error about timezone → Use "America/Chicago" as fallback

## API Documentation References

- Main API docs: https://developer.instantly.ai/
- Campaign endpoints: https://developer.instantly.ai/api/v2/campaign
- Lead endpoints: https://developer.instantly.ai/api/v2/lead
- Interactive explorer: https://developer.instantly.ai/api/v2