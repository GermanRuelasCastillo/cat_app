import 'package:cat_app/core/errors/failures.dart';
import 'package:cat_app/core/usecases/usecase.dart';
import 'package:cat_app/domain/entities/cat_breed.dart';
import 'package:cat_app/domain/repositories/breeds_repository.dart';
import 'package:dartz/dartz.dart';

class GetAllBreeds implements UseCase<List<CatBreed>, NoParams> {
  final CatBreedsRepository repository;

  GetAllBreeds(this.repository);

  @override
  Future<Either<Failure, List<CatBreed>>> call(NoParams noParams) async {
    return await repository.getAllBreeds();
  }
}
