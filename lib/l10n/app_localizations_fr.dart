// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Feuille de score';

  @override
  String get players => 'Joueurs';

  @override
  String get skBid => 'Paris';

  @override
  String get skTricksWon => 'Plis gagnés';

  @override
  String get skBonusPoints => 'Points bonus';

  @override
  String get skStandard14s => '14 standard';

  @override
  String get skMermaidsCaptured => 'Sirènes capturées';

  @override
  String get skPiratesCaptured => 'Pirates capturés';

  @override
  String get skSkullKingCaptured => 'Skull King capturé';

  @override
  String get skLootEarned => 'Butins gagnés';

  @override
  String get skRascalBid => 'Pari de Rascal Le Flambeur';

  @override
  String get diceGames => 'Jeux de dés';

  @override
  String get cardGames => 'Jeux de cartes';

  @override
  String get boardGames => 'Jeux de société';

  @override
  String get skullking => 'Skull King';

  @override
  String get papayoo => 'Papayoo';

  @override
  String get prophecy => 'Prophétie';

  @override
  String get freeGames => 'Jeux personnalisés';

  @override
  String get newPlayer => 'Nouveau\njoueur';

  @override
  String get playerName => 'Nom du joueur';

  @override
  String get cancel => 'Annuler';

  @override
  String get add => 'Ajouter';

  @override
  String get update => 'Modifier';

  @override
  String get createNewGame => 'Créer une nouvelle partie';

  @override
  String get settings => 'Paramètres';

  @override
  String get playersList => 'Liste des joueurs';

  @override
  String get gamesList => 'Liste des parties';

  @override
  String get continueGame => 'Continuer';

  @override
  String get favoriteGames => 'Favoris';

  @override
  String get selectPlayers => 'Sélectionner les joueurs';

  @override
  String get emptyPlayerList => 'Sélectionner les joueurs pour cette partie';

  @override
  String get yes => 'Oui';

  @override
  String get no => 'Non';

  @override
  String get deletePlayer => 'Supprimer le joueur';

  @override
  String deletePlayerMessage(String playerName) {
    return 'Voulez-vous vraiment supprimer le joueur $playerName ? Cette opération est irréversible.';
  }

  @override
  String get gameCategories => 'Catégories de jeux';

  @override
  String get take5 => '6 qui prend !';

  @override
  String get theme => 'Thème';

  @override
  String get systemTheme => 'Valeur par défaut du système';

  @override
  String get lightTheme => 'Clair';

  @override
  String get darkTheme => 'Sombre';

  @override
  String get themeColor => 'Couleur';

  @override
  String get prefTitleAppearance => 'Apparence';

  @override
  String get ok => 'OK';

  @override
  String get rules => 'Règles';

  @override
  String get skModeRegular => 'Standard';

  @override
  String get skModeRegularSubTitle => 'Le nombre de cartes éprouvé';

  @override
  String get skModeEvenKeeled => 'Pas d\'impair';

  @override
  String get skModeEvenKeeledSubTitle => 'Deux tours de 2, 4, 6, 8 et 10 cartes par main';

  @override
  String get skModeSkipBrawl => 'Prêt au combat';

  @override
  String get skModeSkipBrawlSubTitle => 'Un tour de 6, 7, 8, 9 et 10 cartes par main';

  @override
  String get skModeSwiftNSalty => 'Attaque éclair';

  @override
  String get skModeSwiftNSaltySubTitle => 'Cinq tours de 5 cartes par main';

  @override
  String get skModeBroadside => 'Tir de barrage';

  @override
  String get skModeBroadsideSubTitle => 'Dix tours de 10 cartes par main';

  @override
  String get skModeWhirpool => 'Tourbillon';

  @override
  String get skModeWhirpoolSubTitle => 'Deux tours de 9, 7, 5, 3, 1 cartes par main';

  @override
  String get skLootCards => 'Cartes de butin';

  @override
  String get skGameMode => 'Mode de jeu';

  @override
  String get skAdvancedPirateAbilities => 'Capacités avancées des pirates';

  @override
  String get cardsSettings => 'Paramètres des cartes';

  @override
  String get gameSettings => 'Paramètres de jeu';

  @override
  String get scoreSettings => 'Paramètres de score';

  @override
  String get newGameWarningMessage =>
      'Une partie est en cours. Voulez-vous vraiment en créer une nouvelle ?\n(Vous pouvez toujours accéder aux parties inachevées dans la liste des parties)';

  @override
  String get warning => 'Avertissement';

  @override
  String get skPiratesCapturedEmoji => '⚔️ capturés';

  @override
  String get skStandard14sEmoji => '🟢🟡🟣 14';

  @override
  String get skBlack14Emoji => '⚫ 14';

  @override
  String get skBlack14 => '14 noir';

  @override
  String get skMermaidsCapturedEmoji => '🧜‍ capturées';

  @override
  String get skLootEarnedEmoji => '💰 gagnés';

  @override
  String get skSkullKingCapturedEmoji => '💀👑 capturé';

  @override
  String get appearance => 'Apparence';

  @override
  String get skEmojiBonusTypes => 'Emoji pour les bonus';

  @override
  String cards(int cardNumber) {
    String _temp0 = intl.Intl.pluralLogic(
      cardNumber,
      locale: localeName,
      other: 'Cartes : $cardNumber',
      one: 'Carte : 1',
      zero: 'Carte : 0',
    );
    return '$_temp0';
  }

  @override
  String get skRulesInitial => 'Initiales';

  @override
  String get skRulesSince2021 => 'Depuis 2021';

  @override
  String get skRules => 'Règles';

  @override
  String get skFreeAdjustment => 'Ajustement libre';

  @override
  String get pointsAbbr => 'pts';

  @override
  String roundNumber(int roundNumber) {
    return 'Tour $roundNumber';
  }

  @override
  String roundOnTotal(int roundNumber, int totalNumber) {
    return 'Tour $roundNumber/$totalNumber';
  }

  @override
  String get scoreboard => 'Scores';

  @override
  String get nextRound => 'Tour suivant';

  @override
  String get startNextRoundTitle => 'Passer au tour suivant';

  @override
  String get startNextRoundText =>
      'Vous pouvez modifier les tours précédents en appuyant sur l\'icône de flèche arrière.';

  @override
  String get disableNextRoundAlert => 'Désactiver l\'alerte \"Passer au prochain tour\"';

  @override
  String skEndMessage(String playerName) {
    return '$playerName est le Capitaine des 7 Mers !';
  }

  @override
  String get gameDeleted => 'Partie supprimée';

  @override
  String get undo => 'Annuler';

  @override
  String graphRoundTitle(int roundNumber) {
    return 'T$roundNumber';
  }

  @override
  String get noGamePlayed => 'Ce joueur n\'a pas encore joué de partie.';

  @override
  String get graphCurveShape => 'Forme de la courbe';

  @override
  String get graphCurveShapeCurved => 'Lissé';

  @override
  String get graphCurveShapeStraight => 'Droit';

  @override
  String get graphCurveShapeStep => 'Escalier';

  @override
  String get prefTitleGraph => 'Graphe';

  @override
  String playerStatWonGames(int count, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Parties gagnées: $count',
      one: 'Partie gagnée : 1',
      zero: 'Partie gagnée : 0',
    );
    return '$_temp0 / $total';
  }

  @override
  String playerStatScores(int scoreMax, int scoreMin) {
    return 'Score max / min : $scoreMax / $scoreMin';
  }

  @override
  String get playerRenameDialogTitle => 'Edititon impossible';

  @override
  String get playerDeleteDialogTitle => 'Suppression  impossible';

  @override
  String get playerRenameContent => 'Vous ne pouvez pas renommer un joueur pendant une partie.';

  @override
  String get playerDeleteContent => 'Vous ne pouvez pas supprimer un joueur pendant une partie.';

  @override
  String get about => 'A propos';

  @override
  String get appDescriptionLine1 => 'Cette application permet de comptabiliser les points de divers jeux.';

  @override
  String get appDescriptionLine2 =>
      'Plus besoin de feuille, crayon, calculatrice, l\'application vous permet de tout compter, à tous moments.';

  @override
  String get aboutOpenSourceLicenses => 'Licences Open Source';

  @override
  String get aboutViewReadme => 'Ouvrir Readme';

  @override
  String get aboutErrorReport => 'Rapport d\'erreurs';

  @override
  String get aboutErrorReportNone => 'Aucune erreur enregistrée';

  @override
  String aboutErrorReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count erreurs enregistrées, appuyer pour les partager',
      one: '1 erreur enregistrée, appuyer pour la partager',
    );
    return '$_temp0';
  }

  @override
  String get aboutErrorReportDelete => 'Supprimer le rapport d\'erreurs';

  @override
  String get aboutErrorReportDeleteMessage =>
      'Voulez-vous vraiment supprimer les erreurs enregistrées ? Cette opération est irréversible.';

  @override
  String get errorReportPromptTitle => 'Un problème a été détecté';

  @override
  String get errorReportPromptMessage =>
      'L\'application a rencontré une erreur depuis votre dernier rapport. Voulez-vous envoyer le rapport par mail pour aider à la corriger ?';

  @override
  String get errorReportPromptLater => 'Plus tard';

  @override
  String get errorReportPromptSend => 'Envoyer';

  @override
  String aboutVersion(String version, String build) {
    return 'Version $version, build n°$build';
  }

  @override
  String get skRascalScoreMode => 'Score selon Rascal';

  @override
  String get skRascalCannonball => 'Chevrotine + boulet de canon';

  @override
  String get skGrapeshot => 'Chevrotine';

  @override
  String get skCannonball => 'Boulet de canon';

  @override
  String get noRulesForThisGame => 'Pas de règles pour ce jeu.';

  @override
  String get freeGame => 'Jeu personnalisé';

  @override
  String get skMaxNbCards => 'Nombre de cartes maximum';

  @override
  String get skMaxNbCardsMessage =>
      'Avec autant de joueurs, le jeu peut ne pas suffire pour les derniers tours. Choisissez le nombre maximum de cartes distribuées à chaque joueur.';

  @override
  String get sk2025ExpansionPack => 'Extension 2025';

  @override
  String get skFirstMateCaptured => 'Second capturé';

  @override
  String get skExpansion7sCaptured => '7 capturés';

  @override
  String get skFirstMateCapturedEmoji => 'Second capturé';

  @override
  String get skExpansion7sCapturedEmoji => '7️⃣ capturés';

  @override
  String get skExpansion8sCaptured => '8 capturés';

  @override
  String get skExpansion8sCapturedEmoji => '8️⃣ capturés';

  @override
  String get skSeaMonstersCaptured => 'Léviathans capturés';

  @override
  String get skSeaMonstersCapturedEmoji => '🦑🐋🪼 capturés';

  @override
  String get fgMaxScore => 'Score';

  @override
  String get fgHighScoreWin => 'Le score le plus haut gagne';

  @override
  String get fgMaxScoreDefined => 'Score par tour';

  @override
  String get rounds => 'Tours';

  @override
  String tricks(int trickNumber) {
    return 'Plis : $trickNumber';
  }

  @override
  String get deleteCurrentInProgressGame =>
      'La partie que vous voulez supprimer est en cours. Voulez-vous réellement la supprimer ?';

  @override
  String roundTotal(int number) {
    return 'Total : $number';
  }

  @override
  String get endGame => 'Terminer';

  @override
  String winnerMessage(String playerName) {
    return '$playerName a gagné la partie';
  }

  @override
  String tiedWinnersMessage(String names) {
    return '$names ont gagné la partie ex æquo';
  }

  @override
  String skTiedEndMessage(String names) {
    return '$names sont les Capitaines des 7 Mers !';
  }

  @override
  String get namesAnd => 'et';

  @override
  String selectedGames(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count parties selectionnées',
      one: '1 partie selectionnée',
      zero: '0 selectionnée',
    );
    return '$_temp0';
  }

  @override
  String get endGameTitle => 'Fin de partie';

  @override
  String get endGameText => 'Êtes-vous sûr de vouloir finir la partie ?';

  @override
  String editRound(int round) {
    return 'Édition du tour $round';
  }

  @override
  String get fgAllowNegativeScore => 'Permettre les scores négatifs';

  @override
  String gamesDeleted(int nbGames) {
    String _temp0 = intl.Intl.pluralLogic(
      nbGames,
      locale: localeName,
      other: '$nbGames parties supprimées',
      one: 'Partie supprimée',
      zero: 'Card: 0',
    );
    return '$_temp0';
  }

  @override
  String get languageEnglish => 'Anglais';

  @override
  String get languageFrench => 'Français';

  @override
  String get prefLanguage => 'Langue';

  @override
  String get fgEndScore => 'Score';

  @override
  String get fgEndScoreDefined => 'Score de fin';

  @override
  String get hilo => 'Hilo';

  @override
  String get noPlayers => 'Pas de joueurs';

  @override
  String get noFavorites => 'Pas de favoris';

  @override
  String get noGames => 'Pas encore de parties jouées';

  @override
  String get players_error_notFound => 'Ce joueur n\'existe plus.';

  @override
  String get players_error_anotherError => 'Une erreur est survenue.';

  @override
  String get players_error_empty => 'Le nom ne peut être vide.';

  @override
  String get players_error_duplicate => 'Ce nom est déjà utilisé.';

  @override
  String get players_error_reserved => 'Ce nom ne peut pas être utilisé.';

  @override
  String players_error_tooLong(int maxLength) {
    return '$maxLength caractères maximum. ';
  }
}
