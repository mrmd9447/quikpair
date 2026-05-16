// lib/data/repositories/customer_repository.dart
import 'package:quikpair/core/services/api_service.dart';
import 'package:quikpair/data/models/customer_model.dart';

class CustomerRepository {
  final ApiService _apiService = ApiService();

  // Get all customers
  Future<List<CustomerModel>> getCustomers({
    int page = 1,
    int limit = 20,
    String? search,
  }) async {
    try {
      final response = await _apiService.get(
        '/customers',
        queryParameters: {
          'page': page,
          'limit': limit,
          if (search != null) 'search': search,
        },
      );

      final customers = (response['data'] as List)
        .map((x) => CustomerModel.fromJson(x))
        .toList();
      
      return customers;
    } catch (e) {
      throw Exception('Failed to fetch customers: $e');
    }
  }

  // Get customer by ID
  Future<CustomerModel> getCustomer(String customerId) async {
    try {
      final response = await _apiService.get('/customers/$customerId');
      return CustomerModel.fromJson(response['data']);
    } catch (e) {
      throw Exception('Failed to fetch customer: $e');
    }
  }

  // Create customer
  Future<CustomerModel> createCustomer(CustomerModel customer) async {
    try {
      final response = await _apiService.post(
        '/customers',
        data: customer.toJson(),
      );
      return CustomerModel.fromJson(response['data']);
    } catch (e) {
      throw Exception('Failed to create customer: $e');
    }
  }

  // Update customer
  Future<CustomerModel> updateCustomer(
    String customerId,
    CustomerModel customer,
  ) async {
    try {
      final response = await _apiService.put(
        '/customers/$customerId',
        data: customer.toJson(),
      );
      return CustomerModel.fromJson(response['data']);
    } catch (e) {
      throw Exception('Failed to update customer: $e');
    }
  }

  // Delete customer
  Future<void> deleteCustomer(String customerId) async {
    try {
      await _apiService.delete('/customers/$customerId');
    } catch (e) {
      throw Exception('Failed to delete customer: $e');
    }
  }

  // Search customers
  Future<List<CustomerModel>> searchCustomers(String query) async {
    try {
      final response = await _apiService.get(
        '/customers/search',
        queryParameters: {'q': query},
      );

      final customers = (response['data'] as List)
        .map((x) => CustomerModel.fromJson(x))
        .toList();
      
      return customers;
    } catch (e) {
      throw Exception('Failed to search customers: $e');
    }
  }
}
