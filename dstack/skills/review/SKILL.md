---
name: review
description: "dstack step 4. Critical review of the built code from the roster's perspectives, refactoring and QA, at the chosen scale, on the 리뷰 tier."
disable-model-invocation: true
argument-hint: "리뷰할 대상과 관점을 알려주세요. (e.g. 지금 변경을 CTO/CSO/사용자 관점으로 리뷰해줘. / 리팩토링할 거 있어?)"
---

# 4. Review

Input: $ARGUMENTS

First read `../../references/common.md` (relative to this skill folder) and follow it.

- Review what was built: the code and screens, and where they differ from the approved design. Approved decisions are not reopened unless the build brought new evidence.
- A question about what to build (is it needed, can it go) is a design question: take it to step 2 (`/dstack:architect`) instead.
- Review on the 리뷰 tier at the scale set in step 2 ("Scale" in common.md), with the roster and extra perspectives agreed there. When invoked alone, use the perspectives in the input; if none, classify the change as in "Feature type and roster" of common.md. A request for refactoring only ("리팩토링할 거 있어?") runs the `developer` role alone.
- The `developer` role is always in, and covers optimization and refactoring.
- Code changed in this work: fix what is decided. Existing code: only propose.
- Be critical. The bar: "내놓고 욕먹지 않을 수준".
