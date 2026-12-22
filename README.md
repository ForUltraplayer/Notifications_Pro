<p align="center">
  <img src="src/NotificationsPro.Package/Images/Square150x150Logo.png" alt="Notifications Pro KR-Mnyang" width="96" height="96">
</p>

<h1 align="center">Notifications Pro KR-Mnyang</h1>

<p align="center">
  <strong>Windows 알림을 오버레이로 모아 보고, 앱마다 내가 만든 WAV로 알림음을 바꾸는 트레이 앱</strong>
</p>

<p align="center">
  <a href="https://github.com/ForUltraplayer/Notifications_Pro/releases/latest"><img src="https://img.shields.io/github/v/release/ForUltraplayer/Notifications_Pro?label=Release&color=22c55e" alt="Latest Release"></a>
  <img src="https://img.shields.io/badge/Platform-Windows%2010%2F11%20x64-0078D4" alt="Windows 10/11 x64">
  <img src="https://img.shields.io/badge/Framework-.NET%2010%20%C2%B7%20WPF-512BD4" alt=".NET 10 · WPF">
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-GPL--3.0--or--later-blue" alt="GPL-3.0-or-later License"></a>
</p>

<p align="center">
  한국어 · <a href="README.en.md">English</a><br>
  <a href="#특징">특징</a> ·
  <a href="#설치">설치</a> ·
  <a href="#빠른-시작">빠른 시작</a> ·
  <a href="#세부-레퍼런스">세부 레퍼런스</a> ·
  <a href="#소스에서-빌드">빌드</a> ·
  <a href="#라이선스">라이선스</a>
</p>

---

