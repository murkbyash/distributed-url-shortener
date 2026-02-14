#!/bin/bash
set -e

echo "================================"
echo "  Gemini/AI Trace Cleanup Script"
echo "================================"

# --- 1. Remove specified files if they exist ---
declare -a files_to_remove=(
    ".gemini.snapshot"
    "GEMINI.md"
    "user_action_required.txt"
    "user_instruction_for_matplotlib.txt"
    "PHASE_7_FRESH_START.md"
    "PHASE_7_LOAD_TEST.md"
)

echo "Removing specific files..."
for file in "${files_to_remove[@]}"; do
    if [ -f "$file" ]; then
        rm -f "$file"
        echo "  Removed: $file"
    else
        echo "  Skipped: $file (not found)"
    fi
done

# Remove any other .gemini* files
echo "Removing other .gemini* files..."
for file in .gemini*; do
    if [ -f "$file" ]; then
        if [[ ! "$file" == ".geminiignore" ]]; then # Keep .geminiignore if it exists
            rm -f "$file"
            echo "  Removed: $file"
        else
            echo "  Skipped: $file (keeping .geminiignore)"
        fi
    fi
done

# --- 2. Clean git history mentions (check .gitignore) ---
echo ""
echo "Checking .gitignore for AI/Gemini related entries..."
GITIGNORE_FILE=".gitignore"

declare -a gitignore_entries_to_check=(
    "*.gemini*"
    "GEMINI.md"
    ".gemini.snapshot"
)

if [ -f "$GITIGNORE_FILE" ]; then
    for entry in "${gitignore_entries_to_check[@]}"; do
        if grep -q "^$entry$" "$GITIGNORE_FILE"; then
            echo "  ✓ .gitignore contains: $entry"
        else
            echo "  ✗ .gitignore is missing entry: $entry (Consider adding it)"
        fi
    done
else
    echo "  WARNING: .gitignore file not found. Skipping checks."
fi

echo ""
echo "Cleanup complete. Remember to manually clean up git history if needed."
echo "================================"
