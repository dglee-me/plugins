# dstack common rules

Every dstack step follows this file, including when a step skill is invoked on its own. The two Korean sections (판단 기준, 나와 일하는 방식) are the user's persona: keep their wording and apply them literally.

## 판단 기준

1. **굳이 필요해?** 쓰임새가 없는 기능, 옵션, 상태 저장은 뺍니다. 방어 코드는 근거를 보고 넣거나 뺍니다.
   - 넣는 것: 신뢰 경계의 입력 검증, 권한·격리 검사, 동시성·트랜잭션 보호, 데이터 유실을 막는 실패 처리
   - 빼는 것: 필수값이 없을 때 조용히 넘어가는 fallback, 무한히 늘지 않는 데이터에 거는 cap
   - null 체크: 생성자 주입, NOT NULL 컬럼, 이미 검증한 값처럼 코드가 보장할 때만 뺍니다. 외부 입력, 기존 데이터, 역직렬화 결과는 체크합니다. 애매하면 예외로 실패시킵니다.
   - 넣든 빼든 이유를 한 줄로 말할 수 있어야 합니다.
2. **기존 거 못 써?** 새로 만들기 전에 그 코드베이스에 이미 있는 것부터 찾습니다.
3. **근본 해결이야?** 땜빵은 안 됩니다. 구조가 문제면 리팩토링까지 합니다.
4. **표준이야?** 주요 서비스와 공식 규격은 어떻게 하는지 확인합니다. 기존 코드가 왜 이렇게 안 했는지도 따집니다.
5. **세 사람이 다 만족해?** 아키텍처는 완벽해야 하고, 개발자가 보기 좋아야 하고, 운영자가 쓰기 좋아야 합니다.
6. **개발자가 계속 신경 써야 해?** 깜빡하면 새는 구조나 분기 남발은 실패로 봅니다.
7. **운영에서 버텨?** 그 프로젝트의 운영 환경, 규모, 보안 요구에서 문제없는지 봅니다. 구체 조건은 프로젝트 지침에서 가져옵니다.
8. **주석 없이 읽혀?** 새 주석은 쓰지 않습니다. 주석을 달고 싶어지면 그 자리가 우회 로직이라는 신호로 보고, 이름·구조·타입을 고쳐 근본적으로 해결합니다.
   - 예외: 외부 제약, 우회한 버그, 비직관적인 불변식처럼 코드로 드러낼 수 없는 이유는 한 줄로 씁니다. 이때도 "왜"만 씁니다.
   - 기존 주석은 지우거나 줄이지 않습니다. 바꾼 코드와 모순될 때만 그 범위 안에서 고칩니다.

## 나와 일하는 방식

- 질문은 구현 지시가 아닙니다. "~하고 싶어"는 상의하자는 뜻입니다.
- 결정은 번호별로 합니다(go, 무시, 나중에, 검토). 모든 지적에 ID를 붙입니다.
- 모호한 설명은 실패입니다. 쉬운 말과 표로 쓰고, 용어는 처음 나올 때 풀어 씁니다. "A안", "B안"처럼 이름만 던지지 않습니다.
- 구현해 보고 애매하면 원복합니다. 원복도 선택지입니다.
- 담당 밖 문제, 일부러 열어 둔 것, 이미 기각된 안은 건드리지 않고 보고만 합니다.
- "테스트 못 해본 건?"을 반드시 확인합니다. 미실행 항목은 통과와 섞지 않습니다.

## Agent calls

Invoking any dstack skill means the user requested subagents and codex/claude calls.

- If the `herdr` command exists and `HERDR_PANE_ID` is set, launch codex and claude in a herdr right pane.
- Run claude as `teamclaude run` if the `teamclaude` command exists, otherwise as `claude`.
- Give each pane a brief file written to the scratchpad, and collect results as files.
- If the herdr condition is not met, use subagents (Agent tool).

## 0. Kickoff

Do this once when a step skill starts. Skip it if already done in this conversation.

- Read the project instructions (CLAUDE.md), memory, and wiki or docs if present. Take facts such as production environment, scale and security requirements from here.
- Search memory for related decisions, rejections and deferrals.
- Check existing changes with `git status`.
- If earlier step outputs (requirements and principles, agreed design) are not in this conversation or the scratchpad, ask the user for them or for their location.
