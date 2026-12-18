<!--
  After creating a repo from this template, adapt this file to the new project
  (description, scope, maintainer). In private repos the "Report a vulnerability"
  button does not exist: name another private contact there instead.
-->

# Sicherheitsrichtlinie

## Unterstützte Versionen

Dieses Repository ist ein Template für agentisches Programmieren mit Claude Code.
Unterstützt wird nur die jeweils neueste Version. Korrekturen fließen in den
Branch `main` und in die nächste Version ein; ältere Versionen erhalten keine
eigenen Korrekturen.

## Sicherheitslücke melden

Bitte melde Sicherheitslücken **nicht** über öffentliche Issues,
Pull Requests oder Discussions.

Nutze stattdessen die private Meldefunktion von GitHub:

1. Öffne den Reiter **Security** dieses Repositorys.
2. Klicke auf **Report a vulnerability**.
3. Beschreibe das Problem, die betroffenen Dateien und, wenn möglich,
   die Schritte, mit denen es sich nachvollziehen lässt.

Schicke in deiner Meldung bitte keine echten Secrets, Tokens oder
Zugangsdaten mit. Ein Platzhalter und die Angabe, in welcher Datei und Zeile das Secret steht, reichen aus.

## Was du erwarten kannst

Dieses Projekt wird von einer Einzelperson gepflegt. Ich bestätige den
Eingang einer Meldung in der Regel innerhalb von 7 Tagen und melde mich
mit einer Einschätzung, sobald ich das Problem geprüft habe. Ist die
Lücke bestätigt, behebe ich sie über einen Pull Request und veröffentliche
anschließend ein Security Advisory. Auf Wunsch wirst du darin genannt.

## Geltungsbereich

Im Geltungsbereich sind die Dateien dieses Repositorys, zum Beispiel:

- Setup-Skripte und Ruleset-Definitionen (`scripts/`, `.github/`)
- die pre-commit-Konfiguration
- Agenten-Konfiguration wie Claude-Code-Einstellungen, Hooks und Skills

Nicht im Geltungsbereich:

- Schwachstellen in eingebundenen Fremdwerkzeugen (zum Beispiel pre-commit,
  Gitleaks oder Claude Code). Bitte melde sie direkt an deren Maintainer.
- Projekte, die aus diesem Template erzeugt wurden. Für sie sind deren
  Besitzer verantwortlich.
