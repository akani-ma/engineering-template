# 0001: Entscheidungen als ADRs festhalten, Sprachregel

- Status: angenommen
- Datum: 2026-12-18

## Kontext

Dieses Repository ist mein persönliches Projekt-Template für agentisches
Programmieren. Viele Entscheidungen fallen im Gespräch mit KI-Assistenten;
ihre Begründung ginge sonst in Chatverläufen verloren. Wer das Template
nutzt, und Agenten, die im Repo arbeiten, sollen nachlesen können, warum
etwas so ist.

Außerdem mischen sich im Repo zwei Sprachen. Ohne Regel entscheidet
jede Datei anders.

## Entscheidung

### ADRs

- Entscheidungen, die schwer rückgängig zu machen sind oder Folgen für
  Projekte aus dem Template haben, bekommen ein ADR in `docs/adr/`.
- Dateiname: vierstellige Nummer und kurzer englischer Titel,
  z. B. `0002-protection-before-content.md`.
- Aufbau: Status, Datum, Kontext, Entscheidung, Konsequenzen,
  verworfene Alternativen.
- Angenommene ADRs werden nicht umgeschrieben. Ändert sich eine
  Entscheidung, entsteht ein neues ADR; das alte bekommt den Status
  „ersetzt durch NNNN“.

### Sprachregel

- Deutsch: Dokumentation, also README, ADRs, `CONTRIBUTING.md`,
  `SECURITY.md`, `AGENTS.md` und `CLAUDE.md`.
- Englisch: Code, Kommentare in Code und Konfigurationsdateien,
  HTML-Kommentare in Markdown-Dateien, Commit-Nachrichten und PR-Titel
  (Conventional Commits), Branch- und Dateinamen.
- Die Sprache, in der ein Agent im Chat antwortet, ist eine persönliche
  Einstellung und gehört nicht ins Template.

## Konsequenzen

- Begründungen sind versioniert und liegen neben dem Code.
- Jede größere Entscheidung kostet ein kurzes Dokument.
- Englische Commits und Kommentare passen zu Werkzeugen und Konventionen;
  deutsche Doku ist für mich genauer und schneller zu pflegen.
- Wer kein Deutsch liest, versteht die Doku nur mit Übersetzung.

## Verworfene Alternativen

- Entscheidungen nur in einem privaten Handbuch: nicht versioniert und
  für andere nicht sichtbar.
- Alles auf Englisch: größere Reichweite, aber die Doku wäre für mich
  mühsamer zu schreiben und zu prüfen.
- Alles auf Deutsch: Conventional Commits und die meisten Werkzeuge
  erwarten Englisch.
