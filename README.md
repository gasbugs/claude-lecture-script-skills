# Claude Lecture Script Skills

한국어 IT 강의의 **실습 튜토리얼·대본 작성과 기존 교재 개선**을 위한 Claude Code 스킬 패키지입니다.

원본 `claude-lecture-skills` 묶음에서 `lecture-script-generator` 와 `lecture-script-enhancer` 두 스킬만 독립적으로 관리하기 위한 저장소입니다. 계획 수립, 실습 검증, 내레이션 정규화, 영상 렌더링은 이 저장소의 책임이 아닙니다.

## 포함된 스킬

| 스킬 | 역할 |
|---|---|
| [`lecture-script-generator`](skills/lecture-script-generator/) | 강의의 현행 계획·소스·실측 기록을 읽어 15분 활동 하나씩 학생용 튜토리얼 또는 요청받은 낭독 대본을 작성합니다. |
| [`lecture-script-enhancer`](skills/lecture-script-enhancer/) | 기존 실습 튜토리얼의 실행·증거·오류·복구 흐름을 보강하거나, 요청받은 이론 대본의 낭독성을 개선합니다. |

## 입력 계약

두 스킬은 해당 강의의 실제 계획과 소스 위치를 먼저 확인합니다. 아래 파일은 흔한 입력이며 고정 경로를 요구하지 않습니다.

| 파일 | 설명 |
|---|---|
| `plan.md` 또는 현행 계획 파일 | 강의 전체 목차, 모듈/차시, 학습 목표, 시간·폴더 구조를 담은 단일 진실 원본 |
| `lecture-context.md` | 수강생 수준, 실습 환경, 도구 버전, 강의 톤 같은 보조 맥락 |
| `terms.json` | 해당 강의에서 사용하는 경우 한국어 용어·발음 표기의 정본 |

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
실습 차시: 명령·출력·복구 확인 → 필요하면 lecture-script-enhancer로 개선
낭독 대본: 필요하면 lecture-script-enhancer로 구어체 개선
```

실습의 실행 성공은 교재 작성만으로 증명되지 않습니다. 실제 명령·환경·원본 결과를 확인하고, 기술 리허설과 학생 소요 시간을 구분하세요. 영상 제작이나 Notion 게시가 요청된 경우에만 해당 후속 작업을 연결합니다.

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
