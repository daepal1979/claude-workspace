# CLAUDE.md

이 폴더는 여러 PC에서 함께 쓰는 범용 작업 공간입니다 (문서 작성, 업무 자동화, 자료 정리 등).
이 파일은 Git으로 동기화되므로 모든 PC에서 같은 규칙이 적용됩니다.

응답 규칙(한국어, 간결) 같은 공통 규칙은 `global/CLAUDE.md`에 있다.

## 전역 설정 연결 (PC마다 한 번)

`global/CLAUDE.md`를 모든 프로젝트에 적용하려면 새 PC에서 clone한 뒤 아래를 실행한다.

```powershell
powershell -ExecutionPolicy Bypass -File C:\01_DATA\Claude\global\install.ps1
```

## 작업 환경

- 이 폴더는 Git 저장소다. 다른 PC와 동기화하려면 작업 전 `git pull`, 작업 후 커밋하고 `git push`한다.

## 폴더 정리 원칙

- 작업별로 하위 폴더를 만들어 정리한다 (예: `docs/`, `scripts/`, `data/`).
- 비밀번호, API 키, `.env` 같은 비밀 정보는 커밋하지 않는다 (`.gitignore` 참고).
- PC마다 다른 개인 설정은 `CLAUDE.local.md`에 적는다 (Git에 올라가지 않음).
