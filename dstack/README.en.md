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

Steps marked ⏸ stop at the end and wait for you. `/dstack:all` runs steps 1–8 in order, and step 0 (setup) first only when there is no config. Each step can also run alone.

| Step | Command | What it does |
|---|---|---|
| 0. Setup ⏸ | `/dstack:setup` | Picks AI tools, models and pane tool. Runs on its own when there is no config. |
| 1. Kickoff | (automatic) | Reads project instructions, memory, the tech stack and `git status`. |
| 2. Requirements ⏸ | `/dstack:require` | Numbers requirements and acceptance criteria (conditions for done), and sets the roster by screen and security. |
| 3. Design debate ⏸ | `/dstack:architect` | Each participant drafts, then rebuts the others. You decide item by item from a comparison table. |
| 4. Approval | `/dstack:approve` | Participants judge the design. It is revised until nothing blocks (up to 5 rounds). |
| 5. Build | `/dstack:build` | The implementer builds the design, and stops to report instead of deviating. |
| 6. Review | `/dstack:review` | Each participant reviews critically from its role. |
| 7. Refactor review | `/dstack:refactor` | The senior developer looks for patches, branching sprawl and design patterns. |
| 8. Test | `/dstack:test` | Runs e2e in production mode. Security features always get IDOR cases. |

| Other commands | What it does |
|---|---|
| `/dstack:quick` | Makes a small change right away and shows the result. Stops and suggests the full flow when the change grows. |
| `/dstack:learn` | Turns the corrections from a session into rules for all your projects. Only approved ones are added, to your own rules (`~/.config/dstack/rules.md`). |

## More

| What | Where |
|---|---|
| Criteria and working style | [`references/common.md`](./references/common.md) |
| Roster by feature type | [`references/common.md`, Feature type and roster](./references/common.md#feature-type-and-roster) |
| The 9 roles (CTO, CSO, developer, senior developer, senior UI/UX designer, designer, user, operator, implementer) | [`agents/`](./agents) |
| Config fields | [`skills/setup/SKILL.md`](./skills/setup/SKILL.md) |

## Layout

```
dstack/
├── .claude-plugin/plugin.json
├── references/common.md     criteria, working style, agent calls, roster, kickoff
├── agents/                  9 role files
└── skills/                  setup, all, require, architect, approve, build, review, refactor, test, quick, learn
```
