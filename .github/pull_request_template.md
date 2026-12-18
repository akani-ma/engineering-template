<!--
  PR title: Conventional Commits in English, e.g. "docs: add contributing guide".
  With squash merge, the title becomes the commit message on main.
-->

## Was und warum

<!-- What changes, and which problem does it solve? -->

## Prüfung

- [ ] `pre-commit run --all-files` ist grün
- [ ] Diff selbst gelesen, auch von Agenten erzeugte Änderungen
- [ ] Keine Secrets, Tokens oder `.env`-Inhalte im Diff
- [ ] Neue Fremdbausteine per Hash gepinnt, Herkunft und Lizenz geprüft
- [ ] Doku angepasst, falls nötig
- [ ] `CHANGELOG.md` unter „Unreleased“ ergänzt, falls für Nutzer relevant


## Hinweise

<!-- Optional: open questions, known gaps, follow-up PRs -->
