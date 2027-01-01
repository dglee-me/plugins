# dstack

[한국어](./README.md) | English

A feature development workflow that turns requirements into constraints, writes them as tests, and proves that those tests really guard the requirements.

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

```
spec ⏸ → (architect ⏸) → build → verify
```

| Step | Question | What it does |
|---|---|---|
| 1. `/dstack:spec` ⏸ | What to build? | Asks about the boundaries, exceptions and permissions the requirement leaves out, and shows the constraints on one screen. Adds a text wireframe for screens and call-site code for APIs other developers use. Also settles whether step 2 is needed. |
| 2. `/dstack:architect` ⏸ | How to build it? | Only when an API, data structure, permission or dependency changes, or the work is hard to undo. Compares options including the smallest one, you decide item by item, then the core role judges it until nothing blocks (up to 3 rounds). |
| 3. `/dstack:build` | Is it built? | An implementer that does not build the feature first writes a test per constraint. The tests must fail on the current code and are then locked, and other implementers build until all pass. Ask for tests only and it stops there, so you can write the code yourself. |
| 4. `/dstack:verify` | Can it be trusted? | Breaks each constraint on purpose in a copy to prove a test catches it, then reviews the change and runs e2e in production mode. Each part can also run alone. |

Steps marked ⏸ stop at the end and wait for you. `/dstack:all` runs them in order, and each step can also run alone. The first run starts with step 0 (`/dstack:setup`), which picks AI tools and models.

What users notice is settled in step 1. What only developers notice is settled in step 2.

### Constraints and tests

Step 1 shows a table like this, and you decide by ID.

| ID | Constraint | Without it | Check |
|---|---|---|---|
| S1 | An order that has shipped cannot be cancelled | Refunded while in delivery | unit test |
| S2 | Cancelling at the same time refunds only once | Refunded twice | concurrent requests on a real database |

- About 7 constraints at most. Beyond that, it proposes splitting the feature.
- The constraint sentence becomes the test name, so the test names alone read as the requirements.
- Tests stay around 10 lines, with the value that decides the result visible in the body.
- When a unit test cannot catch it, the lightest of fixtures, a real database, a stub server or a fixed clock is used.

Step 4 reports like this.

| ID | Constraint | Broken on purpose | Result |
|---|---|---|---|
| S2 | Cancelling at the same time refunds only once | Removed the double-refund guard | ❌ Not proven: every test still passed |
| S1 | An order that has shipped cannot be cancelled | Removed the shipping check | ✅ Proven |

A test that is not proven is made stricter, without changing the constraint, and tried again. After three attempts it is reported as is.

### Bugs take the same path

A bug is treated as a missing constraint: add the constraint, see a test fail, fix it, prove it. Bugs found in review work the same way. A new constraint always needs your approval.

### Two ways on after approval

The last approval is step 2, or step 1 when step 2 is skipped.

- **One step at a time:** call the next step yourself, such as `/dstack:build`. It runs that step only and stops. Review findings are fixed only as you decide by ID.
- **Delegate the rest:** paste the `/goal` line shown at the last approval, or say "끝까지 진행해". The line carries the hash of what you approved. Use auto mode to run without permission prompts too.

Once delegated:

- Inside what you approved and undoable: it goes ahead and records it. Otherwise it stops and asks. Changes to stored data, new constraints and loosened tests are always asked.
- It stops and reports when three attempts bring the same test no closer to passing, or after about 20 turns. `/goal`'s checking model judges the count from the conversation, so it is not an exact limit.
- At the end it lists what it decided on its own in a table by ID, so you can pick what to undo.
- It commits only when you ask.

### Scale

The design in step 2 and the review in step 4 run at the scale confirmed in step 1. You can also just say it ("깊게 해줘").

| Scale | When |
|---|---|
| 기본 (basic) | Most features. One participant covers every perspective as a checklist. |
| 깊게 (deep) | Hard-to-undo work such as security, permissions, payment or data structure. One participant per role (up to 4). |

### Other commands

| Command | What it does |
|---|---|
| `/dstack:quick` | Makes a small change right away and shows the result. Stops and suggests the full flow when the change grows. |
| `/dstack:learn` | Turns the corrections from a session into rules for all your projects. Only approved ones are added, to your own rules (`~/.config/dstack/rules.md`). Caught bugs become proposed checks (lint, tests), and rules no longer needed become removal candidates. |

### Changes from 0.6

| 0.6 | 0.7 |
|---|---|
| Requirements in `architect` | `spec` |
| Design, decision and judging in `architect` | `architect` (only when needed) |
| `review`, `test` | `verify` |

## Project files

dstack keeps these files per project in `~/.config/dstack/projects/<repo name>-<hash>/`, never in the project folder. The hash comes from the repo path, so repos with the same name do not collide. Worktrees share the same folder.

| File | Contents |
|---|---|
| `<feature>.md` | Feature notes: status (in progress, done, dropped), the starting commit and changes, proven constraints, decisions with reasons, rejected options, failed attempts, next step. Holds the current state only (up to 20 KB), updated by every step and checked by a script, so a new session can pick up. |
| `<feature>-spec.md` | The approved constraints and their checks, with the wireframe or call sites. |
| `<feature>-design.md` | The agreed design in full. Exists only when step 2 ran. Read only by steps that need it. |
| `<feature>-log.md` | Detailed history: finished work, past reviews, measurements. Not read at the start, only searched when needed. |
| `<feature>.lock`, `<feature>.lock.d/` | Hashes of the approved spec and design and the judging tests, with a copy of each as it was locked. Never overwritten, so a file edited and locked again still shows what changed since the first lock. Edits are not stopped; build and verify compare first and find them. Deleted after you have gone through the final table. |
| `verify.md` | If the project has a verification skill under `.claude/skills/`, that comes first and this file holds only what it lacks. How to verify: run command, seed data, test accounts, URLs that reach each screen state. Shared by build, quick and verify. Holds no secret values, only where each comes from (e.g. an environment variable name). Describes a test environment in production mode, never the real production system. |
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
├── scripts/checks.sh        locks and compares the spec, design and judging tests, checks feature notes
└── skills/                  setup, all, spec, architect, build, verify, quick, learn
```
