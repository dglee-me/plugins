---
name: architect
description: "dstack step 2, only when step 1 says it is needed. Draft the technical structure (one checklist participant, or a role debate), let the user decide item by item, then get it judged by the core role until GO."
disable-model-invocation: true
argument-hint: "설계할 기능이나 설계안을 알려주세요. (e.g. 주문 취소 설계해줘. / scratchpad/design.md 승인받아줘.)"
---

# 2. Architect ⏸

Input: $ARGUMENTS

First read `../../references/common.md` (relative to this skill folder) and follow it.

This step settles how the code is built inside: APIs, data, permissions and structure. The approved constraints are its input and are not reopened here. When the design shows one is wrong or missing, go back to step 1 for that one.

- With no approved spec, run step 1 (`../spec/SKILL.md`) first.
- If the input is a finished design to approve, go to part C once it has a spec.

## A. Draft

- Draft on the 설계 tier at the chosen scale.
  - 기본: one checklist participant writes the design, with a section per roster role.
  - 깊게: each participant drafts from its role. Compare the drafts and send only the points where they disagree back to the roles involved, once.
- List every element the design would add (column, state, option, code path). For each, write who uses it, when, and what goes wrong without it, and search the codebase for something that already does it (판단 기준 2).
- Put that list in every brief as open questions, never as conclusions: do not state a premise such as "this must be exact" for participants to build on.
- Participants challenge each element before designing it. An element nobody can justify in one line is dropped, not designed.
- Compare on 판단 기준 4 and 7, with sources, and note which role raised each point.
- When the design adds a stage or a temporary mechanism for safety (a trial run, shadow mode, a flag), state what it costs to build and run (code, duration), and put the option of checking by code and applying directly beside it.
- Always draft the smallest design that meets the constraints beside the fuller one, and split off work the constraints do not need (e.g. deleting an old API).

## B. Decision ⏸

- Put IDs on a comparison table and recommend one. The user decides item by item.
- The table shows the size of each option as files changed, production and test apart, counted by searching the code, and always includes the smallest design. When you recommend a larger one, say what the extra files buy.
- When the design changes how other developers call the code from what step 1 agreed, show the call sites again before they decide.

## C. Approval (repeat until GO)

- The core role ("Feature type and roster" and "Scale" in common.md) judges the decided design against the constraints, 판단 기준 and 기능 원칙, on the 리뷰 tier. Never skip this part, also when the user delegated the decisions.
- If there are blocking items, fix them and have the same judges judge again. Limit: 3 rounds. If items still block after round 3, stop: show what keeps failing and ask the user whether to rethink the approach instead of fixing again.
- If 판단 기준 and 기능 원칙 conflict, stop and tell the user.
- On GO, write the feature notes and the design file, lock it with `sh ../../scripts/checks.sh lock <project files folder>/<feature>.lock <design file>` (script path relative to this skill folder), then stop with the two ways on (After approval in common.md).
