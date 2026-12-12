---
name: all
description: "Run the full dstack flow in order: requirements and principles, design debate and decision, approval, build, perspective review, refactor review, test."
disable-model-invocation: true
argument-hint: "만들려는 기능과 목적을 설명해주세요. (e.g. 로그인 버튼을 만들고 싶어.)"
---

# dstack full flow

Input: $ARGUMENTS

First read `../../references/common.md` (relative to this skill folder) and follow it. A ⏸ step ends with a stop for user confirmation.

Create a todo per step (0–7) at the start. For each step, read the file below (relative to this skill folder) and follow it in order.

0. Kickoff: section 0 of `../../references/common.md`
1. Requirements and principles ⏸: `../require/SKILL.md`
2. Design, debate and decision ⏸: `../architect/SKILL.md`
3. Approval (repeat until GO): `../approve/SKILL.md`
4. Build: `../build/SKILL.md`
5. Perspective review: `../review/SKILL.md`
6. Optimization and refactor review: `../refactor/SKILL.md`
7. Test: `../test/SKILL.md`
