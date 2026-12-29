# Content boundary for this council

Owner decision (date, who): FILL IN

The agents run on several external providers (OpenAI, xAI, Google, Anthropic). Only what is listed here may go into `inputs/`, the brief, or prompts.

## Allowed sources
- FILL IN (path → what is extracted)

## Rules
- People by **role**, never by name.
- Excluded: FILL IN (e.g. finances, personal data, incident details, anything else from the source folder).
- Extracts are condensed to what the task needs, not copied whole.

## Moderator check before the blind round
- [ ] Every file in `inputs/` comes from an allowed source.
- [ ] No names: `grep -nE '<name1>|<name2>' inputs/*.md round1/brief.md` is empty.
- [ ] No excluded content.
