# CLAUDE.md

이 폴더는 여러 PC에서 함께 쓰는 범용 작업 공간입니다 (문서 작성, 업무 자동화, 자료 정리 등).
이 파일은 Git으로 동기화되므로 모든 PC에서 같은 규칙이 적용됩니다.

응답 규칙, 저장소 동기화, 문서 작성 절차(가이드 선택 → 문답 → 정리본 → 확답 → 생성), AI 흔적 제거 규칙은
`global/CLAUDE.md`에 있고 모든 프로젝트에 적용된다. 이 파일에는 이 폴더에서만 쓰는 규칙을 둔다.

## 새 PC 설정 (PC마다 한 번)

1. git이 없으면 설치한다. 관리자 권한이 없으면 Portable Git을 `%LOCALAPPDATA%\Programs\PortableGit`에 푼다.
2. 저장소를 `C:\01_DATA\Claude`에 clone한다.

```powershell
git clone https://github.com/daepal1979/claude-workspace.git C:\01_DATA\Claude
```

3. `global/CLAUDE.md`를 모든 프로젝트에 적용한다.

```powershell
powershell -ExecutionPolicy Bypass -File C:\01_DATA\Claude\global\install.ps1
```

4. 회사 양식 파일(예: KPI 보고서용 PPT 양식)은 Git에 없으므로 그 PC에 따로 둔다. 경로는 각 가이드에 적혀 있다.

## 작업 환경

- 이 폴더는 Git 저장소다. 작업 전 `git pull`, 작업 후 커밋하고 `git push`한다.

## 폴더 정리 원칙

- 작업별로 하위 폴더를 만들어 정리한다 (예: `docs/`, `scripts/`, `data/`).
- 비밀번호, API 키, `.env` 같은 비밀 정보는 커밋하지 않는다 (`.gitignore` 참고).
- 회사 내부 자료는 `guides/assets/`에 두면 Git에 올라가지 않는다. 이 저장소는 공개 저장소다.
- PC마다 다른 개인 설정은 `CLAUDE.local.md`에 적는다 (Git에 올라가지 않음).
