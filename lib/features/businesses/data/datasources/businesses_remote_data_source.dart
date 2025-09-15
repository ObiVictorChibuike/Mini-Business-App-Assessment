import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:mini_business_app_assessment/features/businesses/data/models/business_model.dart';
import 'package:mini_business_app_assessment/features/businesses/domain/entities/business.dart';

abstract class BusinessesRemoteDataSource {
  Future<List<Business>> fetchBusinesses();
}

class BusinessesRemoteDataSourceImpl implements BusinessesRemoteDataSource {
  final Dio dio;

  BusinessesRemoteDataSourceImpl(this.dio);

  @override
  Future<List<Business>> fetchBusinesses() async {
    final resp = await dio.get('http://local.assets/businesses');
    if (resp.statusCode == 200) {
      final data = resp.data;
      final list = data is String ? jsonDecode(data) : data;
      if (list is List) {
        final out = <Business>[];
        for (final item in list) {
          try {
            final model = BusinessModel.fromMap(Map<String, dynamic>.from(item));
            out.add(model);
          } catch (e) {
            continue;
          }
        }
        return out;
      } else {
        throw Exception('Unexpected payload');
      }
    } else {
      throw Exception('Failed to load');
    }
  }
}