---
name: spec
description: "dstack step 1. Refine a requirement into a short list of constraints a developer understands at a glance, get them approved, and decide whether the work needs step 2 (architect)."
disable-model-invocation: true
argument-hint: "만들려는 기능이나 고칠 버그를 알려주세요. (e.g. 주문 취소 기능을 만들고 싶어. / 취소한 주문이 두 번 환불돼.)"
---

# 1. Spec ⏸

Input: $ARGUMENTS

First read `../../references/common.md` (relative to this skill folder) and follow it.

This step settles what the user of the feature experiences. How the code is built inside belongs to step 2. When other developers call the feature, they are its users, so how they call it is settled here.

Skip any item already settled in this conversation, and ask the rest in one stop.

## Constraints

- Turn the requirement into constraints: one sentence each, in the project's business terms, saying what is allowed or refused and under which condition. No class, method or table names.
- Look for what the requirement leaves out: boundary values, empty or invalid input, who may do it, the states it must not be done in, doing it twice, and failure halfway. Ask about a gap only when the answer changes the behavior.
- Never fill a gap with a guess. An unanswered gap is a question, not a constraint.
- Drop a constraint nobody can give a real situation for (판단 기준 1). Search the codebase for something that already does it (판단 기준 2).
- Add what must not change (existing behavior, data, APIs) as constraints too, marked 유지.
- For a bug, find the constraint that was missing or not guarded. Propose it first; the fix follows from it. When the feature exists without tests, write constraints from what the user says it should do, never from what the code happens to do, and report where the two differ.
- Keep the list to one screen, about 7 constraints without the 유지 ones. When there are more, the requirement holds more than one feature: propose how to split it and do one at a time. Never merge or hide constraints to fit.
- For each, write how it will be checked ("Means" in `../build/SKILL.md`) and mark it 자동 (a test or script decides it) or 수동 (a person or screenshot decides it). A 수동 check needs a one-line reason why no command can decide it. When the goal is a number (speed, size, cost), measure it now and write the measuring command, the value now and the target; when runs vary, also how many runs and that the median counts.

## Shape

- When 화면 is yes ("Feature type and roster" in common.md), show a text wireframe: the screen top to bottom as boxes, each element with one line of who uses it, when, and what they decide with it. An element nobody can justify in that line is dropped. The user removes and reorders elements here. Make a static HTML mock only when the user asks to see the real look (e.g. "실제 모양으로 보여줘"), and never touch the service code for it.
- When the feature adds or changes an API other developers call, show the real call sites as short code, before and after, and the full list of names a developer must learn. The user removes, merges and renames here. Check that the names use the project's own terms.

## Path

- Classify the feature (화면, 보안) with a one-line reason each. When 보안 is yes, ask only what the threat model does not answer for this feature: what to protect, from whom, and what is out of scope. Record what holds for the whole project in `security.md` and the rest in the feature notes.
- Agree on 기능 원칙 when the feature needs principles on top of 판단 기준. If the two cannot all be met, stop and tell the user.
- Decide whether step 2 is needed. It is when the work changes an API, a schema or stored data, permissions or a dependency, when it is hard to undo, or when there is more than one reasonable way to build it. Otherwise skip it.
- Recommend the scale ("Scale" in common.md) with one line on why.

## Stop ⏸

Show the questions first, then one table, then the path, and stop for decisions by ID:

| ID | 제약 | 없으면 생기는 일 | 확인 방법 |
|---|---|---|---|
| S1 | 배송이 시작된 주문은 취소할 수 없다 | 배송 중인데 환불됨 | 단위 테스트 |

- Path, in one line each: `2단계(architect): 건너뜀 · <reason>` or `필요 · <reason>`, and the scale. The user confirms these together with the constraints.
- Once approved, write `<feature>-spec.md` and the feature notes (Project files in common.md), and lock the spec file with `sh ../../scripts/checks.sh lock <project files folder>/<feature>.lock <spec file>` (script path relative to this skill folder).
- When step 2 is skipped, end with the two ways on (After approval in common.md). Otherwise the next command is `/dstack:architect <feature>`.
