import 'package:scoring_pad/game_engines/game_params.dart';
import 'package:scoring_pad/game_engines/take5_game_engine.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scoring_pad/data/models/game_player.dart';
import 'package:scoring_pad/data/models/game_type.dart';
import 'package:scoring_pad/data/models/standard/standard_game.dart';
import 'package:scoring_pad/domain/use_cases/resume_game.dart';
import 'package:scoring_pad/domain/use_cases/start_game.dart';
import 'package:scoring_pad/ui/managers/current_game_manager.dart';
import 'package:scoring_pad/ui/managers/games_manager.dart';

import '../../helpers/fakes.dart';

const _players = [GamePlayer(name: "toto", colorIndex: 0), GamePlayer(name: "titi", colorIndex: 1)];

StandardGame _game(int id, {bool finished = true}) => Take5GameEngine()
    .createGame(GameParams(players: _players))
    .copyWith(startTime: DateTime.fromMillisecondsSinceEpoch(id), finished: finished);

void main() {
  group('GamesManager', () {
    late FakeGamesRepository repository;
    late GamesManager manager;

    setUp(() async {
      repository = FakeGamesRepository();
      for (final id in [1, 2, 3]) {
        await repository.saveGame(_game(id));
      }
      manager = GamesManager(repository);
      await manager.loadAllGames.runAsync();
    });

    test('removed games leave the list immediately and the storage', () async {
      final removal = manager.removeGames([_game(1), _game(2)]);

      // Synchronous: a swiped item must be gone in the same frame
      expect(manager.games.map((g) => g.getStartTime().millisecondsSinceEpoch), [3]);

      await removal;
      expect((await repository.getAll()).map((g) => g.getKey()), ['3']);
    });

    test('undo restores the last removal', () async {
      await manager.removeGames([_game(1)]);
      await manager.removeGames([_game(2)]);
      expect(manager.canUndo, isTrue);

      await manager.undoRemove();
      expect(manager.games.map((g) => g.getKey()).toSet(), {'2', '3'});

      await manager.undoRemove();
      expect(manager.games.map((g) => g.getKey()).toSet(), {'1', '2', '3'});
      expect(manager.canUndo, isFalse);
    });

    test('undo without removal does nothing', () async {
      await manager.undoRemove();
      expect(manager.games, hasLength(3));
    });

    test('removing unknown games cannot be undone', () async {
      await manager.removeGames([_game(42)]);
      expect(manager.canUndo, isFalse);
    });
  });

  group('opening a game of the history', () {
    late FakeCurrentGameRepository currentRepository;
    late FakeGamesRepository gamesRepository;
    late CurrentGameManager manager;

    setUp(() {
      currentRepository = FakeCurrentGameRepository();
      gamesRepository = FakeGamesRepository();
      manager = CurrentGameManager(
        currentRepository,
        gamesRepository,
        StartGame(currentRepository),
        ResumeGame(currentRepository),
      );
    });

    Future<void> startGameInProgress() async {
      await manager.startGame.runAsync(StartGameParams(GameType.take5, GameParams(players: _players)));
    }

    test('viewing a finished game does not touch the current game slot', () async {
      final finished = _game(10);

      await manager.viewFinishedGame(finished);

      expect(manager.currentGame.value!.game, finished);
      expect(manager.currentGame.value!.isInProgress(), isFalse);
      expect(currentRepository.state, isNull);
    });

    test('viewing a finished game moves the game in progress to the history', () async {
      await startGameInProgress();
      final inProgress = manager.currentGame.value!.game!;

      await manager.viewFinishedGame(_game(10));

      final saved = await gamesRepository.getAll();
      expect(saved, hasLength(1));
      expect(saved.single, inProgress);
      expect(saved.single.isFinished(), isFalse);
      expect(currentRepository.state, isNull);
    });

    test('resuming a game moves the game in progress to the history', () async {
      await startGameInProgress();
      final inProgress = manager.currentGame.value!.game!;
      final toResume = _game(10, finished: false);

      await manager.resumeGame.runAsync(toResume);

      expect(manager.currentGame.value!.game, toResume);
      expect(currentRepository.state!.game, toResume);
      expect((await gamesRepository.getAll()).single, inProgress);
    });

    test('resuming the game already in progress archives nothing', () async {
      await startGameInProgress();
      final inProgress = manager.currentGame.value!.game!;

      await manager.resumeGame.runAsync(inProgress);

      expect(await gamesRepository.getAll(), isEmpty);
      expect(currentRepository.state!.game, inProgress);
    });

    test('a game in the slot but not loaded yet is archived too', () async {
      await startGameInProgress();
      final inProgress = manager.currentGame.value!.game!;
      manager.currentGame.value = null; // like right after the app start

      await manager.viewFinishedGame(_game(10));

      expect((await gamesRepository.getAll()).single, inProgress);
    });
  });
}
