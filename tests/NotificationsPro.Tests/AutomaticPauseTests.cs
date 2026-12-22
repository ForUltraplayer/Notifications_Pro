// @file AutomaticPauseTests.cs
// @brief 집중·발표 모드의 자동 정지 회귀 테스트: 재시작 뒤 남지 않음, 직접 누른 일시 정지 유지, 발표 모드를 끄면 해제, 직접 재개 우선, 겹친 정지 이유의 독립 해제. App의 실제 메서드를 창·트레이 없이 호출한다.
// Derived from Notifications Pro (https://github.com/lwytch/Notifications-Pro), GPL v3.

using System.Reflection;
using System.Runtime.CompilerServices;
using NotificationsPro.Models;
using NotificationsPro.Services;

namespace NotificationsPro.Tests;

public class AutomaticPauseTests
{
    /// <summary>App with only settings and queue attached: no Application start-up, tray icon or window.</summary>
    private sealed class Harness
    {
        private readonly string _settingsDir = TestAppDataIsolation.CreateUniqueDirectory("automatic-pause");
        private readonly App _app = (App)RuntimeHelpers.GetUninitializedObject(typeof(App));

        public Harness()
        {
            Settings = new SettingsManager(_settingsDir);
            Queue = new QueueManager(Settings);
            SetField("_settingsManager", Settings);
            SetField("_queueManager", Queue);
            // No app name can match, so a tick never depends on the window that is really in front.
            Settings.Settings.PresentationModeEnabled = true;
            Settings.Settings.PresentationApps = new List<string>();
        }

        public SettingsManager Settings { get; }
        public QueueManager Queue { get; }

        public void StartFocus() => Call("StartFocusMode", 60);
        public void EndFocus() => Call("CancelFocusMode");
        public void TogglePauseFromTray() => Call("TogglePause");
        public void PresentationTick() => Call("OnPresentationTimerTick", null, EventArgs.Empty);
        public void Presenting(bool isPresenting) => _app.UpdatePresentationPause(isPresenting);

        /// <summary>Saves like a quit or Windows shutdown does, then loads the file as the next start would.</summary>
        public bool IsPausedAfterRestart()
        {
            Settings.Save();
            var reloaded = new SettingsManager(_settingsDir);
            reloaded.Load();
            Assert.True(reloaded.HadExistingSettingsFile);
            return new QueueManager(reloaded).IsPaused;
        }

        private void Call(string name, params object?[] args)
            => typeof(App).GetMethod(name, BindingFlags.Instance | BindingFlags.NonPublic)!.Invoke(_app, args);

        private void SetField(string name, object value)
            => typeof(App).GetField(name, BindingFlags.Instance | BindingFlags.NonPublic)!.SetValue(_app, value);
    }

    private static void Run(Action<Harness> test) => StaThreadTestHelper.Run(() => test(new Harness()));

    [Fact]
    public void Focus_PausesNow_ButNotAfterRestart() => Run(h =>
    {
        h.StartFocus();
        h.Queue.AddNotification("Slack", "Title", "Body");

        Assert.True(h.Queue.IsPaused);
        Assert.Empty(h.Queue.VisibleNotifications);
        Assert.False(h.Queue.AcceptSoundOnlyNotification("KakaoTalk", null));
        Assert.False(h.IsPausedAfterRestart());
    });

    [Fact]
    public void Presentation_PausesNow_ButNotAfterRestart() => Run(h =>
    {
        h.Presenting(true);

        Assert.True(h.Queue.IsPaused);
        Assert.False(h.IsPausedAfterRestart());
    });

    [Fact]
    public void SettingsChangeDuringAutomaticPause_KeepsThePause_AndDoesNotSaveIt() => Run(h =>
    {
        h.StartFocus();

        var updated = h.Settings.Settings.Clone();
        updated.FontSize += 1;
        h.Settings.Apply(updated);

        Assert.True(h.Queue.IsPaused);
        Assert.False(h.IsPausedAfterRestart());
    });

    [Fact]
    public void PresentationEnd_ReleasesItsPause() => Run(h =>
    {
        h.Presenting(true);
        h.PresentationTick();

        Assert.False(h.Queue.IsPaused);
    });

    [Fact]
    public void TurningPresentationModeOff_WhileActive_ReleasesItsPause() => Run(h =>
    {
        h.Presenting(true);
        h.Settings.Settings.PresentationModeEnabled = false;
        h.PresentationTick();

        Assert.False(h.Queue.IsPaused);
    });

    [Theory]
    [InlineData(true)]
    [InlineData(false)]
    public void ManualPause_SurvivesAutomaticPauseAndRestart(bool focus) => Run(h =>
    {
        h.TogglePauseFromTray();

        if (focus)
        {
            h.StartFocus();
            h.EndFocus();
        }
        else
        {
            h.Presenting(true);
            h.Presenting(false);
        }

        Assert.True(h.Queue.IsPaused);
        Assert.True(h.IsPausedAfterRestart());
    });

    [Fact]
    public void ManualPauseDuringPresentation_StaysAfterItEnds() => Run(h =>
    {
        h.Presenting(true);
        h.Queue.Pause(); // --pause: the tray item offers "resume" at this point
        h.Presenting(false);

        Assert.True(h.Queue.IsPaused);
        Assert.True(h.IsPausedAfterRestart());
    });

    [Fact]
    public void ManualResumeDuringPresentation_HoldsUntilTheNextOne() => Run(h =>
    {
        h.Presenting(true);
        h.TogglePauseFromTray();
        h.Presenting(true);
        Assert.False(h.Queue.IsPaused);

        h.Presenting(false);
        h.Presenting(true);
        Assert.True(h.Queue.IsPaused);
    });

    [Fact]
    public void FocusEnd_DuringPresentation_KeepsThePresentationPause() => Run(h =>
    {
        h.Presenting(true);
        h.StartFocus();
        h.EndFocus();
        Assert.True(h.Queue.IsPaused);

        h.Presenting(false);
        Assert.False(h.Queue.IsPaused);
    });
}
