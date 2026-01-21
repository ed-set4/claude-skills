# Claude Code Skills

A collection of custom skills (slash commands) for Claude Code CLI.

## Available Skills

### instantly-new-sequence

Creates new email sequences (campaigns) in Instantly.ai using their API v2.

**Usage**: `/instantly-new-sequence [campaign-name]`

**Features**:
- Automatically loads API key from .env
- Infers campaign details from conversation context
- Supports multi-step email sequences with delays
- Includes personalization variables (firstName, companyName, etc.)
- Proper schedule configuration (business hours, weekdays)

[View Documentation](./instantly-new-sequence/README.md)

### instantly-update-sequence

Updates existing email sequences (campaigns) in Instantly.ai. Can add leads, modify email copy, change settings, or any combination.

**Usage**: `/instantly-update-sequence [campaign-name-or-id]`

**Features**:
- Intelligently infers what you want to update from context
- Add leads to campaigns (bulk upload up to 500 at once)
- Update email copy, subject lines, and content
- Modify campaign settings (schedule, timezone, name, status)
- Handle multiple update types in one command
- Search campaigns by name or use campaign ID directly

[View Documentation](./instantly-update-sequence/README.md)

## Installation

To use these skills in your Claude Code projects:

### Project-Level Installation

Copy the skill directory to your project's `.claude/skills/` folder:

```bash
# Install specific skill
cp -r instantly-new-sequence /path/to/your/project/.claude/skills/
cp -r instantly-update-sequence /path/to/your/project/.claude/skills/

# Or install all skills
cp -r instantly-* /path/to/your/project/.claude/skills/
```

### Personal Installation (Available Across All Projects)

Copy the skill directory to your personal Claude skills folder:

```bash
# Install specific skill
cp -r instantly-new-sequence ~/.claude/skills/
cp -r instantly-update-sequence ~/.claude/skills/

# Or install all skills
cp -r instantly-* ~/.claude/skills/
```

## Requirements

- Claude Code CLI
- Skills require specific API keys in your project's `.env` file (see individual skill documentation)

## Contributing

Feel free to add more skills to this repository!

## Skill Structure

Each skill follows this structure:

```
skill-name/
├── SKILL.md              # Main instructions for Claude
├── README.md             # User documentation
├── example-request.json  # Example data (if applicable)
└── scripts/              # Helper scripts (optional)
```

## Resources

- [Claude Code Documentation](https://code.claude.com/docs/)
- [Creating Skills Guide](https://code.claude.com/docs/en/slash-commands)
