// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Quotability';

  @override
  String get loadingSemanticLabel => 'Cargando';

  @override
  String get retryButtonLabel => 'Reintentar';

  @override
  String get doneButtonLabel => 'Listo';

  @override
  String get notFoundTitle => 'Página no encontrada';

  @override
  String get notFoundMessage => 'La página que buscas no existe.';

  @override
  String get goHomeButtonLabel => 'Ir al inicio';

  @override
  String get startupErrorMessage =>
      'La aplicación no pudo iniciarse. Ciérrala e inténtalo de nuevo.';

  @override
  String get errorScreenMessage =>
      'Algo salió mal en esta pantalla. Vuelve atrás e inténtalo de nuevo.';

  @override
  String get networkErrorNoConnection =>
      'Sin conexión. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get networkErrorTimeout =>
      'La solicitud tardó demasiado. Inténtalo de nuevo.';

  @override
  String get networkErrorUnauthorized =>
      'Tu sesión ha caducado. Vuelve a iniciar sesión.';

  @override
  String get networkErrorForbidden => 'No tienes permiso para hacer eso.';

  @override
  String get networkErrorNotFound => 'No encontramos lo que buscabas.';

  @override
  String get networkErrorRequestRejected =>
      'No se pudo completar la solicitud.';

  @override
  String get networkErrorServer =>
      'Algo salió mal en nuestro servidor. Inténtalo más tarde.';

  @override
  String get networkErrorBadResponse =>
      'Recibimos una respuesta inesperada. Inténtalo de nuevo.';

  @override
  String get networkErrorCancelled => 'La solicitud se canceló.';

  @override
  String get networkErrorBadCertificate =>
      'No se pudo establecer una conexión segura.';

  @override
  String get networkErrorUnexpected => 'Algo salió mal. Inténtalo de nuevo.';

  @override
  String get languageName => 'Español';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsOpenTooltip => 'Abrir ajustes';

  @override
  String get settingsThemeSection => 'Tema';

  @override
  String get settingsThemeSystem => 'Predeterminado del sistema';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeDark => 'Oscuro';

  @override
  String get settingsLanguageSection => 'Idioma';

  @override
  String get settingsLanguageSystem => 'Predeterminado del sistema';

  @override
  String get settingsErrorStorage =>
      'No se pudieron guardar tus ajustes. Inténtalo de nuevo.';

  @override
  String get settingsErrorCorruptedData =>
      'No se pudieron leer tus ajustes guardados; se usan los predeterminados.';

  @override
  String get offlineDataSection => 'Datos sin conexión';

  @override
  String get offlineDataDescription =>
      'Las copias guardadas permiten mostrar tus últimos datos cuando no tienes conexión. Borrarlas libera espacio; la próxima vez que estés sin conexión esos datos no estarán disponibles.';

  @override
  String get offlineDataClearButton => 'Borrar datos sin conexión';

  @override
  String get offlineDataCleared => 'Datos sin conexión borrados.';

  @override
  String get offlineDataClearFailed =>
      'No se pudieron borrar todos los datos sin conexión. Inténtalo de nuevo.';

  @override
  String get quotesAddButton => 'Añadir cita';

  @override
  String get quotesEmpty =>
      'Todavía no hay nada. Cuando alguien diga algo que valga la pena guardar, toca Añadir cita.';

  @override
  String get quotesNoMatches => 'Ninguna cita coincide con tu búsqueda.';

  @override
  String get quotesSearchLabel => 'Busca citas, personas y lugares';

  @override
  String get quotesErrorStorage =>
      'No se pudieron leer tus citas guardadas. Inténtalo de nuevo.';

  @override
  String quoteWords(String words) {
    return '«$words»';
  }

  @override
  String quoteAttribution(String attribution) {
    return '— $attribution';
  }

  @override
  String quoteBySpeaker(String speaker) {
    return 'dijo $speaker';
  }

  @override
  String quoteBySpeakerVerb(String speaker, String verb) {
    return '$speaker $verb';
  }

  @override
  String quoteBySpeakerTo(String speaker, String saidTo) {
    return '$speaker le dijo a $saidTo';
  }

  @override
  String quoteBySpeakerVerbTo(String speaker, String verb, String saidTo) {
    return '$speaker $verb a $saidTo';
  }

  @override
  String quoteTo(String saidTo) {
    return 'Dicho a $saidTo';
  }

  @override
  String quoteVerbTo(String verb, String saidTo) {
    return '$verb a $saidTo';
  }

  @override
  String quoteSaidOn(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return '$dateString';
  }

  @override
  String quoteDetails(String details) {
    return '$details';
  }

  @override
  String get quoteDetailsSeparator => ' · ';

  @override
  String get quotePrivateLabel => 'Privada';

  @override
  String get quoteFavoriteButton => 'Añadir a favoritas';

  @override
  String get quoteUnfavoriteButton => 'Quitar de favoritas';

  @override
  String get quoteDeleteButton => 'Eliminar cita';

  @override
  String get quoteDeleteTitle => '¿Eliminar esta cita?';

  @override
  String get quoteDeleteMessage =>
      'Se elimina para siempre. No hay forma de recuperarla.';

  @override
  String get quoteDeleteConfirm => 'Eliminar';

  @override
  String get quoteDeleteCancel => 'Conservarla';

  @override
  String get addQuoteTitle => 'Nueva cita';

  @override
  String get addQuoteSaveButton => 'Guardar';

  @override
  String get addQuoteWordsLabel => 'Lo que se dijo';

  @override
  String get addQuoteRemoveLineButton => 'Quitar esta línea';

  @override
  String get addQuoteSpeakerLabel => 'Quién lo dijo';

  @override
  String get addQuoteVerbLabel => 'Cómo se dijo';

  @override
  String get addQuoteSaidToLabel => 'A quién';

  @override
  String get addQuoteAddLineButton => 'Su respuesta';

  @override
  String get addQuoteSaidOnPickerTitle => 'Día en que se dijo';

  @override
  String get addQuotePlaceLabel => 'Dónde';

  @override
  String get addQuoteSituationLabel => 'Cuándo';

  @override
  String get addQuoteSituationHint => 'cuando se prendió fuego el horno';

  @override
  String get addQuotePrivateLabel => 'Privada';

  @override
  String quotePrivateBy(String speaker) {
    return 'Privada · $speaker';
  }

  @override
  String get quoteShowPrivateButton => 'Mostrar';

  @override
  String get addQuoteCancelButton => 'Cancelar';

  @override
  String get addQuoteDiscardTitle => '¿Descartar esta cita?';

  @override
  String get addQuoteDiscardMessage => 'Lo que escribiste no se guardará.';

  @override
  String get addQuoteDiscardConfirm => 'Descartar';

  @override
  String get addQuoteKeepEditing => 'Seguir editando';

  @override
  String get addQuoteNewNameChip => 'Nombre';

  @override
  String get addQuoteSaidToChip => 'A quién';

  @override
  String get addQuoteWhereChip => 'Dónde';

  @override
  String get addQuoteWhenChip => 'Cuándo';

  @override
  String get addQuoteToday => 'Hoy';

  @override
  String addQuoteDay(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return '$dateString';
  }

  @override
  String get addQuoteSwipeHint =>
      'Desliza hacia arriba para guardar · Intro para una respuesta';

  @override
  String get addQuoteVerbSaid => 'dijo';

  @override
  String get addQuoteVerbYelled => 'gritó';

  @override
  String get addQuoteVerbWhispered => 'susurró';

  @override
  String get addQuoteVerbSang => 'cantó';

  @override
  String get addQuoteVerbAsked => 'preguntó';

  @override
  String get peopleOpenTooltip => 'Personas';

  @override
  String get peopleTitle => 'Personas';

  @override
  String get peopleEmpty =>
      'Nadie todavía. Los nombres que añadas a las citas aparecerán aquí, listos para guardarlos como personas.';

  @override
  String get peopleSavedSection => 'Guardadas';

  @override
  String get peopleUnsavedSection => 'Sin guardar';

  @override
  String get peopleUnsavedHint =>
      'Guarda un nombre para darle un color y una página. Todas las citas con ese nombre se unen a esa persona.';

  @override
  String get peopleSaveAsPersonButton => 'Guardar';

  @override
  String get peopleErrorStorage =>
      'No se pudieron leer tus personas guardadas. Inténtalo de nuevo.';

  @override
  String personName(String name) {
    return '$name';
  }

  @override
  String personLineCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count líneas',
      one: '1 línea',
      zero: 'Sin líneas todavía',
    );
    return '$_temp0';
  }

  @override
  String personAlsoCalled(String names) {
    return 'También llamada $names';
  }

  @override
  String get personGone => 'Esta persona ya no está guardada.';

  @override
  String get personRenameButton => 'Cambiar nombre';

  @override
  String get personRenameTitle => 'Cambiar nombre';

  @override
  String get personNameLabel => 'Nombre';

  @override
  String get personSaveButton => 'Guardar';

  @override
  String get personCancel => 'Cancelar';

  @override
  String get personColorButton => 'Cambiar color';

  @override
  String get personColorTitle => 'Color';

  @override
  String get personMergeButton => 'Unir con alguien';

  @override
  String get personMergePickTitle => '¿Quién es la misma persona?';

  @override
  String get personMaybeSame => 'Podría ser la misma';

  @override
  String personMergeTitle(String other, String person) {
    return '¿Unir a $other con $person?';
  }

  @override
  String personMergeMessage(String person) {
    return 'Todas sus citas pasan a ser de $person. No se puede deshacer.';
  }

  @override
  String get personMergeConfirm => 'Unir';

  @override
  String get personDeleteButton => 'Eliminar persona';

  @override
  String personDeleteTitle(String person) {
    return '¿Eliminar a $person?';
  }

  @override
  String get personDeleteMessage =>
      'Sus citas se quedan, con el nombre tal como se escribió.';

  @override
  String get personDeleteConfirm => 'Eliminar';

  @override
  String get colorTomato => 'Tomate';

  @override
  String get colorCobalt => 'Cobalto';

  @override
  String get colorPink => 'Rosa';

  @override
  String get colorLime => 'Lima';

  @override
  String get colorSun => 'Sol';

  @override
  String get colorTeal => 'Verde azulado';

  @override
  String get colorPlum => 'Ciruela';

  @override
  String get colorOrange => 'Naranja';

  @override
  String get colorSky => 'Cielo';

  @override
  String get colorForest => 'Bosque';

  @override
  String deckSearchButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Buscar en $count citas',
      one: 'Buscar en 1 cita',
      zero: 'Busca en tus citas',
    );
    return '$_temp0';
  }

  @override
  String deckYearsAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hoy hace $count años',
      one: 'Hoy hace un año',
    );
    return '$_temp0';
  }

  @override
  String get deckEmpty => 'Hoy alguien va a decir algo bueno.';

  @override
  String get deckHint =>
      'Tira hacia abajo para barajar · desliza para la siguiente';

  @override
  String get deckNextAction => 'Siguiente cita';

  @override
  String get deckShuffleAction => 'Barajar';

  @override
  String get deckErrorStorage =>
      'No se pudo acceder a tus citas. Inténtalo de nuevo.';

  @override
  String get quoteGone => 'Esta cita ya no está guardada.';

  @override
  String get editQuoteTitle => 'Editar cita';

  @override
  String get addQuoteTagChip => 'Etiqueta';

  @override
  String get addQuoteTagLabel => 'Añade una etiqueta';

  @override
  String addQuoteRemoveTagButton(String tag) {
    return 'Quitar #$tag';
  }

  @override
  String quoteTag(String tag) {
    return '#$tag';
  }

  @override
  String get quoteEditButton => 'Editar cita';
}
