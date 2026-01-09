import 'package:bloc/bloc.dart';
import 'package:cat_app/core/usecases/usecase.dart';
import 'package:cat_app/domain/usecases/get_all_breeds.dart';
import 'package:cat_app/domain/usecases/search_breeds.dart';
import 'package:cat_app/presentation/blocs/CatBreeds/cat_breeds_event.dart';
import 'package:cat_app/presentation/blocs/CatBreeds/cat_breeds_state.dart';

class CatBreedsBloc extends Bloc<CatBreedsEvent, CatBreedsState> {
  final GetAllBreeds getAllBreeds;
  final SearchBreeds searchBreeds;

  CatBreedsBloc({required this.getAllBreeds, required this.searchBreeds})
    : super(const CatBreedsInitial()) {
    on<LoadBreedsEvent>(_onLoadBreeds);
    on<SearchBreedsEvent>(_onSearchBreeds);
    on<ClearSearchEvent>(_onClearSearch);
  }

  Future<void> _onLoadBreeds(
    LoadBreedsEvent event,
    Emitter<CatBreedsState> emit,
  ) async {
    emit(const CatBreedsLoading());

    final result = await getAllBreeds(const NoParams());

    result.fold(
      (failure) => emit(CatBreedsError(failure.message)),
      (breeds) => emit(CatBreedsLoaded(breeds: breeds, filteredBreeds: breeds)),
    );
  }

  Future<void> _onSearchBreeds(
    SearchBreedsEvent event,
    Emitter<CatBreedsState> emit,
  ) async {
    if (state is CatBreedsLoaded) {
      final currentState = state as CatBreedsLoaded;

      if (event.query.isEmpty) {
        emit(
          currentState.copyWith(
            filteredBreeds: currentState.breeds,
            searchQuery: '',
          ),
        );
        return;
      }

      final result = await searchBreeds(SearchParams(query: event.query));

      result.fold(
        (failure) => emit(CatBreedsError(failure.message)),
        (filteredBreeds) => emit(
          currentState.copyWith(
            filteredBreeds: filteredBreeds,
            searchQuery: event.query,
          ),
        ),
      );
    }
  }

  Future<void> _onClearSearch(
    ClearSearchEvent event,
    Emitter<CatBreedsState> emit,
  ) async {
    if (state is CatBreedsLoaded) {
      final currentState = state as CatBreedsLoaded;
      emit(
        currentState.copyWith(
          filteredBreeds: currentState.breeds,
          searchQuery: '',
        ),
      );
    }
  }
}
