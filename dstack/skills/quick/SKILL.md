---
name: quick
description: "dstack quick flow. Make a small change right away under 판단 기준, show the result, and repeat; hand off to the full flow when the change grows."
disable-model-invocation: true
argument-hint: "바로 고칠 작은 변경을 알려주세요. (e.g. 시작 화면 여백 늘려줘.)"
---

# Quick

Input: $ARGUMENTS

First read `../../references/common.md` (relative to this skill folder) and follow it. Run Kickoff, but skip step 0 Setup: quick calls no other agents.

- Small means: one screen or one module, no new API, schema, permission or dependency, and no open design question. If the change is bigger, or grows past this while you work, stop and suggest `/dstack:all` or the step that fits.
- Make the change yourself under 판단 기준.
- Show the result: for a screen, run it as Project files in common.md says and show a screenshot when you can, recording what you had to find out the same way; otherwise summarize the diff. Run lint and tests from the stack table on what you changed.
- Report what changed and what you could not run, kept apart. Then wait for the next change.
