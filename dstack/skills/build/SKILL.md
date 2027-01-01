---
name: build
description: "dstack step 3. Write each approved constraint as a readable test, see it fail, then implement through implementer agents until all pass."
disable-model-invocation: true
argument-hint: "구현할 기능을 알려주세요. (e.g. 주문 취소 구현해줘. / 주문 취소 테스트만 만들어줘. 구현은 내가 할게.)"
---

# 3. Build

Input: $ARGUMENTS

First read `../../references/common.md` (relative to this skill folder) and follow it.

- With no approved spec, run step 1 (`../spec/SKILL.md`) first.
- First run `sh ../../scripts/checks.sh verify <project files folder>/<feature>.lock` (script path relative to this skill folder) from the checkout; Project files in common.md says when to go on.
- If the feature notes show this build already started, continue from their next step: do not rewrite the judging checks or repeat their first run.
- Delegate the code to the `implementer` role (Agent calls in common.md).

## A. Tests

The test file is the requirement document. A developer who has never seen the feature must learn what it does and what it refuses by reading the test names alone, and must be able to judge any one test without opening another file.

Have implementers that will not build the feature, one per module or group of constraints, turn each 자동 check into a test or script. These are the judging checks. Put this whole part in their brief.

### Means

Pick the lightest means that really fails when the constraint is broken:

| Constraint | Means |
|---|---|
| calculation, state change, permission rule | unit test |
| the same, with data that takes many lines to prepare | unit test with fixtures |
| uniqueness, query condition, transaction | integration test on the real database engine (e.g. Testcontainers) |
| only once under simultaneous requests | concurrent requests against the real database engine |
| failure or timeout of an external API | stub server (e.g. WireMock) |
| expiry, schedule | fixed clock |

Use what the project already has before adding a tool. A new dependency needs the user's approval.

### Readable at a glance

- One constraint, one behavior per test. Several examples of the same constraint go in one parameterized test.
- The test name is the constraint sentence. Group the names so the results read as a document (e.g. 할 수 있다 / 할 수 없다). Never put the ID in the name.
- The body shows situation, action and result in that order, about 10 lines at most, with no branch or loop.
- A fixture name says the situation (e.g. `배송_시작된_주문()` or `shippedOrder()`, following the project's naming). The value that decides the result stays visible in the test body, never inside a fixture or a shared setup.
- Check the result a user or caller would notice, not which internal methods were called. Mock only what is outside the feature.
- For a refusal, check the exact reason and that nothing changed, not just that some error was thrown.
- When a test cannot be kept this short, do not add a comment. Say which part of the design makes it long, and propose the change.
- A 자동 check no test here can decide after all (e.g. speed at production scale) goes back to the user before it becomes 수동. Keep it in the test file as a skipped test with its reason, so the document has no hole.
- A check never holds a secret value, only where it comes from: locking keeps a copy of it.

### First run

- When the language needs it to compile, add only empty signatures, and say which.
- Run the judging checks on the code as it is now. A check for new behavior must fail because the behavior is missing, not because of a compile, setup or configuration error. A 유지 check must pass. Send any other result back to the implementer that wrote it.
- Before locking, have the implementers that wrote the checks run all of them, app checks included, against a throwaway implementation in a separate copy of the checkout, then delete that copy. A check that fails there contradicts the spec or the design: fix the check before it is locked, or stop and ask when the spec or design is what is wrong. Never pass the throwaway code to the feature implementers.
- Show the test names as the runner prints them with the result of each, then lock them: `checks.sh lock <project files folder>/<feature>.lock <check>...`, run from the checkout.
- When the user asked for tests only ("테스트만"), stop here. They write the code themselves, and the next command is `/dstack:verify <feature>`.

## B. Implementation

- Brief separate implementers with the constraints, the agreed design when there is one, the decided items by ID and the files to touch. Split the work across several implementers only when their files do not overlap.
- Before calling an implementer, check that its brief file exists. Tell the implementer to change nothing and report if it cannot read the brief.
- When the user changes direction while an implementer runs, stop that implementer first, then check the files it already changed and restore them.
- Bring any deviation an implementer reports to the user.
- When step 2 was skipped and the work turns out to need an API, schema, permission or dependency change, stop and propose `/dstack:architect`.
- Check each result against the constraints and the design before moving on, and send mismatches back to the implementer.
- Build ends when every judging check passes. While one fails, send its output back to an implementer (After approval in common.md says when to stop).
