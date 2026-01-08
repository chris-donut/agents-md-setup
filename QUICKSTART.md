# Quick Start Guide

Get up and running with the agents-md-setup plugin in minutes.

## Installation

The plugin is already installed at: `~/.claude/plugins/agents-md-setup/`

**To activate:**
1. Restart Claude Code
2. The plugin will automatically load

## Verify Installation

Run this command in Claude Code:
```
/help
```

You should see `/add-agents-md` in the list of available commands.

## Basic Usage

### Option 1: Manual Command

Run the command in any directory:
```
/add-agents-md
```

Claude will:
- Initialize git if needed
- Create AGENTS.md with your configuration
- Commit the file automatically

### Option 2: Automatic (Hook)

Just create a new repo:
```bash
git init
```

Or clone a repo:
```bash
git clone https://github.com/user/repo
```

The plugin automatically adds AGENTS.md after these commands!

## What You Get

The AGENTS.md file contains:
- Your personalized agent configuration
- Reasoning framework for Claude
- Task complexity guidelines
- Programming philosophy
- Language rules and conventions
- Plan/Code workflow instructions
- Safety protocols

All instances of "Xuanwo" in the original template are replaced with "chris".

## Testing

Run automated tests:
```bash
bash ~/.claude/plugins/agents-md-setup/scripts/test-plugin.sh
```

For manual testing, see `MANUAL_TESTING.md`.

## Troubleshooting

**Plugin not loading?**
- Restart Claude Code
- Check: `ls ~/.claude/plugins/agents-md-setup/`

**Command not found?**
- Run `/help` to verify
- Check `commands/add-agents-md.md` exists

**Network errors?**
- Plugin needs internet to fetch template
- Check connection and try again

**Hook not working?**
- Hooks only work through Claude Code, not standalone bash
- Check if AGENTS.md already exists (hook skips existing files)

## Next Steps

1. **Try it out:** Create a new project and run `/add-agents-md`
2. **Customize:** Edit AGENTS.md after creation to add your preferences
3. **Share:** Use in all your projects for consistent Claude behavior

## Support

- Report issues by creating a GitHub issue
- Check README.md for detailed documentation
- See MANUAL_TESTING.md for comprehensive testing guide
