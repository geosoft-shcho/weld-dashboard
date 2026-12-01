# docs

역할별로 나눈다.

| 경로 | 역할 |
|------|------|
| `prompts/` | 작업 프롬프트 (구현 범위 잠금 이력) |
| `guides/` | 안내·설계·권장안·화면검증 등 제품 지식 |
| `agent/` | 에이전트 방식·검수·회고 |
| `manuals/` | 매뉴얼 원본·변환 스크립트·산출물 |

## 작업 프롬프트 규약

```text
docs/prompts/<YYYY-MM>/<DD>_<작업이름>_프롬프트.md
```

회고:

```text
docs/agent/retros/<YYYY-MM-DD>_회고_<작업>.md
```

자세한 절차는 `AGENTS.md`와 `.cursor/skills/work-prompt/SKILL.md`를 본다.

## 보관

- 최근 월: `docs/prompts/<YYYY-MM>/`
- 2026-10 이전 프롬프트: `docs/prompts/_archive/<YYYY-MM>/`
- 과거 프롬프트 본문의 옛 경로 문자열은 이력으로 둔다(일괄 치환하지 않음).
