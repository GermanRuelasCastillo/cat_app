import 'package:cat_app/core/errors/exceptions.dart';
import 'package:cat_app/core/errors/failures.dart';
import 'package:cat_app/data/models/cat_breed_model.dart';
import 'package:cat_app/data/repositories/cat_breeds_repository_impl.dart';
import 'package:cat_app/data/datasources/cat_breeds_remote_data_source.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';

import 'cat_test.mocks.dart';

@GenerateMocks([CatBreedsRemoteDataSource])
void main() {
  late CatBreedsRepositoryImpl repository;
  late MockCatBreedsRemoteDataSource mockRemoteDataSource;

  setUp(() {
    mockRemoteDataSource = MockCatBreedsRemoteDataSource();
    repository = CatBreedsRepositoryImpl(
      remoteDataSource: mockRemoteDataSource,
    );
  });

  group('getAllBreeds', () {
    final tCatBreedModel = CatBreedModel(
      id: '1',
      name: 'Test Breed',
      origin: 'Test Country',
    );
    final List<CatBreedModel> tBreedsList = [tCatBreedModel];

    test(
      'should return list of breeds when call to remote data source is successful',
      () async {
        // arrange
        when(
          mockRemoteDataSource.getAllBreeds(),
        ).thenAnswer((_) async => tBreedsList);

        // act
        final result = await repository.getAllBreeds();

        // assert
        verify(mockRemoteDataSource.getAllBreeds());
        expect(result, equals(Right(tBreedsList)));
      },
    );

    test(
      'should return ServerFailure when call to remote data source throws ServerException',
      () async {
        // arrange
        when(
          mockRemoteDataSource.getAllBreeds(),
        ).thenThrow(ServerException('Server error'));

        // act
        final result = await repository.getAllBreeds();

        // assert
        verify(mockRemoteDataSource.getAllBreeds());
        expect(result, equals(const Left(ServerFailure('Server error'))));
      },
    );

    test(
      'should return ConnectionFailure when call to remote data source throws ConnectionException',
      () async {
        // arrange
        when(
          mockRemoteDataSource.getAllBreeds(),
        ).thenThrow(ConnectionException('No connection'));

        // act
        final result = await repository.getAllBreeds();

        // assert
        verify(mockRemoteDataSource.getAllBreeds());
        expect(result, equals(const Left(ConnectionFailure('No connection'))));
      },
    );
  });

  group('searchBreeds', () {
    const tQuery = 'persian';
    final tCatBreedModel = CatBreedModel(
      id: '1',
      name: 'Persian',
      origin: 'Iran',
    );
    final List<CatBreedModel> tBreedsList = [tCatBreedModel];

    test('should return filtered list when search is successful', () async {
      // arrange
      when(
        mockRemoteDataSource.searchBreeds(any),
      ).thenAnswer((_) async => tBreedsList);

      // act
      final result = await repository.searchBreeds(tQuery);

      // assert
      verify(mockRemoteDataSource.searchBreeds(tQuery));
      expect(result, equals(Right(tBreedsList)));
    });
  });
}
