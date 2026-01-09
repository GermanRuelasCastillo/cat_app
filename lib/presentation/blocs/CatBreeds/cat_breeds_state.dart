import 'package:cat_app/domain/entities/cat_breed.dart';
import 'package:equatable/equatable.dart';

abstract class CatBreedsState extends Equatable {
  const CatBreedsState();

  @override
  List<Object?> get props => [];
}

class CatBreedsInitial extends CatBreedsState {
  const CatBreedsInitial();
}

class CatBreedsLoading extends CatBreedsState {
  const CatBreedsLoading();
}

class CatBreedsLoaded extends CatBreedsState {
  final List<CatBreed> breeds;
  final List<CatBreed> filteredBreeds;
  final String searchQuery;

  const CatBreedsLoaded({
    required this.breeds,
    required this.filteredBreeds,
    this.searchQuery = '',
  });

  @override
  List<Object?> get props => [breeds, filteredBreeds, searchQuery];

  CatBreedsLoaded copyWith({
    List<CatBreed>? breeds,
    List<CatBreed>? filteredBreeds,
    String? searchQuery,
  }) {
    return CatBreedsLoaded(
      breeds: breeds ?? this.breeds,
      filteredBreeds: filteredBreeds ?? this.filteredBreeds,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

class CatBreedsError extends CatBreedsState {
  final String message;

  const CatBreedsError(this.message);

  @override
  List<Object?> get props => [message];
}
