#!/usr/bin/env bash
# Applies merge settings, the main branch ruleset and security settings to the current GitHub repo.
# GitHub does not copy rulesets or repo settings when creating a repo from a template,
# so run this once in every new repo created from this template.
set -euo pipefail

# Run from the repo root, so relative paths work wherever the script is called from
cd "$(dirname "$0")/.."

RULESET_FILE=".github/rulesets/main.json"
RULESET_NAME="main-protection"

# Preflight checks: fail before any setting is changed
if ! command -v gh > /dev/null; then
  echo "GitHub CLI (gh) is not installed" >&2
  exit 1
fi

if ! gh auth status > /dev/null 2>&1; then
  echo "GitHub CLI is not logged in: run 'gh auth login'" >&2
  exit 1
fi

if [ ! -f "$RULESET_FILE" ]; then
  echo "Missing $RULESET_FILE" >&2
  exit 1
fi

# Repo name, visibility and the caller's permission in one API call
read -r REPO VISIBILITY PERMISSION < <(
  gh repo view --json nameWithOwner,visibility,viewerPermission \
    --jq '"\(.nameWithOwner) \(.visibility) \(.viewerPermission)"'
)

if [ "$PERMISSION" != "ADMIN" ]; then
  echo "Admin permission on $REPO is required (you have $PERMISSION)" >&2
  exit 1
fi

# Merge settings: allow squash merge only, delete head branch after merge
gh repo edit "$REPO" \
  --enable-squash-merge \
  --enable-merge-commit=false \
  --enable-rebase-merge=false \
  --delete-branch-on-merge

# Create or update the ruleset (idempotent: running again does not create a duplicate).
# includes_parents=false skips organization rulesets, which cannot be updated through the repo endpoint;
# --paginate reads all pages, not only the first 30 rulesets.
EXISTING_ID="$(gh api --paginate "repos/$REPO/rulesets?includes_parents=false" \
  --jq ".[] | select(.name==\"$RULESET_NAME\") | .id")"

if [ -n "$EXISTING_ID" ]; then
  gh api "repos/$REPO/rulesets/$EXISTING_ID" --method PUT --input "$RULESET_FILE" > /dev/null
  echo "Ruleset '$RULESET_NAME' updated in $REPO"
else
  gh api "repos/$REPO/rulesets" --method POST --input "$RULESET_FILE" > /dev/null
  echo "Ruleset '$RULESET_NAME' created in $REPO"
fi

# Dependabot alerts (this also enables the dependency graph).
# Security updates depend on alerts, so alerts must be enabled first.
gh api "repos/$REPO/vulnerability-alerts" --method PUT --silent
gh api "repos/$REPO/automated-security-fixes" --method PUT --silent
echo "Dependabot alerts and security updates enabled in $REPO"

# Secret scanning is free for public repos only (private repos need GitHub Secret Protection),
# and private vulnerability reporting exists for public repos only.
if [ "$VISIBILITY" = "PUBLIC" ]; then
  gh repo edit "$REPO" --enable-secret-scanning --enable-secret-scanning-push-protection
  gh api "repos/$REPO/private-vulnerability-reporting" --method PUT --silent
  echo "Secret scanning, push protection and private vulnerability reporting enabled in $REPO"
else
  echo "Skipped secret scanning and private vulnerability reporting: $REPO is $VISIBILITY"
  echo "Note: adapt SECURITY.md, the 'Report a vulnerability' button does not exist in $VISIBILITY repos"
fi
