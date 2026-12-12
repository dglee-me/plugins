---
name: approve
description: "dstack step 4. Get the agreed design judged by the core role on the 리뷰 tier and revise until GO."
disable-model-invocation: true
argument-hint: "승인받을 설계안 위치나 내용을 알려주세요. (e.g. scratchpad/design.md 승인받아줘.)"
---

# 4. Approval (repeat until GO)

Input: $ARGUMENTS

First read `../../references/common.md` (relative to this skill folder) and follow it.

- The core role for this feature ("Feature type and roster" and "Scale" in common.md) judges the design against 판단 기준 and 기능 원칙, on the 리뷰 tier. When invoked alone, classify from the input.
- If there are blocking items, fix them and have the same judges judge again. Limit: 5 rounds.
- If 판단 기준 and 기능 원칙 conflict, stop and tell the user.
