---
name: review
description: "dstack step 3. Critical review of the built code from the roster's perspectives, refactoring and QA, at the chosen scale, on the 리뷰 tier."
disable-model-invocation: true
argument-hint: "리뷰할 대상과 관점을 알려주세요. (e.g. 지금 변경을 CTO/CSO/사용자 관점으로 리뷰해줘. / 리팩토링할 거 있어?)"
---

# 3. Review

Input: $ARGUMENTS

First read `../../references/common.md` (relative to this skill folder) and follow it.

- Review what was built: the code and screens, and where they differ from the approved design. Approved decisions are not reopened unless the build brought new evidence.
- A question about what to build (is it needed, can it go) is a design question: take it to step 1 (`/dstack:architect`) instead.
- Review on the 리뷰 tier at the scale set in step 1 ("Scale" in common.md), with the roster and extra perspectives agreed there. When invoked alone, use the perspectives in the input; if none, classify the change as in "Feature type and roster" of common.md. A request for refactoring only ("리팩토링할 거 있어?") runs the `developer` role alone.
- The `developer` role is always in, and covers optimization and refactoring.
- Label each finding 결함 (a bug or wrong behavior that a run can show) or 판단 (design, security, maintainability, a timing-dependent race).
- Also mark each finding 막힘 (it must be fixed before test) or Nit (style, naming, small readability). Each participant reports at most 5 Nits. Nits alone never start another round, so review does not loop on polish.
- A 결함 finding that already comes with a failing run (command and output) counts as reproduced. Before the findings go to the user, give the remaining 결함 findings, all in one brief, to one fresh subagent on the 리뷰 tier that did not write them, with the code but not the reviewers' reasoning. It reproduces or disproves each one. With none left, skip this call. Only reproduced 결함 findings go into the decision table; list disproved ones apart with the reason. 판단 findings go into the table with their evidence, marked 미재현.
- Code changed in this work: after approval, fix the reproduced 결함 and the 막힘 판단 findings that the rule in After approval (common.md) lets you, and take the rest to the user. Leave Nits in the final table. Without an approved step 1, fix what the user decides. Existing code: only propose.
- Review the fixes again, up to 3 rounds. Handle new findings in a later round like the first round. If round 3 still finds blocking items, stop and ask the user whether to rethink the approach instead of fixing again.
- Be critical. The bar: "내놓고 욕먹지 않을 수준".
