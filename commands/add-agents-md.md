---
name: add-agents-md
description: Add or update AGENTS.md agent configuration file in the current repository
allowed-tools:
  - Bash
  - Read
  - AskUserQuestion
---

# Add AGENTS.md Configuration

Set up the AGENTS.md file in the current git repository with customized agent configuration.

## Instructions

Follow these steps to add or update the AGENTS.md file:

1. **Check current directory and git status:**
   - Use `pwd` to confirm current directory
   - Run `git rev-parse --git-dir` to check if this is a git repository
   - If not a git repository, ask user: "This is not a git repository. Should I initialize it with `git init`?"
   - If user confirms, run `git init`

2. **Check for existing AGENTS.md:**
   - Use `ls -la` to check if AGENTS.md exists in the current directory
   - If it exists, read the file to show the user what will be replaced
   - Ask user: "AGENTS.md already exists. Do you want to overwrite it with the updated template?"
   - If user says no, exit gracefully

3. **Check for uncommitted changes:**
   - Run `git status --porcelain` to check for uncommitted changes
   - If there are uncommitted changes, ask user: "You have uncommitted changes in this repository. Do you want to proceed with adding and committing AGENTS.md?"
   - If user says no, exit and suggest they commit or stash their changes first

4. **Run the setup script:**
   - If user confirmed all checks above, execute: `bash ${CLAUDE_PLUGIN_ROOT}/scripts/setup-agents-md.sh`
   - The script will fetch the template, customize it, write AGENTS.md, and commit to git
   - If the script fails, show the error message to the user
   - If it succeeds, confirm: "✓ AGENTS.md has been added and committed to your repository!"

5. **Show summary:**
   - Briefly explain what AGENTS.md does (provides agent configuration and instructions for Claude)
   - Mention the file is now tracked in git with commit message "Add agent configuration"

## Error Handling

- **Network errors**: If the script fails due to network issues, inform the user they need internet access to fetch the template
- **Permission errors**: If git operations fail, check if the user has write permissions
- **Git errors**: If commit fails, show the git error message and suggest solutions

## Tips

- This command can be run in any directory - it will initialize git if needed
- The AGENTS.md file provides customized instructions for Claude's behavior
- You can edit AGENTS.md after creation to further customize it
- The file is automatically committed, so it's part of your repository history
