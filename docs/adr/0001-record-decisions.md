# 0001: Entscheidungen als ADRs festhalten

- Status: angenommen
- Datum: 2026-12-18

## Kontext

Dieses Repository ist mein persönliches Projekt-Template für agentisches
Programmieren. Viele Entscheidungen fallen im Gespräch mit KI-Assistenten;
ihre Begründung ginge sonst in Chatverläufen verloren. Wer das Template
nutzt, und Agenten, die im Repo arbeiten, sollen nachlesen können, warum
etwas so ist.

## Entscheidung

- Entscheidungen, die schwer rückgängig zu machen sind oder Folgen für
  Projekte aus dem Template haben, bekommen ein ADR in `docs/adr/`.
- Dateiname: vierstellige Nummer und kurzer englischer Titel,
  z. B. `0003-protection-before-content.md`. In welcher Sprache was
  geschrieben wird, regelt ADR 0002.
- Aufbau: Status, Datum, Kontext, Entscheidung, Konsequenzen,
  verworfene Alternativen. Neue ADRs starten mit einer Kopie von
  `0000-template.md`.
- Mögliche Status: vorgeschlagen, angenommen, verworfen,
  ersetzt durch NNNN.
- Ein ADR gilt mit dem Merge seines Pull Requests als angenommen. Bis
  dahin darf es im Pull Request geändert werden.
- Angenommene ADRs werden inhaltlich nicht mehr umgeschrieben; Tippfehler
  und Links dürfen korrigiert werden. Ändert sich eine Entscheidung,
  entsteht ein neues ADR; das alte bekommt den Status „ersetzt durch NNNN“.

## Konsequenzen

- Begründungen sind versioniert und liegen neben dem Code.
- Jede größere Entscheidung kostet ein kurzes Dokument.
- Agenten finden die ADRs über den Hinweis in `AGENTS.md` (siehe ADR 0004).

## Verworfene Alternativen

- Entscheidungen nur in einem privaten Handbuch: nicht versioniert und
  für andere nicht sichtbar.
