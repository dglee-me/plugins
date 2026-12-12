---
name: architect
description: "dstack step 2. Draft a design, run a codex/claude debate, and let the user decide item by item."
disable-model-invocation: true
argument-hint: "설계할 기능과 확정된 요구사항·원칙을 알려주세요. (e.g. 로그인 버튼 설계해줘.)"
---

# 2. Design, debate and decision ⏸

Input: $ARGUMENTS

First read `../../references/common.md` (relative to this skill folder) and follow it. A ⏸ step ends with a stop for user confirmation.

- Before drafting, answer 판단 기준 1 and 2 first.
- codex and claude each draft a design, then in round 2 rebut each other's draft. Compare on 판단 기준 4 and 7, with sources.
- Put IDs on a comparison table and recommend one. The user decides item by item.
