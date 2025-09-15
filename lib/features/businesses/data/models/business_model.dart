import 'package:mini_business_app_assessment/core/utils/validators.dart';
import 'dart:convert';
import 'package:mini_business_app_assessment/features/businesses/domain/entities/business.dart';

class BusinessModel extends Business {
  BusinessModel({required super.id, required super.name, required super.location, required super.contact});

  factory BusinessModel.fromMap(Map<String, dynamic> map) {
    final name = (map['biz_name'] ?? map['name'] ?? '').toString().trim();
    final location = (map['bss_location'] ?? map['location'] ?? '').toString().trim();
    final contact = (map['contct_no'] ?? map['contact'] ?? '').toString().trim();

    if (!Validators.isNonEmpty(name)) {
      throw Exception('Invalid business name');
    }
    if (!Validators.isNonEmpty(location)) {
      throw Exception('Invalid business location');
    }
    if (!Validators.isValidPhone(contact)) {
      throw Exception('Invalid phone number');
    }

    final id = _generateId(name, location, contact);
    return BusinessModel(id: id, name: name, location: location, contact: contact);
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'location': location,
      'contact': contact,
    };
  }

  factory BusinessModel.fromJson(String source) => BusinessModel.fromMap(json.decode(source));

  static String _generateId(String a, String b, String c) {
    return '${a.hashCode}_${b.hashCode}_${c.hashCode}';
  }
}