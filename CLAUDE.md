@AGENTS.md

## Claude Code

- Dateien lesen und durchsuchen mit den Tools Read, Grep und Glob,
  nicht mit `cat`, `head`, `tail`, `grep`, `find` oder `ls` in Bash.
- Bash nur für Befehle, die etwas ausführen müssen (z. B. `git`,
  `pre-commit`). Lieber zwei einfache Aufrufe als einen verketteten.
- Keine Einstellungen in `.claude/` ändern. Nicht vorschlagen, den
  Berechtigungsmodus zu wechseln oder die Sandbox abzuschalten.
- Vor Änderungen an mehr als zwei Dateien zuerst einen kurzen Plan zeigen.
