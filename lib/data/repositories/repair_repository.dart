// lib/data/repositories/repair_repository.dart
import 'package:quikpair/core/services/api_service.dart';
import 'package:quikpair/data/models/repair_model.dart';

class RepairRepository {
  final ApiService _apiService = ApiService();

  // Get all repairs
  Future<List<RepairModel>> getRepairs({
    int page = 1,
    int limit = 20,
    String? status,
    String? customerId,
  }) async {
    try {
      final response = await _apiService.get(
        '/repairs',
        queryParameters: {
          'page': page,
          'limit': limit,
          if (status != null) 'status': status,
          if (customerId != null) 'customerId': customerId,
        },
      );

      final repairs = (response['data'] as List)
        .map((x) => RepairModel.fromJson(x))
        .toList();
      
      return repairs;
    } catch (e) {
      throw Exception('Failed to fetch repairs: $e');
    }
  }

  // Get repair by ID
  Future<RepairModel> getRepair(String repairId) async {
    try {
      final response = await _apiService.get('/repairs/$repairId');
      return RepairModel.fromJson(response['data']);
    } catch (e) {
      throw Exception('Failed to fetch repair: $e');
    }
  }

  // Create repair
  Future<RepairModel> createRepair(RepairModel repair) async {
    try {
      final response = await _apiService.post(
        '/repairs',
        data: repair.toJson(),
      );
      return RepairModel.fromJson(response['data']);
    } catch (e) {
      throw Exception('Failed to create repair: $e');
    }
  }

  // Update repair
  Future<RepairModel> updateRepair(
    String repairId,
    RepairModel repair,
  ) async {
    try {
      final response = await _apiService.put(
        '/repairs/$repairId',
        data: repair.toJson(),
      );
      return RepairModel.fromJson(response['data']);
    } catch (e) {
      throw Exception('Failed to update repair: $e');
    }
  }

  // Update repair status
  Future<RepairModel> updateRepairStatus(
    String repairId,
    String status,
  ) async {
    try {
      final response = await _apiService.put(
        '/repairs/$repairId/status',
        data: {'status': status},
      );
      return RepairModel.fromJson(response['data']);
    } catch (e) {
      throw Exception('Failed to update repair status: $e');
    }
  }

  // Delete repair
  Future<void> deleteRepair(String repairId) async {
    try {
      await _apiService.delete('/repairs/$repairId');
    } catch (e) {
      throw Exception('Failed to delete repair: $e');
    }
  }

  // Get repairs by customer
  Future<List<RepairModel>> getCustomerRepairs(String customerId) async {
    try {
      final response = await _apiService.get(
        '/customers/$customerId/repairs',
      );

      final repairs = (response['data'] as List)
        .map((x) => RepairModel.fromJson(x))
        .toList();
      
      return repairs;
    } catch (e) {
      throw Exception('Failed to fetch customer repairs: $e');
    }
  }

  // Get pending repairs
  Future<List<RepairModel>> getPendingRepairs() async {
    try {
      final response = await _apiService.get(
        '/repairs',
        queryParameters: {'status': 'pending'},
      );

      final repairs = (response['data'] as List)
        .map((x) => RepairModel.fromJson(x))
        .toList();
      
      return repairs;
    } catch (e) {
      throw Exception('Failed to fetch pending repairs: $e');
    }
  }
}
