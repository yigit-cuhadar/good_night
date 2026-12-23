// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get accountDeleteRemovesData => 'Datamu di aplikasi';

  @override
  String accountDeleteRemovesSignIn(String email) {
    return 'Info masukmu ($email)';
  }

  @override
  String get accountDeleteSubscriptionNote =>
      'Langgananmu tidak dibatalkan oleh ini: tagihan tetap berjalan lewat toko aplikasimu sampai kamu membatalkannya di sana.';

  @override
  String get accountDeleteTitle => 'Hapus akun';

  @override
  String get accountDeleteGuestTitle => 'Hapus dataku';

  @override
  String get accountDeleteIntro =>
      'Ini menghapus secara permanen dari server kami, saat ini juga:';

  @override
  String get accountDeleteAfter =>
      'Kamu akan dikeluarkan. Ini tidak bisa dibatalkan.';

  @override
  String get accountDeleteAlmostDone =>
      'Hampir selesai: datamu sudah dihapus, tapi info masukmu belum. Coba lagi untuk menyelesaikan.';

  @override
  String get accountDeleteFinish => 'Coba lagi';

  @override
  String get accountDeleteConfirmTitle => 'Hapus semuanya?';

  @override
  String get accountDeleteConfirmBody => 'Datamu akan hilang selamanya.';

  @override
  String get accountDeleteConfirmAppleBody =>
      'Datamu akan hilang selamanya. Masuk dengan Apple untuk mengonfirmasi.';

  @override
  String get accountDeleteConfirm => 'Hapus';

  @override
  String get accountDeleteSignInTitle => 'Pastikan ini kamu';

  @override
  String get accountDeletePasswordBody =>
      'Masukkan kata sandimu untuk menghapus akunmu.';

  @override
  String get accountDeleteSignInBody => 'Masuk lagi untuk menghapus akunmu.';

  @override
  String get accountDeleteSignInGoogleBody =>
      'Masuk lagi dengan Google untuk menghapus akunmu.';

  @override
  String get accountDeleteSignInAppleBody =>
      'Masuk lagi dengan Apple untuk menghapus akunmu.';

  @override
  String get accountDeleteSignInOr => 'atau';

  @override
  String get accountDeleteUnavailable =>
      'Penghapusan akun belum tersedia, jadi tidak ada yang dihapus.';

  @override
  String get accountDeleteOffline =>
      'Kamu sedang offline, jadi tidak ada yang dihapus. Sambungkan ke internet dan coba lagi.';

  @override
  String get accountDeletePasswordWrong => 'Kata sandi itu salah';

  @override
  String get accountDeleteOtherAccount =>
      'Itu akun yang berbeda. Masuk dengan akun yang kamu pakai di sini.';

  @override
  String get accountDeleteTooManyRequests =>
      'Terlalu banyak percobaan. Coba lagi nanti';

  @override
  String get accountDeleteFailed => 'Tidak bisa menghapus datamu. Coba lagi';

  @override
  String get accountPrivacyTitle => 'Privasi';

  @override
  String get accountPrivacyShareUsage => 'Bagikan data penggunaan';

  @override
  String get accountPrivacyShareUsageInfo =>
      'Penggunaan, laporan error, dan hasil malam';

  @override
  String get accountPrivacyPolicy => 'Kebijakan privasi';

  @override
  String get accountPrivacySaveFailed =>
      'Tidak bisa menyimpan pilihanmu. Coba lagi';

  @override
  String get accountDeleteAlmostDoneTitle => 'Hampir selesai';

  @override
  String get accountDeleteAlmostDoneBody =>
      'datamu sudah dihapus, tapi info masukmu belum. Coba lagi untuk menyelesaikan.';

  @override
  String get accountKeepNightsTitle => 'Simpan malam-malammu';

  @override
  String get accountKeepNightsMessage =>
      'Akun menyimpan malam-malammu jika kamu ganti ponsel.';

  @override
  String get accountDeletedTitle => 'Akun dihapus';

  @override
  String get accountDeletedMessage =>
      'Malam-malammu sudah hilang dari ponsel ini dan dari server kami.';

  @override
  String get accountDeletedStartAgain => 'Mulai lagi';

  @override
  String get accountSettingsTitle => 'Pengaturan';

  @override
  String get accountSettingsAccount => 'Akun';

  @override
  String get accountSettingsHelp => 'Bantuan';

  @override
  String get accountSettingsHelpFeedback => 'Bantuan dan masukan';

  @override
  String get accountSettingsDataPrivacy => 'Data dan privasi';

  @override
  String get accountCreate => 'Buat akun';

  @override
  String get accountCreateInfo => 'Simpan malam-malammu jika ganti ponsel';

  @override
  String get accountSignIn => 'Masuk';

  @override
  String get accountSignedIn => 'Sudah masuk';

  @override
  String get accountSignOut => 'Keluar';

  @override
  String get accountMethodEmail => 'Email';

  @override
  String get accountShareAnalytics => 'Bagikan analitik penggunaan';

  @override
  String get accountShareAnalyticsInfoAppleHealth =>
      'Tidak pernah nilai dari Apple Health atau rekaman';

  @override
  String get accountShareAnalyticsInfoHealthConnect =>
      'Tidak pernah nilai dari Health Connect atau rekaman';

  @override
  String get alarmNotificationTitle => 'Selamat pagi';

  @override
  String get alarmNotificationSnooze => 'Tunda';

  @override
  String get alarmNotificationStop => 'Hentikan';

  @override
  String get alarmChannel => 'Alarm';

  @override
  String get alarmSettingsUnreadable =>
      'Tidak bisa membaca pengaturan alarm. Menampilkan bawaan.';

  @override
  String get alarmSettingsNotSaved => 'Tidak bisa menyimpan pengaturan alarm.';

  @override
  String get alarmSection => 'Alarm';

  @override
  String get alarmNotificationsOffLead => 'Notifikasi nonaktif:';

  @override
  String get alarmNotificationsOffMessage =>
      'Tunda dan Hentikan hanya di aplikasi.';

  @override
  String get alarmTurnOn => 'Aktifkan';

  @override
  String get alarmSmartWindow => 'Jendela pintar';

  @override
  String get alarmSmartWindowOff => 'Berbunyi di jam bangunmu';

  @override
  String get alarmSmartWindowOn => 'Tempat Sebelum tidur dimulai';

  @override
  String get alarmSmartWindowMessage =>
      'Sebelum tidur dimulai dari sini setiap malam.';

  @override
  String get alarmSnooze => 'Tunda';

  @override
  String get alarmSnoozeMessage => 'Berapa lama sampai berbunyi lagi.';

  @override
  String get alarmSnoozeLimit => 'Batas tunda';

  @override
  String get alarmSnoozeLimitMessage =>
      'Setelah tunda terakhir, alarm hanya menawarkan Hentikan.';

  @override
  String get alarmOff => 'Nonaktif';

  @override
  String get alarmNoLimit => 'Tanpa batas';

  @override
  String alarmSnoozes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kali tunda',
    );
    return '$_temp0';
  }

  @override
  String get announcementsChannelName => 'Kabar dari GoodNight';

  @override
  String get announcementsChannelDescription => 'Suara baru, fitur, dan tips.';

  @override
  String get appTitle => 'GoodNight';

  @override
  String get appStartFailedTitle => 'Tidak bisa dimulai';

  @override
  String get appStartFailedMessage => 'Periksa koneksimu dan coba lagi.';

  @override
  String get appTryAgain => 'Coba lagi';

  @override
  String get authSignIn => 'Masuk';

  @override
  String get authSignUp => 'Buat akun';

  @override
  String get authSignInWithEmail => 'Masuk dengan email';

  @override
  String get authEmail => 'Email';

  @override
  String get authPassword => 'Kata sandi';

  @override
  String get authForgotPassword => 'Lupa kata sandi?';

  @override
  String get authSwitchToSignUp => 'Belum punya akun? Buat sekarang';

  @override
  String get authSwitchToSignIn => 'Sudah punya akun? Masuk';

  @override
  String get authContinueWithGoogle => 'Lanjutkan dengan Google';

  @override
  String get authContinueWithApple => 'Lanjutkan dengan Apple';

  @override
  String get authUseEmail => 'Pakai email saja';

  @override
  String get authOtherOptions => 'Opsi lain';

  @override
  String get authContinueAsGuest => 'Lanjutkan sebagai tamu';

  @override
  String get authSigningIn => 'Sedang masuk…';

  @override
  String authTerms(String terms, String privacy) {
    return 'Dengan melanjutkan, kamu menyetujui $terms dan $privacy.';
  }

  @override
  String get authTermsLink => 'Ketentuan';

  @override
  String get authPrivacyLink => 'Kebijakan Privasi';

  @override
  String get authInvalidEmail => 'Masukkan email yang valid';

  @override
  String get authShortPassword => 'Gunakan minimal 6 karakter';

  @override
  String get authResetSent => 'Email reset kata sandi terkirim';

  @override
  String get authSignInFailed => 'Proses masuk tidak selesai. Coba lagi.';

  @override
  String get authLinkFailed => 'Tidak bisa masuk. Coba lagi.';

  @override
  String get authNotNow => 'Nanti saja';

  @override
  String get authReplaceGuestTitle => 'Pakai akunmu yang sudah ada?';

  @override
  String get authReplaceGuestBody =>
      'Malam-malammu di ponsel ini tetap ada. Mulai sekarang, pengaturan akun itu yang dipakai.';

  @override
  String get authReplaceGuestConfirm => 'Pakai akun yang ada';

  @override
  String get authVerifyEmailTitle => 'Cek email-mu';

  @override
  String get authVerifyEmailBody =>
      'Ketuk tautan yang kami kirim untuk menyelesaikan pembuatan akunmu. Kami lanjut begitu sudah dikonfirmasi.';

  @override
  String get authSentTo => 'Dikirim ke';

  @override
  String get authWaitingForVerification => 'Menunggu konfirmasi…';

  @override
  String get authResendEmail => 'Kirim ulang email';

  @override
  String authResendIn(String seconds) {
    return 'Kirim ulang dalam $seconds dtk';
  }

  @override
  String get authEmailSent => 'Email terkirim';

  @override
  String get authUseAnotherAccount => 'Pakai email lain';

  @override
  String get authChangeEmailTitle => 'Ganti email';

  @override
  String get authChangeEmailBody =>
      'Kami akan mengirim tautan baru. Datamu tetap di akun ini.';

  @override
  String get authNewEmail => 'Email baru';

  @override
  String get authSendLink => 'Kirim tautan';

  @override
  String get authSignOutInstead => 'Keluar saja';

  @override
  String get authVerificationFailed => 'Terjadi kesalahan. Coba lagi.';

  @override
  String get authTooManyEmails =>
      'Tunggu sebentar sebelum mengirim email lagi.';

  @override
  String get authErrorWrongCredentials => 'Email atau kata sandi salah';

  @override
  String get authErrorEmailInUse => 'Email ini sudah terdaftar';

  @override
  String get authErrorWeakPassword => 'Kata sandi terlalu lemah';

  @override
  String get authErrorInvalidEmail => 'Alamat email tidak valid';

  @override
  String get authErrorRecentLogin => 'Masuk lagi untuk melanjutkan';

  @override
  String get authErrorSignIn => 'Tidak bisa masuk. Coba lagi';

  @override
  String get authErrorGeneric => 'Terjadi kesalahan. Coba lagi';

  @override
  String get authSignInWithApple => 'Masuk dengan Apple';

  @override
  String get authEmailHint => 'kamu@contoh.com';

  @override
  String get authPasswordHint => 'Minimal 6 karakter';

  @override
  String get authOrWithEmail => 'atau dengan email';

  @override
  String get backupNotYet => 'Belum dicadangkan';

  @override
  String get backupJustNow => 'Dicadangkan · baru saja';

  @override
  String backupMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Dicadangkan · $minutes mnt lalu',
    );
    return '$_temp0';
  }

  @override
  String backupHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Dicadangkan · $hours j lalu',
    );
    return '$_temp0';
  }

  @override
  String get backupYesterday => 'Dicadangkan · kemarin';

  @override
  String backupDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Dicadangkan · $days hari lalu',
    );
    return '$_temp0';
  }

  @override
  String get backupExport => 'Ekspor malam-malamku';

  @override
  String get backupExportInfo => 'Ringkasan setiap malam, sebagai CSV dan JSON';

  @override
  String get backupDeleteAll => 'Hapus semua malam';

  @override
  String get backupDeleteAllTitle => 'Hapus semua malam?';

  @override
  String get backupDeleteAllMessage =>
      'Setiap malam, klip, dan catatan akan hilang, di ponsel ini dan di server kami. Akun dan pengaturanmu tetap ada.';

  @override
  String get backupDeleteAllFailed =>
      'Tidak bisa menghapus semua malam. Coba lagi.';

  @override
  String get backupExportFailed =>
      'Tidak bisa mengekspor malam-malammu. Coba lagi.';

  @override
  String get backupDeletedAll => 'Semua malam dihapus';

  @override
  String get captureNotificationChannel => 'Malam';

  @override
  String get captureNotificationTitle => 'Melacak malammu';

  @override
  String get captureMicrophoneOff => 'Mikrofon nonaktif.';

  @override
  String get captureMicrophoneOffMessage =>
      'Tanpanya, malam tidak bisa diukur.';

  @override
  String get captureAllowMicrophone => 'Izinkan mikrofon';

  @override
  String get commonCancel => 'Batal';

  @override
  String get commonRetry => 'Coba lagi';

  @override
  String get coreStageAwake => 'Terjaga';

  @override
  String get coreStageRem => 'REM';

  @override
  String get coreStageLight => 'Ringan';

  @override
  String get coreStageDeep => 'Dalam';

  @override
  String coreStageDuration(String stage, String duration) {
    return '$stage $duration';
  }

  @override
  String coreStagesLabel(String summary) {
    return 'Tahap tidur: $summary';
  }

  @override
  String coreStageShare(String stage, String percent, String duration) {
    return '$stage $percent, $duration';
  }

  @override
  String coreSharePercent(int percent) {
    return '$percent%';
  }

  @override
  String corePercent(int percent) {
    return '$percent%';
  }

  @override
  String get coreSoundSnoring => 'Mendengkur';

  @override
  String get coreSoundCough => 'Batuk';

  @override
  String get coreSoundTalking => 'Bicara';

  @override
  String get coreSoundNoise => 'Bising';

  @override
  String coreSoundHeard(String sound) {
    return '$sound, terdengar';
  }

  @override
  String get coreBed => 'Tidur';

  @override
  String get coreWake => 'Bangun';

  @override
  String coreNightTime(String name, String time) {
    return '$name $time';
  }

  @override
  String coreNightTimeNote(String name, String time, String note) {
    return '$name $time, $note';
  }

  @override
  String get coreHoldLabel => 'Tahan untuk mengakhiri malam';

  @override
  String get coreHoldHint => 'Tahan untuk mengakhiri';

  @override
  String get coreHoldDone => 'Selamat pagi';

  @override
  String get coreHoldKeep => 'Terus tahan…';

  @override
  String get coreClipDelete => 'Hapus';

  @override
  String coreClipPlayed(String position, String length) {
    return 'Diputar $position dari $length';
  }

  @override
  String get coreClipPrevious => 'Klip sebelumnya';

  @override
  String get coreClipNext => 'Klip berikutnya';

  @override
  String get corePause => 'Jeda';

  @override
  String get corePlay => 'Putar';

  @override
  String get coreClose => 'Tutup';

  @override
  String get coreBack => 'Kembali';

  @override
  String get coreSettings => 'Pengaturan';

  @override
  String get coreTurnOn => 'Aktifkan';

  @override
  String get corePlacementLabel =>
      'Ponsel di atas kasur dekat bantal, layar menghadap ke bawah';

  @override
  String get coreTabTonight => 'Malam Ini';

  @override
  String get coreTabJournal => 'Jurnal';

  @override
  String get coreTabInsights => 'Wawasan';

  @override
  String get coreTabSounds => 'Suara';

  @override
  String get coreScoreNone => 'Tidak ada skor.';

  @override
  String coreScoreNoneReason(String reason) {
    return 'Tidak ada skor. $reason';
  }

  @override
  String coreScore(int score) {
    return 'Skor $score';
  }

  @override
  String coreScoreWord(int score, String word) {
    return 'Skor $score, $word';
  }

  @override
  String get coreSounds => 'Suara';

  @override
  String get coreSoundsNone => 'Suara: tidak ada';

  @override
  String coreSoundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Suara: $count sepanjang malam',
    );
    return '$_temp0';
  }

  @override
  String get corePlayMusic => 'Putar musik';

  @override
  String get coreMuteMusic => 'Bisukan musik';

  @override
  String coreProgressSteps(int done, int steps) {
    return '$done dari $steps';
  }

  @override
  String get coreMetricNoValue => 'tidak ada nilai';

  @override
  String get coreMetricBetter => 'lebih baik';

  @override
  String get coreMetricWorse => 'lebih buruk';

  @override
  String get coreHours => 'Jam';

  @override
  String get coreMinutes => 'Menit';

  @override
  String get coreHoursUnit => 'j';

  @override
  String get coreMinutesUnit => 'mnt';

  @override
  String get coreAmPm => 'AM atau PM';

  @override
  String get coreMoodAwful => 'Buruk sekali';

  @override
  String get coreMoodPoor => 'Kurang';

  @override
  String get coreMoodOkay => 'Lumayan';

  @override
  String get coreMoodGood => 'Baik';

  @override
  String get coreMoodGreat => 'Hebat';

  @override
  String get coreMoodLabel => 'Bagaimana perasaanmu';

  @override
  String coreTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get coreDeleteNightTitle => 'Hapus malam ini?';

  @override
  String coreDeleteNightMessage(String day, String times) {
    return '$day, $times. Tidak bisa dikembalikan.';
  }

  @override
  String get coreDeleteNight => 'Hapus malam';

  @override
  String get coreKeepIt => 'Simpan';

  @override
  String coreSunsetAt(String time) {
    return 'matahari terbenam $time';
  }

  @override
  String coreSunriseAt(String time) {
    return 'matahari terbit $time';
  }

  @override
  String coreBpm(int bpm) {
    return '$bpm bpm';
  }

  @override
  String get coreSunset => 'Matahari terbenam';

  @override
  String get coreSunrise => 'Matahari terbit';

  @override
  String coreSunsetTime(String time) {
    return 'Terbenam $time';
  }

  @override
  String coreSunriseTime(String time) {
    return 'Terbit $time';
  }

  @override
  String get corePuffIdle => 'Puff, santai';

  @override
  String get corePuffSleepy => 'Puff, mengantuk';

  @override
  String get corePuffAsleep => 'Puff, tidur';

  @override
  String get corePuffWaking => 'Puff, bangun';

  @override
  String get corePuffHappy => 'Puff, senang';

  @override
  String get corePuffConcerned => 'Puff, khawatir';

  @override
  String get corePuffCelebrating => 'Puff, merayakan';

  @override
  String get coreSleepWaveWaves =>
      'Tidur datang bergelombang, kira-kira setiap 90 menit.';

  @override
  String get coreSleepWaveLightDeep => 'Ringan, lalu dalam, lalu ringan lagi.';

  @override
  String get coreSleepWaveHeavy =>
      'Bangun dari tidur dalam itulah yang terasa berat.';

  @override
  String coreSleepWaveWakeUpBy(String time) {
    return 'Kamu bangun paling lambat $time. Malam terus mengalir.';
  }

  @override
  String coreSleepWaveValley(String time) {
    return 'Alarm biasa pukul $time akan jatuh di lembah yang dalam.';
  }

  @override
  String coreSleepWaveWaits(String time) {
    return 'Mulai $time, alarm menunggu saat tidurmu paling ringan.';
  }

  @override
  String get coreSleepWaveEarly =>
      'Sedikit lebih awal, saat tidur ringan: pagi yang lebih baik, bukan tidur yang hilang.';

  @override
  String get coreSleepWaveWhatIf => 'BAGAIMANA JIKA';

  @override
  String coreSleepWavePlain(String time) {
    return 'Alarm biasa pukul $time: pusing';
  }

  @override
  String get coreSleepWavePlainAlarm => 'alarm biasa';

  @override
  String coreSleepWaveWakeBy(String time) {
    return 'Bangun paling lambat $time';
  }

  @override
  String get coreSleepWaveLight => 'ringan';

  @override
  String get coreSleepWaveDeep => 'dalam';

  @override
  String get coreSleepWaveCycle => 'sekitar 90 mnt';

  @override
  String get coreTourPhoneRests =>
      'Ponselmu diletakkan di atas kasur, dekat bantal.';

  @override
  String get coreTourFeelsBreathing =>
      'Ponsel merasakan napasmu yang teratur dan gerakan kecil.';

  @override
  String get coreTourBecomeStages =>
      'Semua itu menjadi tahap tidurmu: ringan, dalam, terjaga.';

  @override
  String get coreTourMicrophone => 'Mikrofon juga mendengar malam.';

  @override
  String get coreTourSoundsKinds =>
      'Dengkuran, batuk, beberapa kata saat tidur.';

  @override
  String get coreTourEachLands =>
      'Masing-masing tercatat di malammu, pada waktunya.';

  @override
  String get coreTourBreathing => 'Napas, gerakan';

  @override
  String get coreTourStages => 'Tahap';

  @override
  String get coreTapToSkip => 'Ketuk untuk melewati';

  @override
  String get coreTourNightTitle => 'Jumat malam';

  @override
  String get coreTourScoreWord => 'Baik';

  @override
  String get coreTourSource => 'Ponsel · tahap diperkirakan';

  @override
  String get coreTourHowWeMeasure => 'Cara kami mengukur';

  @override
  String coreTourInBed(String duration) {
    return '$duration di tempat tidur';
  }

  @override
  String coreClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count klip',
    );
    return '$_temp0';
  }

  @override
  String get coreTourTimeAsleep => 'Waktu tidur';

  @override
  String get coreTourFellAsleepIn => 'Tertidur dalam';

  @override
  String get coreTourEfficiency => 'Efisiensi';

  @override
  String get coreTourWokeUp => 'Terbangun';

  @override
  String coreTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kali',
    );
    return '$_temp0';
  }

  @override
  String get coreSkip => 'Lewati';

  @override
  String get coreAllSounds => 'Semua suara';

  @override
  String get coreOrbCloseLevel => 'Tutup volumenya';

  @override
  String get coreOrbSetLevel => 'Atur volumenya';

  @override
  String coreOrbDownloading(String name) {
    return '$name, mengunduh';
  }

  @override
  String coreOrbInMix(String name) {
    return '$name, di mix-mu';
  }

  @override
  String coreOrbNotInMix(String name) {
    return '$name, tidak di mix-mu';
  }

  @override
  String coreOrbVolume(String name) {
    return 'Volume $name';
  }

  @override
  String get coreHowOften => 'Seberapa sering';

  @override
  String coreHowOftenOf(int n, int count) {
    return 'Seberapa sering, $n dari $count';
  }

  @override
  String get feedbackTitle => 'Bantuan dan masukan';

  @override
  String get feedbackMessage => 'Pesan';

  @override
  String get feedbackMessageHint =>
      'Ceritakan apa yang terjadi atau apa yang kamu inginkan…';

  @override
  String get feedbackEmail => 'Email untuk balasan kami';

  @override
  String get feedbackNote =>
      'Kami menambahkan versi aplikasi, perangkat, dan ID akunmu agar bisa membantu lebih cepat.';

  @override
  String get feedbackSend => 'Kirim';

  @override
  String get feedbackSent => 'Terima kasih! Pesanmu sedang dikirim.';

  @override
  String get feedbackFailed => 'Tidak bisa mengirim pesanmu. Coba lagi.';

  @override
  String get feedbackOffline => 'Tidak ada koneksi internet';

  @override
  String get feedbackEmptyMessage => 'Tulis pesan dulu';

  @override
  String get feedbackBadEmail =>
      'Masukkan email yang valid, atau biarkan kosong';

  @override
  String get feedbackEmailHint => 'kamu@contoh.com';

  @override
  String formatMinutes(int minutes) {
    return '$minutes mnt';
  }

  @override
  String formatHours(int hours) {
    return '$hours j';
  }

  @override
  String formatHoursMinutes(int hours, int minutes) {
    return '$hours j $minutes mnt';
  }

  @override
  String get gateUpdateRequiredTitle => 'Saatnya memperbarui';

  @override
  String get gateUpdateRequiredMessage =>
      'Versi GoodNight ini sudah tidak didukung. Perbarui untuk terus melacak malam-malammu.';

  @override
  String get gateUpdate => 'Perbarui';

  @override
  String get gateMaintenanceTitle => 'Sedang dalam pemeliharaan';

  @override
  String get gateMaintenanceMessage =>
      'Kami sedang melakukan beberapa perbaikan. Coba lagi sebentar lagi.';

  @override
  String get gateTryAgain => 'Coba lagi';

  @override
  String get gateChecking => 'Memeriksa';

  @override
  String get gateUpdateAvailableTitle => 'Versi baru sudah siap';

  @override
  String get gateUpdateAvailableMessage =>
      'Perbarui GoodNight untuk perbaikan dan peningkatan terbaru.';

  @override
  String get gateLater => 'Nanti';

  @override
  String get hapticsNotSaved => 'Tidak bisa menyimpan Haptik.';

  @override
  String get hapticsTitle => 'Haptik';

  @override
  String get hapticsSubtitle => 'Getaran kecil di saat penting';

  @override
  String healthNotReached(String source) {
    return 'Tidak bisa terhubung ke $source.';
  }

  @override
  String get healthRowSubtitle => 'Malam dari jam tanganmu';

  @override
  String get healthNotInstalled => 'Tidak terpasang';

  @override
  String get healthOff => 'Nonaktif';

  @override
  String get healthNoData => 'Belum ada data';

  @override
  String get healthReading => 'Membaca';

  @override
  String get healthOpenHealthApp => 'Buka app Kesehatan';

  @override
  String get healthOpenHealthConnect => 'Buka Health Connect';

  @override
  String get healthReadsSleep => 'Tidur dan tahapnya';

  @override
  String get healthReadsHeart => 'Detak jantung dan HRV';

  @override
  String get healthReadsBreathing => 'Laju napas dan oksigen darah';

  @override
  String get healthReadsTemperature => 'Suhu pergelangan tangan';

  @override
  String get healthReadsActivity => 'Langkah dan latihan';

  @override
  String get healthOnlyReadsHealth =>
      'GoodNight hanya membaca. Tidak pernah menulis ke Kesehatan.';

  @override
  String get healthOnlyReadsHealthConnect =>
      'GoodNight hanya membaca. Tidak pernah menulis ke Health Connect.';

  @override
  String get healthConnectNotInstalled =>
      'Health Connect belum ada di ponsel ini.';

  @override
  String get healthGetHealthConnect => 'Dapatkan Health Connect';

  @override
  String get healthNothingFromHealth => 'Belum ada yang masuk dari Kesehatan.';

  @override
  String get healthNothingFromHealthConnect =>
      'Belum ada yang masuk dari Health Connect.';

  @override
  String get healthNoDataIos =>
      'iOS tidak memberi tahu aplikasi apa yang kamu izinkan. Jika kamu mengizinkan tidur, malam berikutnya dari jam tanganmu akan muncul di sini pagi hari. Jika tidak ada yang masuk, aktifkan GoodNight di app Kesehatan.';

  @override
  String get healthNoDataAndroid =>
      'Jika aplikasi jam tanganmu menulis tidur ke Health Connect, malam berikutnya akan muncul di sini pagi hari.';

  @override
  String get healthOffMessage =>
      'Malam dari jam tanganmu masuk setiap pagi dengan tahapnya, beserta:';

  @override
  String healthConnect(String source) {
    return 'Hubungkan $source';
  }

  @override
  String get healthIosAsksNext => 'iOS akan bertanya berikutnya.';

  @override
  String get healthHealthConnectAsksNext =>
      'Health Connect akan bertanya berikutnya.';

  @override
  String healthLastNight(String source) {
    return 'Semalam dari $source.';
  }

  @override
  String healthLastNightReadAt(String source, String time) {
    return 'Semalam dari $source, dibaca pukul $time.';
  }

  @override
  String get insightsTitle => 'Wawasan';

  @override
  String get insightsFailedTitle => 'Tidak bisa membuka malam-malammu';

  @override
  String get insightsFailedMessage => 'Terjadi kesalahan di ponsel ini.';

  @override
  String get insightsTryAgain => 'Coba lagi';

  @override
  String get insightsWeek => 'Minggu';

  @override
  String get insightsMonth => 'Bulan';

  @override
  String get insightsPreviousWeek => 'Minggu sebelumnya';

  @override
  String get insightsPreviousMonth => 'Bulan sebelumnya';

  @override
  String get insightsNextWeek => 'Minggu berikutnya';

  @override
  String get insightsNextMonth => 'Bulan berikutnya';

  @override
  String insightsPeriodSameMonth(int firstDay, String last) {
    return '$firstDay – $last';
  }

  @override
  String insightsPeriod(String first, String last) {
    return '$first – $last';
  }

  @override
  String insightsPeriodAcrossYears(
    String first,
    int firstYear,
    String last,
    int lastYear,
  ) {
    return '$first $firstYear – $last $lastYear';
  }

  @override
  String insightsNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count malam',
    );
    return '$_temp0';
  }

  @override
  String insightsPeriodNightsAgainst(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count malam',
    );
    return '$_temp0 · dibanding $period';
  }

  @override
  String insightsNightsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tiga malam lagi',
      two: 'Dua malam lagi',
      one: 'Satu malam lagi',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Baru $count malam minggu ini',
      zero: 'Belum ada malam minggu ini',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Baru $count malam bulan ini',
      zero: 'Belum ada malam bulan ini',
    );
    return '$_temp0';
  }

  @override
  String get insightsFirstWeekMessage =>
      'Minggu pertamamu muncul di sini setelah tiga malam.';

  @override
  String get insightsFirstMonthMessage =>
      'Bulan pertamamu muncul di sini setelah tiga malam.';

  @override
  String get insightsWeekNeedsNights =>
      'Satu minggu perlu tiga malam sebelum muncul.';

  @override
  String get insightsMonthNeedsNights =>
      'Satu bulan perlu tiga malam sebelum muncul.';

  @override
  String get insightsScore => 'Skor';

  @override
  String get insightsAverage => 'rata-rata';

  @override
  String get insightsTimeAsleep => 'Waktu tidur';

  @override
  String get insightsScoreSemantic => 'Skor per malam';

  @override
  String insightsScoreSemanticAverage(int average) {
    return 'Skor per malam, rata-rata $average';
  }

  @override
  String get insightsTimeAsleepSemantic =>
      'Waktu tidur per malam dibanding targetmu';

  @override
  String get insightsScoreSameWeek => 'Sama dengan minggu sebelumnya';

  @override
  String get insightsScoreSameMonth => 'Sama dengan bulan sebelumnya';

  @override
  String insightsScoreChangeWeek(String change) {
    return '$change dibanding minggu sebelumnya';
  }

  @override
  String insightsScoreChangeMonth(String change) {
    return '$change dibanding bulan sebelumnya';
  }

  @override
  String get insightsGoalExact => 'tepat sesuai targetmu';

  @override
  String insightsGoalUnder(String distance, String goal) {
    return '$distance di bawah targetmu $goal';
  }

  @override
  String insightsGoalOver(String distance, String goal) {
    return '$distance di atas targetmu $goal';
  }

  @override
  String insightsGoalReached(int reached, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count malam',
    );
    return '$reached dari $_temp0 mencapai targetmu.';
  }

  @override
  String get insightsBedAndWake => 'Tidur dan bangun';

  @override
  String insightsTargets(String bed, String wake) {
    return 'target $bed – $wake';
  }

  @override
  String insightsClockRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get insightsOnAverage => 'rata-rata';

  @override
  String insightsBedWakeSemantic(String bed, String wake) {
    return 'Waktu tidur dan bangun per malam, rata-rata $bed sampai $wake';
  }

  @override
  String get insightsSunTitle => 'Tidur, bangun, dan matahari';

  @override
  String insightsDaylightLength(String length) {
    return 'Siang $length';
  }

  @override
  String insightsSunSemantic(String sunset, String sunrise) {
    return 'Waktu tidur dan bangun per malam dibanding siang hari, matahari terbenam $sunset, matahari terbit $sunrise';
  }

  @override
  String get insightsAsleep => 'Tidur';

  @override
  String get insightsDaylight => 'Siang hari';

  @override
  String get insightsWakeAroundSunrise =>
      'Kamu bangun sekitar matahari terbit.';

  @override
  String insightsWakeBeforeSunrise(String duration) {
    return 'Kamu bangun sekitar $duration sebelum matahari terbit.';
  }

  @override
  String insightsWakeAfterSunrise(String duration) {
    return 'Kamu bangun sekitar $duration setelah matahari terbit.';
  }

  @override
  String insightsDaysAsLong(String day) {
    return 'Siang hari sama panjangnya dengan pada $day.';
  }

  @override
  String insightsDaysShorter(String duration, String day) {
    return 'Siang hari $duration lebih pendek daripada $day.';
  }

  @override
  String insightsDaysLonger(String duration, String day) {
    return 'Siang hari $duration lebih panjang daripada $day.';
  }

  @override
  String insightsDayInYear(String day, int year) {
    return '$day $year';
  }

  @override
  String get insightsRegularity => 'Keteraturan';

  @override
  String get insightsBedSpread => 'Sebaran waktu tidur';

  @override
  String get insightsWakeSpread => 'Sebaran waktu bangun';

  @override
  String insightsSpreadValue(String duration) {
    return '± $duration';
  }

  @override
  String get insightsSpreadSame => 'Sama stabilnya seperti sebelumnya';

  @override
  String insightsSpreadSteadier(String duration) {
    return '$duration lebih stabil';
  }

  @override
  String insightsSpreadLessSteady(String duration) {
    return '$duration kurang stabil';
  }

  @override
  String get insightsSpreadNote =>
      'Seberapa jauh satu malam menyimpang dari waktu rata-ratamu, pada malam biasa.';

  @override
  String get insightsStages => 'Tahap';

  @override
  String insightsStagesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count malam',
    );
    return '$_temp0 · malam rata-rata';
  }

  @override
  String get insightsSleepDebt => 'Utang tidur';

  @override
  String get insightsDebtLastDays => '14 hari terakhir';

  @override
  String get insightsDebtOverLastDays => 'selama 14 hari terakhir';

  @override
  String get insightsDebtOverTheseDays => 'selama 14 hari ini';

  @override
  String insightsDebtSemanticLastDays(String debt) {
    return 'Utang tidur selama 14 hari terakhir: $debt';
  }

  @override
  String insightsDebtSemanticPeriod(String period, String debt) {
    return 'Utang tidur selama $period: $debt';
  }

  @override
  String insightsDebtNote(String goal) {
    return 'Setiap malam di bawah $goal menambahnya; setiap malam di atasnya membayar sebagian.';
  }

  @override
  String get insightsFactors => 'Faktor';

  @override
  String get insightsLast90Days => '90 hari terakhir';

  @override
  String get insightsFactorsWaiting =>
      'Faktor muncul setelah ada 5 malam dengannya dan 5 tanpanya, dalam 90 hari terakhir.';

  @override
  String get insightsFactorsIntro =>
      'Malam-malammu dengan tiap faktor, dibanding malam tanpanya. Bukan penyebab, hanya apa yang terjadi.';

  @override
  String get insightsFactorBarsScore =>
      'Batang: skor pada malam itu, dibanding malam tanpanya. Ketuk satu untuk membacanya.';

  @override
  String get insightsFactorBarsTimeAsleep =>
      'Batang: menit tidur pada malam itu, dibanding malam tanpanya. Ketuk satu untuk membacanya.';

  @override
  String get insightsFactorActiveDay => 'Hari aktif';

  @override
  String get insightsFactorWorkout => 'Latihan';

  @override
  String get insightsFactorLateWorkout => 'Latihan larut';

  @override
  String get insightsTagCaffeineLate => 'Kafein larut';

  @override
  String get insightsTagAlcohol => 'Alkohol';

  @override
  String get insightsTagLateMeal => 'Makan larut';

  @override
  String get insightsTagExercise => 'Olahraga';

  @override
  String get insightsTagStress => 'Stres';

  @override
  String get insightsTagScreenInBed => 'Layar di kasur';

  @override
  String get insightsTagNap => 'Tidur siang';

  @override
  String get insightsTagUnwell => 'Tidak enak badan';

  @override
  String get insightsTagInSentenceCaffeineLate => 'kafein larut';

  @override
  String get insightsTagInSentenceAlcohol => 'alkohol';

  @override
  String get insightsTagInSentenceLateMeal => 'makan larut';

  @override
  String get insightsTagInSentenceExercise => 'olahraga';

  @override
  String get insightsTagInSentenceStress => 'stres';

  @override
  String get insightsTagInSentenceScreenInBed => 'layar di kasur';

  @override
  String get insightsTagInSentenceNap => 'tidur siang';

  @override
  String get insightsTagInSentenceUnwell => 'tidak enak badan';

  @override
  String get insightsNightsWithCaffeineLate => 'dengan kafein larut';

  @override
  String get insightsNightsWithAlcohol => 'dengan alkohol';

  @override
  String get insightsNightsWithLateMeal => 'dengan makan larut';

  @override
  String get insightsNightsWithExercise => 'dengan olahraga';

  @override
  String get insightsNightsWithStress => 'dengan stres';

  @override
  String get insightsNightsWithScreenInBed => 'dengan layar di kasur';

  @override
  String get insightsNightsAfterNap => 'setelah tidur siang';

  @override
  String get insightsNightsWhenUnwell => 'saat kamu tidak enak badan';

  @override
  String get insightsNightsAfterActiveDay => 'setelah hari yang aktif';

  @override
  String get insightsNightsAfterWorkout => 'setelah latihan';

  @override
  String get insightsNightsAfterLateWorkout => 'setelah latihan larut';

  @override
  String insightsFactorSentence(
    int count,
    String nights,
    String score,
    int points,
    String slept,
    String duration,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count malam',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'skormu $points lebih rendah',
      'higher': 'skormu $points lebih tinggi',
      'other': 'skormu sama',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'kamu tidur $duration lebih sedikit',
      'more': 'kamu tidur $duration lebih lama',
      'other': 'kamu tidur sama lamanya',
    });
    return 'Pada $_temp0 $nights, $_temp1 dan $_temp2.';
  }

  @override
  String insightsFactorSentenceFromSource(
    int count,
    String nights,
    String score,
    int points,
    String slept,
    String duration,
    String source,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count malam',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'skormu $points lebih rendah',
      'higher': 'skormu $points lebih tinggi',
      'other': 'skormu sama',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'kamu tidur $duration lebih sedikit',
      'more': 'kamu tidur $duration lebih lama',
      'other': 'kamu tidur sama lamanya',
    });
    return 'Dari $source. Pada $_temp0 $nights, $_temp1 dan $_temp2.';
  }

  @override
  String insightsFactorProgressWith(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total malam',
    );
    return '$count dari $_temp0 dengan';
  }

  @override
  String insightsFactorProgressWithout(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total malam',
    );
    return '$count dari $_temp0 tanpa';
  }

  @override
  String insightsGatheringOne(String first) {
    return '$first masih mengumpulkan malam.';
  }

  @override
  String insightsGatheringTwo(String first, String second) {
    return '$first dan $second masih mengumpulkan malam.';
  }

  @override
  String insightsGatheringMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tag lain',
    );
    return '$first, $second, dan $_temp0 masih mengumpulkan malam.';
  }

  @override
  String get journalTitle => 'Jurnal';

  @override
  String get journalAddNight => 'Tambah malam';

  @override
  String get journalDeleteFailed => 'Tidak bisa menghapus malam. Coba lagi.';

  @override
  String get journalLoadFailedTitle => 'Tidak bisa membuka malam-malammu';

  @override
  String get journalLoadFailedMessage => 'Terjadi kesalahan di ponsel ini.';

  @override
  String get journalTryAgain => 'Coba lagi';

  @override
  String get journalEmptyTitle => 'Belum ada malam';

  @override
  String get journalEmptyMessage =>
      'Malam-malammu akan terkumpul di sini, satu setiap pagi.';

  @override
  String journalMonthAverages(int score, String duration) {
    return 'Rata-rata $score · $duration';
  }

  @override
  String get journalDelete => 'Hapus';

  @override
  String get journalManual => 'Manual';

  @override
  String get journalEditNight => 'Edit malam';

  @override
  String get journalAddNightMessage =>
      'Waktu tidur dan bangun memberi skor parsial.';

  @override
  String get journalEditNightMessage => 'Ditambahkan olehmu · skor parsial';

  @override
  String get journalSave => 'Simpan';

  @override
  String get journalDeleteNight => 'Hapus malam';

  @override
  String get journalWakeNotAfterBed => 'Waktu bangun harus setelah waktu tidur';

  @override
  String journalTooLong(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Satu malam paling lama $hours jam',
    );
    return '$_temp0';
  }

  @override
  String get journalInFuture => 'Malam ini belum berakhir';

  @override
  String get journalWokeUpOn => 'Bangun pada';

  @override
  String journalDayTaken(String day) {
    return 'Kamu sudah punya malam pada $day';
  }

  @override
  String get journalOpenIt => 'Buka';

  @override
  String get journalBedTime => 'Waktu tidur';

  @override
  String get journalWakeTime => 'Waktu bangun';

  @override
  String journalInBed(String duration) {
    return '$duration di tempat tidur';
  }

  @override
  String get journalSaveFailed => 'Tidak bisa menyimpan malam. Coba lagi.';

  @override
  String get journalWokeUpOnMessage => 'Malam dihitung untuk hari kamu bangun.';

  @override
  String get journalDone => 'Selesai';

  @override
  String get journalToday => 'Hari ini';

  @override
  String get journalYesterday => 'Kemarin';

  @override
  String get languageTitle => 'Bahasa';

  @override
  String get languagePhone => 'Bahasa ponsel';

  @override
  String languagePhoneNow(String language) {
    return 'Bahasa ponsel ($language)';
  }

  @override
  String get languageSaveFailed => 'Tidak bisa menyimpan bahasa.';

  @override
  String get nightTagCaffeineLate => 'Kafein larut';

  @override
  String get nightTagAlcohol => 'Alkohol';

  @override
  String get nightTagLateMeal => 'Makan larut';

  @override
  String get nightTagExercise => 'Olahraga';

  @override
  String get nightTagStress => 'Stres';

  @override
  String get nightTagScreenInBed => 'Layar di kasur';

  @override
  String get nightTagNap => 'Tidur siang';

  @override
  String get nightTagUnwell => 'Tidak enak badan';

  @override
  String get nightTargetsReadFailed => 'Tidak bisa membaca target tidurmu.';

  @override
  String get nightTargetsSaveFailed => 'Tidak bisa menyimpan target tidurmu.';

  @override
  String get nightSettingsSection => 'Tidur';

  @override
  String get nightSleepGoal => 'Target tidur';

  @override
  String get nightWakeUpBy => 'Bangun paling lambat';

  @override
  String nightWakeOutOfRange(String earliest, String latest) {
    return 'Waktu bangun harus antara $earliest dan $latest.';
  }

  @override
  String nightGoalTooLong(String longest) {
    return 'Target tidur paling lama $longest.';
  }

  @override
  String get nightBed => 'Waktu tidur';

  @override
  String get nightBedSubtitle => 'Dari target dan jendela pintarmu';

  @override
  String get nightSave => 'Simpan';

  @override
  String nightActivityWakeUpBy(String time) {
    return 'Bangun paling lambat $time';
  }

  @override
  String nightActivitySmartFrom(String time) {
    return 'Pintar mulai $time';
  }

  @override
  String get nightActivitySnoozed => 'Ditunda';

  @override
  String nightActivityRingsAgainAt(String time) {
    return 'Berbunyi lagi pukul $time';
  }

  @override
  String get nightActivityGoodMorning => 'Selamat pagi';

  @override
  String nightActivityWakeUpByRangAt(String wake, String rang) {
    return 'Bangun paling lambat $wake · berbunyi pukul $rang';
  }

  @override
  String get nightActivityTapToEnd => 'Ketuk untuk mengakhiri malammu';

  @override
  String nightActivitySnooze(String duration) {
    return 'Tunda $duration';
  }

  @override
  String get nightActivityStop => 'Hentikan';

  @override
  String get onboardingContinue => 'Lanjutkan';

  @override
  String get onboardingNotNow => 'Nanti saja';

  @override
  String get onboardingTryAgain => 'Coba lagi';

  @override
  String get onboardingSave => 'Simpan';

  @override
  String get onboardingBack => 'Kembali';

  @override
  String get onboardingHaveAccount => 'Aku sudah punya akun';

  @override
  String onboardingSystemAsksNext(String system) {
    return '$system akan bertanya berikutnya.';
  }

  @override
  String get onboardingStoreAppleHealth => 'Apple Health';

  @override
  String get onboardingStoreHealthApp => 'Kesehatan';

  @override
  String get onboardingStoreHealthConnect => 'Health Connect';

  @override
  String get onboardingFinishSignInFailed =>
      'Tidak bisa menyelesaikan proses masuk.';

  @override
  String get onboardingWelcomeTitle => 'Tidur, diukur dengan lembut';

  @override
  String get onboardingWelcomeBody =>
      'Puff akan mempelajari malam-malammu bersamamu. Beberapa pertanyaan, lalu kamu mulai malam ini.';

  @override
  String get onboardingWelcomeStart => 'Mulai';

  @override
  String get onboardingReasonsTitle => 'Apa yang membawamu ke sini?';

  @override
  String get onboardingReasonsSubtitle =>
      'Pilih semua yang sesuai. Rencanamu dibentuk dari situ.';

  @override
  String get onboardingReasonFallingAsleep => 'Sulit tertidur';

  @override
  String get onboardingReasonSleepingThrough => 'Tidur nyenyak sepanjang malam';

  @override
  String get onboardingReasonWakingRested => 'Bangun dengan segar';

  @override
  String get onboardingReasonUnderstandingSleep => 'Memahami tidurku';

  @override
  String get onboardingReasonSnoring => 'Mendengkur';

  @override
  String get onboardingFactorsTitle => 'Apa yang memengaruhi tidurmu?';

  @override
  String get onboardingFactorsSubtitle =>
      'Pilih yang sesuai. Tips untukmu dan apa yang didengarkan Puff berawal dari sini.';

  @override
  String get onboardingFactorStress => 'Stres';

  @override
  String get onboardingFactorSnoring => 'Mendengkur';

  @override
  String get onboardingFactorLateScreens => 'Layar larut malam';

  @override
  String get onboardingFactorIrregularSchedule => 'Jadwal tidak teratur';

  @override
  String get onboardingFactorRacingThoughts => 'Pikiran berpacu';

  @override
  String get onboardingFactorTemperature => 'Suhu';

  @override
  String get onboardingFactorPartner => 'Pasangan';

  @override
  String get onboardingFactorChildren => 'Anak';

  @override
  String get onboardingFactorPet => 'Hewan peliharaan';

  @override
  String get onboardingFactorNoise => 'Bising';

  @override
  String get onboardingFactorBathroomBreaks => 'Ke kamar mandi';

  @override
  String get onboardingFactorCaffeine => 'Kafein';

  @override
  String get onboardingFactorAlcohol => 'Alkohol';

  @override
  String get onboardingSexTitle => 'Apa jenis kelaminmu?';

  @override
  String get onboardingSexSubtitle =>
      'Tidur berubah dengan cara berbeda sepanjang hidup. Ini hanya menyesuaikan wawasanmu.';

  @override
  String get onboardingSexFemale => 'Perempuan';

  @override
  String get onboardingSexMale => 'Laki-laki';

  @override
  String get onboardingSexNotSaid => 'Memilih tidak menjawab';

  @override
  String get onboardingAgeTitle => 'Berapa usiamu?';

  @override
  String get onboardingAgeSubtitle => 'Kebutuhan tidur berubah seiring usia.';

  @override
  String onboardingAgeUnit(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: 'tahun',
    );
    return '$_temp0';
  }

  @override
  String get onboardingAgeNotSaid => 'Memilih tidak menjawab';

  @override
  String get onboardingConsentTitle => 'Data tidurmu';

  @override
  String get onboardingConsentProcessTitle => 'Yang kami proses';

  @override
  String onboardingConsentProcessBody(String store) {
    return 'Cara kamu bergerak dan suara di kamarmu pada malam hari, jawabanmu, dan, jika kamu izinkan, $store.';
  }

  @override
  String get onboardingConsentWhereTitle => 'Ke mana datanya';

  @override
  String get onboardingConsentWhereBody =>
      'Setiap malam dicadangkan ke akunmu dan membantu melatih model tidur GoodNight. Pelatihan juga menerima rekaman pendek suara malam itu, meski kamu menonaktifkan “Simpan klip”, dan catatan teknis, seperti kapan aplikasi terbuka atau memutar suara, gangguan seperti panggilan, dan volume ponselmu.';

  @override
  String get onboardingConsentAnalyticsTitle =>
      'Analitik penggunaan dan laporan error aktif';

  @override
  String onboardingConsentAnalyticsBody(String store) {
    return 'Terhubung ke ID acak, bukan namamu. Dengan setuju, hasil malam yang diukur ponselmu dan asal setiap malam juga ikut, tapi tidak pernah nilai dari $store atau rekaman. Kamu bisa mematikannya di Pengaturan.';
  }

  @override
  String get onboardingConsentAgree => 'Setuju dan lanjutkan';

  @override
  String get onboardingConsentPolicy => 'Baca kebijakan privasi';

  @override
  String get onboardingConsentReadOn => 'Lanjut membaca';

  @override
  String get onboardingConsentNotReady =>
      'Belum siap? Jawabanmu tetap di ponsel ini sampai kamu setuju.';

  @override
  String get onboardingConsentFailed =>
      'Tidak bisa menyimpan persetujuanmu. Coba lagi.';

  @override
  String get onboardingHealthPastTitle => 'Malam-malammu sebelumnya';

  @override
  String onboardingHealthPastBody(String store) {
    return 'GoodNight membaca malam yang sudah ada di $store, jadi rencanamu dimulai dari situ.';
  }

  @override
  String get onboardingHealthStagesTitle => 'Tahap dari jam tanganmu';

  @override
  String get onboardingHealthStagesBodyApple =>
      'Pakai Apple Watch saat tidur, maka tahap dan detak jantungnya ikut masuk.';

  @override
  String get onboardingHealthStagesBodyAndroid =>
      'Pakai jam tangan atau gelang saat tidur, maka tahap dan detak jantungnya ikut masuk.';

  @override
  String get onboardingHealthReadOnlyTitle => 'Hanya membaca';

  @override
  String get onboardingHealthReadOnlyBody =>
      'Tidak punya jam tangan? GoodNight tetap berfungsi.';

  @override
  String onboardingHealthAllow(String store) {
    return 'Izinkan $store';
  }

  @override
  String get onboardingSleepSoFarTitle => 'Tidurmu sejauh ini';

  @override
  String onboardingSleepSoFarSubtitle(String store) {
    return 'Dari $store. Ketuk waktu untuk mengubahnya.';
  }

  @override
  String get onboardingSleepSoFarConfirm => 'Sudah benar';

  @override
  String get onboardingUsualSleepTitle => 'Kapan biasanya kamu tidur?';

  @override
  String get onboardingUsualSleepSubtitle =>
      'Kamu bisa mengubahnya kapan saja.';

  @override
  String onboardingNoHistory(String store) {
    return 'Belum ada riwayat tidur dari $store, jadi mulai dari waktu biasamu.';
  }

  @override
  String get onboardingBedTime => 'Waktu tidur';

  @override
  String get onboardingWakeTime => 'Waktu bangun';

  @override
  String onboardingGoalLine(String goal) {
    return 'Tidur $goal · targetmu';
  }

  @override
  String get onboardingGoalNote => 'Kamu bisa mengubahnya di Pengaturan.';

  @override
  String onboardingHealthNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count malam terakhirmu',
      one: 'Malam terakhirmu',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSource(String store, String source) {
    return '$store · $source';
  }

  @override
  String get onboardingInBedOnAverage => 'di tempat tidur rata-rata';

  @override
  String get onboardingUsualBedTime => 'Waktu tidur biasa';

  @override
  String get onboardingUsualWakeTime => 'Waktu bangun biasa';

  @override
  String onboardingChartNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count malam terakhir',
      one: 'Semalam',
    );
    return '$_temp0';
  }

  @override
  String onboardingChartSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Waktu tidur dan bangun $count malam terakhir',
      one: 'Waktu tidur dan bangun malam terakhir',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSays(String time) {
    return 'Kesehatan mencatat $time. Pilih yang terasa benar.';
  }

  @override
  String onboardingTimeSemantics(String label, String time) {
    return '$label, $time';
  }

  @override
  String get onboardingWatchTitle =>
      'Apakah kamu memakai jam tangan saat tidur?';

  @override
  String onboardingWatchSubtitle(String store) {
    return 'GoodNight membacanya dari $store.';
  }

  @override
  String get onboardingWatchPhoneOnly => 'Tidak, hanya ponsel';

  @override
  String get onboardingWatchApple => 'Apple Watch';

  @override
  String get onboardingWatchOther => 'Jam tangan atau gelang lain';

  @override
  String get onboardingWatchAny => 'Jam tangan atau gelang';

  @override
  String get onboardingWatchNote =>
      'Dengan jam tangan, tahap berasal darinya dan suara dari ponsel.';

  @override
  String get onboardingTourMorningTitle =>
      'Setiap pagi, tayangan ulang singkat';

  @override
  String get onboardingTourMorningBody =>
      'Malammu diputar ulang dalam beberapa detik, lalu laporannya tersusun.';

  @override
  String get onboardingListeningFailed => 'Tidak bisa mendengarkan kamarmu.';

  @override
  String get onboardingListeningTitle => 'Ayo dengarkan kamarmu';

  @override
  String get onboardingListeningTryIt =>
      'Coba sekarang: ucapkan sesuatu, atau bertepuk tangan. Lihat levelnya naik.';

  @override
  String get onboardingListeningAllow => 'Izinkan mikrofon';

  @override
  String get onboardingListeningRefusedTitle =>
      'Puff tidak bisa mendengar kamarmu';

  @override
  String get onboardingListeningRefusedBody =>
      'Tanpa mikrofon, ponsel tidak bisa mendengar malam-malammu. Kamu bisa mengizinkannya nanti di Pengaturan.';

  @override
  String get onboardingListeningPrompt => 'Batuk, bicara, atau buat suara.';

  @override
  String get onboardingRoomLevelUnknown => 'Level kamar tidak diketahui';

  @override
  String onboardingRoomLevel(int level) {
    String _temp0 = intl.Intl.pluralLogic(
      level,
      locale: localeName,
      other: 'Level kamar $level desibel',
    );
    return '$_temp0';
  }

  @override
  String get onboardingLevelUnknown => '– dB';

  @override
  String onboardingLevel(int level) {
    return '$level dB';
  }

  @override
  String get onboardingOpenSettings => 'Buka Pengaturan';

  @override
  String onboardingRoomRests(int level) {
    return 'Kamarmu tenang di $level dB';
  }

  @override
  String get onboardingRoomRestsNote =>
      'Di malam hari, Puff mencatat apa yang melebihinya.';

  @override
  String get onboardingAlarmSaveFailed => 'Tidak bisa menyimpan alarmmu.';

  @override
  String get onboardingWakeUpBy => 'Bangun paling lambat';

  @override
  String onboardingWakeUpBySemantics(String time) {
    return 'Bangun paling lambat $time';
  }

  @override
  String get onboardingWindowOff => 'Nonaktif';

  @override
  String onboardingAlarmAtWake(String wake) {
    return 'Pukul $wake, bahkan saat tidur dalam.';
  }

  @override
  String onboardingAlarmBetween(String from, String wake) {
    return 'Antara $from dan $wake, saat tidurmu paling ringan.';
  }

  @override
  String onboardingBedStays(String bed, String goal) {
    return 'Waktu tidur tetap $bed untuk $goal-mu.';
  }

  @override
  String onboardingBedMoves(String bed, String goal) {
    return 'Waktu tidur bergeser ke $bed, agar kamu tetap mendapat $goal.';
  }

  @override
  String onboardingNeverAfter(String wake) {
    return 'Tidak pernah setelah $wake.';
  }

  @override
  String get onboardingSetAlarm => 'Pasang alarm';

  @override
  String get onboardingWakeSheetMessage =>
      'Bangun pintar bisa berbunyi lebih awal, tidak pernah lebih lambat.';

  @override
  String onboardingWakeOutOfRange(String earliest, String latest) {
    return 'Waktu bangun harus antara $earliest dan $latest.';
  }

  @override
  String onboardingBedOutOfRange(String earliest, String latest) {
    return 'Waktu tidur harus antara $earliest dan $latest.';
  }

  @override
  String get onboardingFirstMixTitle => 'Inilah yang sedang diputar.';

  @override
  String get onboardingFirstMixBody =>
      'Jadikan milikmu: seret suara masuk atau keluar, ketuk untuk mengatur volumenya. Kamu langsung mendengarnya, dan tersimpan sebagai mix pertamamu.';

  @override
  String get onboardingNudgeOff => 'Pengingat tidur nonaktif';

  @override
  String get onboardingNudgeTitle => 'Pengingat sebelum tidur';

  @override
  String onboardingNudgeNoteTitle(String time) {
    return 'Catatan tenang pukul $time';
  }

  @override
  String onboardingNudgeLeadHalfHour(String bed) {
    return 'Setengah jam sebelum waktu tidurmu pukul $bed.';
  }

  @override
  String onboardingNudgeLeadHour(String bed) {
    return 'Satu jam sebelum waktu tidurmu pukul $bed.';
  }

  @override
  String onboardingNudgeLeadMinutes(int minutes, String bed) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes menit sebelum waktu tidurmu pukul $bed.',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNudgeOnlyTitle => 'Hanya yang ini';

  @override
  String get onboardingNudgeOnlyBody =>
      'Tanpa berita dan tanpa promo. Hanya pengingat yang kamu atur.';

  @override
  String get onboardingNudgeChangeTitle => 'Kamu yang atur';

  @override
  String get onboardingNudgeChangeBody =>
      'Pindahkan atau matikan kapan saja di Pengaturan.';

  @override
  String get onboardingNudgeAllow => 'Izinkan notifikasi';

  @override
  String get onboardingNudgeDeclined =>
      'Tanpa pengingat untuk sekarang. Aktifkan kapan saja di Pengaturan › Notifikasi.';

  @override
  String get onboardingNudgeOffTitle => 'Notifikasi nonaktif';

  @override
  String onboardingNudgeOffBody(String system, String time) {
    return 'Kamu mematikannya saat mengatur alarm. Aktifkan di Pengaturan $system dan pengingat datang pukul $time.';
  }

  @override
  String get onboardingNudgeTurnOn => 'Aktifkan';

  @override
  String get onboardingLocationRealTitle => 'Langit yang nyata';

  @override
  String get onboardingLocationRealBody =>
      'Pemandangan malam ini meredup dengan matahari terbenammu dan bangun dengan matahari terbitmu.';

  @override
  String get onboardingLocationMorningTitle => 'Cahaya pagi';

  @override
  String get onboardingLocationMorningBody =>
      'Setiap pagi memberi tahu kapan matahari terbit, agar kamu bisa menangkap cahaya siang lebih awal.';

  @override
  String get onboardingLocationSeasonsTitle => 'Musimmu';

  @override
  String get onboardingLocationSeasonsBody =>
      'Wawasan menampilkan panjang harimu di samping tidurmu.';

  @override
  String get onboardingLocationFromZone => 'Dari zona waktumu';

  @override
  String get onboardingLocationTitle => 'Langitmu sendiri';

  @override
  String get onboardingLocationAllow => 'Izinkan lokasi';

  @override
  String onboardingLocationPrivacy(String system) {
    return 'Hanya perkiraan lokasimu, dan tetap di ponsel ini. $system akan bertanya berikutnya.';
  }

  @override
  String get onboardingLocationRefused =>
      'Tidak apa-apa. Pengaturan › Waktu matahari bisa memakai lokasimu nanti.';

  @override
  String onboardingLocationRefusedCity(String city) {
    return 'Tidak apa-apa. Matahari terbit dan terbenam akan diambil dari zona waktumu, $city. Pengaturan › Waktu matahari bisa memakai lokasimu nanti.';
  }

  @override
  String onboardingLocationSkyLabel(String month, String dayLength) {
    return '$month · $dayLength';
  }

  @override
  String get onboardingBuildingTitle => 'Menyusun rencanamu';

  @override
  String get onboardingBuildingBody =>
      'Dari jawabanmu, selangkah demi selangkah.';

  @override
  String get onboardingSeeMyPlan => 'Lihat rencanaku';

  @override
  String onboardingPlanTargets(String wake, String goal) {
    return 'Bangun $wake, tidur $goal';
  }

  @override
  String onboardingPlanTargetsResult(String bed, String lightsOut) {
    return 'tidur pukul $bed, lampu mati paling lambat $lightsOut';
  }

  @override
  String onboardingPlanConcernsTwo(String first, String second) {
    return '$first, $second';
  }

  @override
  String onboardingPlanConcernsThree(
    String first,
    String second,
    String third,
  ) {
    return '$first, $second, $third';
  }

  @override
  String onboardingPlanConcernsMore(
    String first,
    String second,
    String third,
    int count,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lainnya',
    );
    return '$first, $second, $third, dan $_temp0';
  }

  @override
  String onboardingPlanConcernsResult(int count, String countWord) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'laporanmu memantau $countWord hal itu',
      two: 'laporanmu memantau keduanya',
      one: 'laporanmu memantaunya',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanCountWord(String count) {
    String _temp0 = intl.Intl.selectLogic(count, {
      '3': 'tiga',
      '4': 'empat',
      '5': 'lima',
      '6': 'enam',
      '7': 'tujuh',
      '8': 'delapan',
      '9': 'sembilan',
      '10': 'sepuluh',
      'other': '$count',
    });
    return '$_temp0';
  }

  @override
  String onboardingPlanRoomResult(int level) {
    return 'Puff mencatat suara di atas $level dB';
  }

  @override
  String onboardingPlanWatch(int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$source, $count malam terakhir',
      one: '$source, semalam',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanWatchAverage(String asleep) {
    return 'rata-rata $asleep';
  }

  @override
  String onboardingPlanWatchAverageGain(String asleep, String gain) {
    return 'rata-rata $asleep · kurang $gain';
  }

  @override
  String onboardingPlanSunrise(String time) {
    return 'Matahari terbit $time di tempatmu';
  }

  @override
  String onboardingPlanSmartWindow(String from, String wake) {
    return 'jendela pintar $from – $wake';
  }

  @override
  String onboardingPlanWakeAt(String wake) {
    return 'bangun pukul $wake';
  }

  @override
  String get onboardingConcernFallingAsleep => 'sulit tertidur';

  @override
  String get onboardingConcernWakingAtNight => 'terbangun di malam hari';

  @override
  String get onboardingConcernWakingTired => 'bangun dalam keadaan lelah';

  @override
  String get onboardingConcernSnoring => 'mendengkur';

  @override
  String get onboardingConcernUnderstandingSleep => 'memahami tidurmu';

  @override
  String get onboardingConcernStress => 'stres';

  @override
  String get onboardingConcernLateScreens => 'layar larut malam';

  @override
  String get onboardingConcernIrregularSchedule => 'jadwal tidak teratur';

  @override
  String get onboardingConcernRacingThoughts => 'pikiran berpacu';

  @override
  String get onboardingConcernTemperature => 'suhu kamarmu';

  @override
  String get onboardingConcernPartner => 'pasangan';

  @override
  String get onboardingConcernChildren => 'anak';

  @override
  String get onboardingConcernPet => 'hewan peliharaan';

  @override
  String get onboardingConcernNoise => 'bising';

  @override
  String get onboardingConcernBathroomBreaks => 'ke kamar mandi';

  @override
  String get onboardingConcernCaffeine => 'kafein larut';

  @override
  String get onboardingConcernAlcohol => 'alkohol';

  @override
  String get onboardingSummaryChapter => 'BAB 3 · RENCANAMU';

  @override
  String get onboardingSummaryTitle => 'Rencanamu';

  @override
  String onboardingSummaryReminder(String time) {
    return 'Pengingat tidur pukul $time';
  }

  @override
  String get onboardingStagesApple => 'Tahap dari Apple Watch-mu';

  @override
  String get onboardingStagesWatch => 'Tahap dari jam tanganmu';

  @override
  String get onboardingSoundsPhone => 'Suara dari ponsel';

  @override
  String get onboardingMovementPhone => 'Gerakan dari ponsel di atas kasur';

  @override
  String get onboardingJournalNights => 'Malam yang kamu tambahkan di Jurnal';

  @override
  String get onboardingJournalMicOff =>
      'Mikrofon nonaktif, jadi ponsel tidak mengukur';

  @override
  String get onboardingEveryNight => 'Setiap malam';

  @override
  String onboardingGoalPerNight(String goal) {
    return '$goal semalam';
  }

  @override
  String onboardingSmartFrom(String time) {
    return 'Pintar mulai $time';
  }

  @override
  String get onboardingSignInFailed => 'Tidak bisa masuk.';

  @override
  String get onboardingSignInTitle => 'Simpan malam-malammu';

  @override
  String get onboardingSignInBody =>
      'Malam-malam dan langgananmu tetap di akunmu, di ponsel ini dan ponsel berikutnya.';

  @override
  String get onboardingSignInApple => 'Masuk dengan Apple';

  @override
  String get onboardingSignInGoogle => 'Lanjutkan dengan Google';

  @override
  String get onboardingSignInEmail => 'Lanjutkan dengan email';

  @override
  String get onboardingSoundsGathering => 'Mengumpulkan suara malam';

  @override
  String get onboardingSoundsOfflineTitle => 'Suara butuh koneksi';

  @override
  String get onboardingSoundsFailedTitle => 'Suara tidak bisa dimuat';

  @override
  String get onboardingSoundsOfflineBody =>
      'GoodNight mengunduh suara malamnya sekali. Setelah itu, suara diputar offline.';

  @override
  String get onboardingSoundsFailedBody =>
      'GoodNight akan mencoba lagi sendiri sebentar lagi.';

  @override
  String onboardingTrialTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count malam pertamamu gratis',
      one: 'Malam pertamamu gratis',
    );
    return '$_temp0';
  }

  @override
  String get onboardingTrialTonight => 'Malam ini';

  @override
  String onboardingTrialNight(int night) {
    return 'Malam $night';
  }

  @override
  String get onboardingTrialOpensTitle => 'Malam ini: semuanya terbuka';

  @override
  String get onboardingTrialOpensLine =>
      'Hari ini kamu tidak membayar apa pun.';

  @override
  String onboardingTrialReminderTitle(int night) {
    return 'Malam $night: kami ingatkan';
  }

  @override
  String get onboardingTrialReminderLine => 'Pesan dua hari sebelum berakhir.';

  @override
  String get onboardingTrialCheckDate => 'Cek tanggalnya di Pengaturan.';

  @override
  String onboardingTrialPlanTitle(int night) {
    return 'Setelah malam $night: paketmu dimulai';
  }

  @override
  String get onboardingTrialPlanLine =>
      'Batalkan kapan saja sebelumnya dan tidak ada biaya.';

  @override
  String onboardingTrialTryFor(String price) {
    return 'Coba seharga $price';
  }

  @override
  String onboardingTrialNightsLabel(int count, int reminder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count malam gratis mulai malam ini, dengan pengingat pada malam $reminder.',
    );
    return '$_temp0';
  }

  @override
  String onboardingTrialNightsLabelNoReminder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count malam gratis mulai malam ini.',
    );
    return '$_temp0';
  }

  @override
  String get reminderChannelName => 'Pengingat waktu tidur';

  @override
  String get reminderChannelDescription =>
      'Catatan sebelum target waktu tidurmu.';

  @override
  String get reminderNotificationTitle => 'Saatnya bersantai';

  @override
  String reminderNotificationBody(String time, String goal) {
    return 'Tidur pukul $time menjaga target $goal-mu.';
  }

  @override
  String get reminderUnreadable =>
      'Tidak bisa membaca pengingat waktu tidur. Menampilkan bawaan.';

  @override
  String get reminderNotSaved => 'Tidak bisa menyimpan pengingat waktu tidur.';

  @override
  String get reminderSection => 'Notifikasi';

  @override
  String get reminderTitle => 'Pengingat waktu tidur';

  @override
  String get reminderOff => 'Nonaktif';

  @override
  String get reminderNotificationsOff =>
      'Notifikasi nonaktif: pengingat tidak bisa muncul.';

  @override
  String reminderSheetMessage(String time) {
    return 'Sebelum tidur pukul $time, dari waktu bangun dan target tidurmu.';
  }

  @override
  String reminderAt(String time) {
    return 'Pukul $time';
  }

  @override
  String get reminderRemindMe => 'Ingatkan aku';

  @override
  String reminderLeadBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes mnt sebelumnya',
    );
    return '$_temp0';
  }

  @override
  String get reminderRefusedTitle => 'Notifikasi nonaktif';

  @override
  String reminderRefusedMessage(String system) {
    return 'Pengingatmu aktif, tapi $system tidak akan menampilkannya sampai notifikasi diizinkan.';
  }

  @override
  String get reminderTurnOn => 'Aktifkan';

  @override
  String get reminderNotNow => 'Nanti saja';

  @override
  String get reviewTitle => 'Suka GoodNight?';

  @override
  String get reviewMessage => 'Jawabanmu membantu kami jadi lebih baik.';

  @override
  String get reviewYes => 'Ya!';

  @override
  String get reviewNo => 'Tidak juga';

  @override
  String get reviewClose => 'Tutup';

  @override
  String get reviewThanksTitle => 'Terima kasih sudah memberi tahu';

  @override
  String get reviewThanksMessage =>
      'Beri tahu kami apa yang perlu diperbaiki, dan kami akan memeriksanya.';

  @override
  String get reviewWriteToUs => 'Tulis ke kami';

  @override
  String get soundsSettingsUnreadable =>
      'Tidak bisa membaca Simpan klip. Menampilkan bawaan.';

  @override
  String get soundsSettingsNotSaved => 'Tidak bisa menyimpan Simpan klip.';

  @override
  String get soundsSettingsSection => 'Suara malam';

  @override
  String get soundsSaveClips => 'Simpan klip';

  @override
  String get soundsSaveClipsSubtitle =>
      'Aktif atau tidak, suara tetap dicatat dan rekaman dikirim untuk melatih GoodNight';

  @override
  String get soundsQuestionsTitle => 'Bantu Puff belajar';

  @override
  String soundsQuestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tiga suara yang kami ragukan.',
      two: 'Dua suara yang kami ragukan.',
      one: 'Satu suara yang kami ragukan.',
    );
    return '$_temp0';
  }

  @override
  String get soundsStopClip => 'Hentikan klip';

  @override
  String get soundsPlayClip => 'Putar klip';

  @override
  String get soundsQuestionsThanks =>
      'Terima kasih! Itu membantu Puff belajar.';

  @override
  String get soundsYes => 'Ya';

  @override
  String get soundsNo => 'Tidak';

  @override
  String get soundsWhatWasIt => 'Suara apa itu?';

  @override
  String get soundsSomethingElse => 'Lainnya';

  @override
  String get soundsAskSnoring => 'Apakah ini dengkuran?';

  @override
  String get soundsAskCough => 'Apakah ini batuk?';

  @override
  String get soundsAskSpeech => 'Apakah ini bicara?';

  @override
  String get soundsAskNoise => 'Apakah ini suara keras?';

  @override
  String get soundsKindSnoring => 'Mendengkur';

  @override
  String get soundsKindCough => 'Batuk';

  @override
  String get soundsKindSpeech => 'Bicara';

  @override
  String get soundsKindNoise => 'Suara keras';

  @override
  String soundsSeconds(int seconds) {
    return '$seconds dtk';
  }

  @override
  String soundsGroupLine(String kind, String amount) {
    return '$kind · $amount';
  }

  @override
  String soundsGroupLineUnknown(String kind, String amount) {
    return '$kind · $amount · jenis tak diketahui';
  }

  @override
  String get soundsChipAll => 'Semua';

  @override
  String get soundsChipNoise => 'Bising';

  @override
  String get soundsNoClipsSnoring => 'Tidak ada klip dengkuran tersisa.';

  @override
  String get soundsNoClipsCough => 'Tidak ada klip batuk tersisa.';

  @override
  String get soundsNoClipsSpeech => 'Tidak ada klip bicara tersisa.';

  @override
  String get soundsNoClipsNoise => 'Tidak ada klip suara keras tersisa.';

  @override
  String get soundsNoneSnoring => 'Tidak terdengar dengkuran.';

  @override
  String get soundsNoneCough => 'Tidak terdengar batuk.';

  @override
  String get soundsNoneSpeech => 'Tidak terdengar bicara.';

  @override
  String get soundsNoneNoise => 'Tidak terdengar suara keras.';

  @override
  String soundsSpan(String from, String to) {
    return '$from–$to';
  }

  @override
  String get soundsPageTitle => 'Suara malam';

  @override
  String get soundsDeleteFailed => 'Tidak bisa menghapus klip. Coba lagi.';

  @override
  String get soundsNightGoneTitle => 'Malam ini sudah tidak ada';

  @override
  String get soundsNightGoneMessage => 'Mungkin sudah dihapus.';

  @override
  String get soundsBack => 'Kembali';

  @override
  String get soundsNightFailedTitle => 'Tidak bisa membuka malam';

  @override
  String get soundsNightFailedMessage => 'Kembali dan coba lagi.';

  @override
  String soundsHeaderClips(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count klip',
    );
    return '$_temp0';
  }

  @override
  String soundsHeaderSounds(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count suara',
    );
    return '$_temp0';
  }

  @override
  String get soundsClipsOff =>
      'Klip nonaktif, jadi suara ini tidak bisa diputar.';

  @override
  String get soundsSettingsLink => 'Pengaturan';

  @override
  String soundsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count suara lagi.',
    );
    return '$_temp0';
  }

  @override
  String get soundsPlay => 'Putar';

  @override
  String get soundsDelete => 'Hapus';

  @override
  String soundsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count suara dihapus',
      one: 'Klip dihapus',
    );
    return '$_temp0';
  }

  @override
  String get soundsUndo => 'Urungkan';

  @override
  String soundsClipPlace(String time, int index, int total) {
    return '$time · $index dari $total';
  }

  @override
  String get soundsClipNotPlayed => 'Tidak bisa memutar klip ini.';

  @override
  String soundsDeleteSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hapus $count suara',
      one: 'Hapus',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTitle => 'Suara';

  @override
  String soundsCardShaded(String spans) {
    return 'Diarsir: suaramu sedang diputar, $spans.';
  }

  @override
  String soundsCardPlayedSpan(String from, String to) {
    return '$from – $to';
  }

  @override
  String get soundsCardAllNight =>
      'Suaramu diputar sepanjang malam, jadi suara malam itu tidak didengarkan.';

  @override
  String get soundsCardListen => 'Dengarkan malam';

  @override
  String get soundsCardSee => 'Lihat suara malam';

  @override
  String soundsCardClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count klip',
    );
    return '$_temp0';
  }

  @override
  String soundsCardSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count suara',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardNone => 'Tidak ada';

  @override
  String get soundsCardWearable =>
      'Untuk mendengar dengkuran dan bicara, mulai malam di Malam Ini dengan ponsel di kasur.';

  @override
  String get soundsCardQuiet =>
      'Malam yang tenang. Tidak terdengar dengkuran, batuk, atau bicara.';

  @override
  String get soundsCardSnoring => 'Mendengkur';

  @override
  String soundsCardCoughs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Batuk',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTalking => 'Bicara';

  @override
  String soundsCardNoises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Suara keras',
    );
    return '$_temp0';
  }

  @override
  String soundsCardCount(String value, String label) {
    return '$value $label';
  }

  @override
  String get soundsActivityPause => 'Jeda';

  @override
  String get soundsActivityPlay => 'Putar';

  @override
  String get soundsActivityStop => 'Hentikan';

  @override
  String get soundscapeMixSaved => 'Mix disimpan.';

  @override
  String get soundscapeMixNotSaved => 'Tidak bisa menyimpan mix.';

  @override
  String get soundscapeTryAgain => 'Coba lagi';

  @override
  String get soundscapeNotPlayed => 'Tidak bisa memutar suara.';

  @override
  String soundscapeNotDownloadedNamed(String name) {
    return 'Tidak bisa mengunduh $name.';
  }

  @override
  String get soundscapeNotDownloaded => 'Tidak bisa mengunduh suara.';

  @override
  String get soundscapeGettingSounds => 'Mengambil suara';

  @override
  String get soundscapeStopSounds => 'Hentikan suara';

  @override
  String get soundscapePlaySounds => 'Putar suara';

  @override
  String get soundscapeSaveMix => 'Simpan mix';

  @override
  String get soundscapeAllNight => 'Sepanjang malam';

  @override
  String get soundscapeTimerTitle => 'Hentikan suara setelah';

  @override
  String get soundscapeAllSoundsTitle => 'Semua suara';

  @override
  String get soundscapeAllSoundsMessage =>
      'Ketuk suara untuk menambahkannya ke mix-mu.';

  @override
  String get soundscapeMixFullLead => 'Mix-mu sudah penuh.';

  @override
  String soundscapeMixFullMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Mix memuat $count suara: keluarkan satu dari lingkaran untuk menambah yang lain.',
    );
    return '$_temp0';
  }

  @override
  String soundscapeMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Sisa $minutes mnt',
    );
    return '$_temp0';
  }

  @override
  String soundscapeControlLine(String title, String left) {
    return '$title · $left';
  }

  @override
  String soundscapeGetting(String title) {
    return 'Mengambil $title';
  }

  @override
  String soundscapePause(String title) {
    return 'Jeda $title';
  }

  @override
  String soundscapePlay(String title) {
    return 'Putar $title';
  }

  @override
  String get soundscapeCardTitle => 'Suara';

  @override
  String soundscapeCardOn(String title, String timer) {
    return 'Suara: $title, $timer';
  }

  @override
  String soundscapeCardOffLabel(String title) {
    return 'Suara: $title, nonaktif';
  }

  @override
  String get soundscapeCardOff => 'Nonaktif';

  @override
  String get soundscapeCardAllNight =>
      'Suaramu diputar sepanjang malam, jadi suara malam ini tidak akan didengarkan.';

  @override
  String get soundscapePageFailedTitle => 'Suara tidak bisa dibuka';

  @override
  String get soundscapePageFailedMessage => 'Tutup aplikasi lalu buka lagi.';

  @override
  String get soundscapePageLabel => 'SUARA';

  @override
  String get soundscapePlaybackChannel => 'Suara';

  @override
  String get soundscapePlaybackTitle => 'Suaramu sedang diputar';

  @override
  String get soundscapeSaveMixTitle => 'Simpan mix';

  @override
  String get soundscapeSaveMixMessage => 'Beri nama mix-mu.';

  @override
  String get soundscapeRenameMixTitle => 'Ganti nama mix';

  @override
  String get soundscapeRenameMixMessage => 'Beri nama baru untuk mix ini.';

  @override
  String get soundscapeMixNameLabel => 'Nama';

  @override
  String get soundscapeMixNameSave => 'Simpan';

  @override
  String get soundscapeMixRename => 'Ganti nama';

  @override
  String get soundscapeMixDelete => 'Hapus';

  @override
  String get soundscapeMixDeleted => 'Mix dihapus.';

  @override
  String get soundscapeUndo => 'Urungkan';

  @override
  String get soundscapeMixNotDeleted => 'Tidak bisa menghapus mix.';

  @override
  String soundscapeMixesFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Kamu punya $count mix tersimpan. Hapus satu untuk menyimpan yang lain.',
    );
    return '$_temp0';
  }

  @override
  String get soundscapeMixOptionsHint => 'Ganti nama atau hapus';

  @override
  String get subscriptionPlanMonthly => 'Bulanan';

  @override
  String get subscriptionPlanYearly => 'Tahunan';

  @override
  String get subscriptionPlanLifetime => 'Seumur hidup';

  @override
  String subscriptionPerMonth(String price) {
    return '$price/bulan';
  }

  @override
  String subscriptionPerYear(String price) {
    return '$price/tahun';
  }

  @override
  String get subscriptionTitle => 'Dapatkan GoodNight';

  @override
  String get subscriptionTitleTrial => 'Coba GoodNight gratis';

  @override
  String get subscriptionSubscribe => 'Berlangganan';

  @override
  String subscriptionTryFor(String price) {
    return 'Coba seharga $price';
  }

  @override
  String subscriptionTermsMonthly(String price) {
    return '$price. Diperpanjang setiap bulan sampai dibatalkan.';
  }

  @override
  String subscriptionTermsYearly(String price) {
    return '$price. Diperpanjang setiap tahun sampai dibatalkan.';
  }

  @override
  String subscriptionTermsTrialMonthly(String trial, String price) {
    return 'Gratis $trial, lalu $price. Diperpanjang setiap bulan sampai dibatalkan.';
  }

  @override
  String subscriptionTermsTrialYearly(String trial, String price) {
    return 'Gratis $trial, lalu $price. Diperpanjang setiap tahun sampai dibatalkan.';
  }

  @override
  String subscriptionDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minggu',
    );
    return '$_temp0';
  }

  @override
  String subscriptionMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bulan',
    );
    return '$_temp0';
  }

  @override
  String subscriptionYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tahun',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTrialChip(String trial) {
    return 'Gratis $trial';
  }

  @override
  String get subscriptionNoTrial => 'tanpa uji coba';

  @override
  String get subscriptionToday => 'Hari ini';

  @override
  String get subscriptionTodayFree => 'Akses penuh, gratis';

  @override
  String subscriptionDay(int day) {
    return 'Hari ke-$day';
  }

  @override
  String get subscriptionReminderLine =>
      'Kami ingatkan dua hari sebelum berakhir';

  @override
  String get subscriptionCheckDate => 'Cek tanggalnya di Pengaturan';

  @override
  String subscriptionChargeLine(String price) {
    return '$price dimulai, kecuali kamu membatalkan';
  }

  @override
  String subscriptionTodayPaid(String price) {
    return '$price, akses penuh';
  }

  @override
  String get subscriptionEveryMonth => 'Setiap bulan';

  @override
  String get subscriptionEveryYear => 'Setiap tahun';

  @override
  String subscriptionRenewsLine(String price) {
    return '$price diperpanjang, sampai kamu membatalkan';
  }

  @override
  String subscriptionNothingBefore(int day) {
    return 'Batalkan kapan saja. Tidak ada tagihan sebelum hari ke-$day.';
  }

  @override
  String get subscriptionCancelInSettings =>
      'Batalkan kapan saja di Pengaturan.';

  @override
  String subscriptionFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'uji coba gratis $count hari',
      one: 'hari gratis',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'uji coba gratis $count minggu',
      one: 'minggu gratis',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'uji coba gratis $count bulan',
      one: 'bulan gratis',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'uji coba gratis $count tahun',
      one: 'tahun gratis',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTrialElsewhere(
    String trial,
    String trialPlan,
    String plan,
    String price,
  ) {
    return 'Paket $trialPlan punya $trial. $plan dimulai hari ini seharga $price.';
  }

  @override
  String subscriptionWinBackElsewhere(
    String trialPlan,
    String length,
    String plan,
    String price,
  ) {
    return 'Paket $trialPlan gratis selama $length. $plan dimulai hari ini seharga $price.';
  }

  @override
  String get subscriptionShieldTitle => 'Tidak ada tagihan';

  @override
  String subscriptionShieldLine(int day) {
    return 'sebelum hari ke-$day';
  }

  @override
  String get subscriptionShieldCancelTitle => 'Batalkan';

  @override
  String get subscriptionShieldCancelLine => 'kapan saja';

  @override
  String subscriptionShieldRemind(int day, String price, int reminder) {
    return 'Gratis sampai hari ke-$day, lalu $price kecuali kamu membatalkan. Kami ingatkan pada hari ke-$reminder.';
  }

  @override
  String subscriptionShieldCheckDate(int day, String price) {
    return 'Gratis sampai hari ke-$day, lalu $price kecuali kamu membatalkan. Cek tanggalnya di Pengaturan.';
  }

  @override
  String subscriptionShieldFree(int day, String price) {
    return 'Gratis sampai hari ke-$day, lalu $price kecuali kamu membatalkan.';
  }

  @override
  String subscriptionShieldMonthly(String price) {
    return '$price hari ini, lalu setiap bulan sampai kamu membatalkan.';
  }

  @override
  String subscriptionShieldYearly(String price) {
    return '$price hari ini, lalu setiap tahun sampai kamu membatalkan.';
  }

  @override
  String get subscriptionNothingToRestore =>
      'Tidak ada langganan untuk dipulihkan.';

  @override
  String get subscriptionNotEntitled =>
      'Pembelianmu berhasil tapi belum aktif. Coba Pulihkan.';

  @override
  String get subscriptionPending =>
      'Menunggu persetujuan. GoodNight terbuka setelah disetujui.';

  @override
  String get subscriptionOffline =>
      'Kamu sedang offline. Sambungkan dan coba lagi.';

  @override
  String get subscriptionStoreUnavailable =>
      'Pembelian tidak tersedia di perangkat ini.';

  @override
  String get subscriptionPlanUnavailable => 'Paket ini sedang tidak tersedia.';

  @override
  String get subscriptionAlreadyOwned =>
      'Kamu sudah punya paket ini. Coba Pulihkan.';

  @override
  String get subscriptionFailed => 'Terjadi kesalahan. Coba lagi.';

  @override
  String get subscriptionFinishFailed => 'Tidak bisa menyelesaikan. Coba lagi.';

  @override
  String get subscriptionTryAgain => 'Coba lagi';

  @override
  String get subscriptionLastStep => 'Langkah terakhir';

  @override
  String get subscriptionLoadFailedTitle => 'Tidak bisa memuat paket';

  @override
  String get subscriptionLoadFailedMessage =>
      'Periksa koneksimu dan coba lagi.';

  @override
  String get subscriptionRestore => 'Pulihkan';

  @override
  String get subscriptionRestoring => 'Memulihkan…';

  @override
  String get subscriptionTerms => 'Ketentuan';

  @override
  String get subscriptionPrivacy => 'Privasi';

  @override
  String get subscriptionReminderChannel => 'Pengingat masa gratis';

  @override
  String get subscriptionReminderChannelInfo =>
      'Catatan dua hari sebelum masa gratismu berakhir.';

  @override
  String get subscriptionReminderTitle =>
      'Masa gratismu berakhir dalam dua hari';

  @override
  String get subscriptionReminderBody =>
      'Tidak ada tagihan jika kamu membatalkan hari ini.';

  @override
  String subscriptionRowTitle(String plan) {
    return 'GoodNight $plan';
  }

  @override
  String subscriptionEnds(String date) {
    return 'Berakhir $date';
  }

  @override
  String subscriptionFreeUntil(String date) {
    return 'Gratis sampai $date';
  }

  @override
  String subscriptionFreeUntilThen(String date, String price) {
    return 'Gratis sampai $date, lalu $price';
  }

  @override
  String subscriptionRenews(String date) {
    return 'Diperpanjang $date';
  }

  @override
  String subscriptionRenewsAt(String date, String price) {
    return 'Diperpanjang $date seharga $price';
  }

  @override
  String get subscriptionBillingIssue =>
      'Tokomu tidak bisa memproses pembayaran terakhir. Perbarui di Kelola langganan.';

  @override
  String get subscriptionManageFailed =>
      'Tidak bisa membuka langganan di tokomu.';

  @override
  String get subscriptionSection => 'Langganan';

  @override
  String get subscriptionManage => 'Kelola langganan';

  @override
  String get subscriptionDeleteTitle => 'Kamu punya langganan aktif';

  @override
  String get subscriptionDeleteMessage =>
      'Menghapus akunmu tidak membatalkannya. Tokomu tetap menagih sampai kamu membatalkannya di sana.';

  @override
  String get subscriptionDeleteContinue => 'Lanjutkan menghapus';

  @override
  String subscriptionStartFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mulai $count hari gratis',
      one: 'Mulai hari gratis',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mulai $count minggu gratis',
      one: 'Mulai minggu gratis',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mulai $count bulan gratis',
      one: 'Mulai bulan gratis',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mulai $count tahun gratis',
      one: 'Mulai tahun gratis',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Akses penuh, gratis $count hari',
      one: 'Akses penuh, gratis sehari',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Akses penuh, gratis $count minggu',
      one: 'Akses penuh, gratis seminggu',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Akses penuh, gratis $count bulan',
      one: 'Akses penuh, gratis sebulan',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Akses penuh, gratis $count tahun',
      one: 'Akses penuh, gratis setahun',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWinBackChip(String length) {
    return 'Selamat datang kembali · gratis $length';
  }

  @override
  String subscriptionNothingBeforeDate(String date) {
    return 'Batalkan kapan saja. Tidak ada tagihan sebelum $date.';
  }

  @override
  String subscriptionShieldLineDate(String date) {
    return 'sebelum $date';
  }

  @override
  String subscriptionShieldRemindDate(
    String date,
    String price,
    String reminder,
  ) {
    return 'Gratis sampai $date, lalu $price kecuali kamu membatalkan. Kami ingatkan pada $reminder.';
  }

  @override
  String subscriptionShieldCheckSettingsDate(String date, String price) {
    return 'Gratis sampai $date, lalu $price kecuali kamu membatalkan. Cek tanggalnya di Pengaturan.';
  }

  @override
  String subscriptionShieldFreeDate(String date, String price) {
    return 'Gratis sampai $date, lalu $price kecuali kamu membatalkan.';
  }

  @override
  String sunUpSince(String time) {
    return 'Matahari sudah terbit sejak $time.';
  }

  @override
  String sunUpSinceAbout(String time) {
    return 'Matahari sudah terbit sejak sekitar $time.';
  }

  @override
  String sunSunriseAt(String time) {
    return 'Matahari terbit pukul $time.';
  }

  @override
  String sunSunriseAtAbout(String time) {
    return 'Matahari terbit sekitar pukul $time.';
  }

  @override
  String get sunDaylightNow =>
      'Sepuluh menit cahaya siang sekarang membantumu tidur malam ini.';

  @override
  String get sunDaylightSoon =>
      'Sepuluh menit cahaya siang segera setelahnya membantumu tidur malam ini.';

  @override
  String get sunSection => 'Matahari dan langit';

  @override
  String get sunEstimated => 'Waktu matahari diperkirakan.';

  @override
  String get sunAllowLocationMessage =>
      'Izinkan lokasi untuk matahari terbit dan terbenam di tempatmu.';

  @override
  String get sunAllowLocation => 'Izinkan lokasi';

  @override
  String get sunTimes => 'Waktu matahari';

  @override
  String get sunNotKnownYet => 'Belum diketahui';

  @override
  String get sunUpAllDay => 'Matahari bersinar seharian';

  @override
  String get sunDownAllDay => 'Matahari tak terbit seharian';

  @override
  String sunAllDayFromTimeZone(String times) {
    return '$times, dari zona waktumu';
  }

  @override
  String sunTimesFromTimeZone(String sunrise, String sunset) {
    return 'Sekitar $sunrise dan $sunset, dari zona waktumu';
  }

  @override
  String get sunFromLocation => 'Dari lokasimu';

  @override
  String sunTimesValue(String sunrise, String sunset) {
    return '$sunrise · $sunset';
  }

  @override
  String get tonightGoodMorning => 'Selamat pagi';

  @override
  String get tonightGoodAfternoon => 'Selamat siang';

  @override
  String get tonightGoodEvening => 'Selamat malam';

  @override
  String get tonightCheckIn => 'Check-in';

  @override
  String get tonightSeeNight => 'Lihat malamku';

  @override
  String get tonightStartSleep => 'Mulai tidur';

  @override
  String tonightSourceAppleWatch(String source) {
    return 'Apple Watch · via $source';
  }

  @override
  String tonightSourceWatch(String source) {
    return 'Jam tanganmu · via $source';
  }

  @override
  String get tonightTitle => 'Malam Ini';

  @override
  String tonightLastNightScore(int score) {
    return 'Semalam $score';
  }

  @override
  String get tonightAllowMicrophone => 'Izinkan mikrofon';

  @override
  String tonightNoPhoneWatch(String link) {
    return 'Malam-malammu berasal dari jam tanganmu. $link untuk juga mengukur dengan ponsel.';
  }

  @override
  String tonightNoPhoneJournal(String link) {
    return 'Malam-malammu berasal dari Jurnal. $link untuk mengukur dengan ponsel.';
  }

  @override
  String get tonightLastNight => 'Semalam';

  @override
  String tonightTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get tonightAsleep => 'tidur';

  @override
  String get tonightInBed => 'di tempat tidur';

  @override
  String get tonightToFallAsleep => 'untuk tertidur';

  @override
  String get tonightEstimated => 'Diperkirakan dari ponsel';

  @override
  String get tonightTargetsSaveFailed => 'Tidak bisa menyimpan target tidurmu.';

  @override
  String get tonightBedSheetTitle => 'Waktu tidur';

  @override
  String tonightBedOutOfRange(String earliest, String latest) {
    return 'Waktu tidur harus antara $earliest dan $latest.';
  }

  @override
  String get tonightSave => 'Simpan';

  @override
  String get trackedNightWakeUpBy => 'Bangun paling lambat';

  @override
  String trackedNightWakeUpByTime(String time) {
    return 'Bangun paling lambat $time';
  }

  @override
  String get trackedNightAlarmOff => 'Nonaktif';

  @override
  String get trackedNightAlarmTonight => 'Alarm malam ini';

  @override
  String get trackedNightWindowOff => 'Nonaktif';

  @override
  String trackedNightAlarmTooLate(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Paling lambat bisa berbunyi $hours jam setelah kamu mulai.',
    );
    return '$_temp0';
  }

  @override
  String trackedNightSmartWindow(String from, String wake) {
    return 'Antara $from dan $wake, saat tidurmu paling ringan.';
  }

  @override
  String get trackedNightAlarmNotificationsOff =>
      'Notifikasi nonaktif: Tunda dan Hentikan hanya di aplikasi.';

  @override
  String get trackedNightNoAlarmTonight =>
      'Tidak ada alarm malam ini. Akhiri sendiri malammu di pagi hari.';

  @override
  String get trackedNightWakeSheetMessage =>
      'Bangun pintar bisa berbunyi lebih awal, tidak pernah lebih lambat.';

  @override
  String trackedNightWakeTooLate(int hours, String latest) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other:
          'Paling lambat bisa berbunyi $hours jam setelah kamu mulai. Sekarang paling lambat pukul $latest.',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightSave => 'Simpan';

  @override
  String get trackedNightCheckInOpenFailedTitle => 'Tidak bisa membuka malam';

  @override
  String get trackedNightCheckInOpenFailedMessage => 'Kembali dan coba lagi.';

  @override
  String get trackedNightBack => 'Kembali';

  @override
  String get trackedNightFinishFailed =>
      'Tidak bisa menyelesaikan malam. Coba lagi.';

  @override
  String get trackedNightFinishFailedLater =>
      'Tidak bisa menyelesaikan malam. Coba lagi, atau kembali: malam akan selesai saat GoodNight dibuka berikutnya.';

  @override
  String get trackedNightBackToTonight => 'Kembali ke Malam Ini';

  @override
  String get trackedNightGoodMorning => 'Selamat pagi';

  @override
  String get trackedNightHowDoYouFeel => 'Bagaimana perasaanmu?';

  @override
  String trackedNightCheckInNight(String night, String start, String end) {
    return '$night · $start – $end';
  }

  @override
  String get trackedNightNoteLabel => 'Catatan';

  @override
  String get trackedNightNoteHint => 'Ada cerita soal malam ini? (opsional)';

  @override
  String get trackedNightSeeMyNight => 'Lihat malamku';

  @override
  String get trackedNightTagsTonight => 'Malam ini';

  @override
  String trackedNightTagsHealthSource(String store) {
    return 'Latihan dan langkah berasal dari $store.';
  }

  @override
  String get trackedNightTagsTitle => 'Tag';

  @override
  String get trackedNightTagsEdit => 'Edit';

  @override
  String get trackedNightTagsNone => 'Tidak ada tag untuk malam ini.';

  @override
  String trackedNightWorkoutAt(String time) {
    return 'Latihan $time';
  }

  @override
  String trackedNightWorkoutFrom(String time, String store) {
    return 'Latihan $time berasal dari $store.';
  }

  @override
  String get trackedNightDone => 'Selesai';

  @override
  String get trackedNightDeleteFailed =>
      'Tidak bisa menghapus malam. Coba lagi.';

  @override
  String get trackedNightAnswerSaveFailed =>
      'Tidak bisa menyimpan jawabanmu. Coba lagi.';

  @override
  String get trackedNightTagsSaveFailed =>
      'Tidak bisa menyimpan tag. Coba lagi.';

  @override
  String get trackedNightGoneTitle => 'Malam ini sudah tidak ada';

  @override
  String get trackedNightGoneMessage => 'Mungkin sudah dihapus.';

  @override
  String trackedNightStoppedPartial(String time) {
    return 'Berhenti pukul $time · malam parsial';
  }

  @override
  String get trackedNightWhy => 'Kenapa';

  @override
  String get trackedNightSources => 'Sumber';

  @override
  String get trackedNightHowWeMeasure => 'Cara kami mengukur';

  @override
  String trackedNightInterruptedBanner(String time) {
    return 'GoodNight berhenti pukul $time, jadi sisa malam tidak terukur. Inilah yang sempat terekam.';
  }

  @override
  String get trackedNightNoMovementTitle => 'Tidak ada gerakan terasa';

  @override
  String get trackedNightNoMovementMessage =>
      'Malam ini, letakkan ponsel di atas kasur dekat bantal, layar menghadap ke bawah.';

  @override
  String get trackedNightStages => 'Tahap';

  @override
  String trackedNightMeasuredSpan(String start, String end) {
    return '$start – $end terukur';
  }

  @override
  String trackedNightInBed(String duration) {
    return '$duration di tempat tidur';
  }

  @override
  String get trackedNightFeltAwful => 'Kamu merasa buruk sekali';

  @override
  String get trackedNightFeltPoor => 'Kamu merasa kurang baik';

  @override
  String get trackedNightFeltOkay => 'Kamu merasa lumayan';

  @override
  String get trackedNightFeltGood => 'Kamu merasa baik';

  @override
  String get trackedNightFeltGreat => 'Kamu merasa hebat';

  @override
  String get trackedNightDeleteNight => 'Hapus malam';

  @override
  String trackedNightAsleepUntil(String time) {
    return 'Tidur sampai $time';
  }

  @override
  String get trackedNightTimeAsleep => 'Waktu tidur';

  @override
  String get trackedNightFellAsleepIn => 'Tertidur dalam';

  @override
  String get trackedNightNotRecorded => 'Tidak tercatat';

  @override
  String get trackedNightNeverSettled => 'Tidak pernah terlelap';

  @override
  String get trackedNightEfficiency => 'Efisiensi';

  @override
  String trackedNightEfficiencyValue(int percent) {
    return '$percent%';
  }

  @override
  String get trackedNightWokeUp => 'Terbangun';

  @override
  String trackedNightAwakenings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kali',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightLowestHeartRate => 'Detak jantung terendah';

  @override
  String trackedNightHeartRateValue(int rate) {
    return '$rate bpm';
  }

  @override
  String get trackedNightHeartRateVariability => 'Variabilitas detak jantung';

  @override
  String trackedNightHrvValue(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get trackedNightHowWeMeasureMessage =>
      'Tahap dari ponsel adalah perkiraan.';

  @override
  String get trackedNightGotIt => 'Mengerti';

  @override
  String get trackedNightMovementTitle => 'Gerakan';

  @override
  String get trackedNightMovementBody =>
      'Di atas kasur, ponsel merasakan saat kamu berbalik. Periode diam yang panjang dihitung sebagai tidur ringan atau dalam.';

  @override
  String get trackedNightSoundTitle => 'Suara';

  @override
  String get trackedNightSoundBody =>
      'Mikrofon mendengar seberapa bising ruangan.';

  @override
  String get trackedNightEstimateTitle => 'Perkiraan, bukan diagnosis';

  @override
  String get trackedNightEstimateBody =>
      'Ponsel tidak bisa melihat tidur REM. Jam tangan dengan sensor detak jantung mengukur lebih akurat.';

  @override
  String trackedNightSourcesMessage(String watch, String store) {
    return '$watch mengukur malam ini. GoodNight membacanya dari $store.';
  }

  @override
  String trackedNightSourcesStages(String watch) {
    return 'Dari $watch, yang mengukur dengan detak jantungmu.';
  }

  @override
  String trackedNightSourcesTimesOnly(String watch) {
    return '$watch memberikan waktu tidurmu, tanpa tahap.';
  }

  @override
  String get trackedNightSourcesHeartRateTitle => 'Detak jantung';

  @override
  String trackedNightSourcesHeartRate(String watch, String store) {
    return 'Dari $watch, dibaca dari $store.';
  }

  @override
  String get trackedNightSourcesSoundsTitle => 'Suara';

  @override
  String get trackedNightSourcesSoundsPhone => 'Dari ponsel di kasurmu.';

  @override
  String get trackedNightSourcesSoundsNone =>
      'Mulai malam di Malam Ini dengan ponsel di kasur untuk mendengar dengkuran dan bicara.';

  @override
  String get trackedNightSourcePhoneLowSignal =>
      'Ponsel · hanya waktu, tanpa tahap';

  @override
  String get trackedNightSourcePhoneTimes => 'Ponsel · hanya waktu';

  @override
  String get trackedNightSourcePhoneStages => 'Ponsel · tahap diperkirakan';

  @override
  String get trackedNightSourceManual => 'Manual · hanya waktu';

  @override
  String trackedNightSourceHealthTimes(String store) {
    return '$store · hanya waktu';
  }

  @override
  String trackedNightSourceWatch(String watch, String store) {
    return '$watch · via $store';
  }

  @override
  String trackedNightSourceWatchTimes(String watch, String store) {
    return '$watch · via $store · hanya waktu';
  }

  @override
  String trackedNightTitle(String weekday) {
    return '$weekday malam';
  }

  @override
  String trackedNightOlderTitle(String weekday, String date) {
    return '$weekday, $date';
  }

  @override
  String get trackedNightScorePartial => 'Parsial';

  @override
  String get trackedNightScorePoor => 'Kurang';

  @override
  String get trackedNightScoreFair => 'Cukup';

  @override
  String get trackedNightScoreGood => 'Baik';

  @override
  String get trackedNightScoreGreat => 'Hebat';

  @override
  String get trackedNightScoreTooShort => 'Terlalu singkat';

  @override
  String get trackedNightMicrophoneDenied =>
      'Aktifkan mikrofon di Pengaturan untuk mengukur malam.';

  @override
  String get trackedNightAlarmUnsupported =>
      'Ponsel ini tidak bisa memasang alarm. Matikan untuk malam ini.';

  @override
  String get trackedNightStartFailed => 'Tidak bisa memulai malam. Coba lagi.';

  @override
  String get trackedNightNotificationsOffTitle => 'Notifikasi nonaktif';

  @override
  String get trackedNightNotificationsOffMessage =>
      'Alarm tetap berbunyi, tapi ponselmu yang terkunci tidak menampilkan Tunda atau Hentikan. Aktifkan notifikasi untuk menghentikannya dari layar kunci.';

  @override
  String get trackedNightTurnOn => 'Aktifkan';

  @override
  String get trackedNightStartAnyway => 'Tetap mulai';

  @override
  String get trackedNightSetupTitle => 'Sebelum tidur';

  @override
  String get trackedNightPlacementTitle => 'Ponsel di atas kasur';

  @override
  String get trackedNightPlacementMessage =>
      'Dekat bantal, layar menghadap ke bawah. Ponsel merasakan gerakanmu dan mendengar ruangan.';

  @override
  String get trackedNightCharging =>
      'Sedang mengisi daya. Kamu siap untuk malam ini.';

  @override
  String get trackedNightPlugInTitle => 'Colokkan pengisi daya';

  @override
  String get trackedNightPlugInMessage =>
      'Mengukur sepanjang malam memakai banyak baterai.';

  @override
  String get trackedNightStart => 'Mulai';

  @override
  String get trackedNightShortTitle => 'Terlalu singkat';

  @override
  String trackedNightShortMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes menit terlalu singkat untuk mengukur malam. Buang?',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightDiscard => 'Buang';

  @override
  String get trackedNightKeepIt => 'Simpan';

  @override
  String get trackedNightDiscardFailed => 'Tidak bisa membuang malam.';

  @override
  String trackedNightNotKept(String day) {
    return 'Tidak disimpan: kamu sudah punya malam pada $day';
  }

  @override
  String get trackedNightNoAlarm => 'Tanpa alarm';

  @override
  String trackedNightSmartFrom(String time) {
    return 'Pintar mulai $time';
  }

  @override
  String trackedNightRingsAgainAt(String time) {
    return 'Berbunyi lagi pukul $time';
  }

  @override
  String trackedNightWakeUpByRangAt(String wake, String rang) {
    return 'Bangun paling lambat $wake · berbunyi pukul $rang';
  }

  @override
  String trackedNightRangAt(String time) {
    return 'berbunyi pukul $time';
  }

  @override
  String get trackedNightSnoozed => 'Ditunda';

  @override
  String trackedNightSnooze(String duration) {
    return 'Tunda $duration';
  }

  @override
  String get trackedNightNoSnoozesLeft => 'Tidak ada tunda tersisa';

  @override
  String get trackedNightHoldToStop => 'Tahan untuk berhenti';
}
