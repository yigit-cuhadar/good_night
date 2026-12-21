import ActivityKit
import AppIntents
import SwiftUI
import WidgetKit

@main
struct NightActivityBundle: WidgetBundle {
  var body: some Widget {
    NightLiveActivity()
  }
}

/// GoodNight's Live Activities, told apart by their id (LiveActivityID):
/// the sounds playing (SoundsLiveActivity.swift) or the night.
///
/// The running night on the lock screen and in the Dynamic Island, as the
/// studio draws NightLiveActivity: dark and dim at night (the moon, "Wake
/// up by" and "Smart from"); a snooze with its countdown in amber; the
/// ringing alarm with Snooze and Stop (they work without opening the app
/// for Snooze, see NightActivityIntents.swift); and from the alarm time,
/// when the app could not update it, Good morning with the sun.
/// Countdowns are drawn by the system, so they run without the app. A tap
/// elsewhere opens the app.
struct NightLiveActivity: Widget {
  var body: some WidgetConfiguration {
    ActivityConfiguration(for: ForgeLiveActivityAttributes.self) { context in
      let sounds = context.attributes.id == LiveActivityID.sounds
      Group {
        if sounds {
          let content = context.state.sounds
          SoundsCard(content: content).inTextDirection(rtl: content.rtl)
        } else {
          let content = context.state.night
          NightCard(content: content, phase: content.shown(isStale: context.isStale))
            .inTextDirection(rtl: content.rtl)
        }
      }
      .padding(.horizontal, 18)
      .padding(.vertical, 16)
      // Drawn dark in every appearance.
      .environment(\.colorScheme, .dark)
      .activityBackgroundTint(NightColors.groundDeep)
      .activitySystemActionForegroundColor(NightColors.ink)
      .widgetURL(sounds ? SoundsActivityLink.url : NightActivityLink.url)
    } dynamicIsland: { context in
      if context.attributes.id == LiveActivityID.sounds {
        return SoundsIsland.island(context.state.sounds)
      }
      let content = context.state.night
      let phase = content.shown(isStale: context.isStale)
      return DynamicIsland {
        // The lock screen's card on the island's black, below the camera.
        DynamicIslandExpandedRegion(.bottom) {
          NightCard(content: content, phase: phase)
            .inTextDirection(rtl: content.rtl)
            .padding(.horizontal, 8)
            .environment(\.colorScheme, .dark)
        }
      } compactLeading: {
        IslandMark(phase: phase)
      } compactTrailing: {
        IslandTime(content: content, phase: phase)
      } minimal: {
        Image(systemName: "moon").foregroundStyle(NightColors.inkMuted)
      }
      .widgetURL(NightActivityLink.url)
    }
  }
}

extension View {
  /// Laid out in the direction of the app's texts, which may not be the
  /// phone's language: the extension declares no localizations of its own,
  /// so its views would otherwise always run left to right.
  func inTextDirection(rtl: Bool) -> some View {
    environment(\.layoutDirection, rtl ? .rightToLeft : .leftToRight)
  }
}

/// GoodNight's night colours (the studio's tokens): amber only for a
/// countdown and a ringing alarm, so the lock screen stays dim at night.
enum NightColors {
  static let groundDeep = Color(red: 0x14 / 255, green: 0x0F / 255, blue: 0x2E / 255)
  static let surface = Color(red: 0x27 / 255, green: 0x23 / 255, blue: 0x43 / 255)
  static let line = Color(red: 0x3A / 255, green: 0x34 / 255, blue: 0x60 / 255)
  static let ink = Color(red: 0xF5 / 255, green: 0xF1 / 255, blue: 0xFF / 255)
  static let inkMuted = Color(red: 0xB7 / 255, green: 0xAE / 255, blue: 0xDA / 255)
  static let accent = Color(red: 0xF4 / 255, green: 0xB5 / 255, blue: 0x6A / 255)
  static let accentSoft = Color(red: 0x3F / 255, green: 0x2F / 255, blue: 0x3E / 255)
  static let onAccent = Color(red: 0x2A / 255, green: 0x1A / 255, blue: 0x08 / 255)
}

/// The card: the mark in its 40 pt circle, a bold line and a muted one,
/// the snooze's countdown on the right, and while it rings Snooze and
/// Stop under them. iOS gives a lock-screen activity at most 160 pt; the
/// ringing card, the tallest, stays near 130 pt, and its text does not
/// grow past the large size.
struct NightCard: View {
  let content: NightActivityContent
  let phase: NightActivityContent.Phase

