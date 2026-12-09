// The studio's line icons (GoodNight Studio), one drawing each on a 24×24
// grid with round caps and joins.
// ignore_for_file: lines_longer_than_80_chars

import 'gn_icon.dart';

abstract final class GnIcons {
  static const moon = GnIconData(
    '<path d="M20 14.5A8 8 0 1 1 9.5 4a6.5 6.5 0 0 0 10.5 10.5z"/>',
  );
  static const journal = GnIconData(
    '<path d="M5 5a2 2 0 0 1 2-2h11v15H7a2 2 0 0 0-2 2z"/><path d="M5 20a2 2 0 0 1 2-2h11v3H7a2 2 0 0 1-2-1z"/>',
  );
  static const insights = GnIconData('<path d="M5 20V11M12 20V5M19 20v-6"/>');
  static const sounds = GnIconData(
    '<path d="M3 12h2M7 8v8M11 5v14M15 9v6M19 11v2"/>',
  );
  static const settings = GnIconData(
    '<circle cx="12" cy="12" r="3"/><path d="M19.4 15a1.7 1.7 0 0 0 .3 1.8l.1.1a2 2 0 1 1-2.8 2.8l-.1-.1a1.7 1.7 0 0 0-1.8-.3 1.7 1.7 0 0 0-1 1.5V21a2 2 0 1 1-4 0v-.1a1.7 1.7 0 0 0-1.1-1.5 1.7 1.7 0 0 0-1.8.3l-.1.1a2 2 0 1 1-2.8-2.8l.1-.1a1.7 1.7 0 0 0 .3-1.8 1.7 1.7 0 0 0-1.5-1H3a2 2 0 1 1 0-4h.1a1.7 1.7 0 0 0 1.5-1.1 1.7 1.7 0 0 0-.3-1.8l-.1-.1a2 2 0 1 1 2.8-2.8l.1.1a1.7 1.7 0 0 0 1.8.3H9a1.7 1.7 0 0 0 1-1.5V3a2 2 0 1 1 4 0v.1a1.7 1.7 0 0 0 1 1.5 1.7 1.7 0 0 0 1.8-.3l.1-.1a2 2 0 1 1 2.8 2.8l-.1.1a1.7 1.7 0 0 0-.3 1.8V9a1.7 1.7 0 0 0 1.5 1H21a2 2 0 1 1 0 4h-.1a1.7 1.7 0 0 0-1.5 1z"/>',
  );
  static const alarm = GnIconData(
    '<circle cx="12" cy="13" r="7.5"/><path d="M12 9.5V13l2.3 2M4.5 4.5 2.5 6.5M19.5 4.5l2 2"/>',
  );
  static const alarmOff = GnIconData(
    '<circle cx="12" cy="13" r="7.5"/><path d="M4.5 4.5 2.5 6.5M19.5 4.5l2 2M4 5l16 16"/>',
  );
  static const timer = GnIconData(
    '<circle cx="12" cy="13.5" r="7.5"/><path d="M12 10v3.5l2.5 1.5M9.5 3h5"/>',
  );
  static const repeat = GnIconData(
    '<path d="M4 12a8 8 0 0 1 13.7-5.6M20 12a8 8 0 0 1-13.7 5.6M18 3v4h-4M6 21v-4h4"/>',
  );
  static const bed = GnIconData(
    '<path d="M3 18V7M3 14h18v4M21 14v-2.5A3.5 3.5 0 0 0 17.5 8H11v6"/><circle cx="7" cy="11" r="1.8"/>',
  );
  static const back = GnIconData('<path d="M15 18l-6-6 6-6"/>');
  static const check = GnIconData('<path d="M5 12.5l4.5 4.5L19 7.5"/>');
  static const sun = GnIconData(
    '<circle cx="12" cy="12" r="4"/><path d="M12 2.5v2M12 19.5v2M2.5 12h2M19.5 12h2M5.3 5.3l1.4 1.4M17.3 17.3l1.4 1.4M5.3 18.7l1.4-1.4M17.3 6.7l1.4-1.4"/>',
  );
  static const sunrise = GnIconData(
    '<path d="M12 3v5M9.2 5.6 12 3l2.8 2.6M4.9 11.9l1.4 1.4M17.7 13.3l1.4-1.4M2.5 18h2M19.5 18h2M7.5 18a4.5 4.5 0 0 1 9 0M2.5 21.5h19"/>',
  );
  static const location = GnIconData(
    '<path d="M12 21s-6.5-5.6-6.5-11a6.5 6.5 0 0 1 13 0c0 5.4-6.5 11-6.5 11z"/><circle cx="12" cy="10" r="2.3"/>',
  );
  static const globe = GnIconData(
    '<circle cx="12" cy="12" r="9"/><path d="M3 12h18M12 3a14 14 0 0 1 0 18M12 3a14 14 0 0 0 0 18"/>',
  );
  static const loop = GnIconData(
    '<path d="M7 7h9a4 4 0 0 1 0 8H8a4 4 0 0 1 0-8"/>',
  );
  static const tag = GnIconData(
    '<path d="M3 12V4h8l10 10-8 8z"/><circle cx="7.5" cy="8" r="1.4"/>',
  );
  static const info = GnIconData(
    '<circle cx="12" cy="12" r="9"/><path d="M12 11v5M12 8h.01"/>',
  );
  static const play = GnIconData('<path d="M8 5v14l11-7z"/>');
  static const pause = GnIconData('<path d="M8 5v14M16 5v14"/>');
  static const previous = GnIconData('<path d="M6 5v14M19 5l-10 7 10 7z"/>');
  static const next = GnIconData('<path d="M18 5v14M5 5l10 7-10 7z"/>');
  static const clock = GnIconData(
    '<circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 2"/>',
  );
  static const chevron = GnIconData('<path d="M9 6l6 6-6 6"/>');
  static const calendar = GnIconData(
    '<rect x="4" y="5" width="16" height="15" rx="3"/><path d="M4 10h16M8 3v4M16 3v4"/>',
  );
  static const close = GnIconData('<path d="M6 6l12 12M18 6L6 18"/>');
  static const add = GnIconData('<path d="M12 5v14M5 12h14"/>');

