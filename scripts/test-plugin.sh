#!/bin/bash

# Automated test script for agents-md-setup plugin
# Tests the core setup-agents-md.sh script functionality

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Test counters
TESTS_PASSED=0
TESTS_FAILED=0
TESTS_TOTAL=0

# Get the plugin root directory
PLUGIN_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SETUP_SCRIPT="$PLUGIN_ROOT/scripts/setup-agents-md.sh"

# Create a temporary directory for tests
TEST_DIR=$(mktemp -d -t agents-md-test-XXXXXX)
echo -e "${BLUE}Test directory: $TEST_DIR${NC}\n"

# Cleanup function
cleanup() {
  echo -e "\n${YELLOW}Cleaning up test directories...${NC}"
  rm -rf "$TEST_DIR"
  echo -e "${GREEN}Cleanup complete${NC}"
}

# Register cleanup on exit
trap cleanup EXIT

# Test result function
test_result() {
  TESTS_TOTAL=$((TESTS_TOTAL + 1))
  if [ $1 -eq 0 ]; then
    echo -e "${GREEN}✓ PASS${NC}: $2\n"
    TESTS_PASSED=$((TESTS_PASSED + 1))
  else
    echo -e "${RED}✗ FAIL${NC}: $2"
    echo -e "${RED}  Error: $3${NC}\n"
    TESTS_FAILED=$((TESTS_FAILED + 1))
  fi
}

# Test header
test_header() {
  echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
  echo -e "${BLUE}TEST $TESTS_TOTAL: $1${NC}"
  echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
}

echo -e "${BLUE}╔════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║  agents-md-setup Plugin Test Suite    ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════╝${NC}\n"

# ============================================
# Test 1: Basic functionality in new git repo
# ============================================
test_header "Basic functionality in new git repo"
TEST1_DIR="$TEST_DIR/test1-basic"
mkdir -p "$TEST1_DIR"
cd "$TEST1_DIR"
git init -q
git config user.email "test@example.com"
git config user.name "Test User"

if bash "$SETUP_SCRIPT" > /dev/null 2>&1; then
  if [ -f "AGENTS.md" ]; then
    if grep -q "chris" AGENTS.md && ! grep -q "Xuanwo" AGENTS.md; then
      if git log --oneline | grep -q "Add agent configuration"; then
        test_result 0 "Creates AGENTS.md with 'chris' and commits to git"
      else
        test_result 1 "Creates AGENTS.md but commit failed" "No commit found"
      fi
    else
      test_result 1 "Creates AGENTS.md but name replacement failed" "Expected 'chris', found 'Xuanwo'"
    fi
  else
    test_result 1 "Script runs but AGENTS.md not created" "File missing"
  fi
else
  test_result 1 "Script execution failed" "Setup script returned error"
fi

# ============================================
# Test 2: Skip if exists flag
# ============================================
test_header "Skip if AGENTS.md already exists (--skip-if-exists)"
TEST2_DIR="$TEST_DIR/test2-skip"
mkdir -p "$TEST2_DIR"
cd "$TEST2_DIR"
git init -q
git config user.email "test@example.com"
git config user.name "Test User"

# Create existing AGENTS.md
echo "# Existing agents" > AGENTS.md
git add AGENTS.md
git commit -q -m "Initial commit"

ORIGINAL_CONTENT=$(cat AGENTS.md)

if bash "$SETUP_SCRIPT" --skip-if-exists > /dev/null 2>&1; then
  NEW_CONTENT=$(cat AGENTS.md)
  if [ "$ORIGINAL_CONTENT" == "$NEW_CONTENT" ]; then
    test_result 0 "Skips existing AGENTS.md with --skip-if-exists flag"
  else
    test_result 1 "File was modified when it should have been skipped" "Content changed"
  fi
else
  test_result 1 "Script failed with --skip-if-exists flag" "Unexpected error"
fi

# ============================================
# Test 3: Check uncommitted changes flag
# ============================================
test_header "Check for uncommitted changes (--check-uncommitted)"
TEST3_DIR="$TEST_DIR/test3-uncommitted"
mkdir -p "$TEST3_DIR"
cd "$TEST3_DIR"
git init -q
git config user.email "test@example.com"
git config user.name "Test User"

