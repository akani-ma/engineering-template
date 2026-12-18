# engineering-template

Persönliche wiederverwendbare Projektvorlage für agentisches Programmieren, welche ich selbst einsetze und weiterentwickle.
Es sichert ein neues Projekt vom ersten Commit an ab: Branch-Schutz, Secret-Scanning vor jedem Commit und klare Regeln für KI-Agenten.

## Was drin ist

| Baustein | Datei |
|---|---|
| Branch-Schutz: nur Pull Requests und Squash-Merge, kein Force-Push, kein Löschen | `.github/rulesets/main.json` |
| Setup-Skript für Ruleset, Merge- und Sicherheitseinstellungen | `scripts/setup-github-repo.sh` |
| pre-commit mit Datei-Prüfungen und Gitleaks | `.pre-commit-config.yaml` |
| Regeln für KI-Agenten | `AGENTS.md`, `CLAUDE.md` |
| Architekturentscheidungen | `docs/adr/` |
| Mitwirken, Sicherheit, Lizenz, Änderungen | `CONTRIBUTING.md`, `SECURITY.md`, `LICENSE`, `CHANGELOG.md` |

## Schnellstart

Voraussetzungen: [GitHub CLI](https://cli.github.com) (angemeldet),
[Gitleaks](https://github.com/gitleaks/gitleaks),
[pre-commit](https://pre-commit.com) und Admin-Rechte auf dem neuen Repo.

```bash
gh repo create NEUES-PROJEKT --template  akani-ma/engineering-template --private --clone
cd NEUES-PROJEKT
./scripts/setup-github-repo.sh
pre-commit install
```

1. Legt ein neues privates Repo aus dem Template an und klont es.
2. Wechselt in den Projektordner.
3. Setzt Ruleset, Merge- und Sicherheitseinstellungen auf GitHub.
   GitHub übernimmt diese beim Kopieren eines Templates nicht.
4. Richtet die Git-Hooks ein, damit vor jedem Commit geprüft wird.

Rulesets gibt es in privaten Repos nur mit GitHub Pro, Team oder Enterprise.
Ohne diese Pläne lehnt GitHub das Ruleset ab, und das Skript bricht an dieser
Stelle ab. Dann das Repo öffentlich anlegen oder die übrigen Einstellungen
im Browser setzen.

## Im neuen Projekt anpassen

- `LICENSE`: Lizenz prüfen, Copyright-Zeile anpassen.
- `CHANGELOG.md`: Einträge des Templates löschen, mit leerem
  „Unreleased“ beginnen.
- `AGENTS.md`, `CONTRIBUTING.md`, `SECURITY.md`: die Stellen, die ein
  HTML-Kommentar markiert.
- `docs/adr/`: behalten, was im Projekt weiter gilt.

## Claude Code

Empfohlen ist der Strict Sandbox Mode in der persönlichen, nicht
versionierten `.claude/settings.local.json`:

```json
{
  "sandbox": {
    "enabled": true,
    "allowUnsandboxedCommands": false,
    "failIfUnavailable": true
  }
}
```

Blockierte Befehle werden dann nicht außerhalb der Sandbox wiederholt,
und ohne Sandbox startet Claude Code nicht.

## Später geplant

- Gitleaks zusätzlich in CI als Pflichtprüfung
- Sandbox- und Berechtigungsregeln für Claude Code im Template
- Dependabot-Updates für pre-commit-Hooks und GitHub Actions
- Python-Grundgerüst mit Ruff
- Setup-Skript: private Repos ohne GitHub Pro sauber behandeln

## Mehr

[Mitwirken](CONTRIBUTING.md) · [Sicherheit](SECURITY.md) ·
[Entscheidungen](docs/adr/) · [Änderungen](CHANGELOG.md) ·
Lizenz: [MIT](LICENSE)