  /// How often a scatter sound plays (FQ1 A), drawn a little bolder.
  static const frequency = GnIconData(
    '<path stroke-width="2" d="M4 8v8M8.5 10v4M15 8v8M20 10v4"/>',
  );
  static const bell = GnIconData(
    '<path d="M6 16V11a6 6 0 0 1 12 0v5l1.5 2h-15z"/><path d="M10 20.5a2 2 0 0 0 4 0"/>',
  );
  static const lock = GnIconData(
    '<rect x="5" y="11" width="14" height="10" rx="2.5"/><path d="M8 11V8a4 4 0 0 1 8 0v3"/>',
  );

  /// The paywall timeline's today: the lock opened.
  static const unlock = GnIconData(
    '<rect x="5" y="11" width="14" height="10" rx="2.5"/><path d="M8 11V8a4 4 0 0 1 7.5-1.8"/>',
  );
  static const star = GnIconData(
    '<path d="M12 3.5l2.6 5.3 5.9.9-4.3 4.1 1 5.8L12 16.9l-5.2 2.7 1-5.8L3.5 9.7l5.9-.9z"/>',
  );
  static const mail = GnIconData(
    '<rect x="3" y="5" width="18" height="14" rx="3"/><path d="M4 7l8 6 8-6"/>',
  );
  static const trash = GnIconData(
    '<path d="M4 7h16M9 7V4.5h6V7M6.5 7l1 13h9l1-13"/>',
  );
  static const chat = GnIconData('<path d="M4 5h16v11H9l-5 4z"/>');
  static const mic = GnIconData(
    '<rect x="9" y="3" width="6" height="11" rx="3"/><path d="M5.5 11a6.5 6.5 0 0 0 13 0M12 17.5V21"/>',
  );
  static const plug = GnIconData(
    '<path d="M9 3v5M15 3v5M6.5 8h11v3.5a5.5 5.5 0 0 1-11 0zM12 17v4"/>',
  );

  /// The music button's speaker.
  static const music = GnIconData(
    '<path d="M4 9.5h3.5L12 5.5v13l-4.5-4H4z"/><path d="M15.5 9a4 4 0 0 1 0 6M18 6.5a7.5 7.5 0 0 1 0 11"/>',
  );

  /// Snoring, on a replay's sound chip.
  static const snoring = GnIconData('<path d="M5 6h5l-5 6h5M13 12h4l-4 5h4"/>');

  /// A cough, on a replay's sound chip.
  static const cough = GnIconData(
    '<path d="M3.5 12h4M4.5 7l3 2.5M4.5 17l3-2.5"/><path d="M11 6.5a5.5 5.5 0 1 1 0 11"/>',
  );

  /// Talking, on a replay's sound chip.
  static const talking = GnIconData(
    '<path d="M4.5 5.5h15v10h-8l-4.5 3.5v-3.5h-2.5z"/>',
  );

