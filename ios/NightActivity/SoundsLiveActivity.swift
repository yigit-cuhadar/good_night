import SwiftUI
import WidgetKit

/// The sounds playing on the lock screen and in the Dynamic Island, in the
/// night's look (NightLiveActivity.swift): the mix's name, the time left
/// counted down by the system in amber (nothing for All night), and Pause
/// or Play with Stop, which work without opening the app
/// (SoundsActivityIntents.swift). Paused, the time left stands still in
/// muted ink. A tap elsewhere opens the Sounds tab.
struct SoundsCard: View {
  let content: SoundsActivityContent

  var body: some View {
    VStack(alignment: .leading, spacing: 14) {
      HStack(spacing: 12) {
        SoundsMark()
        Text(content.title)
          .font(.system(size: 17, weight: .heavy, design: .rounded))
          .foregroundStyle(NightColors.ink)
          .lineLimit(1)
        Spacer(minLength: 0)
        SoundsTimeLeft(content: content)
          .font(.system(size: 36, weight: .heavy, design: .rounded).monospacedDigit())
          .frame(width: 110, alignment: .trailing)
      }
      .frame(height: 40)
      HStack(spacing: 10) {
        if content.phase == .playing {
          Button(intent: PauseSoundsIntent()) { PillLabel(text: content.pause, primary: true) }
        } else {
          Button(intent: PlaySoundsIntent()) { PillLabel(text: content.play, primary: true) }
        }
        Button(intent: StopSoundsIntent()) { PillLabel(text: content.stop, primary: false) }
      }
      .buttonStyle(.plain)
    }
    .dynamicTypeSize(...DynamicTypeSize.large)
    // A new phase is laid out afresh, never animated from the last one.
    .id(content.phase)
  }
}

/// The 40 pt circle with the sound's wave in ink-muted on surface.
struct SoundsMark: View {
  var body: some View {
    Circle()
      .fill(NightColors.surface)
      .frame(width: 40, height: 40)
      .overlay(
        Image(systemName: "waveform")
          .font(.system(size: 18, weight: .semibold))
          .foregroundStyle(NightColors.inkMuted)
      )
  }
}

/// The time left: counted down by the system in amber while playing,
/// standing still in muted ink while paused, nothing for All night.
struct SoundsTimeLeft: View {
  let content: SoundsActivityContent

  var body: some View {
    switch content.phase {
    case .playing:
      if let endsAt = content.endsAt {
        Countdown(until: endsAt).foregroundStyle(NightColors.accent)
      }
    case .paused:
      if let left = content.leftSeconds {
        // Not a timer text paused at its start, which counts down anyway.
        Text(Duration.seconds(left), format: .time(pattern: .minuteSecond))
          .multilineTextAlignment(.trailing)
          .lineLimit(1)
          .minimumScaleFactor(0.5)
          .foregroundStyle(NightColors.inkMuted)
      }
    }
  }
}

/// The sounds' Dynamic Island: the card below the camera when expanded;
/// beside it the wave and the time left; the wave alone when minimal.
enum SoundsIsland {
  static func island(_ content: SoundsActivityContent) -> DynamicIsland {
    DynamicIsland {
      DynamicIslandExpandedRegion(.bottom) {
        SoundsCard(content: content)
          .inTextDirection(rtl: content.rtl)
          .padding(.horizontal, 8)
          .environment(\.colorScheme, .dark)
      }
    } compactLeading: {
      Image(systemName: "waveform").foregroundStyle(NightColors.inkMuted)
    } compactTrailing: {
      // A timer text takes all the width it is offered.
      SoundsTimeLeft(content: content)
        .font(.system(size: 15, weight: .heavy, design: .rounded).monospacedDigit())
        .frame(width: 44, alignment: .trailing)
    } minimal: {
      Image(systemName: "waveform").foregroundStyle(NightColors.inkMuted)
    }
    .widgetURL(SoundsActivityLink.url)
  }
}
