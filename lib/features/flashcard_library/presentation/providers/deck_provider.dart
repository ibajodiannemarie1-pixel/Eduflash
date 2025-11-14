import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:state_notifier/state_notifier.dart';
import 'package:riverpod/riverpod.dart';
import 'package:hive/hive.dart';

import '../../data/datasources/deck_local_data_source.dart';
import '../../data/datasources/deck_local_data_source_impl.dart';
import '../../data/models/deck_model.dart';
import '../../data/repositories/deck_repository_impl.dart';
import '../../../../core/error/failure.dart';

// NOTE: open your Hive box for Deck in main.dart (or before ProviderScope)
// and override `deckBoxProvider` with the opened Box<Deck> instance.

/// Provider for the Hive `Box<Deck>`.
///
/// This intentionally throws by default so you are forced to provide a
/// real box via ProviderScope.overrideWithValue (see instructions below).
final deckBoxProvider = Provider<Box<Deck>>((ref) {
  throw UnimplementedError(
      'Provide a Box<Deck> by overriding `deckBoxProvider` in ProviderScope');
});

/// Local data source provider which uses the Hive box implementation.
final deckLocalDataSourceProvider = Provider<DeckLocalDataSource>((ref) {
  final box = ref.watch(deckBoxProvider);
  return DeckLocalDataSourceImpl(deckBox: box);
});

/// Repository provider (exposes the abstract `DeckRepository` interface).
final deckRepositoryProvider = Provider<DeckRepository>((ref) {
  final local = ref.watch(deckLocalDataSourceProvider);
  return DeckRepositoryImpl(localDataSource: local);
});

// ---------------------- State & Notifier ----------------------

class DeckState {
  final List<Deck> decks;
  final bool isLoading;
  final String? error;

  const DeckState({this.decks = const [], this.isLoading = false, this.error});

  DeckState copyWith({List<Deck>? decks, bool? isLoading, String? error}) {
    return DeckState(
      decks: decks ?? this.decks,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class DeckNotifier extends StateNotifier<DeckState> {
  final DeckRepository _repository;

  DeckNotifier(this._repository) : super(const DeckState());

  /// Load all decks from repository
  Future<void> loadAllDecks() async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _repository.getAllDecks();
    result.fold((Failure f) {
      state = state.copyWith(isLoading: false, error: f.message);
    }, (List<Deck> decks) {
      state = state.copyWith(isLoading: false, decks: decks);
    });
  }

  Future<void> createDeck(Deck deck) async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _repository.createDeck(deck);
    result.fold((Failure f) {
      state = state.copyWith(isLoading: false, error: f.message);
    }, (Deck created) {
      final updated = List<Deck>.from(state.decks)..insert(0, created);
      state = state.copyWith(isLoading: false, decks: updated);
    });
  }

  Future<void> updateDeck(Deck deck) async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _repository.updateDeck(deck);
    result.fold((Failure f) {
      state = state.copyWith(isLoading: false, error: f.message);
    }, (Deck updatedDeck) {
      final updated = state.decks.map((d) => d.id == updatedDeck.id ? updatedDeck : d).toList();
      state = state.copyWith(isLoading: false, decks: updated);
    });
  }

  Future<void> deleteDeck(String id) async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _repository.deleteDeck(id);
    result.fold((Failure f) {
      state = state.copyWith(isLoading: false, error: f.message);
    }, (_) {
      final updated = state.decks.where((d) => d.id != id).toList();
      state = state.copyWith(isLoading: false, decks: updated);
    });
  }
}

/// A simple provider that exposes the DeckNotifier instance.
///
/// Note: If you prefer the `StateNotifierProvider` API, you can switch to
/// `StateNotifierProvider<DeckNotifier, DeckState>` when your analyzer
/// environment resolves Riverpod symbols correctly. For now we expose the
/// notifier itself so callers can read the notifier and listen to its state
/// via `.state`.
final deckNotifierProvider = Provider<DeckNotifier>((ref) {
  final repo = ref.watch(deckRepositoryProvider);
  return DeckNotifier(repo);
});
