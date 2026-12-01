<!-- @file README-INSTALL-ko.md -->
<!-- @brief 릴리스 ZIP에 들어가는 설치 안내 템플릿. scripts/custom/package-release.ps1이 이중 중괄호 자리표시자를 채워 ZIP 루트에 넣는다. -->

# Notifications Pro KR-Mnyang — 설치 안내

배포 식별자: {{DISTRIBUTION}}
앱 버전: {{VERSION}}
소스 커밋: {{COMMIT}}

## 필요한 환경

- Windows 10/11 x64. ARM64 전용 배포물은 아닙니다.
- .NET {{RUNTIME_MAJOR}} Desktop Runtime x64: https://dotnet.microsoft.com/download/dotnet/{{RUNTIME_MAJOR}}.0
- 관리자 권한 없이 현재 사용자에게 설치합니다.
- 이 배포물은 코드 서명되지 않았습니다.

## 설치·업데이트

1. ZIP 전체를 새 폴더에 압축 해제하세요. ZIP 안에서 직접 실행하지 마세요.
2. `INSTALL.cmd`를 실행하세요. 시작 메뉴에 `Notifications Pro KR-Mnyang`이 생깁니다.
3. 시작 메뉴에서 앱을 실행하세요. 설치 스크립트는 앱을 자동으로 시작하지 않습니다.

설치 경로는 `%LocalAppData%\Programs\NotificationsProKR-Mnyang`입니다.
업데이트 때 같은 설치 경로의 실행 중인 앱에 정상 종료를 요청합니다. 강제 종료하지 않으며,
종료에 실패하면 설치를 중단합니다. `%AppData%\NotificationsProKR-Mnyang`의 기존 설정·WAV는 유지합니다.
앱 종료 시 화면에 쌓아 둔 알림과 세션 보관함은 사라집니다(메모리에만 보관).
로그온 자동 실행은 설치 후 앱의 `시스템` 탭에서 켜세요.

PowerShell로 설치하려면 압축 해제한 `NotificationsProKR-Mnyang` 폴더에서 실행하세요.

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\custom\install.ps1
```

설치하지 않고 실행하려면 `dist\NotificationsProKR-Mnyang\NotificationsProKR-Mnyang.exe`를 실행할 수 있습니다.
이 실행도 설치본과 동일한 사용자 데이터 폴더와 단일 인스턴스 정체성을 사용합니다.

## 처음 설정

- `소리` 탭에서 사용자 WAV를 가져오고, 기본 규칙과 `앱` 탭의 앱별 소리를 지정하세요.
- Windows 알림 자체와 알림 센터 수신은 켜 둡니다. 원래 소리를 끄는 위치는 앱 탭 안내를 참고하세요.
- 오래 쌓아 두려면 `동작 → 알림 계속 표시`를 켜고 대체 모드는 끄세요.
- 최대 표시 수를 넘으면 추가 알림은 내용 없이 개수만 표시합니다.
- 카드 조작을 사용하려면 클릭 통과 모드를 끄세요.
- `실험실 → 카카오톡 메시지 팝업 감지`는 기본 끔입니다. 켜면 기본적으로 소리만 재생하고,
  `오버레이 카드도 표시`를 켜면 메시지 도착 안내 카드도 표시합니다.
- 카카오톡 기능은 팝업 존재만 감지합니다. 메시지 본문·보낸 사람을 읽지 않으며,
  팝업이 뜨지 않는 상황에서는 감지하지 못합니다. 카카오톡 업데이트에 영향을 받을 수 있습니다.

## 제거

압축 해제한 폴더에서 실행하세요. 기본 제거는 설정·WAV를 보존합니다.

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\custom\uninstall.ps1
```

## 소스·라이선스·검증

원본 Notifications Pro(lwytch)의 v1.1.10.37을 수정한 GPL-3.0-or-later 프로그램입니다.
라이선스와 수정 고지는 `dist\NotificationsProKR-Mnyang\LICENSE`, `NOTICE-fork.md`,
`THIRD_PARTY_NOTICES.md`, `licenses\`에 있습니다. 사용자 WAV와 실제 설정은 포함하지 않습니다.

대응 소스: 릴리스의 `{{SOURCE_ZIP}}`(이 ZIP과 같은 커밋을 `git archive`로 묶은 것).
공개 커밋: https://github.com/ForUltraplayer/Notifications_Pro_mnyang/tree/{{COMMIT}}
사용자 안내: https://github.com/ForUltraplayer/Notifications_Pro_mnyang/blob/{{COMMIT}}/README.md

빌드 정보(커밋·SDK·테스트 결과)는 `BUILD-INFO.json`, 파일별 SHA-256은 `FILE-SHA256SUMS.txt`에 있습니다.
