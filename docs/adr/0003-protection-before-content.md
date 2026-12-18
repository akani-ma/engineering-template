# 0003: Schutz zuerst, dann Inhalte

- Status: angenommen
- Datum: 2026-12-18

## Kontext

In diesem Repo schreiben KI-Agenten Dateien und führen Befehle aus. Das Repo
ist öffentlich: Ein einmal gepushtes Secret lässt sich nicht zuverlässig
zurückholen. Außerdem übernimmt GitHub beim Anlegen eines Repos aus einem
Template weder Rulesets noch Repo-Einstellungen.

## Entscheidung

Bevor inhaltliche Dateien dazukommen, stehen die Schutzmechanismen:

1. **Branch-Schutz:** Änderungen an `main` nur per Pull Request, nur
   Squash-Merge, kein Force-Push, kein Löschen. 0 erforderliche Approvals,
   weil ich allein arbeite. Das Ruleset liegt als JSON in
   `.github/rulesets/main.json`; `scripts/setup-github-repo.sh` wendet es
   an und setzt Merge-Einstellungen (nur Squash-Merge, Branch nach dem
   Merge automatisch löschen mit `--delete-branch-on-merge`) und
   Sicherheitseinstellungen (Dependabot, bei öffentlichen Repos Secret
   Scanning, Push Protection und private Meldungen von
   Sicherheitslücken). Das Skript ist wiederholbar.
2. **pre-commit:** Vor jedem Commit laufen Datei-Prüfungen und Gitleaks.
   Gitleaks läuft als systemweit installiertes Programm
   (`language: system`) und zeigt Funde nur geschwärzt an (`--redact`).
3. **Fremdcode:** Externe Bausteine werden auf einen Commit-Hash gepinnt,
   die lesbare Version steht als Kommentar daneben. Vor der Übernahme
   prüfe ich Herkunft, Pflege, Lizenz und bei kleinem Umfang den Code.
4. **Claude Code:** Strict Sandbox Mode (blockierte Befehle werden nicht
   außerhalb der Sandbox wiederholt; ohne Sandbox startet Claude Code
   nicht) und Start im manuellen Berechtigungsmodus. Welche Regeln
   Agenten zusätzlich befolgen, steht in ADR 0004.

## Konsequenzen

- Secrets werden schon vor dem Commit erkannt; `main` hat einen linearen
  Verlauf mit einem Commit pro PR.
- Jeder Klon braucht Gitleaks und pre-commit sowie `pre-commit install`.
  Fehlt Gitleaks, schlägt jeder Commit fehl; das ist gewollt.
- pre-commit lässt sich mit `git commit --no-verify` umgehen. Geplant ist
  deshalb Gitleaks zusätzlich in CI als Pflichtprüfung.
- Die Gitleaks-Version steht nicht im Repo, weil das Programm systemweit
  installiert ist.
- Die Sandbox-Einstellungen liegen bisher nur lokal
  (`.claude/settings.local.json`). Später geplant: sie ins Template
  übernehmen.
- In privaten Repos aus dem Template fehlen Secret Scanning und private
  Meldungen, weil GitHub sie dort nicht kostenlos anbietet.

## Verworfene Alternativen

- Schutz erst nach den Inhalten: Schon der erste Commit hätte ein Secret
  enthalten können.
- Branch-Schutz nur per Hand in den Einstellungen: geht beim Anlegen
  aus dem Template verloren und ist nicht nachvollziehbar.
- Versionen per Tag statt Hash: Tags lassen sich nachträglich verschieben
  (bekanntes Beispiel: `tj-actions/changed-files`, 2025).
- Gitleaks-Hook, den pre-commit selbst installiert: Die Version stünde
  dann im Repo; vorerst zugunsten des systemweiten Programms verworfen.
  Neu bewerten, wenn Gitleaks in CI kommt.
