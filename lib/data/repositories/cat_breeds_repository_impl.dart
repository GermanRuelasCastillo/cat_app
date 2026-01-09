import 'package:cat_app/core/errors/exceptions.dart';
import 'package:cat_app/core/errors/failures.dart';
import 'package:cat_app/data/datasources/cat_breeds_remote_data_source.dart';
import 'package:cat_app/domain/entities/cat_breed.dart';
import 'package:cat_app/domain/repositories/breeds_repository.dart';
import 'package:dartz/dartz.dart';

class CatBreedsRepositoryImpl implements CatBreedsRepository {
  final CatBreedsRemoteDataSource remoteDataSource;

  CatBreedsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<CatBreed>>> getAllBreeds() async {
    try {
      final breeds = await remoteDataSource.getAllBreeds();
      return Right(breeds);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on ConnectionException catch (e) {
      return Left(ConnectionFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, List<CatBreed>>> searchBreeds(String query) async {
    try {
      final breeds = await remoteDataSource.searchBreeds(query);
      return Right(breeds);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on ConnectionException catch (e) {
      return Left(ConnectionFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }
}
