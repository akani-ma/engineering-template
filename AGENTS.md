<!--
  In projects created from this template, adapt the sections
  "Projekt" and "Befehle" to the new project.
-->

# AGENTS.md

Anweisungen für KI-Coding-Agenten in diesem Repository.

## Projekt

Template für agentisches Programmieren mit Claude Code: Repo-Schutz,
pre-commit-Hooks und Agenten-Konfiguration, die neue Projekte übernehmen.

- `scripts/setup-github-repo.sh` und `.github/rulesets/`: Einstellungen auf GitHub
- `.pre-commit-config.yaml`: Prüfungen vor jedem Commit, u. a. Gitleaks

## Befehle

- Alle Prüfungen: `pre-commit run --all-files`

Voraussetzung: Gitleaks und pre-commit sind installiert, `pre-commit install`
ist gelaufen. Fehlt etwas davon: abbrechen und melden, nichts installieren,
nichts überspringen.

## Arbeitsweise

- Ist der Umfang unklar oder wäre ein Schritt nötig, der nicht zur Aufgabe
  gehört: fragen statt raten.
- Vor Änderungen an mehr als zwei Dateien einen kurzen Plan zeigen und
  auf Freigabe warten.
- Nie direkt auf `main` arbeiten. Bist du auf `main`, zuerst einen Branch
  anlegen: `git switch -c <typ>/<kurzbeschreibung>`, z. B. `docs/agents-md`.
- Nur committen, wenn ausdrücklich darum gebeten wird, und nur lokal.
  Kein `git push`, keine Pull Requests, kein Merge: Das macht ein Mensch.
- Commit-Nachrichten im Format Conventional Commits auf Englisch,
  z. B. `docs: add contributing guide`.
- Code-Kommentare auf Englisch, Dokumentation auf Deutsch.
- Grundsatzentscheidungen stehen in `docs/adr/`. Widerspricht eine Aufgabe
  einem ADR: fragen. Neue Grundsatzentscheidungen als ADR vorschlagen.

## GitHub CLI

- Nur lesende `gh`-Befehle, z. B. `gh repo view`, `gh pr view`, `gh pr list`.
- `gh api` nur ohne `-X`, `--method`, `-f`, `-F`, `--field`, `--raw-field`
  und `--input`: Sobald Parameter dabei sind, schickt `gh api` einen POST.

## Prüfungen

- Die Hooks nie umgehen: kein `--no-verify`, keine Änderungen in `.git/hooks`.
- Schlägt ein Hook fehl: abbrechen und melden, welcher Hook was beanstandet.
- Hat ein Hook Dateien automatisch korrigiert: die Änderung zeigen und
  auf Freigabe warten, bevor du sie stagst.
- Meldet Gitleaks einen Fund: nichts löschen oder umschreiben, sofort
  Datei und Zeile melden, den Wert nicht ausgeben.

## Shell-Befehle

- Ein einfacher Befehl pro Aufruf. Keine Ketten mit `&&`, `;` oder `|`,
  keine Befehlsersetzung `$(...)`, keine Variablen, wenn es ohne geht.
- Nichts außerhalb des Repo-Ordners schreiben, nichts systemweit installieren.
- Wird ein Befehl blockiert: nicht umformuliert erneut versuchen,
  sondern melden, welcher Befehl woran scheiterte.

## Nur auf ausdrückliche Anweisung ändern

- `AGENTS.md`, `CLAUDE.md`, `.claude/`, `.github/`, `.pre-commit-config.yaml`,
  `scripts/setup-github-repo.sh`, `SECURITY.md`
- Neue Abhängigkeiten, Hooks, Actions oder Skills. Externe Versionen per
  Commit-Hash pinnen, die lesbare Version als Kommentar daneben
  (z. B. `# frozen: v6.0.0`).

## Secrets

- `.env`-Dateien nicht lesen (Ausnahme: `.env.example`).
- Niemals echte Secrets, Tokens oder Zugangsdaten in Dateien schreiben
  oder ausgeben. Für Beispiele Platzhalter wie `YOUR_TOKEN` verwenden.

## Definition of Done

- Alle pre-commit-Hooks grün; sobald es Tests gibt, auch die Tests.
- Änderungen kurz zusammengefasst und eine Commit-Nachricht nach
  Conventional Commits vorgeschlagen.
- Bei Änderungen, die für Nutzer des Templates relevant sind: einen Eintrag
  unter "Unreleased" in `CHANGELOG.md` ergänzen (Deutsch, Kategorien nach
  Keep a Changelog).
