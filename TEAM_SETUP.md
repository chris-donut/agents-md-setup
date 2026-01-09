# Team Setup Guide

This guide explains how team members can install and customize the agents-md-setup plugin.

## For Team Members: Installation

### Step 1: Clone the Plugin

Clone this repository into your Claude Code plugins directory:

```bash
cd ~/.claude/plugins/
git clone https://github.com/chris-donut/agents-md-setup.git agents-md-setup
```

Replace `https://github.com/chris-donut/agents-md-setup.git` with the actual GitHub repository URL.

### Step 2: Customize Your Name

Edit the setup script to use your name instead of "chris":

```bash
cd ~/.claude/plugins/agents-md-setup
nano scripts/setup-agents-md.sh
```

Find line 12 and change:
```bash
NEW_NAME="chris"
```

To your name:
```bash
NEW_NAME="alice"  # or whatever your name is
```

Save and exit (Ctrl+X, then Y, then Enter in nano).

### Step 3: Make Scripts Executable

Ensure scripts have execute permissions:

```bash
chmod +x scripts/*.sh
```

### Step 4: Restart Claude Code

Restart Claude Code to load the plugin. The plugin will now be available!

### Step 5: Verify Installation

In Claude Code, run:
```
/help
```

You should see `/add-agents-md` in the list of available commands.

---

## Quick Test

Test the plugin in a new directory:

```bash
mkdir ~/test-agents-plugin
cd ~/test-agents-plugin
```

Then in Claude Code:
```
/add-agents-md
```

You should see your name in the generated AGENTS.md file!

---

## How It Works

Once installed, the plugin:

- **Automatically adds AGENTS.md** when you run `git init` or `git clone`
- **Manual command** `/add-agents-md` to add it to existing repos
- **Replaces "Xuanwo"** in the template with your configured name
- **Commits the file** automatically to git

---

## Customization Options

### Change the Template Source

If you want to use a different AGENTS.md template, edit line 9 in `scripts/setup-agents-md.sh`:

```bash
GIST_RAW_URL="https://gist.githubusercontent.com/YOUR_USERNAME/YOUR_GIST_ID/raw/COMMIT_HASH/AGENTS.md"
```

### Disable Auto-Commit

If you prefer to commit AGENTS.md manually, you can comment out the git commit section in `scripts/setup-agents-md.sh` (lines 79-83).

---

## Troubleshooting

### Plugin Not Loading

**Problem:** `/add-agents-md` command not found

**Solution:**
1. Verify plugin location: `ls ~/.claude/plugins/agents-md-setup/`
2. Check for `.claude-plugin/plugin.json` file
3. Restart Claude Code
4. Run `/help` to verify

### Script Permission Denied

**Problem:** "Permission denied" when running the script

**Solution:**
```bash
chmod +x ~/.claude/plugins/agents-md-setup/scripts/*.sh
```

### Wrong Name in AGENTS.md

**Problem:** AGENTS.md still shows "chris" instead of your name

**Solution:**
1. Verify you edited `scripts/setup-agents-md.sh` line 12
2. Make sure you saved the file after editing
3. Test with a fresh directory

### Network Errors

**Problem:** "Failed to fetch template from gist"

**Solution:**
- Check your internet connection
- Verify the gist URL is accessible
- Try accessing the URL in a browser

### Hook Not Triggering

**Problem:** AGENTS.md not created automatically on `git init`

**Solution:**
- Hooks only work when commands are run through Claude Code
- Check if AGENTS.md already exists (hook skips existing files)
- Verify `hooks/hooks.json` exists and is valid JSON

---

## Updating the Plugin

When the plugin is updated, team members can pull the latest changes:

```bash
cd ~/.claude/plugins/agents-md-setup
git pull origin main
```

**Note:** After pulling updates, re-apply your name customization in `scripts/setup-agents-md.sh` if it was overwritten.

---

## Contributing

If you have improvements or bug fixes:

1. Fork the repository
2. Make your changes
3. Test thoroughly with `bash scripts/test-plugin.sh`
4. Submit a pull request

---

## Support

For issues or questions:
- Check the main [README.md](README.md) for detailed documentation
- Review [MANUAL_TESTING.md](MANUAL_TESTING.md) for testing procedures
- Report bugs via GitHub issues

---

## Team-Wide Configuration

If your team wants a consistent setup:

1. **Agree on a template source** - Use the same gist URL
2. **Document conventions** - Add to this file or create CONVENTIONS.md
3. **Share updates** - Use git tags/releases for stable versions
4. **Coordinate changes** - Use PRs for major updates

---

## Quick Reference

**Install:**
```bash
cd ~/.claude/plugins/
git clone [REPO_URL] agents-md-setup
cd agents-md-setup
# Edit scripts/setup-agents-md.sh line 12 with your name
chmod +x scripts/*.sh
# Restart Claude Code
```

**Update:**
```bash
cd ~/.claude/plugins/agents-md-setup
git pull origin main
# Re-apply name customization if needed
# Restart Claude Code
```

**Test:**
```bash
bash ~/.claude/plugins/agents-md-setup/scripts/test-plugin.sh
```

**Use:**
```
/add-agents-md
```
or just `git init` / `git clone` and it happens automatically!
