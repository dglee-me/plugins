---
name: all
description: "Run the full dstack flow in order: requirements, design, decision and approval, build, review, test."
disable-model-invocation: true
argument-hint: "만들려는 기능과 목적을 설명해주세요. (e.g. 로그인 버튼을 만들고 싶어.)"
---

# dstack full flow

Input: $ARGUMENTS

First read `../../references/common.md` (relative to this skill folder) and follow it.

Create a todo for Kickoff and per step 1–4 at the start, plus step 0 only when `~/.config/dstack/config.md` does not exist. Steps 1–3 run at the scale step 1 sets ("Scale" in common.md). For each step, read the file below (relative to this skill folder) and follow it in order.

0. Setup ⏸: `../setup/SKILL.md`, run by Kickoff when there is no config
- Kickoff: the Kickoff section of `../../references/common.md`
1. Requirements, design, decision and approval ⏸: `../architect/SKILL.md`
2. Build: `../build/SKILL.md`
3. Review: `../review/SKILL.md`
4. Test: `../test/SKILL.md`

Step 1 stops for the user's go-ahead. When they delegate the rest, steps 2–4 run through under "After approval" in common.md. When a goal line starts this at step 2, run Kickoff and begin there.
