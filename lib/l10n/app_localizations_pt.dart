// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get accountDeleteRemovesData => 'Seus dados no app';

  @override
  String accountDeleteRemovesSignIn(String email) {
    return 'Seu login ($email)';
  }

  @override
  String get accountDeleteSubscriptionNote =>
      'Isso não cancela sua assinatura: a cobrança continua pela loja de apps até você cancelá-la lá.';

  @override
  String get accountDeleteTitle => 'Apagar conta';

  @override
  String get accountDeleteGuestTitle => 'Apagar meus dados';

  @override
  String get accountDeleteIntro =>
      'Isto apaga para sempre dos nossos servidores, na hora:';

  @override
  String get accountDeleteAfter =>
      'Você vai sair da conta. Não dá para desfazer.';

  @override
  String get accountDeleteAlmostDone =>
      'Quase lá: seus dados foram apagados, mas seu login ainda não. Tente de novo para concluir.';

  @override
  String get accountDeleteFinish => 'Tentar de novo';

  @override
  String get accountDeleteConfirmTitle => 'Apagar tudo?';

  @override
  String get accountDeleteConfirmBody =>
      'Seus dados serão apagados para sempre.';

  @override
  String get accountDeleteConfirmAppleBody =>
      'Seus dados serão apagados para sempre. Inicie sessão com a Apple para confirmar.';

  @override
  String get accountDeleteConfirm => 'Apagar';

  @override
  String get accountDeleteSignInTitle => 'Confirme que é você';

  @override
  String get accountDeletePasswordBody =>
      'Digite sua senha para apagar sua conta.';

  @override
  String get accountDeleteSignInBody => 'Entre de novo para apagar sua conta.';

  @override
  String get accountDeleteSignInGoogleBody =>
      'Faça login com o Google de novo para apagar sua conta.';

  @override
  String get accountDeleteSignInAppleBody =>
      'Inicie sessão com a Apple de novo para apagar sua conta.';

  @override
  String get accountDeleteSignInOr => 'ou';

  @override
  String get accountDeleteUnavailable =>
      'Ainda não é possível apagar contas, então nada foi apagado.';

  @override
  String get accountDeleteOffline =>
      'Você está offline, então nada foi apagado. Conecte-se à internet e tente de novo.';

  @override
  String get accountDeletePasswordWrong => 'Senha incorreta';

  @override
  String get accountDeleteOtherAccount =>
      'Essa é outra conta. Entre com a que você usa aqui.';

  @override
  String get accountDeleteTooManyRequests =>
      'Muitas tentativas. Tente mais tarde';

  @override
  String get accountDeleteFailed =>
      'Não foi possível apagar seus dados. Tente de novo';

  @override
  String get accountPrivacyTitle => 'Privacidade';

  @override
  String get accountPrivacyShareUsage => 'Compartilhar dados de uso';

  @override
  String get accountPrivacyShareUsageInfo =>
      'Uso, relatórios de falhas e resultados das noites';

  @override
  String get accountPrivacyPolicy => 'Política de privacidade';

  @override
  String get accountPrivacySaveFailed =>
      'Não foi possível salvar sua escolha. Tente de novo';

  @override
  String get accountDeleteAlmostDoneTitle => 'Quase lá';

  @override
  String get accountDeleteAlmostDoneBody =>
      'seus dados foram apagados, mas seu login ainda não. Tente de novo para concluir.';

  @override
  String get accountKeepNightsTitle => 'Guarde suas noites';

  @override
  String get accountKeepNightsMessage =>
      'Com uma conta, suas noites ficam guardadas se você trocar de celular.';

  @override
  String get accountDeletedTitle => 'Conta apagada';

  @override
  String get accountDeletedMessage =>
      'Suas noites foram apagadas deste celular e do nosso servidor.';

  @override
  String get accountDeletedStartAgain => 'Começar de novo';

  @override
  String get accountSettingsTitle => 'Ajustes';

  @override
  String get accountSettingsAccount => 'Conta';

  @override
  String get accountSettingsHelp => 'Ajuda';

  @override
  String get accountSettingsHelpFeedback => 'Ajuda e feedback';

  @override
  String get accountSettingsDataPrivacy => 'Dados e privacidade';

  @override
  String get accountCreate => 'Criar uma conta';

  @override
  String get accountCreateInfo => 'Guarde suas noites se trocar de celular';

  @override
  String get accountSignIn => 'Entrar';

  @override
  String get accountSignedIn => 'Conectado';

  @override
  String get accountSignOut => 'Sair';

  @override
  String get accountMethodEmail => 'E-mail';

  @override
  String get accountShareAnalytics => 'Compartilhar análises de uso';

  @override
  String get accountShareAnalyticsInfoAppleHealth =>
      'Nunca valores do Apple Health nem gravações';

  @override
  String get accountShareAnalyticsInfoHealthConnect =>
      'Nunca valores do Health Connect nem gravações';

  @override
  String get alarmNotificationTitle => 'Bom dia';

  @override
  String get alarmNotificationSnooze => 'Soneca';

  @override
  String get alarmNotificationStop => 'Parar';

  @override
  String get alarmChannel => 'Alarme';

  @override
  String get alarmSettingsUnreadable =>
      'Não foi possível ler os ajustes do alarme. Mostrando o padrão.';

  @override
  String get alarmSettingsNotSaved =>
      'Não foi possível salvar os ajustes do alarme.';

  @override
  String get alarmSection => 'Alarme';

  @override
  String get alarmNotificationsOffLead => 'Notificações desativadas:';

  @override
  String get alarmNotificationsOffMessage => 'Soneca e Parar só no app.';

  @override
  String get alarmTurnOn => 'Ativar';

  @override
  String get alarmSmartWindow => 'Janela inteligente';

  @override
  String get alarmSmartWindowOff => 'Toca no seu horário de acordar';

  @override
  String get alarmSmartWindowOn => 'Onde começa o preparo da noite';

  @override
  String get alarmSmartWindowMessage =>
      'O preparo da noite começa aqui toda noite.';

  @override
  String get alarmSnooze => 'Soneca';

  @override
  String get alarmSnoozeMessage => 'Quanto tempo até tocar de novo.';

  @override
  String get alarmSnoozeLimit => 'Limite de sonecas';

  @override
  String get alarmSnoozeLimitMessage =>
      'Depois da última soneca, o alarme oferece só Parar.';

  @override
  String get alarmOff => 'Desativada';

  @override
  String get alarmNoLimit => 'Sem limite';

  @override
  String alarmSnoozes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sonecas',
      one: '$count soneca',
    );
    return '$_temp0';
  }

  @override
  String get announcementsChannelName => 'Novidades do GoodNight';

  @override
  String get announcementsChannelDescription => 'Novos sons, recursos e dicas.';

  @override
  String get appTitle => 'GoodNight';

  @override
  String get appStartFailedTitle => 'Não foi possível iniciar';

  @override
  String get appStartFailedMessage => 'Verifique sua conexão e tente de novo.';

  @override
  String get appTryAgain => 'Tentar de novo';

  @override
  String get authSignIn => 'Entrar';

  @override
  String get authSignUp => 'Criar conta';

  @override
  String get authSignInWithEmail => 'Entrar com e-mail';

  @override
  String get authEmail => 'E-mail';

  @override
  String get authPassword => 'Senha';

  @override
  String get authForgotPassword => 'Esqueceu a senha?';

  @override
  String get authSwitchToSignUp => 'Não tem uma conta? Crie uma';

  @override
  String get authSwitchToSignIn => 'Já tem uma conta? Entre';

  @override
  String get authContinueWithGoogle => 'Continuar com o Google';

  @override
  String get authContinueWithApple => 'Continuar com a Apple';

  @override
  String get authUseEmail => 'Usar e-mail';

  @override
  String get authOtherOptions => 'Outras opções';

  @override
  String get authContinueAsGuest => 'Continuar como convidado';

  @override
  String get authSigningIn => 'Entrando…';

  @override
  String authTerms(String terms, String privacy) {
    return 'Ao continuar, você concorda com os $terms e a $privacy.';
  }

  @override
  String get authTermsLink => 'Termos';

  @override
  String get authPrivacyLink => 'Política de Privacidade';

  @override
  String get authInvalidEmail => 'Digite um e-mail válido';

  @override
  String get authShortPassword => 'Use pelo menos 6 caracteres';

  @override
  String get authResetSent => 'E-mail de redefinição de senha enviado';

  @override
  String get authSignInFailed => 'O login não foi concluído. Tente de novo.';

  @override
  String get authLinkFailed => 'Não foi possível entrar. Tente de novo.';

  @override
  String get authNotNow => 'Agora não';

  @override
  String get authReplaceGuestTitle => 'Usar sua conta existente?';

  @override
  String get authReplaceGuestBody =>
      'Suas noites neste celular ficam. A partir de agora, valem os ajustes da própria conta.';

  @override
  String get authReplaceGuestConfirm => 'Usar conta existente';

  @override
  String get authVerifyEmailTitle => 'Confira seu e-mail';

  @override
  String get authVerifyEmailBody =>
      'Toque no link que enviamos para concluir a criação da sua conta. Continuamos assim que for confirmado.';

  @override
  String get authSentTo => 'Enviado para';

  @override
  String get authWaitingForVerification => 'Aguardando confirmação…';

  @override
  String get authResendEmail => 'Reenviar e-mail';

  @override
  String authResendIn(String seconds) {
    return 'Reenviar em $seconds s';
  }

  @override
  String get authEmailSent => 'E-mail enviado';

  @override
  String get authUseAnotherAccount => 'Usar outro e-mail';

  @override
  String get authChangeEmailTitle => 'Alterar e-mail';

  @override
  String get authChangeEmailBody =>
      'Vamos enviar um novo link. Seus dados ficam nesta conta.';

  @override
  String get authNewEmail => 'Novo e-mail';

  @override
  String get authSendLink => 'Enviar link';

  @override
  String get authSignOutInstead => 'Sair da conta';

  @override
  String get authVerificationFailed => 'Algo deu errado. Tente de novo.';

  @override
  String get authTooManyEmails =>
      'Espere um minuto antes de enviar outro e-mail.';

  @override
  String get authErrorWrongCredentials => 'E-mail ou senha incorretos';

  @override
  String get authErrorEmailInUse => 'Este e-mail já está cadastrado';

  @override
  String get authErrorWeakPassword => 'A senha é fraca demais';

  @override
  String get authErrorInvalidEmail => 'O endereço de e-mail não é válido';

  @override
  String get authErrorRecentLogin => 'Entre de novo para continuar';

  @override
  String get authErrorSignIn => 'Não foi possível entrar. Tente de novo';

  @override
  String get authErrorGeneric => 'Algo deu errado. Tente de novo';

  @override
  String get authSignInWithApple => 'Iniciar sessão com a Apple';

  @override
  String get authEmailHint => 'voce@exemplo.com';

  @override
  String get authPasswordHint => 'Pelo menos 6 caracteres';

  @override
  String get authOrWithEmail => 'ou com e-mail';

  @override
  String get backupNotYet => 'Ainda sem backup';

  @override
  String get backupJustNow => 'Backup · agora mesmo';

  @override
  String backupMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Backup · há $minutes min',
      one: 'Backup · há $minutes min',
    );
    return '$_temp0';
  }

  @override
  String backupHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Backup · há $hours h',
      one: 'Backup · há $hours h',
    );
    return '$_temp0';
  }

  @override
  String get backupYesterday => 'Backup · ontem';

  @override
  String backupDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Backup · há $days dias',
      one: 'Backup · há $days dia',
    );
    return '$_temp0';
  }

  @override
  String get backupExport => 'Exportar minhas noites';

  @override
  String get backupExportInfo => 'O resumo de cada noite, em CSV e JSON';

  @override
  String get backupDeleteAll => 'Apagar todas as noites';

  @override
  String get backupDeleteAllTitle => 'Apagar todas as noites?';

  @override
  String get backupDeleteAllMessage =>
      'Todas as noites, clipes e registros serão apagados, neste celular e no nosso servidor. Sua conta e seus ajustes ficam.';

  @override
  String get backupDeleteAllFailed =>
      'Não foi possível apagar todas as noites. Tente de novo.';

  @override
  String get backupExportFailed =>
      'Não foi possível exportar suas noites. Tente de novo.';

  @override
  String get backupDeletedAll => 'Todas as noites apagadas';

  @override
  String get captureNotificationChannel => 'Noite';

  @override
  String get captureNotificationTitle => 'Acompanhando sua noite';

  @override
  String get captureMicrophoneOff => 'O microfone está desativado.';

  @override
  String get captureMicrophoneOffMessage =>
      'Sem ele, não dá para medir a noite.';

  @override
  String get captureAllowMicrophone => 'Permitir microfone';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonRetry => 'Tentar de novo';

  @override
  String get coreStageAwake => 'Acordado';

  @override
  String get coreStageRem => 'REM';

  @override
  String get coreStageLight => 'Leve';

  @override
  String get coreStageDeep => 'Profundo';

  @override
  String coreStageDuration(String stage, String duration) {
    return '$stage $duration';
  }

  @override
  String coreStagesLabel(String summary) {
    return 'Fases do sono: $summary';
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
  String get coreSoundSnoring => 'Ronco';

  @override
  String get coreSoundCough => 'Tosse';

  @override
  String get coreSoundTalking => 'Fala';

  @override
  String get coreSoundNoise => 'Barulho';

  @override
  String coreSoundHeard(String sound) {
    return '$sound, ouvido';
  }

  @override
  String get coreBed => 'Deitar';

  @override
  String get coreWake => 'Acordar';

  @override
  String coreNightTime(String name, String time) {
    return '$name $time';
  }

  @override
  String coreNightTimeNote(String name, String time, String note) {
    return '$name $time, $note';
  }

  @override
  String get coreHoldLabel => 'Segure para encerrar a noite';

  @override
  String get coreHoldHint => 'Segure para encerrar';

  @override
  String get coreHoldDone => 'Bom dia';

  @override
  String get coreHoldKeep => 'Continue segurando…';

  @override
  String get coreClipDelete => 'Apagar';

  @override
  String coreClipPlayed(String position, String length) {
    return 'Tocado $position de $length';
  }

  @override
  String get coreClipPrevious => 'Clipe anterior';

  @override
  String get coreClipNext => 'Próximo clipe';

  @override
  String get corePause => 'Pausar';

  @override
  String get corePlay => 'Tocar';

  @override
  String get coreClose => 'Fechar';

  @override
  String get coreBack => 'Voltar';

  @override
  String get coreSettings => 'Ajustes';

  @override
  String get coreTurnOn => 'Ativar';

  @override
  String get corePlacementLabel =>
      'O celular no colchão, ao lado do travesseiro, com a tela para baixo';

  @override
  String get coreTabTonight => 'Hoje à noite';

  @override
  String get coreTabJournal => 'Diário';

  @override
  String get coreTabInsights => 'Análises';

  @override
  String get coreTabSounds => 'Sons';

  @override
  String get coreScoreNone => 'Sem pontuação.';

  @override
  String coreScoreNoneReason(String reason) {
    return 'Sem pontuação. $reason';
  }

  @override
  String coreScore(int score) {
    return 'Pontuação $score';
  }

  @override
  String coreScoreWord(int score, String word) {
    return 'Pontuação $score, $word';
  }

  @override
  String get coreSounds => 'Sons';

  @override
  String get coreSoundsNone => 'Sons: nenhum';

  @override
  String coreSoundsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sons: $count durante a noite',
      one: 'Sons: $count durante a noite',
    );
    return '$_temp0';
  }

  @override
  String get corePlayMusic => 'Tocar música';

  @override
  String get coreMuteMusic => 'Silenciar música';

  @override
  String coreProgressSteps(int done, int steps) {
    return '$done de $steps';
  }

  @override
  String get coreMetricNoValue => 'sem valor';

  @override
  String get coreMetricBetter => 'melhor';

  @override
  String get coreMetricWorse => 'pior';

  @override
  String get coreHours => 'Horas';

  @override
  String get coreMinutes => 'Minutos';

  @override
  String get coreHoursUnit => 'h';

  @override
  String get coreMinutesUnit => 'min';

  @override
  String get coreAmPm => 'AM ou PM';

  @override
  String get coreMoodAwful => 'Péssimo';

  @override
  String get coreMoodPoor => 'Ruim';

  @override
  String get coreMoodOkay => 'Mais ou menos';

  @override
  String get coreMoodGood => 'Bem';

  @override
  String get coreMoodGreat => 'Ótimo';

  @override
  String get coreMoodLabel => 'Como você se sente';

  @override
  String coreTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get coreDeleteNightTitle => 'Apagar esta noite?';

  @override
  String coreDeleteNightMessage(String day, String times) {
    return '$day, $times. Não dá para recuperá-la.';
  }

  @override
  String get coreDeleteNight => 'Apagar noite';

  @override
  String get coreKeepIt => 'Manter';

  @override
  String coreSunsetAt(String time) {
    return 'pôr do sol $time';
  }

  @override
  String coreSunriseAt(String time) {
    return 'nascer do sol $time';
  }

  @override
  String coreBpm(int bpm) {
    return '$bpm bpm';
  }

  @override
  String get coreSunset => 'Pôr do sol';

  @override
  String get coreSunrise => 'Nascer do sol';

  @override
  String coreSunsetTime(String time) {
    return 'Pôr do sol $time';
  }

  @override
  String coreSunriseTime(String time) {
    return 'Nascer do sol $time';
  }

  @override
  String get corePuffIdle => 'Puff, à toa';

  @override
  String get corePuffSleepy => 'Puff, com sono';

  @override
  String get corePuffAsleep => 'Puff, dormindo';

  @override
  String get corePuffWaking => 'Puff, acordando';

  @override
  String get corePuffHappy => 'Puff, feliz';

  @override
  String get corePuffConcerned => 'Puff, preocupado';

  @override
  String get corePuffCelebrating => 'Puff, comemorando';

  @override
  String get coreSleepWaveWaves =>
      'O sono vem em ondas, mais ou menos a cada 90 minutos.';

  @override
  String get coreSleepWaveLightDeep =>
      'Leve, depois profundo, depois leve de novo.';

  @override
  String get coreSleepWaveHeavy =>
      'Acordar do sono profundo é o que deixa você pesado.';

  @override
  String coreSleepWaveWakeUpBy(String time) {
    return 'Você acorda até as $time. A noite segue seu fluxo.';
  }

  @override
  String coreSleepWaveValley(String time) {
    return 'Um alarme comum às $time cairia num vale profundo.';
  }

  @override
  String coreSleepWaveWaits(String time) {
    return 'A partir das $time, ele espera seu momento mais leve.';
  }

  @override
  String get coreSleepWaveEarly =>
      'Um pouco mais cedo, no sono leve: uma manhã melhor, sem perder sono.';

  @override
  String get coreSleepWaveWhatIf => 'E SE';

  @override
  String coreSleepWavePlain(String time) {
    return 'Um alarme comum às $time: grogue';
  }

  @override
  String get coreSleepWavePlainAlarm => 'um alarme comum';

  @override
  String coreSleepWaveWakeBy(String time) {
    return 'Acordar até as $time';
  }

  @override
  String get coreSleepWaveLight => 'leve';

  @override
  String get coreSleepWaveDeep => 'profundo';

  @override
  String get coreSleepWaveCycle => 'cerca de 90 min';

  @override
  String get coreTourPhoneRests =>
      'Seu celular fica no colchão, ao lado do travesseiro.';

  @override
  String get coreTourFeelsBreathing =>
      'Ele sente sua respiração regular e seus pequenos movimentos.';

  @override
  String get coreTourBecomeStages =>
      'Eles viram suas fases do sono: leve, profundo, acordado.';

  @override
  String get coreTourMicrophone => 'O microfone também ouve a noite.';

  @override
  String get coreTourSoundsKinds =>
      'Ronco, uma tosse, algumas palavras dormindo.';

  @override
  String get coreTourEachLands =>
      'Cada um aparece na sua noite, na hora em que aconteceu.';

  @override
  String get coreTourBreathing => 'Respiração, movimento';

  @override
  String get coreTourStages => 'Fases';

  @override
  String get coreTapToSkip => 'Toque para pular';

  @override
  String get coreTourNightTitle => 'Noite de sexta-feira';

  @override
  String get coreTourScoreWord => 'Boa';

  @override
  String get coreTourSource => 'Celular · fases estimadas';

  @override
  String get coreTourHowWeMeasure => 'Como medimos';

  @override
  String coreTourInBed(String duration) {
    return '$duration na cama';
  }

  @override
  String coreClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count clipes',
      one: '$count clipe',
    );
    return '$_temp0';
  }

  @override
  String get coreTourTimeAsleep => 'Tempo dormindo';

  @override
  String get coreTourFellAsleepIn => 'Pegou no sono em';

  @override
  String get coreTourEfficiency => 'Eficiência';

  @override
  String get coreTourWokeUp => 'Acordou';

  @override
  String coreTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vezes',
      one: '$count vez',
    );
    return '$_temp0';
  }

  @override
  String get coreSkip => 'Pular';

  @override
  String get coreAllSounds => 'Todos os sons';

  @override
  String get coreOrbCloseLevel => 'Fechar o volume';

  @override
  String get coreOrbSetLevel => 'Ajustar o volume';

  @override
  String coreOrbDownloading(String name) {
    return '$name, baixando';
  }

  @override
  String coreOrbInMix(String name) {
    return '$name, no seu mix';
  }

  @override
  String coreOrbNotInMix(String name) {
    return '$name, fora do seu mix';
  }

  @override
  String coreOrbVolume(String name) {
    return 'Volume de $name';
  }

  @override
  String get coreHowOften => 'Frequência';

  @override
  String coreHowOftenOf(int n, int count) {
    return 'Frequência, $n de $count';
  }

  @override
  String get feedbackTitle => 'Ajuda e feedback';

  @override
  String get feedbackMessage => 'Mensagem';

  @override
  String get feedbackMessageHint =>
      'Conte o que aconteceu ou o que você gostaria…';

  @override
  String get feedbackEmail => 'E-mail para nossa resposta';

  @override
  String get feedbackNote =>
      'Incluímos a versão do app, o aparelho e o ID da conta para ajudar mais rápido.';

  @override
  String get feedbackSend => 'Enviar';

  @override
  String get feedbackSent => 'Obrigado! Sua mensagem está a caminho.';

  @override
  String get feedbackFailed =>
      'Não foi possível enviar sua mensagem. Tente de novo.';

  @override
  String get feedbackOffline => 'Sem conexão com a internet';

  @override
  String get feedbackEmptyMessage => 'Escreva uma mensagem primeiro';

  @override
  String get feedbackBadEmail => 'Digite um e-mail válido ou deixe em branco';

  @override
  String get feedbackEmailHint => 'voce@exemplo.com';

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
  String get gateUpdateRequiredTitle => 'Hora de atualizar';

  @override
  String get gateUpdateRequiredMessage =>
      'Esta versão do GoodNight não tem mais suporte. Atualize para continuar acompanhando suas noites.';

  @override
  String get gateUpdate => 'Atualizar';

  @override
  String get gateMaintenanceTitle => 'Em manutenção';

  @override
  String get gateMaintenanceMessage =>
      'Estamos fazendo algumas melhorias. Tente de novo daqui a pouco.';

  @override
  String get gateTryAgain => 'Tentar de novo';

  @override
  String get gateChecking => 'Verificando';

  @override
  String get gateUpdateAvailableTitle => 'Uma nova versão está pronta';

  @override
  String get gateUpdateAvailableMessage =>
      'Atualize o GoodNight para ter as últimas correções e melhorias.';

  @override
  String get gateLater => 'Depois';

  @override
  String get hapticsNotSaved => 'Não foi possível salvar a Vibração.';

  @override
  String get hapticsTitle => 'Vibração';

  @override
  String get hapticsSubtitle => 'Toques leves nos momentos-chave';

  @override
  String healthNotReached(String source) {
    return 'Não foi possível acessar o $source.';
  }

  @override
  String get healthRowSubtitle => 'Noites do seu relógio';

  @override
  String get healthNotInstalled => 'Não instalado';

  @override
  String get healthOff => 'Desativado';

  @override
  String get healthNoData => 'Ainda sem dados';

  @override
  String get healthReading => 'Lendo';

  @override
  String get healthOpenHealthApp => 'Abrir o app Saúde';

  @override
  String get healthOpenHealthConnect => 'Abrir o Health Connect';

  @override
  String get healthReadsSleep => 'Sono e suas fases';

  @override
  String get healthReadsHeart => 'Frequência cardíaca e VFC';

  @override
  String get healthReadsBreathing =>
      'Frequência respiratória e oxigênio no sangue';

  @override
  String get healthReadsTemperature => 'Temperatura do pulso';

  @override
  String get healthReadsActivity => 'Passos e exercícios';

  @override
  String get healthOnlyReadsHealth =>
      'O GoodNight só lê. Ele nunca grava no app Saúde.';

  @override
  String get healthOnlyReadsHealthConnect =>
      'O GoodNight só lê. Ele nunca grava no Health Connect.';

  @override
  String get healthConnectNotInstalled =>
      'O Health Connect ainda não está neste celular.';

  @override
  String get healthGetHealthConnect => 'Instalar o Health Connect';

  @override
  String get healthNothingFromHealth => 'Nada chegou do app Saúde ainda.';

  @override
  String get healthNothingFromHealthConnect =>
      'Nada chegou do Health Connect ainda.';

  @override
  String get healthNoDataIos =>
      'O iOS não informa aos apps o que você permitiu. Se você permitiu o sono, a próxima noite do seu relógio aparece aqui de manhã. Se nada chegar, ative o GoodNight no app Saúde.';

  @override
  String get healthNoDataAndroid =>
      'Se o app do seu relógio grava o sono no Health Connect, a próxima noite dele aparece aqui de manhã.';

  @override
  String get healthOffMessage =>
      'As noites do seu relógio chegam toda manhã com suas fases e, junto com elas:';

  @override
  String healthConnect(String source) {
    return 'Conectar $source';
  }

  @override
  String get healthIosAsksNext => 'O iOS pergunta em seguida.';

  @override
  String get healthHealthConnectAsksNext =>
      'O Health Connect pergunta em seguida.';

  @override
  String healthLastNight(String source) {
    return 'Última noite do $source.';
  }

  @override
  String healthLastNightReadAt(String source, String time) {
    return 'Última noite do $source, lida às $time.';
  }

  @override
  String get insightsTitle => 'Análises';

  @override
  String get insightsFailedTitle => 'Não foi possível abrir suas noites';

  @override
  String get insightsFailedMessage => 'Algo deu errado neste celular.';

  @override
  String get insightsTryAgain => 'Tentar de novo';

  @override
  String get insightsWeek => 'Semana';

  @override
  String get insightsMonth => 'Mês';

  @override
  String get insightsPreviousWeek => 'Semana anterior';

  @override
  String get insightsPreviousMonth => 'Mês anterior';

  @override
  String get insightsNextWeek => 'Próxima semana';

  @override
  String get insightsNextMonth => 'Próximo mês';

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
    return '$first de $firstYear – $last de $lastYear';
  }

  @override
  String insightsNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count noites',
      one: '$count noite',
    );
    return '$_temp0';
  }

  @override
  String insightsPeriodNightsAgainst(int count, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count noites',
      one: '$count noite',
    );
    return '$_temp0 · comparado a $period';
  }

  @override
  String insightsNightsToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mais três noites',
      two: 'Mais duas noites',
      one: 'Mais $count noite',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Só $count noites nesta semana',
      one: 'Só $count noite nesta semana',
      zero: 'Nenhuma noite nesta semana',
    );
    return '$_temp0';
  }

  @override
  String insightsFewNightsMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Só $count noites neste mês',
      one: 'Só $count noite neste mês',
      zero: 'Nenhuma noite neste mês',
    );
    return '$_temp0';
  }

  @override
  String get insightsFirstWeekMessage =>
      'Sua primeira semana aparece aqui depois de três noites.';

  @override
  String get insightsFirstMonthMessage =>
      'Seu primeiro mês aparece aqui depois de três noites.';

  @override
  String get insightsWeekNeedsNights =>
      'Uma semana precisa de três noites para aparecer.';

  @override
  String get insightsMonthNeedsNights =>
      'Um mês precisa de três noites para aparecer.';

  @override
  String get insightsScore => 'Pontuação';

  @override
  String get insightsAverage => 'média';

  @override
  String get insightsTimeAsleep => 'Tempo dormindo';

  @override
  String get insightsScoreSemantic => 'Pontuação por noite';

  @override
  String insightsScoreSemanticAverage(int average) {
    return 'Pontuação por noite, média $average';
  }

  @override
  String get insightsTimeAsleepSemantic =>
      'Tempo dormindo por noite comparado à sua meta';

  @override
  String get insightsScoreSameWeek => 'Igual à semana anterior';

  @override
  String get insightsScoreSameMonth => 'Igual ao mês anterior';

  @override
  String insightsScoreChangeWeek(String change) {
    return '$change em relação à semana anterior';
  }

  @override
  String insightsScoreChangeMonth(String change) {
    return '$change em relação ao mês anterior';
  }

  @override
  String get insightsGoalExact => 'exatamente sua meta';

  @override
  String insightsGoalUnder(String distance, String goal) {
    return '$distance abaixo da sua meta de $goal';
  }

  @override
  String insightsGoalOver(String distance, String goal) {
    return '$distance acima da sua meta de $goal';
  }

  @override
  String insightsGoalReached(int reached, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count noites',
      one: '$count noite',
    );
    return '$reached de $_temp0 atingiram sua meta.';
  }

  @override
  String get insightsBedAndWake => 'Deitar e acordar';

  @override
  String insightsTargets(String bed, String wake) {
    return 'metas $bed – $wake';
  }

  @override
  String insightsClockRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get insightsOnAverage => 'em média';

  @override
  String insightsBedWakeSemantic(String bed, String wake) {
    return 'Horários de deitar e acordar por noite, em média das $bed às $wake';
  }

  @override
  String get insightsSunTitle => 'Deitar, acordar e o sol';

  @override
  String insightsDaylightLength(String length) {
    return 'Luz do dia $length';
  }

  @override
  String insightsSunSemantic(String sunset, String sunrise) {
    return 'Horários de deitar e acordar por noite comparados à luz do dia, pôr do sol $sunset, nascer do sol $sunrise';
  }

  @override
  String get insightsAsleep => 'Dormindo';

  @override
  String get insightsDaylight => 'Luz do dia';

  @override
  String get insightsWakeAroundSunrise => 'Você acorda perto do nascer do sol.';

  @override
  String insightsWakeBeforeSunrise(String duration) {
    return 'Você acorda cerca de $duration antes do nascer do sol.';
  }

  @override
  String insightsWakeAfterSunrise(String duration) {
    return 'Você acorda cerca de $duration depois do nascer do sol.';
  }

  @override
  String insightsDaysAsLong(String day) {
    return 'Os dias estão tão longos quanto em $day.';
  }

  @override
  String insightsDaysShorter(String duration, String day) {
    return 'Os dias estão $duration mais curtos que em $day.';
  }

  @override
  String insightsDaysLonger(String duration, String day) {
    return 'Os dias estão $duration mais longos que em $day.';
  }

  @override
  String insightsDayInYear(String day, int year) {
    return '$day de $year';
  }

  @override
  String get insightsRegularity => 'Regularidade';

  @override
  String get insightsBedSpread => 'Variação ao deitar';

  @override
  String get insightsWakeSpread => 'Variação ao acordar';

  @override
  String insightsSpreadValue(String duration) {
    return '± $duration';
  }

  @override
  String get insightsSpreadSame => 'Tão estável quanto antes';

  @override
  String insightsSpreadSteadier(String duration) {
    return '$duration mais estável';
  }

  @override
  String insightsSpreadLessSteady(String duration) {
    return '$duration menos estável';
  }

  @override
  String get insightsSpreadNote =>
      'O quanto uma noite comum se afasta do seu horário médio.';

  @override
  String get insightsStages => 'Fases';

  @override
  String insightsStagesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count noites',
      one: '$count noite',
    );
    return '$_temp0 · noite média';
  }

  @override
  String get insightsSleepDebt => 'Dívida de sono';

  @override
  String get insightsDebtLastDays => 'últimos 14 dias';

  @override
  String get insightsDebtOverLastDays => 'nos últimos 14 dias';

  @override
  String get insightsDebtOverTheseDays => 'nestes 14 dias';

  @override
  String insightsDebtSemanticLastDays(String debt) {
    return 'Dívida de sono nos últimos 14 dias: $debt';
  }

  @override
  String insightsDebtSemanticPeriod(String period, String debt) {
    return 'Dívida de sono em $period: $debt';
  }

  @override
  String insightsDebtNote(String goal) {
    return 'Cada noite abaixo de $goal aumenta a dívida; cada noite acima paga uma parte.';
  }

  @override
  String get insightsFactors => 'Fatores';

  @override
  String get insightsLast90Days => 'últimos 90 dias';

  @override
  String get insightsFactorsWaiting =>
      'Um fator aparece quando tem 5 noites com ele e 5 sem, nos últimos 90 dias.';

  @override
  String get insightsFactorsIntro =>
      'Suas noites com cada fator, comparadas às noites sem ele. Não é uma causa, só o que aconteceu.';

  @override
  String get insightsFactorBarsScore =>
      'Barras: pontuação nessas noites, comparada às noites sem. Toque em uma para ler.';

  @override
  String get insightsFactorBarsTimeAsleep =>
      'Barras: minutos dormindo nessas noites, comparados às noites sem. Toque em uma para ler.';

  @override
  String get insightsFactorActiveDay => 'Dia ativo';

  @override
  String get insightsFactorWorkout => 'Treino';

  @override
  String get insightsFactorLateWorkout => 'Treino tarde';

  @override
  String get insightsTagCaffeineLate => 'Cafeína tarde';

  @override
  String get insightsTagAlcohol => 'Álcool';

  @override
  String get insightsTagLateMeal => 'Jantar tarde';

  @override
  String get insightsTagExercise => 'Exercício';

  @override
  String get insightsTagStress => 'Estresse';

  @override
  String get insightsTagScreenInBed => 'Tela na cama';

  @override
  String get insightsTagNap => 'Cochilo';

  @override
  String get insightsTagUnwell => 'Mal-estar';

  @override
  String get insightsTagInSentenceCaffeineLate => 'cafeína tarde';

  @override
  String get insightsTagInSentenceAlcohol => 'álcool';

  @override
  String get insightsTagInSentenceLateMeal => 'jantar tarde';

  @override
  String get insightsTagInSentenceExercise => 'exercício';

  @override
  String get insightsTagInSentenceStress => 'estresse';

  @override
  String get insightsTagInSentenceScreenInBed => 'tela na cama';

  @override
  String get insightsTagInSentenceNap => 'cochilo';

  @override
  String get insightsTagInSentenceUnwell => 'mal-estar';

  @override
  String get insightsNightsWithCaffeineLate => 'com cafeína tarde';

  @override
  String get insightsNightsWithAlcohol => 'com álcool';

  @override
  String get insightsNightsWithLateMeal => 'com jantar tarde';

  @override
  String get insightsNightsWithExercise => 'com exercício';

  @override
  String get insightsNightsWithStress => 'com estresse';

  @override
  String get insightsNightsWithScreenInBed => 'com tela na cama';

  @override
  String get insightsNightsAfterNap => 'depois de um cochilo';

  @override
  String get insightsNightsWhenUnwell => 'em que você se sentiu mal';

  @override
  String get insightsNightsAfterActiveDay => 'depois de um dia ativo';

  @override
  String get insightsNightsAfterWorkout => 'depois de um treino';

  @override
  String get insightsNightsAfterLateWorkout => 'depois de um treino tarde';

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
      other: 'Nas $count noites',
      one: 'Em $count noite',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'sua pontuação foi $points menor',
      'higher': 'sua pontuação foi $points maior',
      'other': 'sua pontuação foi a mesma',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'você dormiu $duration a menos',
      'more': 'você dormiu $duration a mais',
      'other': 'você dormiu o mesmo tempo',
    });
    return '$_temp0 $nights, $_temp1 e $_temp2.';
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
      other: 'Nas $count noites',
      one: 'Em $count noite',
    );
    String _temp1 = intl.Intl.selectLogic(score, {
      'lower': 'sua pontuação foi $points menor',
      'higher': 'sua pontuação foi $points maior',
      'other': 'sua pontuação foi a mesma',
    });
    String _temp2 = intl.Intl.selectLogic(slept, {
      'less': 'você dormiu $duration a menos',
      'more': 'você dormiu $duration a mais',
      'other': 'você dormiu o mesmo tempo',
    });
    return 'Do $source. $_temp0 $nights, $_temp1 e $_temp2.';
  }

  @override
  String insightsFactorProgressWith(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total noites',
      one: '$total noite',
    );
    return '$count de $_temp0 com';
  }

  @override
  String insightsFactorProgressWithout(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total noites',
      one: '$total noite',
    );
    return '$count de $_temp0 sem';
  }

  @override
  String insightsGatheringOne(String first) {
    return '$first ainda está juntando noites.';
  }

  @override
  String insightsGatheringTwo(String first, String second) {
    return '$first e $second ainda estão juntando noites.';
  }

  @override
  String insightsGatheringMore(String first, String second, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'mais $count tags',
      one: 'mais $count tag',
    );
    return '$first, $second e $_temp0 ainda estão juntando noites.';
  }

  @override
  String get journalTitle => 'Diário';

  @override
  String get journalAddNight => 'Adicionar noite';

  @override
  String get journalDeleteFailed =>
      'Não foi possível apagar a noite. Tente de novo.';

  @override
  String get journalLoadFailedTitle => 'Não foi possível abrir suas noites';

  @override
  String get journalLoadFailedMessage => 'Algo deu errado neste celular.';

  @override
  String get journalTryAgain => 'Tentar de novo';

  @override
  String get journalEmptyTitle => 'Ainda não há noites';

  @override
  String get journalEmptyMessage =>
      'Suas noites vão se juntar aqui, uma a cada manhã.';

  @override
  String journalMonthAverages(int score, String duration) {
    return 'Média $score · $duration';
  }

  @override
  String get journalDelete => 'Apagar';

  @override
  String get journalManual => 'Manual';

  @override
  String get journalEditNight => 'Editar noite';

  @override
  String get journalAddNightMessage =>
      'Os horários de deitar e acordar dão uma pontuação parcial.';

  @override
  String get journalEditNightMessage =>
      'Adicionada por você · pontuação parcial';

  @override
  String get journalSave => 'Salvar';

  @override
  String get journalDeleteNight => 'Apagar noite';

  @override
  String get journalWakeNotAfterBed =>
      'O horário de acordar precisa ser depois do de deitar';

  @override
  String journalTooLong(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Uma noite pode ter no máximo $hours horas',
      one: 'Uma noite pode ter no máximo $hours hora',
    );
    return '$_temp0';
  }

  @override
  String get journalInFuture => 'Esta noite ainda não terminou';

  @override
  String get journalWokeUpOn => 'Acordou em';

  @override
  String journalDayTaken(String day) {
    return 'Você já tem uma noite em $day';
  }

  @override
  String get journalOpenIt => 'Abrir';

  @override
  String get journalBedTime => 'Hora de deitar';

  @override
  String get journalWakeTime => 'Hora de acordar';

  @override
  String journalInBed(String duration) {
    return '$duration na cama';
  }

  @override
  String get journalSaveFailed =>
      'Não foi possível salvar a noite. Tente de novo.';

  @override
  String get journalWokeUpOnMessage =>
      'A noite pertence ao dia em que você acordou.';

  @override
  String get journalDone => 'OK';

  @override
  String get journalToday => 'Hoje';

  @override
  String get journalYesterday => 'Ontem';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get languagePhone => 'Idioma do celular';

  @override
  String languagePhoneNow(String language) {
    return 'Idioma do celular ($language)';
  }

  @override
  String get languageSaveFailed => 'Não foi possível salvar o idioma.';

  @override
  String get nightTagCaffeineLate => 'Cafeína tarde';

  @override
  String get nightTagAlcohol => 'Álcool';

  @override
  String get nightTagLateMeal => 'Jantar tarde';

  @override
  String get nightTagExercise => 'Exercício';

  @override
  String get nightTagStress => 'Estresse';

  @override
  String get nightTagScreenInBed => 'Tela na cama';

  @override
  String get nightTagNap => 'Cochilo';

  @override
  String get nightTagUnwell => 'Mal-estar';

  @override
  String get nightTargetsReadFailed =>
      'Não foi possível ler suas metas de sono.';

  @override
  String get nightTargetsSaveFailed =>
      'Não foi possível salvar suas metas de sono.';

  @override
  String get nightSettingsSection => 'Sono';

  @override
  String get nightSleepGoal => 'Meta de sono';

  @override
  String get nightWakeUpBy => 'Acordar até';

  @override
  String nightWakeOutOfRange(String earliest, String latest) {
    return 'A hora de acordar deve ficar entre $earliest e $latest.';
  }

  @override
  String nightGoalTooLong(String longest) {
    return 'A meta de sono pode ser de no máximo $longest.';
  }

  @override
  String get nightBed => 'Deitar';

  @override
  String get nightBedSubtitle => 'Pela sua meta e janela inteligente';

  @override
  String get nightSave => 'Salvar';

  @override
  String nightActivityWakeUpBy(String time) {
    return 'Acordar até as $time';
  }

  @override
  String nightActivitySmartFrom(String time) {
    return 'Inteligente a partir das $time';
  }

  @override
  String get nightActivitySnoozed => 'Soneca ativada';

  @override
  String nightActivityRingsAgainAt(String time) {
    return 'Toca de novo às $time';
  }

  @override
  String get nightActivityGoodMorning => 'Bom dia';

  @override
  String nightActivityWakeUpByRangAt(String wake, String rang) {
    return 'Acordar até as $wake · tocou às $rang';
  }

  @override
  String get nightActivityTapToEnd => 'Toque para encerrar sua noite';

  @override
  String nightActivitySnooze(String duration) {
    return 'Soneca $duration';
  }

  @override
  String get nightActivityStop => 'Parar';

  @override
  String get onboardingContinue => 'Continuar';

  @override
  String get onboardingNotNow => 'Agora não';

  @override
  String get onboardingTryAgain => 'Tentar de novo';

  @override
  String get onboardingSave => 'Salvar';

  @override
  String get onboardingBack => 'Voltar';

  @override
  String get onboardingHaveAccount => 'Já tenho uma conta';

  @override
  String onboardingSystemAsksNext(String system) {
    return 'O $system pergunta em seguida.';
  }

  @override
  String get onboardingStoreAppleHealth => 'Apple Health';

  @override
  String get onboardingStoreHealthApp => 'Saúde';

  @override
  String get onboardingStoreHealthConnect => 'Health Connect';

  @override
  String get onboardingFinishSignInFailed =>
      'Não foi possível concluir o login.';

  @override
  String get onboardingWelcomeTitle => 'Sono, medido com carinho';

  @override
  String get onboardingWelcomeBody =>
      'O Puff vai conhecer suas noites com você. Algumas perguntas e você começa hoje à noite.';

  @override
  String get onboardingWelcomeStart => 'Começar';

  @override
  String get onboardingReasonsTitle => 'O que traz você aqui?';

  @override
  String get onboardingReasonsSubtitle =>
      'Escolha tudo o que se aplica. Seu plano é feito em torno disso.';

  @override
  String get onboardingReasonFallingAsleep => 'Pegar no sono';

  @override
  String get onboardingReasonSleepingThrough => 'Dormir a noite toda';

  @override
  String get onboardingReasonWakingRested => 'Acordar descansado';

  @override
  String get onboardingReasonUnderstandingSleep => 'Entender meu sono';

  @override
  String get onboardingReasonSnoring => 'Ronco';

  @override
  String get onboardingFactorsTitle => 'O que afeta seu sono?';

  @override
  String get onboardingFactorsSubtitle =>
      'Escolha o que se aplica. Suas dicas e o que o Puff escuta começam aqui.';

  @override
  String get onboardingFactorStress => 'Estresse';

  @override
  String get onboardingFactorSnoring => 'Ronco';

  @override
  String get onboardingFactorLateScreens => 'Telas à noite';

  @override
  String get onboardingFactorIrregularSchedule => 'Rotina irregular';

  @override
  String get onboardingFactorRacingThoughts => 'Mente acelerada';

  @override
  String get onboardingFactorTemperature => 'Temperatura';

  @override
  String get onboardingFactorPartner => 'Parceiro(a)';

  @override
  String get onboardingFactorChildren => 'Filhos';

  @override
  String get onboardingFactorPet => 'Pet';

  @override
  String get onboardingFactorNoise => 'Barulho';

  @override
  String get onboardingFactorBathroomBreaks => 'Idas ao banheiro';

  @override
  String get onboardingFactorCaffeine => 'Cafeína';

  @override
  String get onboardingFactorAlcohol => 'Álcool';

  @override
  String get onboardingSexTitle => 'Qual é o seu sexo?';

  @override
  String get onboardingSexSubtitle =>
      'O sono muda de formas diferentes ao longo da vida. Isso só ajusta suas análises.';

  @override
  String get onboardingSexFemale => 'Feminino';

  @override
  String get onboardingSexMale => 'Masculino';

  @override
  String get onboardingSexNotSaid => 'Prefiro não dizer';

  @override
  String get onboardingAgeTitle => 'Quantos anos você tem?';

  @override
  String get onboardingAgeSubtitle =>
      'O quanto você precisa dormir muda com a idade.';

  @override
  String onboardingAgeUnit(int age) {
    String _temp0 = intl.Intl.pluralLogic(
      age,
      locale: localeName,
      other: 'anos',
      one: 'ano',
    );
    return '$_temp0';
  }

  @override
  String get onboardingAgeNotSaid => 'Prefiro não dizer';

  @override
  String get onboardingConsentTitle => 'Seus dados de sono';

  @override
  String get onboardingConsentProcessTitle => 'O que processamos';

  @override
  String onboardingConsentProcessBody(String store) {
    return 'Como você se mexe e como soa seu quarto à noite, suas respostas e, se você permitir, o $store.';
  }

  @override
  String get onboardingConsentWhereTitle => 'Para onde vão';

  @override
  String get onboardingConsentWhereBody =>
      'Cada noite tem backup na sua conta e ajuda a treinar o modelo de sono do GoodNight. O treinamento também recebe gravações curtas dos sons da noite, mesmo que você desative “Salvar clipes”, e notas técnicas, como quando o app estava aberto ou tocou um som, interrupções como ligações e o volume do seu celular.';

  @override
  String get onboardingConsentAnalyticsTitle =>
      'Análises de uso e relatórios de falhas ativados';

  @override
  String onboardingConsentAnalyticsBody(String store) {
    return 'Ligados a um ID aleatório, não ao seu nome. Ao concordar, entram também os resultados das noites medidas pelo seu celular e a origem de cada noite, nunca valores do $store nem gravações. Você pode desativá-los em Ajustes.';
  }

  @override
  String get onboardingConsentAgree => 'Concordar e continuar';

  @override
  String get onboardingConsentPolicy => 'Ler a política de privacidade';

  @override
  String get onboardingConsentReadOn => 'Continuar lendo';

  @override
  String get onboardingConsentNotReady =>
      'Ainda não? Suas respostas ficam neste celular até você concordar.';

  @override
  String get onboardingConsentFailed =>
      'Não foi possível salvar seu consentimento. Tente de novo.';

  @override
  String get onboardingHealthPastTitle => 'Suas noites anteriores';

  @override
  String onboardingHealthPastBody(String store) {
    return 'O GoodNight lê as noites que já estão no $store, para que seu plano comece a partir delas.';
  }

  @override
  String get onboardingHealthStagesTitle => 'Fases pelo seu relógio';

  @override
  String get onboardingHealthStagesBodyApple =>
      'Durma com um Apple Watch e as fases e a frequência cardíaca dele entram também.';

  @override
  String get onboardingHealthStagesBodyAndroid =>
      'Durma com um relógio ou pulseira e as fases e a frequência cardíaca dele entram também.';

  @override
  String get onboardingHealthReadOnlyTitle => 'Só leitura';

  @override
  String get onboardingHealthReadOnlyBody =>
      'Sem relógio? O GoodNight funciona sem ele.';

  @override
  String onboardingHealthAllow(String store) {
    return 'Permitir $store';
  }

  @override
  String get onboardingSleepSoFarTitle => 'Seu sono até agora';

  @override
  String onboardingSleepSoFarSubtitle(String store) {
    return 'Do $store. Toque em um horário para alterá-lo.';
  }

  @override
  String get onboardingSleepSoFarConfirm => 'Está certo';

  @override
  String get onboardingUsualSleepTitle => 'Quando você costuma dormir?';

  @override
  String get onboardingUsualSleepSubtitle =>
      'Você pode alterar isso quando quiser.';

  @override
  String onboardingNoHistory(String store) {
    return 'Ainda não há histórico de sono do $store, então comece pelos seus horários de costume.';
  }

  @override
  String get onboardingBedTime => 'Hora de deitar';

  @override
  String get onboardingWakeTime => 'Hora de acordar';

  @override
  String onboardingGoalLine(String goal) {
    return '$goal de sono · sua meta';
  }

  @override
  String get onboardingGoalNote => 'Você pode alterá-la nos Ajustes.';

  @override
  String onboardingHealthNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Suas últimas $count noites',
      one: 'Sua última $count noite',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSource(String store, String source) {
    return '$store · $source';
  }

  @override
  String get onboardingInBedOnAverage => 'na cama, em média';

  @override
  String get onboardingUsualBedTime => 'Hora de deitar de costume';

  @override
  String get onboardingUsualWakeTime => 'Hora de acordar de costume';

  @override
  String onboardingChartNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Últimas $count noites',
      one: 'Última $count noite',
    );
    return '$_temp0';
  }

  @override
  String onboardingChartSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Horários de deitar e acordar das últimas $count noites',
      one: 'Horários de deitar e acordar da última $count noite',
    );
    return '$_temp0';
  }

  @override
  String onboardingHealthSays(String time) {
    return 'Seus dados de saúde dizem $time. Escolha o que parece certo.';
  }

  @override
  String onboardingTimeSemantics(String label, String time) {
    return '$label, $time';
  }

  @override
  String get onboardingWatchTitle => 'Você dorme de relógio?';

  @override
  String onboardingWatchSubtitle(String store) {
    return 'O GoodNight lê os dados dele pelo $store.';
  }

  @override
  String get onboardingWatchPhoneOnly => 'Não, só o celular';

  @override
  String get onboardingWatchApple => 'Apple Watch';

  @override
  String get onboardingWatchOther => 'Outro relógio ou pulseira';

  @override
  String get onboardingWatchAny => 'Um relógio ou pulseira';

  @override
  String get onboardingWatchNote =>
      'Com um relógio, as fases vêm dele e os sons, do celular.';

  @override
  String get onboardingTourMorningTitle => 'Toda manhã, um replay rápido';

  @override
  String get onboardingTourMorningBody =>
      'Sua noite passa em poucos segundos e depois o relatório se assenta.';

  @override
  String get onboardingListeningFailed => 'Não foi possível ouvir seu quarto.';

  @override
  String get onboardingListeningTitle => 'Vamos ouvir seu quarto';

  @override
  String get onboardingListeningTryIt =>
      'Experimente agora: diga algo ou bata palmas. Veja o nível subir.';

  @override
  String get onboardingListeningAllow => 'Permitir microfone';

  @override
  String get onboardingListeningRefusedTitle =>
      'O Puff não consegue ouvir seu quarto';

  @override
  String get onboardingListeningRefusedBody =>
      'Sem o microfone, o celular não consegue ouvir suas noites. Você pode permitir depois nos Ajustes.';

  @override
  String get onboardingListeningPrompt => 'Tussa, fale ou faça um barulho.';

  @override
  String get onboardingRoomLevelUnknown => 'Nível do quarto desconhecido';

  @override
  String onboardingRoomLevel(int level) {
    String _temp0 = intl.Intl.pluralLogic(
      level,
      locale: localeName,
      other: 'Nível do quarto: $level decibéis',
      one: 'Nível do quarto: $level decibel',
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
    return 'Seu quarto fica em $level dB em repouso';
  }

  @override
  String get onboardingRoomRestsNote =>
      'À noite, o Puff anota o que passar disso.';

  @override
  String get onboardingAlarmSaveFailed => 'Não foi possível salvar seu alarme.';

  @override
  String get onboardingWakeUpBy => 'Acordar até';

  @override
  String onboardingWakeUpBySemantics(String time) {
    return 'Acordar até as $time';
  }

  @override
  String get onboardingWindowOff => 'Desativada';

  @override
  String onboardingAlarmAtWake(String wake) {
    return 'Às $wake, mesmo no sono profundo.';
  }

  @override
  String onboardingAlarmBetween(String from, String wake) {
    return 'Entre $from e $wake, no seu momento mais leve.';
  }

  @override
  String onboardingBedStays(String bed, String goal) {
    return 'A hora de deitar fica às $bed para você ter $goal de sono.';
  }

  @override
  String onboardingBedMoves(String bed, String goal) {
    return 'A hora de deitar passa para $bed, para você ainda ter $goal.';
  }

  @override
  String onboardingNeverAfter(String wake) {
    return 'Nunca depois das $wake.';
  }

  @override
  String get onboardingSetAlarm => 'Definir alarme';

  @override
  String get onboardingWakeSheetMessage =>
      'O despertar inteligente pode tocar antes, nunca depois.';

  @override
  String onboardingWakeOutOfRange(String earliest, String latest) {
    return 'A hora de acordar deve ficar entre $earliest e $latest.';
  }

  @override
  String onboardingBedOutOfRange(String earliest, String latest) {
    return 'A hora de deitar deve ficar entre $earliest e $latest.';
  }

  @override
  String get onboardingFirstMixTitle => 'Isto é o que estava tocando.';

  @override
  String get onboardingFirstMixBody =>
      'Deixe do seu jeito: arraste um som para dentro ou para fora, toque nele para ajustar o volume. Você ouve na hora, e ele fica salvo como seu primeiro mix.';

  @override
  String get onboardingNudgeOff => 'Lembrete de dormir desativado';

  @override
  String get onboardingNudgeTitle => 'Um lembrete antes de dormir';

  @override
  String onboardingNudgeNoteTitle(String time) {
    return 'Um aviso discreto às $time';
  }

  @override
  String onboardingNudgeLeadHalfHour(String bed) {
    return 'Meia hora antes de deitar, às $bed.';
  }

  @override
  String onboardingNudgeLeadHour(String bed) {
    return 'Uma hora antes de deitar, às $bed.';
  }

  @override
  String onboardingNudgeLeadMinutes(int minutes, String bed) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutos antes de deitar, às $bed.',
      one: '$minutes minuto antes de deitar, às $bed.',
    );
    return '$_temp0';
  }

  @override
  String get onboardingNudgeOnlyTitle => 'Só este';

  @override
  String get onboardingNudgeOnlyBody =>
      'Sem novidades nem ofertas. Só o lembrete que você definiu.';

  @override
  String get onboardingNudgeChangeTitle => 'Você decide';

  @override
  String get onboardingNudgeChangeBody =>
      'Mude o horário ou desative quando quiser nos Ajustes.';

  @override
  String get onboardingNudgeAllow => 'Permitir notificações';

  @override
  String get onboardingNudgeDeclined =>
      'Sem lembrete por enquanto. Ative quando quiser em Ajustes › Notificações.';

  @override
  String get onboardingNudgeOffTitle => 'Notificações desativadas';

  @override
  String onboardingNudgeOffBody(String system, String time) {
    return 'Você as desativou no alarme. Ative-as nos Ajustes do $system e o lembrete chega às $time.';
  }

  @override
  String get onboardingNudgeTurnOn => 'Ativar';

  @override
  String get onboardingLocationRealTitle => 'O céu de verdade';

  @override
  String get onboardingLocationRealBody =>
      'A cena de hoje à noite escurece com o seu pôr do sol e desperta com o seu nascer do sol.';

  @override
  String get onboardingLocationMorningTitle => 'Luz da manhã';

  @override
  String get onboardingLocationMorningBody =>
      'Toda manhã mostra quando o sol nasceu, para você pegar luz do dia cedo.';

  @override
  String get onboardingLocationSeasonsTitle => 'Suas estações';

  @override
  String get onboardingLocationSeasonsBody =>
      'As Análises mostram a duração dos seus dias ao lado do seu sono.';

  @override
  String get onboardingLocationFromZone => 'Pelo seu fuso horário';

  @override
  String get onboardingLocationTitle => 'O seu próprio céu';

  @override
  String get onboardingLocationAllow => 'Permitir localização';

  @override
  String onboardingLocationPrivacy(String system) {
    return 'Só onde você está, de forma aproximada, e isso fica neste celular. O $system pergunta em seguida.';
  }

  @override
  String get onboardingLocationRefused =>
      'Tudo bem também. Ajustes › Horários do sol pode usar sua localização depois.';

  @override
  String onboardingLocationRefusedCity(String city) {
    return 'Tudo bem também. O nascer e o pôr do sol virão do seu fuso horário, $city. Ajustes › Horários do sol pode usar sua localização depois.';
  }

  @override
  String onboardingLocationSkyLabel(String month, String dayLength) {
    return '$month · $dayLength';
  }

  @override
  String get onboardingBuildingTitle => 'Montando seu plano';

  @override
  String get onboardingBuildingBody =>
      'A partir das suas respostas, um passo de cada vez.';

  @override
  String get onboardingSeeMyPlan => 'Ver meu plano';

  @override
  String onboardingPlanTargets(String wake, String goal) {
    return 'Acordar às $wake, $goal de sono';
  }

  @override
  String onboardingPlanTargetsResult(String bed, String lightsOut) {
    return 'deitar às $bed, luz apagada até as $lightsOut';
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
      other: 'mais $count',
      one: 'mais $count',
    );
    return '$first, $second, $third e $_temp0';
  }

  @override
  String onboardingPlanConcernsResult(int count, String countWord) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'seu relatório acompanha todos os $countWord',
      two: 'seu relatório acompanha os dois',
      one: 'seu relatório acompanha isso',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanCountWord(String count) {
    String _temp0 = intl.Intl.selectLogic(count, {
      '3': 'três',
      '4': 'quatro',
      '5': 'cinco',
      '6': 'seis',
      '7': 'sete',
      '8': 'oito',
      '9': 'nove',
      '10': 'dez',
      'other': '$count',
    });
    return '$_temp0';
  }

  @override
  String onboardingPlanRoomResult(int level) {
    return 'O Puff anota sons acima de $level dB';
  }

  @override
  String onboardingPlanWatch(int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$source, últimas $count noites',
      one: '$source, última $count noite',
    );
    return '$_temp0';
  }

  @override
  String onboardingPlanWatchAverage(String asleep) {
    return '$asleep em média';
  }

  @override
  String onboardingPlanWatchAverageGain(String asleep, String gain) {
    return '$asleep em média · $gain a ganhar';
  }

  @override
  String onboardingPlanSunrise(String time) {
    return 'Nascer do sol às $time onde você está';
  }

  @override
  String onboardingPlanSmartWindow(String from, String wake) {
    return 'janela inteligente $from – $wake';
  }

  @override
  String onboardingPlanWakeAt(String wake) {
    return 'acordar às $wake';
  }

  @override
  String get onboardingConcernFallingAsleep => 'pegar no sono';

  @override
  String get onboardingConcernWakingAtNight => 'acordar à noite';

  @override
  String get onboardingConcernWakingTired => 'acordar sem energia';

  @override
  String get onboardingConcernSnoring => 'ronco';

  @override
  String get onboardingConcernUnderstandingSleep => 'entender seu sono';

  @override
  String get onboardingConcernStress => 'estresse';

  @override
  String get onboardingConcernLateScreens => 'telas à noite';

  @override
  String get onboardingConcernIrregularSchedule => 'uma rotina irregular';

  @override
  String get onboardingConcernRacingThoughts => 'a mente acelerada';

  @override
  String get onboardingConcernTemperature => 'a temperatura do quarto';

  @override
  String get onboardingConcernPartner => 'quem dorme ao seu lado';

  @override
  String get onboardingConcernChildren => 'os filhos';

  @override
  String get onboardingConcernPet => 'um pet';

  @override
  String get onboardingConcernNoise => 'barulho';

  @override
  String get onboardingConcernBathroomBreaks => 'idas ao banheiro';

  @override
  String get onboardingConcernCaffeine => 'cafeína tarde';

  @override
  String get onboardingConcernAlcohol => 'álcool';

  @override
  String get onboardingSummaryChapter => 'CAPÍTULO 3 · SEU PLANO';

  @override
  String get onboardingSummaryTitle => 'Seu plano';

  @override
  String onboardingSummaryReminder(String time) {
    return 'Lembrete de dormir às $time';
  }

  @override
  String get onboardingStagesApple => 'Fases pelo seu Apple Watch';

  @override
  String get onboardingStagesWatch => 'Fases pelo seu relógio';

  @override
  String get onboardingSoundsPhone => 'Sons pelo celular';

  @override
  String get onboardingMovementPhone => 'Movimento pelo celular no colchão';

  @override
  String get onboardingJournalNights => 'Noites que você adiciona no Diário';

  @override
  String get onboardingJournalMicOff =>
      'O microfone está desativado, então o celular não mede';

  @override
  String get onboardingEveryNight => 'Toda noite';

  @override
  String onboardingGoalPerNight(String goal) {
    return '$goal por noite';
  }

  @override
  String onboardingSmartFrom(String time) {
    return 'Inteligente a partir das $time';
  }

  @override
  String get onboardingSignInFailed => 'Não foi possível entrar.';

  @override
  String get onboardingSignInTitle => 'Guarde suas noites';

  @override
  String get onboardingSignInBody =>
      'Suas noites e sua assinatura ficam com sua conta, neste celular e no próximo.';

  @override
  String get onboardingSignInApple => 'Iniciar sessão com a Apple';

  @override
  String get onboardingSignInGoogle => 'Continuar com o Google';

  @override
  String get onboardingSignInEmail => 'Continuar com e-mail';

  @override
  String get onboardingSoundsGathering => 'Reunindo os sons da noite';

  @override
  String get onboardingSoundsOfflineTitle => 'Os sons precisam de conexão';

  @override
  String get onboardingSoundsFailedTitle => 'Não foi possível carregar os sons';

  @override
  String get onboardingSoundsOfflineBody =>
      'O GoodNight baixa seus sons noturnos uma vez. Depois eles tocam offline.';

  @override
  String get onboardingSoundsFailedBody =>
      'O GoodNight tenta de novo sozinho daqui a pouco.';

  @override
  String onboardingTrialTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Suas primeiras $count noites são grátis',
      one: '$count noite grátis para começar',
    );
    return '$_temp0';
  }

  @override
  String get onboardingTrialTonight => 'Esta noite';

  @override
  String onboardingTrialNight(int night) {
    return 'Noite $night';
  }

  @override
  String get onboardingTrialOpensTitle => 'Esta noite: tudo se abre';

  @override
  String get onboardingTrialOpensLine => 'Você não paga nada hoje.';

  @override
  String onboardingTrialReminderTitle(int night) {
    return 'Noite $night: a gente te lembra';
  }

  @override
  String get onboardingTrialReminderLine =>
      'Um aviso dois dias antes de acabar.';

  @override
  String get onboardingTrialCheckDate => 'Confira a data nos Ajustes.';

  @override
  String onboardingTrialPlanTitle(int night) {
    return 'Depois da noite $night: seu plano começa';
  }

  @override
  String get onboardingTrialPlanLine =>
      'Cancele quando quiser antes disso e nada é cobrado.';

  @override
  String onboardingTrialTryFor(String price) {
    return 'Testar por $price';
  }

  @override
  String onboardingTrialNightsLabel(int count, int reminder) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count noites grátis a partir de hoje, com um aviso na noite $reminder.',
      one:
          '$count noite grátis a partir de hoje, com um aviso na noite $reminder.',
    );
    return '$_temp0';
  }

  @override
  String onboardingTrialNightsLabelNoReminder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count noites grátis a partir de hoje.',
      one: '$count noite grátis a partir de hoje.',
    );
    return '$_temp0';
  }

  @override
  String get reminderChannelName => 'Lembrete de dormir';

  @override
  String get reminderChannelDescription =>
      'Um aviso antes do seu horário de deitar.';

  @override
  String get reminderNotificationTitle => 'Hora de desacelerar';

  @override
  String reminderNotificationBody(String time, String goal) {
    return 'Deitar às $time mantém sua meta de $goal.';
  }

  @override
  String get reminderUnreadable =>
      'Não foi possível ler o lembrete de dormir. Mostrando o padrão.';

  @override
  String get reminderNotSaved =>
      'Não foi possível salvar o lembrete de dormir.';

  @override
  String get reminderSection => 'Notificações';

  @override
  String get reminderTitle => 'Lembrete de dormir';

  @override
  String get reminderOff => 'Desativado';

  @override
  String get reminderNotificationsOff =>
      'Notificações desativadas: o lembrete não pode aparecer.';

  @override
  String reminderSheetMessage(String time) {
    return 'Antes de deitar às $time, pelo seu horário de acordar e sua meta de sono.';
  }

  @override
  String reminderAt(String time) {
    return 'Às $time';
  }

  @override
  String get reminderRemindMe => 'Lembrar';

  @override
  String reminderLeadBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min antes',
      one: '$minutes min antes',
    );
    return '$_temp0';
  }

  @override
  String get reminderRefusedTitle => 'Notificações desativadas';

  @override
  String reminderRefusedMessage(String system) {
    return 'Seu lembrete está ativado, mas o $system só vai mostrá-lo quando as notificações forem permitidas.';
  }

  @override
  String get reminderTurnOn => 'Ativar';

  @override
  String get reminderNotNow => 'Agora não';

  @override
  String get reviewTitle => 'Está gostando do GoodNight?';

  @override
  String get reviewMessage => 'Sua resposta nos ajuda a melhorar.';

  @override
  String get reviewYes => 'Sim!';

  @override
  String get reviewNo => 'Não muito';

  @override
  String get reviewClose => 'Fechar';

  @override
  String get reviewThanksTitle => 'Obrigado por nos contar';

  @override
  String get reviewThanksMessage => 'Diga o que melhorar e vamos analisar.';

  @override
  String get reviewWriteToUs => 'Escreva para nós';

  @override
  String get soundsSettingsUnreadable =>
      'Não foi possível ler Salvar clipes. Mostrando o padrão.';

  @override
  String get soundsSettingsNotSaved => 'Não foi possível salvar Salvar clipes.';

  @override
  String get soundsSettingsSection => 'Sons da noite';

  @override
  String get soundsSaveClips => 'Salvar clipes';

  @override
  String get soundsSaveClipsSubtitle =>
      'De qualquer forma, os sons são anotados e as gravações são enviadas para treinar o GoodNight';

  @override
  String get soundsQuestionsTitle => 'Ajude o Puff a aprender';

  @override
  String soundsQuestionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Três sons sobre os quais não tivemos certeza.',
      two: 'Dois sons sobre os quais não tivemos certeza.',
      one: '$count som sobre o qual não tivemos certeza.',
    );
    return '$_temp0';
  }

  @override
  String get soundsStopClip => 'Parar o clipe';

  @override
  String get soundsPlayClip => 'Tocar o clipe';

  @override
  String get soundsQuestionsThanks => 'Obrigado! Isso ajuda o Puff a aprender.';

  @override
  String get soundsYes => 'Sim';

  @override
  String get soundsNo => 'Não';

  @override
  String get soundsWhatWasIt => 'O que foi?';

  @override
  String get soundsSomethingElse => 'Outra coisa';

  @override
  String get soundsAskSnoring => 'Isso foi ronco?';

  @override
  String get soundsAskCough => 'Isso foi tosse?';

  @override
  String get soundsAskSpeech => 'Isso foi fala?';

  @override
  String get soundsAskNoise => 'Isso foi um barulho alto?';

  @override
  String get soundsKindSnoring => 'Ronco';

  @override
  String get soundsKindCough => 'Tosse';

  @override
  String get soundsKindSpeech => 'Fala';

  @override
  String get soundsKindNoise => 'Barulho alto';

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
    return '$kind · $amount · tipo desconhecido';
  }

  @override
  String get soundsChipAll => 'Todos';

  @override
  String get soundsChipNoise => 'Barulho';

  @override
  String get soundsNoClipsSnoring => 'Não há mais clipes de ronco.';

  @override
  String get soundsNoClipsCough => 'Não há mais clipes de tosse.';

  @override
  String get soundsNoClipsSpeech => 'Não há mais clipes de fala.';

  @override
  String get soundsNoClipsNoise => 'Não há mais clipes de barulho alto.';

  @override
  String get soundsNoneSnoring => 'Nenhum ronco ouvido.';

  @override
  String get soundsNoneCough => 'Nenhuma tosse ouvida.';

  @override
  String get soundsNoneSpeech => 'Nenhuma fala ouvida.';

  @override
  String get soundsNoneNoise => 'Nenhum barulho alto ouvido.';

  @override
  String soundsSpan(String from, String to) {
    return '$from–$to';
  }

  @override
  String get soundsPageTitle => 'Sons da noite';

  @override
  String get soundsDeleteFailed =>
      'Não foi possível apagar o clipe. Tente de novo.';

  @override
  String get soundsNightGoneTitle => 'Esta noite não existe mais';

  @override
  String get soundsNightGoneMessage => 'Ela pode ter sido apagada.';

  @override
  String get soundsBack => 'Voltar';

  @override
  String get soundsNightFailedTitle => 'Não foi possível abrir a noite';

  @override
  String get soundsNightFailedMessage => 'Volte e tente de novo.';

  @override
  String soundsHeaderClips(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count clipes',
      one: '$night · $count clipe',
    );
    return '$_temp0';
  }

  @override
  String soundsHeaderSounds(String night, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$night · $count sons',
      one: '$night · $count som',
    );
    return '$_temp0';
  }

  @override
  String get soundsClipsOff =>
      'Os clipes estão desativados, então não dá para reproduzir estes sons.';

  @override
  String get soundsSettingsLink => 'Ajustes';

  @override
  String soundsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mais $count sons.',
      one: 'Mais $count som.',
    );
    return '$_temp0';
  }

  @override
  String get soundsPlay => 'Tocar';

  @override
  String get soundsDelete => 'Apagar';

  @override
  String soundsDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sons apagados',
      one: '$count som apagado',
    );
    return '$_temp0';
  }

  @override
  String get soundsUndo => 'Desfazer';

  @override
  String soundsClipPlace(String time, int index, int total) {
    return '$time · $index de $total';
  }

  @override
  String get soundsClipNotPlayed => 'Não foi possível tocar este clipe.';

  @override
  String soundsDeleteSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Apagar $count sons',
      one: 'Apagar $count som',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTitle => 'Sons';

  @override
  String soundsCardShaded(String spans) {
    return 'Sombreado: seus sons estavam tocando, $spans.';
  }

  @override
  String soundsCardPlayedSpan(String from, String to) {
    return '$from – $to';
  }

  @override
  String get soundsCardAllNight =>
      'Seus sons tocaram a noite toda, então os sons da noite não foram captados.';

  @override
  String get soundsCardListen => 'Ouvir a noite';

  @override
  String get soundsCardSee => 'Ver os sons da noite';

  @override
  String soundsCardClips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count clipes',
      one: '$count clipe',
    );
    return '$_temp0';
  }

  @override
  String soundsCardSounds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sons',
      one: '$count som',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardNone => 'Nenhum';

  @override
  String get soundsCardWearable =>
      'Para ouvir ronco e fala, comece a noite em Hoje à noite com o celular na cama.';

  @override
  String get soundsCardQuiet =>
      'Uma noite tranquila. Nenhum ronco, tosse ou fala ouvidos.';

  @override
  String get soundsCardSnoring => 'Ronco';

  @override
  String soundsCardCoughs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tosses',
      one: 'Tosse',
    );
    return '$_temp0';
  }

  @override
  String get soundsCardTalking => 'Fala';

  @override
  String soundsCardNoises(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Barulhos altos',
      one: 'Barulho alto',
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
  String get soundsActivityPlay => 'Reproduzir';

  @override
  String get soundsActivityStop => 'Parar';

  @override
  String get soundscapeMixSaved => 'Mix salvo.';

  @override
  String get soundscapeMixNotSaved => 'Não foi possível salvar o mix.';

  @override
  String get soundscapeTryAgain => 'Tentar de novo';

  @override
  String get soundscapeNotPlayed => 'Não foi possível tocar os sons.';

  @override
  String soundscapeNotDownloadedNamed(String name) {
    return 'Não foi possível baixar $name.';
  }

  @override
  String get soundscapeNotDownloaded => 'Não foi possível baixar os sons.';

  @override
  String get soundscapeGettingSounds => 'Baixando os sons';

  @override
  String get soundscapeStopSounds => 'Parar os sons';

  @override
  String get soundscapePlaySounds => 'Tocar os sons';

  @override
  String get soundscapeSaveMix => 'Salvar mix';

  @override
  String get soundscapeAllNight => 'A noite toda';

  @override
  String get soundscapeTimerTitle => 'Parar os sons depois de';

  @override
  String get soundscapeAllSoundsTitle => 'Todos os sons';

  @override
  String get soundscapeAllSoundsMessage =>
      'Toque em um som para adicioná-lo ao seu mix.';

  @override
  String get soundscapeMixFullLead => 'Seu mix está cheio.';

  @override
  String soundscapeMixFullMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ele comporta $count sons: tire um do anel para adicionar outro.',
    );
    return '$_temp0';
  }

  @override
  String soundscapeMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'faltam $minutes min',
      one: 'falta $minutes min',
    );
    return '$_temp0';
  }

  @override
  String soundscapeControlLine(String title, String left) {
    return '$title · $left';
  }

  @override
  String soundscapeGetting(String title) {
    return 'Baixando $title';
  }

  @override
  String soundscapePause(String title) {
    return 'Pausar $title';
  }

  @override
  String soundscapePlay(String title) {
    return 'Tocar $title';
  }

  @override
  String get soundscapeCardTitle => 'Sons';

  @override
  String soundscapeCardOn(String title, String timer) {
    return 'Sons: $title, $timer';
  }

  @override
  String soundscapeCardOffLabel(String title) {
    return 'Sons: $title, desligados';
  }

  @override
  String get soundscapeCardOff => 'Desligados';

  @override
  String get soundscapeCardAllNight =>
      'Seus sons tocam a noite toda, então os sons desta noite não serão captados.';

  @override
  String get soundscapePageFailedTitle => 'Não foi possível abrir os sons';

  @override
  String get soundscapePageFailedMessage => 'Feche o app e abra de novo.';

  @override
  String get soundscapePageLabel => 'SONS';

  @override
  String get soundscapePlaybackChannel => 'Sons';

  @override
  String get soundscapePlaybackTitle => 'Seus sons estão tocando';

  @override
  String get soundscapeSaveMixTitle => 'Salvar mix';

  @override
  String get soundscapeSaveMixMessage => 'Dê um nome ao seu mix.';

  @override
  String get soundscapeRenameMixTitle => 'Renomear mix';

  @override
  String get soundscapeRenameMixMessage => 'Dê um novo nome a este mix.';

  @override
  String get soundscapeMixNameLabel => 'Nome';

  @override
  String get soundscapeMixNameSave => 'Salvar';

  @override
  String get soundscapeMixRename => 'Renomear';

  @override
  String get soundscapeMixDelete => 'Apagar';

  @override
  String get soundscapeMixDeleted => 'Mix apagado.';

  @override
  String get soundscapeUndo => 'Desfazer';

  @override
  String get soundscapeMixNotDeleted => 'Não foi possível apagar o mix.';

  @override
  String soundscapeMixesFull(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Você tem $count mixes salvos. Apague um para salvar outro.',
      one: 'Você tem $count mix salvo. Apague-o para salvar outro.',
    );
    return '$_temp0';
  }

  @override
  String get soundscapeMixOptionsHint => 'Renomear ou apagar';

  @override
  String get subscriptionPlanMonthly => 'Mensal';

  @override
  String get subscriptionPlanYearly => 'Anual';

  @override
  String get subscriptionPlanLifetime => 'Vitalício';

  @override
  String subscriptionPerMonth(String price) {
    return '$price/mês';
  }

  @override
  String subscriptionPerYear(String price) {
    return '$price/ano';
  }

  @override
  String get subscriptionTitle => 'Assine o GoodNight';

  @override
  String get subscriptionTitleTrial => 'Teste o GoodNight grátis';

  @override
  String get subscriptionSubscribe => 'Assinar';

  @override
  String subscriptionTryFor(String price) {
    return 'Testar por $price';
  }

  @override
  String subscriptionTermsMonthly(String price) {
    return '$price. Renovação mensal até o cancelamento.';
  }

  @override
  String subscriptionTermsYearly(String price) {
    return '$price. Renovação anual até o cancelamento.';
  }

  @override
  String subscriptionTermsTrialMonthly(String trial, String price) {
    return '$trial grátis, depois $price. Renovação mensal até o cancelamento.';
  }

  @override
  String subscriptionTermsTrialYearly(String trial, String price) {
    return '$trial grátis, depois $price. Renovação anual até o cancelamento.';
  }

  @override
  String subscriptionDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias',
      one: '$count dia',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count semanas',
      one: '$count semana',
    );
    return '$_temp0';
  }

  @override
  String subscriptionMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meses',
      one: '$count mês',
    );
    return '$_temp0';
  }

  @override
  String subscriptionYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anos',
      one: '$count ano',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTrialChip(String trial) {
    return '$trial grátis';
  }

  @override
  String get subscriptionNoTrial => 'sem teste';

  @override
  String get subscriptionToday => 'Hoje';

  @override
  String get subscriptionTodayFree => 'Acesso total, grátis';

  @override
  String subscriptionDay(int day) {
    return 'Dia $day';
  }

  @override
  String get subscriptionReminderLine => 'Avisamos dois dias antes de terminar';

  @override
  String get subscriptionCheckDate => 'Confira a data nos Ajustes';

  @override
  String subscriptionChargeLine(String price) {
    return 'Começa a cobrança de $price, a menos que você cancele';
  }

  @override
  String subscriptionTodayPaid(String price) {
    return '$price, acesso total';
  }

  @override
  String get subscriptionEveryMonth => 'Todo mês';

  @override
  String get subscriptionEveryYear => 'Todo ano';

  @override
  String subscriptionRenewsLine(String price) {
    return 'Renova por $price, até você cancelar';
  }

  @override
  String subscriptionNothingBefore(int day) {
    return 'Cancele quando quiser. Nada é cobrado antes do dia $day.';
  }

  @override
  String get subscriptionCancelInSettings =>
      'Cancele quando quiser nos Ajustes.';

  @override
  String subscriptionFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'teste grátis de $count dias',
      one: 'teste grátis de $count dia',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'teste grátis de $count semanas',
      one: 'teste grátis de $count semana',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'teste grátis de $count meses',
      one: 'teste grátis de $count mês',
    );
    return '$_temp0';
  }

  @override
  String subscriptionFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'teste grátis de $count anos',
      one: 'teste grátis de $count ano',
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
    return 'O $trial vem com o plano $trialPlan. O plano $plan começa hoje por $price.';
  }

  @override
  String subscriptionWinBackElsewhere(
    String trialPlan,
    String length,
    String plan,
    String price,
  ) {
    return 'O plano $trialPlan tem $length grátis. O plano $plan começa hoje por $price.';
  }

  @override
  String get subscriptionShieldTitle => 'Nada cobrado';

  @override
  String subscriptionShieldLine(int day) {
    return 'antes do dia $day';
  }

  @override
  String get subscriptionShieldCancelTitle => 'Cancele';

  @override
  String get subscriptionShieldCancelLine => 'quando quiser';

  @override
  String subscriptionShieldRemind(int day, String price, int reminder) {
    return 'Grátis até o dia $day, depois $price, a menos que você cancele. Avisamos você no dia $reminder.';
  }

  @override
  String subscriptionShieldCheckDate(int day, String price) {
    return 'Grátis até o dia $day, depois $price, a menos que você cancele. Confira a data nos Ajustes.';
  }

  @override
  String subscriptionShieldFree(int day, String price) {
    return 'Grátis até o dia $day, depois $price, a menos que você cancele.';
  }

  @override
  String subscriptionShieldMonthly(String price) {
    return '$price hoje e depois todo mês, até você cancelar.';
  }

  @override
  String subscriptionShieldYearly(String price) {
    return '$price hoje e depois todo ano, até você cancelar.';
  }

  @override
  String get subscriptionNothingToRestore =>
      'Nenhuma assinatura encontrada para restaurar.';

  @override
  String get subscriptionNotEntitled =>
      'Sua compra foi concluída, mas ainda não está ativa. Tente Restaurar.';

  @override
  String get subscriptionPending =>
      'Aguardando aprovação. O GoodNight abre assim que for aprovada.';

  @override
  String get subscriptionOffline =>
      'Você está offline. Conecte-se e tente de novo.';

  @override
  String get subscriptionStoreUnavailable =>
      'Compras não estão disponíveis neste aparelho.';

  @override
  String get subscriptionPlanUnavailable =>
      'Este plano não está disponível no momento.';

  @override
  String get subscriptionAlreadyOwned =>
      'Você já tem este plano. Tente Restaurar.';

  @override
  String get subscriptionFailed => 'Algo deu errado. Tente de novo.';

  @override
  String get subscriptionFinishFailed =>
      'Não foi possível concluir. Tente de novo.';

  @override
  String get subscriptionTryAgain => 'Tentar de novo';

  @override
  String get subscriptionLastStep => 'Último passo';

  @override
  String get subscriptionLoadFailedTitle =>
      'Não foi possível carregar os planos';

  @override
  String get subscriptionLoadFailedMessage =>
      'Verifique sua conexão e tente de novo.';

  @override
  String get subscriptionRestore => 'Restaurar';

  @override
  String get subscriptionRestoring => 'Restaurando…';

  @override
  String get subscriptionTerms => 'Termos';

  @override
  String get subscriptionPrivacy => 'Privacidade';

  @override
  String get subscriptionReminderChannel => 'Lembrete do período grátis';

  @override
  String get subscriptionReminderChannelInfo =>
      'Um aviso dois dias antes do fim do seu período grátis.';

  @override
  String get subscriptionReminderTitle =>
      'Seu período grátis termina em dois dias';

  @override
  String get subscriptionReminderBody =>
      'Nada é cobrado se você cancelar hoje.';

  @override
  String subscriptionRowTitle(String plan) {
    return 'GoodNight $plan';
  }

  @override
  String subscriptionEnds(String date) {
    return 'Termina em $date';
  }

  @override
  String subscriptionFreeUntil(String date) {
    return 'Grátis até $date';
  }

  @override
  String subscriptionFreeUntilThen(String date, String price) {
    return 'Grátis até $date, depois $price';
  }

  @override
  String subscriptionRenews(String date) {
    return 'Renova em $date';
  }

  @override
  String subscriptionRenewsAt(String date, String price) {
    return 'Renova em $date por $price';
  }

  @override
  String get subscriptionBillingIssue =>
      'Sua loja não conseguiu fazer a última cobrança. Atualize o pagamento em Gerenciar assinatura.';

  @override
  String get subscriptionManageFailed =>
      'Não foi possível abrir as assinaturas da sua loja.';

  @override
  String get subscriptionSection => 'Assinatura';

  @override
  String get subscriptionManage => 'Gerenciar assinatura';

  @override
  String get subscriptionDeleteTitle => 'Você tem uma assinatura ativa';

  @override
  String get subscriptionDeleteMessage =>
      'Apagar sua conta não cancela a assinatura. Sua loja continua cobrando até você cancelá-la lá.';

  @override
  String get subscriptionDeleteContinue => 'Continuar e apagar';

  @override
  String subscriptionStartFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Começar $count dias grátis',
      one: 'Começar $count dia grátis',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Começar $count semanas grátis',
      one: 'Começar $count semana grátis',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Começar $count meses grátis',
      one: 'Começar $count mês grátis',
    );
    return '$_temp0';
  }

  @override
  String subscriptionStartFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Começar $count anos grátis',
      one: 'Começar $count ano grátis',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Acesso total, grátis por $count dias',
      one: 'Acesso total, grátis por $count dia',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Acesso total, grátis por $count semanas',
      one: 'Acesso total, grátis por $count semana',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Acesso total, grátis por $count meses',
      one: 'Acesso total, grátis por $count mês',
    );
    return '$_temp0';
  }

  @override
  String subscriptionTodayFreeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Acesso total, grátis por $count anos',
      one: 'Acesso total, grátis por $count ano',
    );
    return '$_temp0';
  }

  @override
  String subscriptionWinBackChip(String length) {
    return 'Boas-vindas de volta · $length grátis';
  }

  @override
  String subscriptionNothingBeforeDate(String date) {
    return 'Cancele quando quiser. Antes de $date, nada é cobrado.';
  }

  @override
  String subscriptionShieldLineDate(String date) {
    return 'antes de $date';
  }

  @override
  String subscriptionShieldRemindDate(
    String date,
    String price,
    String reminder,
  ) {
    return 'Grátis até $date, depois $price, a menos que você cancele. Em $reminder, avisamos você.';
  }

  @override
  String subscriptionShieldCheckSettingsDate(String date, String price) {
    return 'Grátis até $date, depois $price, a menos que você cancele. Confira a data nos Ajustes.';
  }

  @override
  String subscriptionShieldFreeDate(String date, String price) {
    return 'Grátis até $date, depois $price, a menos que você cancele.';
  }

  @override
  String sunUpSince(String time) {
    return 'O sol nasceu às $time.';
  }

  @override
  String sunUpSinceAbout(String time) {
    return 'O sol nasceu por volta das $time.';
  }

  @override
  String sunSunriseAt(String time) {
    return 'Nascer do sol às $time.';
  }

  @override
  String sunSunriseAtAbout(String time) {
    return 'Nascer do sol por volta das $time.';
  }

  @override
  String get sunDaylightNow =>
      'Dez minutos de luz do dia agora ajudam você a dormir hoje à noite.';

  @override
  String get sunDaylightSoon =>
      'Dez minutos de luz do dia logo depois ajudam você a dormir hoje à noite.';

  @override
  String get sunSection => 'Sol e céu';

  @override
  String get sunEstimated => 'Os horários do sol são estimados.';

  @override
  String get sunAllowLocationMessage =>
      'Permita a localização para ver o seu nascer e pôr do sol.';

  @override
  String get sunAllowLocation => 'Permitir localização';

  @override
  String get sunTimes => 'Horários do sol';

  @override
  String get sunNotKnownYet => 'Ainda desconhecido';

  @override
  String get sunUpAllDay => 'Sol o dia todo';

  @override
  String get sunDownAllDay => 'Sem sol o dia todo';

  @override
  String sunAllDayFromTimeZone(String times) {
    return '$times, pelo seu fuso horário';
  }

  @override
  String sunTimesFromTimeZone(String sunrise, String sunset) {
    return 'Por volta de $sunrise e $sunset, pelo seu fuso horário';
  }

  @override
  String get sunFromLocation => 'Pela sua localização';

  @override
  String sunTimesValue(String sunrise, String sunset) {
    return '$sunrise · $sunset';
  }

  @override
  String get tonightGoodMorning => 'Bom dia';

  @override
  String get tonightGoodAfternoon => 'Boa tarde';

  @override
  String get tonightGoodEvening => 'Boa noite';

  @override
  String get tonightCheckIn => 'Fazer check-in';

  @override
  String get tonightSeeNight => 'Ver minha noite';

  @override
  String get tonightStartSleep => 'Começar a dormir';

  @override
  String tonightSourceAppleWatch(String source) {
    return 'Apple Watch · via $source';
  }

  @override
  String tonightSourceWatch(String source) {
    return 'Seu relógio · via $source';
  }

  @override
  String get tonightTitle => 'Hoje à noite';

  @override
  String tonightLastNightScore(int score) {
    return 'Última noite $score';
  }

  @override
  String get tonightAllowMicrophone => 'Permita o microfone';

  @override
  String tonightNoPhoneWatch(String link) {
    return 'Suas noites vêm do seu relógio. $link para medir também com o celular.';
  }

  @override
  String tonightNoPhoneJournal(String link) {
    return 'Suas noites vêm do Diário. $link para medir com o celular.';
  }

  @override
  String get tonightLastNight => 'Última noite';

  @override
  String tonightTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get tonightAsleep => 'dormindo';

  @override
  String get tonightInBed => 'na cama';

  @override
  String get tonightToFallAsleep => 'para pegar no sono';

  @override
  String get tonightEstimated => 'Estimado pelo celular';

  @override
  String get tonightTargetsSaveFailed =>
      'Não foi possível salvar suas metas de sono.';

  @override
  String get tonightBedSheetTitle => 'Hora de deitar';

  @override
  String tonightBedOutOfRange(String earliest, String latest) {
    return 'A hora de deitar deve ficar entre $earliest e $latest.';
  }

  @override
  String get tonightSave => 'Salvar';

  @override
  String get trackedNightWakeUpBy => 'Acordar até';

  @override
  String trackedNightWakeUpByTime(String time) {
    return 'Acordar até as $time';
  }

  @override
  String get trackedNightAlarmOff => 'Desativado';

  @override
  String get trackedNightAlarmTonight => 'Alarme hoje à noite';

  @override
  String get trackedNightWindowOff => 'Desativada';

  @override
  String trackedNightAlarmTooLate(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Pode tocar no máximo $hours horas depois de você começar.',
      one: 'Pode tocar no máximo $hours hora depois de você começar.',
    );
    return '$_temp0';
  }

  @override
  String trackedNightSmartWindow(String from, String wake) {
    return 'Entre $from e $wake, no seu momento mais leve.';
  }

  @override
  String get trackedNightAlarmNotificationsOff =>
      'Notificações desativadas: Soneca e Parar só no app.';

  @override
  String get trackedNightNoAlarmTonight =>
      'Sem alarme hoje à noite. Encerre a noite você mesmo de manhã.';

  @override
  String get trackedNightWakeSheetMessage =>
      'O despertar inteligente pode tocar antes, nunca depois.';

  @override
  String trackedNightWakeTooLate(int hours, String latest) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other:
          'Pode tocar no máximo $hours horas depois de você começar. Agora, às $latest no máximo.',
      one:
          'Pode tocar no máximo $hours hora depois de você começar. Agora, às $latest no máximo.',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightSave => 'Salvar';

  @override
  String get trackedNightCheckInOpenFailedTitle =>
      'Não foi possível abrir a noite';

  @override
  String get trackedNightCheckInOpenFailedMessage => 'Volte e tente de novo.';

  @override
  String get trackedNightBack => 'Voltar';

  @override
  String get trackedNightFinishFailed =>
      'Não foi possível encerrar a noite. Tente de novo.';

  @override
  String get trackedNightFinishFailedLater =>
      'Não foi possível encerrar a noite. Tente de novo ou volte: ela será encerrada na próxima vez que o GoodNight abrir.';

  @override
  String get trackedNightBackToTonight => 'Voltar para Hoje à noite';

  @override
  String get trackedNightGoodMorning => 'Bom dia';

  @override
  String get trackedNightHowDoYouFeel => 'Como você se sente?';

  @override
  String trackedNightCheckInNight(String night, String start, String end) {
    return '$night · $start – $end';
  }

  @override
  String get trackedNightNoteLabel => 'Nota';

  @override
  String get trackedNightNoteHint => 'Algo sobre a noite? (opcional)';

  @override
  String get trackedNightSeeMyNight => 'Ver minha noite';

  @override
  String get trackedNightTagsTonight => 'Hoje à noite';

  @override
  String trackedNightTagsHealthSource(String store) {
    return 'Treinos e passos vêm do $store.';
  }

  @override
  String get trackedNightTagsTitle => 'Tags';

  @override
  String get trackedNightTagsEdit => 'Editar';

  @override
  String get trackedNightTagsNone => 'Nenhuma tag nesta noite.';

  @override
  String trackedNightWorkoutAt(String time) {
    return 'Treino $time';
  }

  @override
  String trackedNightWorkoutFrom(String time, String store) {
    return 'O treino das $time veio do $store.';
  }

  @override
  String get trackedNightDone => 'OK';

  @override
  String get trackedNightDeleteFailed =>
      'Não foi possível apagar a noite. Tente de novo.';

  @override
  String get trackedNightAnswerSaveFailed =>
      'Não foi possível salvar sua resposta. Tente de novo.';

  @override
  String get trackedNightTagsSaveFailed =>
      'Não foi possível salvar as tags. Tente de novo.';

  @override
  String get trackedNightGoneTitle => 'Esta noite não existe mais';

  @override
  String get trackedNightGoneMessage => 'Ela pode ter sido apagada.';

  @override
  String trackedNightStoppedPartial(String time) {
    return 'Parou às $time · noite parcial';
  }

  @override
  String get trackedNightWhy => 'Por quê';

  @override
  String get trackedNightSources => 'Fontes';

  @override
  String get trackedNightHowWeMeasure => 'Como medimos';

  @override
  String trackedNightInterruptedBanner(String time) {
    return 'O GoodNight parou às $time, então o resto da noite não foi medido. Isto é o que ele captou.';
  }

  @override
  String get trackedNightNoMovementTitle => 'Nenhum movimento sentido';

  @override
  String get trackedNightNoMovementMessage =>
      'Hoje à noite, coloque o celular no colchão, ao lado do travesseiro, com a tela para baixo.';

  @override
  String get trackedNightStages => 'Fases';

  @override
  String trackedNightMeasuredSpan(String start, String end) {
    return '$start – $end medido';
  }

  @override
  String trackedNightInBed(String duration) {
    return '$duration na cama';
  }

  @override
  String get trackedNightFeltAwful => 'Você se sentiu péssimo';

  @override
  String get trackedNightFeltPoor => 'Você se sentiu mal';

  @override
  String get trackedNightFeltOkay => 'Você se sentiu mais ou menos';

  @override
  String get trackedNightFeltGood => 'Você se sentiu bem';

  @override
  String get trackedNightFeltGreat => 'Você se sentiu ótimo';

  @override
  String get trackedNightDeleteNight => 'Apagar noite';

  @override
  String trackedNightAsleepUntil(String time) {
    return 'Dormindo até $time';
  }

  @override
  String get trackedNightTimeAsleep => 'Tempo dormindo';

  @override
  String get trackedNightFellAsleepIn => 'Pegou no sono em';

  @override
  String get trackedNightNotRecorded => 'Não registrado';

  @override
  String get trackedNightNeverSettled => 'Não pegou no sono';

  @override
  String get trackedNightEfficiency => 'Eficiência';

  @override
  String trackedNightEfficiencyValue(int percent) {
    return '$percent%';
  }

  @override
  String get trackedNightWokeUp => 'Acordou';

  @override
  String trackedNightAwakenings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vezes',
      one: '$count vez',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightLowestHeartRate => 'Menor frequência cardíaca';

  @override
  String trackedNightHeartRateValue(int rate) {
    return '$rate bpm';
  }

  @override
  String get trackedNightHeartRateVariability =>
      'Variabilidade da frequência cardíaca';

  @override
  String trackedNightHrvValue(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String get trackedNightHowWeMeasureMessage =>
      'As fases pelo celular são estimativas.';

  @override
  String get trackedNightGotIt => 'Entendi';

  @override
  String get trackedNightMovementTitle => 'Movimento';

  @override
  String get trackedNightMovementBody =>
      'No colchão, o celular sente quando você se vira. Longos períodos parados contam como sono leve ou profundo.';

  @override
  String get trackedNightSoundTitle => 'Som';

  @override
  String get trackedNightSoundBody =>
      'O microfone ouve o quanto o quarto está barulhento.';

  @override
  String get trackedNightEstimateTitle => 'Uma estimativa, não um diagnóstico';

  @override
  String get trackedNightEstimateBody =>
      'Um celular não consegue ver o sono REM. Um relógio com sensor de frequência cardíaca mede com mais precisão.';

  @override
  String trackedNightSourcesMessage(String watch, String store) {
    return 'O $watch mediu esta noite. O GoodNight a leu do $store.';
  }

  @override
  String trackedNightSourcesStages(String watch) {
    return 'Do $watch, que mede pela sua frequência cardíaca.';
  }

  @override
  String trackedNightSourcesTimesOnly(String watch) {
    return 'O $watch deu os horários do seu sono, sem fases.';
  }

  @override
  String get trackedNightSourcesHeartRateTitle => 'Frequência cardíaca';

  @override
  String trackedNightSourcesHeartRate(String watch, String store) {
    return 'Do $watch, lida do $store.';
  }

  @override
  String get trackedNightSourcesSoundsTitle => 'Sons';

  @override
  String get trackedNightSourcesSoundsPhone => 'Do celular na sua cama.';

  @override
  String get trackedNightSourcesSoundsNone =>
      'Comece a noite em Hoje à noite com o celular na cama para ouvir ronco e fala.';

  @override
  String get trackedNightSourcePhoneLowSignal =>
      'Celular · só horários, sem fases';

  @override
  String get trackedNightSourcePhoneTimes => 'Celular · só horários';

  @override
  String get trackedNightSourcePhoneStages => 'Celular · fases estimadas';

  @override
  String get trackedNightSourceManual => 'Manual · só horários';

  @override
  String trackedNightSourceHealthTimes(String store) {
    return '$store · só horários';
  }

  @override
  String trackedNightSourceWatch(String watch, String store) {
    return '$watch · via $store';
  }

  @override
  String trackedNightSourceWatchTimes(String watch, String store) {
    return '$watch · via $store · só horários';
  }

  @override
  String trackedNightTitle(String weekday) {
    return 'Noite de $weekday';
  }

  @override
  String trackedNightOlderTitle(String weekday, String date) {
    return '$weekday, $date';
  }

  @override
  String get trackedNightScorePartial => 'Parcial';

  @override
  String get trackedNightScorePoor => 'Ruim';

  @override
  String get trackedNightScoreFair => 'Regular';

  @override
  String get trackedNightScoreGood => 'Boa';

  @override
  String get trackedNightScoreGreat => 'Ótima';

  @override
  String get trackedNightScoreTooShort => 'Curta demais';

  @override
  String get trackedNightMicrophoneDenied =>
      'Ative o microfone nos Ajustes para medir a noite.';

  @override
  String get trackedNightAlarmUnsupported =>
      'Este celular não consegue definir o alarme. Desative-o hoje à noite.';

  @override
  String get trackedNightStartFailed =>
      'Não foi possível começar a noite. Tente de novo.';

  @override
  String get trackedNightNotificationsOffTitle => 'Notificações desativadas';

  @override
  String get trackedNightNotificationsOffMessage =>
      'O alarme ainda toca, mas o celular bloqueado não mostra Soneca nem Parar. Ative as notificações para pará-lo na tela de bloqueio.';

  @override
  String get trackedNightTurnOn => 'Ativar';

  @override
  String get trackedNightStartAnyway => 'Começar assim mesmo';

  @override
  String get trackedNightSetupTitle => 'Antes de dormir';

  @override
  String get trackedNightPlacementTitle => 'Celular no colchão';

  @override
  String get trackedNightPlacementMessage =>
      'Ao lado do travesseiro, com a tela para baixo. Ele sente você se mexer e ouve o quarto.';

  @override
  String get trackedNightCharging => 'Carregando. Tudo pronto para a noite.';

  @override
  String get trackedNightPlugInTitle => 'Conecte o carregador';

  @override
  String get trackedNightPlugInMessage =>
      'Medir a noite toda gasta muita bateria.';

  @override
  String get trackedNightStart => 'Começar';

  @override
  String get trackedNightShortTitle => 'Essa foi curta';

  @override
  String trackedNightShortMessage(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutos é pouco para medir uma noite. Descartar?',
      one: '$minutes minuto é pouco para medir uma noite. Descartar?',
    );
    return '$_temp0';
  }

  @override
  String get trackedNightDiscard => 'Descartar';

  @override
  String get trackedNightKeepIt => 'Manter';

  @override
  String get trackedNightDiscardFailed => 'Não foi possível descartar a noite.';

  @override
  String trackedNightNotKept(String day) {
    return 'Não mantida: você já tem uma noite em $day';
  }

  @override
  String get trackedNightNoAlarm => 'Sem alarme';

  @override
  String trackedNightSmartFrom(String time) {
    return 'Inteligente a partir das $time';
  }

  @override
  String trackedNightRingsAgainAt(String time) {
    return 'Toca de novo às $time';
  }

  @override
  String trackedNightWakeUpByRangAt(String wake, String rang) {
    return 'Acordar até as $wake · tocou às $rang';
  }

  @override
  String trackedNightRangAt(String time) {
    return 'tocou às $time';
  }

  @override
  String get trackedNightSnoozed => 'Soneca ativada';

  @override
  String trackedNightSnooze(String duration) {
    return 'Soneca $duration';
  }

  @override
  String get trackedNightNoSnoozesLeft => 'Sem sonecas restantes';

  @override
  String get trackedNightHoldToStop => 'Segure para parar';
}
