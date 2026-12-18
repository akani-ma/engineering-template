# AGENTS.md

Anweisungen für KI-Coding-Agenten in diesem Repository.

## Projekt

Template für agentisches Programmieren mit Claude Code: Repo-Schutz,
pre-commit-Hooks und Agenten-Konfiguration, die neue Projekte übernehmen.

## Aufbau

- `.github/rulesets/main.json`: Branch-Schutz für `main`
- `scripts/setup-github-repo.sh`: setzt Ruleset und Repo-Einstellungen auf GitHub
- `.pre-commit-config.yaml`: Hooks, die vor jedem Commit laufen (u. a. Gitleaks)
- `SECURITY.md`: Sicherheitsrichtlinie

## Arbeitsweise

- Arbeite nur auf dem aktuellen Feature-Branch, nie direkt auf `main`.
- Committe nur lokal. Kein `git push`, keine Pull Requests, kein Merge:
  Das macht ein Mensch.
- Führe keine Befehle aus, die Einstellungen auf GitHub ändern
  (`gh repo edit`, `gh api` mit `--method`, `scripts/setup-github-repo.sh`).
- Commit-Nachrichten im Format Conventional Commits auf Englisch,
  z. B. `docs: add contributing guide`.
- Code-Kommentare auf Englisch, Dokumentation auf Deutsch.

## Prüfungen

- Vor jedem Commit laufen die pre-commit-Hooks automatisch.
- Umgehe sie nie: kein `--no-verify`, keine Änderungen in `.git/hooks`.
- Schlägt ein Hook fehl, brich ab und melde, welcher Hook was beanstandet.
- Hat ein Hook Dateien automatisch korrigiert, zeige die Änderung,
  bevor du sie stagst.
- Meldet Gitleaks einen Fund, nichts löschen oder umschreiben,
  sondern sofort melden.

## Shell-Befehle

- Ein einfacher Befehl pro Aufruf. Keine Ketten mit `&&`, `;` oder `|`,
  keine Befehlsersetzung `$(...)`, keine Variablen, wenn es ohne geht.
- Nichts außerhalb des Repo-Ordners schreiben, nichts systemweit installieren.
- Wird ein Befehl blockiert, ihn nicht umformuliert erneut versuchen,
  sondern melden, welcher Befehl woran scheiterte.

## Nur auf ausdrückliche Anweisung

- Änderungen an `.github/`, `.claude/`, `.pre-commit-config.yaml`,
  `scripts/setup-github-repo.sh` und `SECURITY.md`.
- Neue Abhängigkeiten, Hooks, Actions oder Skills. Externe Versionen
  werden per Commit-Hash gepinnt.

## Secrets

- Niemals echte Secrets, Tokens oder Zugangsdaten in Dateien schreiben
  oder ausgeben. Für Beispiele Platzhalter wie `YOUR_TOKEN` verwenden.
