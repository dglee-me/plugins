---
name: all
description: "Run the full dstack flow in order: spec, architect when needed, build, verify."
disable-model-invocation: true
argument-hint: "만들려는 기능과 목적을 설명해주세요. (e.g. 로그인 버튼을 만들고 싶어.)"
---

# dstack full flow

Input: $ARGUMENTS

First read `../../references/common.md` (relative to this skill folder) and follow it.

Create a todo for Kickoff and per step 1–4 at the start, plus step 0 only when `~/.config/dstack/config.md` does not exist. Remove step 2 when step 1 skips it. For each step, read the file below (relative to this skill folder) when you reach it and follow it in order.

0. Setup ⏸: `../setup/SKILL.md`, run by Kickoff when there is no config
- Kickoff: the Kickoff section of `../../references/common.md`
1. Spec ⏸: `../spec/SKILL.md`
2. Architect ⏸, only when step 1 says it is needed: `../architect/SKILL.md`
3. Build: `../build/SKILL.md`
4. Verify: `../verify/SKILL.md`

The last approval (step 2, or step 1 when step 2 is skipped) stops for the user's go-ahead. When they delegate the rest, steps 3–4 run through under "After approval" in common.md. When a goal line starts this at step 3, run Kickoff and begin there.
