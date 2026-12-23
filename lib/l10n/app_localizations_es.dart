// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get accountDeleteRemovesData => 'Tus datos en la app';

  @override
  String accountDeleteRemovesSignIn(String email) {
    return 'Tu inicio de sesión ($email)';
  }

  @override
  String get accountDeleteSubscriptionNote =>
      'Esto no cancela tu suscripción: se te sigue cobrando a través de tu tienda de apps hasta que la canceles allí.';

  @override
  String get accountDeleteTitle => 'Eliminar cuenta';

  @override
  String get accountDeleteGuestTitle => 'Eliminar mis datos';

  @override
  String get accountDeleteIntro =>
      'Esto elimina de forma permanente de nuestros servidores, de inmediato:';

  @override
  String get accountDeleteAfter =>
      'Se cerrará tu sesión. Esto no se puede deshacer.';

  @override
  String get accountDeleteAlmostDone =>
      'Casi listo: tus datos se eliminaron, pero tu inicio de sesión todavía no. Vuelve a intentarlo para terminar.';

  @override
  String get accountDeleteFinish => 'Reintentar';

  @override
  String get accountDeleteConfirmTitle => '¿Eliminar todo?';

  @override
  String get accountDeleteConfirmBody =>
      'Tus datos desaparecerán para siempre.';

  @override
  String get accountDeleteConfirmAppleBody =>
      'Tus datos desaparecerán para siempre. Inicia sesión con Apple para confirmar.';

  @override
  String get accountDeleteConfirm => 'Eliminar';

  @override
  String get accountDeleteSignInTitle => 'Confirma que eres tú';

  @override
  String get accountDeletePasswordBody =>
      'Introduce tu contraseña para eliminar tu cuenta.';

  @override
  String get accountDeleteSignInBody =>
      'Vuelve a iniciar sesión para eliminar tu cuenta.';

  @override
  String get accountDeleteSignInGoogleBody =>
      'Vuelve a iniciar sesión con Google para eliminar tu cuenta.';

  @override
  String get accountDeleteSignInAppleBody =>
      'Vuelve a iniciar sesión con Apple para eliminar tu cuenta.';

  @override
  String get accountDeleteSignInOr => 'o';

  @override
  String get accountDeleteUnavailable =>
      'Eliminar cuentas aún no está disponible, así que no se eliminó nada.';

  @override
  String get accountDeleteOffline =>
      'No tienes conexión, así que no se eliminó nada. Conéctate a internet y vuelve a intentarlo.';

  @override
  String get accountDeletePasswordWrong => 'La contraseña es incorrecta';

  @override
  String get accountDeleteOtherAccount =>
      'Esa es otra cuenta. Inicia sesión con la que usas aquí.';

  @override
  String get accountDeleteTooManyRequests =>
      'Demasiados intentos. Inténtalo más tarde';

  @override
  String get accountDeleteFailed =>
      'No se pudieron eliminar tus datos. Vuelve a intentarlo';

  @override
  String get accountPrivacyTitle => 'Privacidad';

  @override
  String get accountPrivacyShareUsage => 'Compartir datos de uso';

  @override
  String get accountPrivacyShareUsageInfo =>
      'Uso, informes de errores y resultados de las noches';

  @override
  String get accountPrivacyPolicy => 'Política de privacidad';

  @override
  String get accountPrivacySaveFailed =>
      'No se pudo guardar tu elección. Vuelve a intentarlo';

  @override
  String get accountDeleteAlmostDoneTitle => 'Casi listo';

  @override
  String get accountDeleteAlmostDoneBody =>
      'tus datos se eliminaron, pero tu inicio de sesión todavía no. Vuelve a intentarlo para terminar.';

  @override
  String get accountKeepNightsTitle => 'Conserva tus noches';

  @override
  String get accountKeepNightsMessage =>
      'Con una cuenta conservas tus noches si cambias de teléfono.';

  @override
  String get accountDeletedTitle => 'Cuenta eliminada';

  @override
  String get accountDeletedMessage =>
      'Tus noches ya no están en este teléfono ni en nuestro servidor.';

  @override
  String get accountDeletedStartAgain => 'Empezar de nuevo';

  @override
  String get accountSettingsTitle => 'Ajustes';

  @override
  String get accountSettingsAccount => 'Cuenta';

  @override
  String get accountSettingsHelp => 'Ayuda';

  @override
  String get accountSettingsHelpFeedback => 'Ayuda y comentarios';

  @override
  String get accountSettingsDataPrivacy => 'Datos y privacidad';

  @override
  String get accountCreate => 'Crear una cuenta';

  @override
  String get accountCreateInfo => 'Conserva tus noches si cambias de teléfono';

  @override
  String get accountSignIn => 'Iniciar sesión';

  @override
  String get accountSignedIn => 'Sesión iniciada';

  @override
  String get accountSignOut => 'Cerrar sesión';

  @override
  String get accountMethodEmail => 'Correo';

  @override
  String get accountShareAnalytics => 'Compartir analíticas de uso';

  @override
  String get accountShareAnalyticsInfoAppleHealth =>
      'Nunca valores de Apple Health ni grabaciones';

  @override
  String get accountShareAnalyticsInfoHealthConnect =>
      'Nunca valores de Health Connect ni grabaciones';

  @override
  String get alarmNotificationTitle => 'Buenos días';

  @override
  String get alarmNotificationSnooze => 'Posponer';

  @override
  String get alarmNotificationStop => 'Detener';

  @override
  String get alarmChannel => 'Alarma';

  @override
  String get alarmSettingsUnreadable =>
      'No se pudieron leer los ajustes de la alarma. Se muestran los predeterminados.';

  @override
  String get alarmSettingsNotSaved =>
      'No se pudieron guardar los ajustes de la alarma.';

  @override
  String get alarmSection => 'Alarma';

  @override
  String get alarmNotificationsOffLead =>
      'Las notificaciones están desactivadas:';

  @override
  String get alarmNotificationsOffMessage =>
      'Posponer y Detener solo en la app.';

  @override
  String get alarmTurnOn => 'Activar';

  @override
  String get alarmSmartWindow => 'Ventana inteligente';

  @override
  String get alarmSmartWindowOff => 'Suena a tu hora de despertar';

  @override
  String get alarmSmartWindowOn => 'Valor inicial de Antes de dormir';

  @override
  String get alarmSmartWindowMessage =>
      'Antes de dormir empieza con este valor cada noche.';

  @override
  String get alarmSnooze => 'Posponer';

  @override
  String get alarmSnoozeMessage => 'Cuánto tarda en volver a sonar.';

  @override
  String get alarmSnoozeLimit => 'Límite de posposiciones';

  @override
  String get alarmSnoozeLimitMessage =>
      'Tras la última posposición, la alarma solo ofrece Detener.';

  @override
  String get alarmOff => 'Ninguna';

  @override
  String get alarmNoLimit => 'Sin límite';

  @override
  String alarmSnoozes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posposiciones',
      one: '1 posposición',
    );
    return '$_temp0';
  }

  @override
  String get announcementsChannelName => 'Novedades de GoodNight';

  @override
  String get announcementsChannelDescription =>
      'Nuevos sonidos, funciones y consejos.';

  @override
  String get appTitle => 'GoodNight';

  @override
  String get appStartFailedTitle => 'No se pudo iniciar';

  @override
  String get appStartFailedMessage =>
      'Revisa tu conexión y vuelve a intentarlo.';

  @override
  String get appTryAgain => 'Reintentar';

  @override
  String get authSignIn => 'Iniciar sesión';

  @override
  String get authSignUp => 'Crear cuenta';

  @override
  String get authSignInWithEmail => 'Iniciar sesión con correo';

  @override
  String get authEmail => 'Correo';

  @override
  String get authPassword => 'Contraseña';

  @override
  String get authForgotPassword => '¿Olvidaste tu contraseña?';

  @override
  String get authSwitchToSignUp => '¿No tienes cuenta? Crea una';

  @override
  String get authSwitchToSignIn => '¿Ya tienes cuenta? Inicia sesión';

  @override
  String get authContinueWithGoogle => 'Continuar con Google';

  @override
  String get authContinueWithApple => 'Continuar con Apple';

  @override
  String get authUseEmail => 'Usar correo';

  @override
  String get authOtherOptions => 'Otras opciones';

  @override
  String get authContinueAsGuest => 'Continuar como invitado';

  @override
  String get authSigningIn => 'Iniciando sesión…';

  @override
  String authTerms(String terms, String privacy) {
    return 'Al continuar, aceptas los $terms y la $privacy.';
  }

  @override
  String get authTermsLink => 'Términos';

  @override
  String get authPrivacyLink => 'Política de privacidad';

  @override
  String get authInvalidEmail => 'Introduce un correo válido';

  @override
  String get authShortPassword => 'Usa al menos 6 caracteres';

  @override
  String get authResetSent => 'Correo para restablecer la contraseña enviado';

  @override
  String get authSignInFailed =>
      'No se completó el inicio de sesión. Vuelve a intentarlo.';

  @override
  String get authLinkFailed =>
      'No se pudo iniciar sesión. Vuelve a intentarlo.';

  @override
  String get authNotNow => 'Ahora no';

  @override
  String get authReplaceGuestTitle => '¿Usar tu cuenta existente?';

  @override
  String get authReplaceGuestBody =>
      'Tus noches en este teléfono se quedan. A partir de ahora se usan los ajustes de la cuenta.';

  @override
  String get authReplaceGuestConfirm => 'Usar cuenta existente';

  @override
  String get authVerifyEmailTitle => 'Revisa tu correo';

  @override
  String get authVerifyEmailBody =>
      'Toca el enlace que te enviamos para terminar de crear tu cuenta. Seguiremos en cuanto se confirme.';

  @override
  String get authSentTo => 'Enviado a';

  @override
  String get authWaitingForVerification => 'Esperando confirmación…';

  @override
  String get authResendEmail => 'Reenviar correo';

  @override
  String authResendIn(String seconds) {
    return 'Reenviar en $seconds s';
  }

  @override
  String get authEmailSent => 'Correo enviado';

  @override
  String get authUseAnotherAccount => 'Usar otro correo';

  @override
  String get authChangeEmailTitle => 'Cambiar correo';

  @override
  String get authChangeEmailBody =>
      'Te enviaremos un enlace nuevo. Tus datos se quedan en esta cuenta.';

  @override
  String get authNewEmail => 'Correo nuevo';

  @override
  String get authSendLink => 'Enviar enlace';

  @override
  String get authSignOutInstead => 'Mejor cerrar sesión';

  @override
  String get authVerificationFailed => 'Algo salió mal. Vuelve a intentarlo.';

  @override
  String get authTooManyEmails =>
      'Espera un minuto antes de enviar otro correo.';

  @override
  String get authErrorWrongCredentials =>
      'El correo o la contraseña son incorrectos';

  @override
  String get authErrorEmailInUse => 'Este correo ya está registrado';

  @override
  String get authErrorWeakPassword => 'La contraseña es demasiado débil';

  @override
  String get authErrorInvalidEmail => 'La dirección de correo no es válida';

  @override
  String get authErrorRecentLogin => 'Vuelve a iniciar sesión para continuar';

  @override
  String get authErrorSignIn =>
      'No se pudo iniciar sesión. Vuelve a intentarlo';

  @override
  String get authErrorGeneric => 'Algo salió mal. Vuelve a intentarlo';

  @override
  String get authSignInWithApple => 'Iniciar sesión con Apple';

  @override
  String get authEmailHint => 'tu@ejemplo.com';

  @override
  String get authPasswordHint => 'Al menos 6 caracteres';

  @override
  String get authOrWithEmail => 'o con tu correo';

  @override
  String get backupNotYet => 'Aún sin copia de seguridad';

  @override
  String get backupJustNow => 'Copia hecha · ahora mismo';

  @override
  String backupMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Copia hecha · hace $minutes min',
      one: 'Copia hecha · hace 1 min',
    );
    return '$_temp0';
  }

  @override
  String backupHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Copia hecha · hace $hours h',
      one: 'Copia hecha · hace 1 h',
    );
    return '$_temp0';
  }

  @override
  String get backupYesterday => 'Copia hecha · ayer';

  @override
  String backupDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Copia hecha · hace $days días',
      one: 'Copia hecha · hace 1 día',
    );
    return '$_temp0';
  }

  @override
  String get backupExport => 'Exportar mis noches';

  @override
  String get backupExportInfo => 'El resumen de cada noche, en CSV y JSON';

  @override
  String get backupDeleteAll => 'Eliminar todas las noches';

  @override
  String get backupDeleteAllTitle => '¿Eliminar todas las noches?';

  @override
  String get backupDeleteAllMessage =>
      'Se borran todas las noches, clips y registros, en este teléfono y en nuestro servidor. Tu cuenta y tus ajustes se quedan.';

  @override
  String get backupDeleteAllFailed =>
      'No se pudieron eliminar todas las noches. Vuelve a intentarlo.';

  @override
  String get backupExportFailed =>
      'No se pudieron exportar tus noches. Vuelve a intentarlo.';

  @override
  String get backupDeletedAll => 'Todas las noches eliminadas';

  @override
  String get captureNotificationChannel => 'Noche';

  @override
  String get captureNotificationTitle => 'Registrando tu noche';

  @override
  String get captureMicrophoneOff => 'El micrófono está desactivado.';

  @override
  String get captureMicrophoneOffMessage =>
      'Sin él no se puede medir la noche.';

  @override
  String get captureAllowMicrophone => 'Permitir micrófono';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonRetry => 'Reintentar';

  @override
  String get coreStageAwake => 'Despierto';

  @override
  String get coreStageRem => 'REM';

  @override
  String get coreStageLight => 'Ligero';

  @override
  String get coreStageDeep => 'Profundo';

  @override
  String coreStageDuration(String stage, String duration) {
    return '$stage $duration';
  }

  @override
  String coreStagesLabel(String summary) {
    return 'Fases del sueño: $summary';
  }

  @override
  String coreStageShare(String stage, String percent, String duration) {
    return '$stage $percent, $duration';
  }

  @override
  String coreSharePercent(int percent) {
    return '$percent %';
  }

  @override
  String corePercent(int percent) {
    return '$percent %';
  }

  @override
  String get coreSoundSnoring => 'Ronquidos';

  @override
  String get coreSoundCough => 'Tos';

  @override
  String get coreSoundTalking => 'Habla';

  @override
  String get coreSoundNoise => 'Ruido';

  @override
  String coreSoundHeard(String sound) {
    return '$sound, detectado';
  }

  @override
  String get coreBed => 'Acostarse';

  @override
  String get coreWake => 'Despertar';

  @override
  String coreNightTime(String name, String time) {
    return '$name $time';
  }

  @override
  String coreNightTimeNote(String name, String time, String note) {
    return '$name $time, $note';
  }

  @override
  String get coreHoldLabel => 'Mantén pulsado para terminar la noche';

  @override
  String get coreHoldHint => 'Mantén para terminar';

  @override
  String get coreHoldDone => 'Buenos días';

  @override
  String get coreHoldKeep => 'Sigue manteniendo…';

  @override
  String get coreClipDelete => 'Eliminar';

  @override
  String coreClipPlayed(String position, String length) {
    return 'Reproducido $position de $length';
  }

  @override
  String get coreClipPrevious => 'Clip anterior';

  @override
  String get coreClipNext => 'Clip siguiente';

  @override
  String get corePause => 'Pausa';

  @override
  String get corePlay => 'Reproducir';

  @override
  String get coreClose => 'Cerrar';

  @override
  String get coreBack => 'Atrás';

  @override
  String get coreSettings => 'Ajustes';

  @override
  String get coreTurnOn => 'Activar';

  @override
  String get corePlacementLabel =>
      'El teléfono sobre el colchón, junto a la almohada, boca abajo';

  @override
  String get coreTabTonight => 'Esta noche';

  @override
  String get coreTabJournal => 'Diario';

  @override
  String get coreTabInsights => 'Análisis';

  @override
  String get coreTabSounds => 'Sonidos';

  @override
  String get coreScoreNone => 'Sin puntuación.';

  @override
  String coreScoreNoneReason(String reason) {
    return 'Sin puntuación. $reason';
  }

  @override
  String coreScore(int score) {
    return 'Puntuación $score';
  }

  @override
  String coreScoreWord(int score, String word) {
    return 'Puntuación $score, $word';
  }

  @override
  String get coreSounds => 'Sonidos';

  @override
  String get coreSoundsNone => 'Sonidos: ninguno';

  @override
  String coreSoundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sonidos: $count durante la noche',
      one: 'Sonidos: 1 durante la noche',
    );
    return '$_temp0';
  }

  @override
  String get corePlayMusic => 'Reproducir música';

  @override
  String get coreMuteMusic => 'Silenciar música';

  @override
  String coreProgressSteps(int done, int steps) {
    return '$done de $steps';
  }

  @override
  String get coreMetricNoValue => 'sin valor';

  @override
  String get coreMetricBetter => 'mejor';

  @override
  String get coreMetricWorse => 'peor';

  @override
  String get coreHours => 'Horas';

  @override
  String get coreMinutes => 'Minutos';

  @override
  String get coreHoursUnit => 'h';

  @override
  String get coreMinutesUnit => 'min';

  @override
  String get coreAmPm => 'a. m. o p. m.';

  @override
  String get coreMoodAwful => 'Fatal';

  @override
  String get coreMoodPoor => 'Mal';

  @override
  String get coreMoodOkay => 'Regular';

  @override
  String get coreMoodGood => 'Bien';

  @override
  String get coreMoodGreat => 'Genial';

  @override
  String get coreMoodLabel => 'Cómo te sientes';

  @override
  String coreTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get coreDeleteNightTitle => '¿Eliminar esta noche?';

  @override
  String coreDeleteNightMessage(String day, String times) {
    return '$day, $times. No se podrá recuperar.';
  }

  @override
  String get coreDeleteNight => 'Eliminar noche';

  @override
  String get coreKeepIt => 'Conservarla';

  @override
  String coreSunsetAt(String time) {
    return 'atardecer $time';
  }

  @override
  String coreSunriseAt(String time) {
    return 'amanecer $time';
  }

  @override
  String coreBpm(int bpm) {
    return '$bpm lpm';
  }

  @override
  String get coreSunset => 'Atardecer';

  @override
  String get coreSunrise => 'Amanecer';

  @override
  String coreSunsetTime(String time) {
    return 'Atardecer $time';
  }

  @override
  String coreSunriseTime(String time) {
    return 'Amanecer $time';
  }

  @override
  String get corePuffIdle => 'Puff, tranquilo';

  @override
  String get corePuffSleepy => 'Puff, con sueño';

  @override
  String get corePuffAsleep => 'Puff, dormido';

  @override
  String get corePuffWaking => 'Puff, despertando';

  @override
  String get corePuffHappy => 'Puff, feliz';

  @override
  String get corePuffConcerned => 'Puff, preocupado';

  @override
  String get corePuffCelebrating => 'Puff, celebrando';

  @override
  String get coreSleepWaveWaves =>
      'El sueño llega en olas, más o menos cada 90 minutos.';

  @override
  String get coreSleepWaveLightDeep =>
      'Ligero, luego profundo y luego ligero otra vez.';

  @override
  String get coreSleepWaveHeavy =>
      'Despertar del sueño profundo es lo que se siente pesado.';

  @override
  String coreSleepWaveWakeUpBy(String time) {
    return 'Te despiertas antes de las $time. La noche sigue su curso.';
  }

  @override
  String coreSleepWaveValley(String time) {
    return 'Una alarma normal a las $time caería en un valle profundo.';
  }

  @override
  String coreSleepWaveWaits(String time) {
    return 'Desde las $time, espera tu momento más ligero.';
  }

  @override
  String get coreSleepWaveEarly =>
      'Un poco antes, en sueño ligero: una mañana mejor, no sueño perdido.';

  @override
  String get coreSleepWaveWhatIf => '¿Y SI…?';

  @override
  String coreSleepWavePlain(String time) {
    return 'Una alarma normal a las $time: aturdido';
  }

  @override
  String get coreSleepWavePlainAlarm => 'una alarma normal';

  @override
  String coreSleepWaveWakeBy(String time) {
    return 'Despertar antes de las $time';
  }

  @override
  String get coreSleepWaveLight => 'ligero';

  @override
  String get coreSleepWaveDeep => 'profundo';

  @override
  String get coreSleepWaveCycle => 'unos 90 min';

  @override
  String get coreTourPhoneRests =>
      'Tu teléfono descansa sobre el colchón, junto a tu almohada.';

  @override
  String get coreTourFeelsBreathing =>
      'Percibe tu respiración tranquila y tus pequeños movimientos.';

  @override
  String get coreTourBecomeStages =>
      'Se convierten en tus fases del sueño: ligero, profundo, despierto.';

  @override
  String get coreTourMicrophone => 'El micrófono también escucha la noche.';

  @override
  String get coreTourSoundsKinds =>
      'Ronquidos, una tos, unas palabras dormido.';

  @override
  String get coreTourEachLands => 'Cada uno aparece en tu noche, a su hora.';

  @override
  String get coreTourBreathing => 'Respiración, movimiento';

  @override
  String get coreTourStages => 'Fases';

  @override
  String get coreTapToSkip => 'Toca para saltar';

  @override
  String get coreTourNightTitle => 'Noche del viernes';

  @override
  String get coreTourScoreWord => 'Buena';

  @override
  String get coreTourSource => 'Teléfono · fases estimadas';

  @override
  String get coreTourHowWeMeasure => 'Cómo medimos';

  @override
  String coreTourInBed(String duration) {
    return '$duration en la cama';
  }

  @override
  String coreClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count clips',
      one: '1 clip',
    );
    return '$_temp0';
  }

  @override
  String get coreTourTimeAsleep => 'Tiempo dormido';

  @override
  String get coreTourFellAsleepIn => 'Te dormiste en';

  @override
  String get coreTourEfficiency => 'Eficiencia';

  @override
  String get coreTourWokeUp => 'Te despertaste';

  @override
  String coreTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count veces',
      one: '1 vez',
    );
    return '$_temp0';
  }

  @override
  String get coreSkip => 'Saltar';

  @override
  String get coreAllSounds => 'Todos los sonidos';

  @override
  String get coreOrbCloseLevel => 'Cerrar su nivel';

  @override
  String get coreOrbSetLevel => 'Ajustar su nivel';

  @override
  String coreOrbDownloading(String name) {
    return '$name, descargando';
  }

  @override
  String coreOrbInMix(String name) {
    return '$name, en tu mezcla';
  }

  @override
  String coreOrbNotInMix(String name) {
    return '$name, no está en tu mezcla';
  }

  @override
  String coreOrbVolume(String name) {
    return 'Volumen de $name';
  }

  @override
  String get coreHowOften => 'Frecuencia';

  @override
  String coreHowOftenOf(int n, int count) {
    return 'Frecuencia, $n de $count';
  }

  @override
  String get feedbackTitle => 'Ayuda y comentarios';

  @override
  String get feedbackMessage => 'Mensaje';

  @override
  String get feedbackMessageHint => 'Cuéntanos qué pasó o qué te gustaría…';

  @override
  String get feedbackEmail => 'Correo para responderte';

  @override
  String get feedbackNote =>
      'Añadimos la versión de la app, tu dispositivo y el ID de tu cuenta para ayudarte más rápido.';

  @override
  String get feedbackSend => 'Enviar';

  @override
  String get feedbackSent => '¡Gracias! Tu mensaje va en camino.';

  @override
  String get feedbackFailed =>
      'No se pudo enviar tu mensaje. Vuelve a intentarlo.';

  @override
  String get feedbackOffline => 'Sin conexión a internet';

  @override
  String get feedbackEmptyMessage => 'Escribe un mensaje primero';

  @override
  String get feedbackBadEmail => 'Introduce un correo válido o déjalo vacío';

  @override
  String get feedbackEmailHint => 'tu@ejemplo.com';

  @override
  String formatMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String formatHours(int hours) {
    return '$hours h';
  }

  @override
  String formatHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get gateUpdateRequiredTitle => 'Hora de actualizar';

  @override
  String get gateUpdateRequiredMessage =>
      'Esta versión de GoodNight ya no es compatible. Actualiza para seguir registrando tus noches.';

  @override
  String get gateUpdate => 'Actualizar';

  @override
  String get gateMaintenanceTitle => 'En mantenimiento';

  @override
  String get gateMaintenanceMessage =>
      'Estamos haciendo algunas mejoras. Vuelve a intentarlo en un rato.';

  @override
  String get gateTryAgain => 'Reintentar';

  @override
  String get gateChecking => 'Comprobando';

  @override
  String get gateUpdateAvailableTitle => 'Hay una nueva versión';

  @override
  String get gateUpdateAvailableMessage =>
      'Actualiza GoodNight para tener las últimas correcciones y mejoras.';

  @override
  String get gateLater => 'Más tarde';

  @override
  String get hapticsNotSaved => 'No se pudo guardar Vibración háptica.';

  @override
  String get hapticsTitle => 'Vibración háptica';

  @override
  String get hapticsSubtitle => 'Toques suaves en los momentos clave';

  @override
  String healthNotReached(String source) {
    return 'No se pudo conectar con $source.';
  }

  @override
  String get healthRowSubtitle => 'Noches de tu reloj';

  @override
  String get healthNotInstalled => 'No instalado';

  @override
  String get healthOff => 'Desactivado';

  @override
  String get healthNoData => 'Aún sin datos';

  @override
  String get healthReading => 'Leyendo';

  @override
  String get healthOpenHealthApp => 'Abrir la app Salud';

  @override
  String get healthOpenHealthConnect => 'Abrir Health Connect';

  @override
  String get healthReadsSleep => 'El sueño y sus fases';

  @override
  String get healthReadsHeart => 'Frecuencia cardíaca y VFC';

  @override
  String get healthReadsBreathing =>
      'Frecuencia respiratoria y oxígeno en sangre';

  @override
  String get healthReadsTemperature => 'Temperatura de la muñeca';

  @override
  String get healthReadsActivity => 'Pasos y entrenamientos';

  @override
  String get healthOnlyReadsHealth =>
      'GoodNight solo lee. Nunca escribe en Salud.';

  @override
  String get healthOnlyReadsHealthConnect =>
      'GoodNight solo lee. Nunca escribe en Health Connect.';

  @override
  String get healthConnectNotInstalled =>
      'Health Connect aún no está en este teléfono.';

  @override
  String get healthGetHealthConnect => 'Obtener Health Connect';

  @override
  String get healthNothingFromHealth => 'Aún no ha llegado nada de Salud.';

  @override
  String get healthNothingFromHealthConnect =>
      'Aún no ha llegado nada de Health Connect.';

  @override
  String get healthNoDataIos =>
      'iOS no les dice a las apps qué permitiste. Si permitiste el sueño, la próxima noche de tu reloj aparecerá aquí por la mañana. Si no llega nada, activa GoodNight en la app Salud.';

  @override
  String get healthNoDataAndroid =>
      'Si la app de tu reloj escribe el sueño en Health Connect, su próxima noche aparecerá aquí por la mañana.';

  @override
  String get healthOffMessage =>
      'Las noches de tu reloj llegan cada mañana con sus fases y, con ellas:';

  @override
  String healthConnect(String source) {
    return 'Conectar $source';
  }

  @override
  String get healthIosAsksNext => 'A continuación, iOS te preguntará.';

  @override
  String get healthHealthConnectAsksNext =>
      'A continuación, Health Connect te preguntará.';

  @override
  String healthLastNight(String source) {
    return 'Anoche, desde $source.';
  }

  @override
  String healthLastNightReadAt(String source, String time) {
    return 'Anoche, desde $source, leída a las $time.';
  }

  @override
  String get insightsTitle => 'Análisis';

  @override
  String get insightsFailedTitle => 'No se pudieron abrir tus noches';

  @override
  String get insightsFailedMessage => 'Algo salió mal en este teléfono.';

  @override
  String get insightsTryAgain => 'Reintentar';

  @override
  String get insightsWeek => 'Semana';

  @override
  String get insightsMonth => 'Mes';

  @override
  String get insightsPreviousWeek => 'Semana anterior';

  @override
  String get insightsPreviousMonth => 'Mes anterior';

  @override
  String get insightsNextWeek => 'Semana siguiente';

  @override
  String get insightsNextMonth => 'Mes siguiente';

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
      other: '$count noches',
      one: '1 noche',
    );
    return '$_temp0';
  }

  @override
  String insightsPeriodNightsAgainst(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count noches',
      one: '1 noche',
    );
    return '$_temp0 · frente a $period';
  }

  @override
  String insightsNightsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tres noches más',
      two: 'Dos noches más',
      one: 'Una noche más',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Solo $count noches esta semana',
      one: 'Solo 1 noche esta semana',
      zero: 'Ninguna noche esta semana',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Solo $count noches este mes',
      one: 'Solo 1 noche este mes',
      zero: 'Ninguna noche este mes',
    );
    return '$_temp0';
  }

  @override
  String get insightsFirstWeekMessage =>
      'Tu primera semana aparecerá aquí después de tres noches.';

  @override
  String get insightsFirstMonthMessage =>
      'Tu primer mes aparecerá aquí después de tres noches.';

  @override
  String get insightsWeekNeedsNights =>
      'Una semana necesita tres noches para aparecer.';

  @override
  String get insightsMonthNeedsNights =>
      'Un mes necesita tres noches para aparecer.';

  @override
  String get insightsScore => 'Puntuación';

  @override
  String get insightsAverage => 'promedio';

  @override
  String get insightsTimeAsleep => 'Tiempo dormido';

  @override
  String get insightsScoreSemantic => 'Puntuación por noche';

  @override
  String insightsScoreSemanticAverage(int average) {
    return 'Puntuación por noche, promedio $average';
  }

  @override
  String get insightsTimeAsleepSemantic =>
      'Tiempo dormido por noche frente a tu objetivo';

  @override
  String get insightsScoreSameWeek => 'Igual que la semana anterior';

  @override
  String get insightsScoreSameMonth => 'Igual que el mes anterior';

  @override
  String insightsScoreChangeWeek(String change) {
    return '$change frente a la semana anterior';
  }

  @override
  String insightsScoreChangeMonth(String change) {
    return '$change frente al mes anterior';
  }

  @override
  String get insightsGoalExact => 'justo tu objetivo';

  @override
  String insightsGoalUnder(String distance, String goal) {
    return '$distance por debajo de tu objetivo de $goal';
  }

  @override
  String insightsGoalOver(String distance, String goal) {
    return '$distance por encima de tu objetivo de $goal';
  }

  @override
  String insightsGoalReached(int reached, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count noches',
      one: '1 noche',
    );
    return '$reached de $_temp0 alcanzaron tu objetivo.';
  }

  @override
  String get insightsBedAndWake => 'Acostarse y despertar';

  @override
  String insightsTargets(String bed, String wake) {
    return 'objetivos $bed – $wake';
  }

  @override
  String insightsClockRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get insightsOnAverage => 'en promedio';

  @override
  String insightsBedWakeSemantic(String bed, String wake) {
    return 'Horas de acostarte y despertar por noche, en promedio de $bed a $wake';
  }

  @override
  String get insightsSunTitle => 'Acostarse, despertar y el sol';

  @override
  String insightsDaylightLength(String length) {
    return 'Luz del día $length';
  }

  @override
  String insightsSunSemantic(String sunset, String sunrise) {
    return 'Horas de acostarte y despertar por noche frente a la luz del día, atardecer $sunset, amanecer $sunrise';
  }

  @override
  String get insightsAsleep => 'Dormido';

  @override
  String get insightsDaylight => 'Luz del día';

  @override
  String get insightsWakeAroundSunrise => 'Te despiertas hacia el amanecer.';

  @override
  String insightsWakeBeforeSunrise(String duration) {
    return 'Te despiertas unos $duration antes del amanecer.';
  }

  @override
  String insightsWakeAfterSunrise(String duration) {
    return 'Te despiertas unos $duration después del amanecer.';
  }

  @override
  String insightsDaysAsLong(String day) {
    return 'Los días duran lo mismo que el $day.';
  }

  @override
  String insightsDaysShorter(String duration, String day) {
    return 'Los días son $duration más cortos que el $day.';
  }

  @override
  String insightsDaysLonger(String duration, String day) {
    return 'Los días son $duration más largos que el $day.';
  }

  @override
  String insightsDayInYear(String day, int year) {
    return '$day de $year';
  }

  @override
  String get insightsRegularity => 'Regularidad';

  @override
  String get insightsBedSpread => 'Variación al acostarte';

  @override
  String get insightsWakeSpread => 'Variación al despertar';

  @override
  String insightsSpreadValue(String duration) {
    return '± $duration';
  }

  @override
  String get insightsSpreadSame => 'Tan constante como antes';

  @override
  String insightsSpreadSteadier(String duration) {
    return '$duration más constante';
  }

  @override
  String insightsSpreadLessSteady(String duration) {
    return '$duration menos constante';
  }

  @override
  String get insightsSpreadNote =>
      'Cuánto se aleja una noche de tu hora promedio, en una noche normal.';

  @override
  String get insightsStages => 'Fases';

  @override
  String insightsStagesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count noches',
      one: '1 noche',
    );
    return '$_temp0 · noche promedio';
  }

  @override
  String get insightsSleepDebt => 'Deuda de sueño';

  @override
  String get insightsDebtLastDays => 'últimos 14 días';

  @override
  String get insightsDebtOverLastDays => 'en los últimos 14 días';

  @override
  String get insightsDebtOverTheseDays => 'en estos 14 días';

  @override
  String insightsDebtSemanticLastDays(String debt) {
    return 'Deuda de sueño en los últimos 14 días: $debt';
  }

  @override
  String insightsDebtSemanticPeriod(String period, String debt) {
    return 'Deuda de sueño en $period: $debt';
  }

  @override
  String insightsDebtNote(String goal) {
    return 'Cada noche por debajo de $goal la aumenta; cada noche por encima la reduce un poco.';
  }

  @override
  String get insightsFactors => 'Factores';

  @override
  String get insightsLast90Days => 'últimos 90 días';

  @override
  String get insightsFactorsWaiting =>
      'Un factor aparece cuando tiene 5 noches con él y 5 sin él en los últimos 90 días.';

  @override
  String get insightsFactorsIntro =>
      'Tus noches con cada uno, frente a tus noches sin él. No es una causa, solo lo que pasó.';

  @override
  String get insightsFactorBarsScore =>
      'Barras: puntuación en esas noches, frente a las noches sin él. Toca una para leerla.';

  @override
  String get insightsFactorBarsTimeAsleep =>
      'Barras: minutos dormido en esas noches, frente a las noches sin él. Toca una para leerla.';

  @override
  String get insightsFactorActiveDay => 'Día activo';

  @override
  String get insightsFactorWorkout => 'Entrenamiento';

  @override
  String get insightsFactorLateWorkout => 'Entrenamiento tardío';

  @override
  String get insightsTagCaffeineLate => 'Cafeína tarde';

  @override
  String get insightsTagAlcohol => 'Alcohol';

  @override
  String get insightsTagLateMeal => 'Cena tardía';

  @override
  String get insightsTagExercise => 'Ejercicio';

  @override
  String get insightsTagStress => 'Estrés';

  @override
  String get insightsTagScreenInBed => 'Pantalla en la cama';

  @override
  String get insightsTagNap => 'Siesta';

  @override
  String get insightsTagUnwell => 'Malestar';

  @override
  String get insightsTagInSentenceCaffeineLate => 'cafeína tarde';

  @override
  String get insightsTagInSentenceAlcohol => 'alcohol';

  @override
  String get insightsTagInSentenceLateMeal => 'cena tardía';

  @override
  String get insightsTagInSentenceExercise => 'ejercicio';

  @override
  String get insightsTagInSentenceStress => 'estrés';

  @override
  String get insightsTagInSentenceScreenInBed => 'pantalla en la cama';

  @override
  String get insightsTagInSentenceNap => 'siesta';

  @override
  String get insightsTagInSentenceUnwell => 'malestar';

  @override
  String get insightsNightsWithCaffeineLate => 'con cafeína tarde';

  @override
  String get insightsNightsWithAlcohol => 'con alcohol';

  @override
  String get insightsNightsWithLateMeal => 'con una cena tardía';

  @override
  String get insightsNightsWithExercise => 'con ejercicio';

  @override
  String get insightsNightsWithStress => 'con estrés';

  @override
  String get insightsNightsWithScreenInBed => 'con pantalla en la cama';

  @override
  String get insightsNightsAfterNap => 'después de una siesta';

  @override
  String get insightsNightsWhenUnwell => 'en que te sentiste mal';

  @override
  String get insightsNightsAfterActiveDay => 'después de un día activo';

  @override
  String get insightsNightsAfterWorkout => 'después de un entrenamiento';

  @override
  String get insightsNightsAfterLateWorkout =>
      'después de un entrenamiento tardío';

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
      other: 'las $count noches',
      one: 'la única noche',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'tu puntuación fue $points más baja',
      'higher': 'tu puntuación fue $points más alta',
      'other': 'tu puntuación fue la misma',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'dormiste $duration menos',
      'more': 'dormiste $duration más',
      'other': 'dormiste lo mismo',
    });
    return 'En $_temp0 $nights, $_temp1 y $_temp2.';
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
      other: 'las $count noches',
      one: 'la única noche',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'tu puntuación fue $points más baja',
      'higher': 'tu puntuación fue $points más alta',
      'other': 'tu puntuación fue la misma',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'dormiste $duration menos',
      'more': 'dormiste $duration más',
      'other': 'dormiste lo mismo',
    });
    return 'Desde $source. En $_temp0 $nights, $_temp1 y $_temp2.';
  }

  @override
  String insightsFactorProgressWith(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total noches',
      one: '1 noche',
    );
    return '$count de $_temp0 con';
  }

  @override
  String insightsFactorProgressWithout(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total noches',
      one: '1 noche',
    );
    return '$count de $_temp0 sin';
  }

  @override
  String insightsGatheringOne(String first) {
    return '$first todavía está reuniendo noches.';
  }

  @override
  String insightsGatheringTwo(String first, String second) {
    return '$first y $second todavía están reuniendo noches.';
  }

  @override
  String insightsGatheringMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count etiquetas más',
      one: '1 etiqueta más',
    );
    return '$first, $second y $_temp0 todavía están reuniendo noches.';
  }

  @override
  String get journalTitle => 'Diario';

  @override
  String get journalAddNight => 'Añadir noche';

  @override
  String get journalDeleteFailed =>
      'No se pudo eliminar la noche. Vuelve a intentarlo.';

  @override
  String get journalLoadFailedTitle => 'No se pudieron abrir tus noches';

  @override
  String get journalLoadFailedMessage => 'Algo salió mal en este teléfono.';

  @override
  String get journalTryAgain => 'Reintentar';

  @override
  String get journalEmptyTitle => 'Aún no hay noches';

  @override
  String get journalEmptyMessage =>
      'Tus noches se irán reuniendo aquí, una cada mañana.';

  @override
  String journalMonthAverages(int score, String duration) {
    return 'Prom. $score · $duration';
  }

  @override
  String get journalDelete => 'Eliminar';

  @override
  String get journalManual => 'Manual';

  @override
  String get journalEditNight => 'Editar noche';

  @override
  String get journalAddNightMessage =>
      'Con la hora de acostarte y de despertar se obtiene una puntuación parcial.';

  @override
  String get journalEditNightMessage => 'Añadida por ti · puntuación parcial';

  @override
  String get journalSave => 'Guardar';

  @override
  String get journalDeleteNight => 'Eliminar noche';

  @override
  String get journalWakeNotAfterBed =>
      'La hora de despertar debe ser posterior a la de acostarte';

  @override
  String journalTooLong(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Una noche puede durar como máximo $hours horas',
      one: 'Una noche puede durar como máximo 1 hora',
    );
    return '$_temp0';
  }

  @override
  String get journalInFuture => 'Esta noche aún no ha terminado';

  @override
  String get journalWokeUpOn => 'Te despertaste el';

  @override
  String journalDayTaken(String day) {
    return 'Ya tienes una noche el $day';
  }

  @override
  String get journalOpenIt => 'Abrirla';

  @override
  String get journalBedTime => 'Hora de acostarte';

  @override
  String get journalWakeTime => 'Hora de despertar';

  @override
  String journalInBed(String duration) {
    return '$duration en la cama';
  }

  @override
  String get journalSaveFailed =>
      'No se pudo guardar la noche. Vuelve a intentarlo.';

  @override
  String get journalWokeUpOnMessage =>
      'La noche pertenece al día en que te despertaste.';

  @override
  String get journalDone => 'Listo';

  @override
  String get journalToday => 'Hoy';

  @override
  String get journalYesterday => 'Ayer';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get languagePhone => 'Idioma del teléfono';

  @override
  String languagePhoneNow(String language) {
    return 'Idioma del teléfono ($language)';
  }

  @override
  String get languageSaveFailed => 'No se pudo guardar el idioma.';

  @override
  String get nightTagCaffeineLate => 'Cafeína tarde';

  @override
  String get nightTagAlcohol => 'Alcohol';

  @override
  String get nightTagLateMeal => 'Cena tardía';

  @override
  String get nightTagExercise => 'Ejercicio';

  @override
  String get nightTagStress => 'Estrés';

  @override
  String get nightTagScreenInBed => 'Pantalla en la cama';

  @override
  String get nightTagNap => 'Siesta';

  @override
  String get nightTagUnwell => 'Malestar';

  @override
  String get nightTargetsReadFailed =>
      'No se pudieron leer tus objetivos de sueño.';

  @override
  String get nightTargetsSaveFailed =>
      'No se pudieron guardar tus objetivos de sueño.';

  @override
  String get nightSettingsSection => 'Sueño';

  @override
  String get nightSleepGoal => 'Objetivo de sueño';

  @override
  String get nightWakeUpBy => 'Despertar antes de';

  @override
  String nightWakeOutOfRange(String earliest, String latest) {
    return 'La hora de despertar debe estar entre las $earliest y las $latest.';
  }

  @override
  String nightGoalTooLong(String longest) {
    return 'El objetivo de sueño puede ser de $longest como máximo.';
  }

  @override
  String get nightBed => 'Acostarse';

  @override
  String get nightBedSubtitle => 'Según tu objetivo y tu ventana inteligente';

  @override
  String get nightSave => 'Guardar';

  @override
  String nightActivityWakeUpBy(String time) {
    return 'Despertar antes de las $time';
  }

  @override
  String nightActivitySmartFrom(String time) {
    return 'Inteligente desde las $time';
  }

  @override
  String get nightActivitySnoozed => 'Pospuesta';

  @override
  String nightActivityRingsAgainAt(String time) {
    return 'Vuelve a sonar a las $time';
  }

  @override
  String get nightActivityGoodMorning => 'Buenos días';

  @override
  String nightActivityWakeUpByRangAt(String wake, String rang) {
    return 'Despertar antes de las $wake · sonó a las $rang';
  }

  @override
  String get nightActivityTapToEnd => 'Toca para terminar tu noche';

  @override
  String nightActivitySnooze(String duration) {
    return 'Posponer $duration';
  }

  @override
  String get nightActivityStop => 'Detener';

  @override
  String get onboardingContinue => 'Continuar';

  @override
  String get onboardingNotNow => 'Ahora no';

  @override
  String get onboardingTryAgain => 'Reintentar';

  @override
  String get onboardingSave => 'Guardar';

  @override
  String get onboardingBack => 'Atrás';

  @override
  String get onboardingHaveAccount => 'Ya tengo una cuenta';

  @override
  String onboardingSystemAsksNext(String system) {
    return 'A continuación, $system te preguntará.';
  }

  @override
  String get onboardingStoreAppleHealth => 'Apple Health';

  @override
  String get onboardingStoreHealthApp => 'Salud';

  @override
  String get onboardingStoreHealthConnect => 'Health Connect';

  @override
  String get onboardingFinishSignInFailed =>
      'No se pudo terminar de iniciar sesión.';

  @override
  String get onboardingWelcomeTitle => 'Tu sueño, medido con calma';

  @override
  String get onboardingWelcomeBody =>
      'Puff conocerá tus noches contigo. Unas preguntas y empiezas esta noche.';

  @override
  String get onboardingWelcomeStart => 'Empezar';

  @override
  String get onboardingReasonsTitle => '¿Qué te trae por aquí?';

  @override
  String get onboardingReasonsSubtitle =>
      'Elige todo lo que encaje. Tu plan se adapta a ello.';

  @override
  String get onboardingReasonFallingAsleep => 'Conciliar el sueño';

  @override
  String get onboardingReasonSleepingThrough => 'Dormir toda la noche';

  @override
  String get onboardingReasonWakingRested => 'Despertar descansado';

  @override
  String get onboardingReasonUnderstandingSleep => 'Entender mi sueño';

  @override
  String get onboardingReasonSnoring => 'Ronquidos';

  @override
  String get onboardingFactorsTitle => '¿Qué afecta tu sueño?';

  @override
  String get onboardingFactorsSubtitle =>
      'Elige lo que corresponda. Tus consejos y lo que Puff escucha parten de aquí.';

  @override
  String get onboardingFactorStress => 'Estrés';

  @override
  String get onboardingFactorSnoring => 'Ronquidos';

  @override
  String get onboardingFactorLateScreens => 'Pantallas tarde';

  @override
  String get onboardingFactorIrregularSchedule => 'Horario irregular';

  @override
  String get onboardingFactorRacingThoughts => 'Mente acelerada';

  @override
  String get onboardingFactorTemperature => 'Temperatura';

  @override
  String get onboardingFactorPartner => 'Pareja';

  @override
  String get onboardingFactorChildren => 'Hijos';

  @override
  String get onboardingFactorPet => 'Mascota';

  @override
  String get onboardingFactorNoise => 'Ruido';

  @override
  String get onboardingFactorBathroomBreaks => 'Ir al baño';

  @override
  String get onboardingFactorCaffeine => 'Cafeína';

  @override
  String get onboardingFactorAlcohol => 'Alcohol';

  @override
  String get onboardingSexTitle => '¿Cuál es tu sexo?';

  @override
  String get onboardingSexSubtitle =>
      'El sueño cambia de distintas formas a lo largo de la vida. Esto solo ajusta tus análisis.';

  @override
  String get onboardingSexFemale => 'Mujer';

  @override
  String get onboardingSexMale => 'Hombre';

  @override
  String get onboardingSexNotSaid => 'Prefiero no decirlo';

  @override
  String get onboardingAgeTitle => '¿Cuántos años tienes?';

  @override
  String get onboardingAgeSubtitle =>
      'Cuánto sueño necesitas cambia con la edad.';

  @override
  String onboardingAgeUnit(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: 'años',
      one: 'año',
    );
    return '$_temp0';
  }

  @override
  String get onboardingAgeNotSaid => 'Prefiero no decirlo';

  @override
  String get onboardingConsentTitle => 'Tus datos de sueño';

  @override
  String get onboardingConsentProcessTitle => 'Qué procesamos';

  @override
  String onboardingConsentProcessBody(String store) {
    return 'Cómo te mueves y cómo suena tu habitación por la noche, tus respuestas y, si lo permites, $store.';
  }

  @override
  String get onboardingConsentWhereTitle => 'Adónde van';

  @override
  String get onboardingConsentWhereBody =>
      'Cada noche se guarda en una copia de seguridad en tu cuenta y ayuda a entrenar el modelo de sueño de GoodNight. El entrenamiento también recibe grabaciones cortas de los sonidos de la noche, aunque desactives «Guardar clips», y notas técnicas, como cuándo estuvo abierta la app o reprodujo un sonido, interrupciones como las llamadas y el volumen de tu teléfono.';

  @override
  String get onboardingConsentAnalyticsTitle =>
      'Informes de uso y de errores activados';

  @override
  String onboardingConsentAnalyticsBody(String store) {
    return 'Vinculados a un ID aleatorio, no a tu nombre. Al aceptar, se suman los resultados de las noches que mide tu teléfono y el origen de cada noche, nunca valores de $store ni grabaciones. Puedes desactivarlos en Ajustes.';
  }

  @override
  String get onboardingConsentAgree => 'Aceptar y continuar';

  @override
  String get onboardingConsentPolicy => 'Leer la política de privacidad';

  @override
  String get onboardingConsentReadOn => 'Seguir leyendo';

  @override
  String get onboardingConsentNotReady =>
      '¿Aún no? Tus respuestas se quedan en este teléfono hasta que aceptes.';

  @override
  String get onboardingConsentFailed =>
      'No se pudo guardar tu consentimiento. Vuelve a intentarlo.';

  @override
  String get onboardingHealthPastTitle => 'Tus noches anteriores';

  @override
  String onboardingHealthPastBody(String store) {
    return 'GoodNight lee las noches que ya tiene $store, para que tu plan parta de ellas.';
  }

  @override
  String get onboardingHealthStagesTitle => 'Fases desde tu reloj';

  @override
  String get onboardingHealthStagesBodyApple =>
      'Duerme con un Apple Watch y se suman sus fases y tu frecuencia cardíaca.';

  @override
  String get onboardingHealthStagesBodyAndroid =>
      'Duerme con un reloj o una pulsera y se suman sus fases y tu frecuencia cardíaca.';

  @override
  String get onboardingHealthReadOnlyTitle => 'Solo lectura';

  @override
  String get onboardingHealthReadOnlyBody =>
      '¿Sin reloj? GoodNight funciona sin él.';

  @override
  String onboardingHealthAllow(String store) {
    return 'Permitir $store';
  }

  @override
  String get onboardingSleepSoFarTitle => 'Tu sueño hasta ahora';

  @override
  String onboardingSleepSoFarSubtitle(String store) {
    return 'De $store. Toca una hora para cambiarla.';
  }

  @override
  String get onboardingSleepSoFarConfirm => 'Es correcto';

  @override
  String get onboardingUsualSleepTitle => '¿Cuándo sueles dormir?';

  @override
  String get onboardingUsualSleepSubtitle => 'Puedes cambiarlo cuando quieras.';

  @override
  String onboardingNoHistory(String store) {
    return 'Aún no hay historial de sueño de $store, así que empieza con tus horas habituales.';
  }

  @override
  String get onboardingBedTime => 'Hora de acostarte';

  @override
  String get onboardingWakeTime => 'Hora de despertar';

  @override
  String onboardingGoalLine(String goal) {
    return '$goal de sueño · tu objetivo';
  }

  @override
  String get onboardingGoalNote => 'Puedes cambiarlo en Ajustes.';

  @override
  String onboardingHealthNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tus últimas $count noches',
      one: 'Tu última noche',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSource(String store, String source) {
    return '$store · $source';
  }

  @override
  String get onboardingInBedOnAverage => 'en la cama en promedio';

  @override
  String get onboardingUsualBedTime => 'Hora habitual de acostarte';

  @override
  String get onboardingUsualWakeTime => 'Hora habitual de despertar';

  @override
  String onboardingChartNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Últimas $count noches',
      one: 'Última noche',
    );
    return '$_temp0';
  }

  @override
  String onboardingChartSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Horas de acostarte y despertar de las últimas $count noches',
      one: 'Horas de acostarte y despertar de la última noche',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSays(String time) {
    return 'Salud indica $time. Elige lo que te parezca real.';
  }

  @override
  String onboardingTimeSemantics(String label, String time) {
    return '$label, $time';
  }

  @override
  String get onboardingWatchTitle => '¿Duermes con un reloj?';

  @override
  String onboardingWatchSubtitle(String store) {
    return 'GoodNight lo lee desde $store.';
  }

  @override
  String get onboardingWatchPhoneOnly => 'No, solo mi teléfono';

  @override
  String get onboardingWatchApple => 'Apple Watch';

  @override
  String get onboardingWatchOther => 'Otro reloj o pulsera';

  @override
  String get onboardingWatchAny => 'Un reloj o pulsera';

  @override
  String get onboardingWatchNote =>
      'Con un reloj, las fases vienen de él y los sonidos, del teléfono.';

  @override
  String get onboardingTourMorningTitle => 'Cada mañana, un repaso rápido';

  @override
  String get onboardingTourMorningBody =>
      'Tu noche se reproduce en unos segundos y luego aparece el informe.';

  @override
  String get onboardingListeningFailed => 'No se pudo escuchar tu habitación.';

  @override
  String get onboardingListeningTitle => 'Escuchemos tu habitación';

  @override
  String get onboardingListeningTryIt =>
      'Pruébalo ahora: di algo o aplaude. Mira cómo sube el nivel.';

  @override
  String get onboardingListeningAllow => 'Permitir micrófono';

  @override
  String get onboardingListeningRefusedTitle =>
      'Puff no puede oír tu habitación';

  @override
  String get onboardingListeningRefusedBody =>
      'Sin el micrófono, el teléfono no puede oír tus noches. Puedes permitirlo más tarde en Ajustes.';

  @override
  String get onboardingListeningPrompt => 'Tose, habla o haz algún ruido.';

  @override
  String get onboardingRoomLevelUnknown => 'Nivel de la habitación desconocido';

  @override
  String onboardingRoomLevel(int level) {
    String _temp0 = intl.Intl.pluralLogic(
      level,
      locale: localeName,
      other: 'Nivel de la habitación: $level decibelios',
      one: 'Nivel de la habitación: 1 decibelio',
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
  String get onboardingOpenSettings => 'Abrir Ajustes';

  @override
  String onboardingRoomRests(int level) {
    return 'Tu habitación en calma está a $level dB';
  }

  @override
  String get onboardingRoomRestsNote =>
      'Por la noche, Puff anota lo que supere ese nivel.';

  @override
  String get onboardingAlarmSaveFailed => 'No se pudo guardar tu alarma.';

  @override
  String get onboardingWakeUpBy => 'Despertar antes de';

  @override
  String onboardingWakeUpBySemantics(String time) {
    return 'Despertar antes de las $time';
  }

  @override
  String get onboardingWindowOff => 'Ninguna';

  @override
  String onboardingAlarmAtWake(String wake) {
    return 'A las $wake, aunque estés en sueño profundo.';
  }

  @override
  String onboardingAlarmBetween(String from, String wake) {
    return 'Entre las $from y las $wake, en tu momento más ligero.';
  }

  @override
  String onboardingBedStays(String bed, String goal) {
    return 'La hora de acostarte sigue a las $bed para tus $goal.';
  }

  @override
  String onboardingBedMoves(String bed, String goal) {
    return 'La hora de acostarte pasa a las $bed, para que sigas durmiendo $goal.';
  }

  @override
  String onboardingNeverAfter(String wake) {
    return 'Nunca después de las $wake.';
  }

  @override
  String get onboardingSetAlarm => 'Poner alarma';

  @override
  String get onboardingWakeSheetMessage =>
      'El despertar inteligente puede sonar antes, nunca después.';

  @override
  String onboardingWakeOutOfRange(String earliest, String latest) {
    return 'La hora de despertar debe estar entre las $earliest y las $latest.';
  }

  @override
  String onboardingBedOutOfRange(String earliest, String latest) {
    return 'La hora de acostarte debe estar entre las $earliest y las $latest.';
  }

  @override
  String get onboardingFirstMixTitle => 'Esto es lo que estaba sonando.';

  @override
  String get onboardingFirstMixBody =>
      'Hazlo tuyo: arrastra un sonido para meterlo o sacarlo y tócalo para ajustar su volumen. Lo oyes al instante y se guarda como tu primera mezcla.';

  @override
  String get onboardingNudgeOff => 'Aviso para dormir desactivado';

  @override
  String get onboardingNudgeTitle => 'Un aviso antes de dormir';

  @override
  String onboardingNudgeNoteTitle(String time) {
    return 'Una nota tranquila a las $time';
  }

  @override
  String onboardingNudgeLeadHalfHour(String bed) {
    return 'Media hora antes de acostarte a las $bed.';
  }

  @override
  String onboardingNudgeLeadHour(String bed) {
    return 'Una hora antes de acostarte a las $bed.';
  }

  @override
  String onboardingNudgeLeadMinutes(int minutes, String bed) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutos antes de acostarte a las $bed.',
      one: '1 minuto antes de acostarte a las $bed.',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNudgeOnlyTitle => 'Solo este';

  @override
  String get onboardingNudgeOnlyBody =>
      'Sin noticias ni ofertas. Solo el aviso que configures.';

  @override
  String get onboardingNudgeChangeTitle => 'Tú decides';

  @override
  String get onboardingNudgeChangeBody =>
      'Cámbialo o desactívalo cuando quieras en Ajustes.';

  @override
  String get onboardingNudgeAllow => 'Permitir notificaciones';

  @override
  String get onboardingNudgeDeclined =>
      'Sin aviso por ahora. Actívalo cuando quieras en Ajustes › Notificaciones.';

  @override
  String get onboardingNudgeOffTitle => 'Las notificaciones están desactivadas';

  @override
  String onboardingNudgeOffBody(String system, String time) {
    return 'Las desactivaste en la alarma. Actívalas en Ajustes de $system y el aviso llegará a las $time.';
  }

  @override
  String get onboardingNudgeTurnOn => 'Activar';

  @override
  String get onboardingLocationRealTitle => 'El cielo real';

  @override
  String get onboardingLocationRealBody =>
      'La escena de esta noche se pone con tu atardecer y despierta con tu amanecer.';

  @override
  String get onboardingLocationMorningTitle => 'Luz de la mañana';

  @override
  String get onboardingLocationMorningBody =>
      'Cada mañana te dice cuándo ha salido el sol, para que tomes luz natural temprano.';

  @override
  String get onboardingLocationSeasonsTitle => 'Tus estaciones';

  @override
  String get onboardingLocationSeasonsBody =>
      'Análisis muestra la duración de tus días junto a tu sueño.';

  @override
  String get onboardingLocationFromZone => 'Según tu zona horaria';

  @override
  String get onboardingLocationTitle => 'Tu propio cielo';

  @override
  String get onboardingLocationAllow => 'Permitir ubicación';

  @override
  String onboardingLocationPrivacy(String system) {
    return 'Solo dónde estás aproximadamente, y se queda en este teléfono. A continuación, $system te preguntará.';
  }

  @override
  String get onboardingLocationRefused =>
      'También está bien. Ajustes › Horas del sol puede usar tu ubicación más adelante.';

  @override
  String onboardingLocationRefusedCity(String city) {
    return 'También está bien. El amanecer y el atardecer vendrán de tu zona horaria, $city. Ajustes › Horas del sol puede usar tu ubicación más adelante.';
  }

  @override
  String onboardingLocationSkyLabel(String month, String dayLength) {
    return '$month · $dayLength';
  }

  @override
  String get onboardingBuildingTitle => 'Creando tu plan';

  @override
  String get onboardingBuildingBody =>
      'A partir de tus respuestas, paso a paso.';

  @override
  String get onboardingSeeMyPlan => 'Ver mi plan';

  @override
  String onboardingPlanTargets(String wake, String goal) {
    return 'Despertar a las $wake, $goal de sueño';
  }

  @override
  String onboardingPlanTargetsResult(String bed, String lightsOut) {
    return 'acostarte a las $bed, luces apagadas a las $lightsOut';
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
      other: '$count más',
      one: '1 más',
    );
    return '$first, $second, $third y $_temp0';
  }

  @override
  String onboardingPlanConcernsResult(int count, String countWord) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'tu informe sigue los $countWord',
      two: 'tu informe sigue ambos',
      one: 'tu informe lo sigue',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanCountWord(String count) {
    String _temp0 = intl.Intl.selectLogic(count, {
      '3': 'tres',
      '4': 'cuatro',
      '5': 'cinco',
      '6': 'seis',
      '7': 'siete',
      '8': 'ocho',
      '9': 'nueve',
      '10': 'diez',
      'other': '$count',
    });
    return '$_temp0';
  }

  @override
  String onboardingPlanRoomResult(int level) {
    return 'Puff anota los sonidos por encima de $level dB';
  }

  @override
  String onboardingPlanWatch(int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$source, últimas $count noches',
      one: '$source, última noche',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanWatchAverage(String asleep) {
    return '$asleep en promedio';
  }

  @override
  String onboardingPlanWatchAverageGain(String asleep, String gain) {
    return '$asleep en promedio · $gain por ganar';
  }

  @override
  String onboardingPlanSunrise(String time) {
    return 'Amanecer a las $time donde estás';
  }

  @override
  String onboardingPlanSmartWindow(String from, String wake) {
    return 'ventana inteligente $from – $wake';
  }

  @override
  String onboardingPlanWakeAt(String wake) {
    return 'despertar a las $wake';
  }

  @override
  String get onboardingConcernFallingAsleep => 'conciliar el sueño';

  @override
  String get onboardingConcernWakingAtNight => 'despertarte de noche';

  @override
  String get onboardingConcernWakingTired => 'despertarte cansado';

  @override
  String get onboardingConcernSnoring => 'los ronquidos';

  @override
  String get onboardingConcernUnderstandingSleep => 'entender tu sueño';

  @override
  String get onboardingConcernStress => 'el estrés';

  @override
  String get onboardingConcernLateScreens => 'las pantallas tarde';

  @override
  String get onboardingConcernIrregularSchedule => 'un horario irregular';

  @override
  String get onboardingConcernRacingThoughts => 'la mente acelerada';

  @override
  String get onboardingConcernTemperature => 'la temperatura de tu habitación';

  @override
  String get onboardingConcernPartner => 'tu pareja';

  @override
  String get onboardingConcernChildren => 'los hijos';

  @override
  String get onboardingConcernPet => 'una mascota';

  @override
  String get onboardingConcernNoise => 'el ruido';

  @override
  String get onboardingConcernBathroomBreaks => 'ir al baño';

  @override
  String get onboardingConcernCaffeine => 'la cafeína tarde';

  @override
  String get onboardingConcernAlcohol => 'el alcohol';

  @override
  String get onboardingSummaryChapter => 'CAPÍTULO 3 · TU PLAN';

  @override
  String get onboardingSummaryTitle => 'Tu plan';

  @override
  String onboardingSummaryReminder(String time) {
    return 'Recordatorio para dormir a las $time';
  }

  @override
  String get onboardingStagesApple => 'Fases desde tu Apple Watch';

  @override
  String get onboardingStagesWatch => 'Fases desde tu reloj';

  @override
  String get onboardingSoundsPhone => 'Sonidos desde el teléfono';

  @override
  String get onboardingMovementPhone =>
      'Movimiento desde el teléfono sobre el colchón';

  @override
  String get onboardingJournalNights => 'Noches que añades en el Diario';

  @override
  String get onboardingJournalMicOff =>
      'El micrófono está desactivado, así que el teléfono no mide';

  @override
  String get onboardingEveryNight => 'Cada noche';

  @override
  String onboardingGoalPerNight(String goal) {
    return '$goal por noche';
  }

  @override
  String onboardingSmartFrom(String time) {
    return 'Inteligente desde las $time';
  }

  @override
  String get onboardingSignInFailed => 'No se pudo iniciar sesión.';

  @override
  String get onboardingSignInTitle => 'Conserva tus noches';

  @override
  String get onboardingSignInBody =>
      'Tus noches y tu suscripción se quedan con tu cuenta, en este teléfono y en el siguiente.';

  @override
  String get onboardingSignInApple => 'Iniciar sesión con Apple';

  @override
  String get onboardingSignInGoogle => 'Continuar con Google';

  @override
  String get onboardingSignInEmail => 'Continuar con correo';

  @override
  String get onboardingSoundsGathering => 'Reuniendo los sonidos de la noche';

  @override
  String get onboardingSoundsOfflineTitle => 'Los sonidos necesitan conexión';

  @override
  String get onboardingSoundsFailedTitle => 'No se pudieron cargar los sonidos';

  @override
  String get onboardingSoundsOfflineBody =>
      'GoodNight descarga sus sonidos nocturnos una vez. Después suenan sin conexión.';

  @override
  String get onboardingSoundsFailedBody =>
      'GoodNight volverá a intentarlo por sí sola en un momento.';

  @override
  String onboardingTrialTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tus primeras $count noches son gratis',
      one: 'Tu primera noche es gratis',
    );
    return '$_temp0';
  }

  @override
  String get onboardingTrialTonight => 'Esta noche';

  @override
  String onboardingTrialNight(int night) {
    return 'Noche $night';
  }

  @override
  String get onboardingTrialOpensTitle => 'Esta noche: todo se abre';

  @override
  String get onboardingTrialOpensLine => 'Hoy no pagas nada.';

  @override
  String onboardingTrialReminderTitle(int night) {
    return 'Noche $night: te lo recordamos';
  }

  @override
  String get onboardingTrialReminderLine =>
      'Un aviso dos días antes de que termine.';

  @override
  String get onboardingTrialCheckDate => 'Consulta la fecha en Ajustes.';

  @override
  String onboardingTrialPlanTitle(int night) {
    return 'Tras la noche $night: empieza tu plan';
  }

  @override
  String get onboardingTrialPlanLine =>
      'Cancela cuando quieras antes y no se cobra nada.';

  @override
  String onboardingTrialTryFor(String price) {
    return 'Probar por $price';
  }

  @override
  String onboardingTrialNightsLabel(int count, int reminder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count noches gratis desde esta noche, con un aviso la noche $reminder.',
      one: '1 noche gratis desde esta noche, con un aviso la noche $reminder.',
    );
    return '$_temp0';
  }

  @override
  String onboardingTrialNightsLabelNoReminder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count noches gratis desde esta noche.',
      one: '1 noche gratis desde esta noche.',
    );
    return '$_temp0';
  }

  @override
  String get reminderChannelName => 'Recordatorio para dormir';

  @override
  String get reminderChannelDescription =>
      'Un aviso antes de tu hora objetivo de acostarte.';

  @override
  String get reminderNotificationTitle => 'Hora de relajarte';

  @override
  String reminderNotificationBody(String time, String goal) {
    return 'Acostarte a las $time cumple tu objetivo de $goal.';
  }

  @override
  String get reminderUnreadable =>
      'No se pudo leer el recordatorio para dormir. Se muestra el predeterminado.';

  @override
  String get reminderNotSaved =>
      'No se pudo guardar el recordatorio para dormir.';

  @override
  String get reminderSection => 'Notificaciones';

  @override
  String get reminderTitle => 'Recordatorio para dormir';

  @override
  String get reminderOff => 'Desactivado';

  @override
  String get reminderNotificationsOff =>
      'Las notificaciones están desactivadas: el recordatorio no puede mostrarse.';

  @override
  String reminderSheetMessage(String time) {
    return 'Antes de acostarte a las $time, según tu hora de despertar y tu objetivo de sueño.';
  }

  @override
  String reminderAt(String time) {
    return 'A las $time';
  }

  @override
  String get reminderRemindMe => 'Recordarme';

  @override
  String reminderLeadBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min antes',
      one: '1 min antes',
    );
    return '$_temp0';
  }

  @override
  String get reminderRefusedTitle => 'Las notificaciones están desactivadas';

  @override
  String reminderRefusedMessage(String system) {
    return 'Tu recordatorio está activado, pero $system no lo mostrará hasta que permitas las notificaciones.';
  }

  @override
  String get reminderTurnOn => 'Activar';

  @override
  String get reminderNotNow => 'Ahora no';

  @override
  String get reviewTitle => '¿Te gusta GoodNight?';

  @override
  String get reviewMessage => 'Tu respuesta nos ayuda a mejorar.';

  @override
  String get reviewYes => '¡Sí!';

  @override
  String get reviewNo => 'No mucho';

  @override
  String get reviewClose => 'Cerrar';

  @override
  String get reviewThanksTitle => 'Gracias por contárnoslo';

  @override
  String get reviewThanksMessage => 'Dinos qué mejorar y lo revisaremos.';

  @override
  String get reviewWriteToUs => 'Escríbenos';

  @override
  String get soundsSettingsUnreadable =>
      'No se pudo leer Guardar clips. Se muestra el valor predeterminado.';

  @override
  String get soundsSettingsNotSaved => 'No se pudo guardar Guardar clips.';

  @override
  String get soundsSettingsSection => 'Sonidos nocturnos';

  @override
  String get soundsSaveClips => 'Guardar clips';

  @override
  String get soundsSaveClipsSubtitle =>
      'En ambos casos, los sonidos se anotan y las grabaciones se envían para entrenar GoodNight';

  @override
  String get soundsQuestionsTitle => 'Ayuda a Puff a aprender';

  @override
  String soundsQuestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tres sonidos de los que no estábamos seguros.',
      two: 'Dos sonidos de los que no estábamos seguros.',
      one: 'Un sonido del que no estábamos seguros.',
    );
    return '$_temp0';
  }

  @override
  String get soundsStopClip => 'Detener el clip';

  @override
  String get soundsPlayClip => 'Reproducir el clip';

  @override
  String get soundsQuestionsThanks => '¡Gracias! Eso ayuda a Puff a aprender.';

  @override
  String get soundsYes => 'Sí';

  @override
  String get soundsNo => 'No';

  @override
  String get soundsWhatWasIt => '¿Qué era?';

  @override
  String get soundsSomethingElse => 'Otra cosa';

  @override
  String get soundsAskSnoring => '¿Era un ronquido?';

  @override
  String get soundsAskCough => '¿Era tos?';

  @override
  String get soundsAskSpeech => '¿Era alguien hablando?';

  @override
  String get soundsAskNoise => '¿Era un ruido fuerte?';

  @override
  String get soundsKindSnoring => 'Ronquidos';

  @override
  String get soundsKindCough => 'Tos';

  @override
  String get soundsKindSpeech => 'Habla';

  @override
  String get soundsKindNoise => 'Ruido fuerte';

  @override
  String soundsSeconds(int seconds) {
    return '$seconds s';
  }

  @override
  String soundsGroupLine(String kind, String amount) {
    return '$kind · $amount';
  }

  @override
  String soundsGroupLineUnknown(String kind, String amount) {
    return '$kind · $amount · tipo desconocido';
  }

  @override
  String get soundsChipAll => 'Todos';

  @override
  String get soundsChipNoise => 'Ruido';

  @override
  String get soundsNoClipsSnoring => 'No quedan clips de ronquidos.';

  @override
  String get soundsNoClipsCough => 'No quedan clips de tos.';

  @override
  String get soundsNoClipsSpeech => 'No quedan clips de habla.';

  @override
  String get soundsNoClipsNoise => 'No quedan clips de ruidos fuertes.';

  @override
  String get soundsNoneSnoring => 'No se detectaron ronquidos.';

  @override
  String get soundsNoneCough => 'No se detectó tos.';

  @override
  String get soundsNoneSpeech => 'No se detectó habla.';

  @override
  String get soundsNoneNoise => 'No se detectaron ruidos fuertes.';

  @override
  String soundsSpan(String from, String to) {
    return '$from–$to';
  }

  @override
  String get soundsPageTitle => 'Sonidos nocturnos';

  @override
  String get soundsDeleteFailed =>
      'No se pudo eliminar el clip. Vuelve a intentarlo.';

  @override
  String get soundsNightGoneTitle => 'Esta noche ya no está';

  @override
  String get soundsNightGoneMessage => 'Puede que se haya eliminado.';

  @override
  String get soundsBack => 'Atrás';

  @override
  String get soundsNightFailedTitle => 'No se pudo abrir la noche';

  @override
  String get soundsNightFailedMessage => 'Vuelve atrás e inténtalo de nuevo.';

  @override
  String soundsHeaderClips(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count clips',
      one: '$night · 1 clip',
    );
    return '$_temp0';
  }

  @override
  String soundsHeaderSounds(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count sonidos',
      one: '$night · 1 sonido',
    );
    return '$_temp0';
  }

  @override
  String get soundsClipsOff =>
      'Los clips están desactivados, así que estos sonidos no se pueden reproducir.';

  @override
  String get soundsSettingsLink => 'Ajustes';

  @override
  String soundsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sonidos más.',
      one: '1 sonido más.',
    );
    return '$_temp0';
  }

  @override
  String get soundsPlay => 'Reproducir';

  @override
  String get soundsDelete => 'Eliminar';

  @override
  String soundsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sonidos eliminados',
      one: 'Clip eliminado',
    );
    return '$_temp0';
  }

  @override
  String get soundsUndo => 'Deshacer';

  @override
  String soundsClipPlace(String time, int index, int total) {
    return '$time · $index de $total';
  }

  @override
  String get soundsClipNotPlayed => 'No se pudo reproducir este clip.';

  @override
  String soundsDeleteSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Eliminar $count sonidos',
      one: 'Eliminar',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTitle => 'Sonidos';

  @override
  String soundsCardShaded(String spans) {
    return 'Sombreado: sonaban tus sonidos, $spans.';
  }

  @override
  String soundsCardPlayedSpan(String from, String to) {
    return '$from – $to';
  }

  @override
  String get soundsCardAllNight =>
      'Tus sonidos sonaron toda la noche, así que no se escucharon los sonidos de la noche.';

  @override
  String get soundsCardListen => 'Escuchar la noche';

  @override
  String get soundsCardSee => 'Ver los sonidos de la noche';

  @override
  String soundsCardClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count clips',
      one: '1 clip',
    );
    return '$_temp0';
  }

  @override
  String soundsCardSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sonidos',
      one: '1 sonido',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardNone => 'Ninguno';

  @override
  String get soundsCardWearable =>
      'Para detectar ronquidos y habla, empieza la noche en Esta noche con el teléfono en la cama.';

  @override
  String get soundsCardQuiet =>
      'Una noche tranquila. No se detectaron ronquidos, tos ni habla.';

  @override
  String get soundsCardSnoring => 'Ronquidos';

  @override
  String soundsCardCoughs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Toses',
      one: 'Tos',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTalking => 'Habla';

  @override
  String soundsCardNoises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ruidos fuertes',
      one: 'Ruido fuerte',
    );
    return '$_temp0';
  }

  @override
  String soundsCardCount(String value, String label) {
    return '$value $label';
  }

  @override
  String get soundsActivityPause => 'Pausar';

  @override
  String get soundsActivityPlay => 'Reproducir';

  @override
  String get soundsActivityStop => 'Detener';

  @override
  String get soundscapeMixSaved => 'Mezcla guardada.';

  @override
  String get soundscapeMixNotSaved => 'No se pudo guardar la mezcla.';

  @override
  String get soundscapeTryAgain => 'Reintentar';

  @override
  String get soundscapeNotPlayed => 'No se pudieron reproducir los sonidos.';

  @override
  String soundscapeNotDownloadedNamed(String name) {
    return 'No se pudo descargar $name.';
  }

  @override
  String get soundscapeNotDownloaded => 'No se pudieron descargar los sonidos.';

  @override
  String get soundscapeGettingSounds => 'Obteniendo los sonidos';

  @override
  String get soundscapeStopSounds => 'Detener los sonidos';

  @override
  String get soundscapePlaySounds => 'Reproducir los sonidos';

  @override
  String get soundscapeSaveMix => 'Guardar mezcla';

  @override
  String get soundscapeAllNight => 'Toda la noche';

  @override
  String get soundscapeTimerTitle => 'Detener sonidos tras';

  @override
  String get soundscapeAllSoundsTitle => 'Todos los sonidos';

  @override
  String get soundscapeAllSoundsMessage =>
      'Toca un sonido para añadirlo a tu mezcla.';

  @override
  String get soundscapeMixFullLead => 'Tu mezcla está completa.';

  @override
  String soundscapeMixFullMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Admite $count sonidos: quita uno del anillo para añadir otro.',
    );
    return '$_temp0';
  }

  @override
  String soundscapeMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Quedan $minutes min',
      one: 'Queda 1 min',
    );
    return '$_temp0';
  }

  @override
  String soundscapeControlLine(String title, String left) {
    return '$title · $left';
  }

  @override
  String soundscapeGetting(String title) {
    return 'Obteniendo $title';
  }

  @override
  String soundscapePause(String title) {
    return 'Pausar $title';
  }

  @override
  String soundscapePlay(String title) {
    return 'Reproducir $title';
  }

  @override
  String get soundscapeCardTitle => 'Sonidos';

  @override
  String soundscapeCardOn(String title, String timer) {
    return 'Sonidos: $title, $timer';
  }

  @override
  String soundscapeCardOffLabel(String title) {
    return 'Sonidos: $title, apagados';
  }

  @override
  String get soundscapeCardOff => 'Apagados';

  @override
  String get soundscapeCardAllNight =>
      'Tus sonidos suenan toda la noche, así que no se escucharán los sonidos de esta noche.';

  @override
  String get soundscapePageFailedTitle => 'No se pudieron abrir los sonidos';

  @override
  String get soundscapePageFailedMessage => 'Cierra la app y vuelve a abrirla.';

  @override
  String get soundscapePageLabel => 'SONIDOS';

  @override
  String get soundscapePlaybackChannel => 'Sonidos';

  @override
  String get soundscapePlaybackTitle => 'Tus sonidos están sonando';

  @override
  String get soundscapeSaveMixTitle => 'Guardar mezcla';

  @override
  String get soundscapeSaveMixMessage => 'Ponle un nombre a tu mezcla.';

  @override
  String get soundscapeRenameMixTitle => 'Renombrar mezcla';

  @override
  String get soundscapeRenameMixMessage =>
      'Ponle un nombre nuevo a esta mezcla.';

  @override
  String get soundscapeMixNameLabel => 'Nombre';

  @override
  String get soundscapeMixNameSave => 'Guardar';

  @override
  String get soundscapeMixRename => 'Renombrar';

  @override
  String get soundscapeMixDelete => 'Eliminar';

  @override
  String get soundscapeMixDeleted => 'Mezcla eliminada.';

  @override
  String get soundscapeUndo => 'Deshacer';

  @override
  String get soundscapeMixNotDeleted => 'No se pudo eliminar la mezcla.';

  @override
  String soundscapeMixesFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tienes $count mezclas guardadas. Elimina una para guardar otra.',
      one: 'Tienes $count mezcla guardada. Elimínala para guardar otra.',
    );
    return '$_temp0';
  }

  @override
  String get soundscapeMixOptionsHint => 'Renombrar o eliminar';

  @override
  String get subscriptionPlanMonthly => 'Mensual';

  @override
  String get subscriptionPlanYearly => 'Anual';

  @override
  String get subscriptionPlanLifetime => 'De por vida';

  @override
  String subscriptionPerMonth(String price) {
    return '$price/mes';
  }

  @override
  String subscriptionPerYear(String price) {
    return '$price/año';
  }

  @override
  String get subscriptionTitle => 'Consigue GoodNight';

  @override
  String get subscriptionTitleTrial => 'Prueba GoodNight gratis';

  @override
  String get subscriptionSubscribe => 'Suscribirse';

  @override
  String subscriptionTryFor(String price) {
    return 'Probar por $price';
  }

  @override
  String subscriptionTermsMonthly(String price) {
    return '$price. Se renueva cada mes hasta que canceles.';
  }

  @override
  String subscriptionTermsYearly(String price) {
    return '$price. Se renueva cada año hasta que canceles.';
  }

  @override
  String subscriptionTermsTrialMonthly(String trial, String price) {
    return '$trial gratis, después $price. Se renueva cada mes hasta que canceles.';
  }

  @override
  String subscriptionTermsTrialYearly(String trial, String price) {
    return '$trial gratis, después $price. Se renueva cada año hasta que canceles.';
  }

  @override
  String subscriptionDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count semanas',
      one: '1 semana',
    );
    return '$_temp0';
  }

  @override
  String subscriptionMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meses',
      one: '1 mes',
    );
    return '$_temp0';
  }

  @override
  String subscriptionYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count años',
      one: '1 año',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTrialChip(String trial) {
    return '$trial gratis';
  }

  @override
  String get subscriptionNoTrial => 'sin prueba';

  @override
  String get subscriptionToday => 'Hoy';

  @override
  String get subscriptionTodayFree => 'Acceso completo, gratis';

  @override
  String subscriptionDay(int day) {
    return 'Día $day';
  }

  @override
  String get subscriptionReminderLine =>
      'Te avisamos dos días antes de que termine';

  @override
  String get subscriptionCheckDate => 'Consulta la fecha en Ajustes';

  @override
  String subscriptionChargeLine(String price) {
    return 'Empieza $price, salvo que canceles';
  }

  @override
  String subscriptionTodayPaid(String price) {
    return '$price, acceso completo';
  }

  @override
  String get subscriptionEveryMonth => 'Cada mes';

  @override
  String get subscriptionEveryYear => 'Cada año';

  @override
  String subscriptionRenewsLine(String price) {
    return 'Se renueva a $price hasta que canceles';
  }

  @override
  String subscriptionNothingBefore(int day) {
    return 'Cancela cuando quieras. No se cobra nada antes del día $day.';
  }

  @override
  String get subscriptionCancelInSettings =>
      'Cancela cuando quieras en Ajustes.';

  @override
  String subscriptionFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'prueba gratis de $count días',
      one: 'prueba gratis de un día',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'prueba gratis de $count semanas',
      one: 'prueba gratis de una semana',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'prueba gratis de $count meses',
      one: 'prueba gratis de un mes',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'prueba gratis de $count años',
      one: 'prueba gratis de un año',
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
    return 'La $trial viene con el plan $trialPlan. El plan $plan empieza hoy por $price.';
  }

  @override
  String subscriptionWinBackElsewhere(
    String trialPlan,
    String length,
    String plan,
    String price,
  ) {
    return 'El plan $trialPlan incluye $length gratis. El plan $plan empieza hoy por $price.';
  }

  @override
  String get subscriptionShieldTitle => 'Sin cobros';

  @override
  String subscriptionShieldLine(int day) {
    return 'antes del día $day';
  }

  @override
  String get subscriptionShieldCancelTitle => 'Cancela';

  @override
  String get subscriptionShieldCancelLine => 'cuando quieras';

  @override
  String subscriptionShieldRemind(int day, String price, int reminder) {
    return 'Gratis hasta el día $day, después $price salvo que canceles. Te avisamos el día $reminder.';
  }

  @override
  String subscriptionShieldCheckDate(int day, String price) {
    return 'Gratis hasta el día $day, después $price salvo que canceles. Consulta la fecha en Ajustes.';
  }

  @override
  String subscriptionShieldFree(int day, String price) {
    return 'Gratis hasta el día $day, después $price salvo que canceles.';
  }

  @override
  String subscriptionShieldMonthly(String price) {
    return '$price hoy y después cada mes hasta que canceles.';
  }

  @override
  String subscriptionShieldYearly(String price) {
    return '$price hoy y después cada año hasta que canceles.';
  }

  @override
  String get subscriptionNothingToRestore =>
      'No se encontró ninguna suscripción para restaurar.';

  @override
  String get subscriptionNotEntitled =>
      'Tu compra se realizó, pero aún no está activa. Prueba Restaurar.';

  @override
  String get subscriptionPending =>
      'Esperando aprobación. GoodNight se abrirá cuando se apruebe.';

  @override
  String get subscriptionOffline =>
      'No tienes conexión. Conéctate y vuelve a intentarlo.';

  @override
  String get subscriptionStoreUnavailable =>
      'Las compras no están disponibles en este dispositivo.';

  @override
  String get subscriptionPlanUnavailable =>
      'Este plan no está disponible ahora mismo.';

  @override
  String get subscriptionAlreadyOwned =>
      'Ya tienes este plan. Prueba Restaurar.';

  @override
  String get subscriptionFailed => 'Algo salió mal. Vuelve a intentarlo.';

  @override
  String get subscriptionFinishFailed =>
      'No se pudo terminar. Vuelve a intentarlo.';

  @override
  String get subscriptionTryAgain => 'Reintentar';

  @override
  String get subscriptionLastStep => 'Último paso';

  @override
  String get subscriptionLoadFailedTitle => 'No se pudieron cargar los planes';

  @override
  String get subscriptionLoadFailedMessage =>
      'Revisa tu conexión y vuelve a intentarlo.';

  @override
  String get subscriptionRestore => 'Restaurar';

  @override
  String get subscriptionRestoring => 'Restaurando…';

  @override
  String get subscriptionTerms => 'Términos';

  @override
  String get subscriptionPrivacy => 'Privacidad';

  @override
  String get subscriptionReminderChannel => 'Recordatorio del periodo gratis';

  @override
  String get subscriptionReminderChannelInfo =>
      'Un aviso dos días antes de que termine tu periodo gratis.';

  @override
  String get subscriptionReminderTitle =>
      'Tu periodo gratis termina en dos días';

  @override
  String get subscriptionReminderBody =>
      'No se te cobrará nada si cancelas hoy.';

  @override
  String subscriptionRowTitle(String plan) {
    return 'GoodNight $plan';
  }

  @override
  String subscriptionEnds(String date) {
    return 'Termina el $date';
  }

  @override
  String subscriptionFreeUntil(String date) {
    return 'Gratis hasta el $date';
  }

  @override
  String subscriptionFreeUntilThen(String date, String price) {
    return 'Gratis hasta el $date, después $price';
  }

  @override
  String subscriptionRenews(String date) {
    return 'Se renueva el $date';
  }

  @override
  String subscriptionRenewsAt(String date, String price) {
    return 'Se renueva el $date por $price';
  }

  @override
  String get subscriptionBillingIssue =>
      'Tu tienda no pudo cobrar el último pago. Actualízalo en Gestionar suscripción.';

  @override
  String get subscriptionManageFailed =>
      'No se pudieron abrir las suscripciones de tu tienda.';

  @override
  String get subscriptionSection => 'Suscripción';

  @override
  String get subscriptionManage => 'Gestionar suscripción';

  @override
  String get subscriptionDeleteTitle => 'Tienes una suscripción activa';

  @override
  String get subscriptionDeleteMessage =>
      'Eliminar tu cuenta no la cancela. Tu tienda sigue cobrando hasta que la canceles allí.';

  @override
  String get subscriptionDeleteContinue => 'Continuar y eliminar';

  @override
  String subscriptionStartFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Empezar $count días gratis',
      one: 'Empezar día gratis',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Empezar $count semanas gratis',
      one: 'Empezar semana gratis',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Empezar $count meses gratis',
      one: 'Empezar mes gratis',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Empezar $count años gratis',
      one: 'Empezar año gratis',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Acceso completo, gratis durante $count días',
      one: 'Acceso completo, gratis durante un día',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Acceso completo, gratis durante $count semanas',
      one: 'Acceso completo, gratis durante una semana',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Acceso completo, gratis durante $count meses',
      one: 'Acceso completo, gratis durante un mes',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Acceso completo, gratis durante $count años',
      one: 'Acceso completo, gratis durante un año',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWinBackChip(String length) {
    return 'Bienvenido de nuevo · $length gratis';
  }

  @override
  String subscriptionNothingBeforeDate(String date) {
    return 'Cancela cuando quieras. No se cobra nada antes del $date.';
  }

  @override
  String subscriptionShieldLineDate(String date) {
    return 'antes del $date';
  }

  @override
  String subscriptionShieldRemindDate(
    String date,
    String price,
    String reminder,
  ) {
    return 'Gratis hasta el $date, después $price salvo que canceles. Te avisamos el $reminder.';
  }

  @override
  String subscriptionShieldCheckSettingsDate(String date, String price) {
    return 'Gratis hasta el $date, después $price salvo que canceles. Consulta la fecha en Ajustes.';
  }

  @override
  String subscriptionShieldFreeDate(String date, String price) {
    return 'Gratis hasta el $date, después $price salvo que canceles.';
  }

  @override
  String sunUpSince(String time) {
    return 'El sol salió a las $time.';
  }

  @override
  String sunUpSinceAbout(String time) {
    return 'El sol salió hacia las $time.';
  }

  @override
  String sunSunriseAt(String time) {
    return 'Amanece a las $time.';
  }

  @override
  String sunSunriseAtAbout(String time) {
    return 'Amanece hacia las $time.';
  }

  @override
  String get sunDaylightNow =>
      'Diez minutos de luz natural ahora te ayudan a dormir esta noche.';

  @override
  String get sunDaylightSoon =>
      'Diez minutos de luz natural poco después te ayudan a dormir esta noche.';

  @override
  String get sunSection => 'Sol y cielo';

  @override
  String get sunEstimated => 'Las horas del sol son estimadas.';

  @override
  String get sunAllowLocationMessage =>
      'Permite la ubicación para ver tu propio amanecer y atardecer.';

  @override
  String get sunAllowLocation => 'Permitir ubicación';

  @override
  String get sunTimes => 'Horas del sol';

  @override
  String get sunNotKnownYet => 'Aún no se sabe';

  @override
  String get sunUpAllDay => 'Sol todo el día';

  @override
  String get sunDownAllDay => 'Sin sol todo el día';

  @override
  String sunAllDayFromTimeZone(String times) {
    return '$times, según tu zona horaria';
  }

  @override
  String sunTimesFromTimeZone(String sunrise, String sunset) {
    return 'Hacia las $sunrise y las $sunset, según tu zona horaria';
  }

  @override
  String get sunFromLocation => 'Según tu ubicación';

  @override
  String sunTimesValue(String sunrise, String sunset) {
    return '$sunrise · $sunset';
  }

  @override
  String get tonightGoodMorning => 'Buenos días';

  @override
  String get tonightGoodAfternoon => 'Buenas tardes';

  @override
  String get tonightGoodEvening => 'Buenas noches';

  @override
  String get tonightCheckIn => '¿Cómo dormiste?';

  @override
  String get tonightSeeNight => 'Ver mi noche';

  @override
  String get tonightStartSleep => 'Empezar a dormir';

  @override
  String tonightSourceAppleWatch(String source) {
    return 'Apple Watch · a través de $source';
  }

  @override
  String tonightSourceWatch(String source) {
    return 'Tu reloj · a través de $source';
  }

  @override
  String get tonightTitle => 'Esta noche';

  @override
  String tonightLastNightScore(int score) {
    return 'Anoche $score';
  }

  @override
  String get tonightAllowMicrophone => 'Permite el micrófono';

  @override
  String tonightNoPhoneWatch(String link) {
    return 'Tus noches vienen de tu reloj. $link para medir también con el teléfono.';
  }

  @override
  String tonightNoPhoneJournal(String link) {
    return 'Tus noches vienen del Diario. $link para medir con el teléfono.';
  }

  @override
  String get tonightLastNight => 'Anoche';

  @override
  String tonightTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get tonightAsleep => 'dormido';

  @override
  String get tonightInBed => 'en la cama';

  @override
  String get tonightToFallAsleep => 'para dormirte';

  @override
  String get tonightEstimated => 'Estimado con el teléfono';

  @override
  String get tonightTargetsSaveFailed =>
      'No se pudieron guardar tus objetivos de sueño.';

  @override
  String get tonightBedSheetTitle => 'Hora de acostarte';

  @override
  String tonightBedOutOfRange(String earliest, String latest) {
    return 'La hora de acostarte debe estar entre las $earliest y las $latest.';
  }

  @override
  String get tonightSave => 'Guardar';

  @override
  String get trackedNightWakeUpBy => 'Despertar antes de';

  @override
  String trackedNightWakeUpByTime(String time) {
    return 'Despertar antes de las $time';
  }

  @override
  String get trackedNightAlarmOff => 'Desactivada';

  @override
  String get trackedNightAlarmTonight => 'Alarma esta noche';

  @override
  String get trackedNightWindowOff => 'Ninguna';

  @override
  String trackedNightAlarmTooLate(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Puede sonar como máximo $hours horas después de empezar.',
      one: 'Puede sonar como máximo 1 hora después de empezar.',
    );
    return '$_temp0';
  }

  @override
  String trackedNightSmartWindow(String from, String wake) {
    return 'Entre las $from y las $wake, en tu momento más ligero.';
  }

  @override
  String get trackedNightAlarmNotificationsOff =>
      'Las notificaciones están desactivadas: Posponer y Detener solo en la app.';

  @override
  String get trackedNightNoAlarmTonight =>
      'Sin alarma esta noche. Termina la noche tú mismo por la mañana.';

  @override
  String get trackedNightWakeSheetMessage =>
      'El despertar inteligente puede sonar antes, nunca después.';

  @override
  String trackedNightWakeTooLate(int hours, String latest) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other:
          'Puede sonar como máximo $hours horas después de empezar. Ahora, a las $latest como muy tarde.',
      one:
          'Puede sonar como máximo 1 hora después de empezar. Ahora, a las $latest como muy tarde.',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightSave => 'Guardar';

  @override
  String get trackedNightCheckInOpenFailedTitle => 'No se pudo abrir la noche';

  @override
  String get trackedNightCheckInOpenFailedMessage =>
      'Vuelve atrás e inténtalo de nuevo.';

  @override
  String get trackedNightBack => 'Atrás';

  @override
  String get trackedNightFinishFailed =>
      'No se pudo terminar la noche. Vuelve a intentarlo.';

  @override
  String get trackedNightFinishFailedLater =>
      'No se pudo terminar la noche. Vuelve a intentarlo o regresa: se terminará la próxima vez que abras GoodNight.';

  @override
  String get trackedNightBackToTonight => 'Volver a Esta noche';

  @override
  String get trackedNightGoodMorning => 'Buenos días';

  @override
  String get trackedNightHowDoYouFeel => '¿Cómo te sientes?';

  @override
  String trackedNightCheckInNight(String night, String start, String end) {
    return '$night · $start – $end';
  }

  @override
  String get trackedNightNoteLabel => 'Nota';

  @override
  String get trackedNightNoteHint => '¿Algo sobre la noche? (opcional)';

  @override
  String get trackedNightSeeMyNight => 'Ver mi noche';

  @override
  String get trackedNightTagsTonight => 'Esta noche';

  @override
  String trackedNightTagsHealthSource(String store) {
    return 'Los entrenamientos y los pasos vienen de $store.';
  }

  @override
  String get trackedNightTagsTitle => 'Etiquetas';

  @override
  String get trackedNightTagsEdit => 'Editar';

  @override
  String get trackedNightTagsNone => 'Sin etiquetas para esta noche.';

  @override
  String trackedNightWorkoutAt(String time) {
    return 'Entrenamiento $time';
  }

  @override
  String trackedNightWorkoutFrom(String time, String store) {
    return 'El entrenamiento de las $time vino de $store.';
  }

  @override
  String get trackedNightDone => 'Listo';

  @override
  String get trackedNightDeleteFailed =>
      'No se pudo eliminar la noche. Vuelve a intentarlo.';

  @override
  String get trackedNightAnswerSaveFailed =>
      'No se pudo guardar tu respuesta. Vuelve a intentarlo.';

  @override
  String get trackedNightTagsSaveFailed =>
      'No se pudieron guardar las etiquetas. Vuelve a intentarlo.';

  @override
  String get trackedNightGoneTitle => 'Esta noche ya no está';

  @override
  String get trackedNightGoneMessage => 'Puede que se haya eliminado.';

  @override
  String trackedNightStoppedPartial(String time) {
    return 'Se detuvo a las $time · noche parcial';
  }

  @override
  String get trackedNightWhy => 'Por qué';

  @override
  String get trackedNightSources => 'Fuentes';

  @override
  String get trackedNightHowWeMeasure => 'Cómo medimos';

  @override
  String trackedNightInterruptedBanner(String time) {
    return 'GoodNight se detuvo a las $time, así que el resto de la noche no se midió. Esto es lo que registró.';
  }

  @override
  String get trackedNightNoMovementTitle => 'No se detectó movimiento';

  @override
  String get trackedNightNoMovementMessage =>
      'Esta noche, pon el teléfono sobre el colchón junto a tu almohada, boca abajo.';

  @override
  String get trackedNightStages => 'Fases';

  @override
  String trackedNightMeasuredSpan(String start, String end) {
    return '$start – $end medido';
  }

  @override
  String trackedNightInBed(String duration) {
    return '$duration en la cama';
  }

  @override
  String get trackedNightFeltAwful => 'Te sentiste fatal';

  @override
  String get trackedNightFeltPoor => 'Te sentiste mal';

  @override
  String get trackedNightFeltOkay => 'Te sentiste regular';

  @override
  String get trackedNightFeltGood => 'Te sentiste bien';

  @override
  String get trackedNightFeltGreat => 'Te sentiste genial';

  @override
  String get trackedNightDeleteNight => 'Eliminar noche';

  @override
  String trackedNightAsleepUntil(String time) {
    return 'Dormido hasta las $time';
  }

  @override
  String get trackedNightTimeAsleep => 'Tiempo dormido';

  @override
  String get trackedNightFellAsleepIn => 'Te dormiste en';

  @override
  String get trackedNightNotRecorded => 'No registrado';

  @override
  String get trackedNightNeverSettled => 'No llegaste a dormirte';

  @override
  String get trackedNightEfficiency => 'Eficiencia';

  @override
  String trackedNightEfficiencyValue(int percent) {
    return '$percent %';
  }

  @override
  String get trackedNightWokeUp => 'Te despertaste';

  @override
  String trackedNightAwakenings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count veces',
      one: '1 vez',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightLowestHeartRate => 'Frecuencia cardíaca más baja';

  @override
  String trackedNightHeartRateValue(int rate) {
    return '$rate lpm';
  }

  @override
  String get trackedNightHeartRateVariability =>
      'Variabilidad de la frecuencia cardíaca';

  @override
  String trackedNightHrvValue(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get trackedNightHowWeMeasureMessage =>
      'Las fases del teléfono son estimaciones.';

  @override
  String get trackedNightGotIt => 'Entendido';

  @override
  String get trackedNightMovementTitle => 'Movimiento';

  @override
  String get trackedNightMovementBody =>
      'Sobre el colchón, el teléfono nota cuando te giras. Los ratos largos sin moverte cuentan como sueño ligero o profundo.';

  @override
  String get trackedNightSoundTitle => 'Sonido';

  @override
  String get trackedNightSoundBody =>
      'El micrófono capta cuánto ruido hay en la habitación.';

  @override
  String get trackedNightEstimateTitle => 'Una estimación, no un diagnóstico';

  @override
  String get trackedNightEstimateBody =>
      'Un teléfono no puede ver el sueño REM. Un reloj con sensor de frecuencia cardíaca mide con más precisión.';

  @override
  String trackedNightSourcesMessage(String watch, String store) {
    return '$watch midió esta noche. GoodNight la leyó de $store.';
  }

  @override
  String trackedNightSourcesStages(String watch) {
    return 'De $watch, que mide con tu frecuencia cardíaca.';
  }

  @override
  String trackedNightSourcesTimesOnly(String watch) {
    return '$watch dio las horas de tu sueño, sin fases.';
  }

  @override
  String get trackedNightSourcesHeartRateTitle => 'Frecuencia cardíaca';

  @override
  String trackedNightSourcesHeartRate(String watch, String store) {
    return 'De $watch, leída de $store.';
  }

  @override
  String get trackedNightSourcesSoundsTitle => 'Sonidos';

  @override
  String get trackedNightSourcesSoundsPhone => 'Del teléfono en tu cama.';

  @override
  String get trackedNightSourcesSoundsNone =>
      'Empieza la noche en Esta noche con el teléfono en la cama para detectar ronquidos y habla.';

  @override
  String get trackedNightSourcePhoneLowSignal =>
      'Teléfono · solo horas, sin fases';

  @override
  String get trackedNightSourcePhoneTimes => 'Teléfono · solo horas';

  @override
  String get trackedNightSourcePhoneStages => 'Teléfono · fases estimadas';

  @override
  String get trackedNightSourceManual => 'Manual · solo horas';

  @override
  String trackedNightSourceHealthTimes(String store) {
    return '$store · solo horas';
  }

  @override
  String trackedNightSourceWatch(String watch, String store) {
    return '$watch · a través de $store';
  }

  @override
  String trackedNightSourceWatchTimes(String watch, String store) {
    return '$watch · a través de $store · solo horas';
  }

  @override
  String trackedNightTitle(String weekday) {
    return 'Noche del $weekday';
  }

  @override
  String trackedNightOlderTitle(String weekday, String date) {
    return '$weekday $date';
  }

  @override
  String get trackedNightScorePartial => 'Parcial';

  @override
  String get trackedNightScorePoor => 'Baja';

  @override
  String get trackedNightScoreFair => 'Aceptable';

  @override
  String get trackedNightScoreGood => 'Buena';

  @override
  String get trackedNightScoreGreat => 'Excelente';

  @override
  String get trackedNightScoreTooShort => 'Muy corta';

  @override
  String get trackedNightMicrophoneDenied =>
      'Activa el micrófono en Ajustes para medir la noche.';

  @override
  String get trackedNightAlarmUnsupported =>
      'Este teléfono no puede programar la alarma. Desactívala esta noche.';

  @override
  String get trackedNightStartFailed =>
      'No se pudo empezar la noche. Vuelve a intentarlo.';

  @override
  String get trackedNightNotificationsOffTitle =>
      'Las notificaciones están desactivadas';

  @override
  String get trackedNightNotificationsOffMessage =>
      'La alarma sonará igual, pero tu teléfono bloqueado no mostrará Posponer ni Detener. Actívalas para detenerla desde la pantalla de bloqueo.';

  @override
  String get trackedNightTurnOn => 'Activar';

  @override
  String get trackedNightStartAnyway => 'Empezar igualmente';

  @override
  String get trackedNightSetupTitle => 'Antes de dormir';

  @override
  String get trackedNightPlacementTitle => 'Teléfono sobre el colchón';

  @override
  String get trackedNightPlacementMessage =>
      'Junto a tu almohada, boca abajo. Nota cómo te mueves y escucha la habitación.';

  @override
  String get trackedNightCharging => 'Cargando. Todo listo para la noche.';

  @override
  String get trackedNightPlugInTitle => 'Conecta el cargador';

  @override
  String get trackedNightPlugInMessage =>
      'Medir toda la noche consume mucha batería.';

  @override
  String get trackedNightStart => 'Empezar';

  @override
  String get trackedNightShortTitle => 'Muy corta';

  @override
  String trackedNightShortMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutos es muy poco para medir una noche. ¿Descartarla?',
      one: '1 minuto es muy poco para medir una noche. ¿Descartarla?',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightDiscard => 'Descartar';

  @override
  String get trackedNightKeepIt => 'Conservarla';

  @override
  String get trackedNightDiscardFailed => 'No se pudo descartar la noche.';

  @override
  String trackedNightNotKept(String day) {
    return 'No se conservó: ya tienes una noche el $day';
  }

  @override
  String get trackedNightNoAlarm => 'Sin alarma';

  @override
  String trackedNightSmartFrom(String time) {
    return 'Inteligente desde las $time';
  }

  @override
  String trackedNightRingsAgainAt(String time) {
    return 'Vuelve a sonar a las $time';
  }

  @override
  String trackedNightWakeUpByRangAt(String wake, String rang) {
    return 'Despertar antes de las $wake · sonó a las $rang';
  }

  @override
  String trackedNightRangAt(String time) {
    return 'sonó a las $time';
  }

  @override
  String get trackedNightSnoozed => 'Pospuesta';

  @override
  String trackedNightSnooze(String duration) {
    return 'Posponer $duration';
  }

  @override
  String get trackedNightNoSnoozesLeft => 'No quedan posposiciones';

  @override
  String get trackedNightHoldToStop => 'Mantén para detener';
}
