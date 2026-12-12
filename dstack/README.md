# dstack

한국어 | [English](./README.en.md)

## 설치

```
claude plugin marketplace add dglee-me/plugins
claude plugin install dstack@dglee-plugins
```

## 빠른 시작

```
/dstack:all 로그인 버튼을 만들고 싶어.
/dstack:quick 시작 화면 여백 늘려줘.
```

처음 실행하면 설정(0단계)부터 해요. 이 PC에 있는 AI 도구를 찾아 `~/.config/dstack/config.md`에 저장해요. 다른 AI 도구나 herdr, tmux는 없어도 돼요.

## 단계

⏸ 표시가 있는 단계는 끝나면 멈추고 확인을 기다려요. `/dstack:all`은 1~8단계를 순서대로 진행해요. 설정이 없을 때만 0단계(설정)를 먼저 해요. 각 단계는 따로 불러도 돼요.

3~7단계는 2단계에서 고른 규모로 진행해요. "깊게 해줘"처럼 말로 정하면 묻지 않아요.

| 규모 | 언제 | 호출 수 |
|---|---|---|
| 기본 | 대부분의 기능. 한 명이 여러 관점을 체크리스트로 봐요. | 약 7~8번 |
| 깊게 | 보안, 권한, 결제, 데이터 구조처럼 되돌리기 어려운 기능. 역할마다 따로 봐요(최대 4명). | 약 13~22번 |

| 단계 | 명령어 | 하는 일 |
|---|---|---|
| 0. 설정 ⏸ | `/dstack:setup` | AI 도구와 모델, 창 분할 도구를 정해요. 설정이 없으면 자동으로 실행돼요. |
| 1. 시작 준비 | (자동) | 프로젝트 지침, 메모리, 기술 스택, `git status`를 읽어요. |
| 2. 요구사항과 원칙 ⏸ | `/dstack:require` | 요구사항과 수용 기준(완료 조건)을 번호로 정리하고, 화면·보안 여부로 관점을 정하고, 규모를 골라요. |
| 3. 설계 토론과 결정 ⏸ | `/dstack:architect` | 기본은 한 명이 관점별로 설계하고, 깊게는 역할마다 초안을 낸 뒤 의견이 갈리는 곳만 다시 따져요. 비교표에서 항목별로 결정해요. |
| 4. 승인 | `/dstack:approve` | 핵심 역할(화면은 디자이너, 보안은 CSO, 그 외는 CTO)이 설계를 심사해요. 막히는 게 없을 때까지 고쳐요(최대 5회). |
| 5. 구현 | `/dstack:build` | 구현자가 설계대로 구현해요. 설계를 벗어나야 하면 멈추고 보고해요. |
| 6. 관점별 리뷰 | `/dstack:review` | 기본은 리뷰 모델마다 한 명이, 깊게는 역할마다 비판적으로 리뷰해요. QA가 요구사항 충족과 테스트 케이스를 봐요. |
| 7. 리팩토링 리뷰 | `/dstack:refactor` | 개발자가 땜빵, 분기 남발, 디자인 패턴을 봐요. |
| 8. 테스트 | `/dstack:test` | 운영 모드로 e2e를 돌려요. 보안 기능은 IDOR 테스트를 꼭 넣어요. |

| 그 밖의 명령어 | 하는 일 |
|---|---|
| `/dstack:quick` | 작은 수정을 바로 하고 결과를 보여줘요. 일이 커지면 멈추고 전체 흐름을 제안해요. |
| `/dstack:learn` | 세션에서 지적한 것 중 다른 프로젝트에도 쓸 규칙을 정리해요. 승인한 것만 내 규칙(`~/.config/dstack/rules.md`)에 들어가고, 모든 프로젝트에 적용돼요. |

## 더 보기

| 무엇 | 어디 |
|---|---|
| 판단 기준, 일하는 방식 | [`references/common.md`](./references/common.md) |
| 기능 종류별 참가자 | [`references/common.md`의 Feature type and roster](./references/common.md#feature-type-and-roster) |
| 역할 8개 (CTO, CSO, 개발자, 디자이너, 사용자, 운영자, QA, 구현자) | [`agents/`](./agents) |
| 설정 항목 | [`skills/setup/SKILL.md`](./skills/setup/SKILL.md) |

## 파일 구조

```
dstack/
├── .claude-plugin/plugin.json
├── references/common.md     판단 기준, 일하는 방식, 에이전트 호출, 참가자 명단, 규모, 시작 준비
├── agents/                  역할 파일 8개
└── skills/                  setup, all, require, architect, approve, build, review, refactor, test, quick, learn
```
