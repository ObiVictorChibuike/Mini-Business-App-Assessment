import 'package:hive/hive.dart';
import 'package:mini_business_app_assessment/core/local_storage/hive_boxes.dart';
import 'package:mini_business_app_assessment/features/businesses/data/datasources/businesses_remote_data_source.dart';
import 'package:mini_business_app_assessment/features/businesses/data/models/business_model.dart';
import 'package:mini_business_app_assessment/features/businesses/domain/entities/business.dart';

class BusinessesRepository {
  final BusinessesRemoteDataSource remote;
  final HiveInterface hive;

  BusinessesRepository({required this.remote, required this.hive});

  Future<List<Business>> getBusinesses({bool forceRefresh = false}) async {
    final box = await hive.openBox(HiveBoxes.businesses);
    try {
      if (!forceRefresh && box.isNotEmpty) {
        final raw = box.values.cast<Map>().toList();
        return raw.map((m) => BusinessModel.fromMap(Map<String, dynamic>.from(m))).toList();
      }
      final fetched = await remote.fetchBusinesses();
      await box.clear();
      for (final b in fetched) {
        if (b is BusinessModel) {
          await box.put(b.id, b.toMap());
        } else {
          final map = {
            'id': b.id,
            'name': b.name,
            'location': b.location,
            'contact': b.contact,
          };
          await box.put(b.id, map);
        }
      }
      return fetched;
    } catch (e) {
      if (box.isNotEmpty) {
        final raw = box.values.cast<Map>().toList();
        return raw.map((m) => BusinessModel.fromMap(Map<String, dynamic>.from(m))).toList();
      }
      rethrow;
    } finally {
      await box.close();
    }
  }
}