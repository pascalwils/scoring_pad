import 'package:flutter/widgets.dart';

import '../../../data/models/game_player.dart';
import 'players_selection_state.dart';

class PlayersSelectionStateNotifier extends ValueNotifier<PlayersSelectionState> {
  PlayersSelectionStateNotifier() : super(PlayersSelectionState.initial());

  void addPlayer(String player) {
    final currentlyAvailableColorIndices = List<int>.from(value.availableColorIndices);
    final newPlayer = GamePlayer(name: player, colorIndex: currentlyAvailableColorIndices.removeAt(0));
    value = value.copyWith(
      selectedPlayers: [...value.selectedPlayers, newPlayer],
      availableColorIndices: currentlyAvailableColorIndices,
    );
  }

  void deletePlayer(int index) {
    // The lists of the previous state are not modified: they are copied first
    final currentlySelectedPlayers = List<GamePlayer>.from(value.selectedPlayers);
    final GamePlayer player = currentlySelectedPlayers.removeAt(index);
    value = value.copyWith(
      selectedPlayers: currentlySelectedPlayers,
      availableColorIndices: [...value.availableColorIndices, player.colorIndex],
    );
  }

  void reorderPlayers(int oldIndex, int newIndex) {
    if (oldIndex < newIndex) {
      newIndex -= 1;
    }

    final currentlySelectedPlayers = List<GamePlayer>.from(value.selectedPlayers);
    final GamePlayer item = currentlySelectedPlayers.removeAt(oldIndex);
    currentlySelectedPlayers.insert(newIndex, item);
    value = value.copyWith(selectedPlayers: currentlySelectedPlayers);
  }
}
