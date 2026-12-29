---
name: architect
description: "dstack step 1. Agree requirements and scale, draft the design (one checklist participant, or a role debate), let the user decide item by item, then get it judged by the core role until GO."
disable-model-invocation: true
argument-hint: "만들려는 기능이나 설계안을 알려주세요. (e.g. 로그인 버튼 설계해줘. / scratchpad/design.md 승인받아줘.)"
---

# 1. Requirements, design, decision and approval ⏸

Input: $ARGUMENTS

First read `../../references/common.md` (relative to this skill folder) and follow it.

If the input is a finished design to approve, go straight to part D.

## A. Requirements and scale ⏸

Skip any item already settled in this conversation, and ask the rest in one stop.

- List requirements and acceptance criteria, numbered. For each criterion, write how it will be checked: a command, test or screen state, and the evidence that shows it is met. Mark each check 자동 (a test or script decides it) or 수동 (a person or screenshot decides it); a 수동 check needs a one-line reason why no command can decide it. When the goal is a number (speed, size, cost), measure it now and write the criterion as the measuring command, the value now and the target; when runs vary, also how many runs and that the median counts. Also list what must not change (existing behavior, data, APIs).
- Name the feature notes file (Project files in common.md).
- Agree on 기능 원칙: principles specific to this feature, on top of 판단 기준. Also agree on the rule: if 판단 기준 and 기능 원칙 cannot all be met, stop and tell the user.
- List every element the feature would add (screen element, column, state, option, code path). For each, write who uses it, when, and what they decide with it, and what goes wrong without it. Search the codebase for something that already does it (판단 기준 2).
- Classify the feature (화면, 보안) as in "Feature type and roster" of common.md, with a one-line reason each, and propose any extra perspective this feature needs. When 보안 is yes, ask in this stop only what the threat model does not answer for this feature: what to protect, from whom, and what is out of scope. Record what holds for the whole project in `security.md` and the rest in the feature notes.
- When 화면 is yes, show the element list as a text wireframe: the screen top to bottom as boxes, each element with its one line of who uses it, when, and what they decide. The user removes and reorders elements here; the agreed sketch is the input to part B. Make a static HTML mock only when the user asks to see the real look (e.g. "실제 모양으로 보여줘"), and never touch the service code for it.
- Set the scale as in "Scale" of common.md: one line on why you recommend 기본 or 깊게, then ask.

## B. Draft

- Draft on the 설계 tier at the chosen scale.
  - 기본: one checklist participant writes the design, with a section per roster role.
  - 깊게: each participant drafts from its role. Compare the drafts and send only the points where they disagree back to the roles involved, once.
- Put the element list, and the agreed sketch when there is one, in every brief as open questions, never as conclusions: do not state a premise such as "this must be exact" for participants to build on.
- Participants challenge each element before designing it. An element nobody can justify in one line is dropped, not designed.
- Compare on 판단 기준 4 and 7, with sources, and note which role raised each point.
- When the design adds a stage or a temporary mechanism for safety (a trial run, shadow mode, a flag), state what it costs to build and run (code, duration), and put the option of checking by code and applying directly beside it.
- Always draft the smallest design that meets the acceptance criteria beside the fuller one, and split off work the criteria do not need (e.g. deleting an old API).

## C. Decision ⏸

- Put IDs on a comparison table and recommend one. The user decides item by item.
- The table shows the size of each option as files changed, production and test apart, counted by searching the code, and always includes the smallest design. When you recommend a larger one, say what the extra files buy.
- When the design adds or changes an API other developers call, show it before they decide: the real call sites as short code, before and after, and the full list of names a developer must learn. The user removes, merges and renames here, as with a wireframe. Check that the names use the project's own terms.

## D. Approval (repeat until GO)

- The core role ("Feature type and roster" and "Scale" in common.md) judges the decided design against 판단 기준 and 기능 원칙, on the 리뷰 tier. Never skip this part, also when the user delegated the decisions.
- If there are blocking items, fix them and have the same judges judge again. Limit: 3 rounds. If items still block after round 3, stop: show what keeps failing and ask the user whether to rethink the approach instead of fixing again.
- If 판단 기준 and 기능 원칙 conflict, stop and tell the user.
- On GO, write the feature notes and the design file, lock it with `sh ../../scripts/checks.sh lock <project files folder>/<feature>.lock <design file>` (script path relative to this skill folder), then stop with the two ways on (After approval in common.md).