  /// A noise, on a replay's sound chip.
  static const noise = GnIconData(
    '<path d="M2.5 12.5h4l2-5 3.5 10 3-8 2 3h4.5"/>',
  );
  static const movement = GnIconData(
    '<path d="M3 12h3.5l2.5-6 4 12 2.5-6H21"/>',
  );
  static const haptics = GnIconData(
    '<rect x="8" y="4" width="8" height="16" rx="2.5"/><path d="M4.5 9v6M19.5 9v6M2 11v2M22 11v2"/>',
  );
  static const heart = GnIconData(
    '<path d="M12 20s-7.5-4.6-7.5-10A4.3 4.3 0 0 1 12 7.6 4.3 4.3 0 0 1 19.5 10c0 5.4-7.5 10-7.5 10z"/>',
  );
  static const phone = GnIconData(
    '<rect x="7" y="3" width="10" height="18" rx="2.5"/><path d="M11 18h2"/>',
  );
  static const edit = GnIconData('<path d="M4 20h4L19 9l-4-4L4 16z"/>');
  static const watch = GnIconData(
    '<rect x="7" y="6" width="10" height="12" rx="3"/><path d="M9 6l.5-3h5l.5 3M9 18l.5 3h5l.5-3"/>',
  );

  /// Apple's logo, filled, for Sign in with Apple (Studio › Onboarding ·
  /// Sign in).
  static const apple = GnIconData(
    '<path d="M16.4 12.7c0-2.2 1.8-3.3 1.9-3.4-1-1.5-2.7-1.7-3.3-1.8-1.4-.1-2.7.8-3.4.8-.7 0-1.8-.8-2.9-.8-1.5 0-2.9.9-3.7 2.2-1.6 2.7-.4 6.8 1.1 9 .8 1.1 1.7 2.3 2.8 2.3 1.1 0 1.6-.7 2.9-.7 1.4 0 1.8.7 3 .7 1.2 0 2-1.1 2.7-2.2.9-1.3 1.2-2.5 1.2-2.6 0 0-2.3-.9-2.3-3.5zM14.2 6c.6-.7 1-1.7.9-2.8-.9 0-2 .6-2.6 1.3-.6.6-1.1 1.7-.9 2.7 1 .1 2-.5 2.6-1.2z" fill="#000" stroke="none"/>',
  );

  /// Google's "G" for Continue with Google; its brand colours are the one
  /// exception to theme colours, as Google's guidelines forbid recolouring
  /// it.
  static const google = GnIconData(
    '<g stroke="none"><path fill="#4285F4" d="M21.6 12.2c0-.7-.1-1.4-.2-2H12v3.8h5.4a4.6 4.6 0 0 1-2 3v2.5h3.2c1.9-1.7 3-4.3 3-7.3z"/><path fill="#34A853" d="M12 22c2.7 0 5-.9 6.6-2.4l-3.2-2.5c-.9.6-2 1-3.4 1-2.6 0-4.8-1.8-5.6-4.1H3.1v2.6A10 10 0 0 0 12 22z"/><path fill="#FBBC05" d="M6.4 14c-.2-.6-.3-1.3-.3-2s.1-1.4.3-2V7.4H3.1a10 10 0 0 0 0 9.2z"/><path fill="#EA4335" d="M12 5.9c1.5 0 2.8.5 3.8 1.5l2.9-2.9A10 10 0 0 0 3.1 7.4L6.4 10c.8-2.4 3-4.1 5.6-4.1z"/></g>',
    ownColors: true,
  );
  static const shield = GnIconData(
    '<path d="M12 3l7.5 3v5.5c0 4.6-3.2 8.3-7.5 9.5-4.3-1.2-7.5-4.9-7.5-9.5V6z"/>',
  );
  static const export = GnIconData(
    '<path d="M12 15V4M8 8l4-4 4 4"/><path d="M5 12v6a2 2 0 0 0 2 2h10a2 2 0 0 0 2-2v-6"/>',
  );

