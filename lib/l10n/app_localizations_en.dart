// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Scoring Pad';

  @override
  String get players => 'Players';

  @override
  String get skBid => 'Bids';

  @override
  String get skTricksWon => 'Tricks Won';

  @override
  String get skBonusPoints => 'Bonus Points';

  @override
  String get skStandard14s => 'Standard 14s';

  @override
  String get skMermaidsCaptured => 'Mermaids Captured';

  @override
  String get skPiratesCaptured => 'Pirates Captured';

  @override
  String get skSkullKingCaptured => 'Skull King Captured';

  @override
  String get skLootEarned => 'Loots Earned';

  @override
  String get skRascalBid => 'Rascal of Roatan Bid';

  @override
  String get diceGames => 'Dice Games';

  @override
  String get cardGames => 'Card Games';

  @override
  String get boardGames => 'Board Games';

  @override
  String get skullking => 'Skull King';

  @override
  String get papayoo => 'Papayoo';

  @override
  String get prophecy => 'Prophecy';

  @override
  String get freeGames => 'User-defined Games';

  @override
  String get newPlayer => 'New\nplayer';

  @override
  String get playerName => 'Player name';

  @override
  String get cancel => 'Cancel';

  @override
  String get add => 'Add';

  @override
  String get update => 'Update';

  @override
  String get createNewGame => 'Create new game';

  @override
  String get settings => 'Settings';

  @override
  String get playersList => 'Players list';

  @override
  String get gamesList => 'Games list';

  @override
  String get continueGame => 'Continue';

  @override
  String get favoriteGames => 'Favorites';

  @override
  String get selectPlayers => 'Select players';

  @override
  String get emptyPlayerList => 'Select players for this game';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get deletePlayer => 'Delete the player';

  @override
  String deletePlayerMessage(String playerName) {
    return 'Do you really want to delete the $playerName player ? This action is irreversible.';
  }

  @override
  String get gameCategories => 'Game Categories';

  @override
  String get take5 => 'Take5!';

  @override
  String get theme => 'Theme';

  @override
  String get systemTheme => 'System default';

  @override
  String get lightTheme => 'Light';

  @override
  String get darkTheme => 'Dark';

  @override
  String get themeColor => 'Color';

  @override
  String get prefTitleAppearance => 'Appearance';

  @override
  String get ok => 'OK';

  @override
  String get rules => 'Rules';

  @override
  String get skModeRegular => 'Regular';

  @override
  String get skModeRegularSubTitle => 'The tried and true card count';

  @override
  String get skModeEvenKeeled => 'Even Keeled';

  @override
  String get skModeEvenKeeledSubTitle => 'Two rounds each of 2, 4, 6, 8 and 10 cards per hand';

  @override
  String get skModeSkipBrawl => 'Skip to the Brawl';

  @override
  String get skModeSkipBrawlSubTitle => 'One round each of 6, 7, 8, 9 and 10 cards per hand';

  @override
  String get skModeSwiftNSalty => 'Swift-N-Salty Skirmish';

  @override
  String get skModeSwiftNSaltySubTitle => 'Five rounds of 5 cards per hand';

  @override
  String get skModeBroadside => 'Broadside Barrage';

  @override
  String get skModeBroadsideSubTitle => 'Ten rounds of 10 cards per hand';

  @override
  String get skModeWhirpool => 'Whirlpool';

  @override
  String get skModeWhirpoolSubTitle => 'Two rounds each of 9, 7, 5, 3, 1 cards per hand';

  @override
  String get skLootCards => 'Loot Cards';

  @override
  String get skGameMode => 'Game Mode';

  @override
  String get skAdvancedPirateAbilities => 'Advanced Pirate Abilities';

  @override
  String get cardsSettings => 'Cards Settings';

  @override
  String get gameSettings => 'Game Settings';

  @override
  String get scoreSettings => 'Score Settings';

  @override
  String get newGameWarningMessage =>
      'A game is in progress. Do you really want to create a new one?\n(You can still access unfinished games in the game list)';

  @override
  String get warning => 'Warning';

  @override
  String get skPiratesCapturedEmoji => '⚔️ Captured';

  @override
  String get skStandard14sEmoji => '🟢🟡🟣 14s';

  @override
  String get skBlack14Emoji => '⚫ 14';

  @override
  String get skBlack14 => 'Black 14s';

  @override
  String get skMermaidsCapturedEmoji => '🧜‍ Captured';

  @override
  String get skLootEarnedEmoji => '💰 Earned';

  @override
  String get skSkullKingCapturedEmoji => '💀👑 Captured';

  @override
  String get appearance => 'Appearance';

  @override
  String get skEmojiBonusTypes => 'Emoji for bonus types';

  @override
  String cards(int cardNumber) {
    String _temp0 = intl.Intl.pluralLogic(
      cardNumber,
      locale: localeName,
      other: 'Cards: $cardNumber',
      one: 'Card: 1',
      zero: 'Card: 0',
    );
    return '$_temp0';
  }

  @override
  String get skRulesInitial => 'Initial';

  @override
  String get skRulesSince2021 => 'Since 2021';

  @override
  String get skRules => 'Rules';

  @override
  String get skFreeAdjustment => 'Free adjustment';

  @override
  String get pointsAbbr => 'pts';

  @override
  String roundNumber(int roundNumber) {
    return 'Round $roundNumber';
  }

  @override
  String roundOnTotal(int roundNumber, int totalNumber) {
    return 'Round $roundNumber/$totalNumber';
  }

  @override
  String get scoreboard => 'Scoreboard';

  @override
  String get nextRound => 'Next Round';

  @override
  String get startNextRoundTitle => 'Start Next Round';

  @override
  String get startNextRoundText => 'You can edit previous rounds by taping the backward arrow icon.';

  @override
  String get disableNextRoundAlert => 'Disable \"Start Next Round\" alert';

  @override
  String skEndMessage(String playerName) {
    return '$playerName is the Captain of the 7 Seas!';
  }

  @override
  String get gameDeleted => 'Game deleted';

  @override
  String get undo => 'Undo';

  @override
  String graphRoundTitle(int roundNumber) {
    return 'R$roundNumber';
  }

  @override
  String get noGamePlayed => 'This player has not played a game yet.';

  @override
  String get graphCurveShape => 'Graph Curve Shape';

  @override
  String get graphCurveShapeCurved => 'Smooth';

  @override
  String get graphCurveShapeStraight => 'Straight';

  @override
  String get graphCurveShapeStep => 'Step Line';

  @override
  String get prefTitleGraph => 'Graph';

  @override
  String playerStatWonGames(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Won Games: $count',
      one: 'Won Game: 1',
      zero: 'Won Game: 0',
    );
    return '$_temp0 / $total';
  }

  @override
  String playerStatScores(int scoreMax, int scoreMin) {
    return 'Best / Worst Score: $scoreMax / $scoreMin';
  }

  @override
  String get playerRenameDialogTitle => 'Can\'t rename player';

  @override
  String get playerDeleteDialogTitle => 'Can\'t delete player';

  @override
  String get playerRenameContent => 'You can not rename a player while a game is in progress.';

  @override
  String get playerDeleteContent => 'You can not delete a player while a game is in progress.';

  @override
  String get about => 'About';

  @override
  String get appDescriptionLine1 => 'This application allows you to keep score of various games.';

  @override
  String get appDescriptionLine2 =>
      'No need for paper, pencil or calculator, the application lets you count everything, every time.';

  @override
  String get aboutOpenSourceLicenses => 'Open source Licenses';

  @override
  String get aboutViewReadme => 'View Readme';

  @override
  String get aboutErrorReport => 'Error report';

  @override
  String get aboutErrorReportNone => 'No error recorded';

  @override
  String aboutErrorReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count errors recorded, tap to share them',
      one: '1 error recorded, tap to share it',
    );
    return '$_temp0';
  }

  @override
  String get aboutErrorReportDelete => 'Delete the error report';

  @override
  String get aboutErrorReportDeleteMessage =>
      'Do you really want to delete the recorded errors? This action is irreversible.';

  @override
  String get errorReportPromptTitle => 'A problem was detected';

  @override
  String get errorReportPromptMessage =>
      'The application met an error since your last report. Do you want to send the report by email to help fix it?';

  @override
  String get errorReportPromptLater => 'Later';

  @override
  String get errorReportPromptSend => 'Send';

  @override
  String aboutVersion(String version, String build) {
    return 'Version $version, build #$build';
  }

  @override
  String get skRascalScoreMode => 'Rascal\'s  Scoring';

  @override
  String get skRascalCannonball => 'Use grapeshot + cannonball';

  @override
  String get skGrapeshot => 'Grapeshot';

  @override
  String get skCannonball => 'Cannonball';

  @override
  String get noRulesForThisGame => 'No rules for this game.';

  @override
  String get freeGame => 'User-defined Game';

  @override
  String get skMaxNbCards => 'Maximum number of cards';

  @override
  String get skMaxNbCardsMessage =>
      'With so many players, the deck may not be enough for the last rounds. Choose the number of cards dealt to each player at most.';

  @override
  String get sk2025ExpansionPack => '2025 Expansion Pack';

  @override
  String get skFirstMateCaptured => 'First Mate Captured';

  @override
  String get skExpansion7sCaptured => '7s Captured';

  @override
  String get skFirstMateCapturedEmoji => 'First Mate Captured';

  @override
  String get skExpansion7sCapturedEmoji => '7️⃣ Captured';

  @override
  String get skExpansion8sCaptured => '8s Captured';

  @override
  String get skExpansion8sCapturedEmoji => '8️⃣ Captured';

  @override
  String get skSeaMonstersCaptured => 'Sea Monsters Captured';

  @override
  String get skSeaMonstersCapturedEmoji => '🦑🐋🪼 Captured';

  @override
  String get fgMaxScore => 'Score';

  @override
  String get fgHighScoreWin => 'The higher score wins';

  @override
  String get fgMaxScoreDefined => 'Score per round';

  @override
  String get rounds => 'Rounds';

  @override
  String tricks(int trickNumber) {
    return 'Tricks: $trickNumber';
  }

  @override
  String get deleteCurrentInProgressGame =>
      'The game you want to delete is in progress. Do you really want to delete it?';

  @override
  String roundTotal(int number) {
    return 'Total: $number';
  }

  @override
  String get endGame => 'Finish';

  @override
  String winnerMessage(String playerName) {
    return '$playerName won the game';
  }

  @override
  String tiedWinnersMessage(String names) {
    return '$names tied for the win';
  }

  @override
  String skTiedEndMessage(String names) {
    return '$names are the Captains of the 7 Seas!';
  }

  @override
  String get namesAnd => 'and';

  @override
  String selectedGames(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count games selected',
      one: '1 game selected',
      zero: '0 game selected',
    );
    return '$_temp0';
  }

  @override
  String get endGameTitle => 'End of Game';

  @override
  String get endGameText => 'Are you sure you want to finish the game?';

  @override
  String editRound(int round) {
    return 'Edit Round $round';
  }

  @override
  String get fgAllowNegativeScore => 'Allow negative score';

  @override
  String gamesDeleted(int nbGames) {
    String _temp0 = intl.Intl.pluralLogic(
      nbGames,
      locale: localeName,
      other: '$nbGames games deleted',
      one: 'Game deleted',
      zero: '0',
    );
    return '$_temp0';
  }

  @override
  String get languageEnglish => 'English';

  @override
  String get languageFrench => 'French';

  @override
  String get prefLanguage => 'Language';

  @override
  String get fgEndScore => 'Score';

  @override
  String get fgEndScoreDefined => 'End Score';

  @override
  String get hilo => 'Hilo';

  @override
  String get noPlayers => 'No players';

  @override
  String get noFavorites => 'No favorites';

  @override
  String get noGames => 'No games played yet';

  @override
  String get players_error_notFound => 'This player do not exist anymore.';

  @override
  String get players_error_anotherError => 'An error has occurred.';

  @override
  String get players_error_empty => 'The name can not be empty.';

  @override
  String get players_error_duplicate => 'This name is already in use.';

  @override
  String get players_error_reserved => 'This name can not be used.';

  @override
  String players_error_tooLong(int maxLength) {
    return 'Up to $maxLength characters.';
  }
}
