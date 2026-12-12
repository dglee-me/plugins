---
name: test
description: "dstack step 7. Run explicit test tasks and production-mode e2e; repeat until no item is left untested."
disable-model-invocation: true
argument-hint: "테스트할 기능이나 변경 범위를 알려주세요. (e.g. 로그인 버튼 e2e 테스트해줘.)"
---

# 7. Test

Input: $ARGUMENTS

First read `../../references/common.md` (relative to this skill folder) and follow it. A ⏸ step ends with a stop for user confirmation.

- Run test tasks named explicitly.
- e2e must run in the production mode the project instructions specify. Prepare test data and accounts yourself.
- Put API and screen results in a table. Repeat until no untested item is left.
