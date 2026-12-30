import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
  ];

  /// Application name shown in the OS task switcher and browser tab.
  ///
  /// In en, this message translates to:
  /// **'Quotability'**
  String get appTitle;

  /// Screen reader label for loading indicators.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loadingSemanticLabel;

  /// Button that retries a failed action.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retryButtonLabel;

  /// Button that takes over what was picked and closes the sheet, e.g. of a date.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get doneButtonLabel;

  /// Title shown for an unknown route or deep link.
  ///
  /// In en, this message translates to:
  /// **'Page not found'**
  String get notFoundTitle;

  /// Body text shown for an unknown route or deep link.
  ///
  /// In en, this message translates to:
  /// **'The page you\'re looking for doesn\'t exist.'**
  String get notFoundMessage;

  /// Button that navigates back to the home screen.
  ///
  /// In en, this message translates to:
  /// **'Go to home'**
  String get goHomeButtonLabel;

  /// Shown when app initialisation fails before the main UI can load.
  ///
  /// In en, this message translates to:
  /// **'The app couldn\'t start. Please close it and try again.'**
  String get startupErrorMessage;

  /// Shown in place of a part of the UI that failed to build (release builds replace the red error screen with it).
  ///
  /// In en, this message translates to:
  /// **'Something went wrong on this screen. Go back and try again.'**
  String get errorScreenMessage;

  /// Shown when the device has no network connection.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline. Check your connection and try again.'**
  String get networkErrorNoConnection;

  /// Shown when a network request times out.
  ///
  /// In en, this message translates to:
  /// **'The request took too long. Please try again.'**
  String get networkErrorTimeout;

  /// Shown on HTTP 401.
  ///
  /// In en, this message translates to:
  /// **'Your session has expired. Please sign in again.'**
  String get networkErrorUnauthorized;

  /// Shown on HTTP 403.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have permission to do that.'**
  String get networkErrorForbidden;

  /// Shown on HTTP 404.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find what you were looking for.'**
  String get networkErrorNotFound;

  /// Shown on other HTTP 4xx responses.
  ///
  /// In en, this message translates to:
  /// **'The request couldn\'t be completed.'**
  String get networkErrorRequestRejected;

  /// Shown on HTTP 5xx responses.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong on our side. Please try again later.'**
  String get networkErrorServer;

  /// Shown when a response cannot be parsed.
  ///
  /// In en, this message translates to:
  /// **'We received an unexpected response. Please try again.'**
  String get networkErrorBadResponse;

  /// Shown when the app cancels a request.
  ///
  /// In en, this message translates to:
  /// **'The request was cancelled.'**
  String get networkErrorCancelled;

  /// Shown when TLS certificate validation fails.
  ///
  /// In en, this message translates to:
  /// **'A secure connection couldn\'t be established.'**
  String get networkErrorBadCertificate;

  /// Shown for any other network error.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get networkErrorUnexpected;

  /// This language's name written in itself (shown in the language picker).
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageName;

  /// Title of the settings screen.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// Tooltip and screen reader label for the settings button.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get settingsOpenTooltip;

  /// Heading of the theme options.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsThemeSection;

  /// Theme option that follows the OS.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get settingsThemeSystem;

  /// Light theme option.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// Dark theme option.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// Heading of the language options.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguageSection;

  /// Language option that follows the OS.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get settingsLanguageSystem;

  /// Shown when settings cannot be read or written.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save your settings. Please try again.'**
  String get settingsErrorStorage;

  /// Shown when stored settings are invalid.
  ///
  /// In en, this message translates to:
  /// **'Your saved settings couldn\'t be read, so defaults are in use.'**
  String get settingsErrorCorruptedData;

  /// Section title on the settings screen for saved copies of data.
  ///
  /// In en, this message translates to:
  /// **'Offline data'**
  String get offlineDataSection;

  /// Explains what offline data is and what clearing it does.
  ///
  /// In en, this message translates to:
  /// **'Saved copies let the app show your last data when you have no connection. Clearing them frees space; the next time you\'re offline, that data won\'t be available.'**
  String get offlineDataDescription;

  /// Button that deletes every saved copy of fetched data.
  ///
  /// In en, this message translates to:
  /// **'Clear offline data'**
  String get offlineDataClearButton;

  /// Shown after the saved copies were deleted.
  ///
  /// In en, this message translates to:
  /// **'Offline data cleared.'**
  String get offlineDataCleared;

  /// Shown when some saved copies could not be deleted.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t clear all offline data. Please try again.'**
  String get offlineDataClearFailed;

  /// Button on the list that opens quick capture.
  ///
  /// In en, this message translates to:
  /// **'Add quote'**
  String get quotesAddButton;

  /// Shown when no quote has been saved.
  ///
  /// In en, this message translates to:
  /// **'Nothing saved yet. When someone says something worth keeping, tap Add quote.'**
  String get quotesEmpty;

  /// Shown when the search finds nothing.
  ///
  /// In en, this message translates to:
  /// **'No quotes match your search.'**
  String get quotesNoMatches;

  /// Label of the search box on the list.
  ///
  /// In en, this message translates to:
  /// **'Search quotes, people and places'**
  String get quotesSearchLabel;

  /// Shown when quotes can't be read or written.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach your saved quotes. Please try again.'**
  String get quotesErrorStorage;

  /// The words of a line, in quotation marks.
  ///
  /// In en, this message translates to:
  /// **'“{words}”'**
  String quoteWords(String words);

  /// Who said a line, after a dash.
  ///
  /// In en, this message translates to:
  /// **'— {attribution}'**
  String quoteAttribution(String attribution);

  /// A line with only who said it.
  ///
  /// In en, this message translates to:
  /// **'{speaker} said'**
  String quoteBySpeaker(String speaker);

  /// A line with who said it and how (verb typed by the user).
  ///
  /// In en, this message translates to:
  /// **'{speaker} {verb}'**
  String quoteBySpeakerVerb(String speaker, String verb);

  /// A line with who said it and to whom.
  ///
  /// In en, this message translates to:
  /// **'{speaker} said to {saidTo}'**
  String quoteBySpeakerTo(String speaker, String saidTo);

  /// A line with who said it, how and to whom.
  ///
  /// In en, this message translates to:
  /// **'{speaker} {verb} to {saidTo}'**
  String quoteBySpeakerVerbTo(String speaker, String verb, String saidTo);

  /// A line with only who it was said to.
  ///
  /// In en, this message translates to:
  /// **'Said to {saidTo}'**
  String quoteTo(String saidTo);

  /// A line with how and to whom, but not who.
  ///
  /// In en, this message translates to:
  /// **'{verb} to {saidTo}'**
  String quoteVerbTo(String verb, String saidTo);

  /// The day a quote was said on.
  ///
  /// In en, this message translates to:
  /// **'{date}'**
  String quoteSaidOn(DateTime date);

  /// The day, place and situation of a quote, joined.
  ///
  /// In en, this message translates to:
  /// **'{details}'**
  String quoteDetails(String details);

  /// Between the day, place and situation of a quote.
  ///
  /// In en, this message translates to:
  /// **' · '**
  String get quoteDetailsSeparator;

  /// Read out for the lock on a private quote.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get quotePrivateLabel;

  /// Button that marks a quote as a favorite.
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get quoteFavoriteButton;

  /// Button that unmarks a favorite quote.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get quoteUnfavoriteButton;

  /// Button that asks to delete a quote.
  ///
  /// In en, this message translates to:
  /// **'Delete quote'**
  String get quoteDeleteButton;

  /// Title of the question before deleting.
  ///
  /// In en, this message translates to:
  /// **'Delete this quote?'**
  String get quoteDeleteTitle;

  /// Body of the question before deleting.
  ///
  /// In en, this message translates to:
  /// **'It\'s deleted for good. There\'s no way to get it back.'**
  String get quoteDeleteMessage;

  /// Confirms deleting a quote.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get quoteDeleteConfirm;

  /// Cancels deleting a quote.
  ///
  /// In en, this message translates to:
  /// **'Keep it'**
  String get quoteDeleteCancel;

  /// Title of the quick capture screen.
  ///
  /// In en, this message translates to:
  /// **'New quote'**
  String get addQuoteTitle;

  /// Saves the new quote.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get addQuoteSaveButton;

  /// Label of the first line's words.
  ///
  /// In en, this message translates to:
  /// **'What was said'**
  String get addQuoteWordsLabel;

  /// Button that removes a line.
  ///
  /// In en, this message translates to:
  /// **'Remove this line'**
  String get addQuoteRemoveLineButton;

  /// Label of the speaker of a line.
  ///
  /// In en, this message translates to:
  /// **'Who said it'**
  String get addQuoteSpeakerLabel;

  /// Label of the verb of a line.
  ///
  /// In en, this message translates to:
  /// **'How it was said'**
  String get addQuoteVerbLabel;

  /// Label of who a line was said to.
  ///
  /// In en, this message translates to:
  /// **'Said to'**
  String get addQuoteSaidToLabel;

  /// Adds another line for a back-and-forth.
  ///
  /// In en, this message translates to:
  /// **'Their reply'**
  String get addQuoteAddLineButton;

  /// Title of the day picker.
  ///
  /// In en, this message translates to:
  /// **'Day it was said'**
  String get addQuoteSaidOnPickerTitle;

  /// Label of the place of a quote.
  ///
  /// In en, this message translates to:
  /// **'Where'**
  String get addQuotePlaceLabel;

  /// Label of the free-text situation.
  ///
  /// In en, this message translates to:
  /// **'When'**
  String get addQuoteSituationLabel;

  /// Example in the situation field.
  ///
  /// In en, this message translates to:
  /// **'when the oven caught fire'**
  String get addQuoteSituationHint;

  /// Label of the private switch.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get addQuotePrivateLabel;

  /// Shown under a private quote's bars.
  ///
  /// In en, this message translates to:
  /// **'Private · {speaker}'**
  String quotePrivateBy(String speaker);

  /// Shows a private quote's words.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get quoteShowPrivateButton;

  /// Closes quick capture.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get addQuoteCancelButton;

  /// Asked when closing capture with text typed.
  ///
  /// In en, this message translates to:
  /// **'Discard this quote?'**
  String get addQuoteDiscardTitle;

  /// Body of the discard question.
  ///
  /// In en, this message translates to:
  /// **'What you typed won\'t be saved.'**
  String get addQuoteDiscardMessage;

  /// Confirms discarding.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get addQuoteDiscardConfirm;

  /// Cancels discarding.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get addQuoteKeepEditing;

  /// Chip that lets you type a new speaker's name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get addQuoteNewNameChip;

  /// Chip that lets you type who a line was said to.
  ///
  /// In en, this message translates to:
  /// **'To whom'**
  String get addQuoteSaidToChip;

  /// Chip that lets you type the place.
  ///
  /// In en, this message translates to:
  /// **'Where'**
  String get addQuoteWhereChip;

  /// Chip that lets you type the situation.
  ///
  /// In en, this message translates to:
  /// **'When'**
  String get addQuoteWhenChip;

  /// Chip for the day, when it is today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get addQuoteToday;

  /// Chip for the day, when it is not today.
  ///
  /// In en, this message translates to:
  /// **'{date}'**
  String addQuoteDay(DateTime date);

  /// Hint under the capture fields.
  ///
  /// In en, this message translates to:
  /// **'Swipe up to save · Return for a reply'**
  String get addQuoteSwipeHint;

  /// The plain verb chip.
  ///
  /// In en, this message translates to:
  /// **'said'**
  String get addQuoteVerbSaid;

  /// Verb chip.
  ///
  /// In en, this message translates to:
  /// **'yelled'**
  String get addQuoteVerbYelled;

  /// Verb chip.
  ///
  /// In en, this message translates to:
  /// **'whispered'**
  String get addQuoteVerbWhispered;

  /// Verb chip.
  ///
  /// In en, this message translates to:
  /// **'sang'**
  String get addQuoteVerbSang;

  /// Verb chip.
  ///
  /// In en, this message translates to:
  /// **'asked'**
  String get addQuoteVerbAsked;

  /// Button that opens the people screen.
  ///
  /// In en, this message translates to:
  /// **'People'**
  String get peopleOpenTooltip;

  /// Title of the people screen.
  ///
  /// In en, this message translates to:
  /// **'People'**
  String get peopleTitle;

  /// Shown when there are no people and no names.
  ///
  /// In en, this message translates to:
  /// **'Nobody yet. Names you add to quotes show up here, ready to save as people.'**
  String get peopleEmpty;

  /// Header of the saved people.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get peopleSavedSection;

  /// Header of names not saved as people.
  ///
  /// In en, this message translates to:
  /// **'Not saved yet'**
  String get peopleUnsavedSection;

  /// Explains saving a name.
  ///
  /// In en, this message translates to:
  /// **'Save a name to give it a colour and a page. Every quote with that name joins them.'**
  String get peopleUnsavedHint;

  /// Saves a name as a person.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get peopleSaveAsPersonButton;

  /// Shown when people can't be read or written.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach your saved people. Please try again.'**
  String get peopleErrorStorage;

  /// A person's name.
  ///
  /// In en, this message translates to:
  /// **'{name}'**
  String personName(String name);

  /// How many lines a person said.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No lines yet} =1{1 line} other{{count} lines}}'**
  String personLineCount(int count);

  /// The other names a person goes by.
  ///
  /// In en, this message translates to:
  /// **'Also called {names}'**
  String personAlsoCalled(String names);

  /// Shown when a person's page has nobody.
  ///
  /// In en, this message translates to:
  /// **'This person isn\'t saved any more.'**
  String get personGone;

  /// Button that renames a person.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get personRenameButton;

  /// Title of the rename dialog.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get personRenameTitle;

  /// Label of the name field.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get personNameLabel;

  /// Saves the new name.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get personSaveButton;

  /// Closes a person dialog.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get personCancel;

  /// Button that changes a person's colour.
  ///
  /// In en, this message translates to:
  /// **'Change colour'**
  String get personColorButton;

  /// Title of the colour dialog.
  ///
  /// In en, this message translates to:
  /// **'Colour'**
  String get personColorTitle;

  /// Button that merges two people.
  ///
  /// In en, this message translates to:
  /// **'Merge with someone'**
  String get personMergeButton;

  /// Title of the merge picker.
  ///
  /// In en, this message translates to:
  /// **'Who is the same person?'**
  String get personMergePickTitle;

  /// Shown on a likely duplicate.
  ///
  /// In en, this message translates to:
  /// **'Might be the same'**
  String get personMaybeSame;

  /// Asked before merging.
  ///
  /// In en, this message translates to:
  /// **'Merge {other} into {person}?'**
  String personMergeTitle(String other, String person);

  /// Body of the merge question.
  ///
  /// In en, this message translates to:
  /// **'Their quotes all become {person}\'s. This can\'t be undone.'**
  String personMergeMessage(String person);

  /// Confirms merging.
  ///
  /// In en, this message translates to:
  /// **'Merge'**
  String get personMergeConfirm;

  /// Button that deletes a person.
  ///
  /// In en, this message translates to:
  /// **'Delete person'**
  String get personDeleteButton;

  /// Asked before deleting a person.
  ///
  /// In en, this message translates to:
  /// **'Delete {person}?'**
  String personDeleteTitle(String person);

  /// Body of the delete question.
  ///
  /// In en, this message translates to:
  /// **'Their quotes stay, with the name as it was typed.'**
  String get personDeleteMessage;

  /// Confirms deleting a person.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get personDeleteConfirm;

  /// Colour name.
  ///
  /// In en, this message translates to:
  /// **'Tomato'**
  String get colorTomato;

  /// Colour name.
  ///
  /// In en, this message translates to:
  /// **'Cobalt'**
  String get colorCobalt;

  /// Colour name.
  ///
  /// In en, this message translates to:
  /// **'Pink'**
  String get colorPink;

  /// Colour name.
  ///
  /// In en, this message translates to:
  /// **'Lime'**
  String get colorLime;

  /// Colour name.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get colorSun;

  /// Colour name.
  ///
  /// In en, this message translates to:
  /// **'Teal'**
  String get colorTeal;

  /// Colour name.
  ///
  /// In en, this message translates to:
  /// **'Plum'**
  String get colorPlum;

  /// Colour name.
  ///
  /// In en, this message translates to:
  /// **'Orange'**
  String get colorOrange;

  /// Colour name.
  ///
  /// In en, this message translates to:
  /// **'Sky'**
  String get colorSky;

  /// Colour name.
  ///
  /// In en, this message translates to:
  /// **'Forest'**
  String get colorForest;

  /// The search field on the deck that opens the list of every quote.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Search your quotes} =1{Search 1 quote} other{Search {count} quotes}}'**
  String deckSearchButton(int count);

  /// Above a card said on this day in an earlier year.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{One year ago today} other{{count} years ago today}}'**
  String deckYearsAgo(int count);

  /// The deck when nothing is saved yet.
  ///
  /// In en, this message translates to:
  /// **'Somebody\'s going to say something good today.'**
  String get deckEmpty;

  /// Under the deck: the two gestures.
  ///
  /// In en, this message translates to:
  /// **'Pull down to shuffle · swipe for the next'**
  String get deckHint;

  /// Screen reader action on the card in front.
  ///
  /// In en, this message translates to:
  /// **'Next quote'**
  String get deckNextAction;

  /// Screen reader action and button that deals the deck again.
  ///
  /// In en, this message translates to:
  /// **'Shuffle'**
  String get deckShuffleAction;

  /// The deck could not be loaded or a change could not be saved.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach your quotes. Please try again.'**
  String get deckErrorStorage;

  /// A quote page opened for a quote that was deleted, or an address that is no quote.
  ///
  /// In en, this message translates to:
  /// **'This quote isn\'t saved any more.'**
  String get quoteGone;

  /// Title of the capture screen when it edits a saved quote.
  ///
  /// In en, this message translates to:
  /// **'Edit quote'**
  String get editQuoteTitle;

  /// Chip that opens the field to add a tag.
  ///
  /// In en, this message translates to:
  /// **'Tag'**
  String get addQuoteTagChip;

  /// Field to type a tag; Return adds it.
  ///
  /// In en, this message translates to:
  /// **'Add a tag'**
  String get addQuoteTagLabel;

  /// Removes a tag from the quote being written.
  ///
  /// In en, this message translates to:
  /// **'Remove #{tag}'**
  String addQuoteRemoveTagButton(String tag);

  /// A tag, as shown on a quote.
  ///
  /// In en, this message translates to:
  /// **'#{tag}'**
  String quoteTag(String tag);

  /// Opens a saved quote in the capture form to change it.
  ///
  /// In en, this message translates to:
  /// **'Edit quote'**
  String get quoteEditButton;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
