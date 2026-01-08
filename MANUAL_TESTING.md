# Manual Testing Guide for Claude Code Integration

This guide covers testing the plugin's integration with Claude Code (command and hook functionality).

**Prerequisites:**
- Restart Claude Code to load the plugin
- Verify plugin is loaded: Check if `/add-agents-md` appears in available commands

---

## Test 1: Manual Command in New Directory

**Objective:** Test `/add-agents-md` command from scratch

**Steps:**
1. Create a new test directory:
   ```bash
   mkdir ~/test-command-1
   cd ~/test-command-1
   ```

2. In Claude Code, run:
   ```
   /add-agents-md
   ```

3. Claude should:
   - Ask if you want to initialize git (since it's not a git repo)
   - After you confirm, run `git init`
   - Fetch the template and create AGENTS.md
   - Commit the file

**Expected Result:**
- ✓ AGENTS.md file created in the directory
- ✓ File contains "chris" instead of "Xuanwo"
- ✓ Git repo initialized
- ✓ File committed with message "Add agent configuration"

**Verify:**
```bash
cat AGENTS.md | grep "chris"  # Should find "chris"
cat AGENTS.md | grep "Xuanwo" # Should find nothing
git log --oneline              # Should show commit
```

---

## Test 2: Manual Command with Existing AGENTS.md

**Objective:** Test overwrite confirmation

**Steps:**
1. Create a directory with existing AGENTS.md:
   ```bash
   mkdir ~/test-command-2
   cd ~/test-command-2
   git init
   echo "# My custom agents" > AGENTS.md
   git add AGENTS.md
   git commit -m "Initial commit"
   ```

2. In Claude Code, run:
   ```
   /add-agents-md
   ```

3. Claude should:
   - Detect existing AGENTS.md
   - Read the file and show you the content
   - Ask if you want to overwrite it

**Expected Result:**
- ✓ Claude asks for confirmation before overwriting
- ✓ If you say yes, file is replaced with new template
- ✓ If you say no, operation is cancelled

**Verify:**
```bash
cat AGENTS.md  # Should contain new template if you confirmed
git log        # Should show new commit if you confirmed
```

---

## Test 3: Manual Command with Uncommitted Changes

**Objective:** Test uncommitted changes warning

**Steps:**
1. Create a repo with uncommitted changes:
   ```bash
   mkdir ~/test-command-3
   cd ~/test-command-3
   git init
   echo "test" > test.txt
   git add test.txt
   # Don't commit - leave it staged
   ```

2. In Claude Code, run:
   ```
   /add-agents-md
   ```

3. Claude should:
   - Detect uncommitted changes with `git status`
   - Ask if you want to proceed despite uncommitted changes

**Expected Result:**
- ✓ Claude warns about uncommitted changes
- ✓ Asks for confirmation before proceeding
- ✓ If you confirm, AGENTS.md is added and committed separately

**Verify:**
```bash
git status  # Should show test.txt still staged, AGENTS.md committed
git log     # Should show commit for AGENTS.md
```

---

## Test 4: Hook Auto-Trigger on `git init`

**Objective:** Test automatic AGENTS.md creation when initializing new repo

**Steps:**
1. Create a new directory:
   ```bash
   mkdir ~/test-hook-init
   cd ~/test-hook-init
   ```

2. In Claude Code, ask Claude to initialize git:
   ```
   Can you initialize git in this directory?
   ```
   or run directly:
   ```
   git init
   ```

3. After the `git init` command completes, the hook should automatically:
   - Detect the `git init` command
   - Run the setup script
   - Create and commit AGENTS.md

**Expected Result:**
- ✓ AGENTS.md appears automatically after `git init`
- ✓ File is committed without manual intervention
- ✓ Contains "chris" instead of "Xuanwo"

**Verify:**
```bash
ls -la          # Should show AGENTS.md
cat AGENTS.md   # Should contain template with "chris"
git log         # Should show commit for AGENTS.md
```

**Note:** You should see a message after git init indicating AGENTS.md was created.

---

## Test 5: Hook Auto-Trigger on `git clone`

**Objective:** Test automatic AGENTS.md creation when cloning a repo

**Steps:**
1. In Claude Code, ask to clone a public repository:
   ```
   Clone this repo: https://github.com/anthropics/anthropic-sdk-python ~/test-hook-clone
   ```
   or run directly:
   ```bash
   git clone https://github.com/anthropics/anthropic-sdk-python ~/test-hook-clone
   ```

2. After the clone completes, the hook should:
   - Detect the `git clone` command
   - Run the setup script
   - Create and commit AGENTS.md in the cloned repo

**Expected Result:**
- ✓ AGENTS.md appears in the cloned repository
- ✓ File is committed automatically
- ✓ Cloned repo has new commit for AGENTS.md

**Verify:**
```bash
cd ~/test-hook-clone
ls -la           # Should show AGENTS.md
cat AGENTS.md    # Should contain template
git log -2       # Should show AGENTS.md commit as most recent
```

---

## Test 6: Hook Skips Existing AGENTS.md

**Objective:** Verify hook doesn't overwrite existing AGENTS.md

**Steps:**
1. Create a repo with existing AGENTS.md:
   ```bash
   mkdir ~/test-hook-skip
   cd ~/test-hook-skip
   git init
   echo "# My existing config" > AGENTS.md
   git add AGENTS.md
   git commit -m "Add custom agents"
   ```

2. In another directory, initialize a new git repo to trigger the hook:
   ```bash
   mkdir ~/test-hook-skip-2
   cd ~/test-hook-skip-2
   git init
   ```

3. The hook should create AGENTS.md in the new repo but NOT modify the first repo.

**Expected Result:**
- ✓ First repo's AGENTS.md remains unchanged
- ✓ Second repo gets AGENTS.md automatically
- ✓ Hook respects existing files (uses --skip-if-exists flag)

**Verify:**
```bash
cd ~/test-hook-skip
cat AGENTS.md  # Should still show "# My existing config"

cd ~/test-hook-skip-2
cat AGENTS.md  # Should show new template
```

---

## Test 7: Hook Doesn't Trigger on False Positives

**Objective:** Verify hook only triggers on actual git init/clone commands

**Steps:**
1. Create a directory and run commands that contain "git init" but aren't git commands:
   ```bash
   mkdir ~/test-hook-false
   cd ~/test-hook-false
   echo "This is about git init usage" > README.md
   ```

2. The hook should NOT trigger for:
   - Comments containing "git init"
   - Echo statements with "git init"
   - Grep searches for "git init"

**Expected Result:**
- ✓ AGENTS.md is NOT created for non-git commands
- ✓ Hook only activates on actual `git init` or `git clone`

**Verify:**
```bash
ls -la  # Should NOT show AGENTS.md
```

---

## Cleanup After Testing

After completing all tests, clean up test directories:

```bash
rm -rf ~/test-command-* ~/test-hook-*
```

---

## Troubleshooting

**Plugin not loaded:**
- Restart Claude Code
- Check plugin path: `~/.claude/plugins/agents-md-setup/`
- Verify plugin.json exists in `.claude-plugin/` directory

**Command not available:**
- Run `/help` to see if `/add-agents-md` is listed
- Check `commands/add-agents-md.md` exists

**Hook not triggering:**
- Hooks only work when running commands through Claude Code
- Check `hooks/hooks.json` exists and is valid JSON
- Use `claude --debug` mode to see hook execution logs

**Network errors:**
- Plugin requires internet access to fetch template from GitHub gist
- Check your internet connection
- Verify the gist URL is accessible

---

## Success Criteria

The plugin is working correctly if:

- [x] Manual command creates AGENTS.md with proper content
- [x] Manual command asks for confirmation when appropriate
- [x] Hook auto-triggers on `git init`
- [x] Hook auto-triggers on `git clone`
- [x] Hook skips existing AGENTS.md files
- [x] All "Xuanwo" instances are replaced with "chris"
- [x] Files are properly committed to git
- [x] No false positive hook triggers
