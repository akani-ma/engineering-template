# Changelog

Alle nennenswerten Änderungen an diesem Template stehen in dieser Datei.

Das Format basiert auf [Keep a Changelog](https://keepachangelog.com/de/1.1.0/),
die Versionsnummern folgen [Semantic Versioning](https://semver.org/lang/de/).

## [Unreleased]

## [0.1.0] - 2026-12-18

### Hinzugefügt

- Ruleset für den Default-Branch: Änderungen nur per Pull Request,
  nur Squash-Merge, kein Force-Push, kein Löschen.
- Setup-Skript `scripts/setup-github-repo.sh` für Repos aus dem Template:
  setzt Ruleset und Merge-Einstellungen und schaltet Dependabot-Alerts und
  Security-Updates ein; in öffentlichen Repos zusätzlich Secret Scanning mit
  Push Protection und die private Meldung von Sicherheitslücken.
- pre-commit mit Datei-Prüfungen und Gitleaks gegen versehentlich
  committete Secrets, externe Hooks per Commit-Hash gepinnt.
- `SECURITY.md` mit privater Meldung von Sicherheitslücken.
- `AGENTS.md` und `CLAUDE.md` mit Regeln und Grenzen für KI-Agenten.
- `CONTRIBUTING.md` und eine Vorlage für Pull Requests.
- Architekturentscheidungen (ADRs 0001 bis 0004) mit Vorlage in `docs/adr/`.
- MIT-Lizenz und dieser Changelog.
- `README.md` mit Überblick über die Bausteine, Schnellstart für neue
  Projekte, Liste der anzupassenden Dateien und empfohlener
  Sandbox-Einstellung für Claude Code.

[Unreleased]: https://github.com/akani-ma/engineering-template/compare/v0.1.0...HEAD
[0.1.0]: https://github.com/akani-ma/engineering-template/releases/tag/v0.1.0
