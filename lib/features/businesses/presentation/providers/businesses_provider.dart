import 'package:flutter/foundation.dart';
import 'package:mini_business_app_assessment/features/businesses/domain/entities/business.dart';
import 'package:mini_business_app_assessment/features/businesses/repository/businesses_repository.dart';

enum LoadState { idle, loading, success, empty, error }

class BusinessesProvider extends ChangeNotifier {
  final BusinessesRepository repo;

  BusinessesProvider({required this.repo});

  List<Business> _businesses = [];
  List<Business> get businesses => _businesses;
  LoadState _state = LoadState.idle;
  LoadState get state => _state;
  String? _error;
  String? get error => _error;

  Future<void> load({bool forceRefresh = false}) async {
    _state = LoadState.loading;
    _error = null;
    notifyListeners();
    try {
      final result = await repo.getBusinesses(forceRefresh: forceRefresh);
      _businesses = result;
      if (_businesses.isEmpty) {
        _state = LoadState.empty;
      } else {
        _state = LoadState.success;
      }
    } catch (e) {
      _state = LoadState.error;
      _error = e.toString();
    }
    notifyListeners();
  }
}