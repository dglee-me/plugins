---
name: all
description: "Run the full dstack flow in order: requirements and principles, design debate and decision, approval, build, perspective review, refactor review, test."
disable-model-invocation: true
argument-hint: "만들려는 기능과 목적을 설명해주세요. (e.g. 로그인 버튼을 만들고 싶어.)"
---

# dstack full flow

Input: $ARGUMENTS

First read `../../references/common.md` (relative to this skill folder) and follow it.

Create a todo per step 1–8 at the start, plus step 0 only when `~/.config/dstack/config.md` does not exist. Steps 3–7 run at the scale step 2 sets ("Scale" in common.md). For each step, read the file below (relative to this skill folder) and follow it in order.

0. Setup ⏸: `../setup/SKILL.md`, run by Kickoff when there is no config
1. Kickoff: section 1 of `../../references/common.md`
2. Requirements and principles ⏸: `../require/SKILL.md`
3. Design, debate and decision ⏸: `../architect/SKILL.md`
4. Approval (repeat until GO): `../approve/SKILL.md`
5. Build: `../build/SKILL.md`
6. Perspective review: `../review/SKILL.md`
7. Optimization and refactor review: `../refactor/SKILL.md`
8. Test: `../test/SKILL.md`
