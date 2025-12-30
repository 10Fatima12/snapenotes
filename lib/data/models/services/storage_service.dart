import 'package:hive/hive.dart';
import '../../../data/models/extracted_data_model.dart';

class StorageService {
  static const String _boxName = 'extracted_data';

  Box<ExtractedDataModel> get _box => Hive.box<ExtractedDataModel>(_boxName);

  // Save extracted data
  Future<void> saveData(ExtractedDataModel data) async {
    await _box.put(data.id, data);
  }

  // Get all data
  List<ExtractedDataModel> getAllData() {
    return _box.values.toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  // Get data by ID
  ExtractedDataModel? getDataById(String id) {
    return _box.get(id);
  }

  // Delete data by ID
  Future<void> deleteData(String id) async {
    await _box.delete(id);
  }

  // Clear all data
  Future<void> clearAllData() async {
    await _box.clear();
  }

  // Get data count
  int getDataCount() {
    return _box.length;
  }

  // Search data
  List<ExtractedDataModel> searchData(String query) {
    return _box.values
        .where((data) =>
        data.content.toLowerCase().contains(query.toLowerCase()))
        .toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }
}