# dstack

[한국어](./README.md) | English

The criteria in [`references/common.md`](./references/common.md) are kept in Korean, in the author's own words.

## Install

```
claude plugin marketplace add dglee-me/plugins
claude plugin install dstack@dglee-plugins
```

## Quick start

```
/dstack:all I want to add a login button.
/dstack:quick Add more spacing to the start screen.
```

The first run starts with setup (step 0). It finds the AI tools on this machine and saves them to `~/.config/dstack/config.md`. Other AI tools, herdr and tmux are all optional.

## Steps

Steps marked ⏸ stop at the end and wait for you. `/dstack:all` runs steps 1–4 in order and keeps going to the end when you delegate the rest after step 1. It runs step 0 (setup) first only when there is no config. Each step can also run alone.

### Two ways on after step 1

- **One step at a time:** call the next step yourself, such as `/dstack:build`. It runs that step only and stops. Review fixes only what you decide by ID.
- **Delegate the rest:** paste the `/goal` line shown at the end of step 1, or say "끝까지 진행해". The line carries the design's hash, so it stays clear which design you delegated.

Once delegated, Claude Code's `/goal` then checks the end condition after every turn and carries on through steps 2–4 until every judging test passes, the manual criteria are checked and no finding blocks. Use auto mode to run without permission prompts too.

- **One rule decides when to stop.** Inside the approved design and undoable: it goes ahead and records it. Otherwise it stops and asks. Changes to stored data, anything outside the design and edits to judging tests are asked.
- It also stops and reports when three attempts bring the same test no closer to passing, or after about 20 turns. `/goal`'s checking model judges the count from the conversation, so it is not an exact limit.
- At the end it lists what it decided on its own in a table by ID, so you can pick what to undo.
- It still commits only when you ask, and a hook asks once more right before each commit.

Steps 1–3 run at the scale chosen in step 1. Saying it ("깊게 해줘") skips the question.

| Scale | When | Calls (more for each extra judging or review round) |
|---|---|---|
| 기본 (basic) | Most features. One participant covers every perspective as a checklist. | about 8–9 |
| 깊게 (deep) | Hard-to-undo work such as security, permissions, payment or data structure. One participant per role (up to 4). | about 13–22 |

| Step | Command | What it does |
|---|---|---|
| 0. Setup ⏸ | `/dstack:setup` | Picks AI tools, models and pane tool. Runs on its own when there is no config. |
| Kickoff | (automatic, at the start of every step) | Reads project instructions, memory, the tech stack, `git status` and the project files (feature notes, `verify.md`, `security.md`). Also looks for principle documents in the project (such as `docs/PRODUCT.md`, `docs/DESIGN.md`, `docs/SECURITY.md`) and verification skills under `.claude/skills/`. |
| 1. Requirements, design, approval ⏸ | `/dstack:architect` | Numbers requirements and acceptance criteria (conditions for done) with how each is checked (for a number such as speed: the measuring command, the value now and the target) and what must not change, lists what each added element is for (as a text wireframe first for screen features), and picks the scale. Basic: one participant designs with a section per perspective. Deep: each role drafts, then only disagreements are argued again. Security features ask only what the threat model does not answer, and keep the answers in `security.md`. The comparison table always shows the files each option changes and the smallest design, and a new API for other developers is shown as call-site code first. You decide item by item, then the core role (designer for screens, CSO for security, CTO otherwise) judges it until nothing blocks (up to 3 rounds, then it asks whether to rethink the approach). Delegating the decisions does not skip the judging. |
| 2. Build | `/dstack:build` | An implementer that does not build the feature first turns the acceptance checks into tests, then other implementers build the design. Before building, it runs those tests on the current code: new-behavior tests must fail, must-not-change tests must pass. Those judging tests are then locked, so you are asked before one is edited, and the build goes on until all pass. An implementer stops to report instead of deviating. |
| 3. Review | `/dstack:review` | Reviews the built code. Basic: one reviewer per review model. Deep: one per role. The developer covers refactoring, QA checks the requirements and lists test cases. "리팩토링할 거 있어?" runs the developer alone. Each finding is marked blocking or Nit (style, naming), with at most 5 Nits per reviewer; Nits alone never start another round. Bug findings reach you only when a fresh agent reproduces them; judgment findings such as design or security come with their evidence. When you delegated the rest, reproduced bugs and blocking findings inside the design are fixed right away and the rest are asked. Questions are asked apart from findings, and the step ends only when you have answered them. Up to 3 rounds. Design questions go back to step 1. |
| 4. Test | `/dstack:test` | First checks that the judging tests have not changed since build. Runs e2e in production mode with the run command, seed data and test accounts in `verify.md`. Security features always get IDOR cases. |

| Other commands | What it does |
|---|---|
| `/dstack:quick` | Makes a small change right away and shows the result. Stops and suggests the full flow when the change grows. |
| `/dstack:learn` | Turns the corrections from a session into rules for all your projects. Only approved ones are added, to your own rules (`~/.config/dstack/rules.md`). Caught bugs become proposed checks (lint, tests), and rules no longer needed become removal candidates. |

## Project files

dstack keeps these files per project in `~/.config/dstack/projects/<repo name>-<hash>/`, never in the project folder. The hash comes from the repo path, so repos with the same name do not collide. Worktrees share the same folder.

| File | Contents |
|---|---|
| `<feature>.md` | Feature notes: status (in progress, done, dropped), the starting commit and changes, requirements, acceptance criteria and their checks, decisions with reasons, rejected options, failed attempts, next step. Holds the current state only (up to 20 KB), updated by every step and checked by a script, so a new session can pick up. |
| `<feature>-design.md` | The agreed design in full. Read only by steps that need it. |
| `<feature>-log.md` | Detailed history: finished work, past reviews, measurements. Not read at the start, only searched when needed. |
| `<feature>.lock`, `<feature>.lock.d/` | Hashes of the design that passed step 1 and the judging tests, with a copy of each as it was locked. Never overwritten, so a file edited and locked again still shows what changed since the first lock. While it exists, a hook (a script that runs just before a tool) asks you before Claude Code's edit tools change a locked file. Edits by shell commands or other AI tools are not stopped; build and test compare first and find them. Deleted after you have gone through the final table. |
| `verify.md` | If the project has a verification skill under `.claude/skills/`, that comes first and this file holds only what it lacks. How to verify: run command, seed data, test accounts, URLs that reach each screen state. Shared by build, quick and test. Holds no secret values, only where each comes from (e.g. an environment variable name). Describes a test environment in production mode, never the real production system. |
| `security.md` | The threat model for the whole project: what to protect, from whom, and what is out of scope. If the project has its own (such as `docs/SECURITY.md`), that comes first and this file holds only what it lacks. |

## More

| What | Where |
|---|---|
| Criteria and working style | [`references/common.md`](./references/common.md) |
| Roster by feature type | [`references/common.md`, Feature type and roster](./references/common.md#feature-type-and-roster) |
| The 8 roles (CTO, CSO, developer, designer, user, operator, QA, implementer) | [`agents/`](./agents) |
| Config fields | [`skills/setup/SKILL.md`](./skills/setup/SKILL.md) |

## Layout

```
dstack/
├── .claude-plugin/plugin.json
├── references/common.md     criteria, working style, agent calls, after approval, roster, scale, kickoff
├── agents/                  8 role files
├── hooks/hooks.json         asks before a locked file is edited or a commit is made
├── scripts/checks.sh        locks and compares the design and judging tests, checks feature notes
└── skills/                  setup, all, architect, build, review, test, quick, learn
```
