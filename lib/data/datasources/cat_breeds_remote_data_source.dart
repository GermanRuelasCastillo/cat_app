import 'package:cat_app/core/constants/api_constants.dart';
import 'package:cat_app/core/errors/exceptions.dart';
import 'package:cat_app/core/http/http.dart';
import 'package:cat_app/data/models/cat_breed_model.dart';
import 'package:dio/dio.dart';

abstract class CatBreedsRemoteDataSource {
  Future<List<CatBreedModel>> getAllBreeds();
  Future<List<CatBreedModel>> searchBreeds(String query);
}

class CatBreedsRemoteDataSourceImpl implements CatBreedsRemoteDataSource {
  final HttpClient httpClient;

  CatBreedsRemoteDataSourceImpl({required this.httpClient});

  @override
  Future<List<CatBreedModel>> getAllBreeds() async {
    try {
      final response = await httpClient.dio.get(ApiConstants.breedsEndpoint);

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = response.data;
        return jsonList.map((json) => CatBreedModel.fromJson(json)).toList();
      } else {
        throw ServerException('Failed to load breeds: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.sendTimeout) {
        throw ConnectionException('Connection timeout');
      } else if (e.type == DioExceptionType.connectionError) {
        throw ConnectionException('No internet connection');
      } else {
        throw ServerException(e.message ?? 'Unknown error');
      }
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }

  @override
  Future<List<CatBreedModel>> searchBreeds(String query) async {
    try {
      final allBreeds = await getAllBreeds();

      if (query.isEmpty) {
        return allBreeds;
      }

      final filteredBreeds = allBreeds.where((breed) {
        final nameLower = breed.name.toLowerCase();
        final queryLower = query.toLowerCase();
        return nameLower.contains(queryLower);
      }).toList();

      return filteredBreeds;
    } catch (e) {
      if (e is ServerException || e is ConnectionException) {
        rethrow;
      }
      throw ServerException('Error searching breeds: $e');
    }
  }
}
