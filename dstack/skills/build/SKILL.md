---
name: build
description: "dstack step 2. Implement the approved design through implementer agents on the 구현 tier, checking each result against the design."
disable-model-invocation: true
argument-hint: "구현할 확정 설계안 위치나 내용을 알려주세요. (e.g. 승인된 설계대로 구현해줘.)"
---

# 2. Build

Input: $ARGUMENTS

First read `../../references/common.md` (relative to this skill folder) and follow it.

- When the feature has an agreed design from step 1, first run `sh ../../scripts/checks.sh verify <project files folder>/<feature>.lock` (script path relative to this skill folder) from the checkout; Project files in common.md says when to go on.
- If the feature notes show this build already started, continue from their next step: do not rewrite the judging checks or repeat their first run.
- Delegate the implementation to the `implementer` role (Agent calls in common.md).
- First, have implementers that will not build the feature, one per module or group of criteria, turn each 자동 check from step 1 into a test or script. Like `verify.md`, a check never holds a secret value, only where it comes from: locking keeps a copy of it. These are the judging checks. Then brief separate implementers for the feature. A check that cannot be made 자동 after all goes back to the user before it becomes 수동.
- Before any feature implementer starts, run the judging checks on the code as it is now. A check for new behavior must fail and a check for what must not change must pass; otherwise it cannot tell the criterion apart, so send it back to the implementer that wrote it. Show the results in a table, one row per check.
- Before locking, have the implementers that wrote the checks run all of them, app checks included, against a throwaway implementation of the design in a separate copy of the checkout, then delete that copy. A check that fails there contradicts the design, including the changes in behavior the design accepts: fix the check before it is locked, or stop and ask when the design is what is wrong. Never pass the throwaway code to the feature implementers.
- Then lock them the same way: `checks.sh lock <project files folder>/<feature>.lock <check>...`, run from the checkout.
- Brief each implementer with the agreed design, the decided items by ID and the files to touch. Split the work across several implementers only when their files do not overlap.
- Before calling an implementer, check that its brief file exists. Tell the implementer to change nothing and report if it cannot read the brief.
- When the user changes direction while an implementer runs, stop that implementer first, then check the files it already changed and restore them.
- Bring any deviation an implementer reports to the user.
- Check each result against the design before moving on, and send mismatches back to the implementer.
- Build ends when every judging check passes. While one fails, send its output back to an implementer (After approval in common.md says when to stop).
