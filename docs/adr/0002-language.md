# 0002: Sprachregel

- Status: angenommen
- Datum: 2026-12-18

## Kontext

Im Repo mischen sich zwei Sprachen. Ohne Regel entscheidet jede Datei
anders.

## Entscheidung

- Deutsch: alles, was Menschen im Repo lesen: Dokumentation (README,
  ADRs, `CONTRIBUTING.md`, `SECURITY.md`, `AGENTS.md`, `CLAUDE.md`),
  PR-Beschreibungen, PR- und Issue-Vorlagen.
- Englisch: alles, was in der Git-Historie, im Code oder in
  Programmausgaben steht: Code, Kommentare in Code und
  Konfigurationsdateien, HTML-Kommentare in Markdown, Commit-Nachrichten,
  PR-Titel, Branch- und Dateinamen, Ausgaben von Skripten.
- Die Chat-Sprache eines Agenten ist eine persönliche Einstellung und
  gehört nicht ins Template (siehe ADR 0004).

## Konsequenzen

- Englische Commits, PR-Titel und Kommentare passen zu Werkzeugen und
  Konventionen wie Conventional Commits; deutsche Doku ist für mich
  genauer und schneller zu pflegen.
- Wer kein Deutsch liest, versteht die Doku nur mit Übersetzung.

## Verworfene Alternativen

- Alles auf Englisch: größere Reichweite, aber die Doku wäre für mich
  mühsamer zu schreiben und zu prüfen.
- Alles auf Deutsch: Conventional Commits und die meisten Werkzeuge
  erwarten Englisch.