# Create uncommitted changes
echo "test" > test.txt
git add test.txt

# Script should fail due to uncommitted changes
if bash "$SETUP_SCRIPT" --check-uncommitted > /dev/null 2>&1; then
  test_result 1 "Should have failed with uncommitted changes" "Script succeeded when it should fail"
else
  test_result 0 "Detects uncommitted changes with --check-uncommitted flag"
fi

# ============================================
# Test 4: Non-git directory behavior
# ============================================
test_header "Behavior in non-git directory"
TEST4_DIR="$TEST_DIR/test4-nongit"
mkdir -p "$TEST4_DIR"
cd "$TEST4_DIR"

if bash "$SETUP_SCRIPT" > /dev/null 2>&1; then
  if [ -f "AGENTS.md" ]; then
    test_result 0 "Creates AGENTS.md in non-git directory (without commit)"
  else
    test_result 1 "Should create file even in non-git directory" "File not created"
  fi
else
  test_result 1 "Script failed in non-git directory" "Unexpected error"
fi

# ============================================
# Test 5: Content verification
# ============================================
test_header "Content verification (Xuanwo → chris replacement)"
TEST5_DIR="$TEST_DIR/test5-content"
mkdir -p "$TEST5_DIR"
cd "$TEST5_DIR"
git init -q
git config user.email "test@example.com"
git config user.name "Test User"

if bash "$SETUP_SCRIPT" > /dev/null 2>&1; then
  XUANWO_COUNT=$(grep -c "Xuanwo" AGENTS.md || true)
  CHRIS_COUNT=$(grep -c "chris" AGENTS.md || true)

  if [ "$XUANWO_COUNT" -eq 0 ] && [ "$CHRIS_COUNT" -gt 0 ]; then
    test_result 0 "All instances of 'Xuanwo' replaced with 'chris'"
  else
    test_result 1 "Name replacement incomplete" "Found $XUANWO_COUNT 'Xuanwo', $CHRIS_COUNT 'chris'"
  fi
else
  test_result 1 "Script execution failed" "Cannot verify content"
fi

# ============================================
# Test 6: File permissions
# ============================================
test_header "Created file permissions"
TEST6_DIR="$TEST_DIR/test6-perms"
mkdir -p "$TEST6_DIR"
cd "$TEST6_DIR"
git init -q
git config user.email "test@example.com"
git config user.name "Test User"

if bash "$SETUP_SCRIPT" > /dev/null 2>&1; then
  if [ -r "AGENTS.md" ] && [ -w "AGENTS.md" ]; then
    test_result 0 "AGENTS.md has correct read/write permissions"
  else
    test_result 1 "AGENTS.md has incorrect permissions" "File not readable or writable"
  fi
else
  test_result 1 "Script execution failed" "Cannot check permissions"
fi

# ============================================
# Test 7: Git commit message
# ============================================
test_header "Git commit message"
TEST7_DIR="$TEST_DIR/test7-commit"
mkdir -p "$TEST7_DIR"
cd "$TEST7_DIR"
git init -q
git config user.email "test@example.com"
git config user.name "Test User"

if bash "$SETUP_SCRIPT" > /dev/null 2>&1; then
  COMMIT_MSG=$(git log -1 --pretty=%B)
  if [ "$COMMIT_MSG" == "Add agent configuration" ]; then
    test_result 0 "Commit message is correct"
  else
    test_result 1 "Commit message is incorrect" "Expected 'Add agent configuration', got '$COMMIT_MSG'"
  fi
else
  test_result 1 "Script execution failed" "Cannot check commit message"
fi

# ============================================
# Test Summary
# ============================================
echo -e "\n${BLUE}╔════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║           TEST SUMMARY                 ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════╝${NC}\n"

echo -e "Total Tests:  ${BLUE}$TESTS_TOTAL${NC}"
echo -e "Passed:       ${GREEN}$TESTS_PASSED${NC}"
echo -e "Failed:       ${RED}$TESTS_FAILED${NC}"

if [ $TESTS_FAILED -eq 0 ]; then
  echo -e "\n${GREEN}✓ All tests passed!${NC}\n"
  exit 0
else
  echo -e "\n${RED}✗ Some tests failed${NC}\n"
  exit 1
fi