[Notifications Pro](https://github.com/lwytch/Notifications-Pro)(Liam Wytcherley, GPL-3.0-or-later) `v1.1.10.37`을 바탕으로 수정한 포크입니다. 원본의 오버레이 · 필터 · 테마 · 낭독 기능은 그대로 유지하면서 **앱별 WAV 알림음, 한국어/영어 UI, 로그온 자동 실행, 오버레이 조작 기능**을 더했습니다.

> [!NOTE]
> **원본 안내**: 원본 Notifications Pro의 영문 README는 [README.upstream.md](README.upstream.md)에 그대로 보존되어 있습니다. 이 수정본은 원저작자가 만들거나 보증한 것이 아닙니다.

> [!IMPORTANT]
> **런타임 변경 안내**: **`v1.1.10.37-kr-mnyang.2`부터 [.NET 10 Desktop Runtime(x64)](https://dotnet.microsoft.com/download/dotnet/10.0)이 필요합니다.** 이전 릴리스 `v1.1.10.37-kr-mnyang.1`은 .NET 8용이었으므로, 업데이트 전에 .NET 10 Desktop Runtime(x64)을 먼저 설치하세요(없으면 설치 스크립트가 아무것도 바꾸지 않고 중단합니다).

## 특징

- **앱별 WAV 알림음 & 소리 보관함**: WAV 가져오기 · 로컬 폴더 참조, 실제 재생 엔진 사전 검사, `기본값 상속 / 이 앱 무음 / 이 앱 전용 목록` 규칙, `단일 / 랜덤(연속 방지) / 순차` 재생, 낭독 · 미리 듣기와 겹치지 않는 직렬 재생, 앱별 최소 간격 · 대기열, `화면 수용 기준 / 정책 통과 기준` 선택, 트레이 `재생 중지 · 기본 소리 미리 듣기`를 지원합니다.
- **완전한 한국어 / 영어 UI**: 설정창, 오버레이, 트레이, 대화상자, 상태 문구, 접근성 이름을 한국어와 영어로 제공하며 `시스템` 탭에서 즉시 전환할 수 있습니다(새 설치는 OS 표시 언어 추종; 앱 · 프로필 · 파일 · 알림 원문 미번역).
- **오버레이 조작 · 위치 기억**: 카드 더블클릭 앱 열기(기본 끔, 우클릭 `앱 열기`는 상시 사용), 앱 연 뒤 카드 닫기(기본 켬), 클릭 · 스크롤을 유지하는 위치 고정(기본 끔), 드래그 종료 · Windows 종료 시 위치 자동 저장을 지원합니다.
- **수신 안정성 & 로그온 자동 실행**: 언패키지 실행 파일로 1초 주기 WinRT 조회(최대 3회 재시도, 권한 철회 감지, AUMID 구분), 비관리자 작업 스케줄러(`NotificationsProKR-Mnyang-Logon`) 자동 실행, 트레이 시작(기본 켬), 비정상 종료 안내, 단일 인스턴스 CLI 인자 전달을 지원합니다.
- **안전 저장 · 원본과 병행 설치 · 베타 실험실**: 원자적 저장과 손상 파일 보존, 원본 설정 가져오기, 실행 파일/데이터 폴더/AUMID 분리를 통한 원본 병행 설치, 원래 알림음 수동 음소거 안내, `실험실` 탭의 카카오톡 26.8 메시지 팝업 감지(베타, 기본 끔)를 제공합니다.
- **원본 결함 수정 6건 & 계승 기능**: 전역 단축키 변경 시 오버레이 손상, 실행 취소 50건 초과 역순, 잘못된 표시 시간 알림 소멸, UIA/스크린 리더 탭 비노출, 앱별 `None` 오작동, 실행 파일 아이콘 누락을 수정했고 원본의 오버레이 · 필터 · 테마 · 낭독 기능을 모두 유지합니다.

## 설치

Windows 10 또는 11(x64)과 [.NET 10 Desktop Runtime](https://dotnet.microsoft.com/download/dotnet/10.0)이 필요하며 관리자 권한은 필요하지 않습니다.

### 릴리스 ZIP으로 설치

1. [GitHub Releases](https://github.com/ForUltraplayer/Notifications_Pro/releases/latest)에서 `NotificationsProKR-Mnyang-<배포 버전>-win-x64.zip`을 받아 새 폴더에 압축을 풉니다.
2. `INSTALL.cmd`를 실행합니다(자세한 안내는 ZIP 안의 `README-INSTALL-ko.md` 참고).

같은 릴리스의 `-source.zip`은 실행 파일과 같은 커밋의 GPL 대응 소스이며, `SHA256SUMS.txt`는 두 ZIP의 체크섬입니다. 배포 파일에는 코드 서명이 되어 있지 않습니다.

### 소스에서 설치 · 제거

```powershell
# 빌드 및 설치 (%LocalAppData%\Programs\NotificationsProKR-Mnyang\, 시작 메뉴 바로가기 생성; -WhatIf 지원)
pwsh -File scripts\custom\publish.ps1
pwsh -File scripts\custom\install.ps1

# 제거 (로그온 작업 해제 및 프로그램 폴더 삭제; 설정 · WAV는 보존, 함께 삭제하려면 -RemoveData 추가)
pwsh -File scripts\custom\uninstall.ps1
```

`install.ps1`을 다시 실행하면 실행 중인 앱을 정상 종료한 뒤 덮어쓰고 예전 파일을 정리하며, 설정과 WAV 파일은 그대로 남습니다.

## 빠른 시작

### 1. Windows 알림 설정 (중요)

1. **설정 > 시스템 > 알림**에서 `알림이 소리를 재생하도록 허용`을 **끕니다.**
2. **설정 > 시스템 > 알림 > 각 앱**에서 아래와 같이 설정하고, 전역 `방해 금지`는 꺼 둡니다.

| 항목 | 설정 |
|---|---|
| 알림 (맨 위) | **켬** (끄면 아무것도 받지 못합니다) |
| 알림 센터에서 알림 표시 | **켬** (끄면 받지 못합니다) |
| 알림 배너 표시 | 끔 권장 (Windows 팝업이 오버레이와 겹치지 않음) |
| 알림이 도착하면 소리 재생 | 끔 |

### 2. 앱 초기 설정

1. **시스템 탭**: 언어를 고르고 `Windows 로그인 시 자동 실행`을 켭니다.
2. **소리 탭**: `파일 가져오기`로 WAV를 넣고 체크해 기본 소리 목록에 추가한 뒤 `기본 소리 미리 듣기`로 확인합니다.
3. **앱 탭**: 특정 앱만 다른 소리나 무음으로 지정하려면 알림을 한 번 받은 뒤 `이 앱 전용 목록` 또는 `이 앱 무음`을 선택합니다.
4. **배치 탭**: 필요하면 `카드를 더블클릭하면 앱 열기`, `오버레이 위치 고정`을 켭니다.
5. **실험실 탭(선택)**: 카카오톡 사용 시 `카카오톡 메시지 팝업 감지`를 켜고 메시지를 한 번 받은 뒤 앱 탭에서 "카카오톡" 소리를 설정합니다.

트레이 툴팁에 `WinRT(1초 조회)`가 보이면 정상이며, `Event: Failed COMException`은 Windows 제약 때문에 나오는 정상 표시입니다. 기존 PowerShell 알림 스크립트에서의 전환 절차는 [`docs/custom/MIGRATION-ko.md`](docs/custom/MIGRATION-ko.md)에 정리되어 있습니다.

## 세부 레퍼런스

<details>
<summary><strong>오버레이 조작 · 명령줄 인자</strong></summary>

| 동작 | 결과 |
|---|---|
| 카드 클릭 | 카드 닫기 |
| 카드 더블클릭 | 그 앱 열기 (설정 켰을 때) |
| 카드 우클릭 | 메뉴: 닫기, 앱 열기, 텍스트 복사, 모두 지우기, 앱 음소거, 검색 등 |
| 아무 곳이나 끌기 | 위치 이동 (`오버레이 위치 고정`을 켜면 움직이지 않음) |
| 왼쪽 · 오른쪽 가장자리 끌기 | 너비 조절 (`직접 크기 조절 허용`을 켰을 때) |
| 마우스 올리기 | 모든 카드의 만료 타이머 멈춤 |

`클릭 통과 모드`를 켜면 위 마우스 동작이 모두 막히고 클릭이 아래 창으로 전달됩니다. 위치만 고정하려면 `오버레이 위치 고정`을 쓰세요.

- **명령줄 인자**: `--pause`, `--resume`, `--theme <이름>`, `--send-test`, `--hide`, `--show`, `--quit`, `--start-minimized` (앱이 이미 실행 중이면 실행 중인 앱으로 전달)

</details>

<details>
<summary><strong>포크 상세 기능 · 실험실(베타) · 원본 계승 기능</strong></summary>

- **소리 · 재생 제어**: `소리 보관함`은 WAV 파일 복사 또는 로컬 폴더 참조를 지원하며 파일마다 길이와 사용 가능/결손/미지원 상태를 검사합니다. `재생 기준`은 화면 표시 알림만 재생하는 `화면 수용 기준`과 필터 통과 시 표시 수 초과여도 재생하는 `정책 통과 기준` 중 고릅니다.
- **원래 알림음 수동 음소거 안내**: `앱` 탭에서 앱 종류(Windows 알림 앱 · Discord · 카카오톡 · 미확인)별 음소거 위치를 안내하고 Windows 알림 설정을 여는 버튼을 제공합니다. `사용자 확인 완료`는 앱 검증 결과가 아닌 사용자 기록입니다.
- **설정 · 데이터 안전**: `프로필` 탭의 `원본 앱에서 가져오기`는 원본을 건드리지 않고 기존 포크 설정을 먼저 백업합니다. 더 새 버전이 쓴 설정은 읽기 전용으로 열고, 저장 실패 시 경고를 표시합니다. 언어 · 외부 소리 폴더 · 원래 소리 확인 기록 · 트레이로 시작은 이 PC 전용이라 프로필 · 내보내기에 포함되지 않습니다.
- **실험실(베타) — 카카오톡 메시지 팝업 감지**: 카카오톡 PC는 Windows 알림 대신 자체 팝업을 띄웁니다. 팝업 창이 뜨는 순간을 감지해 "카카오톡" 규칙 소리를 재생하며 기본으로 카드를 만들지 않습니다(`오버레이 카드도 표시`를 켜면 "새 카카오톡 메시지" 카드 표시). 카카오톡 파일 · 설정은 건드리지 않으며 자체 알림음은 카카오톡 설정에서 직접 꺼야 합니다. 메시지 내용 · 보낸 사람은 읽을 수 없고, 채팅창을 앞에 띄워 두면 팝업이 안 떠 감지되지 않습니다. 카카오톡 26.8 기준이라 업데이트 후 멈추거나 업데이트 안내 등 다른 팝업이 감지될 수 있습니다.
- **원본에서 이어받은 기능**: 항상 위 투명 오버레이(멀티 모니터 · 가장자리 자석 · 너비 조절 · 전체 화면 배경 · OBS 고정 크기 및 크로마키), 레이아웃(카드 쌓기 · 한 줄 배너 · 교체 · 정렬 · 표시 개수 제한), 꾸미기(테마 · 글꼴 · 배경 이미지 · 아이콘 · 강조 · 밀도 · OpenDyslexic), 동작(표시 시간 · 묶기 · 중복 제거 · 조용한 시간 · 폭주 방지 · 호버 일시 정지), 필터(음소거 · 키워드/정규식 · 집중/발표 모드), 접근성(Windows 음성 낭독 · Voice Access · 동작 줄이기/고대비/텍스트 크기 · 키보드 탐색), 기타(프로필 · 주야간 테마 전환 · RAM 전용 세션 보관함 · 전역 단축키 · 실행 취소/다시 실행 · 명령줄 인자).
- 단계별 상세 이력은 [`docs/custom/CHANGELOG-fork.md`](docs/custom/CHANGELOG-fork.md), 원본 기능 설명은 [README.upstream.md](README.upstream.md)에 있습니다.

</details>

<details>
<summary><strong>알려진 제한</strong></summary>

- **특정 대화로는 이동하지 못합니다.** Windows가 알림 클릭 정보를 외부에 공개하지 않으므로 더블클릭은 앱만 엽니다(해당 대화는 `Win+N` 알림 센터에서 클릭).
- **ChatGPT와 Codex는 같은 앱으로 보입니다.** Windows에서 동일한 앱 ID(AUMID)를 공유합니다.
- **카카오톡은 기본 방식으로 받지 못합니다.** `실험실` 탭 팝업 감지(베타)는 메시지 도착 사실만 알려 줍니다.
- **Discord 자체 알림음**은 Discord 설정(알림 > 소리)에서 직접 꺼야 합니다.
- **자동 재시작은 없습니다.** 비정상 종료는 다음 시작 때 안내만 합니다.
- **시작 전 알림은 소급하지 않습니다.** 1초 조회 간격 사이에 생겼다 사라진 알림은 놓칠 수 있습니다.
- **연속 알림 소리 생략 조건**: 같은 앱의 최소 간격(새 설치 4초)과 중복 제거(2초)는 소리 · 동작 탭에서 바꿀 수 있습니다.
- **다른 PC에서는 검증하지 않았습니다.**

</details>

<details>
<summary><strong>개인정보 · 저장 파일</strong></summary>

알림 제목과 본문은 **메모리에만** 두고 파일 · 로그 · 네트워크로 보내지 않습니다(네트워크 호출 · 원격 분석 없음). 소리 재생 대기열에는 앱 이름 · 앱 ID · 시각만 들어갑니다.

저장 위치는 `%AppData%\NotificationsProKR-Mnyang\`입니다.

| 경로 | 내용 |
|---|---|
| `settings.json` | 설정(앱 이름 · 규칙 포함, 알림 본문 없음) |
| `themes\`, `profiles\` | 사용자 테마 · 프로필 |
| `sounds\`, `icons\`, `backgrounds\` | 사용자가 넣은 WAV · 아이콘 · 배경 이미지 |
| `run-state.json` | 비정상 종료 확인용 표식(시작 시각 · 버전만) |

저장소와 배포물에는 사용자 WAV · 설정 · 알림 원문이 포함되지 않으며, 캐릭터 음성 등 WAV의 권리는 이 소프트웨어 라이선스와 별개입니다.

</details>

<details>
<summary><strong>추가 문서</strong></summary>

- [`docs/custom/MIGRATION-ko.md`](docs/custom/MIGRATION-ko.md): 설치 · 전환 가이드와 확인 체크리스트
- [`docs/custom/CHANGELOG-fork.md`](docs/custom/CHANGELOG-fork.md): 포크 변경 이력
- [`docs/custom/README-fork.md`](docs/custom/README-fork.md): 개발자용 포크 요약(빌드 · 스크립트)
- [`docs/custom/NOTICE-fork.md`](docs/custom/NOTICE-fork.md): GPL 수정 고지
- `docs/custom/P0-…` ~ `P5-…`: 단계별 구현 · 검증 보고서
- [README.upstream.md](README.upstream.md), [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md): 원본 문서(영문)

</details>

## 소스에서 빌드

빌드에는 .NET 10 SDK가 필요합니다. 테스트는 실제 `%AppData%` 대신 임시 폴더만 사용하며, 개발 빌드(`bin\Debug`)가 실행 중이면 출력 파일이 잠기므로 앱을 닫거나 `-p:OutDir=<다른 폴더>\`를 붙이세요.

```powershell
# 빌드 및 테스트
dotnet build src/NotificationsPro/NotificationsPro.csproj
dotnet test tests/NotificationsPro.Tests/NotificationsPro.Tests.csproj

# 릴리스 파일 생성 (dist\release\<배포 식별자>\에 -source.zip, -win-x64.zip, SHA256SUMS.txt 생성)
pwsh -File scripts\custom\package-release.ps1 -Distribution v1.1.10.37-kr-mnyang.2
```

`package-release.ps1`은 지정 커밋(`-Ref`, 기본 `HEAD`)을 `git archive`로 묶어 임시 폴더에서 테스트와 `publish.ps1`을 실행합니다(`-SkipTests` 지원). 배포 식별자는 `v<csproj Version>-kr-mnyang.<번호>` 형식이어야 하며, GitHub 릴리스 생성 · 업로드는 하지 않고 명령 예시만 출력합니다. 프로젝트 파일과 네임스페이스는 `upstream` 리모트와의 반영 편의를 위해 `NotificationsPro` 이름을 유지합니다.

## 라이선스

- **라이선스**: GPL-3.0-or-later ([`LICENSE`](LICENSE)). 이 수정본도 같은 조건으로 배포됩니다.
- **원저작권**: Copyright (c) 2024-2026 Liam Wytcherley ([lwytch/Notifications-Pro](https://github.com/lwytch/Notifications-Pro)). 수정: ForUltraplayer, 2026년 10월~12월 ([`docs/custom/NOTICE-fork.md`](docs/custom/NOTICE-fork.md)).
- **제3자 구성 요소**: [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md) (OpenDyslexic 글꼴, SIL OFL 1.1).
- **면책**: 이 소프트웨어는 어떠한 보증도 없이 "있는 그대로" 제공됩니다. Windows UI 자동화와 알림 시스템에 연결되는 프로그램이며, 사용으로 생기는 손해에 대해 저작자와 기여자는 책임지지 않습니다.
