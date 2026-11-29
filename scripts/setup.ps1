# ============================================================
# lab-template Setup Script (Windows PowerShell)
#
# Prerequisites:
#   1. Install Git: winget install --id Git.Git -e
#   2. Install GitHub CLI: winget install --id GitHub.cli -e
#   3. Authenticate: gh auth login
#
# Usage: .\scripts\setup.ps1
# ============================================================

$ErrorActionPreference = "Stop"

Write-Host "============================================"
Write-Host "  lab-template Repository Setup"
Write-Host "============================================"

# Check prerequisites
Write-Host ""
Write-Host "Checking prerequisites..."

try {
    $gitVersion = git --version 2>&1
    Write-Host "  [OK] git: $gitVersion"
} catch {
    Write-Host "ERROR: git is not installed. Run: winget install --id Git.Git -e"
    exit 1
}

try {
    $ghVersion = gh --version 2>&1 | Select-Object -First 1
    Write-Host "  [OK] gh: $ghVersion"
} catch {
    Write-Host "ERROR: GitHub CLI is not installed. Run: winget install --id GitHub.cli -e"
    exit 1
}

$authStatus = gh auth status 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: gh is not authenticated. Run: gh auth login"
    exit 1
}
Write-Host "  [OK] gh authenticated"

# Check we are in the correct directory
if (-not (Test-Path "pyproject.toml")) {
    Write-Host "ERROR: Run this script from the lab-template directory root."
    exit 1
}

# Step 1: Create the GitHub repository
Write-Host ""
Write-Host "============================================"
Write-Host "Step 1: Creating GitHub repository..."
Write-Host "============================================"
gh repo create lab-template `
    --description "Template repository for the XXX Lab" `
    --private

Write-Host "  Repository created."

# Step 2: Initialize git and push
Write-Host ""
Write-Host "============================================"
Write-Host "Step 2: Initialize git repository..."
Write-Host "============================================"

git init
git add -A

Write-Host ""
Write-Host "Files to be committed:"
git status --short

$response = Read-Host "Proceed with commit? (y/n)"
if ($response -ne "y") {
    Write-Host "Aborted. Run 'git commit' manually when ready."
    exit 0
}

git commit -m @'
feat: initialize lab-template repository

- Add project structure (src/, tests/, docs/, scripts/, data/, .github/)
- Add core documentation (README, CONTRIBUTING, CODE_OF_CONDUCT, etc.)
- Add Issue/PR templates
- Add code quality tools (pre-commit, black, flake8, editorconfig)
- Add CI workflows (ci.yml, docs.yml)
- Add CODEOWNERS and branch protection documentation
- Add .gitignore with Python + lab-specific entries
'@

# Step 3: Get the authenticated user and set remote
Write-Host ""
Write-Host "============================================"
Write-Host "Step 3: Configuring remote..."
Write-Host "============================================"
$username = (gh api user --jq '.login' 2>&1).Trim()
$remoteUrl = "https://github.com/$username/lab-template.git"
git remote add origin $remoteUrl
Write-Host "  Remote: $remoteUrl"

# Step 4: Push
Write-Host ""
Write-Host "============================================"
Write-Host "Step 4: Pushing to GitHub..."
Write-Host "============================================"
git push -u origin main
Write-Host "  Pushed successfully."

# Step 5: Configure settings
Write-Host ""
Write-Host "============================================"
Write-Host "Step 5: Configuring repository settings..."
Write-Host "============================================"
gh repo edit --default-branch main
Write-Host "  Default branch set to 'main'."

# Done
Write-Host ""
Write-Host "============================================"
Write-Host "  Setup Complete!"
Write-Host "============================================"
$repoUrl = (gh repo view --json url -q .url 2>&1).Trim()
Write-Host ""
Write-Host "Repository URL: $repoUrl"
Write-Host ""
Write-Host "Next steps for all lab members:"
Write-Host "  1. Clone: git clone $repoUrl"
Write-Host '  2. Install dev tools: pip install -e ".[dev]"'
Write-Host "  3. Install pre-commit hooks: pre-commit install"
Write-Host "  4. Install pre-push hook (Git Bash): cp scripts/pre-push .git/hooks/pre-push"
Write-Host "     Or (PowerShell): Copy-Item scripts/pre-push .git/hooks/pre-push"
Write-Host ""
Write-Host "For the PI:"
Write-Host "  1. Replace all placeholders (XXX Lab, lab-pi-username, [PI Name], etc.)"
Write-Host "  2. Check GitHub Settings > Branches for branch protection availability"
Write-Host "  3. Read BRANCH_PROTECTION_NOTE.md for details on free plan limitations"
