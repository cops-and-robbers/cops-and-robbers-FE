// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get nativeAdLabel => 'Anuncio';

  @override
  String get appTitle => 'Policías y Ladrones';

  @override
  String get dialogUpdateOptionalTitle => 'Nueva versión disponible';

  @override
  String get dialogUpdateOptionalMessage =>
      'Hay una versión nueva y mejorada\n¿Quieres actualizar?';

  @override
  String get dialogUpdateOptionalConfirm => 'Actualizar';

  @override
  String get dialogUpdateOptionalCancel => 'Más tarde';

  @override
  String get dialogUpdateMandatoryTitle => 'Aviso de actualización';

  @override
  String get dialogUpdateMandatoryMessage =>
      'Ya salió una versión nueva\n¿Quieres actualizar?';

  @override
  String get dialogUpdateMandatoryConfirm => 'Actualizar';

  @override
  String get dialogUpdateMandatoryCancel => 'Más tarde';

  @override
  String get errorNetworkTimeout => 'El servidor tardó demasiado en responder';

  @override
  String get errorNetworkOffline => 'Revisa tu conexión a internet';

  @override
  String get errorServerInternal => 'Hubo un problema en el servidor';

  @override
  String get errorBadRequest => 'La solicitud no es válida';

  @override
  String get errorUnauthorized => 'No pudimos verificar tu cuenta';

  @override
  String get errorForbidden => 'No tienes acceso';

  @override
  String get errorNotFound => 'No encontramos la información';

  @override
  String get errorConflict =>
      'No pudimos procesar tu solicitud. Inténtalo de nuevo en un momento';

  @override
  String get buttonConfirm => 'Confirmar';

  @override
  String get buttonCancel => 'Cerrar';

  @override
  String get dialogReconnectMessage =>
      'Se perdió la conexión. Vuelve a conectarte';

  @override
  String get dialogReconnectButtonConnecting => 'Conectando...';

  @override
  String get dialogReconnectButtonRetry => 'Reconectar';

  @override
  String get pageForceUpdateTitle => 'Actualización necesaria';

  @override
  String get pageForceUpdateMessage =>
      'Ya salió una versión nueva\n¡Actualiza la app para seguir!';

  @override
  String get pageForceUpdateButton => 'Actualizar';

  @override
  String get pageMaintenanceTitle => 'En mantenimiento';

  @override
  String get pageMaintenanceMessage =>
      'Estamos haciendo mejoras en el servicio\n¡Vuelve a entrar en un momento!';

  @override
  String get pageMaintenanceWritingTitle => 'Comenzó el mantenimiento';

  @override
  String get pageMaintenanceWritingMessage =>
      'Vuelve a intentarlo cuando termine el mantenimiento';

  @override
  String get pageServerErrorTitle => 'Hubo un problema en el servidor';

  @override
  String get pageServerErrorMessage =>
      'No pudimos conectar con el servidor\n¡Inténtalo de nuevo en un momento!';

  @override
  String get buttonGoogleSignIn => 'Continuar con Google';

  @override
  String get buttonAppleSignIn => 'Continuar con Apple';

  @override
  String get zoneRadiusLabel => 'Radio';

  @override
  String zoneRadiusValue(String value) {
    return 'Radio $value';
  }

  @override
  String zoneAreaValue(String value) {
    return 'Área $value';
  }

  @override
  String get areaTypeSetByDistance => 'Por distancia';

  @override
  String get areaTypeSetByPin => 'Con puntos';

  @override
  String get setupPlaygroundPinDescription =>
      'Elige toda la zona donde se va a jugar';

  @override
  String get setupPrisonPinDescription =>
      'Elige la zona de la cárcel para encerrar a los ladrones';

  @override
  String get zoneAreaLabel => 'Área';

  @override
  String get zoneClearAllPins => 'Borrar todo';

  @override
  String get zoneDrawHint => 'Mantén presionado el mapa y dibuja';

  @override
  String get zoneDrawCrossedMessage => 'Dibuja de nuevo sin cruzar la línea';

  @override
  String get zoneVertexCrossedMessage =>
      'Muévelo a un lugar donde las líneas no se crucen';

  @override
  String get errorAuthLoginCancelled => 'Cancelaste el inicio de sesión';

  @override
  String get settingsLanguageLabel => 'Idioma';

  @override
  String get settingsLanguagePageTitle => 'Elegir idioma';

  @override
  String get settingsLanguageOptionSystem => 'Idioma del sistema';

  @override
  String get settingsLanguageOptionKorean => '한국어';

  @override
  String get settingsLanguageOptionEnglish => 'English';

  @override
  String get settingsLanguageOptionJapanese => '日本語';

  @override
  String get settingsLanguageOptionSpanish => 'Español';

  @override
  String get asset_loading_sub_joinRoom =>
      'Si cierras la app ahora, no entrarás a la sala. Espera un momento';

  @override
  String get asset_loading_sub_createRoom =>
      'Estamos preparando el escondite. Espera un momento';

  @override
  String get asset_loading_sub_changeTeam =>
      'Estamos emitiendo tu nueva identificación. Espera un momento';

  @override
  String get asset_loading_sub_startGame =>
      'La operación está por comenzar. No cierres la app';

  @override
  String get asset_loading_sub_updateArea =>
      'Estamos guardando la zona de operación. Espera un momento';

  @override
  String get asset_loading_sub_saveSettings =>
      'Estamos guardando los ajustes. Espera un momento';

  @override
  String get asset_loading_sub_loadProfile =>
      'Estamos cargando tu perfil de agente. Espera un momento';

  @override
  String get asset_loading_sub_logout =>
      'Te estamos poniendo a salvo. Espera un momento';

  @override
  String get asset_loading_sub_deleteAccount =>
      'Estamos borrando tus registros. No cierres la app';

  @override
  String get asset_loading_sub_bugReport =>
      'Estamos enviando tu reporte. Espera un momento';

  @override
  String get asset_loading_joinRoom => 'Preparando la infiltración';

  @override
  String get asset_loading_joinRoomJoinOperation => 'Uniéndose a la operación';

  @override
  String get asset_loading_joinRoomEnterSecretPassage =>
      'Entrando por el pasadizo secreto';

  @override
  String get asset_loading_joinRoomCheckDisguise => 'Revisando el disfraz';

  @override
  String get asset_loading_joinRoomCheckDeployment =>
      'Revisando al personal de la operación';

  @override
  String get asset_loading_createRoom => 'Montando el cuartel de operaciones';

  @override
  String get asset_loading_createRoomPrepareHideout =>
      'Preparando el escondite secreto';

  @override
  String get asset_loading_createRoomSecureArea =>
      'Asegurando la zona de juego';

  @override
  String get asset_loading_createRoomUnfoldMap => 'Desplegando el mapa secreto';

  @override
  String get asset_loading_createRoomTuneRadio =>
      'Ajustando la frecuencia de la radio';

  @override
  String get asset_loading_changeTeam => 'Poniéndose el disfraz';

  @override
  String get asset_loading_changeTeamChangeCoverIdentity =>
      'Cambiando de identidad falsa';

  @override
  String get asset_loading_changeTeamLaunderIdentity =>
      'Limpiando la identidad';

  @override
  String get asset_loading_changeTeamSwitchToDoubleSpy =>
      'Convirtiéndose en doble agente';

  @override
  String get asset_loading_changeTeamIssueNewId =>
      'Emitiendo una nueva identificación';

  @override
  String get asset_loading_startGame => 'Preparando el inicio de la operación';

  @override
  String get asset_loading_startGamePrepareMoveOut => 'Preparando la salida';

  @override
  String get asset_loading_startGameCountdownStart =>
      'Iniciando la cuenta regresiva';

  @override
  String get asset_loading_startGameTurnOnRadio => 'Encendiendo la radio';

  @override
  String get asset_loading_startGameDeployAgents => 'Desplegando a los agentes';

  @override
  String get asset_loading_updateArea => 'Configurando la zona de juego';

  @override
  String get asset_loading_updateAreaDesignateZone =>
      'Delimitando la jurisdicción';

  @override
  String get asset_loading_updateAreaPlotOnMap => 'Marcando puntos en el mapa';

  @override
  String get asset_loading_updateAreaAnalyzeSatellite =>
      'Analizando imágenes satelitales';

  @override
  String get asset_loading_updateAreaCalculateRange =>
      'Calculando el radio de operación';

  @override
  String get asset_loading_saveSettings =>
      'Editando las instrucciones de la operación';

  @override
  String get asset_loading_saveSettingsUpdateRules => 'Actualizando las reglas';

  @override
  String get asset_loading_saveSettingsApplyNewRules =>
      'Aplicando las reglas nuevas';

  @override
  String get asset_loading_saveSettingsChangePasscode =>
      'Cambiando la contraseña secreta';

  @override
  String get asset_loading_saveSettingsApplyOperationCode =>
      'Aplicando el nuevo código de operación';

  @override
  String get asset_loading_loadProfile => 'Verificando la identidad';

  @override
  String get asset_loading_loadProfileCheckWantedPoster =>
      'Revisando el cartel de «Se busca»';

  @override
  String get asset_loading_loadProfileInspectId =>
      'Revisando la identificación';

  @override
  String get asset_loading_loadProfileMatchFingerprints =>
      'Comparando huellas digitales';

  @override
  String get asset_loading_loadProfileAnalyzeSuspect =>
      'Analizando el perfil del sospechoso';

  @override
  String get asset_loading_logout => 'Retirándose';

  @override
  String get asset_loading_logoutGoIntoHiding => 'Pasando a la clandestinidad';

  @override
  String get asset_loading_logoutEraseTraces => 'Borrando las huellas';

  @override
  String get asset_loading_logoutDestroyEvidence => 'Destruyendo las pruebas';

  @override
  String get asset_loading_logoutEscapeViaPassage =>
      'Escapando por el pasadizo secreto';

  @override
  String get asset_loading_deleteAccount => 'Eliminando la cuenta';

  @override
  String get asset_loading_deleteAccountObliterateRecords =>
      'Destruyendo los registros';

  @override
  String get asset_loading_deleteAccountDeleteIdentity =>
      'Borrando la identidad';

  @override
  String get asset_loading_reconnect => 'Volviendo al terreno';

  @override
  String get asset_loading_reconnectRejoinOperation =>
      'Reincorporándose a la operación';

  @override
  String get asset_loading_reconnectPrepareReturn =>
      'Preparando el regreso al terreno';

  @override
  String get asset_loading_reconnectRestoreRadio =>
      'Recuperando el canal de radio';

  @override
  String get asset_loading_reconnectRescanFrequency =>
      'Buscando de nuevo la frecuencia secreta';

  @override
  String get asset_loading_bugReport => 'Escribiendo el reporte';

  @override
  String get asset_loading_bugReportSubmitReport =>
      'Enviando el reporte al cuartel';

  @override
  String get asset_loading_bugReportAttachPhotos =>
      'Adjuntando fotos del lugar';

  @override
  String get asset_loading_bugReportAssignCaseNumber =>
      'Asignando un número de caso';

  @override
  String get asset_loading_bugReportHandToInvestigation =>
      'Pasando el caso al equipo de investigación';

  @override
  String get asset_loading_easterEggCharacterRumor =>
      'Dicen que el personaje de inicio cambia si lo tocas muchas veces...';

  @override
  String get asset_loading_easterEggCharacterTap =>
      '¿Y si tocas el personaje un montón de veces y aparece otro look...?';

  @override
  String get asset_loading_easterEggCharacterSecret =>
      'Cuentan que el personaje de inicio esconde un secreto...';

  @override
  String get asset_loading_easterEggSettingsTap =>
      'Oí que se abre un secreto si presionas mucho algo en los ajustes';

  @override
  String get asset_loading_easterEggVersionTap =>
      '¿Y si aparece algo al tocar muchas veces la versión de la app...?';

  @override
  String get asset_loading_easterEggVersionSecret =>
      'Dicen que alguien escondió un secreto en el número de versión';

  @override
  String get asset_locationpermission_serviceDisabledTitle =>
      'La ubicación está desactivada';

  @override
  String get asset_locationpermission_serviceDisabledHome =>
      'Usamos tu ubicación durante la partida para mostrar a los ladrones al equipo de policías y detectar si alguien sale de la zona\nActiva la ubicación en los ajustes del teléfono';

  @override
  String get asset_locationpermission_serviceDisabledGame =>
      'Activa la ubicación para volver a la partida\nDa el permiso en los ajustes y reinicia la app';

  @override
  String get asset_locationpermission_serviceDisabledWaitingRoom =>
      'Activa la ubicación para entrar a la partida\nDa el permiso en los ajustes y reinicia la app';

  @override
  String get asset_locationpermission_permissionDeniedTitle =>
      'Necesitamos permiso de ubicación';

  @override
  String get asset_locationpermission_permissionDeniedHome =>
      'Usamos tu ubicación durante la partida para mostrar a los ladrones al equipo de policías y detectar si alguien sale de la zona\nSolo la ven los participantes y deja de compartirse en cuanto termina la partida';

  @override
  String get asset_locationpermission_permissionDeniedGame =>
      'Da permiso de ubicación para volver a la partida\nHazlo en los ajustes y reinicia la app';

  @override
  String get asset_locationpermission_permissionDeniedWaitingRoom =>
      'Da permiso de ubicación para entrar a la partida\nHazlo en los ajustes y reinicia la app';

  @override
  String get errorGameRoomCreateUnexpected =>
      'Hubo un problema al crear la sala';

  @override
  String get errorGameModeUpdateUnexpected =>
      'Hubo un problema al cambiar el modo de juego';

  @override
  String get errorActiveGameFetchUnexpected =>
      'Hubo un problema al buscar la partida en curso';

  @override
  String gameSettingMaxPlayers(String count) {
    return '$count';
  }

  @override
  String gameSettingRoundMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String gameSettingLocationShareMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String gameSettingPoliceStartDelay(int minutes) {
    return '$minutes min después';
  }

  @override
  String gameSettingPoliceStartDelayTag(int minutes) {
    return '$minutes min después';
  }

  @override
  String get pageGameSettingsEditTitle => 'Editar ajustes';

  @override
  String get pageModeChangeTitle => 'Cambiar modo';

  @override
  String get buttonSaving => 'Guardando...';

  @override
  String get buttonSave => 'Guardar';

  @override
  String get pageGameSettingsTitle => 'Ajustes de la partida';

  @override
  String get errorZoneInfoLoadFailed => 'No pudimos cargar la zona de juego';

  @override
  String get errorSettingsLoadFailed => 'No pudimos cargar los ajustes';

  @override
  String get zonePlayground => 'Zona de juego';

  @override
  String get zoneJail => 'Cárcel';

  @override
  String get mypageProfileIconLabel => 'Ícono de perfil';

  @override
  String get bottomNavHome => 'Inicio';

  @override
  String get bottomNavCommunity => 'Comunidad';

  @override
  String get pageCommunityDetailTitle => 'Publicación';

  @override
  String get communityDetailJoinChat => 'Unirme al chat';

  @override
  String get communityDetailShare => 'Compartir';

  @override
  String get communityChatRoomsEmpty => 'Aún no hay chats';

  @override
  String get communityChatRoomsLoginRequired =>
      'Inicia sesión para ver tus encuentros';

  @override
  String communityChatSystemJoined(String nickname) {
    return '$nickname entró';
  }

  @override
  String communityChatSystemLeft(String nickname) {
    return '$nickname salió';
  }

  @override
  String get communityChatPreviewJoined => 'Entró alguien nuevo';

  @override
  String get communityChatPreviewLeft => 'Alguien salió';

  @override
  String communityChatSystemKicked(String nickname) {
    return '$nickname fue expulsado del chat';
  }

  @override
  String get communityChatPreviewKicked => 'Expulsaron a alguien';

  @override
  String communityChatSystemPinRegistered(String nickname) {
    return '$nickname publicó un aviso';
  }

  @override
  String communityChatSystemPinUpdated(String nickname) {
    return '$nickname editó el aviso';
  }

  @override
  String communityChatSystemPinDeleted(String nickname) {
    return '$nickname eliminó el aviso';
  }

  @override
  String get communityChatPreviewPinRegistered => 'Hay un aviso nuevo';

  @override
  String get communityChatPreviewPinUpdated => 'Se editó el aviso';

  @override
  String get communityChatPreviewPinDeleted => 'Se eliminó el aviso';

  @override
  String get communityChatNoticeTitle => 'Aviso';

  @override
  String get communityChatNoticeWriteTitle => 'Escribir un aviso';

  @override
  String get communityChatNoticeLabelContent => 'Contenido';

  @override
  String get communityChatNoticeHint =>
      'Cuenta el lugar exacto, la hora, qué llevar y si harán algo después';

  @override
  String get communityChatNoticeEmpty => 'Aún no hay avisos';

  @override
  String get communityChatNoticeEmptyHost =>
      'Publica un aviso para que todos estén al tanto';

  @override
  String get communityChatNoticeDeleteConfirmTitle => '¿Eliminar este aviso?';

  @override
  String get communityChatPreviewInvite => 'Invitación a la partida';

  @override
  String get communityChatPreviewUnsupported => 'Mensaje nuevo';

  @override
  String get communityChatInviteOpened => '¡Se abrió una partida!';

  @override
  String communityChatInviteTitle(String nickname, String roomTitle) {
    return '$nickname te invitó a [$roomTitle]';
  }

  @override
  String communityChatInviteCode(String inviteCode) {
    return 'Código $inviteCode';
  }

  @override
  String get communityChatInviteJoin => 'Entrar a la partida';

  @override
  String get communityChatInputHint => 'Escribe un mensaje';

  @override
  String get communityChatEnterRoom => 'Entrar al chat';

  @override
  String communityChatMeetingMembers(String current, int max) {
    return '$current/$max personas';
  }

  @override
  String get communityChatViewLocation => 'Ver ubicación';

  @override
  String get communityChatStartGame => 'Iniciar partida';

  @override
  String get communityChatInviteSendFailed =>
      'No pudimos enviar la invitación al chat';

  @override
  String get communityChatInviteDialogTitle => 'Invitación a la partida';

  @override
  String communityChatInviteDialogBody(String nickname) {
    return '$nickname te invitó\na una partida';
  }

  @override
  String get communityChatInviteDialogCodeLabel => 'Código de la sala';

  @override
  String get communityChatInviteDialogDecline => 'Rechazar';

  @override
  String get communityChatInviteDialogEnter => 'Entrar';

  @override
  String communityChatMemberCount(int count) {
    return 'Participantes: $count';
  }

  @override
  String get communityChatAuthorBadge => 'Anfitrión';

  @override
  String get communityChatViewPost => 'Ver publicación';

  @override
  String get communityChatLeave => 'Salir del chat';

  @override
  String get communityChatLeaveConfirmTitle => '¿Salir de este chat?';

  @override
  String get communityChatLeaveConfirmMessage =>
      'No podrás volver a ver esta conversación';

  @override
  String get communityChatKickConfirmMessage =>
      'Saldrá del chat enseguida\nPodrá volver a entrar si quiere';

  @override
  String get communityChatConnectionLost => 'Se perdió la conexión';

  @override
  String get communityChatReconnect => 'Reconectar';

  @override
  String get communityChatReconnecting => 'Conectando...';

  @override
  String get communityChatSendFailed => 'No se envió · Toca para reintentar';

  @override
  String get communityChatEvicted => 'Ya no formas parte de este chat';

  @override
  String get timePeriodAm => 'AM';

  @override
  String get timePeriodPm => 'PM';

  @override
  String communityChatTime(String period, String hour, String minute) {
    return '$hour:$minute $period';
  }

  @override
  String communityChatDateShort(String month, String day) {
    return '$day/$month';
  }

  @override
  String get buttonLogin => 'Iniciar sesión';

  @override
  String get errorCodeInvalidMessageType => 'No se puede enviar este mensaje';

  @override
  String get errorCodeEmptyMessage => 'Escribe un mensaje';

  @override
  String get errorCodeMessageTooLong =>
      'Los mensajes pueden tener hasta 500 caracteres';

  @override
  String get errorCodeInvalidGameInvite => 'La invitación no es válida';

  @override
  String get errorCodeInvalidMessageKey =>
      'No pudimos enviar el mensaje. Inténtalo de nuevo';

  @override
  String communityDetailCommentCount(int count) {
    return 'Comentarios $count';
  }

  @override
  String get communityCommentHint => 'Escribe un comentario';

  @override
  String get communityCommentReplyHint => 'Escribe una respuesta';

  @override
  String get communityCommentDeleted => 'Este comentario fue eliminado';

  @override
  String get communityCommentEmpty => 'Sé la primera persona en comentar';

  @override
  String get communityCommentJustNow => 'Ahora mismo';

  @override
  String communityCommentMinutesAgo(int minutes) {
    return 'Hace $minutes min';
  }

  @override
  String communityCommentHoursAgo(int hours) {
    return 'Hace $hours h';
  }

  @override
  String get communityDeleteConfirmTitle => '¿Eliminar esta publicación?';

  @override
  String get communityDeleteConfirmMessage => 'No se puede deshacer';

  @override
  String get communityLoginRequiredMessage => 'Inicia sesión para hacer esto';

  @override
  String get communityMenuEdit => 'Editar';

  @override
  String get communityMenuDelete => 'Eliminar';

  @override
  String get communityMenuMarkCompleted => 'Cerrar convocatoria';

  @override
  String get communityMenuMarkRecruiting => 'Reabrir convocatoria';

  @override
  String get communityMenuLoginRequired => 'Inicia sesión para continuar';

  @override
  String get communityMenuNotificationOn => 'Activar notificaciones';

  @override
  String get communityMenuNotificationOff => 'Desactivar notificaciones';

  @override
  String get communityMenuReplyNotificationOn =>
      'Activar notificaciones de respuestas';

  @override
  String get communityMenuReplyNotificationOff =>
      'Desactivar notificaciones de respuestas';

  @override
  String get communityStatusRecruiting => 'Abierta';

  @override
  String get communityStatusCompleted => 'Cerrada';

  @override
  String get communityStatusEnded => 'Terminada';

  @override
  String communityHeadcount(int current, int max) {
    return '$current/$max';
  }

  @override
  String communityHeadcountMaxOnly(int max) {
    return 'Máx. $max';
  }

  @override
  String communityMeetingAt(
    String month,
    String day,
    String weekday,
    String time,
  ) {
    return '$weekday $day/$month $time';
  }

  @override
  String get pageCommunityTitle => 'Comunidad';

  @override
  String get pageCommunityEmpty => 'Aún no hay publicaciones';

  @override
  String get pageCommunityScrapTitle => 'Guardados';

  @override
  String get communityScrapEmpty => 'Aún no guardaste nada';

  @override
  String get pageCommunityNotificationTitle => 'Notificaciones';

  @override
  String get communityNotificationEmpty => 'Aún no hay notificaciones';

  @override
  String communityNotificationNewComment(String content) {
    return 'Nuevo comentario: $content';
  }

  @override
  String communityNotificationNewReply(String content) {
    return 'Nueva respuesta: $content';
  }

  @override
  String get communityScopeAll => 'Todo';

  @override
  String get communityScopeNearby => 'Cerca';

  @override
  String get communityScopeMine => 'Mis encuentros';

  @override
  String get communitySortLatest => 'Recientes';

  @override
  String get communitySortPopular => 'Populares';

  @override
  String get communitySortDistance => 'Más cerca';

  @override
  String get communitySortDeadline => 'Por cerrar';

  @override
  String get communitySortNeedsLocation =>
      'Necesitamos tu ubicación para ordenar por distancia';

  @override
  String get communitySortLocationDenied =>
      'Activa el permiso de ubicación en los ajustes';

  @override
  String get communitySearchHint => 'Busca por título o lugar';

  @override
  String get communitySearchRecent => 'Búsquedas recientes';

  @override
  String get communitySearchClearAll => 'Borrar todo';

  @override
  String get communitySearchEmpty => 'No hay resultados';

  @override
  String get communitySearchTooShort => 'Escribe al menos 2 caracteres';

  @override
  String get communityCreatePost => 'Nueva publicación';

  @override
  String get communityEditPost => 'Editar publicación';

  @override
  String get communityBackToList => 'Volver a la lista';

  @override
  String get communityCreateLabelTitle => 'Título';

  @override
  String get communityCreateHintTitle =>
      '¡Partida después del trabajo! Principiantes bienvenidos';

  @override
  String get communityCreateLabelContent => 'Detalles';

  @override
  String get communityCreateHintContent =>
      'Agrega reglas, qué llevar o si harán algo después';

  @override
  String get communityCreateLabelDate => 'Fecha';

  @override
  String get communityCreateHintDate => 'Elige la fecha del encuentro';

  @override
  String communityCreateDateValue(
    String year,
    String month,
    String day,
    String weekday,
    String time,
  ) {
    return '$day/$month/$year ($weekday) $time';
  }

  @override
  String get communityDateSheetTitle => 'Fecha y hora del encuentro';

  @override
  String get communityDateSheetRowTime => 'Hora';

  @override
  String communityDateSheetRowDateValue(
    String year,
    String month,
    String day,
    String weekday,
  ) {
    return '$day/$month/$year $weekday';
  }

  @override
  String get communityCreateLabelLocation => 'Lugar';

  @override
  String get communityCreateHintLocation =>
      'Escribe el punto exacto, p. ej. entrada principal';

  @override
  String get communityCreateHintAddress =>
      'Se completa al elegir un punto en el mapa';

  @override
  String get communityCreateHintPickLocation => 'Elige un punto en el mapa';

  @override
  String get communityLocationCopied => 'Ubicación copiada';

  @override
  String get communityLocationPickerTitle => 'Elegir lugar';

  @override
  String get communityLocationPickerConfirm => 'Usar este lugar';

  @override
  String get communityLocationPickerLoading => 'Buscando la dirección';

  @override
  String get communityLocationPickerHint =>
      'Toca el mapa para marcar el punto de encuentro';

  @override
  String get communityLocationPickerNotFound =>
      'Aquí no hay dirección. Elige otro punto';

  @override
  String get communityCreateLoading => 'Publicando tu convocatoria';

  @override
  String get communityCreateLoadingSub =>
      'Estamos publicando. Espera un momento';

  @override
  String get communityEditLoading => 'Actualizando tu convocatoria';

  @override
  String get communityEditLoadingSub =>
      'Estamos guardando los cambios. Espera un momento';

  @override
  String get communityCreateLabelHeadcount => 'Personas';

  @override
  String communityHeadcountValue(int count) {
    return '$count';
  }

  @override
  String communityHeadcountQuickAdd(int count) {
    return '+ $count';
  }

  @override
  String get communityHeadcountDecrease => 'Quitar una persona';

  @override
  String get communityHeadcountIncrease => 'Agregar una persona';

  @override
  String get weekdayMon => 'lun';

  @override
  String get weekdayTue => 'mar';

  @override
  String get weekdayWed => 'mié';

  @override
  String get weekdayThu => 'jue';

  @override
  String get weekdayFri => 'vie';

  @override
  String get weekdaySat => 'sáb';

  @override
  String get weekdaySun => 'dom';

  @override
  String get bottomNavMyPage => 'Mi perfil';

  @override
  String get comingSoonMessage => 'Muy pronto';

  @override
  String get homeBannerSemanticsLabel => 'Banner de evento';

  @override
  String get dialogSafetyWarningTitle =>
      'Mira a tu alrededor mientras usas la app';

  @override
  String get dialogSafetyWarningMessage =>
      'Mirar solo la pantalla puede ser peligroso\nFíjate en la calle y en lo que te rodea';

  @override
  String get buttonAcknowledgedSurroundings => '¡Entendido!';

  @override
  String get homePageDontShowToday => 'No mostrar más hoy';

  @override
  String get homeEventDontShowAgain => 'No volver a mostrar';

  @override
  String get homeEventSemanticsLabel => 'Aviso de evento';

  @override
  String get errorAlreadyInGame => 'Ya estás en una partida';

  @override
  String get errorUnknownGameState => 'No reconocemos el estado de la partida';

  @override
  String get buttonGoToSettings => 'Ir a ajustes';

  @override
  String get errorJoinRetry => 'No pudiste entrar. Inténtalo de nuevo';

  @override
  String get dialogJoinRoomTitle => 'Entrar a la sala';

  @override
  String get fieldInviteCodeHint => 'Código de invitación';

  @override
  String get dialogScanInviteQrTitle => 'Escanea el QR de invitación';

  @override
  String get buttonJoin => 'Entrar';

  @override
  String get homePageWelcomeMessage => '¿¡Quién se robó\nmi queso!?🧀';

  @override
  String get buttonCreateRoom => 'Crear sala';

  @override
  String get buttonJoinRoom => 'Entrar';

  @override
  String get errorCreateRoomFailed =>
      'No pudimos crear la sala. Inténtalo de nuevo';

  @override
  String get sessionCreationStepBasicTitle => 'Configura lo básico';

  @override
  String get sessionCreationStepReviewTitle => 'Revisa los ajustes finales';

  @override
  String get sessionCreationStepParticipantsHint =>
      'Se necesitan al menos 2 jugadores';

  @override
  String get sessionCreationStepBasicHint =>
      'Estos datos son necesarios para jugar';

  @override
  String get sessionCreationStepReviewHint =>
      'Aplicamos los ajustes recomendados. Cambia lo que quieras';

  @override
  String get sessionCreateConfirmTitle => '¿Crear esta sala?';

  @override
  String get sessionCreateConfirmMessage =>
      '¿Revisaste el modo y los detalles?\nLa sala usará los ajustes actuales';

  @override
  String get sessionCreateConfirmCreate => 'Crear';

  @override
  String get modeSelectTitle => '¿Qué modo quieres jugar?';

  @override
  String get modeSelectHint => 'Cada modo tiene reglas distintas';

  @override
  String get modeCardCopsAndRobbersDescription =>
      'Si te atrapan, vas a la cárcel';

  @override
  String get modeCardHideAndSeekDescription =>
      'Sin cárcel: si te atrapan, quedas fuera';

  @override
  String get confirmRowMode => 'Modo';

  @override
  String get buttonNext => 'Siguiente';

  @override
  String get errorZoneNotConfigured => 'Primero configura la zona de juego';

  @override
  String get setupPlaygroundDescription =>
      'Elige el tamaño de toda la zona donde se va a jugar';

  @override
  String get buttonDone => 'Listo';

  @override
  String get setupPrisonDescription =>
      'Elige la ubicación y el tamaño de la cárcel para los ladrones';

  @override
  String get errorPlaygroundFirst => 'Primero configura la zona de juego';

  @override
  String get errorJailOutsidePlayground =>
      'La cárcel está fuera de la zona de juego';

  @override
  String get dummyNicknameBear => 'OsoFeliz...';

  @override
  String get errorCannotJoinRoom => 'No puedes entrar a esta sala';

  @override
  String get errorNotInGame => 'Esta persona no está en esta partida';

  @override
  String dialogKickConfirmTitle(String nickname) {
    return '¿Expulsar a $nickname?';
  }

  @override
  String get dialogKickConfirmMessage =>
      'Saldrá de la sala enseguida\nPara volver, tendrá que escribir el código de invitación';

  @override
  String get buttonKick => 'Expulsar';

  @override
  String get errorKickFailed => 'Hubo un problema al expulsar';

  @override
  String get dialogKickedFromRoomTitle => 'Te expulsaron de la sala';

  @override
  String get dialogKickedFromRoomMessage =>
      'Para volver, escribe el código de invitación';

  @override
  String messageMemberKicked(String kickedNickname) {
    return 'Expulsaron a $kickedNickname';
  }

  @override
  String get dialogLeaveRoomTitle => '¿Quieres salir de la sala?';

  @override
  String get dialogLeaveRoomMessage =>
      'Para volver, tendrás que escribir el código de invitación';

  @override
  String get buttonLeave => 'Salir';

  @override
  String get dialogInviteCodeCreatedTitle => 'Código de invitación listo';

  @override
  String get dialogInviteCodeShareMessage =>
      '¡Comparte el código con tus amigos y jueguen juntos!';

  @override
  String get messageCodeCopied => 'Código copiado';

  @override
  String get buttonShare => 'Compartir';

  @override
  String get buttonStartGame => 'Iniciar partida';

  @override
  String get addSlotChangeRole => 'Cambiar equipo';

  @override
  String get dialogStartGameTitle => '¿Iniciar la partida?';

  @override
  String dialogStartGamePoliceCount(int count) {
    return 'Policías: $count';
  }

  @override
  String dialogStartGamePoliceCountTag(int count) {
    return 'Buscadores: $count';
  }

  @override
  String dialogStartGameRobberCount(int count) {
    return 'Ladrones: $count';
  }

  @override
  String dialogStartGameRobberCountTag(int count) {
    return 'Escondidos: $count';
  }

  @override
  String get pageZonePreviewTitle => 'Zona de juego';

  @override
  String get zonePreviewSubtitle => 'Esta es la zona de juego actual';

  @override
  String get titleGameRules => 'Reglas del juego';

  @override
  String get gameRulesCopGoalPrefix => 'Los policías ganan si ';

  @override
  String get gameRulesCopGoalPrefixTag => 'Los buscadores ganan si ';

  @override
  String get gameRulesCopGoalSuffix => 'atrapan a todos los ladrones';

  @override
  String get gameRulesCopGoalSuffixTag => 'encuentran a todos los escondidos';

  @override
  String get gameRulesRobberGoalPrefix => '\nLos ladrones ganan si ';

  @override
  String get gameRulesRobberGoalPrefixTag => '\nLos escondidos ganan si ';

  @override
  String get gameRulesRobberGoalCondition =>
      'aguantan hasta que se acabe el tiempo';

  @override
  String get gameRulesWinSuffix => '';

  @override
  String get gameRulesLocationShareLine1 =>
      'La ubicación de los ladrones se muestra ';

  @override
  String get gameRulesLocationShareLine1Tag =>
      'La ubicación de los escondidos se muestra ';

  @override
  String gameRulesLocationShareLine2(int minutes) {
    return 'a los policías cada $minutes min';
  }

  @override
  String gameRulesLocationShareLine2Tag(int minutes) {
    return 'a los buscadores cada $minutes min';
  }

  @override
  String get gameRulesLocationShareLine3 => '';

  @override
  String get gameRulesLocationShareLine3Tag => '';

  @override
  String get gameRulesZoneRuleLine1 => 'No salgas de la zona de juego';

  @override
  String get gameRulesZoneRuleLine2 => '\n→ Si sales, tu pantalla se bloquea';

  @override
  String get gameRulesPingPrefix => '';

  @override
  String get gameRulesPingHighlight => 'Mantén presionado el mapa';

  @override
  String get gameRulesPingSuffix => ' para dejarle una marca a tu equipo';

  @override
  String get startRoleLabel => 'Tu papel';

  @override
  String get startTitlePolice =>
      '¡Encuentra a los ladrones\ny atrápalos a todos!';

  @override
  String get startTitlePoliceTag =>
      '¡Encuentra a los escondidos\ny atrápalos a todos!';

  @override
  String get startTitleRobber =>
      '¡Huye de los policías\ny aguanta hasta el final!';

  @override
  String get startTitleRobberAccentTag => 'y escóndete hasta el final!';

  @override
  String get startTitleRobberTag =>
      '¡Evita a los buscadores\ny escóndete hasta el final!';

  @override
  String get startTitlePoliceAccent => 'y atrápalos a todos!';

  @override
  String get startTitlePoliceAccentTag => 'y atrápalos a todos!';

  @override
  String get startTitleRobberAccent => 'y aguanta hasta el final!';

  @override
  String startRoleSentence(String role) {
    return 'En esta ronda eres $role';
  }

  @override
  String get startWaitCountdownLabel => 'Los policías salen en';

  @override
  String get startWaitCountdownLabelTag => 'Los buscadores salen en';

  @override
  String get startGameTimeLeftLabel => 'Tiempo restante';

  @override
  String get startWaitPoliceTitle => '¡Los ladrones están huyendo!';

  @override
  String get startWaitPoliceTitleTag => '¡Los escondidos se están ocultando!';

  @override
  String get startWaitRobberTitle => '¡Aléjate de los policías!';

  @override
  String get startWaitRobberTitleTag => '¡Aléjate de los buscadores!';

  @override
  String get startMissionPoliceLabel => 'Misión de los policías';

  @override
  String get startMissionPoliceLabelTag => 'Misión de los buscadores';

  @override
  String get startMissionRobberLabel => 'Misión de los ladrones';

  @override
  String get startMissionRobberLabelTag => 'Misión de los escondidos';

  @override
  String get startMissionPolice => 'Atrapa a todos los ladrones con el QR';

  @override
  String get startMissionPoliceTag => 'Atrapa a todos los escondidos con el QR';

  @override
  String get startMissionRobber =>
      'Huye y no dejes que te atrapen hasta el final';

  @override
  String get startExplainerTapHint => 'Toca la pantalla para ir al mapa';

  @override
  String get startGuideLabel => 'Guía del juego';

  @override
  String startRulesCounter(int current, int total) {
    return 'Guía del juego $current/$total';
  }

  @override
  String get startRuleQrArrest => 'Escanea el QR de un ladrón para atraparlo';

  @override
  String get startRuleQrArrestTag =>
      'Escanea el QR de un escondido para atraparlo';

  @override
  String get startRulePing =>
      'Mantén presionado el mapa para dejarle una marca a tu equipo';

  @override
  String startRuleRobberReveal(int minutes) {
    return 'Los policías ven dónde están los ladrones cada $minutes min';
  }

  @override
  String startRuleRobberRevealTag(int minutes) {
    return 'Los buscadores ven dónde están los escondidos cada $minutes min';
  }

  @override
  String get startRuleZoneLock => 'Si sales de la zona, tu pantalla se bloquea';

  @override
  String get startRuleQrCaught => 'Si un policía escanea tu QR, te atrapa';

  @override
  String get startRuleQrCaughtTag => 'Si un buscador escanea tu QR, te atrapa';

  @override
  String startRuleMyReveal(int minutes) {
    return 'Los policías ven tu ubicación cada $minutes min';
  }

  @override
  String startRuleMyRevealTag(int minutes) {
    return 'Los buscadores ven tu ubicación cada $minutes min';
  }

  @override
  String get startRuleJailbreak =>
      'Si te atrapan, vas a la cárcel. Sal de ella 3 segundos para escapar';

  @override
  String get startRuleWin =>
      'Los policías ganan si atrapan a todos; los ladrones, si aguantan hasta el final';

  @override
  String get startRuleWinTag =>
      'Los buscadores ganan si atrapan a todos; los escondidos, si aguantan hasta el final';

  @override
  String startRuleTeamReveal(int minutes) {
    return 'Los policías ven dónde están los ladrones cada $minutes min';
  }

  @override
  String startRuleTeamRevealTag(int minutes) {
    return 'Los buscadores ven dónde están los escondidos cada $minutes min';
  }

  @override
  String get startRuleZone =>
      'Quédate en la zona de juego. Si sales, tu pantalla se bloquea';

  @override
  String get startRuleJailbreakReplay =>
      'Los ladrones atrapados van a la cárcel y escapan tras 3 segundos fuera de ella';

  @override
  String get dispatchCountdownGo => '¡Vamos!';

  @override
  String get startRulesHint =>
      'Toca ⓘ arriba a la derecha para ver las reglas de nuevo';

  @override
  String get unitPerson => '';

  @override
  String get unitMinutes => ' min';

  @override
  String get gameSettingNoLocationShareWarning =>
      '¡No se mostrará la ubicación de los ladrones!';

  @override
  String get gameSettingNoLocationShareWarningTag =>
      '¡No se mostrará la ubicación de los escondidos!';

  @override
  String get gameSettingPoliceStartPrefix => 'Tras los ladrones,';

  @override
  String get gameSettingPoliceStartPrefixTag => 'Tras los escondidos,';

  @override
  String get gameSettingPoliceStartSuffix => 'después';

  @override
  String warnMaxReached(String max) {
    return 'El máximo es $max';
  }

  @override
  String warnRoundDurationRange(int min, int max) {
    return 'La partida debe durar entre $min y $max minutos';
  }

  @override
  String get warnShorterThanRoundDuration =>
      'Debe ser menor que la duración de la partida';

  @override
  String get warnPoliceWaitMin =>
      'Los policías deben esperar al menos 1 minuto';

  @override
  String get warnPoliceWaitMinTag =>
      'Los buscadores deben esperar al menos 1 minuto';

  @override
  String get dialogQuitCreationTitle => '¿Dejar de crear la sala?';

  @override
  String get dialogQuitCreationMessage =>
      'Se perderá la zona que estás dibujando';

  @override
  String get buttonKeepCreating => 'Seguir creando';

  @override
  String get buttonQuitCreation => 'Dejar';

  @override
  String get sectionTitleSettings => 'Ajustes';

  @override
  String get labelParticipantCount => 'Número de jugadores';

  @override
  String get fieldRoundTimeLimit => 'Duración de la partida';

  @override
  String get fieldLocationShareInterval => 'Ver a los ladrones cada';

  @override
  String get fieldLocationShareIntervalTag => 'Ver a los escondidos cada';

  @override
  String get fieldPoliceDispatchTime => 'Salida de los policías';

  @override
  String get fieldPoliceDispatchTimeTag => 'Salida de los buscadores';

  @override
  String teamSectionCurrentCount(int count) {
    return 'Jugadores: $count';
  }

  @override
  String get sectionTitleZone => 'Zona de juego';

  @override
  String get errorLogoutGeneric => 'Hubo un problema al cerrar sesión';

  @override
  String get errorAuthUserNotFound =>
      'No encontramos tus datos de acceso. Inténtalo de nuevo';

  @override
  String get errorAuthTokenIssueFailed =>
      'No pudimos verificar tu cuenta. Inténtalo de nuevo';

  @override
  String get errorAuthTokenValidationFailed =>
      'Tu sesión venció. Inicia sesión de nuevo';

  @override
  String get errorAuthInvalidCredential => 'Los datos de acceso no son válidos';

  @override
  String get errorAuthAccountDisabled => 'Esta cuenta está desactivada';

  @override
  String get errorAuthTooManyRequests =>
      'Demasiados intentos. Prueba de nuevo en un momento';

  @override
  String get errorAuthSignInMethodUnavailable =>
      'Esta forma de iniciar sesión no está disponible por ahora';

  @override
  String get errorAuthFirebaseConfig =>
      'Hubo un problema temporal. Inténtalo de nuevo en un momento';

  @override
  String get errorAuthFirebaseInternal =>
      'Hubo un problema temporal. Inténtalo de nuevo en un momento';

  @override
  String errorAuthProviderLoginFailed(String provider) {
    return 'No pudimos iniciar sesión con $provider. Inténtalo de nuevo';
  }

  @override
  String get errorAuthLoginFailed =>
      'No pudimos iniciar sesión. Inténtalo de nuevo';

  @override
  String get linkMarketingConsent => 'Recibir novedades y promociones';

  @override
  String get agreementPageAgreeButton => 'Aceptar y empezar';

  @override
  String get agreementPageTitle => 'Acepta los términos\npara usar el servicio';

  @override
  String get agreementPageRequiredNotice =>
      'Para usar el servicio debes aceptar todos los términos obligatorios';

  @override
  String get errorNetworkNotConnected => 'Aún no hay conexión a internet';

  @override
  String get errorRequiredAgreementsMissing =>
      'Acepta todos los términos obligatorios';

  @override
  String get messageAccountDeleted => 'Tu cuenta fue eliminada';

  @override
  String get dialogAge14ConfirmTitle => '¿Tienes 14 años o más?';

  @override
  String get dialogAge14ConfirmMessage =>
      'Debes tener 14 años o más para registrarte\nSolo lo usamos para comprobar tu edad';

  @override
  String get errorLoginGeneric => 'Hubo un problema al iniciar sesión';

  @override
  String get errorAppleLoginFailed =>
      'Hubo un problema al iniciar sesión con Apple';

  @override
  String get errorAgeRestrictionUnder14 =>
      'Los menores de 14 años no pueden usar el servicio';

  @override
  String get loginPageTagline => 'Persecución real con GPS en vivo';

  @override
  String get loginPageAgreementPrefix => 'Al iniciar sesión, aceptas:';

  @override
  String get linkPrivacyPolicy => 'Política de privacidad';

  @override
  String get linkTermsOfService => 'Términos del servicio';

  @override
  String get linkLocationTerms => 'Términos de ubicación';

  @override
  String get loginPageAgreementSuffix => '';

  @override
  String get messageNicknameSaved => 'Apodo guardado';

  @override
  String get nicknameSetupTitle => 'Elige tu apodo';

  @override
  String get nicknameSetupSubtitle =>
      'Lo usarás en toda la app\nPuede tener de 1 a 10 caracteres';

  @override
  String get fieldNicknameHint => 'Escribe tu apodo';

  @override
  String get buttonCheckNicknameDuplicate => 'Comprobar';

  @override
  String get errorNicknameTooShort => 'El apodo debe tener al menos 1 carácter';

  @override
  String get errorNicknameDuplicated =>
      'Este apodo ya está en uso. Prueba con otro';

  @override
  String get errorNicknameBannedWord =>
      'Este apodo contiene palabras no permitidas. Prueba con otro';

  @override
  String get nicknameAvailable => 'Este apodo está disponible';

  @override
  String get splashReturningToScene => 'Volviendo al terreno';

  @override
  String get dialogNetworkConnectionFailedTitle => 'Sin conexión a internet';

  @override
  String get dialogSplashOfflineMessage =>
      'Revisa tu conexión a internet\ny vuelve a intentarlo';

  @override
  String get splashPleaseWait => 'Espera un momento';

  @override
  String get splashCreditTag => 'by Innocare';

  @override
  String get splashOfflineTitle => 'Necesitas conexión a internet';

  @override
  String get splashOfflineMessage =>
      'Revisa la conexión\ny vuelve a intentarlo';

  @override
  String get errorUnknown => 'Hubo un problema desconocido';

  @override
  String get errorLogoutFailed => 'No pudimos cerrar sesión';

  @override
  String get agreementAllCheckboxLabel => 'Aceptar todo';

  @override
  String get agreementItemRequiredTag => '[Obligatorio]';

  @override
  String get agreementItemOptionalTag => '[Opcional]';

  @override
  String get gameOverBannerTitle => '¡Fin de la partida!';

  @override
  String get gameOverReasonAllArrested => '¡Atraparon a todos los ladrones!';

  @override
  String get gameOverReasonAllArrestedTag =>
      '¡Atraparon a todos los escondidos!';

  @override
  String get gameOverReasonTimeUp => '¡Se acabó el tiempo!';

  @override
  String get gameOverReasonPoliceForfeited =>
      '¡Todos los policías salieron de la partida!';

  @override
  String get gameOverReasonPoliceForfeitedTag =>
      '¡Todos los buscadores salieron de la partida!';

  @override
  String get gameOverReasonRobberForfeited =>
      '¡Todos los ladrones salieron de la partida!';

  @override
  String get gameOverReasonRobberForfeitedTag =>
      '¡Todos los escondidos salieron de la partida!';

  @override
  String get gameOverFallbackMessage => 'La partida terminó';

  @override
  String get gameTeamCop => 'Equipo de policías';

  @override
  String get gameTeamRobber => 'Equipo de ladrones';

  @override
  String get gameTeamSeeker => 'Equipo de buscadores';

  @override
  String get gameTeamHider => 'Equipo de escondidos';

  @override
  String get gameResultWin => 'Victoria';

  @override
  String get gameResultLose => 'Derrota';

  @override
  String messageGameOverWinner(Object winnerTeamLabel) {
    return '¡Ganó el $winnerTeamLabel!';
  }

  @override
  String get gameRoleCopLabel => 'Policía';

  @override
  String get gameRoleRobberLabel => 'Ladrón';

  @override
  String get gameRoleSeekerLabel => 'Buscador';

  @override
  String get gameRoleHiderLabel => 'Escondido';

  @override
  String get gameModeCopsAndRobbers => 'Policías y Ladrones';

  @override
  String get gameModeHideAndSeek => 'Escondidas';

  @override
  String get gameModeZombie => 'Zombis';

  @override
  String get gameTeamZombie => 'Equipo de zombis';

  @override
  String get gameTeamSurvivor => 'Equipo de sobrevivientes';

  @override
  String get gameRoleZombieLabel => 'Zombi';

  @override
  String get gameRoleSurvivorLabel => 'Sobreviviente';

  @override
  String get gameModeWanted => 'Se busca';

  @override
  String get gameRoleSheriffLabel => 'Alguacil';

  @override
  String get gameRoleWantedLabel => 'Fugitivo';

  @override
  String get errorCannotArrestDuringWait =>
      'No puedes atrapar ladrones mientras los policías esperan';

  @override
  String get errorCannotArrestDuringWaitTag =>
      'No puedes atrapar escondidos mientras los buscadores esperan';

  @override
  String get qrScannerWantedRobberTitle => 'Escanea el QR del ladrón';

  @override
  String get qrScannerWantedRobberTitleTag => 'Escanea el QR del escondido';

  @override
  String get errorExpiredQr => 'Este QR venció. Pide que lo actualicen';

  @override
  String get errorAlreadyArrested => 'Este ladrón ya fue atrapado';

  @override
  String get errorAlreadyArrestedTag => 'Este escondido ya fue atrapado';

  @override
  String get gameArrestOverlayTitle => '¡Te atraparon!';

  @override
  String get gameArrestOverlayMessage =>
      'Entra a la cárcel y luego sal para escapar automáticamente\nSi no funciona, usa el botón de abajo';

  @override
  String get gameArrestOverlayTitleTag => 'Te atraparon';

  @override
  String get gameArrestOverlayMessageTag =>
      'Puedes mirar hasta que termine la partida';

  @override
  String get gameArrestOverlayEscapeCompleteButton => 'Escapar';

  @override
  String get buttonEscape => 'Escapar';

  @override
  String get buttonNo => 'No';

  @override
  String get labelArrestCount => 'Capturas';

  @override
  String get labelArrestCountTag => 'Capturas';

  @override
  String get fieldRemainingRobbers => 'Ladrones restantes';

  @override
  String get fieldRemainingRobbersTag => 'Escondidos restantes';

  @override
  String get fieldGamePlaytime => 'Tiempo de juego';

  @override
  String get buttonGoHome => 'Ir al inicio';

  @override
  String get buttonPlayAgain => 'Jugar otra vez';

  @override
  String get messageSaveFailed => 'No pudimos guardar';

  @override
  String get dialogImageActionTitle => '¿Qué quieres hacer con la imagen?';

  @override
  String get buttonSaveImage => 'Guardar imagen';

  @override
  String get messageImageSaved => 'Imagen guardada';

  @override
  String get messageShareComplete => 'Compartido';

  @override
  String get labelNoRoute => 'No hay recorrido registrado';

  @override
  String get tabResultTeam => 'Todos';

  @override
  String get tabResultMine => 'Yo';

  @override
  String get labelNickname => 'Apodo';

  @override
  String get labelUnknownUser => 'Desconocido';

  @override
  String get labelMyArrestCount => 'Mis capturas';

  @override
  String get labelMyArrestCountTag => 'Mis capturas';

  @override
  String get labelTeamArrestShare => 'Aporte al equipo';

  @override
  String get labelTeamArrestShareTag => 'Aporte al equipo';

  @override
  String get labelMyArrestedCount => 'Veces atrapado';

  @override
  String get labelFinalStatus => 'Estado final';

  @override
  String get labelMvp => 'MVP';

  @override
  String get mvpRevealTease => '¡¿Quién es el MVP?!';

  @override
  String get labelPoliceTeamMvp => 'MVP de los policías';

  @override
  String get labelPoliceTeamMvpTag => 'MVP de los buscadores';

  @override
  String get labelRobberTeamMvp => 'MVP de los ladrones';

  @override
  String get labelRobberTeamMvpTag => 'MVP de los escondidos';

  @override
  String get mvpRevealTapToContinue =>
      'Toca la pantalla para ver el siguiente resultado';

  @override
  String get mvpRevealTitle => 'Resultados de la partida';

  @override
  String get mvpRevealPoliceSubtitle => 'Quien más destacó entre los policías';

  @override
  String get mvpRevealPoliceSubtitleTag =>
      'Quien más destacó entre los buscadores';

  @override
  String get mvpRevealRobberSubtitle => 'Quien más destacó entre los ladrones';

  @override
  String get mvpRevealRobberSubtitleTag =>
      'Quien más destacó entre los escondidos';

  @override
  String get statusAlive => 'Libre';

  @override
  String get statusJailed => 'En la cárcel';

  @override
  String get statusJailedTag => 'Atrapado';

  @override
  String gameLocationRevealCountdown(String formatted) {
    return 'Próxima ubicación de los ladrones: $formatted';
  }

  @override
  String gameLocationRevealCountdownTag(String formatted) {
    return 'Próxima ubicación de los escondidos: $formatted';
  }

  @override
  String get lockScreenRemainingTime => 'Tiempo';

  @override
  String lockScreenRemainingRobbers(int alive, int total) {
    return 'Ladrones $alive/$total';
  }

  @override
  String lockScreenRemainingRobbersTag(int alive, int total) {
    return 'Escondidos $alive/$total';
  }

  @override
  String lockScreenRevealAt(String time) {
    return 'Ubicaciones: $time';
  }

  @override
  String get lockScreenLocationReveal => 'Ubicación';

  @override
  String get lockScreenRobbersLabel => 'Ladrones';

  @override
  String get lockScreenHidersLabel => 'Escondidos';

  @override
  String get lockScreenSurvivorsLabel => 'Vivos';

  @override
  String get lockScreenShrink => 'Reducción';

  @override
  String lockScreenShrinkAt(String time) {
    return 'Reducción de zona: $time';
  }

  @override
  String get lockScreenGameOver => 'Fin de la partida';

  @override
  String get dialogArrestConfirmTitle => '¿Atrapaste a este jugador?';

  @override
  String get dialogArrestConfirmTitleTag => '¿Atrapaste a este jugador?';

  @override
  String get buttonYes => 'Sí';

  @override
  String get dialogEscapeAttemptMessage => '¿Quieres intentar escapar?';

  @override
  String get gameParticipantOverlayCurrent => 'Ahora';

  @override
  String gameParticipantOverlayCount(int count) {
    return '$count';
  }

  @override
  String get gameRobberStatusEscaping => 'en fuga';

  @override
  String gamePoliceStartCountdown(String formatted) {
    return 'Salen los policías: $formatted';
  }

  @override
  String gamePoliceStartCountdownTag(String formatted) {
    return 'Salen los buscadores: $formatted';
  }

  @override
  String get gameQrDisplayTitle => 'QR de «Se busca»';

  @override
  String get gameQrDisplayMessage => 'Muéstrale el QR al policía';

  @override
  String get gameQrDisplayMessageTag => 'Muéstrale el QR al buscador';

  @override
  String get buttonClose => 'Cerrar';

  @override
  String get dialogCameraPermissionTitle => 'Necesitamos permiso de cámara';

  @override
  String get dialogCameraPermissionMessage =>
      'Usamos la cámara para escanear los QR\nDa el permiso en los ajustes';

  @override
  String get errorCameraUnavailable => 'La cámara no está disponible';

  @override
  String get gameZoneExitBanner => 'Saliste de la zona de juego';

  @override
  String get messageMessageCopied => 'Mensaje copiado';

  @override
  String get messageUserBlocked => 'Bloqueaste a esta persona';

  @override
  String get fieldReportContentLabel => 'Detalles del reporte';

  @override
  String get fieldReportReasonHint =>
      'Cuéntanos el motivo con detalle\n(qué pasó o qué se dijo)';

  @override
  String get buttonReport => 'Reportar';

  @override
  String get messageReportSubmitted => 'Recibimos tu reporte';

  @override
  String get errorReportFailed => 'No pudimos enviar el reporte';

  @override
  String get buttonCopy => 'Copiar';

  @override
  String get buttonBlock => 'Bloquear';

  @override
  String get reportCategoryLabel => 'Tipo de reporte';

  @override
  String chatInputBarUnreadAll(String all) {
    return 'Todos $all';
  }

  @override
  String chatInputBarUnreadTeam(String team) {
    return 'Equipo $team';
  }

  @override
  String chatInputBarUnreadHint(String body) {
    return 'Sin leer [$body]';
  }

  @override
  String get chatInputBarConnecting => 'Conectando...';

  @override
  String get chatInputBarHint => 'Escribe un mensaje';

  @override
  String get chatMessageListEmpty => 'Empieza la conversación';

  @override
  String get gameChatTitle => 'Chat';

  @override
  String get gameChatTeamInputHint => 'Mensaje para tu equipo';

  @override
  String get gameChatAllInputHint => 'Mensaje para todos';

  @override
  String get gameChatBackToMap => 'Ver mapa';

  @override
  String get gameChatTeamHint => 'Solo tu equipo puede ver estos mensajes';

  @override
  String get gameChatAllHint =>
      'Los policías y los ladrones pueden ver estos mensajes';

  @override
  String get gameChatAllHintTag =>
      'Los buscadores y los escondidos pueden ver estos mensajes';

  @override
  String get buttonGoToLatestMessage => 'Ir al último mensaje';

  @override
  String get chatWeekdayMon => 'lun';

  @override
  String get chatWeekdayTue => 'mar';

  @override
  String get chatWeekdayWed => 'mié';

  @override
  String get chatWeekdayThu => 'jue';

  @override
  String get chatWeekdayFri => 'vie';

  @override
  String get chatWeekdaySat => 'sáb';

  @override
  String get chatWeekdaySun => 'dom';

  @override
  String chatDateSeparator(
    String year,
    String month,
    String day,
    String weekday,
  ) {
    return '$weekday $day/$month/$year';
  }

  @override
  String get chatScopeAllTitle => 'Chat general';

  @override
  String get chatScopeTeamTitle => 'Chat del equipo';

  @override
  String get gameChatPushUnavailable =>
      'Ahora no se puede abrir el chat de esta partida';

  @override
  String get communityPushUnavailableInGame =>
      'Ahora no se pueden abrir las notificaciones de la comunidad';

  @override
  String get chatPreviewTagNotice => 'Aviso';

  @override
  String get chatPreviewTagTeam => 'Equipo';

  @override
  String get chatPreviewTagAll => 'Todos';

  @override
  String get messageChangesSaved => 'Cambios guardados';

  @override
  String get errorTemporaryRetry =>
      'Hubo un problema temporal. Inténtalo de nuevo';

  @override
  String get pageAgreementSettingsTitle => 'Términos y políticas';

  @override
  String get errorAgreementLoadFailed =>
      'No pudimos cargar los términos aceptados';

  @override
  String get buttonRetry => 'Reintentar';

  @override
  String get buttonSaveChanges => 'Guardar cambios';

  @override
  String get errorLegalDocumentLoadFailed => 'No pudimos cargar el documento';

  @override
  String get pageSettingsTitle => 'Ajustes';

  @override
  String get settingsSectionAccount => 'Cuenta';

  @override
  String get settingsAccountChangeNickname => 'Cambiar apodo';

  @override
  String get settingsAccountMyScraps => 'Mis guardados';

  @override
  String get settingsSectionAppPreferences => 'Ajustes de la app';

  @override
  String get settingsAppGameNotification => 'Notificaciones de la partida';

  @override
  String get settingsAppGameNotificationDescription =>
      'Elige si recibes avisos de lo que pasa durante la partida';

  @override
  String get settingsAppCommunityNotification =>
      'Notificaciones de la comunidad';

  @override
  String get settingsAppCommunityNotificationDescription =>
      'Recibe avisos de comentarios, respuestas y chats. Aunque los apagues, seguirán en tu bandeja';

  @override
  String get settingsAppGeneralNotification => 'Notificaciones';

  @override
  String get settingsAppGeneralNotificationHighlight =>
      'Los avisos de la partida';

  @override
  String get settingsAppGeneralNotificationDetail =>
      ' y todas las demás notificaciones de la app';

  @override
  String get settingsAppLocationPermission => 'Permiso de ubicación';

  @override
  String get settingsAppLocationPermissionDescription =>
      'Puedes cambiarlo en los ajustes del teléfono';

  @override
  String get settingsSectionGuide => 'Ayuda';

  @override
  String get settingsGuideBugReport => 'Reportar un error';

  @override
  String get settingsGuideAgreements => 'Términos y políticas';

  @override
  String get settingsGuideOpenSourceLicenses => 'Licencias de código abierto';

  @override
  String get settingsSectionEtc => 'Otros';

  @override
  String get settingsEtcDeleteAccount => 'Eliminar cuenta';

  @override
  String get settingsAppVersionLabel => 'Versión de la app';

  @override
  String get settingsSnsPrompt => '¿Quieres enterarte de más novedades? 👀';

  @override
  String get errorGameNotificationToggleFailed =>
      'No pudimos cambiar las notificaciones de la partida';

  @override
  String get errorProfileIconUpdateFailed =>
      'No pudimos cambiar tu ícono de perfil';

  @override
  String get titleBugReport => 'Reportar un error';

  @override
  String get fieldBugReportLabel => 'Detalles del error';

  @override
  String get fieldBugReportHint =>
      '¿Qué problema tuviste?\nCuéntanos con detalle qué pasó (incluye la hora y el modelo de tu teléfono)';

  @override
  String get buttonSubmitReport => 'Enviar';

  @override
  String get messageBugReportSubmitted => 'Recibimos tu reporte de error';

  @override
  String get dialogLogoutTitle => 'Cerrar sesión';

  @override
  String get dialogLogoutMessage => '¿Quieres cerrar sesión?';

  @override
  String get snackbarLogoutFailed => 'No pudimos cerrar sesión';

  @override
  String get snackbarLogoutSuccess => 'Cerraste sesión';

  @override
  String get dialogDeleteAccountTitle => 'Eliminar cuenta';

  @override
  String get dialogDeleteAccountMessage =>
      'Si eliminas tu cuenta, se borrarán todos tus datos\ny no podrás recuperarlos\n\nPara continuar, escribe \"delete\"';

  @override
  String get fieldDeleteAccountHint => 'delete';

  @override
  String get buttonDeleteAccount => 'Eliminar';

  @override
  String get errorReportGeneric => 'Hubo un problema al enviar el reporte';

  @override
  String get reportCategoryBait => 'Engaños/Sustos/Spam';

  @override
  String get reportCategoryAbuse => 'Groserías/Insultos';

  @override
  String get reportCategoryImpersonation => 'Suplantación/Estafa';

  @override
  String get reportCategorySpam => 'Publicidad/Spam';

  @override
  String get reportCategoryExploit => 'Trampas/Abuso de errores';

  @override
  String get reportCategoryTeamSabotage => 'Sabotear/Arruinar la partida';

  @override
  String get reportCategoryOther => 'Otro (escríbelo)';

  @override
  String get errorNicknameCheckUnexpected =>
      'Hubo un problema al comprobar el apodo';

  @override
  String get errorNicknameUpdateUnexpected =>
      'Hubo un problema al cambiar el apodo';

  @override
  String get errorUserInfoFetch => 'Hubo un problema al cargar tu perfil';

  @override
  String get errorDeleteAccountUnexpected =>
      'Hubo un problema al eliminar la cuenta';

  @override
  String get errorAppleTokenRevokeFailed =>
      'No pudimos desvincular tu cuenta de Apple. Inténtalo de nuevo';

  @override
  String get errorAgreementFetchUnexpected =>
      'Hubo un problema al cargar los términos aceptados';

  @override
  String get errorAgreementSaveUnexpected =>
      'Hubo un problema al guardar los términos aceptados';

  @override
  String get errorGamePushFetchUnexpected =>
      'Hubo un problema al cargar tus ajustes de notificaciones del juego';

  @override
  String get errorGamePushUpdateUnexpected =>
      'Hubo un problema al cambiar tus ajustes de notificaciones del juego';

  @override
  String get errorCommunityPushFetchUnexpected =>
      'Hubo un problema al cargar tus ajustes de notificaciones de la comunidad';

  @override
  String get errorCommunityPushUpdateUnexpected =>
      'No pudimos cambiar las notificaciones de la comunidad';

  @override
  String get errorAuthTokenMissing =>
      'No pudimos verificar tu sesión. Inicia sesión de nuevo';

  @override
  String get errorServerUnreachable =>
      'No pudimos conectar con el servidor. Inténtalo de nuevo en un momento';

  @override
  String get errorAuthExpired => 'Tu sesión venció. Inicia sesión de nuevo';

  @override
  String get errorNoticesLoadGeneric => 'Hubo un problema al cargar los avisos';

  @override
  String get errorCommunityPostsLoadGeneric =>
      'Hubo un problema al cargar las publicaciones';

  @override
  String get errorCommunityPostsLoadFailed =>
      'No pudimos cargar las publicaciones';

  @override
  String get errorCommunityPostUpdateGeneric =>
      'Hubo un problema al editar la publicación';

  @override
  String get errorCommunityPostDeleteGeneric =>
      'Hubo un problema al eliminar la publicación';

  @override
  String get errorCommunityPostStatusGeneric =>
      'Hubo un problema al cambiar el estado';

  @override
  String get errorCommunityPostCreateGeneric => 'Hubo un problema al publicar';

  @override
  String get errorCommunityCommentsLoadGeneric =>
      'Hubo un problema al cargar los comentarios';

  @override
  String get errorCommunityCommentCreateGeneric =>
      'Hubo un problema al publicar tu comentario';

  @override
  String get errorCommunityCommentDeleteGeneric =>
      'Hubo un problema al eliminar el comentario';

  @override
  String get errorCommunityReactionGeneric =>
      'No pudimos completarlo. Inténtalo de nuevo en un momento';

  @override
  String get errorCommunityScrapsLoadGeneric =>
      'No pudimos cargar tus guardados. Inténtalo de nuevo en un momento';

  @override
  String get errorCommunityNotificationsLoadGeneric =>
      'No pudimos cargar las notificaciones. Inténtalo de nuevo en un momento';

  @override
  String get errorCommunityNotificationUnreadCountLoadGeneric =>
      'No pudimos cargar el número de notificaciones sin leer';

  @override
  String get errorCommunityNotificationReadGeneric =>
      'No pudimos marcar las notificaciones como leídas';

  @override
  String get errorCommunityPostNotificationUpdateGeneric =>
      'No pudimos cambiar las notificaciones de esta publicación';

  @override
  String get errorCommunityCommentNotificationUpdateGeneric =>
      'No pudimos cambiar las notificaciones de respuestas';

  @override
  String get errorCommunityAddressLoadGeneric =>
      'Hubo un problema al cargar la dirección';

  @override
  String get errorNoticeLoadFailed => 'No pudimos cargar los avisos';

  @override
  String get pageNoticesTitle => 'Avisos';

  @override
  String get pageNoticesEmpty => 'Aún no hay avisos';

  @override
  String get noticeCategoryAll => 'Todo';

  @override
  String get noticeCategoryNotice => 'Aviso';

  @override
  String get noticeCategoryMaintenance => 'Mantenimiento';

  @override
  String get noticeCategoryEvent => 'Evento';

  @override
  String get noticeCategoryUpdate => 'Novedades';

  @override
  String get noticeTranslationFallback =>
      'Estamos preparando la traducción. Por ahora verás el texto original';

  @override
  String get errorAreaLoadFailed => 'No pudimos cargar la zona de juego';

  @override
  String get pageNotFoundTitle => 'Página no encontrada';

  @override
  String get pageNotFoundMessage => 'Esta página no existe';

  @override
  String pageNotFoundPath(String path) {
    return 'Ruta: $path';
  }

  @override
  String get buttonLogout => 'Cerrar sesión';

  @override
  String get errorBugReportFailed =>
      'Hubo un problema al enviar el reporte de error';

  @override
  String gameEventStartTime(int minutes) {
    return 'La partida dura $minutes minutos';
  }

  @override
  String get gameEventStartReady =>
      'La partida está por comenzar. ¡Prepárense!';

  @override
  String get gameEventStartReportTip =>
      'Mantén presionado un mensaje del chat para reportar o bloquear a alguien';

  @override
  String get gameEventStartGo => '¡Comienza la partida! ¡Suerte!';

  @override
  String get gameEventPoliceMove => '¡Salen los policías! ¡Ladrones, a correr!';

  @override
  String get gameEventPoliceMoveTag =>
      '¡Salen los buscadores! ¡Escondidos, a ocultarse!';

  @override
  String get gameEventLocationReveal => '¡Ya se ve dónde están los ladrones!';

  @override
  String get gameEventLocationRevealTag =>
      '¡Ya se ve dónde están los escondidos!';

  @override
  String gameEventArrestNotice(String policeNickname, String robberNickname) {
    return '¡@icon_police [$policeNickname] atrapó a @icon_robber [$robberNickname]!';
  }

  @override
  String gameEventArrestNoticeTag(
    String policeNickname,
    String robberNickname,
  ) {
    return '¡@icon_police [$policeNickname] atrapó a @icon_robber [$robberNickname]!';
  }

  @override
  String get gameEventEscapeNotice =>
      '¡Un ladrón escapó de la cárcel! ¡Atrápenlo!';

  @override
  String gameEventPlayerLeftNotice(String nickname, String teamLabel) {
    return '[$nickname] ($teamLabel) salió de la partida';
  }

  @override
  String mapErrorLoadFailed(String mapName) {
    return 'No pudimos cargar $mapName';
  }

  @override
  String get errorGameJoinUnexpected =>
      'Hubo un problema al entrar a la partida';

  @override
  String get deeplinkAlreadyInRoom => 'Ya estás en una sala';

  @override
  String get errorPendingInviteLoad =>
      'No pudimos cargar el código de invitación pendiente';

  @override
  String get errorPendingInviteSave =>
      'No pudimos guardar el código de invitación';

  @override
  String get errorPendingInviteClear =>
      'No pudimos borrar el código de invitación';

  @override
  String shareInviteMessage(String inviteCode) {
    return '¡Te invitaron a una sala de Policías y Ladrones! Código: $inviteCode';
  }

  @override
  String shareInviteMessageTag(String inviteCode) {
    return '¡Te invitaron a una sala de Escondidas! Código: $inviteCode';
  }

  @override
  String get errorCodeMissingRequestPart => 'Falta una parte de la solicitud';

  @override
  String get errorCodeInvalidRequestBody =>
      'El formato de la solicitud no es válido';

  @override
  String get errorCodeInvalidQueryParameter =>
      'El formato de la consulta no es válido';

  @override
  String get errorCodeQueryParameterTypeMismatch =>
      'El tipo de dato de la consulta no es válido';

  @override
  String get errorCodeInvalidInputValue =>
      'Lo que escribiste no cumple los requisitos';

  @override
  String get errorCodeAddressNotFound =>
      'Aquí no hay dirección. Elige otro punto';

  @override
  String get errorCodeInvalidDestination => 'La ruta de conexión no es válida';

  @override
  String get errorCodeUnsupportedMediaType => 'Este formato no es compatible';

  @override
  String get errorCodeMethodNotAllowed => 'Esta solicitud no está permitida';

  @override
  String get errorCodeEndpointNotFound => 'No encontramos la ruta solicitada';

  @override
  String get errorCodeInvalidSocketSession =>
      'No encontramos tu sesión. Vuelve a conectarte';

  @override
  String get errorCodeUnauthorizedSubscription =>
      'No tienes permiso para el canal de este equipo';

  @override
  String get errorCodeInternalServerError =>
      'Hubo un problema temporal. Inténtalo más tarde';

  @override
  String get errorCodeLockTimeout =>
      'Demasiadas solicitudes a la vez. Inténtalo más tarde';

  @override
  String get errorCodeFirebaseInitError =>
      'Hubo un problema temporal. Inténtalo más tarde';

  @override
  String get errorCodeFirebaseConfigNotFound =>
      'Hubo un problema temporal. Inténtalo más tarde';

  @override
  String get errorCodeEncryptionFailed =>
      'Hubo un problema temporal. Inténtalo más tarde';

  @override
  String get errorCodeDecryptionFailed =>
      'Hubo un problema temporal. Inténtalo más tarde';

  @override
  String get errorCodeInvalidEncryptionKey =>
      'Hubo un problema temporal. Inténtalo más tarde';

  @override
  String get errorCodeSocialLoginFailed => 'No pudimos iniciar sesión';

  @override
  String get errorCodeAccessTokenExpired => 'Tu sesión venció';

  @override
  String get errorCodeRefreshTokenExpired =>
      'Tu sesión venció. Inicia sesión de nuevo';

  @override
  String get errorCodeInvalidToken =>
      'Los datos de acceso no son válidos. Inicia sesión de nuevo';

  @override
  String get errorCodeUnauthenticatedRequest => 'Inicia sesión para continuar';

  @override
  String get errorCodeExpiredFirebaseToken =>
      'Tu sesión venció. Inténtalo de nuevo';

  @override
  String get errorCodeInvalidFirebaseToken =>
      'No pudimos verificar tu cuenta. Inténtalo de nuevo';

  @override
  String get errorCodeUnsupportedSocialType =>
      'Esta forma de iniciar sesión no es compatible';

  @override
  String get errorCodeForbiddenAdminOnly =>
      'Se necesita permiso de administrador';

  @override
  String get errorCodeNicknameGenerationFailed =>
      'No pudimos completar el registro. Inténtalo más tarde';

  @override
  String get errorCodeFirebaseServerError =>
      'Hubo un problema temporal. Inténtalo más tarde';

  @override
  String get errorCodeUserNotFound => 'No encontramos a esta persona';

  @override
  String get errorCodeDuplicatedNickname =>
      'Este apodo ya está en uso. Prueba con otro';

  @override
  String get errorCodeCannotWithdraw =>
      'No puedes eliminar tu cuenta durante una partida';

  @override
  String get errorCodeRequiredTermsNotAgreed =>
      'Debes aceptar todos los términos obligatorios';

  @override
  String get errorCodeGameNotFound => 'Esta partida no existe';

  @override
  String get errorCodeGameNotInProgress => 'La partida no está en curso';

  @override
  String get errorCodeRadioNotAllowedInEventGame =>
      'La radio no está disponible en partidas de evento';

  @override
  String get errorCodeRadioDisabledInGame =>
      'La radio está apagada en esta sala';

  @override
  String get errorCodeOnlyPoliceCanUseRadio =>
      'Solo los policías pueden usar la radio';

  @override
  String get errorCodeOnlyPoliceCanUseRadioTag =>
      'Solo los buscadores pueden usar la radio';

  @override
  String get errorCodeRadioPoliceWaitingTime =>
      'Podrás usarla cuando salgan los policías';

  @override
  String get errorCodeRadioPoliceWaitingTimeTag =>
      'Podrás usarla cuando salgan los buscadores';

  @override
  String get errorCodeRadioServerBusy =>
      'La radio está ocupada en este momento\nTe conectaremos en cuanto se libere';

  @override
  String get errorCodeGameNotActive =>
      'Solo se puede ver en una partida en espera o en curso';

  @override
  String get errorCodeGameNotWaiting =>
      'Solo se pueden cambiar los ajustes antes de iniciar la partida';

  @override
  String get errorCodeInvalidLocationInterval =>
      'La ubicación debe mostrarse con un intervalo menor que la partida';

  @override
  String get errorCodeInvalidPoliceWaitTime =>
      'La espera de los policías debe ser menor que la partida';

  @override
  String get errorCodeInvalidPoliceWaitTimeTag =>
      'La espera de los buscadores debe ser menor que la partida';

  @override
  String get errorCodeInviteCodeGenerationFailed =>
      'No pudimos crear el código de invitación. Inténtalo más tarde';

  @override
  String get errorCodeInvalidJailRadius =>
      'El radio de la cárcel debe ser menor que el de la zona de juego';

  @override
  String get errorCodeJailOutsidePlayground =>
      'La cárcel debe estar completamente dentro de la zona de juego';

  @override
  String get errorCodeGameAreaNotFound => 'No encontramos la zona de juego';

  @override
  String get errorCodeAlreadyParticipating => 'Ya estás en esta partida';

  @override
  String get errorCodeGameAlreadyStarted =>
      'No puedes entrar a una partida que ya comenzó';

  @override
  String get errorCodeGameFull => 'La partida ya está llena';

  @override
  String get errorCodeInvalidInviteCode =>
      'El código de invitación no es válido';

  @override
  String get errorCodeParticipantNotFound =>
      'Esta persona no está en esta partida';

  @override
  String get errorCodeNotAParticipant => 'No participas en esta partida';

  @override
  String get errorCodeCannotLeaveDuringGame =>
      'No puedes salir de la sala después de iniciar la partida';

  @override
  String get errorCodeLobbyActionNotAllowed =>
      'No se puede cambiar la sala después de iniciar la partida';

  @override
  String get errorCodeNotHost => 'Solo el anfitrión puede hacerlo';

  @override
  String get errorCodeInvalidTeamComposition =>
      'Para comenzar, debe haber al menos un policía y un ladrón';

  @override
  String get errorCodeInvalidTeamCompositionTag =>
      'Para comenzar, debe haber al menos un buscador y un escondido';

  @override
  String get errorCodeNotRobberTeam =>
      'Solo los ladrones pueden enviar su ubicación';

  @override
  String get errorCodeNotRobberTeamTag =>
      'Solo los escondidos pueden enviar su ubicación';

  @override
  String get errorCodeParticipantGameMismatch =>
      'El policía y el ladrón están en partidas distintas';

  @override
  String get errorCodeParticipantGameMismatchTag =>
      'El buscador y el escondido están en partidas distintas';

  @override
  String get errorCodeOnlyPoliceCanArrest =>
      'Solo los policías pueden atrapar ladrones';

  @override
  String get errorCodeOnlyPoliceCanArrestTag =>
      'Solo los buscadores pueden atrapar escondidos';

  @override
  String get errorCodeOnlyRobberCanBeArrested =>
      'Solo se puede atrapar a los ladrones';

  @override
  String get errorCodeOnlyRobberCanBeArrestedTag =>
      'Solo se puede atrapar a los escondidos';

  @override
  String get errorCodeOnlyRobberCanEscape => 'Solo los ladrones pueden escapar';

  @override
  String get errorCodeAlreadyArrested => 'Este ladrón ya está en la cárcel';

  @override
  String get errorCodeAlreadyArrestedTag => 'Este escondido ya fue atrapado';

  @override
  String get errorCodeNotJailed => 'Solo puedes escapar si estás en la cárcel';

  @override
  String get errorCodeShrinkRequiresCircleArea =>
      'La reducción de zona solo funciona con zonas circulares';

  @override
  String get errorCodeInvalidShrinkFinalRadius =>
      'El radio de reducción no es válido. Revisa la zona de nuevo';

  @override
  String get errorCodeForceArrestNotAllowedInEventGame =>
      'No está disponible en partidas de evento';

  @override
  String get errorCodeEscapeNotAllowedInMode =>
      'En este modo no se puede escapar';

  @override
  String get errorCodeEventGameNotSupportedInMode =>
      'Este modo no se puede usar en partidas de evento';

  @override
  String get errorCodeJailAreaRequired => 'Este modo necesita una cárcel';

  @override
  String get errorCodeJailAreaNotAllowed => 'Este modo no tiene cárcel';

  @override
  String get errorCodeWithdrawalUserNotFound =>
      'Esta cuenta no está registrada';

  @override
  String get shrinkAutoOffSnackbar =>
      'La zona es más pequeña, así que apagamos la reducción';

  @override
  String get shrinkTitle => 'Reducción de zona';

  @override
  String get shrinkDescOff => 'La zona se reduce con el tiempo';

  @override
  String shrinkDescOn(String start, String end) {
    return 'De $start a $end';
  }

  @override
  String get shrinkLockTooSmall => 'La zona es demasiado pequeña';

  @override
  String get shrinkLockNotCircle => 'Solo zonas circulares';

  @override
  String get shrinkPinHint =>
      'La reducción no está disponible en zonas hechas con puntos';

  @override
  String get radioCardDesc => 'Mantén presionado el botón para hablar';

  @override
  String get radioBetaChip => 'Beta';

  @override
  String gameShrinkNotice(int stage) {
    return 'La zona se redujo ($stage/4)';
  }

  @override
  String gameRevealShrinkCountdown(String reveal, String shrink) {
    return 'Ubicación $reveal | Zona $shrink';
  }

  @override
  String get gameShrinkFinalNotice =>
      'Esta es la zona final. Ya no se reducirá más';

  @override
  String get pingOutsideShrunkZone =>
      'No puedes marcar fuera de la zona reducida';

  @override
  String zoneWarnStatus(int count, int max, String formatted) {
    return 'Advertencia $count/$max · otra en $formatted';
  }

  @override
  String gameEventForcedArrestNotice(String robberNickname) {
    return '¡Atraparon a [$robberNickname] por pasar demasiado tiempo fuera de la zona!';
  }

  @override
  String get errorCodePoliceWaitingTime =>
      'Los policías no pueden atrapar ladrones durante la espera';

  @override
  String get errorCodePoliceWaitingTimeTag =>
      'Los buscadores no pueden atrapar escondidos durante la espera';

  @override
  String get errorCodeCannotKickYourself => 'El anfitrión no puede expulsarse';

  @override
  String get errorCodeNoticeNotFound => 'No encontramos el aviso';

  @override
  String get errorCodeNoticeTranslationInvalid =>
      'Las traducciones del aviso no son válidas';

  @override
  String get errorCodeGameResultNotFound =>
      'No encontramos el resultado de la partida';

  @override
  String get errorCodeEtcReasonRequired => 'Si eliges Otro, escribe el motivo';

  @override
  String get errorCodeSelfReport => 'No puedes reportarte';

  @override
  String get errorCodeDuplicateReport =>
      'Ya reportaste a esta persona en esta partida';

  @override
  String get errorCodeReportNotFound => 'Este reporte no existe';

  @override
  String get errorCodeChatMessageNotFound => 'No encontramos este mensaje';

  @override
  String get errorCodeReportTargetNotFound =>
      'Esta persona no está en la partida';

  @override
  String get errorCodeInvalidMeetingDate => 'Elige una hora que no haya pasado';

  @override
  String get errorCodeCommentNotFound => 'Este comentario ya fue eliminado';

  @override
  String get errorCodeForbiddenNotCommentAuthor =>
      'Solo puedes eliminar tus propios comentarios';

  @override
  String get errorCodeReplyTargetGone =>
      'El comentario al que respondes ya no está. Actualiza e inténtalo de nuevo';

  @override
  String get errorCodeInvalidCommentDepth =>
      'No puedes responder a una respuesta';

  @override
  String get errorCodePostNotFound => 'Esta publicación fue eliminada';

  @override
  String get errorCodeForbiddenNotAuthor =>
      'Solo el anfitrión puede editar o eliminar esta publicación';

  @override
  String get errorCodeCountryNotSpecified =>
      'No reconocemos el país de este punto. Prueba desde otro lugar';

  @override
  String get errorCodeAddressLookupFailed =>
      'No pudimos buscar la dirección. Inténtalo más tarde';

  @override
  String get errorCodeRecruitmentClosed => 'Esta convocatoria ya está cerrada';

  @override
  String get errorCodeUnsupportedListScope => 'Este filtro no es compatible';

  @override
  String get errorCodeUnsupportedListSort => 'Este orden no es compatible';

  @override
  String get errorCodeAlreadyJoined => 'Ya estás en este chat';

  @override
  String get errorCodeAuthorCannotLeave =>
      'El anfitrión no puede salir de este chat';

  @override
  String get errorCodeChatRoomFull => 'Este chat está lleno';

  @override
  String get errorCodeJoinedChatRoomLimitExceeded =>
      'Estás en demasiados chats. Sal de uno e inténtalo de nuevo';

  @override
  String get errorCodeNotAChatMember => 'No formas parte de este chat';

  @override
  String get errorCodeForbiddenNotChatHost =>
      'Solo el anfitrión puede expulsar a alguien';

  @override
  String get errorCodeChatMemberNotFound => 'Esta persona ya salió del chat';

  @override
  String get errorCodeForbiddenNotChatPinHost =>
      'Solo el anfitrión puede publicar o editar el aviso';

  @override
  String get errorCodeChatPinNotFound => 'No hay ningún aviso que cambiar';

  @override
  String get errorCommunityChatNoticeLoadGeneric =>
      'No pudimos cargar el aviso. Inténtalo de nuevo en un momento';

  @override
  String get errorCommunityChatNoticeSaveGeneric =>
      'No pudimos guardar el aviso. Inténtalo de nuevo en un momento';

  @override
  String get errorCommunityChatNoticeDeleteGeneric =>
      'No pudimos eliminar el aviso. Inténtalo de nuevo en un momento';

  @override
  String get errorCodeConflictingCountryFilter =>
      'Estos filtros de país no se pueden combinar';

  @override
  String get errorCodeReactionAlreadyApplied => 'Ya está actualizado';

  @override
  String get pingFound => 'Visto';

  @override
  String get pingSuspect => 'Sospecha';

  @override
  String get pingCooldownNotice => 'Inténtalo de nuevo en un momento';

  @override
  String pingChatFoundRobber(String cell) {
    return '¡Vi a un ladrón en $cell!';
  }

  @override
  String pingChatFoundRobberTag(String cell) {
    return '¡Vi a un escondido en $cell!';
  }

  @override
  String pingChatSuspectRobber(String cell) {
    return 'Puede haber un ladrón en $cell';
  }

  @override
  String pingChatSuspectRobberTag(String cell) {
    return 'Puede haber un escondido en $cell';
  }

  @override
  String pingChatFoundCops(String cell) {
    return '¡Vi policías en $cell!';
  }

  @override
  String pingChatFoundCopsTag(String cell) {
    return '¡Vi a un buscador en $cell!';
  }

  @override
  String pingChatSuspectCops(String cell) {
    return 'Puede haber policías en $cell';
  }

  @override
  String pingChatSuspectCopsTag(String cell) {
    return 'Puede haber un buscador en $cell';
  }

  @override
  String get gameLeaveConfirmTitle => '¿Salir de la partida?';

  @override
  String get gameLeaveConfirmMessage => 'Vas a salir de la partida en curso';

  @override
  String get gameLeaveFailedMessage =>
      'No pudimos sacarte de la partida. Inténtalo de nuevo';

  @override
  String get gameEventArrestSuccessTitle => 'Staff atrapado';

  @override
  String gameEventArrestSuccessMessage(String nickname) {
    return 'Atrapaste a $nickname';
  }

  @override
  String get gameEventArrestSuccessConfirm => 'OK';

  @override
  String get errorEventArrestRequestFailed =>
      'No pudimos registrar la captura. Inténtalo de nuevo';

  @override
  String get errorEventArrestRequestFailedTag =>
      'No pudimos registrar la captura. Inténtalo de nuevo';

  @override
  String get gameEventResultTitle => 'Investigación cerrada';

  @override
  String get gameEventProgressTitle => 'Avance de capturas';

  @override
  String gameEventResultArrestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personas del staff atrapadas',
      one: '1 persona del staff atrapada',
    );
    return '$_temp0';
  }

  @override
  String get onboardingCommunityTitle => 'Encuentra con quién jugar';

  @override
  String get onboardingCommunityBody =>
      'Busca jugadores cerca de ti en la comunidad. Mira el lugar y la hora, y únete desde la app';

  @override
  String get buttonSkip => 'Omitir';

  @override
  String get settingsGuideAppIntro => 'Ver la introducción de nuevo';

  @override
  String get onboardingStartButton => 'Empezar';

  @override
  String get refreshLoadingLabel => 'Cargando';

  @override
  String get gameMenuOpen => 'Abrir menú';

  @override
  String get gameMenuClose => 'Cerrar menú';

  @override
  String get gameMenuGrid => 'Cuadrícula';

  @override
  String get gameMenuSatellite => 'Satélite';

  @override
  String get gameMenuParticipants => 'Jugadores';

  @override
  String get gameMenuArrest => 'Atrapar';

  @override
  String get gameMenuArrestTag => 'Atrapar';

  @override
  String get gameMenuMyQr => 'Mi QR';

  @override
  String get gameMenuEvidence => 'Pruebas';

  @override
  String get tutorialZoneTitle => 'Tu barrio es la zona de juego';

  @override
  String get tutorialZoneBody => 'Corre de verdad dentro de la zona';

  @override
  String get tutorialMapTitle => 'Este es el mapa de la partida';

  @override
  String get tutorialMapBodyClassic =>
      'Cada cierto tiempo se ve dónde están los ladrones';

  @override
  String get tutorialMapBodyTag =>
      'Cada cierto tiempo se ve dónde están los escondidos';

  @override
  String get tutorialChaseTitleClassic =>
      'Los policías persiguen, los ladrones huyen';

  @override
  String get tutorialChaseBodyClassic =>
      'Los policías buscan a los ladrones y los tocan de verdad';

  @override
  String get tutorialChaseTitleTag =>
      'Los buscadores atrapan, los escondidos se ocultan';

  @override
  String get tutorialChaseBodyTag =>
      'Un buscador atrapa a un escondido al escanear su QR';

  @override
  String get tutorialShowQrTitle => '¿Te tocaron? Muestra tu QR';

  @override
  String get tutorialShowQrTitleTag => 'Si llega un buscador, muestra tu QR';

  @override
  String get tutorialShowQrBody => 'Los ladrones tocan Mi QR en el menú';

  @override
  String get tutorialShowQrBodyTag => 'Los escondidos tocan Mi QR en el menú';

  @override
  String get tutorialScanTitle => 'Escanea el QR para atrapar';

  @override
  String get tutorialScanTitleTag => 'Escanea el QR para atrapar';

  @override
  String get tutorialScanBody =>
      'Un policía atrapa a un ladrón al escanear su QR';

  @override
  String get tutorialScanBodyTag =>
      'Un buscador atrapa a un escondido al escanear su QR';

  @override
  String get tutorialJailTitle => '¿Te atraparon? A la cárcel';

  @override
  String get tutorialJailBody => 'Los ladrones atrapados deben ir a la cárcel';

  @override
  String get tutorialRescueTitle => 'Alguien de tu equipo puede liberarte';

  @override
  String get tutorialRescueBody =>
      'Para escapar, otro ladrón tiene que tocarte';

  @override
  String get tutorialEscapeTitle => 'Sal de la cárcel para escapar';

  @override
  String get tutorialEscapeBody =>
      '¡Quédate 3 segundos fuera para escapar!\nSi no funciona, toca el botón Escapar';

  @override
  String get tutorialOutTitle => 'Si te atrapan, quedas fuera';

  @override
  String get tutorialOutBody =>
      'Sin cárcel. Los buscadores ganan si atrapan a todos';

  @override
  String get tutorialShrinkTitle => 'La zona de juego puede reducirse';

  @override
  String get tutorialShrinkBodyClassic =>
      'El anfitrión lo elige al crear la sala\nSi te quedas fuera, recibes un aviso y luego quedas atrapado';

  @override
  String get tutorialShrinkBodyTag =>
      'El anfitrión lo elige al crear la sala\nSi te quedas fuera, recibes un aviso y luego quedas eliminado';

  @override
  String get tutorialRadioTitle => 'Solo los policías usan la radio';

  @override
  String get tutorialRadioTitleTag => 'Solo los buscadores usan la radio';

  @override
  String get tutorialRadioBody =>
      'Mantén presionado el botón para hablar\nSolo puede hablar una persona a la vez';

  @override
  String get tutorialRadioSampleName => 'Mateo';

  @override
  String get tutorialGridTitle => 'Comparte puntos con la cuadrícula';

  @override
  String get tutorialGridBody =>
      'Activa Cuadrícula en el menú y mantén presionado el mapa\nEl nombre de la casilla también llega al chat del equipo';

  @override
  String get tutorialFinishTitle => '¿Empezamos?';

  @override
  String get tutorialCalloutTouch => '¡Te toqué!';

  @override
  String get tutorialCalloutArrest => '¡Atrapado!';

  @override
  String get tutorialCalloutArrestTag => '¡Atrapado!';

  @override
  String get tutorialDrawTitle => 'Los zombis se eligen al azar al iniciar';

  @override
  String get tutorialDrawBody => 'El anfitrión solo decide cuántos son';

  @override
  String get tutorialSightTitle =>
      'La visión cambia cuando\navanza la infección';

  @override
  String get tutorialSightBody =>
      'Al principio, los zombis ven lejos\nSi avanza la infección, los sobrevivientes ven lejos';

  @override
  String get tutorialWinTitle =>
      'Los sobrevivientes ganan\nsi queda al menos uno';

  @override
  String get tutorialWinBody => 'Los zombis ganan si infectan a todos';

  @override
  String get tutorialVisionTitle =>
      'Los rivales aparecen cuando entran en tu visión';

  @override
  String get tutorialVisionBody =>
      'Los rivales se muestran cada cierto tiempo\nTu equipo siempre se ve';

  @override
  String get tutorialChaseTitleZombie =>
      'Los zombis atrapan, los sobrevivientes huyen';

  @override
  String get tutorialChaseBodyZombie =>
      'Un zombi infecta a un sobreviviente al escanear su QR';

  @override
  String get tutorialShowQrTitleZombie => 'Si llega un zombi, muestra tu QR';

  @override
  String get tutorialShowQrBodyZombie =>
      'Los sobrevivientes tocan Mi QR en el menú';

  @override
  String get tutorialScanTitleZombie => 'Escanea el QR para infectar';

  @override
  String get tutorialScanBodyZombie =>
      'Un zombi infecta a un sobreviviente al escanear su QR';

  @override
  String get tutorialInfectTitle => '¿Te infectaron? Ahora eres zombi';

  @override
  String get tutorialInfectBody =>
      'No vas a la cárcel:\nsales enseguida a buscar a los demás sobrevivientes';

  @override
  String get tutorialShrinkBodyZombie =>
      'El anfitrión puede activarlo al crear la sala\nSi te quedas fuera mucho tiempo, recibes un aviso y luego te infectas';

  @override
  String get tutorialRadioTitleZombie => 'Solo los zombis usan la radio';

  @override
  String get tutorialCalloutArrestZombie => '¡Infectado!';

  @override
  String get onboardingRunTitle => 'Un juego para correr al aire libre';

  @override
  String get onboardingRunBody => 'Tu barrio se convierte en la zona de juego';

  @override
  String get onboardingPickTitle => 'Elige tu propia zona';

  @override
  String get onboardingPickBody =>
      'Al crear la sala, elige en el mapa dónde jugar';

  @override
  String get onboardingFriendsTitle => 'Invita a tus amigos con un código';

  @override
  String get onboardingFriendsBody =>
      'Comparte el código o el QR para que entren a tu sala';

  @override
  String get onboardingGuideTitle => 'La app dirige la partida';

  @override
  String get onboardingGuideBody =>
      'Te muestra el tiempo que queda y te avisa si sales de la zona';

  @override
  String get onboardingRecordTitle => 'Tu recorrido queda guardado';

  @override
  String get onboardingRecordBody => 'Al terminar, mira tu ruta y la distancia';

  @override
  String radioSpeaking(String nickname) {
    return '$nickname en la radio';
  }

  @override
  String get radioSpeakerFallback => 'Un policía';

  @override
  String get radioSpeakerFallbackTag => 'Un buscador';

  @override
  String get dialogMicPermissionTitle => 'Necesitamos permiso de micrófono';

  @override
  String get dialogMicPermissionMessage =>
      'Usamos el micrófono para hablar por la radio\nDa el permiso en los ajustes';

  @override
  String get radioConnected => 'Radio conectada';

  @override
  String get errorCodeInvalidStartChaserCount =>
      'Elige al menos 1 zombi inicial, pero menos que el número de jugadores';

  @override
  String get errorCodeTooManyStartChasers =>
      'Debe haber más jugadores que zombis iniciales';

  @override
  String get errorCodeTeamChangeNotAllowedInMode =>
      'En este modo, los equipos se eligen al azar al iniciar';

  @override
  String get errorCodeChatNotAllowedInMode => 'Este modo se juega sin chat';

  @override
  String get errorCodeInvalidPoliceWaitTimeZombie =>
      'La espera de los zombis debe ser menor que la partida';

  @override
  String get errorCodeInvalidTeamCompositionZombie =>
      'Se necesitan al menos 2 jugadores para comenzar';

  @override
  String get errorCodeInvalidTeamCompositionWanted =>
      'Se necesitan al menos 4 jugadores para comenzar';

  @override
  String get errorCodeParticipantGameMismatchZombie =>
      'El zombi y el sobreviviente están en partidas distintas';

  @override
  String get errorCodeOnlyPoliceCanArrestZombie =>
      'Solo los zombis pueden infectar sobrevivientes';

  @override
  String get errorCodeOnlyRobberCanBeArrestedZombie =>
      'Solo puedes escanear el QR de los sobrevivientes';

  @override
  String get errorCodePoliceWaitingTimeZombie =>
      'Los zombis pueden infectar cuando salgan';

  @override
  String get errorCodeOnlyPoliceCanUseRadioZombie =>
      'Solo los zombis pueden usar la radio';

  @override
  String get errorCodeRadioPoliceWaitingTimeZombie =>
      'Podrás usarla cuando salgan los zombis';

  @override
  String get modeCardZombieDescription => 'Si te atrapan, te unes a los zombis';

  @override
  String get modeCardWantedDescription => 'Todos persiguen a un solo fugitivo';

  @override
  String get modeCardWinLabel => 'Cómo se gana';

  @override
  String get modeCardCopsAndRobbersWin =>
      'Los ladrones ganan si queda al menos uno al final';

  @override
  String get modeCardHideAndSeekWin =>
      'Los escondidos ganan si queda al menos uno al final';

  @override
  String get modeCardZombieWin =>
      'Los sobrevivientes ganan si queda al menos uno al final';

  @override
  String get modeCardWantedWin => 'Gana quien junte más recompensa';

  @override
  String get fieldStartZombieCount => 'Zombis iniciales';

  @override
  String warnStartZombieRange(int max) {
    return 'Puede haber entre 1 y $max zombis iniciales';
  }

  @override
  String get fieldLocationShareIntervalZombie => 'Mostrar ubicaciones cada';

  @override
  String get fieldPoliceDispatchTimeZombie => 'Salida de los zombis';

  @override
  String gameSettingPoliceStartDelayZombie(int minutes) {
    return '$minutes min después';
  }

  @override
  String get gameSettingPoliceStartPrefixZombie => 'Tras los sobrevivientes,';

  @override
  String get gameSettingNoLocationShareWarningZombie =>
      '¡No se mostrarán las ubicaciones!';

  @override
  String get warnPoliceWaitMinZombie =>
      'Los zombis deben esperar al menos 1 minuto';

  @override
  String get lobbyZombieTitle => 'Zombis';

  @override
  String lobbyZombieRandomCount(int count) {
    return '$count al azar al iniciar';
  }

  @override
  String get lobbyZombieWhoLabel => '¿Quién será?';

  @override
  String get lobbyParticipantsTitle => 'Jugadores';

  @override
  String dialogStartGamePoliceCountZombie(int count) {
    return 'Zombis: $count';
  }

  @override
  String dialogStartGamePoliceCountWanted(int count) {
    return 'Alguaciles: $count';
  }

  @override
  String dialogStartGameRobberCountZombie(int count) {
    return 'Sobrevivientes: $count';
  }

  @override
  String dialogStartGameRobberCountWanted(int count) {
    return 'Fugitivo: $count';
  }

  @override
  String shareInviteMessageZombie(String inviteCode) {
    return '¡Te invitaron a una sala de Zombis! Código: $inviteCode';
  }

  @override
  String shareInviteMessageWanted(String inviteCode) {
    return '¡Te invitaron a una sala del modo Se busca! Código: $inviteCode';
  }

  @override
  String get gameRulesCopGoalPrefixZombie => 'Los zombis ganan si ';

  @override
  String get gameRulesCopGoalSuffixZombie =>
      'infectan a todos los sobrevivientes';

  @override
  String get gameRulesRobberGoalPrefixZombie =>
      '\nLos sobrevivientes ganan si ';

  @override
  String get gameRulesLocationShareLine1Zombie =>
      'La ubicación de ambos equipos se muestra ';

  @override
  String gameRulesLocationShareLine2Zombie(int minutes) {
    return 'cada $minutes min';
  }

  @override
  String get gameRulesLocationShareLine3Zombie =>
      ' y solo ves a los rivales cuando entran en tu campo de visión';

  @override
  String startRoleSentenceZombie(String role) {
    return 'En esta ronda eres $role';
  }

  @override
  String get startTitlePoliceZombie =>
      '¡Encuentra a los sobrevivientes\ne inféctalos a todos!';

  @override
  String get startTitlePoliceAccentZombie => 'e inféctalos a todos!';

  @override
  String get startTitleRobberZombie =>
      '¡Huye de los zombis\ny sobrevive hasta el final!';

  @override
  String get startTitleRobberAccentZombie => 'y sobrevive hasta el final!';

  @override
  String get startWaitCountdownLabelZombie => 'Los zombis salen en';

  @override
  String get startWaitPoliceTitleZombie => '¡Los sobrevivientes están huyendo!';

  @override
  String get startWaitRobberTitleZombie => '¡Aléjate de los zombis!';

  @override
  String get startMissionPoliceLabelZombie => 'Misión de los zombis';

  @override
  String get startMissionRobberLabelZombie => 'Misión de los sobrevivientes';

  @override
  String get startMissionPoliceZombie =>
      'Infecta a todos los sobrevivientes con el QR';

  @override
  String get startMissionRobberZombie =>
      'Huye de los zombis y sobrevive hasta el final';

  @override
  String get startRuleQrArrestZombie =>
      'Escanea el QR de un sobreviviente para infectarlo';

  @override
  String startRuleRobberRevealZombie(int minutes) {
    return 'Las ubicaciones se muestran cada $minutes min y los sobrevivientes aparecen cuando entran en tu visión';
  }

  @override
  String get startRuleQrCaughtZombie => 'Si un zombi escanea tu QR, te infecta';

  @override
  String startRuleMyRevealZombie(int minutes) {
    return 'Las ubicaciones se muestran cada $minutes min y los zombis aparecen cuando entran en tu visión';
  }

  @override
  String get startRuleWinZombie =>
      'Los zombis ganan si infectan a todos; los sobrevivientes, si al menos uno aguanta hasta el final';

  @override
  String startRuleTeamRevealZombie(int minutes) {
    return 'Las ubicaciones se muestran cada $minutes min y los rivales aparecen cuando entran en tu visión';
  }

  @override
  String gamePoliceStartCountdownZombie(String formatted) {
    return 'Salen los zombis: $formatted';
  }

  @override
  String gameEventArrestNoticeZombie(
    String policeNickname,
    String robberNickname,
  ) {
    return '¡@icon_police [$policeNickname] infectó a @icon_robber [$robberNickname]!';
  }

  @override
  String gameEventForcedArrestNoticeZombie(String robberNickname) {
    return '¡[$robberNickname] se infectó por pasar demasiado tiempo fuera de la zona!';
  }

  @override
  String get gameEventPoliceMoveZombie =>
      '¡Salen los zombis! ¡Sobrevivientes, a correr!';

  @override
  String lockScreenRemainingRobbersZombie(int count) {
    return 'Sobrevivientes $count';
  }

  @override
  String get fieldRemainingRobbersZombie => 'Sobrevivientes restantes';

  @override
  String get errorCannotArrestDuringWaitZombie =>
      'Los zombis pueden infectar cuando salgan';

  @override
  String get qrScannerWantedRobberTitleZombie =>
      'Escanea el QR del sobreviviente';

  @override
  String get dialogArrestConfirmTitleZombie => '¿Infectaste a este jugador?';

  @override
  String get gameMenuArrestZombie => 'Infectar';

  @override
  String get gameQrDisplayMessageZombie => 'Muéstrale tu QR al zombi';

  @override
  String get gameEventLocationRevealZombie => '¡Ya se ve dónde están todos!';

  @override
  String gameLocationRevealCountdownZombie(String formatted) {
    return 'Próxima ubicación: $formatted';
  }

  @override
  String get radioSpeakerFallbackZombie => 'Un zombi';

  @override
  String get gameOverReasonAllArrestedZombie =>
      '¡Infectaron a todos los sobrevivientes!';

  @override
  String get gameOverReasonPoliceForfeitedZombie =>
      '¡Todos los zombis salieron de la partida!';

  @override
  String get gameOverReasonRobberForfeitedZombie =>
      '¡El último sobreviviente salió de la partida!';

  @override
  String get labelArrestCountZombie => 'Infecciones';

  @override
  String get labelMyArrestCountZombie => 'Mis infecciones';

  @override
  String get labelTeamArrestShareZombie => 'Aporte al equipo';

  @override
  String get labelPoliceTeamMvpZombie => 'MVP de los zombis';

  @override
  String get labelRobberTeamMvpZombie => 'MVP de los sobrevivientes';

  @override
  String get mvpRevealPoliceSubtitleZombie =>
      'Quien más destacó entre los zombis';

  @override
  String get mvpRevealRobberSubtitleZombie =>
      'Quien más destacó entre los sobrevivientes';

  @override
  String get startAlarmTapeTopZombie => 'Hay alguien infectado';

  @override
  String get startAlarmTapeBottomZombie => 'Pónganse a salvo';

  @override
  String get radioPttLabel => 'Radio';

  @override
  String get wantedSettingRounds => 'Rondas';

  @override
  String wantedSettingRoundsValue(int count) {
    return '$count rondas';
  }

  @override
  String get wantedSettingRoundTime => 'Tiempo de búsqueda';

  @override
  String get wantedSettingHeadStart => 'Tiempo de ventaja';

  @override
  String get wantedSettingRevealInterval => 'Ubicación';

  @override
  String wantedDurationSeconds(int seconds) {
    return '$seconds s';
  }

  @override
  String wantedDurationMinutesSeconds(int minutes, int seconds) {
    return '$minutes min $seconds s';
  }

  @override
  String wantedSettingDecrease(String label) {
    return 'Disminuir: $label';
  }

  @override
  String wantedSettingIncrease(String label) {
    return 'Aumentar: $label';
  }

  @override
  String wantedSceneRound(int current, int total) {
    return 'Ronda $current de $total';
  }

  @override
  String get wantedSceneYou => 'Esta ronda el fugitivo eres tú';

  @override
  String wantedSceneOther(String name) {
    return 'El fugitivo de esta ronda es\n$name';
  }

  @override
  String wantedSceneCaught(String name) {
    return '$name atrapó al fugitivo';
  }

  @override
  String get wantedSceneSurvived => 'El fugitivo aguantó hasta el final';

  @override
  String get wantedSceneCarried => 'La recompensa pasa a esta ronda';

  @override
  String wantedSceneBounty(int amount) {
    return 'Recompensa: $amount';
  }

  @override
  String get wantedGraceBanner => 'Escanea el QR en 10 segundos para atraparlo';

  @override
  String get wantedResultRanking => 'Clasificación';

  @override
  String get wantedResultBounty => 'Recompensa';

  @override
  String get wantedResultRounds => 'Resultados por ronda';

  @override
  String wantedResultRank(int rank) {
    return '$rank.º';
  }

  @override
  String wantedResultRoundWanted(int round) {
    return 'Fugitivo de la ronda $round';
  }

  @override
  String get wantedResultNoWinner => 'Nadie se llevó la recompensa';

  @override
  String gameLocationRevealCountdownWanted(String formatted) {
    return 'Próxima ubicación del fugitivo: $formatted';
  }

  @override
  String gamePoliceStartCountdownWanted(String formatted) {
    return 'Salen los alguaciles: $formatted';
  }

  @override
  String get gameEventPoliceMoveWanted =>
      '¡Salen los alguaciles! ¡Fugitivo, a correr!';

  @override
  String get gameEventLocationRevealWanted =>
      '¡Ya se ve dónde está el fugitivo!';

  @override
  String get errorCannotArrestDuringWaitWanted =>
      'No puedes atrapar al fugitivo durante su ventaja';

  @override
  String get qrScannerWantedRobberTitleWanted => 'Escanea el QR del fugitivo';

  @override
  String get errorAlreadyArrestedWanted => 'Este fugitivo ya fue atrapado';

  @override
  String get gameQrDisplayMessageWanted => 'Muéstrale el QR al alguacil';

  @override
  String get startTitlePoliceWanted =>
      '¡Encuentra al fugitivo\ny atrápalo primero!';

  @override
  String get startTitlePoliceAccentWanted => 'y atrápalo primero!';

  @override
  String get startTitleRobberWanted =>
      '¡Huye de los alguaciles\ny aguanta hasta el final!';

  @override
  String get startTitleRobberAccentWanted => 'y aguanta hasta el final!';

  @override
  String get errorCodeRadioPoliceWaitingTimeWanted =>
      'Podrás usarla cuando salgan los alguaciles';

  @override
  String get errorCodeOnlyPoliceCanUseRadioWanted =>
      'Solo los alguaciles pueden usar la radio';

  @override
  String get radioSpeakerFallbackWanted => 'Un alguacil';

  @override
  String pingChatFoundRobberWanted(String cell) {
    return '¡Vi al fugitivo en $cell!';
  }

  @override
  String pingChatSuspectRobberWanted(String cell) {
    return 'Puede que el fugitivo esté en $cell';
  }

  @override
  String lockScreenRemainingRobbersWanted(int alive, int total) {
    return 'Fugitivos $alive/$total';
  }

  @override
  String get lockScreenRobbersLabelWanted => 'Fugitivo';

  @override
  String get errorCodeOnlyPoliceCanArrestWanted =>
      'Solo los alguaciles pueden atrapar';

  @override
  String get errorCodeOnlyRobberCanBeArrestedWanted =>
      'Solo se puede atrapar al fugitivo';

  @override
  String get errorCodeParticipantGameMismatchWanted =>
      'El alguacil y el fugitivo están en partidas distintas';

  @override
  String get wantedRulesRolesTitle => 'Dos roles';

  @override
  String get wantedRulesOne => '1 persona';

  @override
  String get wantedRulesEveryoneElse => 'Todos los demás';

  @override
  String get wantedRulesFugitiveSummary =>
      'Huye primero\nSi aguanta hasta el final\nse lleva la recompensa';

  @override
  String get wantedRulesSheriffSummary =>
      'Espera y sale\nSi escanea el QR primero\nse lleva la recompensa';

  @override
  String get wantedRulesFlowTitle => 'Así va una ronda';

  @override
  String get wantedRulesStep1Title => 'El fugitivo huye primero';

  @override
  String get wantedRulesStep1Body => 'Alguaciles, esperen donde están';

  @override
  String get wantedRulesStep2Title => 'Salen los alguaciles';

  @override
  String get wantedRulesStep2Body =>
      'Cada cierto tiempo\n*se revela la ubicación del fugitivo*';

  @override
  String get wantedRulesStep3Title => 'Toca y escanea el QR';

  @override
  String get wantedRulesStep3Body =>
      '*Quien escanea primero* se lleva la recompensa\nSi el fugitivo aguanta, se la queda\nSe puede escanear hasta 10 segundos después';

  @override
  String get wantedRulesStep4Title => 'La siguiente ronda empieza enseguida';

  @override
  String get wantedRulesStep4Body => 'Sin descansos';

  @override
  String get wantedRulesScoreSubtitle =>
      'Cada ronda vale lo mismo, salvo que se acumule una recompensa';

  @override
  String get wantedRulesBountyLabel => 'Recompensa';

  @override
  String get wantedRulesBountyValue => 'Igual en cada ronda';

  @override
  String get wantedRulesTieLabel => 'Si hay empate';

  @override
  String get wantedRulesTieValue => 'Primer puesto compartido';

  @override
  String get wantedRulesZoneLabel => 'Zona';

  @override
  String get wantedRulesZoneValue => 'Se reduce en las rondas finales';

  @override
  String get wantedRulesZoneNote => 'La zona no se reduce durante una ronda';

  @override
  String get wantedRulesPickTitle => 'Cómo se elige al fugitivo';

  @override
  String get wantedRulesPickSubtitle =>
      'El siguiente se elige según la ubicación al acabar la ronda';

  @override
  String get wantedRulesFirstLabel => 'Primer fugitivo';

  @override
  String get wantedRulesFirstValue => 'Al azar';

  @override
  String get wantedRulesNextLabel => 'Siguiente fugitivo';

  @override
  String get wantedRulesNextValue => 'La persona más aislada';

  @override
  String get wantedRulesSkipLabel => 'No se elige a';

  @override
  String get wantedRulesSkipValue => 'Exfugitivos y desconectados';

  @override
  String get wantedRulesPickNote =>
      'Si no queda nadie, se vuelve a elegir entre exfugitivos';

  @override
  String get wantedRulesContactTitle => 'Ubicación y contacto';

  @override
  String get wantedRulesContactSubtitle =>
      'En cada revelación, el fugitivo también ve a los alguaciles';

  @override
  String get wantedRulesOpponent => 'Ubicación rival';

  @override
  String get wantedRulesOnReveal => 'Solo al revelar';

  @override
  String get wantedRulesSheriffLocations => 'Entre alguaciles';

  @override
  String get wantedRulesAlways => 'Siempre';

  @override
  String get wantedRulesChat => 'Chat';

  @override
  String get wantedRulesNotAllowed => 'No';

  @override
  String get wantedRulesOff => 'No';

  @override
  String get wantedRulesOn => 'Sí';

  @override
  String get wantedRulesLeaveTitle => 'Si alguien sale o se desconecta';

  @override
  String get wantedRulesLeaveGame => 'Si sale de la partida';

  @override
  String get wantedRulesDisconnect => 'Si se desconecta';

  @override
  String get wantedRulesOutOfZone => 'Si sale de la zona';

  @override
  String get wantedRulesMissReveal => 'Si se pierde una revelación';

  @override
  String get wantedRulesLastRound => 'En la última ronda';

  @override
  String get wantedRulesFugitiveLeaveBody =>
      'Sale de la clasificación y su recompensa\nse suma al siguiente fugitivo';

  @override
  String get wantedRulesFugitiveDisconnectBody =>
      'Hasta 30 segundos por ronda no pasa nada\nSi se pasa o la ronda acaba sin conexión,\n*la recompensa se acumula* y sigue como alguacil';

  @override
  String get wantedRulesMissRevealBody =>
      'Se revela en cuanto vuelve a conectarse';

  @override
  String get wantedRulesLastRoundBody =>
      'La recompensa que se acumularía\nes para el alguacil más cercano';

  @override
  String get wantedRulesSheriffLeaveBody =>
      '*No puede volver* y sale de la clasificación';

  @override
  String get wantedRulesSheriffDisconnectBody =>
      'Sin penalización\nNo se le elige como fugitivo mientras tanto';

  @override
  String get wantedRulesEveryone => 'Todos';

  @override
  String get wantedRulesHostLeaveTitle => 'Si sale el anfitrión';

  @override
  String get wantedRulesHostLeaveBody => 'Otra persona pasa a ser anfitrión';

  @override
  String get wantedRulesTwoLeftTitle => 'Si solo quedan dos conectados';

  @override
  String get wantedRulesTwoLeftBody => 'La partida acaba tras esa ronda';

  @override
  String get wantedRulesHostTitle => 'Lo que elige el anfitrión';

  @override
  String get wantedRulesHostSubtitleDefault =>
      'En negrita, los valores iniciales';

  @override
  String get wantedRulesHostSubtitleRoom =>
      'En negrita, los valores de esta sala';

  @override
  String get wantedRulesRangePeople => 'De 4 a 50 jugadores';

  @override
  String get wantedRulesRangeRounds => 'De 4 al número de jugadores';

  @override
  String get wantedRulesRangeRoundTime => 'De 2 a 10 min, de 30 en 30 s';

  @override
  String get wantedRulesRangeHeadStart => 'De 30 s a la mitad del tiempo';

  @override
  String get wantedRulesRangeReveal => 'De 30 s a un tercio del tiempo';

  @override
  String get wantedRulesRadiusLabel => 'Radio de la zona';

  @override
  String get wantedRulesRangeRadius => 'De 100 m a 1 km';

  @override
  String get wantedRulesRangeShrink => 'Solo zonas circulares';

  @override
  String get wantedRulesNoteFirstHeadStart =>
      'En la primera ronda la ventaja es de al menos 1 minuto';

  @override
  String get wantedRulesNoteRounds =>
      'Con menos de 7 jugadores, las rondas iniciales son el número de jugadores';

  @override
  String get wantedRulesNoteTotal =>
      'El tiempo total no puede pasar de 60 minutos';

  @override
  String get wantedRulesConfirm => 'Entendido';

  @override
  String wantedRulesFugitiveZoneBody(String interval, String time) {
    return 'Hay un aviso cada $interval; al sumar $time en una ronda queda *atrapado*\nLa recompensa se acumula igual';
  }

  @override
  String get wantedSettingsTitle => 'Detalles';

  @override
  String get wantedSettingRecommended => 'Recomendado';

  @override
  String wantedSettingRecommendedValue(String value) {
    return 'Recomendado: $value';
  }

  @override
  String get wantedSettingParticipantsHint => 'De 4 a 50 jugadores';

  @override
  String get wantedSettingRoundsHint => 'Hasta el número de jugadores';

  @override
  String get wantedSettingRoundTimeHint => 'Si aguanta, gana el fugitivo';

  @override
  String get wantedSettingHeadStartHint => 'Mínimo 1 min en la primera ronda';

  @override
  String get wantedSettingRevealHint => 'Cada cuánto se ven';

  @override
  String get wantedSettingPickHint => 'Toca el número para elegir';

  @override
  String get wantedSettingTotal => 'Todo termina en';

  @override
  String wantedAboutMinutes(int minutes) {
    return 'Unos $minutes min';
  }

  @override
  String wantedTakesAboutMinutes(int minutes) {
    return 'Dura unos $minutes min';
  }

  @override
  String wantedEstimateTitle(int rounds) {
    return 'El ranking sale tras $rounds rondas';
  }

  @override
  String get wantedEstimateHint => 'Si atrapan rápido, termina antes';

  @override
  String get wantedBountyDesc => 'Todas las rondas tienen la misma recompensa';

  @override
  String get wantedBountyValue => 'Igual cada ronda';

  @override
  String wantedRevealEvery(String time) {
    return 'Cada $time';
  }

  @override
  String get wantedShrinkDesc => 'La zona se achica en las últimas rondas';

  @override
  String get wantedLobbyTitle => '¿Quién será el primer fugitivo?';

  @override
  String get wantedLobbySubtitle => '¡Un fugitivo y los demás, alguaciles!';

  @override
  String get lobbyHowToWinTitle => '¿Cómo se gana?';

  @override
  String get wantedLobbyHowToWin => 'Gana quien junte más recompensa';

  @override
  String get lobbyRulesLink => 'Ver las reglas';

  @override
  String get wantedStayPut => 'Espera donde estás';

  @override
  String get errorCodeInvalidWantedTimeUnit =>
      'Elige tiempos en pasos de 30 segundos';

  @override
  String get errorCodeInvalidWantedHeadStartTime =>
      'La ventaja puede ser como máximo la mitad del tiempo de búsqueda';

  @override
  String get errorCodeInvalidWantedRevealInterval =>
      'El intervalo de ubicación puede ser como máximo un tercio del tiempo de búsqueda';

  @override
  String get errorCodeWantedPlayTimeExceeded =>
      'La partida puede durar hasta 60 minutos. Reduce las rondas o los tiempos';

  @override
  String get errorCodeWantedMaxParticipantsTooSmall =>
      'El modo Se busca necesita un máximo de al menos 4 jugadores';

  @override
  String get errorCodeNotEnoughWantedParticipants =>
      'El modo Se busca necesita al menos 4 jugadores para empezar';

  @override
  String wantedResultCarriedTo(String name) {
    return '$name estaba más cerca y se llevó la recompensa';
  }
}
