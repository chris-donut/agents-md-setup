# agents-md-setup

Automatically adds and manages AGENTS.md configuration file in git repositories.

## Overview

This plugin ensures every git repository has an AGENTS.md file with customized agent configuration for Claude Code. It automatically triggers when creating new repositories and provides a manual command for existing repos.

## Features

- **Automatic setup**: Adds AGENTS.md when running `git init` or `git clone`
- **Manual command**: `/add-agents-md` to add or update AGENTS.md in existing repos
- **Smart updates**: Asks for confirmation before overwriting existing files
- **Git integration**: Automatically commits the configuration file
- **Safety checks**: Warns about uncommitted changes before committing

## Installation

### Personal Installation

This plugin is located in your Claude Code plugins directory at: `~/.claude/plugins/agents-md-setup/`

Claude Code will automatically discover and load it from your plugins directory.

### Team Installation

For team members who want to use this plugin:

1. Clone the repository into your plugins directory:
   ```bash
   cd ~/.claude/plugins/
   git clone https://github.com/chris-donut/agents-md-setup.git agents-md-setup
   ```

2. Customize your name in `scripts/setup-agents-md.sh` (line 12)

3. Make scripts executable:
   ```bash
   chmod +x ~/.claude/plugins/agents-md-setup/scripts/*.sh
   ```

4. Restart Claude Code

**See [TEAM_SETUP.md](TEAM_SETUP.md) for detailed team installation instructions.**

## Usage

### Automatic Setup

The plugin automatically adds AGENTS.md when you:
- Create a new repository with `git init`
- Clone a repository with `git clone`

### Manual Setup

Run the command in any directory:

```
/add-agents-md
```

This will:
1. Initialize git if not already a repository
2. Fetch the agent configuration template
3. Create/update AGENTS.md file
4. Commit the file to git

## How It Works

1. Fetches agent configuration from Xuanwo's template
2. Customizes it by replacing "Xuanwo" with "chris"
3. Writes the AGENTS.md file to repository root
4. Commits with message: "Add agent configuration"

## Configuration

The AGENTS.md file contains:
- User context and preferences
- Reasoning framework guidelines
- Task complexity classification
- Programming philosophy
- Language conventions
- Plan/Code workflow instructions
- Safety and risk management protocols

## Troubleshooting

**Network errors**: The plugin requires internet access to fetch the template from GitHub gist. If the fetch fails, you'll see an error message.

**Uncommitted changes**: If you have uncommitted changes in your repository, the plugin will ask for confirmation before committing AGENTS.md.

**Permission issues**: Ensure you have write access to the repository directory.

## License

MIT
