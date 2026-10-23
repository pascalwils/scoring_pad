import '../../../data/models/game_player.dart';
import '../../../data/models/player.dart';
import '../../app_color_schemes.dart';

class PlayersSelectionState {
  final List<GamePlayer> selectedPlayers;
  final List<int> availableColorIndices;

  PlayersSelectionState({required this.selectedPlayers, required this.availableColorIndices});

  PlayersSelectionState copyWith({
    List<GamePlayer>? selectedPlayers,
    List<Player>? availablePlayers,
    List<int>? availableColorIndices,
  }) {
    return PlayersSelectionState(
      selectedPlayers: selectedPlayers ?? this.selectedPlayers,
      availableColorIndices: availableColorIndices ?? this.availableColorIndices,
    );
  }

  factory PlayersSelectionState.initial() => PlayersSelectionState(
    selectedPlayers: List<GamePlayer>.empty(),
    availableColorIndices: List<int>.generate(getNbColorsInPalette(), (index) => index, growable: true),
  );

  bool isValid({required int minPlayers, required int maxPlayers}) {
    return selectedPlayers.length >= minPlayers && selectedPlayers.length <= maxPlayers;
  }

  bool contains(Player player) {
    return selectedPlayers.any((e) => e.name == player.name);
  }
}
