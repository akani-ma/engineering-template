<!--
  In projects created from this template, adapt the introduction,
  prerequisites and commands to the new project.
-->

# Mitwirken

Dieses Repository ist mein persönliches Projekt-Template für
agentisches Programmieren mit Claude Code, das ich selbst einsetze
und weiterentwickle.

## Fragen und Hinweise

- Fragen, Ideen und Fehlermeldungen sind als Issue willkommen.
- Pull Requests von außen nehme ich in der Regel nicht an. Wenn du
  etwas ändern möchtest, eröffne bitte zuerst ein Issue.
- Sicherheitslücken bitte nicht über Issues melden, sondern wie in
  [SECURITY.md](SECURITY.md) beschrieben.
- Du kannst das Template unter der [MIT-Lizenz](LICENSE) für eigene
  Projekte nutzen („Use this template“).


Die folgenden Abschnitte beschreiben, wie ich in diesem Repo arbeite.
Sie gelten auch für Projekte, die aus dem Template entstehen.


## Voraussetzungen

- [Gitleaks](https://github.com/gitleaks/gitleaks), lokal installiert
- [pre-commit](https://pre-commit.com), lokal installiert

Nach dem Klonen einmal im Repo-Ordner:

```bash
pre-commit install
pre-commit run --all-files
```

Ohne Gitleaks schlägt jeder Commit fehl. Das ist gewollt: Der Schutz
fällt nicht still aus.

## Ablauf

1. Branch von `main` anlegen, z. B. `docs/kurze-beschreibung`.
   Auf `main` selbst lässt sich nicht pushen.
2. Kleine, thematisch abgeschlossene Commits.
3. Für Nutzer relevante Änderungen in [CHANGELOG.md](CHANGELOG.md)
   unter „Unreleased“ eintragen.
4. Pull Request nach `main` stellen und die Vorlage ausfüllen.
5. Gemergt wird per Squash-Merge: Der PR-Titel wird zur
   Commit-Nachricht auf `main`.

## Konventionen

- PR-Titel und Commit-Nachrichten nach
  [Conventional Commits](https://www.conventionalcommits.org/) auf Englisch,
  z. B. `docs: add contributing guide`. Übliche Typen: `feat`, `fix`,
  `docs`, `chore`, `ci`, `refactor`, `test`.
- Code-Kommentare auf Englisch, Dokumentation auf Deutsch.
- Externe Abhängigkeiten, Hooks und Actions per Commit-Hash pinnen,
  die lesbare Version als Kommentar daneben.

## Arbeiten mit KI-Agenten

Die Regeln für Agenten stehen in [AGENTS.md](AGENTS.md), Ergänzungen
für Claude Code in [CLAUDE.md](CLAUDE.md). Kurz: Agenten committen nur
lokal und nur auf Bitte; Push, Pull Request und Merge macht ein Mensch.
Von Agenten erzeugte Änderungen vor dem Pull Request selbst lesen.
