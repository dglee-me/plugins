---
name: setup
description: "dstack step 0. Detect the AI tools and pane tool on this machine and write the dstack config. Runs on its own the first time any dstack step starts."
disable-model-invocation: true
argument-hint: "바꾸고 싶은 설정이 있으면 알려주세요. (e.g. 구현용 모델을 바꾸고 싶어.)"
---

# 0. Setup ⏸

Input: $ARGUMENTS

Do not read `references/common.md` or run Kickoff: setup needs neither. Use plain words and short tables.

The config lives at `~/.config/dstack/config.md`, per machine, never in a project or in this plugin's folder. If it exists, run the same steps; each question then starts with a keep option.

1. Detect, with one shell command for everything on disk. Do not call any model to test it.
   - Host: the AI tool running this skill, and the model names its subagent call accepts.
   - Other AI tools on PATH (`command -v`): e.g. codex, claude, gemini, cursor-agent, opencode, and wrappers around them such as teamclaude. Also any tool the user names. Skip the host's own CLI unless the user wants it as a separate tool.
   - For each tool found: its default model from its own config file (e.g. `model` in `~/.codex/config.toml`), with that file as the source. Do not list or search for other models. Use the run form and model flag you know for well-known tools (e.g. `codex exec`, `-m`); read `--help` only for a tool you do not know.
   - Pane tool, in this order: herdr (command exists and `HERDR_PANE_ID` set), tmux (command exists and `TMUX` set), else none.
   - Plugin source: the current folder if it is a git checkout of this plugin, else none. Not a question.
2. Show what was found in a short table: host and its models, other AI tools with their default model and its source, pane tool, plugin source.
3. Ask with the host's multiple-choice question tool (e.g. AskUserQuestion); without one, ask the same questions as numbered options in text. Ask the three questions in one call. Use "현재" only for the current config, never for the session's model.

   | Header | Question | Choice |
   |---|---|---|
   | 설계 | 설계 토론에 쓸 모델은? (여러 개 고르면 역할을 나눠 맡아요) | multiple |
   | 리뷰 | 설계 심사와 코드 리뷰에 쓸 모델은? (여러 개 고르면 역할을 나눠 맡아요) | multiple |
   | 구현 | 코드 작성에 쓸 모델은? | single |

   - Four options per question, in this order:
     - When a config exists: "그대로 두기 (Current: <its models>)", "지금 설정을 유지해요".
     - 설계 and 리뷰: the two strongest host models, then one other tool's default model. 구현: the lighter host models. Among the model options, the Recommended one comes first. Fill the rest the same way.
     - Last: "대화 중인 모델 사용" (`inherit`), "지금 대화하는 모델로 실행해요".
     - Anything else comes through the tool's free-text answer.
   - Label: the model alone for host models (e.g. `fable`), `<tool> · <model>` for other tools (e.g. `codex · gpt-5.6-sol`). One option per question gets ` (Recommended)`.
   - Description, always as "성능 · 비용": e.g. fable "가장 강함 · 비용 높음", opus "강함 · 비용 중간", sonnet "빠름 · 비용 낮음". For another tool: "다른 AI의 시각 · <config file> 기본 모델".
   - Recommend for 설계 the strongest model, for 리뷰 a model other than the 설계 recommendation, for 구현 the lightest that writes code well.
4. Write the config from the answers without asking again, and show it with its path. If 설계 and 리뷰 share a model, say so in one line. End with one line: "실행할 때 말로 바꿀 수 있어요. 예: `/dstack:review herdr로 codex한테 리뷰해줘`".

```markdown
# dstack config

## Tools
| Tool | Run command | Model flag |
|---|---|---|
| <tool> | <non-interactive run form> | <flag> |

## Tiers
| Tier | Tool | Model |
|---|---|---|
| 설계 | <tool> | <model or inherit> |
| 리뷰 | <tool> | <model or inherit> |
| 구현 | <tool> | <model or inherit> |

## Panes
<herdr | tmux | none>

## Plugin source
<absolute path of the plugin checkout | none>
```
