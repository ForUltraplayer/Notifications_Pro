// @file AutomaticPauseReasons.cs
// @brief 앱이 스스로 켠 일시 정지의 이유(집중 모드, 발표 모드). 메모리에만 두고 settings.json에 저장하지 않는다.
// Derived from Notifications Pro (https://github.com/lwytch/Notifications-Pro), GPL v3.

namespace NotificationsPro.Models;

/// <summary>
/// Features that pause notifications on their own. Kept apart from the saved manual pause
/// (<see cref="AppSettings.NotificationsPaused"/>); several can be active at once.
/// </summary>
[Flags]
public enum AutomaticPauseReasons
{
    None = 0,
    Focus = 1,
    Presentation = 2,
    All = Focus | Presentation,
}
