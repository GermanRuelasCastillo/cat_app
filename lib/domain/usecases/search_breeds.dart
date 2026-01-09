import 'package:cat_app/core/errors/failures.dart';
import 'package:cat_app/core/usecases/usecase.dart';
import 'package:cat_app/domain/entities/cat_breed.dart';
import 'package:cat_app/domain/repositories/breeds_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

class SearchBreeds implements UseCase<List<CatBreed>, SearchParams> {
  final CatBreedsRepository repository;

  SearchBreeds(this.repository);

  @override
  Future<Either<Failure, List<CatBreed>>> call(SearchParams params) async {
    return await repository.searchBreeds(params.query);
  }
}

class SearchParams extends Equatable {
  final String query;

  const SearchParams({required this.query});

  @override
  List<Object?> get props => [query];
}
