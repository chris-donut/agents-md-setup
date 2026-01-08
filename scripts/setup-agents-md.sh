#!/bin/bash

# Setup AGENTS.md file in a git repository
# Fetches template from Xuanwo's gist and customizes for chris

set -e  # Exit on error

# Configuration
GIST_RAW_URL="https://gist.githubusercontent.com/Xuanwo/fa5162ed3548ae4f962dcc8b8e256bed/raw/66d71bba767e5be017925ef68473eea1a37e2837/AGENTS.md"
TARGET_FILE="AGENTS.md"
OLD_NAME="Xuanwo"
NEW_NAME="chris"

# Parse command line arguments
CHECK_UNCOMMITTED=false
SKIP_IF_EXISTS=false

while [[ $# -gt 0 ]]; do
  case $1 in
    --check-uncommitted)
      CHECK_UNCOMMITTED=true
      shift
      ;;
    --skip-if-exists)
      SKIP_IF_EXISTS=true
      shift
      ;;
    *)
      echo "Unknown option: $1"
      echo "Usage: $0 [--check-uncommitted] [--skip-if-exists]"
      exit 1
      ;;
  esac
done

# Check if AGENTS.md already exists and skip if requested
if [ "$SKIP_IF_EXISTS" = true ] && [ -f "$TARGET_FILE" ]; then
  echo "AGENTS.md already exists, skipping..."
  exit 0
fi

# Check for uncommitted changes if requested
if [ "$CHECK_UNCOMMITTED" = true ]; then
  if ! git diff-index --quiet HEAD -- 2>/dev/null; then
    echo "ERROR: You have uncommitted changes in the repository."
    echo "Please commit or stash your changes before proceeding."
    exit 1
  fi
fi

# Fetch the template from the gist
echo "Fetching AGENTS.md template from gist..."
TEMPLATE_CONTENT=$(curl -fsSL "$GIST_RAW_URL" 2>&1)
CURL_EXIT_CODE=$?

if [ $CURL_EXIT_CODE -ne 0 ]; then
  echo "ERROR: Failed to fetch template from gist."
  echo "URL: $GIST_RAW_URL"
  echo "Error: $TEMPLATE_CONTENT"
  exit 1
fi

if [ -z "$TEMPLATE_CONTENT" ]; then
  echo "ERROR: Template content is empty."
  exit 1
fi

# Replace "Xuanwo" with "chris" (case-sensitive)
echo "Customizing template..."
CUSTOMIZED_CONTENT="${TEMPLATE_CONTENT//$OLD_NAME/$NEW_NAME}"

# Write to AGENTS.md
echo "Writing to $TARGET_FILE..."
echo "$CUSTOMIZED_CONTENT" > "$TARGET_FILE"

echo "✓ $TARGET_FILE created successfully!"

# Check if we're in a git repository
if git rev-parse --git-dir > /dev/null 2>&1; then
  echo "Adding to git..."
  git add "$TARGET_FILE"
  git commit -m "Add agent configuration"
  echo "✓ Changes committed to git"
else
  echo "⚠ Not in a git repository, file created but not committed"
fi

exit 0
