// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Quotability';

  @override
  String get loadingSemanticLabel => 'Loading';

  @override
  String get retryButtonLabel => 'Try again';

  @override
  String get doneButtonLabel => 'Done';

  @override
  String get notFoundTitle => 'Page not found';

  @override
  String get notFoundMessage => 'The page you\'re looking for doesn\'t exist.';

  @override
  String get goHomeButtonLabel => 'Go to home';

  @override
  String get startupErrorMessage =>
      'The app couldn\'t start. Please close it and try again.';

  @override
  String get errorScreenMessage =>
      'Something went wrong on this screen. Go back and try again.';

  @override
  String get networkErrorNoConnection =>
      'You\'re offline. Check your connection and try again.';

  @override
  String get networkErrorTimeout =>
      'The request took too long. Please try again.';

  @override
  String get networkErrorUnauthorized =>
      'Your session has expired. Please sign in again.';

  @override
  String get networkErrorForbidden => 'You don\'t have permission to do that.';

  @override
  String get networkErrorNotFound =>
      'We couldn\'t find what you were looking for.';

  @override
  String get networkErrorRequestRejected =>
      'The request couldn\'t be completed.';

  @override
  String get networkErrorServer =>
      'Something went wrong on our side. Please try again later.';

  @override
  String get networkErrorBadResponse =>
      'We received an unexpected response. Please try again.';

  @override
  String get networkErrorCancelled => 'The request was cancelled.';

  @override
  String get networkErrorBadCertificate =>
      'A secure connection couldn\'t be established.';

  @override
  String get networkErrorUnexpected =>
      'Something went wrong. Please try again.';

  @override
  String get languageName => 'English';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsOpenTooltip => 'Open settings';

  @override
  String get settingsThemeSection => 'Theme';

  @override
  String get settingsThemeSystem => 'System default';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsLanguageSection => 'Language';

  @override
  String get settingsLanguageSystem => 'System default';

  @override
  String get settingsErrorStorage =>
      'Couldn\'t save your settings. Please try again.';

  @override
  String get settingsErrorCorruptedData =>
      'Your saved settings couldn\'t be read, so defaults are in use.';

  @override
  String get offlineDataSection => 'Offline data';

  @override
  String get offlineDataDescription =>
      'Saved copies let the app show your last data when you have no connection. Clearing them frees space; the next time you\'re offline, that data won\'t be available.';

  @override
  String get offlineDataClearButton => 'Clear offline data';

  @override
  String get offlineDataCleared => 'Offline data cleared.';

  @override
  String get offlineDataClearFailed =>
      'Couldn\'t clear all offline data. Please try again.';

  @override
  String get quotesAddButton => 'Add quote';

  @override
  String get quotesEmpty =>
      'Nothing saved yet. When someone says something worth keeping, tap Add quote.';

  @override
  String get quotesNoMatches => 'No quotes match your search.';

  @override
  String get quotesSearchLabel => 'Search quotes, people and places';

  @override
  String get quotesErrorStorage =>
      'Couldn\'t reach your saved quotes. Please try again.';

  @override
  String quoteWords(String words) {
    return '“$words”';
  }

  @override
  String quoteAttribution(String attribution) {
    return '— $attribution';
  }

  @override
  String quoteBySpeaker(String speaker) {
    return '$speaker said';
  }

  @override
  String quoteBySpeakerVerb(String speaker, String verb) {
    return '$speaker $verb';
  }

  @override
  String quoteBySpeakerTo(String speaker, String saidTo) {
    return '$speaker said to $saidTo';
  }

  @override
  String quoteBySpeakerVerbTo(String speaker, String verb, String saidTo) {
    return '$speaker $verb to $saidTo';
  }

  @override
  String quoteTo(String saidTo) {
    return 'Said to $saidTo';
  }

  @override
  String quoteVerbTo(String verb, String saidTo) {
    return '$verb to $saidTo';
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
  String get quotePrivateLabel => 'Private';

  @override
  String get quoteFavoriteButton => 'Add to favorites';

  @override
  String get quoteUnfavoriteButton => 'Remove from favorites';

  @override
  String get quoteDeleteButton => 'Delete quote';

  @override
  String get quoteDeleteTitle => 'Delete this quote?';

  @override
  String get quoteDeleteMessage =>
      'It\'s deleted for good. There\'s no way to get it back.';

  @override
  String get quoteDeleteConfirm => 'Delete';

  @override
  String get quoteDeleteCancel => 'Keep it';

  @override
  String get addQuoteTitle => 'New quote';

  @override
  String get addQuoteSaveButton => 'Save';

  @override
  String get addQuoteWordsLabel => 'What was said';

  @override
  String get addQuoteRemoveLineButton => 'Remove this line';

  @override
  String get addQuoteSpeakerLabel => 'Who said it';

  @override
  String get addQuoteVerbLabel => 'How it was said';

  @override
  String get addQuoteSaidToLabel => 'Said to';

  @override
  String get addQuoteAddLineButton => 'Their reply';

  @override
  String get addQuoteSaidOnPickerTitle => 'Day it was said';

  @override
  String get addQuotePlaceLabel => 'Where';

  @override
  String get addQuoteSituationLabel => 'When';

  @override
  String get addQuoteSituationHint => 'when the oven caught fire';

  @override
  String get addQuotePrivateLabel => 'Private';

  @override
  String quotePrivateBy(String speaker) {
    return 'Private · $speaker';
  }

  @override
  String get quoteShowPrivateButton => 'Show';

  @override
  String get addQuoteCancelButton => 'Cancel';

  @override
  String get addQuoteDiscardTitle => 'Discard this quote?';

  @override
  String get addQuoteDiscardMessage => 'What you typed won\'t be saved.';

  @override
  String get addQuoteDiscardConfirm => 'Discard';

  @override
  String get addQuoteKeepEditing => 'Keep editing';

  @override
  String get addQuoteNewNameChip => 'Name';

  @override
  String get addQuoteSaidToChip => 'To whom';

  @override
  String get addQuoteWhereChip => 'Where';

  @override
  String get addQuoteWhenChip => 'When';

  @override
  String get addQuoteToday => 'Today';

  @override
  String addQuoteDay(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return '$dateString';
  }

  @override
  String get addQuoteSwipeHint => 'Swipe up to save · Return for a reply';

  @override
  String get addQuoteVerbSaid => 'said';

  @override
  String get addQuoteVerbYelled => 'yelled';

  @override
  String get addQuoteVerbWhispered => 'whispered';

  @override
  String get addQuoteVerbSang => 'sang';

  @override
  String get addQuoteVerbAsked => 'asked';
}
