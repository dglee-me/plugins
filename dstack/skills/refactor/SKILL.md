---
name: refactor
description: "dstack step 7. Review changed code for optimization and refactoring with senior developer agents on the 설계·리뷰 tier."
disable-model-invocation: true
argument-hint: "검토할 변경 범위를 알려주세요. (e.g. 지금 Local Changes 리팩토링 검토해줘.)"
---

# 7. Optimization and refactor review

Input: $ARGUMENTS

First read `../../references/common.md` (relative to this skill folder) and follow it.

- The `senior-developer` role reviews on the 설계·리뷰 tier (Agent calls in common.md), one reviewer per tool and model pair in that tier.
- Fix code changed in this work. For existing code, only propose.
