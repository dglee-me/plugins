---
name: learn
description: "dstack learn. Turn the corrections and preferences the user gave in this session into rule candidates, and on approval add them to the dstack rules."
disable-model-invocation: true
argument-hint: "따로 짚고 싶은 지적이 있으면 알려주세요. (e.g. 오늘 디자인 지적한 것 위주로 정리해줘.)"
---

# Learn ⏸

Input: $ARGUMENTS

First read `../../references/common.md` (relative to this skill folder) and follow its 판단 기준 and 나와 일하는 방식. Skip Kickoff except reading the config and `~/.config/dstack/rules.md`.

1. Collect from this conversation what the user corrected, rejected, asked "왜?" about, or stated as how they work. Quote their words.
2. Keep only what holds across projects: how they work and judge. Facts about one project belong in that project's memory or instructions: list those apart and do not add them here.
3. Drop candidates the current rules already cover. When one contradicts a current rule, say so instead of adding it beside it. Also list current rules this session showed are no longer needed (it never applied, it conflicted with what the user asked, or a check from step 4 now enforces it) as removal candidates (ID `R1`, `R2`, …), each with a one-line reason.
4. For each bug the review or test steps caught in this session, and each correction the user made twice, ask which check should have caught it earlier and propose that check (a lint rule, test or hook) for the project. Prefer such a check to a prose rule; keep the prose rule only when no check can catch it. Show these in their own table (ID `K1`, `K2`, …). learn does not change project code: approved checks go to `/dstack:quick` or the step that fits.
5. Show the L, R and K tables and stop for decisions by ID. The L table: ID (`L1`, `L2`, …), the user's words, target (판단 기준, 나와 일하는 방식, a role in `agents/`, or a step skill), and the wording to add. Write persona rules in Korean in the user's voice, like the existing ones.
6. Apply only the approved ones:
   - If the config has a plugin source path, first run `git fetch` and `git status -sb` there. When it is behind its remote, stop and ask the user to update it; when the fetch fails, say so and ask before editing. Then edit the files there. Do not commit unless the user asks.
   - Otherwise add them to `~/.config/dstack/rules.md` under the same headings as common.md.
   - Approved removals of plugin rules: edit the plugin source when there is one; otherwise list them in `rules.md` under `## Removed` so steps skip them.
