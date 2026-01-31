#!/bin/bash
# Push Neville Meditation App to GitHub

set -e

# Instructions
cat <<'EOF'
=== Push to GitHub Instructions ===

1. Create a new GitHub repository:
   - Go to: https://github.com/new
   - Name: neville-meditation-app
   - Description: iOS app for Neville Goddard SATS meditation technique
   - Public or Private (your choice)
   - Do NOT initialize with README (we have one)

2. Copy the commands below and run them:

EOF

# Get current remote if exists
CURRENT_REMOTE=$(git remote get-url origin 2>/dev/null || echo "none")

if [ "$CURRENT_REMOTE" != "none" ]; then
    echo "Current remote: $CURRENT_REMOTE"
    echo ""
    echo "To push to a NEW repository, run:"
    echo ""
fi

cat <<'EOF'
# Set your GitHub username and repo name
GITHUB_USERNAME="your-username-here"
REPO_NAME="neville-meditation-app"

# Add remote (if not already added)
git remote add origin https://github.com/$GITHUB_USERNAME/$REPO_NAME.git

# Or if remote exists, update it:
# git remote set-url origin https://github.com/$GITHUB_USERNAME/$REPO_NAME.git

# Push to GitHub
git branch -M main
git push -u origin main

EOF

echo ""
echo "Repository location: $(pwd)"
echo "Current branch: $(git branch --show-current)"
echo "Files ready to push: $(git log --oneline | head -1)"
echo ""
echo "Total files: $(git ls-files | wc -l)"
echo ""
