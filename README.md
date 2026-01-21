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

## Installation

To use these skills in your Claude Code projects:

### Project-Level Installation

Copy the skill directory to your project's `.claude/skills/` folder:

```bash
cp -r instantly-new-sequence /path/to/your/project/.claude/skills/
```

### Personal Installation (Available Across All Projects)

Copy the skill directory to your personal Claude skills folder:

```bash
cp -r instantly-new-sequence ~/.claude/skills/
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
