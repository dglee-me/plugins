---
name: review
description: "dstack step 5. Critical review from perspectives such as CTO, CSO, user, admin, FE developer, UI/UX designer."
disable-model-invocation: true
argument-hint: "리뷰할 대상과 관점을 알려주세요. (e.g. 지금 변경을 CTO/CSO/사용자 관점으로 리뷰해줘.)"
---

# 5. Perspective review

Input: $ARGUMENTS

First read `../../references/common.md` (relative to this skill folder) and follow it. A ⏸ step ends with a stop for user confirmation.

- Review from the perspectives agreed in step 1 (CTO, CSO, user, admin, FE developer, UI/UX designer, etc.). When invoked alone, use the perspectives in the input; if none, propose candidates.
- Be critical. The bar: "내놓고 욕먹지 않을 수준".
- Give each finding an ID like `CTO#1`, with evidence and a fix-or-defer recommendation.
