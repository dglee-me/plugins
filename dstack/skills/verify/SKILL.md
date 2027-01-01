---
name: verify
description: "dstack step 4. Prove that each test guards its constraint by breaking the code, review the change, run e2e, and show one result table."
disable-model-invocation: true
argument-hint: "확인할 기능이나 범위를 알려주세요. (e.g. 주문 취소 확인해줘. / 증명만 해줘. / 리뷰만 해줘. / 리팩토링할 거 있어?)"
---

# 4. Verify

Input: $ARGUMENTS

First read `../../references/common.md` (relative to this skill folder) and follow it.

Passing tests say only that the code and the tests agree. This step shows whether that can be trusted.

Run parts A to D in order. When the user asks for one part ("증명만", "리뷰만", "e2e만"), run that part only and say which were not run. A request for refactoring only ("리팩토링할 거 있어?") runs part B with the `developer` role alone.

When the feature has a spec, first run `sh ../../scripts/checks.sh verify <project files folder>/<feature>.lock` (script path relative to this skill folder) from the checkout; Project files in common.md says when to go on. Then run all the judging checks. When one fails, go back to step 3.

## A. Proof

- Work in a throwaway copy of the checkout that includes uncommitted changes. Never break the code in the user's checkout, and delete the copy at the end.
- For each constraint with a 자동 check, break only that constraint in the production code, the way a developer could by mistake (remove the check, flip the boundary, drop the condition from the query). Run the tests, then restore the code.
- It is proven only when the check for that constraint fails, and fails on its assertion. A compile error, or only some other test failing, does not count.
- When it is not proven, have an implementer that did not build the feature strengthen the check without changing what the constraint says ("Means" and "Readable at a glance" in `../build/SKILL.md`). Confirm it passes on the real code, and try again in the copy. After 3 attempts, stop on that one and report what was tried.
- Strengthening a check this way needs no approval first, because the constraint stays the same and the break shows the gain: lock it again, record it in the feature notes, and show it in the report. Loosening one, or changing what it checks, is always asked.
- When a strengthened check shows that the code violates the constraint, that is a reproduced 결함: handle it as in part C.

## B. Review

- Review the code and screens, and where they differ from the spec and the design. Approved decisions are not reopened unless the build brought new evidence. A question about what to build goes to step 1, one about the structure to step 2.
- Review on the 리뷰 tier at the scale set in step 1 ("Scale" in common.md), with the roster and extra perspectives agreed there. When invoked alone, use the perspectives in the input; if none, classify the change as in "Feature type and roster" of common.md. The `developer` role is always in, and covers optimization and refactoring.
- Give the reviewers the proof results. They look for what no constraint covers, not for what is already proven.
- Label each finding 결함 (a bug or wrong behavior that a run can show) or 판단 (design, security, maintainability, a timing-dependent race).
- Also mark each finding 막힘 (it must be fixed before the work is done) or Nit (style, naming, small readability). Each participant reports at most 5 Nits. Nits alone never start another round.
- A 결함 finding that already comes with a failing run (command and output) counts as reproduced. Before the findings go to the user, give the remaining 결함 findings, all in one brief, to one fresh subagent on the 리뷰 tier that did not write them, with the code but not the reviewers' reasoning. It reproduces or disproves each one. With none left, skip this call. Only reproduced 결함 findings go into the decision table; list disproved ones apart with the reason. 판단 findings go into the table with their evidence, marked 미재현.
- Be critical. The bar: "내놓고 욕먹지 않을 수준".

## C. Fixes

- A reproduced 결함 means a test was missing. Name the constraint first, then see a test fail for it, then fix the code, then prove it as in part A.
  - It breaks an approved constraint: add the missing example to that constraint's test.
  - No constraint covers it: propose the new constraint (`S<next number>`) and wait for the user, also when the rest is delegated. Once approved, add it to the spec file and lock that again.
- Code changed in this work: when the rest is delegated, fix the reproduced 결함 that break an approved constraint and the 막힘 판단 findings that the rule in After approval (common.md) lets you, and take the rest to the user. Leave Nits in the final table. Otherwise, fix what the user decides. Existing code: only propose.
- Run all the judging checks again after the fixes, and repeat the proof for the constraints whose code or check changed.
- Review the fixes again, up to 3 rounds. If round 3 still finds blocking items, stop and ask the user whether to rethink the approach instead of fixing again.

## D. e2e

- Run the test cases QA listed in part B, and the ones the user names, and add what they miss.
- e2e must run in the production mode the project instructions specify. Run it in a test environment, never against the real production system or its data. Take the run command, seed data, test accounts and state URLs as Project files in common.md says; prepare what is missing yourself and record it the same way.
- When the feature is classified 보안, or lets users reach resources owned by someone, add IDOR cases: with two accounts A and B, request each of A's resources as B by swapping the ID in the path, query and body, for every read, update and delete. Each must be refused, and A's data must stay unchanged.
- Run checks that do not depend on each other at the same time, each with its own port, database and queue. Check free memory first, and run them in turn when it is short.
- Check every 수동 constraint too, with its evidence. One only the user can check is asked, not passed.
- When a case fails, handle it as in part C. Repeat until no untested item is left.

## Report

One table first, one row per constraint, short enough to judge in a minute. Rows that need the user come first.

| ID | 제약 | 일부러 망가뜨린 것 | 결과 |
|---|---|---|---|
| S3 | 다른 사람의 주문은 취소할 수 없다 | 주문자 확인 제거 | ❌ 증명 못 함: 테스트가 모두 통과함 |
| S2 | 배송이 시작된 주문은 취소할 수 없다 | 배송 상태 확인 제거 | ✅ 증명됨 |

- Write a result only from a run in this conversation or one the feature notes record for the same code.
- Below it, each only when it has rows: findings by ID, e2e cases (`T1`, `T2`, …, with 통과 or 실패 and a short reason), checks strengthened and why, and what was not run with the reason, never mixed into the results.
- The last message also says, before the user has to ask: whether the work is ready to commit and what is still in the way, what users will notice as a before and after table, and what it does to the existing service, including the deploy order and any schema change. Mark what was measured and what is inferred.
- Only after the user has gone through the last message, and what they chose to undo is undone and checked, set the feature's status to 완료 and delete `<feature>.lock` and `<feature>.lock.d/`.
