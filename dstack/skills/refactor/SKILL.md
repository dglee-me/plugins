---
name: refactor
description: "dstack step 6. Review changed code for optimization and refactoring via subagents or codex/claude."
disable-model-invocation: true
argument-hint: "검토할 변경 범위를 알려주세요. (e.g. 지금 Local Changes 리팩토링 검토해줘.)"
---

# 6. Optimization and refactor review

Input: $ARGUMENTS

First read `../../references/common.md` (relative to this skill folder) and follow it. A ⏸ step ends with a stop for user confirmation.

- Subagents or codex/claude review.
- Criteria: 판단 기준 3, 4, 6, 8. Look for patches, per-type branching, needless if-else, inefficiency, code volume, new comments.
- Fix code changed in this work. For existing code, only propose.
