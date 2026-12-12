---
name: require
description: "dstack step 2. Define requirements, acceptance criteria and 기능 원칙; classify the feature (화면, 보안) and set the scale (기본, 깊게)."
disable-model-invocation: true
argument-hint: "만들려는 기능과 목적을 설명해주세요. (e.g. 로그인 버튼을 만들고 싶어.)"
---

# 2. Requirements and principles ⏸

Input: $ARGUMENTS

First read `../../references/common.md` (relative to this skill folder) and follow it.

- List requirements and acceptance criteria, numbered.
- Agree on 기능 원칙: principles specific to this feature, on top of 판단 기준.
- Also agree on the rule: if 판단 기준 and 기능 원칙 cannot all be met, stop and tell the user.
- Classify the feature (화면, 보안) as in "Feature type and roster" of common.md, with a one-line reason each, and propose any extra perspective this feature needs.
- Set the scale as in "Scale" of common.md: one line on why you recommend 기본 or 깊게, then ask.
