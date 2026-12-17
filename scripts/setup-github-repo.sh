#!/usr/bin/env bash
set -euo pipefail

RULESET_FILE=".github/rulesets/main.json"
RULESET_NAME="main-protection"
REPO="$(gh repo view --json nameWithOwner --jq .nameWithOwner)"

# Merge settings: allow squash merge only, delete head branch after merge
gh repo edit "$REPO" \
  --enable-squash-merge \
  --enable-merge-commit=false \
  --enable-rebase-merge=false \
  --delete-branch-on-merge

# Create or update the ruleset (idempotent: running again does not create a duplicate)
EXISTING_ID="$(gh api "repos/$REPO/rulesets" --jq ".[] | select(.name==\"$RULESET_NAME\") | .id")"

if [ -n "$EXISTING_ID" ]; then
  gh api "repos/$REPO/rulesets/$EXISTING_ID" --method PUT --input "$RULESET_FILE" > /dev/null
  echo "Ruleset '$RULESET_NAME' aktualisiert in $REPO"
else
  gh api "repos/$REPO/rulesets" --method POST --input "$RULESET_FILE" > /dev/null
  echo "Ruleset '$RULESET_NAME' angelegt in $REPO"
fi
```

Was die Zeilen machen:
- `set -euo pipefail`: bricht das Skript beim ersten Fehler ab, statt still weiterzulaufen.
- `REPO="$(gh repo view ...)"`: ermittelt automatisch `besitzer/repo-name` des Repos, in dessen Ordner das Skript läuft.
- `gh repo edit "$REPO" --enable-squash-merge ...`: erlaubt im Repo nur noch Squash-Merges und löscht den Feature-Branch nach dem Merge automatisch.
- `EXISTING_ID="$(gh api ... select(.name==...) | .id)"`: sucht, ob es schon ein Ruleset mit diesem Namen gibt, und merkt sich dessen ID.
- `gh api ".../rulesets/$EXISTING_ID" --method PUT ...`: überschreibt das vorhandene Ruleset mit dem Inhalt der JSON-Datei.
- `gh api ".../rulesets" --method POST ...`: legt das Ruleset neu an, wenn es noch keins gibt.

### Ablauf nach „Use this template“

```bash
cd NEUES-PROJEKT
chmod +x scripts/setup-github-repo.sh
./scripts/setup-github-repo.sh
```

- `cd NEUES-PROJEKT`: wechselt in den Ordner des neu angelegten Repos.
- `chmod +x scripts/setup-github-repo.sh`: macht das Skript ausführbar (nur einmal nötig, falls das Ausführungsrecht nicht mitkam).
- `./scripts/setup-github-repo.sh`: setzt Merge-Einstellungen und Ruleset für dieses Repo.

### Prüfen

```bash
gh api "repos/$(gh repo view --json nameWithOwner --jq .nameWithOwner)/rulesets" --jq '.[] | "\(.id)  \(.name)  \(.enforcement)"'
```

- Die Zeile listet alle Rulesets des aktuellen Repos mit ID, Name und Status (`active` = greift).

Im Browser: **Settings → Rules → Rulesets**
