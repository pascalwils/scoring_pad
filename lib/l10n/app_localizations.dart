import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en'), Locale('fr')];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Scoring Pad'**
  String get appTitle;

  /// No description provided for @players.
  ///
  /// In en, this message translates to:
  /// **'Players'**
  String get players;

  /// No description provided for @skBid.
  ///
  /// In en, this message translates to:
  /// **'Bids'**
  String get skBid;

  /// No description provided for @skTricksWon.
  ///
  /// In en, this message translates to:
  /// **'Tricks Won'**
  String get skTricksWon;

  /// No description provided for @skBonusPoints.
  ///
  /// In en, this message translates to:
  /// **'Bonus Points'**
  String get skBonusPoints;

  /// No description provided for @skStandard14s.
  ///
  /// In en, this message translates to:
  /// **'Standard 14s'**
  String get skStandard14s;

  /// No description provided for @skMermaidsCaptured.
  ///
  /// In en, this message translates to:
  /// **'Mermaids Captured'**
  String get skMermaidsCaptured;

  /// No description provided for @skPiratesCaptured.
  ///
  /// In en, this message translates to:
  /// **'Pirates Captured'**
  String get skPiratesCaptured;

  /// No description provided for @skSkullKingCaptured.
  ///
  /// In en, this message translates to:
  /// **'Skull King Captured'**
  String get skSkullKingCaptured;

  /// No description provided for @skLootEarned.
  ///
  /// In en, this message translates to:
  /// **'Loots Earned'**
  String get skLootEarned;

  /// No description provided for @skRascalBid.
  ///
  /// In en, this message translates to:
  /// **'Rascal of Roatan Bid'**
  String get skRascalBid;

  /// No description provided for @diceGames.
  ///
  /// In en, this message translates to:
  /// **'Dice Games'**
  String get diceGames;

  /// No description provided for @cardGames.
  ///
  /// In en, this message translates to:
  /// **'Card Games'**
  String get cardGames;

  /// No description provided for @boardGames.
  ///
  /// In en, this message translates to:
  /// **'Board Games'**
  String get boardGames;

  /// No description provided for @skullking.
  ///
  /// In en, this message translates to:
  /// **'Skull King'**
  String get skullking;

  /// No description provided for @papayoo.
  ///
  /// In en, this message translates to:
  /// **'Papayoo'**
  String get papayoo;

  /// No description provided for @prophecy.
  ///
  /// In en, this message translates to:
  /// **'Prophecy'**
  String get prophecy;

  /// No description provided for @freeGames.
  ///
  /// In en, this message translates to:
  /// **'User-defined Games'**
  String get freeGames;

  /// No description provided for @newPlayer.
  ///
  /// In en, this message translates to:
  /// **'New\nplayer'**
  String get newPlayer;

  /// No description provided for @playerName.
  ///
  /// In en, this message translates to:
  /// **'Player name'**
  String get playerName;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @createNewGame.
  ///
  /// In en, this message translates to:
  /// **'Create new game'**
  String get createNewGame;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @playersList.
  ///
  /// In en, this message translates to:
  /// **'Players list'**
  String get playersList;

  /// No description provided for @gamesList.
  ///
  /// In en, this message translates to:
  /// **'Games list'**
  String get gamesList;

  /// No description provided for @continueGame.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueGame;

  /// No description provided for @favoriteGames.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favoriteGames;

  /// No description provided for @selectPlayers.
  ///
  /// In en, this message translates to:
  /// **'Select players'**
  String get selectPlayers;

  /// No description provided for @emptyPlayerList.
  ///
  /// In en, this message translates to:
  /// **'Select players for this game'**
  String get emptyPlayerList;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @deletePlayer.
  ///
  /// In en, this message translates to:
  /// **'Delete the player'**
  String get deletePlayer;

  /// No description provided for @deletePlayerMessage.
  ///
  /// In en, this message translates to:
  /// **'Do you really want to delete the {playerName} player ? This action is irreversible.'**
  String deletePlayerMessage(String playerName);

  /// No description provided for @gameCategories.
  ///
  /// In en, this message translates to:
  /// **'Game Categories'**
  String get gameCategories;

  /// No description provided for @take5.
  ///
  /// In en, this message translates to:
  /// **'Take5!'**
  String get take5;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @systemTheme.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get systemTheme;

  /// No description provided for @lightTheme.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get lightTheme;

  /// No description provided for @darkTheme.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get darkTheme;

  /// No description provided for @themeColor.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get themeColor;

  /// No description provided for @prefTitleAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get prefTitleAppearance;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @rules.
  ///
  /// In en, this message translates to:
  /// **'Rules'**
  String get rules;

  /// No description provided for @skModeRegular.
  ///
  /// In en, this message translates to:
  /// **'Regular'**
  String get skModeRegular;

  /// No description provided for @skModeRegularSubTitle.
  ///
  /// In en, this message translates to:
  /// **'The tried and true card count'**
  String get skModeRegularSubTitle;

  /// No description provided for @skModeEvenKeeled.
  ///
  /// In en, this message translates to:
  /// **'Even Keeled'**
  String get skModeEvenKeeled;

  /// No description provided for @skModeEvenKeeledSubTitle.
  ///
  /// In en, this message translates to:
  /// **'Two rounds each of 2, 4, 6, 8 and 10 cards per hand'**
  String get skModeEvenKeeledSubTitle;

  /// No description provided for @skModeSkipBrawl.
  ///
  /// In en, this message translates to:
  /// **'Skip to the Brawl'**
  String get skModeSkipBrawl;

  /// No description provided for @skModeSkipBrawlSubTitle.
  ///
  /// In en, this message translates to:
  /// **'One round each of 6, 7, 8, 9 and 10 cards per hand'**
  String get skModeSkipBrawlSubTitle;

  /// No description provided for @skModeSwiftNSalty.
  ///
  /// In en, this message translates to:
  /// **'Swift-N-Salty Skirmish'**
  String get skModeSwiftNSalty;

  /// No description provided for @skModeSwiftNSaltySubTitle.
  ///
  /// In en, this message translates to:
  /// **'Five rounds of 5 cards per hand'**
  String get skModeSwiftNSaltySubTitle;

  /// No description provided for @skModeBroadside.
  ///
  /// In en, this message translates to:
  /// **'Broadside Barrage'**
  String get skModeBroadside;

  /// No description provided for @skModeBroadsideSubTitle.
  ///
  /// In en, this message translates to:
  /// **'Ten rounds of 10 cards per hand'**
  String get skModeBroadsideSubTitle;

  /// No description provided for @skModeWhirpool.
  ///
  /// In en, this message translates to:
  /// **'Whirlpool'**
  String get skModeWhirpool;

  /// No description provided for @skModeWhirpoolSubTitle.
  ///
  /// In en, this message translates to:
  /// **'Two rounds each of 9, 7, 5, 3, 1 cards per hand'**
  String get skModeWhirpoolSubTitle;

  /// No description provided for @skLootCards.
  ///
  /// In en, this message translates to:
  /// **'Loot Cards'**
  String get skLootCards;

  /// No description provided for @skGameMode.
  ///
  /// In en, this message translates to:
  /// **'Game Mode'**
  String get skGameMode;

  /// No description provided for @skAdvancedPirateAbilities.
  ///
  /// In en, this message translates to:
  /// **'Advanced Pirate Abilities'**
  String get skAdvancedPirateAbilities;

  /// No description provided for @cardsSettings.
  ///
  /// In en, this message translates to:
  /// **'Cards Settings'**
  String get cardsSettings;

  /// No description provided for @gameSettings.
  ///
  /// In en, this message translates to:
  /// **'Game Settings'**
  String get gameSettings;

  /// No description provided for @scoreSettings.
  ///
  /// In en, this message translates to:
  /// **'Score Settings'**
  String get scoreSettings;

  /// No description provided for @newGameWarningMessage.
  ///
  /// In en, this message translates to:
  /// **'A game is in progress. Do you really want to create a new one?\n(You can still access unfinished games in the game list)'**
  String get newGameWarningMessage;

  /// No description provided for @warning.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get warning;

  /// No description provided for @skPiratesCapturedEmoji.
  ///
  /// In en, this message translates to:
  /// **'⚔️ Captured'**
  String get skPiratesCapturedEmoji;

  /// No description provided for @skStandard14sEmoji.
  ///
  /// In en, this message translates to:
  /// **'🟢🟡🟣 14s'**
  String get skStandard14sEmoji;

  /// No description provided for @skBlack14Emoji.
  ///
  /// In en, this message translates to:
  /// **'⚫ 14'**
  String get skBlack14Emoji;

  /// No description provided for @skBlack14.
  ///
  /// In en, this message translates to:
  /// **'Black 14s'**
  String get skBlack14;

  /// No description provided for @skMermaidsCapturedEmoji.
  ///
  /// In en, this message translates to:
  /// **'🧜‍ Captured'**
  String get skMermaidsCapturedEmoji;

  /// No description provided for @skLootEarnedEmoji.
  ///
  /// In en, this message translates to:
  /// **'💰 Earned'**
  String get skLootEarnedEmoji;

  /// No description provided for @skSkullKingCapturedEmoji.
  ///
  /// In en, this message translates to:
  /// **'💀👑 Captured'**
  String get skSkullKingCapturedEmoji;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @skEmojiBonusTypes.
  ///
  /// In en, this message translates to:
  /// **'Emoji for bonus types'**
  String get skEmojiBonusTypes;

  /// No description provided for @cards.
  ///
  /// In en, this message translates to:
  /// **'{cardNumber, plural, zero{Card: 0} one{Card: 1} other{Cards: {cardNumber}}}'**
  String cards(int cardNumber);

  /// No description provided for @skRulesInitial.
  ///
  /// In en, this message translates to:
  /// **'Initial'**
  String get skRulesInitial;

  /// No description provided for @skRulesSince2021.
  ///
  /// In en, this message translates to:
  /// **'Since 2021'**
  String get skRulesSince2021;

  /// No description provided for @skRules.
  ///
  /// In en, this message translates to:
  /// **'Rules'**
  String get skRules;

  /// No description provided for @skFreeAdjustment.
  ///
  /// In en, this message translates to:
  /// **'Free adjustment'**
  String get skFreeAdjustment;

  /// No description provided for @pointsAbbr.
  ///
  /// In en, this message translates to:
  /// **'pts'**
  String get pointsAbbr;

  /// No description provided for @roundNumber.
  ///
  /// In en, this message translates to:
  /// **'Round {roundNumber}'**
  String roundNumber(int roundNumber);

  /// No description provided for @roundOnTotal.
  ///
  /// In en, this message translates to:
  /// **'Round {roundNumber}/{totalNumber}'**
  String roundOnTotal(int roundNumber, int totalNumber);

  /// No description provided for @scoreboard.
  ///
  /// In en, this message translates to:
  /// **'Scoreboard'**
  String get scoreboard;

  /// No description provided for @nextRound.
  ///
  /// In en, this message translates to:
  /// **'Next Round'**
  String get nextRound;

  /// No description provided for @startNextRoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Start Next Round'**
  String get startNextRoundTitle;

  /// No description provided for @startNextRoundText.
  ///
  /// In en, this message translates to:
  /// **'You can edit previous rounds by taping the backward arrow icon.'**
  String get startNextRoundText;

  /// No description provided for @disableNextRoundAlert.
  ///
  /// In en, this message translates to:
  /// **'Disable \"Start Next Round\" alert'**
  String get disableNextRoundAlert;

  /// No description provided for @skEndMessage.
  ///
  /// In en, this message translates to:
  /// **'{playerName} is the Captain of the 7 Seas!'**
  String skEndMessage(String playerName);

  /// No description provided for @gameDeleted.
  ///
  /// In en, this message translates to:
  /// **'Game deleted'**
  String get gameDeleted;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @graphRoundTitle.
  ///
  /// In en, this message translates to:
  /// **'R{roundNumber}'**
  String graphRoundTitle(int roundNumber);

  /// No description provided for @noGamePlayed.
  ///
  /// In en, this message translates to:
  /// **'This player has not played a game yet.'**
  String get noGamePlayed;

  /// No description provided for @graphCurveShape.
  ///
  /// In en, this message translates to:
  /// **'Graph Curve Shape'**
  String get graphCurveShape;

  /// No description provided for @graphCurveShapeCurved.
  ///
  /// In en, this message translates to:
  /// **'Smooth'**
  String get graphCurveShapeCurved;

  /// No description provided for @graphCurveShapeStraight.
  ///
  /// In en, this message translates to:
  /// **'Straight'**
  String get graphCurveShapeStraight;

  /// No description provided for @graphCurveShapeStep.
  ///
  /// In en, this message translates to:
  /// **'Step Line'**
  String get graphCurveShapeStep;

  /// No description provided for @prefTitleGraph.
  ///
  /// In en, this message translates to:
  /// **'Graph'**
  String get prefTitleGraph;

  /// No description provided for @playerStatWonGames.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, zero{Won Game: 0} one{Won Game: 1} other{Won Games: {count}}} / {total}'**
  String playerStatWonGames(int count, int total);

  /// No description provided for @playerStatScores.
  ///
  /// In en, this message translates to:
  /// **'Best / Worst Score: {scoreMax} / {scoreMin}'**
  String playerStatScores(int scoreMax, int scoreMin);

  /// No description provided for @playerRenameDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Can\'t rename player'**
  String get playerRenameDialogTitle;

  /// No description provided for @playerDeleteDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Can\'t delete player'**
  String get playerDeleteDialogTitle;

  /// No description provided for @playerRenameContent.
  ///
  /// In en, this message translates to:
  /// **'You can not rename a player while a game is in progress.'**
  String get playerRenameContent;

  /// No description provided for @playerDeleteContent.
  ///
  /// In en, this message translates to:
  /// **'You can not delete a player while a game is in progress.'**
  String get playerDeleteContent;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @appDescriptionLine1.
  ///
  /// In en, this message translates to:
  /// **'This application allows you to keep score of various games.'**
  String get appDescriptionLine1;

  /// No description provided for @appDescriptionLine2.
  ///
  /// In en, this message translates to:
  /// **'No need for paper, pencil or calculator, the application lets you count everything, every time.'**
  String get appDescriptionLine2;

  /// No description provided for @aboutOpenSourceLicenses.
  ///
  /// In en, this message translates to:
  /// **'Open source Licenses'**
  String get aboutOpenSourceLicenses;

  /// No description provided for @aboutViewReadme.
  ///
  /// In en, this message translates to:
  /// **'View Readme'**
  String get aboutViewReadme;

  /// No description provided for @aboutErrorReport.
  ///
  /// In en, this message translates to:
  /// **'Error report'**
  String get aboutErrorReport;

  /// No description provided for @aboutErrorReportNone.
  ///
  /// In en, this message translates to:
  /// **'No error recorded'**
  String get aboutErrorReportNone;

  /// No description provided for @aboutErrorReportCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 error recorded, tap to share it} other{{count} errors recorded, tap to share them}}'**
  String aboutErrorReportCount(int count);

  /// No description provided for @aboutErrorReportDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete the error report'**
  String get aboutErrorReportDelete;

  /// No description provided for @aboutErrorReportDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'Do you really want to delete the recorded errors? This action is irreversible.'**
  String get aboutErrorReportDeleteMessage;

  /// No description provided for @errorReportPromptTitle.
  ///
  /// In en, this message translates to:
  /// **'A problem was detected'**
  String get errorReportPromptTitle;

  /// No description provided for @errorReportPromptMessage.
  ///
  /// In en, this message translates to:
  /// **'The application met an error since your last report. Do you want to send the report by email to help fix it?'**
  String get errorReportPromptMessage;

  /// No description provided for @errorReportPromptLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get errorReportPromptLater;

  /// No description provided for @errorReportPromptSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get errorReportPromptSend;

  /// No description provided for @aboutVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version}, build #{build}'**
  String aboutVersion(String version, String build);

  /// No description provided for @skRascalScoreMode.
  ///
  /// In en, this message translates to:
  /// **'Rascal\'s  Scoring'**
  String get skRascalScoreMode;

  /// No description provided for @skRascalCannonball.
  ///
  /// In en, this message translates to:
  /// **'Use grapeshot + cannonball'**
  String get skRascalCannonball;

  /// No description provided for @skGrapeshot.
  ///
  /// In en, this message translates to:
  /// **'Grapeshot'**
  String get skGrapeshot;

  /// No description provided for @skCannonball.
  ///
  /// In en, this message translates to:
  /// **'Cannonball'**
  String get skCannonball;

  /// No description provided for @noRulesForThisGame.
  ///
  /// In en, this message translates to:
  /// **'No rules for this game.'**
  String get noRulesForThisGame;

  /// No description provided for @freeGame.
  ///
  /// In en, this message translates to:
  /// **'User-defined Game'**
  String get freeGame;

  /// No description provided for @skMaxNbCards.
  ///
  /// In en, this message translates to:
  /// **'Maximum number of cards'**
  String get skMaxNbCards;

  /// No description provided for @skMaxNbCardsMessage.
  ///
  /// In en, this message translates to:
  /// **'With so many players, the deck may not be enough for the last rounds. Choose the number of cards dealt to each player at most.'**
  String get skMaxNbCardsMessage;

  /// No description provided for @sk2025ExpansionPack.
  ///
  /// In en, this message translates to:
  /// **'2025 Expansion Pack'**
  String get sk2025ExpansionPack;

  /// No description provided for @skFirstMateCaptured.
  ///
  /// In en, this message translates to:
  /// **'First Mate Captured'**
  String get skFirstMateCaptured;

  /// No description provided for @skExpansion7sCaptured.
  ///
  /// In en, this message translates to:
  /// **'7s Captured'**
  String get skExpansion7sCaptured;

  /// No description provided for @skFirstMateCapturedEmoji.
  ///
  /// In en, this message translates to:
  /// **'First Mate Captured'**
  String get skFirstMateCapturedEmoji;

  /// No description provided for @skExpansion7sCapturedEmoji.
  ///
  /// In en, this message translates to:
  /// **'7️⃣ Captured'**
  String get skExpansion7sCapturedEmoji;

  /// No description provided for @skExpansion8sCaptured.
  ///
  /// In en, this message translates to:
  /// **'8s Captured'**
  String get skExpansion8sCaptured;

  /// No description provided for @skExpansion8sCapturedEmoji.
  ///
  /// In en, this message translates to:
  /// **'8️⃣ Captured'**
  String get skExpansion8sCapturedEmoji;

  /// No description provided for @skSeaMonstersCaptured.
  ///
  /// In en, this message translates to:
  /// **'Sea Monsters Captured'**
  String get skSeaMonstersCaptured;

  /// No description provided for @skSeaMonstersCapturedEmoji.
  ///
  /// In en, this message translates to:
  /// **'🦑🐋🪼 Captured'**
  String get skSeaMonstersCapturedEmoji;

  /// No description provided for @fgMaxScore.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get fgMaxScore;

  /// No description provided for @fgHighScoreWin.
  ///
  /// In en, this message translates to:
  /// **'The higher score wins'**
  String get fgHighScoreWin;

  /// No description provided for @fgMaxScoreDefined.
  ///
  /// In en, this message translates to:
  /// **'Score per round'**
  String get fgMaxScoreDefined;

  /// No description provided for @rounds.
  ///
  /// In en, this message translates to:
  /// **'Rounds'**
  String get rounds;

  /// No description provided for @tricks.
  ///
  /// In en, this message translates to:
  /// **'Tricks: {trickNumber}'**
  String tricks(int trickNumber);

  /// No description provided for @deleteCurrentInProgressGame.
  ///
  /// In en, this message translates to:
  /// **'The game you want to delete is in progress. Do you really want to delete it?'**
  String get deleteCurrentInProgressGame;

  /// No description provided for @roundTotal.
  ///
  /// In en, this message translates to:
  /// **'Total: {number}'**
  String roundTotal(int number);

  /// No description provided for @endGame.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get endGame;

  /// No description provided for @winnerMessage.
  ///
  /// In en, this message translates to:
  /// **'{playerName} won the game'**
  String winnerMessage(String playerName);

  /// No description provided for @tiedWinnersMessage.
  ///
  /// In en, this message translates to:
  /// **'{names} tied for the win'**
  String tiedWinnersMessage(String names);

  /// No description provided for @skTiedEndMessage.
  ///
  /// In en, this message translates to:
  /// **'{names} are the Captains of the 7 Seas!'**
  String skTiedEndMessage(String names);

  /// No description provided for @namesAnd.
  ///
  /// In en, this message translates to:
  /// **'and'**
  String get namesAnd;

  /// No description provided for @selectedGames.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, zero{0 game selected} one{1 game selected} other{{count} games selected}}'**
  String selectedGames(int count);

  /// No description provided for @endGameTitle.
  ///
  /// In en, this message translates to:
  /// **'End of Game'**
  String get endGameTitle;

  /// No description provided for @endGameText.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to finish the game?'**
  String get endGameText;

  /// No description provided for @editRound.
  ///
  /// In en, this message translates to:
  /// **'Edit Round {round}'**
  String editRound(int round);

  /// No description provided for @fgAllowNegativeScore.
  ///
  /// In en, this message translates to:
  /// **'Allow negative score'**
  String get fgAllowNegativeScore;

  /// No description provided for @gamesDeleted.
  ///
  /// In en, this message translates to:
  /// **'{nbGames, plural, zero{0} one{Game deleted} other{{nbGames} games deleted}}'**
  String gamesDeleted(int nbGames);

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageFrench.
  ///
  /// In en, this message translates to:
  /// **'French'**
  String get languageFrench;

  /// No description provided for @prefLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get prefLanguage;

  /// No description provided for @fgEndScore.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get fgEndScore;

  /// No description provided for @fgEndScoreDefined.
  ///
  /// In en, this message translates to:
  /// **'End Score'**
  String get fgEndScoreDefined;

  /// No description provided for @hilo.
  ///
  /// In en, this message translates to:
  /// **'Hilo'**
  String get hilo;

  /// No description provided for @noPlayers.
  ///
  /// In en, this message translates to:
  /// **'No players'**
  String get noPlayers;

  /// No description provided for @noFavorites.
  ///
  /// In en, this message translates to:
  /// **'No favorites'**
  String get noFavorites;

  /// No description provided for @noGames.
  ///
  /// In en, this message translates to:
  /// **'No games played yet'**
  String get noGames;

  /// No description provided for @players_error_notFound.
  ///
  /// In en, this message translates to:
  /// **'This player do not exist anymore.'**
  String get players_error_notFound;

  /// No description provided for @players_error_anotherError.
  ///
  /// In en, this message translates to:
  /// **'An error has occurred.'**
  String get players_error_anotherError;

  /// No description provided for @players_error_empty.
  ///
  /// In en, this message translates to:
  /// **'The name can not be empty.'**
  String get players_error_empty;

  /// No description provided for @players_error_duplicate.
  ///
  /// In en, this message translates to:
  /// **'This name is already in use.'**
  String get players_error_duplicate;

  /// No description provided for @players_error_reserved.
  ///
  /// In en, this message translates to:
  /// **'This name can not be used.'**
  String get players_error_reserved;

  /// No description provided for @players_error_tooLong.
  ///
  /// In en, this message translates to:
  /// **'Up to {maxLength} characters.'**
  String players_error_tooLong(int maxLength);
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
