# 0004: Anweisungen und Grenzen für KI-Agenten

- Status: angenommen
- Datum: 2026-12-18

## Kontext

Verschiedene Coding-Agenten lesen verschiedene Dateien: die meisten
`AGENTS.md`, Claude Code `CLAUDE.md`. Seit v2.1.277 (18.09.2026) liest
Claude Code `AGENTS.md` nur, wenn es keine `CLAUDE.md` gibt
(Quelle: <https://code.claude.com/docs/en/memory>, Abschnitt AGENTS.md).
Solche Dateien sind Anweisungen, keine Sperren: Ein Agent soll sich daran
halten, garantiert ist es nicht. Die technischen Schutzmechanismen
(Sandbox, pre-commit, Branch-Schutz) beschreibt ADR 0003.

## Entscheidung

- `AGENTS.md` enthält alle Regeln, die für jeden Agenten gelten.
- `CLAUDE.md` bindet sie in der ersten Zeile mit `@AGENTS.md` ein und
  ergänzt nur, was es so nur bei Claude Code gibt.
- Agenten committen nur lokal und nur, wenn ich ausdrücklich darum bitte.
  Push, Pull Request und Merge mache ich selbst. Einstellungen auf GitHub
  ändern Agenten nicht.
- Geschützte Dateien ändern Agenten nur auf ausdrückliche Anweisung.
  Die gültige Liste geschützter Dateien steht in `AGENTS.md`.
- Persönliche Vorlieben (z. B. Chat-Sprache) stehen in meiner globalen
  `~/.claude/CLAUDE.md`, nicht im Template.
- Die Zeile `Co-Authored-By`, die Claude Code an Commits anhängt, ist
  erlaubt. Ob sie in der Commit-Nachricht auf `main` landet, entscheide
  ich pro Pull Request beim Squash-Merge.

## Konsequenzen

- Jede gemeinsame Regel steht nur einmal im Repo und gilt auch für
  andere Agenten.
- Der Import in `CLAUDE.md` muss intakt bleiben; prüfen lässt er sich
  in Claude Code mit `/memory`.
- Weil die Regeln nur Anweisungen sind, sind später Sperren geplant:
  Deny-Regeln in `.claude/settings.json` (z. B. für `git push` und
  `git commit --no-verify`) und bei Bedarf Hooks.

## Verworfene Alternativen

- Nur `CLAUDE.md`: Andere Agenten läsen die Regeln nicht.
- Nur `AGENTS.md`: Claude Code liest sie zwar, aber es gäbe keinen Ort
  für Claude-spezifische Ergänzungen.
- `CLAUDE.md` als symbolischer Link auf `AGENTS.md`: ebenfalls kein Platz
  für Ergänzungen; unter Windows braucht ein solcher Link Sonderrechte.
- Co-Author-Zeile grundsätzlich abschalten: Sie macht transparent, wo ein
  Agent mitgearbeitet hat; das passt zu diesem Repo.