  var body: some View {
    VStack(alignment: .leading, spacing: 14) {
      HStack(spacing: 12) {
        NightMark(phase: phase)
        VStack(alignment: .leading, spacing: 1) {
          Text(title)
            .font(.system(size: 17, weight: .heavy, design: .rounded))
            .foregroundStyle(NightColors.ink)
            .lineLimit(1)
          if let line {
            Text(line)
              .font(.system(size: 14, weight: .bold, design: .rounded))
              .foregroundStyle(NightColors.inkMuted)
              .lineLimit(1)
          }
        }
        Spacer(minLength: 0)
        if phase == .snoozed, let until = content.ringsAgainAt {
          Countdown(until: until)
            .font(.system(size: 36, weight: .heavy, design: .rounded).monospacedDigit())
            .foregroundStyle(NightColors.accent)
            .frame(width: 96, alignment: .trailing)
        }
      }
      // One row height in every phase: the countdown's 36 pt would make
      // the snoozed card taller, and the card ringing after it was drawn
      // at the wrong offset.
      .frame(height: 40)
      if phase == .ringing, let stop = content.stop {
        HStack(spacing: 10) {
          if let snooze = content.snooze {
            Button(intent: SnoozeAlarmIntent()) { PillLabel(text: snooze, primary: true) }
          }
          Button(intent: StopAlarmIntent()) { PillLabel(text: stop, primary: false) }
        }
        .buttonStyle(.plain)
      }
    }
    .dynamicTypeSize(...DynamicTypeSize.large)
    // A new phase is laid out afresh, never animated from the last one.
    .id(phase)
  }

  private var title: String {
    phase == .morning ? content.morning.title : content.title
  }

  private var line: String? {
    phase == .morning ? content.morning.line : content.line
  }
}

/// The 40 pt circle: the moon in ink-muted on surface at night and while
/// snoozed; the alarm (ringing) or the sun (morning) in amber on
/// accent-soft.
struct NightMark: View {
  let phase: NightActivityContent.Phase

  var body: some View {
    let lit = phase == .ringing || phase == .morning
    Circle()
      .fill(lit ? NightColors.accentSoft : NightColors.surface)
      .frame(width: 40, height: 40)
      .overlay(
        Image(systemName: symbol)
          .font(.system(size: 18, weight: .semibold))
          .foregroundStyle(lit ? NightColors.accent : NightColors.inkMuted)
      )
  }

  private var symbol: String {
    switch phase {
    case .night, .snoozed: "moon"
    case .ringing: "alarm"
    case .morning: "sun.max"
    }
  }
}

/// A 44 pt pill across its share of the row: Snooze primary (amber, as
/// in Alarm ringing), Stop secondary.
struct PillLabel: View {
  let text: String
  let primary: Bool

  var body: some View {
    Text(text)
      .font(.system(size: 16, weight: .heavy, design: .rounded))
      .lineLimit(1)
      .minimumScaleFactor(0.7)
      .foregroundStyle(primary ? NightColors.onAccent : NightColors.ink)
      .frame(maxWidth: .infinity, minHeight: 44)
      .background(
        Capsule()
          .fill(primary ? NightColors.accent : NightColors.surface)
          .overlay(Capsule().strokeBorder(primary ? Color.clear : NightColors.line, lineWidth: 1))
      )
  }
}

/// The time left until [until], counted down by the system; never
/// backwards, which would crash. A snooze is at most 15 minutes.
struct Countdown: View {
  let until: Date

  var body: some View {
    let now = Date()
    Text(timerInterval: now...max(now, until), countsDown: true, showsHours: false)
      .multilineTextAlignment(.trailing)
      .lineLimit(1)
      .minimumScaleFactor(0.5)
  }
}

/// Beside the camera, leading: the moon, or the alarm in amber while it
/// rings.
struct IslandMark: View {
  let phase: NightActivityContent.Phase

  var body: some View {
    if phase == .ringing {
      Image(systemName: "alarm").foregroundStyle(NightColors.accent)
    } else {
      Image(systemName: "moon").foregroundStyle(NightColors.inkMuted)
    }
  }
}

/// Beside the camera, trailing: the alarm time, amber while it rings, or
/// the snooze's countdown in amber.
struct IslandTime: View {
  let content: NightActivityContent
  let phase: NightActivityContent.Phase

  var body: some View {
    Group {
      if phase == .snoozed, let until = content.ringsAgainAt {
        // A timer text takes all the width it is offered.
        Countdown(until: until)
          .foregroundStyle(NightColors.accent)
          .frame(width: 44, alignment: .trailing)
      } else {
        Text(content.time)
          .foregroundStyle(phase == .ringing ? NightColors.accent : NightColors.ink)
          .lineLimit(1)
      }
    }
    .font(.system(size: 15, weight: .heavy, design: .rounded).monospacedDigit())
  }
}
