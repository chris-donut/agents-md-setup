# GitHub Setup Guide

Follow these steps to share the plugin with your team via GitHub.

## Step 1: Create GitHub Repository

1. Go to [https://github.com/new](https://github.com/new)
2. Fill in repository details:
   - **Repository name:** `agents-md-setup`
   - **Description:** "Claude Code plugin for automatic AGENTS.md configuration management"
   - **Visibility:** Choose Public or Private based on your needs
   - **DO NOT** initialize with README, .gitignore, or license (we already have these)
3. Click "Create repository"

## Step 2: Push to GitHub

After creating the repo, run these commands in your terminal:

```bash
cd ~/.claude/plugins/agents-md-setup

# Add GitHub remote (replace USERNAME with your GitHub username)
git remote add origin https://github.com/USERNAME/agents-md-setup.git

# Push to GitHub
git branch -M main
git push -u origin main
```

**Example:**
```bash
git remote add origin https://github.com/chrissmith/agents-md-setup.git
git branch -M main
git push -u origin main
```

## Step 3: Update Team Setup Instructions

After pushing, update `TEAM_SETUP.md` with your actual repository URL:

1. Edit `TEAM_SETUP.md`
2. Replace `[YOUR_REPO_URL_HERE]` with your actual URL
3. Commit and push the change:
   ```bash
   git add TEAM_SETUP.md
   git commit -m "Update repository URL in team setup guide"
   git push
   ```

## Step 4: Share with Your Team

Send your team the repository URL and point them to the setup instructions:

**Email/Message template:**

> Hi team!
>
> I've created a Claude Code plugin that automatically adds AGENTS.md configuration to our repos.
>
> **Installation:**
> ```bash
> cd ~/.claude/plugins/
> git clone https://github.com/USERNAME/agents-md-setup.git
> cd agents-md-setup
> # Edit scripts/setup-agents-md.sh line 12 to change "chris" to your name
> chmod +x scripts/*.sh
> # Restart Claude Code
> ```
>
> Full setup guide: https://github.com/USERNAME/agents-md-setup/blob/main/TEAM_SETUP.md
>
> After installing, the plugin will automatically add AGENTS.md whenever you run `git init` or `git clone`, or you can run `/add-agents-md` manually.

## Optional: Add Repository Topics

On your GitHub repository page:

1. Click the gear icon ⚙️ next to "About"
2. Add topics: `claude-code`, `claude-plugin`, `automation`, `git`, `agents`
3. Save

This helps others discover your plugin!

## Optional: Enable Issues

If you want your team to report bugs or suggest features:

1. Go to repository Settings
2. Check "Issues" under Features
3. Team members can now submit issues

## Updating the Plugin

When you make changes:

```bash
cd ~/.claude/plugins/agents-md-setup
# Make your changes
git add .
git commit -m "Description of changes"
git push
```

Team members can update with:
```bash
cd ~/.claude/plugins/agents-md-setup
git pull
# Restart Claude Code
```

## Repository Settings Recommendations

### For Private Teams:
- Set repository to **Private**
- Add team members as collaborators
- Use branch protection on `main`

### For Open Source:
- Set repository to **Public**
- Add a good README (already included ✓)
- Add LICENSE file (MIT license already included ✓)
- Consider adding CONTRIBUTING.md guidelines
- Enable Discussions for community questions

## Troubleshooting

### Authentication Issues

If you get authentication errors when pushing:

**HTTPS (easier):**
```bash
# GitHub will prompt for username and password
# Use a Personal Access Token as password
# Create token at: https://github.com/settings/tokens
```

**SSH (recommended):**
```bash
# Set up SSH keys first: https://docs.github.com/en/authentication/connecting-to-github-with-ssh
# Then use SSH URL:
git remote set-url origin git@github.com:USERNAME/agents-md-setup.git
```

### Branch Name Issues

If you get "error: src refspec main does not match any":

```bash
git branch -M main  # Rename current branch to main
git push -u origin main
```

### Permission Denied

If you get "Permission denied" errors:

1. Verify you're logged into GitHub
2. Check you have write access to the repository
3. Try re-authenticating with `gh auth login` if using GitHub CLI

## Next Steps

After pushing to GitHub:

- ✅ Share the repo URL with your team
- ✅ Point them to TEAM_SETUP.md for installation
- ✅ Consider creating a release/tag for stable versions
- ✅ Document any team-specific conventions
- ✅ Set up branch protection if needed

## Quick Reference

**Create repo:** https://github.com/new

**Push to GitHub:**
```bash
cd ~/.claude/plugins/agents-md-setup
git remote add origin https://github.com/USERNAME/agents-md-setup.git
git push -u origin main
```

**Team installs with:**
```bash
git clone https://github.com/USERNAME/agents-md-setup.git ~/.claude/plugins/agents-md-setup
```

That's it! Your plugin is now shared and ready for team collaboration! 🚀
