---
name: test
description: "dstack step 4. Run explicit test tasks and production-mode e2e; repeat until no item is left untested."
disable-model-invocation: true
argument-hint: "테스트할 기능이나 변경 범위를 알려주세요. (e.g. 로그인 버튼 e2e 테스트해줘.)"
---

# 4. Test

Input: $ARGUMENTS

First read `../../references/common.md` (relative to this skill folder) and follow it.

- First compare each judging check's `git hash-object` with the one recorded in the feature notes. Report any that changed, with its diff, before running it: an edited check no longer proves its criterion.
- Then run the judging checks from step 2, one result per acceptance criterion.
- Then run the test cases QA listed in step 3 (the `qa` role, or the QA part of a checklist review), if any, and add what they miss.
- Run test tasks named explicitly.
- e2e must run in the production mode the project instructions specify. Run it in a test environment, never against the real production system or its data. Take the run command, seed data, test accounts and state URLs from `verify.md`; prepare what is missing yourself and add it there, with secrets written as where they come from (Project files in common.md).
- When the feature is classified 보안, or lets users reach resources owned by someone, add IDOR cases: with two accounts A and B, request each of A's resources as B by swapping the ID in the path, query and body, for every read, update and delete. Each must be refused, and A's data must stay unchanged.
- Repeat until no untested item is left.
- Report the results in one table, one row per test case: ID (`T1`, `T2`, …), acceptance criterion number, case, what was tested (one short line), result (통과 or 실패, with a short reason for 실패). Cover API and screen cases alike.
- List any case still not run in a separate table with the reason, never inside the results table.
