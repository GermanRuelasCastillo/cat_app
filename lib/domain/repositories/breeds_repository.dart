import 'package:cat_app/core/errors/failures.dart';
import 'package:cat_app/domain/entities/cat_breed.dart';
import 'package:dartz/dartz.dart';

abstract class CatBreedsRepository {
  Future<Either<Failure, List<CatBreed>>> getAllBreeds();
  Future<Either<Failure, List<CatBreed>>> searchBreeds(String query);
}
