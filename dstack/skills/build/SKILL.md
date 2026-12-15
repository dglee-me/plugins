---
name: build
description: "dstack step 3. Implement the approved design through implementer agents on the 구현 tier, checking each result against the design."
disable-model-invocation: true
argument-hint: "구현할 확정 설계안 위치나 내용을 알려주세요. (e.g. 승인된 설계대로 구현해줘.)"
---

# 3. Build

Input: $ARGUMENTS

First read `../../references/common.md` (relative to this skill folder) and follow it.

- Delegate the implementation to the `implementer` role (Agent calls in common.md).
- First, have an implementer turn each acceptance criterion's check from step 2 into a test or script, where the project can run one. These are the judging checks. List the criteria that stay manual.
- Brief each implementer with the agreed design, the decided items by ID and the files to touch. Split the work across several implementers only when their files do not overlap.
- Bring any deviation an implementer reports to the user.
- Check each result against the design before moving on, and send mismatches back to the implementer.