  // The soundscape layers' orbs (GoodNight Studio › SoundOrbs).
  static const pad = GnIconData(
    '<path d="M3 15c3-6 6-6 9 0s6 6 9 0"/><path d="M3 9.5c3-4 6-4 9 0s6 4 9 0" opacity=".5"/>',
  );
  static const rain = GnIconData(
    '<path d="M7 14a4.5 4.5 0 0 1-.5-9 5.5 5.5 0 0 1 10.5 1.5A3.8 3.8 0 0 1 17 14z"/><path d="M8 17.5l-1 2.5M12 17.5l-1 2.5M16 17.5l-1 2.5"/>',
  );
  static const forest = GnIconData(
    '<path d="M8 3l5 8h-3l4 6H2l4-6H3zM8 17v4"/><path d="M17 8l4 7h-8zM17 15v6"/>',
  );
  static const piano = GnIconData(
    '<rect x="3" y="5" width="18" height="14" rx="2"/><path d="M7.5 13v6M12 13v6M16.5 13v6"/><path d="M6 5v8h3V5M10.5 5v8h3V5M15 5v8h3V5"/>',
  );
  static const kalimba = GnIconData(
    '<path d="M6 21h12l1.5-10L12 3 4.5 11z"/><path d="M9 10v6M12 8v8M15 10v6"/><circle cx="12" cy="18.5" r="1"/>',
  );
  static const fire = GnIconData(
    '<path d="M12 21c-3.9 0-6.5-2.6-6.5-6 0-3.3 2.6-5 3.5-8.5 1.9 1.4 2.4 3.3 2.2 5 1-.6 1.8-1.9 2-3.2 2.3 1.8 3.3 4.3 3.3 6.7 0 3.4-2.6 6-4.5 6z"/>',
  );
  static const waves = GnIconData(
    '<path d="M3 9c2 0 2-1.5 4.5-1.5S10 9 12 9s2-1.5 4.5-1.5S19 9 21 9M3 14c2 0 2-1.5 4.5-1.5S10 14 12 14s2-1.5 4.5-1.5S19 14 21 14M3 19c2 0 2-1.5 4.5-1.5S10 19 12 19s2-1.5 4.5-1.5S19 19 21 19"/>',
  );
  static const owl = GnIconData(
    '<path d="M6 4l2 3h8l2-3v10a6 6 0 0 1-12 0z"/><circle cx="9.5" cy="11" r="1.6"/><circle cx="14.5" cy="11" r="1.6"/>',
  );
  static const noiseLayer = GnIconData(
    '<path d="M3 12h2l2-6 3 12 3-9 2 6 2-3h4"/>',
  );
  static const wind = GnIconData(
    '<path d="M3 9h11a3 3 0 1 0-3-3M3 13h15a3 3 0 1 1-3 3M3 17h7"/>',
  );
  static const thunder = GnIconData('<path d="M13 3L6 13h5l-1 8 7-10h-5z"/>');

  /// A night the app's sounds played through (the report's Sounds card).
  static const note = GnIconData(
    '<path d="M9 18V5l11-2v13"/><circle cx="6" cy="18" r="3"/><circle cx="17" cy="16" r="3"/>',
  );
  static const heavyRain = GnIconData(
    '<path d="M7 14a4.5 4.5 0 0 1-.5-9 5.5 5.5 0 0 1 10.5 1.5A3.8 3.8 0 0 1 17 14z"/><path d="M7 16.5l-1.5 4M10.5 16.5l-1.5 4M14 16.5l-1.5 4M17.5 16.5l-1.5 4"/>',
  );
  static const fan = GnIconData(
    '<circle cx="12" cy="12" r="1.8"/><path d="M12 10.2C11.6 6 13 3.6 15.6 4.1c2.2.5 1.6 3.6-2.2 6.9M13.6 12.9c3.6 2.1 4.9 4.8 3.2 6.6-1.6 1.6-4.1-.3-5.1-4.8M10.4 12.9c-3.8 1.8-6.6 1.5-7.1-.9-.4-2.2 2.7-3 6.9-1.4"/>',
  );
  static const whiteNoise = GnIconData(
    '<path d="M3 12L4.6 6L6.3 18L7.9 6L9.5 18L11.2 6L12.8 18L14.5 6L16.1 18L17.7 6L19.4 18L21 12"/>',
  );
  static const pinkNoise = GnIconData(
    '<path d="M3 12L4.6 5L6.3 18.2L7.9 6.6L9.5 16.7L11.2 8L12.8 15.4L14.5 9.2L16.1 14.2L17.7 10.3L19.4 13.2L21 12"/>',
  );

  /// A theme chip not on the device (DL3 A).
  static const download = GnIconData(
    '<path d="M7 17.5a4.5 4.5 0 0 1-.6-8.96A5.5 5.5 0 0 1 17 9.5a3.8 3.8 0 0 1 .5 7.97"/><path d="M12 11.5v8M9 16.5l3 3 3-3"/>',
  );

  /// No connection, StatusView's no-art form (DL2 B).
  static const offline = GnIconData(
    '<path d="M8.6 5.7A5.5 5.5 0 0 1 17 9.5a3.8 3.8 0 0 1 2.4 6.8M17 18H7a4.5 4.5 0 0 1-.6-8.96"/><path d="M3 3l18 18"/>',
  );
}
