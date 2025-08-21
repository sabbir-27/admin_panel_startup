import 'dart:developer'; // log এর জন্য
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart'; // Response এর জন্য

import '../../../models/api_response.dart';
import '../../../models/order.dart';
import '../../../services/http_services.dart';
import '../../../core/data/data_provider.dart';
import '../../../utility/snack_bar_helper.dart';
import '../../../utility/api_response.dart';

class OrderProvider extends ChangeNotifier {
  HttpService service = HttpService();
  final DataProvider _dataProvider;
  final orderFormKey = GlobalKey<FormState>();
  TextEditingController trackingUrlCtrl = TextEditingController();
  String selectedOrderStatus = 'pending';
  Order? orderForUpdate;

  OrderProvider(this._dataProvider);

  /// Update Order
  Future<void> updateOrder() async {
    try {
      if (orderForUpdate != null) {
        Map<String, dynamic> order = {
          'trackingUrl': trackingUrlCtrl.text, // বানান ঠিক
          'orderStatus': selectedOrderStatus,
        };

        final response = await service.updateItem(
          endpointUrl: 'orders',
          itemData: order,
          itemId: orderForUpdate?.sId ?? '',
        );

        if (response.isOk) {
          ApiResponse apiResponse =
          ApiResponse.fromJson(response.body, null);

          if (apiResponse.success == true) {
            SnackBarHelper.showSuccessSnackBar('${apiResponse.message}');
            log('Order updated');
            _dataProvider.getAllOrders();
          } else {
            SnackBarHelper.showErrorSnackBar(
              'Failed to update order: ${apiResponse.message}',
            );
          }
        } else {
          SnackBarHelper.showErrorSnackBar(
            'Error: ${response.body?['message'] ?? response.statusText}',
          );
        }
      } else {
        SnackBarHelper.showErrorSnackBar('No order selected to update!');
      }
    } catch (e) {
      print(e);
      SnackBarHelper.showErrorSnackBar('An error occurred: $e');
      rethrow;
    }
  }

  /// Delete Order
  Future<void> deleteOrder(Order order) async {
    try {
      Response response = await service.deleteItem(
        endpointUrl: 'orders',
        itemId: order.sId ?? '',
      );

      if (response.isOk) {
        ApiResponse apiResponse =
        ApiResponse.fromJson(response.body, null);

        if (apiResponse.success == true) {
          SnackBarHelper.showSuccessSnackBar('Order Deleted Successfully');
          log('Order deleted');
          _dataProvider.getAllOrders();
        }
      } else {
        SnackBarHelper.showErrorSnackBar(
          'Error: ${response.body?['message'] ?? response.statusText}',
        );
      }
    } catch (e) {
      print(e);
      rethrow;
    }
  }

  /// Refresh UI
  void updateUI() {
    notifyListeners();
  }
}
