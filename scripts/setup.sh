#!/usr/bin/env bash
# ============================================================
# lab-template Setup Script
#
# Run this script AFTER:
#   1. Installing Git: https://git-scm.com/
#   2. Installing GitHub CLI: https://cli.github.com/
#   3. Authenticating: gh auth login
#
# Usage: bash setup.sh
# ============================================================

set -e

echo "============================================"
echo "  lab-template Repository Setup"
echo "============================================"

# Check prerequisites
echo ""
echo "Checking prerequisites..."

if ! command -v git &> /dev/null; then
    echo "ERROR: git is not installed. Install from https://git-scm.com/"
    exit 1
fi
echo "  [OK] git: $(git --version)"

if ! command -v gh &> /dev/null; then
    echo "ERROR: GitHub CLI is not installed. Install from https://cli.github.com/"
    exit 1
fi
echo "  [OK] gh: $(gh --version | head -1)"

# Check gh auth
if ! gh auth status &> /dev/null; then
    echo "ERROR: gh is not authenticated. Run: gh auth login"
    exit 1
fi
echo "  [OK] gh authenticated"

# Step 1: Create the GitHub repository
echo ""
echo "============================================"
echo "Step 1: Creating GitHub repository..."
echo "============================================"
gh repo create lab-template \
    --description "Template repository for the XXX Lab" \
    --gitignore Python \
    --license MIT \
    --private \
    --clone

cd lab-template

# Step 2: Copy all template files (they should already be in the current directory)
# If running from the lab-template directory (already cloned), no need to copy.

echo ""
echo "============================================"
echo "Step 2: Verifying directory structure..."
echo "============================================"
# Create directories if they don't exist
mkdir -p src data tests docs scripts .github/ISSUE_TEMPLATE .github/workflows
echo "  Directory structure verified."

# Step 3: Ensure __init__.py files exist
echo ""
echo "Step 3: Ensuring __init__.py files..."
touch src/__init__.py tests/__init__.py

# Step 4: Add all files and commit
echo ""
echo "============================================"
echo "Step 4: Committing all files..."
echo "============================================"
git add -A
git status

echo ""
echo "Ready to commit? (y/n)"
read -r response
if [ "$response" != "y" ]; then
    echo "Aborted. Run 'git commit' manually when ready."
    exit 0
fi

git commit -m "feat: initialize lab-template repository

- Add project structure (src/, tests/, docs/, scripts/, data/, .github/)
- Add core documentation (README, CONTRIBUTING, CODE_OF_CONDUCT, etc.)
- Add Issue/PR templates
- Add code quality tools (pre-commit, black, flake8, editorconfig)
- Add CI workflows (ci.yml, docs.yml)
- Add CODEOWNERS and branch protection documentation
- Add .gitignore with Python + lab-specific entries"

# Step 5: Push to remote
echo ""
echo "============================================"
echo "Step 5: Pushing to GitHub..."
echo "============================================"
git push -u origin main

# Step 6: Configure repository settings
echo ""
echo "============================================"
echo "Step 6: Configuring repository settings..."
echo "============================================"
gh repo edit --default-branch main
echo "  Default branch set to 'main'."

# Step 7: Done
echo ""
echo "============================================"
echo "  Setup Complete!"
echo "============================================"
echo ""
echo "Repository URL: $(gh repo view --json url -q .url)"
echo ""
echo "Next steps for all lab members:"
echo "  1. Clone: git clone $(gh repo view --json url -q .url)"
echo "  2. Install dev tools: pip install -e \".[dev]\""
echo "  3. Install pre-commit hooks: pre-commit install"
echo "  4. Install pre-push hook: cp scripts/pre-push .git/hooks/pre-push"
echo ""
echo "For the PI:"
echo "  1. Replace all placeholders (XXX Lab, lab-pi-username, [PI Name], etc.)"
echo "  2. Check GitHub Settings > Branches for branch protection availability"
echo "  3. Read BRANCH_PROTECTION_NOTE.md for details on free plan limitations"
