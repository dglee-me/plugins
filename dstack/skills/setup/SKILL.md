---
name: setup
description: "dstack step 0. Detect the AI tools and pane tool on this machine and write the dstack config. Runs on its own the first time any dstack step starts."
disable-model-invocation: true
argument-hint: "바꾸고 싶은 설정이 있으면 알려주세요. (e.g. 구현용 모델을 바꾸고 싶어.)"
---

# 0. Setup ⏸

Input: $ARGUMENTS

First read `../../references/common.md` (relative to this skill folder) and follow its 판단 기준 and 나와 일하는 방식. Skip its step 1 Kickoff.

The config lives at `~/.config/dstack/config.md`, per machine, never in a project or in this plugin's folder. If it exists, show it and change only what the user asks.

1. Detect:
   - Host: the AI tool running this skill, and the model names its subagent call accepts.
   - Other AI tools on PATH (`command -v`): e.g. codex, claude, gemini, cursor-agent, opencode, and wrappers around them such as teamclaude. Also any tool the user names. Skip the host's own CLI unless the user wants it as a separate tool.
   - For each tool found, read its `--help` to find the non-interactive run form and the model flag.
   - Pane tool, in this order: herdr (command exists and `HERDR_PANE_ID` set), tmux (command exists and `TMUX` set), else none.
   - Plugin source: ask whether the user keeps a git checkout of this plugin to edit. The learn skill writes approved rules there; without one, it writes them to `~/.config/dstack/rules.md`.
2. Check each candidate model with one minimal call that asks it to reply OK: host models through a subagent on that model, other tools through their run command. Record which work, and the error for each that fails.
3. Propose the config in one table and stop for the user to confirm or edit:
   - Agents: host subagents only, or other AI tools too. Ask the user; do not choose for them. Offer "other AI tools too" only when one was found.
   - Only models that passed the check go into tiers. List the failed ones apart, with their error.
   - 설계·리뷰 tier: one or more tool and model pairs. Prefer the strongest models, and more than one pair when available so roles land on different models.
   - 구현 tier: one tool and model pair. Prefer a lighter, faster model than the 설계·리뷰 tier.
   - Pane tool.
   - Plugin source path, or none.
   - With host subagents only, both tiers use host models.
4. Write the confirmed config in the format below and show its path.

```markdown
# dstack config

## Tools
| Tool | Run command | Model flag |
|---|---|---|
| <tool> | <non-interactive run form> | <flag> |

## Tiers
| Tier | Tool | Model |
|---|---|---|
| 설계·리뷰 | <tool> | <model> |
| 구현 | <tool> | <model> |

## Agents
<host only | other AI tools too>

## Panes
<herdr | tmux | none>

## Plugin source
<absolute path of the plugin checkout | none>
```
