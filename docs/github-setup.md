# GitHub-Setup für das Projekt-Template

Reproduzierbare Schritte, wie das Repo auf GitHub eingerichtet ist.
Stand: 2026-12-16

---

## 1. GitHub CLI (`gh`) einrichten

```bash
brew install gh
gh auth login
gh auth status
```

- `brew install gh`: installiert die GitHub CLI über Homebrew.
- `gh auth login`: meldet die CLI interaktiv beim GitHub-Konto an.
- `gh auth status`: zeigt, mit welchem Konto `gh` angemeldet ist und welche Token-Scopes aktiv sind.

**Benötigte Scopes:** `repo`, `read:org`, `gist` (Standard), plus `workflow`, falls git über HTTPS läuft.

```bash
gh config get git_protocol
gh auth refresh -s workflow
```

- `gh config get git_protocol`: zeigt, ob git-Operationen über `https` oder `ssh` laufen.
- `gh auth refresh -s workflow`: ergänzt den Scope `workflow`. Ohne ihn lehnt GitHub Pushes ab, die `.github/workflows/` ändern (nur bei `https` nötig).

---

## 2. Repo als Template markieren

Im Browser: **Settings → General → Haken bei „Template repository“**

Oder per CLI (im Repo-Ordner):

```bash
gh repo edit --template
```

- `gh repo edit --template`: markiert das aktuelle Repo als Template-Repository.

### Neues Projekt aus dem Template anlegen

```bash
gh repo create NEUES-PROJEKT --template DEIN-NAME/TEMPLATE-REPO --private --clone
```

- `gh repo create ... --template ... --private --clone`: legt ein neues privates Repo als Kopie des Templates an und klont es lokal.

**Was beim Kopieren übernommen wird und was nicht:**

| Wird übernommen | Wird NICHT übernommen |
|---|---|
| Alle Dateien (inkl. `.github/`) | Git-History (neues Repo startet mit frischem Commit) |
| Workflows (laufen sofort los) | **Rulesets** |
| | Repo-Einstellungen (z. B. erlaubte Merge-Methoden) |
| | Secrets und Variables |
| | Weitere Branches (außer mit `--include-all-branches`) |

→ Rulesets und Merge-Einstellungen müssen deshalb in jedem neuen Repo per Skript gesetzt werden (siehe Abschnitt 3).

---

## 3. Branch-Schutz für `main` (Ruleset)

### Regeln

Im **Ruleset** (Settings → Rules → Rulesets):
- Änderungen an `main` nur per Pull Request
- Kein Force-Push
- `main` darf nicht gelöscht werden
- Nur Squash-Merge erlaubt
- 0 erforderliche Approvals (Solo-Entwicklung: eigene PRs kann man nicht selbst genehmigen)

In den **Repo-Einstellungen** (Settings → General → Pull Requests). Diese gehören nicht zum Ruleset, das Skript setzt sie separat:
- ☐ Allow merge commits
- ☑ Allow squash merging
- ☐ Allow rebase merging
- ☑ Automatically delete head branches: Der Branch eines PRs wird nach dem Merge automatisch gelöscht. Branches ohne PR oder nicht gemergte Branches bleiben bestehen.

**Hinweis:** Bei privaten Repos greifen Rulesets nur mit GitHub Pro/Team/Enterprise.

### Lösung: Ruleset als Datei im Repo + Setup-Skript

Da Dateien beim Template-Kopieren mitkommen, liegt die Ruleset-Definition als JSON im Repo. Ein Skript wendet sie im jeweiligen Repo an.

#### `.github/rulesets/main.json`

```json
{
  "name": "main-schutz",
  "target": "branch",
  "enforcement": "active",
  "conditions": { "ref_name": { "include": ["~DEFAULT_BRANCH"], "exclude": [] } },
  "rules": [
    { "type": "deletion" },
    { "type": "non_fast_forward" },
    {
      "type": "pull_request",
      "parameters": {
        "required_approving_review_count": 0,
        "dismiss_stale_reviews_on_push": false,
        "require_code_owner_review": false,
        "require_last_push_approval": false,
        "required_review_thread_resolution": false,
        "allowed_merge_methods": ["squash"]
      }
    }
  ]
}
```

API-Namen der Regeln:
- `deletion` = Restrict deletions
- `non_fast_forward` = Block force pushes
- `pull_request` = Require a pull request before merging
- `~DEFAULT_BRANCH` = der Standardbranch (`main`)

#### `scripts/setup-github-repo.sh`

```bash
#!/usr/bin/env bash
set -euo pipefail

RULESET_FILE=".github/rulesets/main.json"
RULESET_NAME="main-schutz"
REPO="$(gh repo view --json nameWithOwner --jq .nameWithOwner)"

# Merge-Einstellungen: nur Squash, Branch nach Merge automatisch löschen
gh repo edit "$REPO" \
  --enable-squash-merge \
  --enable-merge-commit=false \
  --enable-rebase-merge=false \
  --delete-branch-on-merge

# Ruleset anlegen oder aktualisieren (kein Duplikat bei erneutem Ausführen)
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
