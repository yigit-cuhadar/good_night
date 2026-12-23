// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get accountDeleteRemovesData => 'Uygulamadaki verilerin';

  @override
  String accountDeleteRemovesSignIn(String email) {
    return 'Giriş bilgilerin ($email)';
  }

  @override
  String get accountDeleteSubscriptionNote =>
      'Bu işlem aboneliğini iptal etmez: sen uygulama mağazandan iptal edene kadar ücretlendirme oradan devam eder.';

  @override
  String get accountDeleteTitle => 'Hesabı sil';

  @override
  String get accountDeleteGuestTitle => 'Verilerimi sil';

  @override
  String get accountDeleteIntro =>
      'Bu işlem aşağıdakileri sunucularımızdan hemen ve kalıcı olarak siler:';

  @override
  String get accountDeleteAfter =>
      'Oturumun kapatılacak. Bu işlem geri alınamaz.';

  @override
  String get accountDeleteAlmostDone =>
      'Neredeyse bitti: verilerin silindi ama giriş bilgilerin henüz silinmedi. Tamamlamak için tekrar dene.';

  @override
  String get accountDeleteFinish => 'Tekrar dene';

  @override
  String get accountDeleteConfirmTitle => 'Her şey silinsin mi?';

  @override
  String get accountDeleteConfirmBody => 'Verilerin tamamen silinecek.';

  @override
  String get accountDeleteConfirmAppleBody =>
      'Verilerin tamamen silinecek. Onaylamak için Apple ile giriş yap.';

  @override
  String get accountDeleteConfirm => 'Sil';

  @override
  String get accountDeleteSignInTitle => 'Sen olduğunu doğrula';

  @override
  String get accountDeletePasswordBody => 'Hesabını silmek için şifreni gir.';

  @override
  String get accountDeleteSignInBody =>
      'Hesabını silmek için tekrar giriş yap.';

  @override
  String get accountDeleteSignInGoogleBody =>
      'Hesabını silmek için Google ile tekrar giriş yap.';

  @override
  String get accountDeleteSignInAppleBody =>
      'Hesabını silmek için Apple ile tekrar giriş yap.';

  @override
  String get accountDeleteSignInOr => 'veya';

  @override
  String get accountDeleteUnavailable =>
      'Hesap silme henüz kullanılamıyor, bu yüzden hiçbir şey silinmedi.';

  @override
  String get accountDeleteOffline =>
      'Çevrimdışısın, bu yüzden hiçbir şey silinmedi. İnternete bağlanıp tekrar dene.';

  @override
  String get accountDeletePasswordWrong => 'Şifre yanlış';

  @override
  String get accountDeleteOtherAccount =>
      'Bu başka bir hesap. Burada kullandığın hesapla giriş yap.';

  @override
  String get accountDeleteTooManyRequests =>
      'Çok fazla deneme yapıldı. Daha sonra tekrar dene';

  @override
  String get accountDeleteFailed => 'Verilerin silinemedi. Tekrar dene';

  @override
  String get accountPrivacyTitle => 'Gizlilik';

  @override
  String get accountPrivacyShareUsage => 'Kullanım verilerini paylaş';

  @override
  String get accountPrivacyShareUsageInfo =>
      'Kullanım, çökme raporları ve gece sonuçları';

  @override
  String get accountPrivacyPolicy => 'Gizlilik politikası';

  @override
  String get accountPrivacySaveFailed => 'Seçimin kaydedilemedi. Tekrar dene';

  @override
  String get accountDeleteAlmostDoneTitle => 'Neredeyse bitti';

  @override
  String get accountDeleteAlmostDoneBody =>
      'verilerin silindi ama giriş bilgilerin henüz silinmedi. Tamamlamak için tekrar dene.';

  @override
  String get accountKeepNightsTitle => 'Gecelerini sakla';

  @override
  String get accountKeepNightsMessage =>
      'Telefon değiştirirsen gecelerin hesabında saklı kalır.';

  @override
  String get accountDeletedTitle => 'Hesap silindi';

  @override
  String get accountDeletedMessage =>
      'Gecelerin bu telefondan ve sunucumuzdan silindi.';

  @override
  String get accountDeletedStartAgain => 'Yeniden başla';

  @override
  String get accountSettingsTitle => 'Ayarlar';

  @override
  String get accountSettingsAccount => 'Hesap';

  @override
  String get accountSettingsHelp => 'Yardım';

  @override
  String get accountSettingsHelpFeedback => 'Yardım ve geri bildirim';

  @override
  String get accountSettingsDataPrivacy => 'Veriler ve gizlilik';

  @override
  String get accountCreate => 'Hesap oluştur';

  @override
  String get accountCreateInfo => 'Telefon değiştirsen de gecelerin kalsın';

  @override
  String get accountSignIn => 'Giriş yap';

  @override
  String get accountSignedIn => 'Giriş yapıldı';

  @override
  String get accountSignOut => 'Çıkış yap';

  @override
  String get accountMethodEmail => 'E-posta';

  @override
  String get accountShareAnalytics => 'Kullanım analizlerini paylaş';

  @override
  String get accountShareAnalyticsInfoAppleHealth =>
      'Apple Health değerleri ya da kayıtlar asla paylaşılmaz';

  @override
  String get accountShareAnalyticsInfoHealthConnect =>
      'Health Connect değerleri ya da kayıtlar asla paylaşılmaz';

  @override
  String get alarmNotificationTitle => 'Günaydın';

  @override
  String get alarmNotificationSnooze => 'Ertele';

  @override
  String get alarmNotificationStop => 'Durdur';

  @override
  String get alarmChannel => 'Alarm';

  @override
  String get alarmSettingsUnreadable =>
      'Alarm ayarları okunamadı. Varsayılanlar gösteriliyor.';

  @override
  String get alarmSettingsNotSaved => 'Alarm ayarları kaydedilemedi.';

  @override
  String get alarmSection => 'Alarm';

  @override
  String get alarmNotificationsOffLead => 'Bildirimler kapalı:';

  @override
  String get alarmNotificationsOffMessage =>
      'Ertele ve Durdur yalnızca uygulamada.';

  @override
  String get alarmTurnOn => 'Aç';

  @override
  String get alarmSmartWindow => 'Akıllı aralık';

  @override
  String get alarmSmartWindowOff => 'Uyanma saatinde çalar';

  @override
  String get alarmSmartWindowOn => 'Gece hazırlığının başladığı yer';

  @override
  String get alarmSmartWindowMessage =>
      'Gece hazırlığı her gece burada başlar.';

  @override
  String get alarmSnooze => 'Erteleme';

  @override
  String get alarmSnoozeMessage => 'Tekrar çalana kadar geçecek süre.';

  @override
  String get alarmSnoozeLimit => 'Erteleme sınırı';

  @override
  String get alarmSnoozeLimitMessage =>
      'Son ertelemeden sonra alarm yalnızca Durdur seçeneği sunar.';

  @override
  String get alarmOff => 'Kapalı';

  @override
  String get alarmNoLimit => 'Sınır yok';

  @override
  String alarmSnoozes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count erteleme',
      one: '1 erteleme',
    );
    return '$_temp0';
  }

  @override
  String get announcementsChannelName => 'GoodNight\'tan haberler';

  @override
  String get announcementsChannelDescription =>
      'Yeni sesler, özellikler ve ipuçları.';

  @override
  String get appTitle => 'GoodNight';

  @override
  String get appStartFailedTitle => 'Başlatılamadı';

  @override
  String get appStartFailedMessage => 'Bağlantını kontrol edip tekrar dene.';

  @override
  String get appTryAgain => 'Tekrar dene';

  @override
  String get authSignIn => 'Giriş yap';

  @override
  String get authSignUp => 'Hesap oluştur';

  @override
  String get authSignInWithEmail => 'E-postayla giriş yap';

  @override
  String get authEmail => 'E-posta';

  @override
  String get authPassword => 'Şifre';

  @override
  String get authForgotPassword => 'Şifreni mi unuttun?';

  @override
  String get authSwitchToSignUp => 'Hesabın yok mu? Oluştur';

  @override
  String get authSwitchToSignIn => 'Zaten hesabın var mı? Giriş yap';

  @override
  String get authContinueWithGoogle => 'Google ile devam et';

  @override
  String get authContinueWithApple => 'Apple ile devam et';

  @override
  String get authUseEmail => 'Bunun yerine e-posta kullan';

  @override
  String get authOtherOptions => 'Diğer seçenekler';

  @override
  String get authContinueAsGuest => 'Misafir olarak devam et';

  @override
  String get authSigningIn => 'Giriş yapılıyor…';

  @override
  String authTerms(String terms, String privacy) {
    return 'Devam ederek $terms ve $privacy metinlerini kabul etmiş olursun.';
  }

  @override
  String get authTermsLink => 'Kullanım Koşulları';

  @override
  String get authPrivacyLink => 'Gizlilik Politikası';

  @override
  String get authInvalidEmail => 'Geçerli bir e-posta gir';

  @override
  String get authShortPassword => 'En az 6 karakter kullan';

  @override
  String get authResetSent => 'Şifre sıfırlama e-postası gönderildi';

  @override
  String get authSignInFailed => 'Giriş tamamlanamadı. Tekrar dene.';

  @override
  String get authLinkFailed => 'Giriş yapılamadı. Tekrar dene.';

  @override
  String get authNotNow => 'Şimdi değil';

  @override
  String get authReplaceGuestTitle => 'Mevcut hesabını kullanmak ister misin?';

  @override
  String get authReplaceGuestBody =>
      'Bu telefondaki gecelerin kalır. Bundan sonra hesabın kendi ayarları kullanılır.';

  @override
  String get authReplaceGuestConfirm => 'Mevcut hesabı kullan';

  @override
  String get authVerifyEmailTitle => 'E-postanı kontrol et';

  @override
  String get authVerifyEmailBody =>
      'Hesabını oluşturmayı tamamlamak için gönderdiğimiz bağlantıya dokun. Onaylanır onaylanmaz devam edeceğiz.';

  @override
  String get authSentTo => 'Gönderildiği adres';

  @override
  String get authWaitingForVerification => 'Onay bekleniyor…';

  @override
  String get authResendEmail => 'E-postayı tekrar gönder';

  @override
  String authResendIn(String seconds) {
    return '$seconds sn sonra tekrar gönder';
  }

  @override
  String get authEmailSent => 'E-posta gönderildi';

  @override
  String get authUseAnotherAccount => 'Başka bir e-posta kullan';

  @override
  String get authChangeEmailTitle => 'E-postayı değiştir';

  @override
  String get authChangeEmailBody =>
      'Yeni bir bağlantı göndereceğiz. Verilerin bu hesapta kalır.';

  @override
  String get authNewEmail => 'Yeni e-posta';

  @override
  String get authSendLink => 'Bağlantı gönder';

  @override
  String get authSignOutInstead => 'Bunun yerine çıkış yap';

  @override
  String get authVerificationFailed => 'Bir şeyler ters gitti. Tekrar dene.';

  @override
  String get authTooManyEmails =>
      'Yeni bir e-posta göndermeden önce bir dakika bekle.';

  @override
  String get authErrorWrongCredentials => 'E-posta veya şifre yanlış';

  @override
  String get authErrorEmailInUse => 'Bu e-posta zaten kayıtlı';

  @override
  String get authErrorWeakPassword => 'Şifre çok zayıf';

  @override
  String get authErrorInvalidEmail => 'E-posta adresi geçerli değil';

  @override
  String get authErrorRecentLogin => 'Devam etmek için tekrar giriş yap';

  @override
  String get authErrorSignIn => 'Giriş yapılamadı. Tekrar dene';

  @override
  String get authErrorGeneric => 'Bir şeyler ters gitti. Tekrar dene';

  @override
  String get authSignInWithApple => 'Apple ile giriş yap';

  @override
  String get authEmailHint => 'sen@ornek.com';

  @override
  String get authPasswordHint => 'En az 6 karakter';

  @override
  String get authOrWithEmail => 'veya e-postayla';

  @override
  String get backupNotYet => 'Henüz yedeklenmedi';

  @override
  String get backupJustNow => 'Yedeklendi · az önce';

  @override
  String backupMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Yedeklendi · $minutes dk önce',
      one: 'Yedeklendi · 1 dk önce',
    );
    return '$_temp0';
  }

  @override
  String backupHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Yedeklendi · $hours sa önce',
      one: 'Yedeklendi · 1 sa önce',
    );
    return '$_temp0';
  }

  @override
  String get backupYesterday => 'Yedeklendi · dün';

  @override
  String backupDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Yedeklendi · $days gün önce',
      one: 'Yedeklendi · 1 gün önce',
    );
    return '$_temp0';
  }

  @override
  String get backupExport => 'Gecelerimi dışa aktar';

  @override
  String get backupExportInfo => 'Her gecenin özeti, CSV ve JSON olarak';

  @override
  String get backupDeleteAll => 'Tüm geceleri sil';

  @override
  String get backupDeleteAllTitle => 'Tüm geceler silinsin mi?';

  @override
  String get backupDeleteAllMessage =>
      'Tüm geceler, ses kayıtları ve günlükler hem bu telefondan hem sunucumuzdan silinir. Hesabın ve ayarların kalır.';

  @override
  String get backupDeleteAllFailed => 'Tüm geceler silinemedi. Tekrar dene.';

  @override
  String get backupExportFailed => 'Gecelerin dışa aktarılamadı. Tekrar dene.';

  @override
  String get backupDeletedAll => 'Tüm geceler silindi';

  @override
  String get captureNotificationChannel => 'Gece';

  @override
  String get captureNotificationTitle => 'Gecen izleniyor';

  @override
  String get captureMicrophoneOff => 'Mikrofon kapalı.';

  @override
  String get captureMicrophoneOffMessage => 'Mikrofon olmadan gece ölçülemez.';

  @override
  String get captureAllowMicrophone => 'Mikrofona izin ver';

  @override
  String get commonCancel => 'Vazgeç';

  @override
  String get commonRetry => 'Yeniden dene';

  @override
  String get coreStageAwake => 'Uyanık';

  @override
  String get coreStageRem => 'REM';

  @override
  String get coreStageLight => 'Hafif';

  @override
  String get coreStageDeep => 'Derin';

  @override
  String coreStageDuration(String stage, String duration) {
    return '$stage $duration';
  }

  @override
  String coreStagesLabel(String summary) {
    return 'Uyku evreleri: $summary';
  }

  @override
  String coreStageShare(String stage, String percent, String duration) {
    return '$stage $percent, $duration';
  }

  @override
  String coreSharePercent(int percent) {
    return '%$percent';
  }

  @override
  String corePercent(int percent) {
    return '%$percent';
  }

  @override
  String get coreSoundSnoring => 'Horlama';

  @override
  String get coreSoundCough => 'Öksürük';

  @override
  String get coreSoundTalking => 'Konuşma';

  @override
  String get coreSoundNoise => 'Gürültü';

  @override
  String coreSoundHeard(String sound) {
    return '$sound, duyuldu';
  }

  @override
  String get coreBed => 'Yatış';

  @override
  String get coreWake => 'Uyanış';

  @override
  String coreNightTime(String name, String time) {
    return '$name $time';
  }

  @override
  String coreNightTimeNote(String name, String time, String note) {
    return '$name $time, $note';
  }

  @override
  String get coreHoldLabel => 'Geceyi bitirmek için basılı tut';

  @override
  String get coreHoldHint => 'Bitirmek için basılı tut';

  @override
  String get coreHoldDone => 'Günaydın';

  @override
  String get coreHoldKeep => 'Basılı tutmaya devam et…';

  @override
  String get coreClipDelete => 'Sil';

  @override
  String coreClipPlayed(String position, String length) {
    return '$position / $length çalındı';
  }

  @override
  String get coreClipPrevious => 'Önceki kayıt';

  @override
  String get coreClipNext => 'Sonraki kayıt';

  @override
  String get corePause => 'Duraklat';

  @override
  String get corePlay => 'Çal';

  @override
  String get coreClose => 'Kapat';

  @override
  String get coreBack => 'Geri';

  @override
  String get coreSettings => 'Ayarlar';

  @override
  String get coreTurnOn => 'Aç';

  @override
  String get corePlacementLabel =>
      'Telefon, yastığın yanında, şiltenin üzerinde, ekranı aşağı bakıyor';

  @override
  String get coreTabTonight => 'Bu gece';

  @override
  String get coreTabJournal => 'Günlük';

  @override
  String get coreTabInsights => 'Analizler';

  @override
  String get coreTabSounds => 'Sesler';

  @override
  String get coreScoreNone => 'Puan yok.';

  @override
  String coreScoreNoneReason(String reason) {
    return 'Puan yok. $reason';
  }

  @override
  String coreScore(int score) {
    return 'Puan $score';
  }

  @override
  String coreScoreWord(int score, String word) {
    return 'Puan $score, $word';
  }

  @override
  String get coreSounds => 'Sesler';

  @override
  String get coreSoundsNone => 'Sesler: yok';

  @override
  String coreSoundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sesler: gece boyunca $count',
      one: 'Sesler: gece boyunca 1',
    );
    return '$_temp0';
  }

  @override
  String get corePlayMusic => 'Müziği çal';

  @override
  String get coreMuteMusic => 'Müziği kapat';

  @override
  String coreProgressSteps(int done, int steps) {
    return '$done/$steps';
  }

  @override
  String get coreMetricNoValue => 'değer yok';

  @override
  String get coreMetricBetter => 'daha iyi';

  @override
  String get coreMetricWorse => 'daha kötü';

  @override
  String get coreHours => 'Saat';

  @override
  String get coreMinutes => 'Dakika';

  @override
  String get coreHoursUnit => 'sa';

  @override
  String get coreMinutesUnit => 'dk';

  @override
  String get coreAmPm => 'ÖÖ veya ÖS';

  @override
  String get coreMoodAwful => 'Berbat';

  @override
  String get coreMoodPoor => 'Kötü';

  @override
  String get coreMoodOkay => 'İdare eder';

  @override
  String get coreMoodGood => 'İyi';

  @override
  String get coreMoodGreat => 'Harika';

  @override
  String get coreMoodLabel => 'Nasıl hissediyorsun';

  @override
  String coreTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get coreDeleteNightTitle => 'Bu gece silinsin mi?';

  @override
  String coreDeleteNightMessage(String day, String times) {
    return '$day, $times. Geri getirilemez.';
  }

  @override
  String get coreDeleteNight => 'Geceyi sil';

  @override
  String get coreKeepIt => 'Kalsın';

  @override
  String coreSunsetAt(String time) {
    return 'gün batımı $time';
  }

  @override
  String coreSunriseAt(String time) {
    return 'gün doğumu $time';
  }

  @override
  String coreBpm(int bpm) {
    return '$bpm atım/dk';
  }

  @override
  String get coreSunset => 'Gün batımı';

  @override
  String get coreSunrise => 'Gün doğumu';

  @override
  String coreSunsetTime(String time) {
    return 'Gün batımı $time';
  }

  @override
  String coreSunriseTime(String time) {
    return 'Gün doğumu $time';
  }

  @override
  String get corePuffIdle => 'Puff, boşta';

  @override
  String get corePuffSleepy => 'Puff, uykulu';

  @override
  String get corePuffAsleep => 'Puff, uyuyor';

  @override
  String get corePuffWaking => 'Puff, uyanıyor';

  @override
  String get corePuffHappy => 'Puff, mutlu';

  @override
  String get corePuffConcerned => 'Puff, endişeli';

  @override
  String get corePuffCelebrating => 'Puff, kutluyor';

  @override
  String get coreSleepWaveWaves =>
      'Uyku dalgalar hâlinde gelir, yaklaşık her 90 dakikada bir.';

  @override
  String get coreSleepWaveLightDeep =>
      'Önce hafif, sonra derin, sonra yine hafif.';

  @override
  String get coreSleepWaveHeavy =>
      'Ağırlık hissi, derin uykudan uyanmaktan gelir.';

  @override
  String coreSleepWaveWakeUpBy(String time) {
    return 'En geç $time uyanırsın. Gece akmaya devam eder.';
  }

  @override
  String coreSleepWaveValley(String time) {
    return 'Saat $time için sıradan bir alarm derin bir vadiye denk gelirdi.';
  }

  @override
  String coreSleepWaveWaits(String time) {
    return '$time itibarıyla en hafif anını bekler.';
  }

  @override
  String get coreSleepWaveEarly =>
      'Biraz erken, hafif uykuda: kaybedilmiş uyku değil, daha iyi bir sabah.';

  @override
  String get coreSleepWaveWhatIf => 'YA ŞÖYLE OLSAYDI';

  @override
  String coreSleepWavePlain(String time) {
    return 'Sıradan bir $time alarmı: sersemlik';
  }

  @override
  String get coreSleepWavePlainAlarm => 'sıradan bir alarm';

  @override
  String coreSleepWaveWakeBy(String time) {
    return 'En geç $time uyan';
  }

  @override
  String get coreSleepWaveLight => 'hafif';

  @override
  String get coreSleepWaveDeep => 'derin';

  @override
  String get coreSleepWaveCycle => 'yaklaşık 90 dk';

  @override
  String get coreTourPhoneRests =>
      'Telefonun şiltenin üzerinde, yastığının yanında durur.';

  @override
  String get coreTourFeelsBreathing =>
      'Düzenli nefesini ve küçük hareketlerini hisseder.';

  @override
  String get coreTourBecomeStages =>
      'Bunlar uyku evrelerine dönüşür: hafif, derin, uyanık.';

  @override
  String get coreTourMicrophone => 'Mikrofon da geceyi dinler.';

  @override
  String get coreTourSoundsKinds =>
      'Horlama, bir öksürük, uykuda birkaç kelime.';

  @override
  String get coreTourEachLands => 'Her biri gecende kendi saatine yerleşir.';

  @override
  String get coreTourBreathing => 'Nefes, hareket';

  @override
  String get coreTourStages => 'Evreler';

  @override
  String get coreTapToSkip => 'Geçmek için dokun';

  @override
  String get coreTourNightTitle => 'Cuma gecesi';

  @override
  String get coreTourScoreWord => 'İyi';

  @override
  String get coreTourSource => 'Telefon · evreler tahmini';

  @override
  String get coreTourHowWeMeasure => 'Nasıl ölçüyoruz';

  @override
  String coreTourInBed(String duration) {
    return 'Yatakta $duration';
  }

  @override
  String coreClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kayıt',
      one: '1 kayıt',
    );
    return '$_temp0';
  }

  @override
  String get coreTourTimeAsleep => 'Uyku süresi';

  @override
  String get coreTourFellAsleepIn => 'Uykuya dalma';

  @override
  String get coreTourEfficiency => 'Verimlilik';

  @override
  String get coreTourWokeUp => 'Uyanma';

  @override
  String coreTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kez',
      one: '1 kez',
    );
    return '$_temp0';
  }

  @override
  String get coreSkip => 'Geç';

  @override
  String get coreAllSounds => 'Tüm sesler';

  @override
  String get coreOrbCloseLevel => 'Ses düzeyini gizle';

  @override
  String get coreOrbSetLevel => 'Ses düzeyini ayarla';

  @override
  String coreOrbDownloading(String name) {
    return '$name, indiriliyor';
  }

  @override
  String coreOrbInMix(String name) {
    return '$name, karışımında';
  }

  @override
  String coreOrbNotInMix(String name) {
    return '$name, karışımında değil';
  }

  @override
  String coreOrbVolume(String name) {
    return '$name ses düzeyi';
  }

  @override
  String get coreHowOften => 'Ne sıklıkla';

  @override
  String coreHowOftenOf(int n, int count) {
    return 'Ne sıklıkla, $n/$count';
  }

  @override
  String get feedbackTitle => 'Yardım ve geri bildirim';

  @override
  String get feedbackMessage => 'Mesaj';

  @override
  String get feedbackMessageHint => 'Ne olduğunu ya da ne istediğini anlat…';

  @override
  String get feedbackEmail => 'Cevabımız için e-posta';

  @override
  String get feedbackNote =>
      'Sana daha hızlı yardım edebilmek için uygulama sürümünü, cihazını ve hesap kimliğini ekliyoruz.';

  @override
  String get feedbackSend => 'Gönder';

  @override
  String get feedbackSent => 'Teşekkürler! Mesajın yola çıktı.';

  @override
  String get feedbackFailed => 'Mesajın gönderilemedi. Tekrar dene.';

  @override
  String get feedbackOffline => 'İnternet bağlantısı yok';

  @override
  String get feedbackEmptyMessage => 'Önce bir mesaj yaz';

  @override
  String get feedbackBadEmail => 'Geçerli bir e-posta gir ya da boş bırak';

  @override
  String get feedbackEmailHint => 'sen@ornek.com';

  @override
  String formatMinutes(int minutes) {
    return '$minutes dk';
  }

  @override
  String formatHours(int hours) {
    return '$hours sa';
  }

  @override
  String formatHoursMinutes(int hours, int minutes) {
    return '$hours sa $minutes dk';
  }

  @override
  String get gateUpdateRequiredTitle => 'Güncelleme zamanı';

  @override
  String get gateUpdateRequiredMessage =>
      'GoodNight\'ın bu sürümü artık desteklenmiyor. Gecelerini izlemeye devam etmek için güncelle.';

  @override
  String get gateUpdate => 'Güncelle';

  @override
  String get gateMaintenanceTitle => 'Bakımdayız';

  @override
  String get gateMaintenanceMessage =>
      'Bazı iyileştirmeler yapıyoruz. Biraz sonra tekrar dene.';

  @override
  String get gateTryAgain => 'Tekrar dene';

  @override
  String get gateChecking => 'Kontrol ediliyor';

  @override
  String get gateUpdateAvailableTitle => 'Yeni bir sürüm hazır';

  @override
  String get gateUpdateAvailableMessage =>
      'En son düzeltmeler ve iyileştirmeler için GoodNight\'ı güncelle.';

  @override
  String get gateLater => 'Sonra';

  @override
  String get hapticsNotSaved => 'Dokunsal titreşim ayarı kaydedilemedi.';

  @override
  String get hapticsTitle => 'Dokunsal titreşim';

  @override
  String get hapticsSubtitle => 'Önemli anlarda hafif titreşimler';

  @override
  String healthNotReached(String source) {
    return '$source kaynağına ulaşılamadı.';
  }

  @override
  String get healthRowSubtitle => 'Saatinden gelen geceler';

  @override
  String get healthNotInstalled => 'Yüklü değil';

  @override
  String get healthOff => 'Kapalı';

  @override
  String get healthNoData => 'Henüz veri yok';

  @override
  String get healthReading => 'Okunuyor';

  @override
  String get healthOpenHealthApp => 'Sağlık uygulamasını aç';

  @override
  String get healthOpenHealthConnect => 'Health Connect\'i aç';

  @override
  String get healthReadsSleep => 'Uyku ve evreleri';

  @override
  String get healthReadsHeart => 'Kalp atış hızı ve KAH değişkenliği';

  @override
  String get healthReadsBreathing => 'Solunum hızı ve kandaki oksijen';

  @override
  String get healthReadsTemperature => 'Bilek sıcaklığı';

  @override
  String get healthReadsActivity => 'Adımlar ve antrenmanlar';

  @override
  String get healthOnlyReadsHealth =>
      'GoodNight yalnızca okur. Sağlık uygulamasına asla yazmaz.';

  @override
  String get healthOnlyReadsHealthConnect =>
      'GoodNight yalnızca okur. Health Connect\'e asla yazmaz.';

  @override
  String get healthConnectNotInstalled =>
      'Health Connect bu telefonda henüz yok.';

  @override
  String get healthGetHealthConnect => 'Health Connect\'i edin';

  @override
  String get healthNothingFromHealth =>
      'Sağlık uygulamasından henüz bir şey gelmedi.';

  @override
  String get healthNothingFromHealthConnect =>
      'Health Connect\'ten henüz bir şey gelmedi.';

  @override
  String get healthNoDataIos =>
      'iOS, neye izin verdiğini uygulamalara söylemez. Uykuya izin verdiysen saatinin bir sonraki gecesi sabah burada görünür. Hiçbir şey gelmezse Sağlık uygulamasında GoodNight\'ı aç.';

  @override
  String get healthNoDataAndroid =>
      'Saatinin uygulaması uykuyu Health Connect\'e yazıyorsa bir sonraki gecesi sabah burada görünür.';

  @override
  String get healthOffMessage =>
      'Saatinden gelen geceler her sabah evreleriyle birlikte gelir, yanında da şunlar:';

  @override
  String healthConnect(String source) {
    return '$source bağla';
  }

  @override
  String get healthIosAsksNext => 'Sırada iOS izin isteyecek.';

  @override
  String get healthHealthConnectAsksNext =>
      'Sırada Health Connect izin isteyecek.';

  @override
  String healthLastNight(String source) {
    return 'Dün gece $source kaynağından.';
  }

  @override
  String healthLastNightReadAt(String source, String time) {
    return 'Dün gece $source kaynağından, $time itibarıyla okundu.';
  }

  @override
  String get insightsTitle => 'Analizler';

  @override
  String get insightsFailedTitle => 'Gecelerin açılamadı';

  @override
  String get insightsFailedMessage => 'Bu telefonda bir şeyler ters gitti.';

  @override
  String get insightsTryAgain => 'Tekrar dene';

  @override
  String get insightsWeek => 'Hafta';

  @override
  String get insightsMonth => 'Ay';

  @override
  String get insightsPreviousWeek => 'Önceki hafta';

  @override
  String get insightsPreviousMonth => 'Önceki ay';

  @override
  String get insightsNextWeek => 'Sonraki hafta';

  @override
  String get insightsNextMonth => 'Sonraki ay';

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
      other: '$count gece',
      one: '1 gece',
    );
    return '$_temp0';
  }

  @override
  String insightsPeriodNightsAgainst(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gece',
      one: '1 gece',
    );
    return '$_temp0 · $period ile kıyasla';
  }

  @override
  String insightsNightsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Üç gece daha',
      two: 'İki gece daha',
      one: 'Bir gece daha',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bu hafta yalnızca $count gece',
      one: 'Bu hafta yalnızca 1 gece',
      zero: 'Bu hafta hiç gece yok',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bu ay yalnızca $count gece',
      one: 'Bu ay yalnızca 1 gece',
      zero: 'Bu ay hiç gece yok',
    );
    return '$_temp0';
  }

  @override
  String get insightsFirstWeekMessage =>
      'İlk haftan üç geceden sonra burada görünür.';

  @override
  String get insightsFirstMonthMessage =>
      'İlk ayın üç geceden sonra burada görünür.';

  @override
  String get insightsWeekNeedsNights =>
      'Bir haftanın görünmesi için üç gece gerekir.';

  @override
  String get insightsMonthNeedsNights =>
      'Bir ayın görünmesi için üç gece gerekir.';

  @override
  String get insightsScore => 'Puan';

  @override
  String get insightsAverage => 'ortalama';

  @override
  String get insightsTimeAsleep => 'Uyku süresi';

  @override
  String get insightsScoreSemantic => 'Gece başına puan';

  @override
  String insightsScoreSemanticAverage(int average) {
    return 'Gece başına puan, ortalama $average';
  }

  @override
  String get insightsTimeAsleepSemantic =>
      'Gece başına uyku süresi, hedefinle kıyasla';

  @override
  String get insightsScoreSameWeek => 'Önceki haftayla aynı';

  @override
  String get insightsScoreSameMonth => 'Önceki ayla aynı';

  @override
  String insightsScoreChangeWeek(String change) {
    return 'Önceki haftaya göre $change';
  }

  @override
  String insightsScoreChangeMonth(String change) {
    return 'Önceki aya göre $change';
  }

  @override
  String get insightsGoalExact => 'tam hedefinde';

  @override
  String insightsGoalUnder(String distance, String goal) {
    return '$goal hedefinin $distance altında';
  }

  @override
  String insightsGoalOver(String distance, String goal) {
    return '$goal hedefinin $distance üstünde';
  }

  @override
  String insightsGoalReached(int reached, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count geceden',
      one: '1 geceden',
    );
    return '$_temp0 $reached tanesinde hedefine ulaştın.';
  }

  @override
  String get insightsBedAndWake => 'Yatış ve uyanış';

  @override
  String insightsTargets(String bed, String wake) {
    return 'hedef $bed – $wake';
  }

  @override
  String insightsClockRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get insightsOnAverage => 'ortalamada';

  @override
  String insightsBedWakeSemantic(String bed, String wake) {
    return 'Gece başına yatış ve uyanış saatleri, ortalamada $bed ile $wake arası';
  }

  @override
  String get insightsSunTitle => 'Yatış, uyanış ve güneş';

  @override
  String insightsDaylightLength(String length) {
    return 'Gün ışığı $length';
  }

  @override
  String insightsSunSemantic(String sunset, String sunrise) {
    return 'Gece başına yatış ve uyanış saatleri, gün ışığıyla kıyasla; gün batımı $sunset, gün doğumu $sunrise';
  }

  @override
  String get insightsAsleep => 'Uyku';

  @override
  String get insightsDaylight => 'Gün ışığı';

  @override
  String get insightsWakeAroundSunrise => 'Gün doğumu civarında uyanıyorsun.';

  @override
  String insightsWakeBeforeSunrise(String duration) {
    return 'Gün doğumundan yaklaşık $duration önce uyanıyorsun.';
  }

  @override
  String insightsWakeAfterSunrise(String duration) {
    return 'Gün doğumundan yaklaşık $duration sonra uyanıyorsun.';
  }

  @override
  String insightsDaysAsLong(String day) {
    return 'Günler $day tarihindeki kadar uzun.';
  }

  @override
  String insightsDaysShorter(String duration, String day) {
    return 'Günler $day tarihindekinden $duration daha kısa.';
  }

  @override
  String insightsDaysLonger(String duration, String day) {
    return 'Günler $day tarihindekinden $duration daha uzun.';
  }

  @override
  String insightsDayInYear(String day, int year) {
    return '$day $year';
  }

  @override
  String get insightsRegularity => 'Düzenlilik';

  @override
  String get insightsBedSpread => 'Yatış saati sapması';

  @override
  String get insightsWakeSpread => 'Uyanış saati sapması';

  @override
  String insightsSpreadValue(String duration) {
    return '± $duration';
  }

  @override
  String get insightsSpreadSame => 'Öncekiyle aynı düzende';

  @override
  String insightsSpreadSteadier(String duration) {
    return '$duration daha düzenli';
  }

  @override
  String insightsSpreadLessSteady(String duration) {
    return '$duration daha az düzenli';
  }

  @override
  String get insightsSpreadNote =>
      'Olağan bir gecede, bir gecenin ortalama saatinden ne kadar saptığı.';

  @override
  String get insightsStages => 'Evreler';

  @override
  String insightsStagesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gece',
      one: '1 gece',
    );
    return '$_temp0 · ortalama gece';
  }

  @override
  String get insightsSleepDebt => 'Uyku borcu';

  @override
  String get insightsDebtLastDays => 'son 14 gün';

  @override
  String get insightsDebtOverLastDays => 'son 14 günde';

  @override
  String get insightsDebtOverTheseDays => 'bu 14 günde';

  @override
  String insightsDebtSemanticLastDays(String debt) {
    return 'Son 14 gündeki uyku borcu: $debt';
  }

  @override
  String insightsDebtSemanticPeriod(String period, String debt) {
    return '$period dönemindeki uyku borcu: $debt';
  }

  @override
  String insightsDebtNote(String goal) {
    return '$goal altında kalan her gece borcu artırır; üstünde kalan her gece bir kısmını öder.';
  }

  @override
  String get insightsFactors => 'Etkenler';

  @override
  String get insightsLast90Days => 'son 90 gün';

  @override
  String get insightsFactorsWaiting =>
      'Bir etken, son 90 günde onunla 5 ve onsuz 5 gece olduğunda görünür.';

  @override
  String get insightsFactorsIntro =>
      'Her birinin olduğu gecelerin, olmadığı gecelerinle kıyası. Bir neden değil, yalnızca olanlar.';

  @override
  String get insightsFactorBarsScore =>
      'Çubuklar: o gecelerdeki puan, olmadığı gecelerle kıyasla. Okumak için birine dokun.';

  @override
  String get insightsFactorBarsTimeAsleep =>
      'Çubuklar: o gecelerdeki uyku dakikaları, olmadığı gecelerle kıyasla. Okumak için birine dokun.';

  @override
  String get insightsFactorActiveDay => 'Aktif gün';

  @override
  String get insightsFactorWorkout => 'Antrenman';

  @override
  String get insightsFactorLateWorkout => 'Geç antrenman';

  @override
  String get insightsTagCaffeineLate => 'Geç kafein';

  @override
  String get insightsTagAlcohol => 'Alkol';

  @override
  String get insightsTagLateMeal => 'Geç yemek';

  @override
  String get insightsTagExercise => 'Egzersiz';

  @override
  String get insightsTagStress => 'Stres';

  @override
  String get insightsTagScreenInBed => 'Yatakta ekran';

  @override
  String get insightsTagNap => 'Şekerleme';

  @override
  String get insightsTagUnwell => 'Rahatsızlık';

  @override
  String get insightsTagInSentenceCaffeineLate => 'geç kafein';

  @override
  String get insightsTagInSentenceAlcohol => 'alkol';

  @override
  String get insightsTagInSentenceLateMeal => 'geç yemek';

  @override
  String get insightsTagInSentenceExercise => 'egzersiz';

  @override
  String get insightsTagInSentenceStress => 'stres';

  @override
  String get insightsTagInSentenceScreenInBed => 'yatakta ekran';

  @override
  String get insightsTagInSentenceNap => 'şekerleme';

  @override
  String get insightsTagInSentenceUnwell => 'rahatsızlık';

  @override
  String get insightsNightsWithCaffeineLate => 'geç kafein aldın';

  @override
  String get insightsNightsWithAlcohol => 'alkol aldın';

  @override
  String get insightsNightsWithLateMeal => 'geç yemek yedin';

  @override
  String get insightsNightsWithExercise => 'egzersiz yaptın';

  @override
  String get insightsNightsWithStress => 'stresliydin';

  @override
  String get insightsNightsWithScreenInBed => 'yatakta ekrana baktın';

  @override
  String get insightsNightsAfterNap => 'öncesinde şekerleme yaptın';

  @override
  String get insightsNightsWhenUnwell => 'kendini iyi hissetmedin';

  @override
  String get insightsNightsAfterActiveDay => 'öncesinde aktif bir gün geçirdin';

  @override
  String get insightsNightsAfterWorkout => 'öncesinde antrenman yaptın';

  @override
  String get insightsNightsAfterLateWorkout => 'öncesinde geç antrenman yaptın';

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
      other: '$count gece $nights; bu gecelerde',
      one: '1 gece $nights; o gece',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'puanın $points daha düşüktü',
      'higher': 'puanın $points daha yüksekti',
      'other': 'puanın aynıydı',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': '$duration daha az uyudun',
      'more': '$duration daha fazla uyudun',
      'other': 'aynı süre uyudun',
    });
    return '$_temp0 $_temp1 ve $_temp2.';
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
      other: '$count gece $nights; bu gecelerde',
      one: '1 gece $nights; o gece',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'puanın $points daha düşüktü',
      'higher': 'puanın $points daha yüksekti',
      'other': 'puanın aynıydı',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': '$duration daha az uyudun',
      'more': '$duration daha fazla uyudun',
      'other': 'aynı süre uyudun',
    });
    return 'Kaynak: $source. $_temp0 $_temp1 ve $_temp2.';
  }

  @override
  String insightsFactorProgressWith(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total gece',
      one: '1 gece',
    );
    return 'Olduğu: $count/$_temp0';
  }

  @override
  String insightsFactorProgressWithout(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total gece',
      one: '1 gece',
    );
    return 'Olmadığı: $count/$_temp0';
  }

  @override
  String insightsGatheringOne(String first) {
    return '$first için hâlâ gece toplanıyor.';
  }

  @override
  String insightsGatheringTwo(String first, String second) {
    return '$first ve $second için hâlâ gece toplanıyor.';
  }

  @override
  String insightsGatheringMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count etiket daha',
      one: '1 etiket daha',
    );
    return '$first, $second ve $_temp0 için hâlâ gece toplanıyor.';
  }

  @override
  String get journalTitle => 'Günlük';

  @override
  String get journalAddNight => 'Gece ekle';

  @override
  String get journalDeleteFailed => 'Gece silinemedi. Tekrar dene.';

  @override
  String get journalLoadFailedTitle => 'Gecelerin açılamadı';

  @override
  String get journalLoadFailedMessage => 'Bu telefonda bir şeyler ters gitti.';

  @override
  String get journalTryAgain => 'Tekrar dene';

  @override
  String get journalEmptyTitle => 'Henüz gece yok';

  @override
  String get journalEmptyMessage =>
      'Gecelerin her sabah bir tane olmak üzere burada toplanacak.';

  @override
  String journalMonthAverages(int score, String duration) {
    return 'Ort. $score · $duration';
  }

  @override
  String get journalDelete => 'Sil';

  @override
  String get journalManual => 'Elle';

  @override
  String get journalEditNight => 'Geceyi düzenle';

  @override
  String get journalAddNightMessage =>
      'Yatış ve uyanma saatleri kısmi bir puan verir.';

  @override
  String get journalEditNightMessage => 'Senin eklediğin · kısmi puan';

  @override
  String get journalSave => 'Kaydet';

  @override
  String get journalDeleteNight => 'Geceyi sil';

  @override
  String get journalWakeNotAfterBed =>
      'Uyanma saati yatış saatinden sonra olmalı';

  @override
  String journalTooLong(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Bir gece en fazla $hours saat olabilir',
      one: 'Bir gece en fazla 1 saat olabilir',
    );
    return '$_temp0';
  }

  @override
  String get journalInFuture => 'Bu gece henüz bitmedi';

  @override
  String get journalWokeUpOn => 'Uyandığın gün';

  @override
  String journalDayTaken(String day) {
    return '$day için zaten bir gecen var';
  }

  @override
  String get journalOpenIt => 'Aç';

  @override
  String get journalBedTime => 'Yatış saati';

  @override
  String get journalWakeTime => 'Uyanma saati';

  @override
  String journalInBed(String duration) {
    return 'Yatakta $duration';
  }

  @override
  String get journalSaveFailed => 'Gece kaydedilemedi. Tekrar dene.';

  @override
  String get journalWokeUpOnMessage => 'Gece, uyandığın güne aittir.';

  @override
  String get journalDone => 'Bitti';

  @override
  String get journalToday => 'Bugün';

  @override
  String get journalYesterday => 'Dün';

  @override
  String get languageTitle => 'Dil';

  @override
  String get languagePhone => 'Telefonun dili';

  @override
  String languagePhoneNow(String language) {
    return 'Telefonun dili ($language)';
  }

  @override
  String get languageSaveFailed => 'Dil kaydedilemedi.';

  @override
  String get nightTagCaffeineLate => 'Geç kafein';

  @override
  String get nightTagAlcohol => 'Alkol';

  @override
  String get nightTagLateMeal => 'Geç yemek';

  @override
  String get nightTagExercise => 'Egzersiz';

  @override
  String get nightTagStress => 'Stres';

  @override
  String get nightTagScreenInBed => 'Yatakta ekran';

  @override
  String get nightTagNap => 'Şekerleme';

  @override
  String get nightTagUnwell => 'Rahatsızlık';

  @override
  String get nightTargetsReadFailed => 'Uyku hedeflerin okunamadı.';

  @override
  String get nightTargetsSaveFailed => 'Uyku hedeflerin kaydedilemedi.';

  @override
  String get nightSettingsSection => 'Uyku';

  @override
  String get nightSleepGoal => 'Uyku hedefi';

  @override
  String get nightWakeUpBy => 'En geç uyanma';

  @override
  String nightWakeOutOfRange(String earliest, String latest) {
    return 'Uyanma saati $earliest ile $latest arasında olmalı.';
  }

  @override
  String nightGoalTooLong(String longest) {
    return 'Uyku hedefi en fazla $longest olabilir.';
  }

  @override
  String get nightBed => 'Yatış';

  @override
  String get nightBedSubtitle => 'Hedefine ve akıllı aralığına göre';

  @override
  String get nightSave => 'Kaydet';

  @override
  String nightActivityWakeUpBy(String time) {
    return 'En geç $time uyan';
  }

  @override
  String nightActivitySmartFrom(String time) {
    return '$time itibarıyla akıllı';
  }

  @override
  String get nightActivitySnoozed => 'Ertelendi';

  @override
  String nightActivityRingsAgainAt(String time) {
    return '$time saatinde tekrar çalar';
  }

  @override
  String get nightActivityGoodMorning => 'Günaydın';

  @override
  String nightActivityWakeUpByRangAt(String wake, String rang) {
    return 'En geç $wake uyan · $rang saatinde çaldı';
  }

  @override
  String get nightActivityTapToEnd => 'Geceyi bitirmek için dokun';

  @override
  String nightActivitySnooze(String duration) {
    return '$duration ertele';
  }

  @override
  String get nightActivityStop => 'Durdur';

  @override
  String get onboardingContinue => 'Devam';

  @override
  String get onboardingNotNow => 'Şimdi değil';

  @override
  String get onboardingTryAgain => 'Tekrar dene';

  @override
  String get onboardingSave => 'Kaydet';

  @override
  String get onboardingBack => 'Geri';

  @override
  String get onboardingHaveAccount => 'Zaten bir hesabım var';

  @override
  String onboardingSystemAsksNext(String system) {
    return 'Sırada $system izin isteyecek.';
  }

  @override
  String get onboardingStoreAppleHealth => 'Apple Health';

  @override
  String get onboardingStoreHealthApp => 'Sağlık';

  @override
  String get onboardingStoreHealthConnect => 'Health Connect';

  @override
  String get onboardingFinishSignInFailed => 'Giriş tamamlanamadı.';

  @override
  String get onboardingWelcomeTitle => 'Uyku, nazikçe ölçülür';

  @override
  String get onboardingWelcomeBody =>
      'Puff gecelerini seninle birlikte öğrenecek. Birkaç soru, sonra bu gece başlıyorsun.';

  @override
  String get onboardingWelcomeStart => 'Başla';

  @override
  String get onboardingReasonsTitle => 'Seni buraya ne getirdi?';

  @override
  String get onboardingReasonsSubtitle =>
      'Uyanların hepsini seç. Planın bunlara göre şekillenir.';

  @override
  String get onboardingReasonFallingAsleep => 'Uykuya dalmak';

  @override
  String get onboardingReasonSleepingThrough => 'Gece boyu deliksiz uyumak';

  @override
  String get onboardingReasonWakingRested => 'Dinlenmiş uyanmak';

  @override
  String get onboardingReasonUnderstandingSleep => 'Uykumu anlamak';

  @override
  String get onboardingReasonSnoring => 'Horlama';

  @override
  String get onboardingFactorsTitle => 'Uykunu ne etkiliyor?';

  @override
  String get onboardingFactorsSubtitle =>
      'Uyanları seç. İpuçların ve Puff\'ın neye kulak vereceği buradan başlar.';

  @override
  String get onboardingFactorStress => 'Stres';

  @override
  String get onboardingFactorSnoring => 'Horlama';

  @override
  String get onboardingFactorLateScreens => 'Geç saatte ekran';

  @override
  String get onboardingFactorIrregularSchedule => 'Düzensiz program';

  @override
  String get onboardingFactorRacingThoughts => 'Durmayan düşünceler';

  @override
  String get onboardingFactorTemperature => 'Sıcaklık';

  @override
  String get onboardingFactorPartner => 'Partner';

  @override
  String get onboardingFactorChildren => 'Çocuklar';

  @override
  String get onboardingFactorPet => 'Evcil hayvan';

  @override
  String get onboardingFactorNoise => 'Gürültü';

  @override
  String get onboardingFactorBathroomBreaks => 'Tuvalet molaları';

  @override
  String get onboardingFactorCaffeine => 'Kafein';

  @override
  String get onboardingFactorAlcohol => 'Alkol';

  @override
  String get onboardingSexTitle => 'Cinsiyetin nedir?';

  @override
  String get onboardingSexSubtitle =>
      'Uyku, hayat boyunca farklı şekillerde değişir. Bu yalnızca analizlerini ayarlar.';

  @override
  String get onboardingSexFemale => 'Kadın';

  @override
  String get onboardingSexMale => 'Erkek';

  @override
  String get onboardingSexNotSaid => 'Belirtmek istemiyorum';

  @override
  String get onboardingAgeTitle => 'Kaç yaşındasın?';

  @override
  String get onboardingAgeSubtitle =>
      'Ne kadar uykuya ihtiyacın olduğu yaşla değişir.';

  @override
  String onboardingAgeUnit(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: 'yaş',
      one: 'yaş',
    );
    return '$_temp0';
  }

  @override
  String get onboardingAgeNotSaid => 'Belirtmek istemiyorum';

  @override
  String get onboardingConsentTitle => 'Uyku verilerin';

  @override
  String get onboardingConsentProcessTitle => 'Neyi işliyoruz';

  @override
  String onboardingConsentProcessBody(String store) {
    return 'Gece nasıl hareket ettiğin ve odanın sesi, cevapların ve izin verirsen $store.';
  }

  @override
  String get onboardingConsentWhereTitle => 'Nereye gidiyor';

  @override
  String get onboardingConsentWhereBody =>
      'Her gece hesabına yedeklenir ve GoodNight\'ın uyku modelini eğitmeye yardımcı olur. “Kayıtları sakla” kapalı olsa bile gecenin seslerinden kısa kayıtlar da eğitime gider. Teknik notlar da gider: uygulamanın ne zaman açık olduğu ya da ses çaldığı, aramalar gibi kesintiler ve telefonunun ses düzeyi gibi.';

  @override
  String get onboardingConsentAnalyticsTitle =>
      'Kullanım ve çökme raporları açık';

  @override
  String onboardingConsentAnalyticsBody(String store) {
    return 'Adına değil, rastgele bir kimliğe bağlıdır. Kabul edersen telefonunun ölçtüğü gecelerin sonuçları ve her gecenin kaynağı da eklenir; $store değerleri ya da kayıtlar asla eklenmez. Ayarlar\'dan kapatabilirsin.';
  }

  @override
  String get onboardingConsentAgree => 'Kabul et ve devam et';

  @override
  String get onboardingConsentPolicy => 'Gizlilik politikasını oku';

  @override
  String get onboardingConsentReadOn => 'Okumaya devam et';

  @override
  String get onboardingConsentNotReady =>
      'Hazır değil misin? Kabul edene kadar cevapların bu telefonda kalır.';

  @override
  String get onboardingConsentFailed => 'Onayın kaydedilemedi. Tekrar dene.';

  @override
  String get onboardingHealthPastTitle => 'Geçmiş gecelerin';

  @override
  String onboardingHealthPastBody(String store) {
    return 'GoodNight, $store uygulamasında zaten olan geceleri okur; böylece planın onlardan başlar.';
  }

  @override
  String get onboardingHealthStagesTitle => 'Saatinden gelen evreler';

  @override
  String get onboardingHealthStagesBodyApple =>
      'Yatarken Apple Watch takarsan evreleri ve kalp atış hızı da eklenir.';

  @override
  String get onboardingHealthStagesBodyAndroid =>
      'Yatarken bir saat ya da bileklik takarsan evreleri ve kalp atış hızı da eklenir.';

  @override
  String get onboardingHealthReadOnlyTitle => 'Yalnızca okuma';

  @override
  String get onboardingHealthReadOnlyBody =>
      'Saatin yok mu? GoodNight saat olmadan da çalışır.';

  @override
  String onboardingHealthAllow(String store) {
    return '$store izni ver';
  }

  @override
  String get onboardingSleepSoFarTitle => 'Şimdiye kadarki uykun';

  @override
  String onboardingSleepSoFarSubtitle(String store) {
    return '$store kaynağından. Değiştirmek için bir saate dokun.';
  }

  @override
  String get onboardingSleepSoFarConfirm => 'Doğru görünüyor';

  @override
  String get onboardingUsualSleepTitle => 'Genelde ne zaman uyursun?';

  @override
  String get onboardingUsualSleepSubtitle =>
      'Bunları istediğin zaman değiştirebilirsin.';

  @override
  String onboardingNoHistory(String store) {
    return '$store kaynağında henüz uyku geçmişi yok, o yüzden olağan saatlerinden başla.';
  }

  @override
  String get onboardingBedTime => 'Yatış saati';

  @override
  String get onboardingWakeTime => 'Uyanma saati';

  @override
  String onboardingGoalLine(String goal) {
    return '$goal uyku · hedefin';
  }

  @override
  String get onboardingGoalNote => 'Bunu Ayarlar\'dan değiştirebilirsin.';

  @override
  String onboardingHealthNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Son $count gecen',
      one: 'Son gecen',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSource(String store, String source) {
    return '$store · $source';
  }

  @override
  String get onboardingInBedOnAverage => 'ortalama yatakta';

  @override
  String get onboardingUsualBedTime => 'Olağan yatış saati';

  @override
  String get onboardingUsualWakeTime => 'Olağan uyanma saati';

  @override
  String onboardingChartNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Son $count gece',
      one: 'Son gece',
    );
    return '$_temp0';
  }

  @override
  String onboardingChartSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Son $count gecenin yatış ve uyanma saatleri',
      one: 'Son gecenin yatış ve uyanma saatleri',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSays(String time) {
    return 'Sağlık verisine göre $time. Sana doğru geleni seç.';
  }

  @override
  String onboardingTimeSemantics(String label, String time) {
    return '$label, $time';
  }

  @override
  String get onboardingWatchTitle => 'Yatarken saat takıyor musun?';

  @override
  String onboardingWatchSubtitle(String store) {
    return 'GoodNight onu $store üzerinden okur.';
  }

  @override
  String get onboardingWatchPhoneOnly => 'Hayır, yalnızca telefonum';

  @override
  String get onboardingWatchApple => 'Apple Watch';

  @override
  String get onboardingWatchOther => 'Başka bir saat ya da bileklik';

  @override
  String get onboardingWatchAny => 'Bir saat ya da bileklik';

  @override
  String get onboardingWatchNote =>
      'Saat varsa evreler ondan, sesler telefondan gelir.';

  @override
  String get onboardingTourMorningTitle => 'Her sabah kısa bir tekrar';

  @override
  String get onboardingTourMorningBody =>
      'Gecen birkaç saniyede yeniden oynatılır, ardından rapor yerine oturur.';

  @override
  String get onboardingListeningFailed => 'Odan dinlenemedi.';

  @override
  String get onboardingListeningTitle => 'Hadi odanı dinleyelim';

  @override
  String get onboardingListeningTryIt =>
      'Şimdi dene: bir şey söyle ya da el çırp. Seviyenin yükselişini izle.';

  @override
  String get onboardingListeningAllow => 'Mikrofona izin ver';

  @override
  String get onboardingListeningRefusedTitle => 'Puff odanı duyamıyor';

  @override
  String get onboardingListeningRefusedBody =>
      'Mikrofon olmadan telefon gecelerini duyamaz. Daha sonra Ayarlar\'dan izin verebilirsin.';

  @override
  String get onboardingListeningPrompt => 'Öksür, konuş ya da bir ses çıkar.';

  @override
  String get onboardingRoomLevelUnknown => 'Oda seviyesi bilinmiyor';

  @override
  String onboardingRoomLevel(int level) {
    String _temp0 = intl.Intl.pluralLogic(
      level,
      locale: localeName,
      other: 'Oda seviyesi $level desibel',
      one: 'Oda seviyesi 1 desibel',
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
  String get onboardingOpenSettings => 'Ayarları Aç';

  @override
  String onboardingRoomRests(int level) {
    return 'Odanın sessiz seviyesi $level dB';
  }

  @override
  String get onboardingRoomRestsNote =>
      'Puff gece bunun üzerine çıkanları not eder.';

  @override
  String get onboardingAlarmSaveFailed => 'Alarmın kaydedilemedi.';

  @override
  String get onboardingWakeUpBy => 'En geç uyanma';

  @override
  String onboardingWakeUpBySemantics(String time) {
    return 'En geç $time uyan';
  }

  @override
  String get onboardingWindowOff => 'Kapalı';

  @override
  String onboardingAlarmAtWake(String wake) {
    return 'Saat $wake, derin uykuda olsan bile.';
  }

  @override
  String onboardingAlarmBetween(String from, String wake) {
    return '$from ile $wake arasında, en hafif anında.';
  }

  @override
  String onboardingBedStays(String bed, String goal) {
    return '$goal için yatış saati $bed olarak kalır.';
  }

  @override
  String onboardingBedMoves(String bed, String goal) {
    return 'Yatış saati $bed olur, böylece yine $goal uyursun.';
  }

  @override
  String onboardingNeverAfter(String wake) {
    return 'Asla $wake saatinden sonra değil.';
  }

  @override
  String get onboardingSetAlarm => 'Alarmı kur';

  @override
  String get onboardingWakeSheetMessage =>
      'Akıllı uyandırma daha erken çalabilir, asla daha geç değil.';

  @override
  String onboardingWakeOutOfRange(String earliest, String latest) {
    return 'Uyanma saati $earliest ile $latest arasında olmalı.';
  }

  @override
  String onboardingBedOutOfRange(String earliest, String latest) {
    return 'Yatış saati $earliest ile $latest arasında olmalı.';
  }

  @override
  String get onboardingFirstMixTitle => 'Şimdiye kadar çalan buydu.';

  @override
  String get onboardingFirstMixBody =>
      'Kendine göre ayarla: bir sesi içeri ya da dışarı sürükle, ses düzeyini ayarlamak için ona dokun. Hemen duyarsın ve ilk karışımın olarak kaydedilir.';

  @override
  String get onboardingNudgeOff => 'Yatma hatırlatması kapalı';

  @override
  String get onboardingNudgeTitle => 'Yatmadan önce bir hatırlatma';

  @override
  String onboardingNudgeNoteTitle(String time) {
    return 'Saat $time için sessiz bir not';
  }

  @override
  String onboardingNudgeLeadHalfHour(String bed) {
    return 'Saat $bed yatışından yarım saat önce.';
  }

  @override
  String onboardingNudgeLeadHour(String bed) {
    return 'Saat $bed yatışından bir saat önce.';
  }

  @override
  String onboardingNudgeLeadMinutes(int minutes, String bed) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Saat $bed yatışından $minutes dakika önce.',
      one: 'Saat $bed yatışından 1 dakika önce.',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNudgeOnlyTitle => 'Yalnızca bu';

  @override
  String get onboardingNudgeOnlyBody =>
      'Haber yok, teklif yok. Yalnızca kurduğun hatırlatma.';

  @override
  String get onboardingNudgeChangeTitle => 'Değiştirmek senin elinde';

  @override
  String get onboardingNudgeChangeBody =>
      'İstediğin zaman Ayarlar\'dan taşı ya da kapat.';

  @override
  String get onboardingNudgeAllow => 'Bildirimlere izin ver';

  @override
  String get onboardingNudgeDeclined =>
      'Şimdilik hatırlatma yok. İstediğin zaman Ayarlar › Bildirimler\'den açabilirsin.';

  @override
  String get onboardingNudgeOffTitle => 'Bildirimler kapalı';

  @override
  String onboardingNudgeOffBody(String system, String time) {
    return 'Bildirimleri alarm adımında kapattın. $system Ayarları\'ndan açarsan hatırlatma saat $time gelir.';
  }

  @override
  String get onboardingNudgeTurnOn => 'Aç';

  @override
  String get onboardingLocationRealTitle => 'Gerçek gökyüzü';

  @override
  String get onboardingLocationRealBody =>
      'Bu gecenin manzarası senin gün batımınla kararır, gün doğumunla uyanır.';

  @override
  String get onboardingLocationMorningTitle => 'Sabah ışığı';

  @override
  String get onboardingLocationMorningBody =>
      'Her sabah güneşin ne zaman doğduğunu söyler, böylece gün ışığını erken yakalayabilirsin.';

  @override
  String get onboardingLocationSeasonsTitle => 'Senin mevsimlerin';

  @override
  String get onboardingLocationSeasonsBody =>
      'Analizler, günlerinin uzunluğunu uykunun yanına koyar.';

  @override
  String get onboardingLocationFromZone => 'Saat diliminden';

  @override
  String get onboardingLocationTitle => 'Kendi gökyüzün';

  @override
  String get onboardingLocationAllow => 'Konuma izin ver';

  @override
  String onboardingLocationPrivacy(String system) {
    return 'Yalnızca kabaca nerede olduğun, ve bu bilgi bu telefonda kalır. Sırada $system izin isteyecek.';
  }

  @override
  String get onboardingLocationRefused =>
      'Bu da olur. Ayarlar › Güneş saatleri daha sonra konumunu kullanabilir.';

  @override
  String onboardingLocationRefusedCity(String city) {
    return 'Bu da olur. Gün doğumu ve gün batımı saat diliminden, $city üzerinden gelecek. Ayarlar › Güneş saatleri daha sonra konumunu kullanabilir.';
  }

  @override
  String onboardingLocationSkyLabel(String month, String dayLength) {
    return '$month · $dayLength';
  }

  @override
  String get onboardingBuildingTitle => 'Planın hazırlanıyor';

  @override
  String get onboardingBuildingBody => 'Cevaplarından, adım adım.';

  @override
  String get onboardingSeeMyPlan => 'Planımı gör';

  @override
  String onboardingPlanTargets(String wake, String goal) {
    return 'Uyanış $wake, $goal uyku';
  }

  @override
  String onboardingPlanTargetsResult(String bed, String lightsOut) {
    return 'yatış $bed, en geç $lightsOut ışıklar kapalı';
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
      other: '$count tane daha',
      one: '1 tane daha',
    );
    return '$first, $second, $third ve $_temp0';
  }

  @override
  String onboardingPlanConcernsResult(int count, String countWord) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'raporun $countWord konuyu da izler',
      two: 'raporun ikisini de izler',
      one: 'raporun bunu izler',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanCountWord(String count) {
    String _temp0 = intl.Intl.selectLogic(count, {
      '3': 'üç',
      '4': 'dört',
      '5': 'beş',
      '6': 'altı',
      '7': 'yedi',
      '8': 'sekiz',
      '9': 'dokuz',
      '10': 'on',
      'other': '$count',
    });
    return '$_temp0';
  }

  @override
  String onboardingPlanRoomResult(int level) {
    return 'Puff $level dB üzerindeki sesleri not eder';
  }

  @override
  String onboardingPlanWatch(int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$source, son $count gece',
      one: '$source, son gece',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanWatchAverage(String asleep) {
    return 'ortalama $asleep';
  }

  @override
  String onboardingPlanWatchAverageGain(String asleep, String gain) {
    return 'ortalama $asleep · kazanılacak $gain';
  }

  @override
  String onboardingPlanSunrise(String time) {
    return 'Bulunduğun yerde gün doğumu $time';
  }

  @override
  String onboardingPlanSmartWindow(String from, String wake) {
    return 'akıllı aralık $from – $wake';
  }

  @override
  String onboardingPlanWakeAt(String wake) {
    return 'uyanış $wake';
  }

  @override
  String get onboardingConcernFallingAsleep => 'uykuya dalmak';

  @override
  String get onboardingConcernWakingAtNight => 'gece uyanmak';

  @override
  String get onboardingConcernWakingTired => 'yorgun uyanmak';

  @override
  String get onboardingConcernSnoring => 'horlama';

  @override
  String get onboardingConcernUnderstandingSleep => 'uykunu anlamak';

  @override
  String get onboardingConcernStress => 'stres';

  @override
  String get onboardingConcernLateScreens => 'geç saatte ekran';

  @override
  String get onboardingConcernIrregularSchedule => 'düzensiz bir program';

  @override
  String get onboardingConcernRacingThoughts => 'durmayan düşünceler';

  @override
  String get onboardingConcernTemperature => 'odanın sıcaklığı';

  @override
  String get onboardingConcernPartner => 'partner';

  @override
  String get onboardingConcernChildren => 'çocuklar';

  @override
  String get onboardingConcernPet => 'evcil hayvan';

  @override
  String get onboardingConcernNoise => 'gürültü';

  @override
  String get onboardingConcernBathroomBreaks => 'tuvalet molaları';

  @override
  String get onboardingConcernCaffeine => 'geç kafein';

  @override
  String get onboardingConcernAlcohol => 'alkol';

  @override
  String get onboardingSummaryChapter => 'BÖLÜM 3 · PLANIN';

  @override
  String get onboardingSummaryTitle => 'Planın';

  @override
  String onboardingSummaryReminder(String time) {
    return 'Saat $time için yatma hatırlatıcısı';
  }

  @override
  String get onboardingStagesApple => 'Apple Watch\'undan evreler';

  @override
  String get onboardingStagesWatch => 'Saatinden evreler';

  @override
  String get onboardingSoundsPhone => 'Telefondan sesler';

  @override
  String get onboardingMovementPhone => 'Şiltedeki telefondan hareket';

  @override
  String get onboardingJournalNights => 'Günlük\'e eklediğin geceler';

  @override
  String get onboardingJournalMicOff =>
      'Mikrofon kapalı, bu yüzden telefon ölçüm yapmaz';

  @override
  String get onboardingEveryNight => 'Her gece';

  @override
  String onboardingGoalPerNight(String goal) {
    return 'Gecede $goal';
  }

  @override
  String onboardingSmartFrom(String time) {
    return '$time itibarıyla akıllı';
  }

  @override
  String get onboardingSignInFailed => 'Giriş yapılamadı.';

  @override
  String get onboardingSignInTitle => 'Gecelerini sakla';

  @override
  String get onboardingSignInBody =>
      'Gecelerin ve aboneliğin hesabınla birlikte kalır; bu telefonda da, bir sonrakinde de.';

  @override
  String get onboardingSignInApple => 'Apple ile giriş yap';

  @override
  String get onboardingSignInGoogle => 'Google ile devam et';

  @override
  String get onboardingSignInEmail => 'E-postayla devam et';

  @override
  String get onboardingSoundsGathering => 'Gecenin sesleri toplanıyor';

  @override
  String get onboardingSoundsOfflineTitle => 'Sesler için bağlantı gerekiyor';

  @override
  String get onboardingSoundsFailedTitle => 'Sesler yüklenemedi';

  @override
  String get onboardingSoundsOfflineBody =>
      'GoodNight gece seslerini bir kez indirir. Sonra çevrimdışı çalar.';

  @override
  String get onboardingSoundsFailedBody =>
      'GoodNight birazdan kendiliğinden tekrar dener.';

  @override
  String onboardingTrialTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'İlk $count gecen ücretsiz',
      one: 'İlk gecen ücretsiz',
    );
    return '$_temp0';
  }

  @override
  String get onboardingTrialTonight => 'Bu gece';

  @override
  String onboardingTrialNight(int night) {
    return '$night. gece';
  }

  @override
  String get onboardingTrialOpensTitle => 'Bu gece: her şey açılıyor';

  @override
  String get onboardingTrialOpensLine => 'Bugün hiçbir şey ödemiyorsun.';

  @override
  String onboardingTrialReminderTitle(int night) {
    return '$night. gece: sana hatırlatırız';
  }

  @override
  String get onboardingTrialReminderLine => 'Bitmeden iki gün önce bir not.';

  @override
  String get onboardingTrialCheckDate => 'Tarihi Ayarlar\'dan kontrol et.';

  @override
  String onboardingTrialPlanTitle(int night) {
    return '$night. geceden sonra: planın başlar';
  }

  @override
  String get onboardingTrialPlanLine =>
      'Öncesinde istediğin an iptal et, hiçbir ücret alınmaz.';

  @override
  String onboardingTrialTryFor(String price) {
    return '$price ile dene';
  }

  @override
  String onboardingTrialNightsLabel(int count, int reminder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Bu geceden başlayarak $count ücretsiz gece, $reminder. gece bir hatırlatmayla.',
    );
    return '$_temp0';
  }

  @override
  String onboardingTrialNightsLabelNoReminder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bu geceden başlayarak $count ücretsiz gece.',
    );
    return '$_temp0';
  }

  @override
  String get reminderChannelName => 'Yatma saati hatırlatıcısı';

  @override
  String get reminderChannelDescription =>
      'Hedef yatma saatinden önce küçük bir not.';

  @override
  String get reminderNotificationTitle => 'Gevşeme zamanı';

  @override
  String reminderNotificationBody(String time, String goal) {
    return '$time gibi yatarsan $goal hedefin tutar.';
  }

  @override
  String get reminderUnreadable =>
      'Yatma saati hatırlatıcısı okunamadı. Varsayılan gösteriliyor.';

  @override
  String get reminderNotSaved => 'Yatma saati hatırlatıcısı kaydedilemedi.';

  @override
  String get reminderSection => 'Bildirimler';

  @override
  String get reminderTitle => 'Yatma saati hatırlatıcısı';

  @override
  String get reminderOff => 'Kapalı';

  @override
  String get reminderNotificationsOff =>
      'Bildirimler kapalı: hatırlatıcı gösterilemez.';

  @override
  String reminderSheetMessage(String time) {
    return '$time yatışından önce; uyanma saatine ve uyku hedefine göre.';
  }

  @override
  String reminderAt(String time) {
    return 'Saat $time';
  }

  @override
  String get reminderRemindMe => 'Hatırlat';

  @override
  String reminderLeadBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes dk önce',
      one: '1 dk önce',
    );
    return '$_temp0';
  }

  @override
  String get reminderRefusedTitle => 'Bildirimler kapalı';

  @override
  String reminderRefusedMessage(String system) {
    return 'Hatırlatıcın açık ama bildirimlere izin verilene kadar $system onu göstermeyecek.';
  }

  @override
  String get reminderTurnOn => 'Aç';

  @override
  String get reminderNotNow => 'Şimdi değil';

  @override
  String get reviewTitle => 'GoodNight\'ı sevdin mi?';

  @override
  String get reviewMessage =>
      'Cevabın uygulamayı geliştirmemize yardımcı olur.';

  @override
  String get reviewYes => 'Evet!';

  @override
  String get reviewNo => 'Pek değil';

  @override
  String get reviewClose => 'Kapat';

  @override
  String get reviewThanksTitle => 'Söylediğin için teşekkürler';

  @override
  String get reviewThanksMessage =>
      'Neyi geliştirmemiz gerektiğini yaz, inceleyelim.';

  @override
  String get reviewWriteToUs => 'Bize yaz';

  @override
  String get soundsSettingsUnreadable =>
      'Kayıtları sakla ayarı okunamadı. Varsayılan gösteriliyor.';

  @override
  String get soundsSettingsNotSaved => 'Kayıtları sakla ayarı kaydedilemedi.';

  @override
  String get soundsSettingsSection => 'Gece sesleri';

  @override
  String get soundsSaveClips => 'Kayıtları sakla';

  @override
  String get soundsSaveClipsSubtitle =>
      'Her durumda sesler not edilir ve kayıtlar GoodNight\'ı eğitmek için gönderilir';

  @override
  String get soundsQuestionsTitle => 'Puff\'ın öğrenmesine yardım et';

  @override
  String soundsQuestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Emin olamadığımız üç ses var.',
      two: 'Emin olamadığımız iki ses var.',
      one: 'Emin olamadığımız bir ses var.',
    );
    return '$_temp0';
  }

  @override
  String get soundsStopClip => 'Kaydı durdur';

  @override
  String get soundsPlayClip => 'Kaydı çal';

  @override
  String get soundsQuestionsThanks =>
      'Teşekkürler! Bu, Puff\'ın öğrenmesine yardımcı olur.';

  @override
  String get soundsYes => 'Evet';

  @override
  String get soundsNo => 'Hayır';

  @override
  String get soundsWhatWasIt => 'Neydi?';

  @override
  String get soundsSomethingElse => 'Başka bir şey';

  @override
  String get soundsAskSnoring => 'Bu horlama mıydı?';

  @override
  String get soundsAskCough => 'Bu öksürük müydü?';

  @override
  String get soundsAskSpeech => 'Bu konuşma mıydı?';

  @override
  String get soundsAskNoise => 'Bu yüksek bir gürültü müydü?';

  @override
  String get soundsKindSnoring => 'Horlama';

  @override
  String get soundsKindCough => 'Öksürük';

  @override
  String get soundsKindSpeech => 'Konuşma';

  @override
  String get soundsKindNoise => 'Yüksek gürültü';

  @override
  String soundsSeconds(int seconds) {
    return '$seconds sn';
  }

  @override
  String soundsGroupLine(String kind, String amount) {
    return '$kind · $amount';
  }

  @override
  String soundsGroupLineUnknown(String kind, String amount) {
    return '$kind · $amount · türü bilinmiyor';
  }

  @override
  String get soundsChipAll => 'Tümü';

  @override
  String get soundsChipNoise => 'Gürültü';

  @override
  String get soundsNoClipsSnoring => 'Horlama kaydı kalmadı.';

  @override
  String get soundsNoClipsCough => 'Öksürük kaydı kalmadı.';

  @override
  String get soundsNoClipsSpeech => 'Konuşma kaydı kalmadı.';

  @override
  String get soundsNoClipsNoise => 'Yüksek gürültü kaydı kalmadı.';

  @override
  String get soundsNoneSnoring => 'Horlama duyulmadı.';

  @override
  String get soundsNoneCough => 'Öksürük duyulmadı.';

  @override
  String get soundsNoneSpeech => 'Konuşma duyulmadı.';

  @override
  String get soundsNoneNoise => 'Yüksek gürültü duyulmadı.';

  @override
  String soundsSpan(String from, String to) {
    return '$from–$to';
  }

  @override
  String get soundsPageTitle => 'Gece sesleri';

  @override
  String get soundsDeleteFailed => 'Kayıt silinemedi. Tekrar dene.';

  @override
  String get soundsNightGoneTitle => 'Bu gece artık yok';

  @override
  String get soundsNightGoneMessage => 'Silinmiş olabilir.';

  @override
  String get soundsBack => 'Geri';

  @override
  String get soundsNightFailedTitle => 'Gece açılamadı';

  @override
  String get soundsNightFailedMessage => 'Geri dönüp tekrar dene.';

  @override
  String soundsHeaderClips(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count kayıt',
      one: '$night · 1 kayıt',
    );
    return '$_temp0';
  }

  @override
  String soundsHeaderSounds(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count ses',
      one: '$night · 1 ses',
    );
    return '$_temp0';
  }

  @override
  String get soundsClipsOff =>
      '“Kayıtları sakla” kapalı, bu yüzden bu sesler çalınamaz.';

  @override
  String get soundsSettingsLink => 'Ayarlar';

  @override
  String soundsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ses daha.',
      one: '1 ses daha.',
    );
    return '$_temp0';
  }

  @override
  String get soundsPlay => 'Çal';

  @override
  String get soundsDelete => 'Sil';

  @override
  String soundsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ses silindi',
      one: 'Kayıt silindi',
    );
    return '$_temp0';
  }

  @override
  String get soundsUndo => 'Geri al';

  @override
  String soundsClipPlace(String time, int index, int total) {
    return '$time · $index/$total';
  }

  @override
  String get soundsClipNotPlayed => 'Bu kayıt çalınamadı.';

  @override
  String soundsDeleteSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sesi sil',
      one: 'Sil',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTitle => 'Sesler';

  @override
  String soundsCardShaded(String spans) {
    return 'Gölgeli alanlar: seslerin çalıyordu, $spans.';
  }

  @override
  String soundsCardPlayedSpan(String from, String to) {
    return '$from – $to';
  }

  @override
  String get soundsCardAllNight =>
      'Seslerin bütün gece çaldı, bu yüzden gecenin sesleri dinlenmedi.';

  @override
  String get soundsCardListen => 'Geceyi dinle';

  @override
  String get soundsCardSee => 'Gecenin seslerini gör';

  @override
  String soundsCardClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kayıt',
      one: '1 kayıt',
    );
    return '$_temp0';
  }

  @override
  String soundsCardSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ses',
      one: '1 ses',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardNone => 'Yok';

  @override
  String get soundsCardWearable =>
      'Horlama ve konuşmayı duymak için geceyi Bu gece sekmesinden, telefon yataktayken başlat.';

  @override
  String get soundsCardQuiet =>
      'Sessiz bir gece. Horlama, öksürük ya da konuşma duyulmadı.';

  @override
  String get soundsCardSnoring => 'Horlama';

  @override
  String soundsCardCoughs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Öksürük',
      one: 'Öksürük',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTalking => 'Konuşma';

  @override
  String soundsCardNoises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Yüksek gürültü',
      one: 'Yüksek gürültü',
    );
    return '$_temp0';
  }

  @override
  String soundsCardCount(String value, String label) {
    return '$value $label';
  }

  @override
  String get soundsActivityPause => 'Duraklat';

  @override
  String get soundsActivityPlay => 'Oynat';

  @override
  String get soundsActivityStop => 'Durdur';

  @override
  String get soundscapeMixSaved => 'Karışım kaydedildi.';

  @override
  String get soundscapeMixNotSaved => 'Karışım kaydedilemedi.';

  @override
  String get soundscapeTryAgain => 'Tekrar dene';

  @override
  String get soundscapeNotPlayed => 'Sesler çalınamadı.';

  @override
  String soundscapeNotDownloadedNamed(String name) {
    return '$name indirilemedi.';
  }

  @override
  String get soundscapeNotDownloaded => 'Sesler indirilemedi.';

  @override
  String get soundscapeGettingSounds => 'Sesler getiriliyor';

  @override
  String get soundscapeStopSounds => 'Sesleri durdur';

  @override
  String get soundscapePlaySounds => 'Sesleri çal';

  @override
  String get soundscapeSaveMix => 'Karışımı kaydet';

  @override
  String get soundscapeAllNight => 'Bütün gece';

  @override
  String get soundscapeTimerTitle => 'Sesleri şu süre sonra durdur';

  @override
  String get soundscapeAllSoundsTitle => 'Tüm sesler';

  @override
  String get soundscapeAllSoundsMessage =>
      'Karışımına eklemek için bir sese dokun.';

  @override
  String get soundscapeMixFullLead => 'Karışımın dolu.';

  @override
  String soundscapeMixFullMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'En fazla $count ses alır: yenisini eklemek için halkadan birini çıkar.',
    );
    return '$_temp0';
  }

  @override
  String soundscapeMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes dk kaldı',
      one: '1 dk kaldı',
    );
    return '$_temp0';
  }

  @override
  String soundscapeControlLine(String title, String left) {
    return '$title · $left';
  }

  @override
  String soundscapeGetting(String title) {
    return '$title getiriliyor';
  }

  @override
  String soundscapePause(String title) {
    return '$title duraklat';
  }

  @override
  String soundscapePlay(String title) {
    return '$title çal';
  }

  @override
  String get soundscapeCardTitle => 'Sesler';

  @override
  String soundscapeCardOn(String title, String timer) {
    return 'Sesler: $title, $timer';
  }

  @override
  String soundscapeCardOffLabel(String title) {
    return 'Sesler: $title, kapalı';
  }

  @override
  String get soundscapeCardOff => 'Kapalı';

  @override
  String get soundscapeCardAllNight =>
      'Seslerin bütün gece çalıyor, bu yüzden bu gece sesler dinlenmeyecek.';

  @override
  String get soundscapePageFailedTitle => 'Sesler açılamadı';

  @override
  String get soundscapePageFailedMessage => 'Uygulamayı kapatıp yeniden aç.';

  @override
  String get soundscapePageLabel => 'SESLER';

  @override
  String get soundscapePlaybackChannel => 'Sesler';

  @override
  String get soundscapePlaybackTitle => 'Seslerin çalıyor';

  @override
  String get soundscapeSaveMixTitle => 'Karışımı kaydet';

  @override
  String get soundscapeSaveMixMessage => 'Karışımına bir ad ver.';

  @override
  String get soundscapeRenameMixTitle => 'Karışımı yeniden adlandır';

  @override
  String get soundscapeRenameMixMessage => 'Bu karışıma yeni bir ad ver.';

  @override
  String get soundscapeMixNameLabel => 'Ad';

  @override
  String get soundscapeMixNameSave => 'Kaydet';

  @override
  String get soundscapeMixRename => 'Yeniden adlandır';

  @override
  String get soundscapeMixDelete => 'Sil';

  @override
  String get soundscapeMixDeleted => 'Karışım silindi.';

  @override
  String get soundscapeUndo => 'Geri al';

  @override
  String get soundscapeMixNotDeleted => 'Karışım silinemedi.';

  @override
  String soundscapeMixesFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Kayıtlı $count karışımın var. Yenisini kaydetmek için birini sil.',
    );
    return '$_temp0';
  }

  @override
  String get soundscapeMixOptionsHint => 'Yeniden adlandır veya sil';

  @override
  String get subscriptionPlanMonthly => 'Aylık';

  @override
  String get subscriptionPlanYearly => 'Yıllık';

  @override
  String get subscriptionPlanLifetime => 'Ömür boyu';

  @override
  String subscriptionPerMonth(String price) {
    return '$price/ay';
  }

  @override
  String subscriptionPerYear(String price) {
    return '$price/yıl';
  }

  @override
  String get subscriptionTitle => 'GoodNight\'ı edin';

  @override
  String get subscriptionTitleTrial => 'GoodNight\'ı ücretsiz dene';

  @override
  String get subscriptionSubscribe => 'Abone ol';

  @override
  String subscriptionTryFor(String price) {
    return '$price ile dene';
  }

  @override
  String subscriptionTermsMonthly(String price) {
    return '$price. İptal edilene kadar her ay yenilenir.';
  }

  @override
  String subscriptionTermsYearly(String price) {
    return '$price. İptal edilene kadar her yıl yenilenir.';
  }

  @override
  String subscriptionTermsTrialMonthly(String trial, String price) {
    return '$trial ücretsiz, ardından $price. İptal edilene kadar her ay yenilenir.';
  }

  @override
  String subscriptionTermsTrialYearly(String trial, String price) {
    return '$trial ücretsiz, ardından $price. İptal edilene kadar her yıl yenilenir.';
  }

  @override
  String subscriptionDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün',
      one: '1 gün',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hafta',
      one: '1 hafta',
    );
    return '$_temp0';
  }

  @override
  String subscriptionMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ay',
      one: '1 ay',
    );
    return '$_temp0';
  }

  @override
  String subscriptionYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yıl',
      one: '1 yıl',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTrialChip(String trial) {
    return '$trial ücretsiz';
  }

  @override
  String get subscriptionNoTrial => 'deneme yok';

  @override
  String get subscriptionToday => 'Bugün';

  @override
  String get subscriptionTodayFree => 'Tam erişim, ücretsiz';

  @override
  String subscriptionDay(int day) {
    return '$day. gün';
  }

  @override
  String get subscriptionReminderLine =>
      'Bitmeden iki gün önce sana hatırlatırız';

  @override
  String get subscriptionCheckDate => 'Tarihi Ayarlar\'dan kontrol et';

  @override
  String subscriptionChargeLine(String price) {
    return 'İptal etmezsen $price başlar';
  }

  @override
  String subscriptionTodayPaid(String price) {
    return '$price, tam erişim';
  }

  @override
  String get subscriptionEveryMonth => 'Her ay';

  @override
  String get subscriptionEveryYear => 'Her yıl';

  @override
  String subscriptionRenewsLine(String price) {
    return 'İptal edene kadar $price yenilenir';
  }

  @override
  String subscriptionNothingBefore(int day) {
    return 'İstediğin zaman iptal et. $day. günden önce hiçbir ücret alınmaz.';
  }

  @override
  String get subscriptionCancelInSettings =>
      'Ayarlar\'dan istediğin zaman iptal et.';

  @override
  String subscriptionFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count günlük ücretsiz deneme',
      one: 'ücretsiz bir gün',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count haftalık ücretsiz deneme',
      one: 'ücretsiz bir hafta',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aylık ücretsiz deneme',
      one: 'ücretsiz bir ay',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yıllık ücretsiz deneme',
      one: 'ücretsiz bir yıl',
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
    return '$trialPlan planda $trial var. $plan plan bugün $price ile başlar.';
  }

  @override
  String subscriptionWinBackElsewhere(
    String trialPlan,
    String length,
    String plan,
    String price,
  ) {
    return '$trialPlan planda $length ücretsiz. $plan plan bugün $price ile başlar.';
  }

  @override
  String get subscriptionShieldTitle => 'Ücret alınmaz';

  @override
  String subscriptionShieldLine(int day) {
    return '$day. günden önce';
  }

  @override
  String get subscriptionShieldCancelTitle => 'İptal et';

  @override
  String get subscriptionShieldCancelLine => 'istediğin zaman';

  @override
  String subscriptionShieldRemind(int day, String price, int reminder) {
    return '$day. güne kadar ücretsiz, ardından iptal etmezsen $price. $reminder. gün sana hatırlatırız.';
  }

  @override
  String subscriptionShieldCheckDate(int day, String price) {
    return '$day. güne kadar ücretsiz, ardından iptal etmezsen $price. Tarihi Ayarlar\'dan kontrol et.';
  }

  @override
  String subscriptionShieldFree(int day, String price) {
    return '$day. güne kadar ücretsiz, ardından iptal etmezsen $price.';
  }

  @override
  String subscriptionShieldMonthly(String price) {
    return 'Bugün $price, ardından iptal edene kadar her ay.';
  }

  @override
  String subscriptionShieldYearly(String price) {
    return 'Bugün $price, ardından iptal edene kadar her yıl.';
  }

  @override
  String get subscriptionNothingToRestore =>
      'Geri yüklenecek abonelik bulunamadı.';

  @override
  String get subscriptionNotEntitled =>
      'Satın alımın gerçekleşti ama henüz etkin değil. Geri Yükle\'yi dene.';

  @override
  String get subscriptionPending =>
      'Onay bekleniyor. Onaylanınca GoodNight açılır.';

  @override
  String get subscriptionOffline => 'Çevrimdışısın. Bağlanıp tekrar dene.';

  @override
  String get subscriptionStoreUnavailable =>
      'Bu cihazda satın alma kullanılamıyor.';

  @override
  String get subscriptionPlanUnavailable => 'Bu plan şu anda kullanılamıyor.';

  @override
  String get subscriptionAlreadyOwned =>
      'Bu plana zaten sahipsin. Geri Yükle\'yi dene.';

  @override
  String get subscriptionFailed => 'Bir şeyler ters gitti. Tekrar dene.';

  @override
  String get subscriptionFinishFailed => 'Tamamlanamadı. Tekrar dene.';

  @override
  String get subscriptionTryAgain => 'Tekrar dene';

  @override
  String get subscriptionLastStep => 'Son adım';

  @override
  String get subscriptionLoadFailedTitle => 'Planlar yüklenemedi';

  @override
  String get subscriptionLoadFailedMessage =>
      'Bağlantını kontrol edip tekrar dene.';

  @override
  String get subscriptionRestore => 'Geri yükle';

  @override
  String get subscriptionRestoring => 'Geri yükleniyor…';

  @override
  String get subscriptionTerms => 'Koşullar';

  @override
  String get subscriptionPrivacy => 'Gizlilik';

  @override
  String get subscriptionReminderChannel => 'Ücretsiz dönem hatırlatıcısı';

  @override
  String get subscriptionReminderChannelInfo =>
      'Ücretsiz dönemin bitmeden iki gün önce küçük bir not.';

  @override
  String get subscriptionReminderTitle =>
      'Ücretsiz dönemin iki gün sonra bitiyor';

  @override
  String get subscriptionReminderBody =>
      'Bugün iptal edersen hiçbir ücret alınmaz.';

  @override
  String subscriptionRowTitle(String plan) {
    return 'GoodNight $plan';
  }

  @override
  String subscriptionEnds(String date) {
    return 'Bitiş: $date';
  }

  @override
  String subscriptionFreeUntil(String date) {
    return '$date tarihine kadar ücretsiz';
  }

  @override
  String subscriptionFreeUntilThen(String date, String price) {
    return '$date tarihine kadar ücretsiz, ardından $price';
  }

  @override
  String subscriptionRenews(String date) {
    return 'Yenileme: $date';
  }

  @override
  String subscriptionRenewsAt(String date, String price) {
    return 'Yenileme: $date, $price';
  }

  @override
  String get subscriptionBillingIssue =>
      'Mağazan son ödemeyi alamadı. Aboneliği yönet bölümünden güncelle.';

  @override
  String get subscriptionManageFailed =>
      'Mağazanın abonelikler sayfası açılamadı.';

  @override
  String get subscriptionSection => 'Abonelik';

  @override
  String get subscriptionManage => 'Aboneliği yönet';

  @override
  String get subscriptionDeleteTitle => 'Etkin bir aboneliğin var';

  @override
  String get subscriptionDeleteMessage =>
      'Hesabını silmek aboneliğini iptal etmez. Sen mağazandan iptal edene kadar mağazan ücret almaya devam eder.';

  @override
  String get subscriptionDeleteContinue => 'Silmeye devam et';

  @override
  String subscriptionStartFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ücretsiz günü başlat',
      one: 'Ücretsiz günü başlat',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ücretsiz haftayı başlat',
      one: 'Ücretsiz haftayı başlat',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ücretsiz ayı başlat',
      one: 'Ücretsiz ayı başlat',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ücretsiz yılı başlat',
      one: 'Ücretsiz yılı başlat',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tam erişim, $count gün ücretsiz',
      one: 'Tam erişim, bir gün ücretsiz',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tam erişim, $count hafta ücretsiz',
      one: 'Tam erişim, bir hafta ücretsiz',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tam erişim, $count ay ücretsiz',
      one: 'Tam erişim, bir ay ücretsiz',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tam erişim, $count yıl ücretsiz',
      one: 'Tam erişim, bir yıl ücretsiz',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWinBackChip(String length) {
    return 'Tekrar hoş geldin · $length ücretsiz';
  }

  @override
  String subscriptionNothingBeforeDate(String date) {
    return 'İstediğin zaman iptal et. $date tarihinden önce hiçbir ücret alınmaz.';
  }

  @override
  String subscriptionShieldLineDate(String date) {
    return '$date tarihinden önce';
  }

  @override
  String subscriptionShieldRemindDate(
    String date,
    String price,
    String reminder,
  ) {
    return '$date tarihine kadar ücretsiz, ardından iptal etmezsen $price. $reminder tarihinde sana hatırlatırız.';
  }

  @override
  String subscriptionShieldCheckSettingsDate(String date, String price) {
    return '$date tarihine kadar ücretsiz, ardından iptal etmezsen $price. Tarihi Ayarlar\'dan kontrol et.';
  }

  @override
  String subscriptionShieldFreeDate(String date, String price) {
    return '$date tarihine kadar ücretsiz, ardından iptal etmezsen $price.';
  }

  @override
  String sunUpSince(String time) {
    return 'Güneş $time itibarıyla doğmuş durumda.';
  }

  @override
  String sunUpSinceAbout(String time) {
    return 'Güneş yaklaşık $time itibarıyla doğmuş durumda.';
  }

  @override
  String sunSunriseAt(String time) {
    return 'Gün doğumu: $time.';
  }

  @override
  String sunSunriseAtAbout(String time) {
    return 'Gün doğumu: yaklaşık $time.';
  }

  @override
  String get sunDaylightNow =>
      'Şimdi on dakika gün ışığı almak bu gece uyumana yardımcı olur.';

  @override
  String get sunDaylightSoon =>
      'Gün doğumundan kısa süre sonra on dakika gün ışığı almak bu gece uyumana yardımcı olur.';

  @override
  String get sunSection => 'Güneş ve gökyüzü';

  @override
  String get sunEstimated => 'Güneş saatleri tahminidir.';

  @override
  String get sunAllowLocationMessage =>
      'Kendi gün doğumun ve gün batımın için konuma izin ver.';

  @override
  String get sunAllowLocation => 'Konuma izin ver';

  @override
  String get sunTimes => 'Güneş saatleri';

  @override
  String get sunNotKnownYet => 'Henüz bilinmiyor';

  @override
  String get sunUpAllDay => 'Güneş gün boyu batmıyor';

  @override
  String get sunDownAllDay => 'Güneş gün boyu doğmuyor';

  @override
  String sunAllDayFromTimeZone(String times) {
    return '$times, saat diliminden';
  }

  @override
  String sunTimesFromTimeZone(String sunrise, String sunset) {
    return 'Yaklaşık $sunrise ve $sunset, saat diliminden';
  }

  @override
  String get sunFromLocation => 'Konumundan';

  @override
  String sunTimesValue(String sunrise, String sunset) {
    return '$sunrise · $sunset';
  }

  @override
  String get tonightGoodMorning => 'Günaydın';

  @override
  String get tonightGoodAfternoon => 'İyi günler';

  @override
  String get tonightGoodEvening => 'İyi akşamlar';

  @override
  String get tonightCheckIn => 'Kendini yokla';

  @override
  String get tonightSeeNight => 'Gecemi gör';

  @override
  String get tonightStartSleep => 'Uykuyu başlat';

  @override
  String tonightSourceAppleWatch(String source) {
    return 'Apple Watch · $source üzerinden';
  }

  @override
  String tonightSourceWatch(String source) {
    return 'Saatin · $source üzerinden';
  }

  @override
  String get tonightTitle => 'Bu gece';

  @override
  String tonightLastNightScore(int score) {
    return 'Dün gece $score';
  }

  @override
  String get tonightAllowMicrophone => 'Mikrofona izin ver';

  @override
  String tonightNoPhoneWatch(String link) {
    return 'Gecelerin saatinden geliyor. Telefonla da ölçmek için: $link.';
  }

  @override
  String tonightNoPhoneJournal(String link) {
    return 'Gecelerin Günlük\'ten geliyor. Telefonla ölçmek için: $link.';
  }

  @override
  String get tonightLastNight => 'Dün gece';

  @override
  String tonightTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get tonightAsleep => 'uyku';

  @override
  String get tonightInBed => 'yatakta';

  @override
  String get tonightToFallAsleep => 'uykuya dalma';

  @override
  String get tonightEstimated => 'Telefondan tahmin edildi';

  @override
  String get tonightTargetsSaveFailed => 'Uyku hedeflerin kaydedilemedi.';

  @override
  String get tonightBedSheetTitle => 'Yatış saati';

  @override
  String tonightBedOutOfRange(String earliest, String latest) {
    return 'Yatış saati $earliest ile $latest arasında olmalı.';
  }

  @override
  String get tonightSave => 'Kaydet';

  @override
  String get trackedNightWakeUpBy => 'En geç uyanma';

  @override
  String trackedNightWakeUpByTime(String time) {
    return 'En geç $time uyan';
  }

  @override
  String get trackedNightAlarmOff => 'Kapalı';

  @override
  String get trackedNightAlarmTonight => 'Bu gece alarm';

  @override
  String get trackedNightWindowOff => 'Kapalı';

  @override
  String trackedNightAlarmTooLate(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Başlattıktan en fazla $hours saat sonra çalabilir.',
      one: 'Başlattıktan en fazla 1 saat sonra çalabilir.',
    );
    return '$_temp0';
  }

  @override
  String trackedNightSmartWindow(String from, String wake) {
    return '$from ile $wake arasında, en hafif anında.';
  }

  @override
  String get trackedNightAlarmNotificationsOff =>
      'Bildirimler kapalı: Ertele ve Durdur yalnızca uygulamada.';

  @override
  String get trackedNightNoAlarmTonight =>
      'Bu gece alarm yok. Sabah geceyi kendin bitir.';

  @override
  String get trackedNightWakeSheetMessage =>
      'Akıllı uyandırma daha erken çalabilir, asla daha geç değil.';

  @override
  String trackedNightWakeTooLate(int hours, String latest) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other:
          'Başlattıktan en fazla $hours saat sonra çalabilir. Şu an en geç saat $latest.',
      one:
          'Başlattıktan en fazla 1 saat sonra çalabilir. Şu an en geç saat $latest.',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightSave => 'Kaydet';

  @override
  String get trackedNightCheckInOpenFailedTitle => 'Gece açılamadı';

  @override
  String get trackedNightCheckInOpenFailedMessage => 'Geri dönüp tekrar dene.';

  @override
  String get trackedNightBack => 'Geri';

  @override
  String get trackedNightFinishFailed => 'Gece bitirilemedi. Tekrar dene.';

  @override
  String get trackedNightFinishFailedLater =>
      'Gece bitirilemedi. Tekrar dene ya da geri dön: GoodNight bir sonraki açılışında geceyi bitirir.';

  @override
  String get trackedNightBackToTonight => 'Bu gece\'ye dön';

  @override
  String get trackedNightGoodMorning => 'Günaydın';

  @override
  String get trackedNightHowDoYouFeel => 'Nasıl hissediyorsun?';

  @override
  String trackedNightCheckInNight(String night, String start, String end) {
    return '$night · $start – $end';
  }

  @override
  String get trackedNightNoteLabel => 'Not';

  @override
  String get trackedNightNoteHint =>
      'Gece hakkında bir şey var mı? (isteğe bağlı)';

  @override
  String get trackedNightSeeMyNight => 'Gecemi gör';

  @override
  String get trackedNightTagsTonight => 'Bu gece';

  @override
  String trackedNightTagsHealthSource(String store) {
    return 'Antrenmanlar ve adımlar $store kaynağından gelir.';
  }

  @override
  String get trackedNightTagsTitle => 'Etiketler';

  @override
  String get trackedNightTagsEdit => 'Düzenle';

  @override
  String get trackedNightTagsNone => 'Bu gece için etiket yok.';

  @override
  String trackedNightWorkoutAt(String time) {
    return 'Antrenman $time';
  }

  @override
  String trackedNightWorkoutFrom(String time, String store) {
    return '$time antrenmanı $store kaynağından geldi.';
  }

  @override
  String get trackedNightDone => 'Bitti';

  @override
  String get trackedNightDeleteFailed => 'Gece silinemedi. Tekrar dene.';

  @override
  String get trackedNightAnswerSaveFailed =>
      'Cevabın kaydedilemedi. Tekrar dene.';

  @override
  String get trackedNightTagsSaveFailed =>
      'Etiketler kaydedilemedi. Tekrar dene.';

  @override
  String get trackedNightGoneTitle => 'Bu gece artık yok';

  @override
  String get trackedNightGoneMessage => 'Silinmiş olabilir.';

  @override
  String trackedNightStoppedPartial(String time) {
    return '$time itibarıyla durdu · kısmi gece';
  }

  @override
  String get trackedNightWhy => 'Neden';

  @override
  String get trackedNightSources => 'Kaynaklar';

  @override
  String get trackedNightHowWeMeasure => 'Nasıl ölçüyoruz';

  @override
  String trackedNightInterruptedBanner(String time) {
    return 'GoodNight $time itibarıyla durdu, bu yüzden gecenin geri kalanı ölçülmedi. Yakalayabildikleri bunlar.';
  }

  @override
  String get trackedNightNoMovementTitle => 'Hareket algılanmadı';

  @override
  String get trackedNightNoMovementMessage =>
      'Bu gece telefonu yastığının yanında, şiltenin üzerine, ekranı aşağı bakacak şekilde koy.';

  @override
  String get trackedNightStages => 'Evreler';

  @override
  String trackedNightMeasuredSpan(String start, String end) {
    return '$start – $end ölçüldü';
  }

  @override
  String trackedNightInBed(String duration) {
    return 'Yatakta $duration';
  }

  @override
  String get trackedNightFeltAwful => 'Berbat hissettin';

  @override
  String get trackedNightFeltPoor => 'Kötü hissettin';

  @override
  String get trackedNightFeltOkay => 'İdare eder hissettin';

  @override
  String get trackedNightFeltGood => 'İyi hissettin';

  @override
  String get trackedNightFeltGreat => 'Harika hissettin';

  @override
  String get trackedNightDeleteNight => 'Geceyi sil';

  @override
  String trackedNightAsleepUntil(String time) {
    return '$time saatine kadar uyku';
  }

  @override
  String get trackedNightTimeAsleep => 'Uyku süresi';

  @override
  String get trackedNightFellAsleepIn => 'Uykuya dalma';

  @override
  String get trackedNightNotRecorded => 'Kaydedilmedi';

  @override
  String get trackedNightNeverSettled => 'Hiç dalamadın';

  @override
  String get trackedNightEfficiency => 'Verimlilik';

  @override
  String trackedNightEfficiencyValue(int percent) {
    return '%$percent';
  }

  @override
  String get trackedNightWokeUp => 'Uyanma';

  @override
  String trackedNightAwakenings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kez',
      one: '1 kez',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightLowestHeartRate => 'En düşük kalp atış hızı';

  @override
  String trackedNightHeartRateValue(int rate) {
    return '$rate atım/dk';
  }

  @override
  String get trackedNightHeartRateVariability => 'Kalp atış hızı değişkenliği';

  @override
  String trackedNightHrvValue(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get trackedNightHowWeMeasureMessage =>
      'Telefonun evreleri tahminidir.';

  @override
  String get trackedNightGotIt => 'Anladım';

  @override
  String get trackedNightMovementTitle => 'Hareket';

  @override
  String get trackedNightMovementBody =>
      'Şiltenin üzerindeki telefon dönüşlerini hisseder. Uzun hareketsiz süreler hafif ya da derin uyku sayılır.';

  @override
  String get trackedNightSoundTitle => 'Ses';

  @override
  String get trackedNightSoundBody =>
      'Mikrofon odanın ne kadar gürültülü olduğunu duyar.';

  @override
  String get trackedNightEstimateTitle => 'Bir tahmin, teşhis değil';

  @override
  String get trackedNightEstimateBody =>
      'Telefon REM uykusunu göremez. Kalp atış hızı sensörlü bir saat daha yakından ölçer.';

  @override
  String trackedNightSourcesMessage(String watch, String store) {
    return 'Bu geceyi $watch ölçtü. GoodNight onu $store kaynağından okudu.';
  }

  @override
  String trackedNightSourcesStages(String watch) {
    return 'Kalp atış hızınla ölçen $watch cihazından.';
  }

  @override
  String trackedNightSourcesTimesOnly(String watch) {
    return '$watch uykunun yalnızca saatlerini verdi, evre yok.';
  }

  @override
  String get trackedNightSourcesHeartRateTitle => 'Kalp atış hızı';

  @override
  String trackedNightSourcesHeartRate(String watch, String store) {
    return '$watch cihazından, $store üzerinden okundu.';
  }

  @override
  String get trackedNightSourcesSoundsTitle => 'Sesler';

  @override
  String get trackedNightSourcesSoundsPhone => 'Yatağındaki telefondan.';

  @override
  String get trackedNightSourcesSoundsNone =>
      'Horlama ve konuşmayı duymak için geceyi Bu gece sekmesinden, telefon yataktayken başlat.';

  @override
  String get trackedNightSourcePhoneLowSignal =>
      'Telefon · yalnızca saatler, evre yok';

  @override
  String get trackedNightSourcePhoneTimes => 'Telefon · yalnızca saatler';

  @override
  String get trackedNightSourcePhoneStages => 'Telefon · evreler tahmini';

  @override
  String get trackedNightSourceManual => 'Elle · yalnızca saatler';

  @override
  String trackedNightSourceHealthTimes(String store) {
    return '$store · yalnızca saatler';
  }

  @override
  String trackedNightSourceWatch(String watch, String store) {
    return '$watch · $store üzerinden';
  }

  @override
  String trackedNightSourceWatchTimes(String watch, String store) {
    return '$watch · $store üzerinden · yalnızca saatler';
  }

  @override
  String trackedNightTitle(String weekday) {
    return '$weekday gecesi';
  }

  @override
  String trackedNightOlderTitle(String weekday, String date) {
    return '$date $weekday';
  }

  @override
  String get trackedNightScorePartial => 'Kısmi';

  @override
  String get trackedNightScorePoor => 'Zayıf';

  @override
  String get trackedNightScoreFair => 'Orta';

  @override
  String get trackedNightScoreGood => 'İyi';

  @override
  String get trackedNightScoreGreat => 'Harika';

  @override
  String get trackedNightScoreTooShort => 'Çok kısa';

  @override
  String get trackedNightMicrophoneDenied =>
      'Geceyi ölçmek için Ayarlar\'da mikrofonu aç.';

  @override
  String get trackedNightAlarmUnsupported =>
      'Bu telefon alarm kuramıyor. Bu gece alarmı kapat.';

  @override
  String get trackedNightStartFailed => 'Gece başlatılamadı. Tekrar dene.';

  @override
  String get trackedNightNotificationsOffTitle => 'Bildirimler kapalı';

  @override
  String get trackedNightNotificationsOffMessage =>
      'Alarm yine çalar ama kilitli telefonunda Ertele ya da Durdur görünmez. Alarmı kilit ekranından durdurabilmek için bildirimleri aç.';

  @override
  String get trackedNightTurnOn => 'Aç';

  @override
  String get trackedNightStartAnyway => 'Yine de başlat';

  @override
  String get trackedNightSetupTitle => 'Uyumadan önce';

  @override
  String get trackedNightPlacementTitle => 'Telefon şiltenin üzerinde';

  @override
  String get trackedNightPlacementMessage =>
      'Yastığının yanında, ekranı aşağı bakacak şekilde. Hareketlerini hisseder ve odayı duyar.';

  @override
  String get trackedNightCharging => 'Şarj oluyor. Gece için hazırsın.';

  @override
  String get trackedNightPlugInTitle => 'Şarj aletini tak';

  @override
  String get trackedNightPlugInMessage =>
      'Bütün gece ölçüm yapmak çok pil harcar.';

  @override
  String get trackedNightStart => 'Başlat';

  @override
  String get trackedNightShortTitle => 'Kısa bir gece';

  @override
  String trackedNightShortMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes dakika bir geceyi ölçmek için çok kısa. Silinsin mi?',
      one: '1 dakika bir geceyi ölçmek için çok kısa. Silinsin mi?',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightDiscard => 'Sil';

  @override
  String get trackedNightKeepIt => 'Kalsın';

  @override
  String get trackedNightDiscardFailed => 'Gece silinemedi.';

  @override
  String trackedNightNotKept(String day) {
    return 'Kaydedilmedi: $day için zaten bir gecen var';
  }

  @override
  String get trackedNightNoAlarm => 'Alarm yok';

  @override
  String trackedNightSmartFrom(String time) {
    return '$time itibarıyla akıllı';
  }

  @override
  String trackedNightRingsAgainAt(String time) {
    return '$time saatinde tekrar çalar';
  }

  @override
  String trackedNightWakeUpByRangAt(String wake, String rang) {
    return 'En geç $wake uyan · $rang saatinde çaldı';
  }

  @override
  String trackedNightRangAt(String time) {
    return '$time saatinde çaldı';
  }

  @override
  String get trackedNightSnoozed => 'Ertelendi';

  @override
  String trackedNightSnooze(String duration) {
    return '$duration ertele';
  }

  @override
  String get trackedNightNoSnoozesLeft => 'Erteleme hakkı kalmadı';

  @override
  String get trackedNightHoldToStop => 'Durdurmak için basılı tut';
}
