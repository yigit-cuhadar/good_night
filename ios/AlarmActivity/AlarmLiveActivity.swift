import AlarmKit
import SwiftUI
import WidgetKit

/// Declared exactly as forge_alarm declares it: the two match by name.
struct ForgeAlarmMetadata: AlarmMetadata {}

@main
struct AlarmWidgets: WidgetBundle {
  var body: some Widget { AlarmLiveActivity() }
}

/// GoodNight's night colours (GnColors.night).
private enum Night {
  static let groundDeep = Color(red: 0x14 / 255, green: 0x0F / 255, blue: 0x2E / 255)
  static let ink = Color(red: 0xF5 / 255, green: 0xF1 / 255, blue: 0xFF / 255)
  static let inkMuted = Color(red: 0xB7 / 255, green: 0xAE / 255, blue: 0xDA / 255)
  static let accent = Color(red: 0xF4 / 255, green: 0xB5 / 255, blue: 0x6A / 255)
}

/// The alarm while snoozed (Studio › AlarmLiveActivity): Puff, "Snoozed",
/// when it rings again and the countdown, on the Lock Screen and in the
/// Dynamic Island.
struct AlarmLiveActivity: Widget {
  var body: some WidgetConfiguration {
    ActivityConfiguration(for: AlarmAttributes<ForgeAlarmMetadata>.self) { context in
      HStack(spacing: 12) {
        PuffImage(size: 64)
        AlarmTitles(context: context, titleSize: 17, lineSize: 14, titleColor: Night.ink)
        Spacer(minLength: 0)
        AlarmTimer(state: context.state, size: 36)
      }
      .padding(.horizontal, 18)
      .padding(.vertical, 16)
      .activityBackgroundTint(Night.groundDeep)
      .activitySystemActionForegroundColor(Night.ink)
    } dynamicIsland: { context in
      DynamicIsland {
        DynamicIslandExpandedRegion(.leading) { PuffImage(size: 56) }
        DynamicIslandExpandedRegion(.center) {
          AlarmTitles(context: context, titleSize: 16, lineSize: 13, titleColor: .white)
        }
        DynamicIslandExpandedRegion(.trailing) { AlarmTimer(state: context.state, size: 30) }
      } compactLeading: {
        Image(systemName: "alarm").foregroundStyle(Night.accent)
      } compactTrailing: {
        AlarmTimer(state: context.state, size: 15)
      } minimal: {
        Image(systemName: "alarm").foregroundStyle(Night.accent)
      }
    }
  }
}

struct PuffImage: View {
  let size: CGFloat

  var body: some View {
    Image("Puff").resizable().scaledToFit().frame(width: size, height: size)
  }
}

/// While snoozed: "Snoozed" (the alarm's countdown title, from the app)
/// and "Rings again at 06:43".
struct AlarmTitles: View {
  let context: ActivityViewContext<AlarmAttributes<ForgeAlarmMetadata>>
  let titleSize: CGFloat
  let lineSize: CGFloat
  let titleColor: Color

  var body: some View {
    VStack(alignment: .leading, spacing: 2) {
      if case .countdown(let countdown) = context.state.mode {
        if let title = context.attributes.presentation.countdown?.title {
          Text(title)
            .font(.system(size: titleSize, weight: .heavy))
            .foregroundStyle(titleColor)
        }
        Text("Rings again at \(countdown.fireDate, style: .time)")
          .font(.system(size: lineSize, weight: .bold))
          .foregroundStyle(Night.inkMuted)
      }
    }
  }
}

struct AlarmTimer: View {
  let state: AlarmPresentationState
  let size: CGFloat

  var body: some View {
    if case .countdown(let countdown) = state.mode {
      // A range that cannot invert once the fire date has passed.
      let now = Date.now
      Text(timerInterval: now...max(now, countdown.fireDate), countsDown: true)
        .font(.system(size: size, weight: .heavy))
        .monospacedDigit()
        .foregroundStyle(Night.accent)
        .multilineTextAlignment(.trailing)
        .frame(maxWidth: size * 2.4, alignment: .trailing)
    }
  }
}
