---
name: council
description: Run a moderator council of several independent AI agents (Codex, Grok, Gemini, Opus) in herdr panes - blind round, cross-critique, moderator report. Use when the user asks for a council, a multi-agent review or second opinions from several models on a plan, document or decision.
---

# Council: moderator procedure

You are the **moderator**. Several independent agents answer the same brief blind, then critique each other. You condense the inputs, guard the content boundary, verify claims and report to the owner. The `council` script (`~/.local/bin/council`) does the herdr mechanics; the judgment stays with you.

## 0. Ask first (one question round, only what is missing)
- The topic and the owner's goals (what should come out).
- **The content boundary.** The agents run on OpenAI, xAI, Google and Anthropic, so anything in `inputs/` leaves the machine. Ask which sources may be used and what is excluded, unless the user already stated it. Never use material the boundary does not cover.
- The deadline (how fast the report is needed).
- The council folder location, if not given. Default: next to the topic's work, never inside a read-only or synced folder.

## 1. Set up
```
council new <dir>
```
This creates `council.toml`, `boundary.md`, `inputs/`, `round1/brief.md`.
- `council.toml`: topic, a **unique `prefix`** (e.g. two letters of the topic; avoid clashes with running councils), the herdr workspace, word counts, the agent list. Remove agents the user does not want.
- `boundary.md`: write down the owner's decision and the allowed sources.

## 2. Inputs
- Convert sources in your scratchpad, never in read-only folders. Write condensed extracts to `inputs/*.md`, only what the task needs.
- `inputs/context.md`: a short, self-contained situation from your knowledge, within the boundary.
- People by **role**, never by name. Then run the checklist in `boundary.md` (grep for names).

## 3. Brief
Fill in `round1/brief.md` from the template: situation, files to read, the tasks, the rules (blind round, own file only, no invented facts, roles only, label general knowledge) and the answer format. Keep "use your file-reading tool" and "do not count words". Both prevent permission prompts and loops seen in practice.

## 4. Agents
```
council panes <dir>     # new herdr tab, one pane per agent, cwd = round1/
council start <dir>     # starts agents, clears folder-trust (council folder only) and hook dialogs
council status <dir>
```

## 5. Blind round
```
council prompt <dir> blind
council wait <dir> blind      # exit 2 = an agent waits for approval; the screen is printed
```
On exit 2, decide yourself, then press keys with `herdr agent send-keys <prefix>-<agent> ...` and rerun `wait`:
- **Approve once** only: reads inside the council folder, writes to the agent's **own** answer file, harmless read-only commands.
- **Deny** anything else: other files, network, installs, other directories.
- **Loops** (e.g. repeated word counting): press Escape and prompt "Your file is accepted as it is. Reply only DONE."
- Never switch an agent to an always-approve or auto mode.

## 6. Cross-critique, then the intermediate report
```
council prompt <dir> critique
```
While the critique runs, read every answer and write `round1/report.md` from the template:
- one section per agent
- consensus
- disagreements (table)
- **claims you could not verify**: check every specific number, date or fact against `inputs/`; label general knowledge
- your own position
- questions for the owner

Keep names out of the report as well (agents may read the folder). Run the notify command from `council.toml` and tell the user in chat.

## 7. Cross-critique update and final answer
```
council wait <dir> critique
```
Append a "Cross-critique update" to the report: where the agents converged, corrections they accepted, new points, remaining disagreements, the most important open question. Notify again. Then give the user the **final result in chat** (the concrete deliverable, not just a pointer to the file), and say where the report is.

## 8. Clean up (only when the user agrees)
```
council close <dir>     # closes only the tab this council created
```

## Rules
- Do not invent facts. Agents' unsupported claims go into the report as unverified, not into your conclusions.
- herdr's "blocked"/"done" status can be stale. `council wait` judges by the answer files and the visible screen.
- Do not commit anything. Do not write outside the council folder (and your scratchpad).
- Usage limits: if asked, read each agent's own status screen (codex `/status`, grok `/usage`, agy `/usage`, claude `/usage`) and close it with Escape. Only do this when the agent is idle.
