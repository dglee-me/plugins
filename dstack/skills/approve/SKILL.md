---
name: approve
description: "dstack step 3. Get the agreed design judged by subagents or codex/claude and revise until GO."
disable-model-invocation: true
argument-hint: "승인받을 설계안 위치나 내용을 알려주세요. (e.g. scratchpad/design.md 승인받아줘.)"
---

# 3. Approval (repeat until GO)

Input: $ARGUMENTS

First read `../../references/common.md` (relative to this skill folder) and follow it. A ⏸ step ends with a stop for user confirmation.

- Subagents or codex/claude judge the design against principles 1–8.
- If there are blocking items, fix them and get judged again. Limit: 5 rounds.
- If principles conflict with each other, stop and tell the user.
