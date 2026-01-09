import 'package:equatable/equatable.dart';

abstract class CatBreedsEvent extends Equatable {
  const CatBreedsEvent();

  @override
  List<Object?> get props => [];
}

class LoadBreedsEvent extends CatBreedsEvent {
  const LoadBreedsEvent();
}

class SearchBreedsEvent extends CatBreedsEvent {
  final String query;

  const SearchBreedsEvent(this.query);

  @override
  List<Object?> get props => [query];
}

class ClearSearchEvent extends CatBreedsEvent {
  const ClearSearchEvent();
}
