# Claude Lecture Script Skills

한국어 IT 강의 대본의 **작성**과 **낭독 고도화**만 떼어낸 Claude Code 스킬 패키지입니다.

원본 `claude-lecture-skills` 묶음에서 `lecture-script-generator` 와 `lecture-script-enhancer` 두 스킬만 독립적으로 관리하기 위한 저장소입니다. 계획 수립, 실습 검증, 내레이션 정규화, 영상 렌더링은 이 저장소의 책임이 아닙니다.

## 포함된 스킬

| 스킬 | 역할 |
|---|---|
| [`lecture-script-generator`](skills/lecture-script-generator/) | `plan.md`, `lecture-context.md`, `terms.json` 을 읽어 차시별 한국어 강의 대본 초안을 작성합니다. 이론 차시는 낭독 대본, 실습 차시는 강사용 랩 문서로 나눕니다. |
| [`lecture-script-enhancer`](skills/lecture-script-enhancer/) | 작성된 **이론 차시** 대본을 강사가 그대로 읽을 수 있는 구어체 최종 대본으로 확장하고 정규화합니다. |

## 입력 계약

두 스킬은 강의 프로젝트 루트에 아래 파일이 있다고 가정합니다.

| 파일 | 설명 |
|---|---|
| `plan.md` | 강의 전체 목차, 모듈/차시 ID, 각 차시 형식(`이론` 또는 `실습`), 학습 목표, 폴더 구조를 담은 단일 진실 원본 |
| `lecture-context.md` | 수강생 수준, 실습 환경, 도구 버전, 강의 톤 같은 보조 맥락 |
| `terms.json` | 영문 용어, 숫자, 약어를 한국어 낭독용 표기로 고정하는 사전 |

`terms.json` 의 최소 형태:

```json
{
  "version": 1,
  "domain": "course-domain",
  "terms": [
    {
      "display": "HTTPS",
      "tts": "에이치티티피에스",
      "aliases": [],
      "note": "필요 시"
    }
  ],
  "number_reading_rule": "네 자리 숫자는 천 단위로 읽는다.",
  "acronym_reading_rule": "영문 약어는 한국 실무 발음으로 낱자 음차한다."
}
```

## 권장 흐름

```text
plan.md / lecture-context.md / terms.json 준비
        ↓
lecture-script-generator
        ↓
이론 차시: lecture-script-enhancer
실습 차시: 별도 실측 검증 후 강사 직접 촬영
```

이 저장소는 두 스킬을 작게 유지하는 것이 목적입니다. 더 큰 파이프라인을 쓰는 경우에는 계획 작성, 실습 명령 실측 검증, 한글 전용 내레이션 정규화, 영상 렌더링 단계를 별도 도구나 별도 스킬로 연결하세요.

## 설치

```bash
git clone https://github.com/gasbugs/claude-lecture-script-skills.git
cd claude-lecture-script-skills
./install.sh
```

기본 설치는 `~/.claude/skills/` 아래에 심볼릭 링크를 만듭니다. 저장소를 `git pull` 하면 링크된 스킬도 바로 업데이트됩니다.

### 설치 옵션

| 명령 | 동작 |
|---|---|
| `./install.sh` | 심볼릭 링크 설치 |
| `./install.sh --copy` | 실제 파일 복사 |
| `./install.sh --uninstall` | 설치된 두 스킬 제거 |
| `./install.sh --dir <경로>` | 기본값 대신 지정 경로에 설치 |
| `ASSUME_YES=1 ./install.sh` | 기존 항목 덮어쓰기 질문 생략 |

### 수동 설치

```bash
mkdir -p ~/.claude/skills
ln -s "$(pwd)/skills/lecture-script-generator" ~/.claude/skills/lecture-script-generator
ln -s "$(pwd)/skills/lecture-script-enhancer" ~/.claude/skills/lecture-script-enhancer
```

심볼릭 링크가 아닌 복사본을 원하면:

```bash
cp -R skills/lecture-script-generator ~/.claude/skills/
cp -R skills/lecture-script-enhancer ~/.claude/skills/
```

## 사용 예

```text
/lecture-script-generator plan.md 순서대로 다음 이론 차시 하나 작성해
```

```text
/lecture-script-enhancer modules/01-intro/1.1_컨테이너가-왜-필요한가.md 를 낭독 가능한 최종 대본으로 고도화해줘
```

## 라이선스

MIT.
