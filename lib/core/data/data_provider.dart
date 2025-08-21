import '../../models/api_response.dart';
import '../../models/coupon.dart';
import '../../models/my_notification.dart';
import '../../models/order.dart';
import '../../models/poster.dart';
import '../../models/product.dart';
import '../../models/variant_type.dart';
import '../../services/http_services.dart';
import '../../utility/snack_bar_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart' hide Category;
import 'package:get/get.dart';
import '../../../models/category.dart';
import '../../models/brand.dart';
import '../../models/sub_category.dart';
import '../../models/variant.dart';

class DataProvider extends ChangeNotifier {
  HttpService service = HttpService();

  List<Category> _allCategories = [];
  List<Category> _filteredCategories = [];
  List<Category> get categories => _filteredCategories;

  List<SubCategory> _allSubCategories = [];
  List<SubCategory> _filteredSubCategories = [];

  List<SubCategory> get subCategories => _filteredSubCategories;

  List<Brand> _allBrands = [];
  List<Brand> _filteredBrands = [];
  List<Brand> get brands => _filteredBrands;

  List<VariantType> _allVariantTypes = [];
  List<VariantType> _filteredVariantTypes = [];
  List<VariantType> get variantTypes => _filteredVariantTypes;

  List<Variant> _allVariants = [];
  List<Variant> _filteredVariants = [];
  List<Variant> get variants => _filteredVariants;

  List<Product> _allProducts = [];
  List<Product> _filteredProducts = [];
  List<Product> get products => _filteredProducts;

  List<Coupon> _allCoupons = [];
  List<Coupon> _filteredCoupons = [];
  List<Coupon> get coupons => _filteredCoupons;

  List<Poster> _allPosters = [];
  List<Poster> _filteredPosters = [];
  List<Poster> get posters => _filteredPosters;

  List<Order> _allOrders = [];
  List<Order> _filteredOrders = [];
  List<Order> get orders => _filteredOrders;

  List<MyNotification> _allNotifications = [];
  List<MyNotification> _filteredNotifications = [];
  List<MyNotification> get notifications => _filteredNotifications;

  DataProvider() {
    getAllProduct();
    getAllCategory();
    getAllSubCategory();
    getAllBrands();
    getAllVariantTypes();
    getAllVariant();
    getAllPosters();
    getAllCoupons();
    getAllOrders();
    getAllNotifications();
  }

  Future<List<Category>> getAllCategory({bool showSnack = false}) async {
    try {
      Response response = await service.getItems(endpointUrl: 'categories');
      if (response.isOk) {
        ApiResponse<List<Category>> apiResponse = ApiResponse<List<Category>>.fromJson(
          response.body,
              (json) => (json as List).map((item) => Category.fromJson(item)).toList(),
        );
        _allCategories = apiResponse.data ?? [];
        _filteredCategories = List.from(_allCategories); // Initialize filtered list with all data
        notifyListeners();
        if (showSnack) SnackBarHelper.showSuccessSnackBar(apiResponse.message);
      }
    } catch (e) {
      if (showSnack) SnackBarHelper.showErrorSnackBar(e.toString());
      rethrow;
    }
    return _filteredCategories;
  }

void filteredCategories (String keyword){
    if(keyword.isEmpty) {
      _filteredCategories = List.from(_allCategories);
    }else{
      final lowerKeyword=keyword.toLowerCase();
      _filteredCategories= _allCategories.where((category){
        return (category.name ?? '').toLowerCase().contains(lowerKeyword);
      }).toList();
    }
    notifyListeners();
}

  Future<List<SubCategory>> getAllSubCategory({bool showSnack = false}) async {
    try {
      Response response = await service.getItems(endpointUrl: 'subcategories');
      if (response.isOk) {
        ApiResponse<List<SubCategory>> apiResponse = ApiResponse<List<SubCategory>>.fromJson(
          response.body,
              (json) => (json as List).map((item) => SubCategory.fromJson(item)).toList(),
        );
        _allSubCategories = apiResponse.data ?? [];
        _filteredSubCategories = List.from(_allSubCategories); // Initialize filtered list with all data
        notifyListeners();
        if (showSnack) SnackBarHelper.showSuccessSnackBar(apiResponse.message);
      }
    } catch (e) {
      if (showSnack) SnackBarHelper.showErrorSnackBar(e.toString());
      rethrow;
    }
    return _filteredSubCategories;
  }

  void filteredSubCategories (String keyword){
    if(keyword.isEmpty) {
      _filteredSubCategories = List.from(_allSubCategories);
    }else{
      final lowerKeyword=keyword.toLowerCase();
      _filteredSubCategories = _allSubCategories.where((subcategory){
        return (subcategory.name ?? '').toLowerCase().contains(lowerKeyword);
      }).toList();
    }
    notifyListeners();
  }



  Future<List<Brand>>getAllBrands({bool showSnack = false}) async {
    try {
      Response response = await service.getItems(endpointUrl: 'brands');
      if (response.isOk) {
        ApiResponse<List<Brand>> apiResponse = ApiResponse<List<Brand>>.fromJson(
          response.body,
              (json) => (json as List).map((item) => Brand.fromJson(item)).toList(),
        );
        _allBrands = apiResponse.data ?? [];
        _filteredBrands = List.from(_allBrands); // Initialize filtered list with all data
        notifyListeners();
        if (showSnack) SnackBarHelper.showSuccessSnackBar(apiResponse.message);
      }
    } catch (e) {
      if (showSnack) SnackBarHelper.showErrorSnackBar(e.toString());
      rethrow;
    }
    return _filteredBrands;
  }

  void filteredBrands(String keyword){
    if(keyword.isEmpty) {
      _filteredBrands = List.from(_allBrands);
    }else{
      final lowerKeyword=keyword.toLowerCase();
      _filteredBrands = _allBrands.where((brand){
        return (brand.name ?? '').toLowerCase().contains(lowerKeyword);
      }).toList();
    }
    notifyListeners();
  }

  Future<List<VariantType>> getAllVariantTypes({bool showSnack = false}) async {
    try {
      Response response = await service.getItems(endpointUrl: 'variantTypes');

      if (response.isOk) {
        final Map<String, dynamic> jsonResponse = response.body;

        // API থেকে ডাটা "data" ফিল্ডে আসবে ধরে নিচ্ছি
        final List<dynamic> dataList = jsonResponse['data'] ?? [];

        final List<VariantType> variantTypes = dataList
            .map((item) => VariantType.fromJson(item as Map<String, dynamic>))
            .toList();

        _allVariantTypes = variantTypes;
        _filteredVariantTypes = List.from(_allVariantTypes);

        notifyListeners();

        if (showSnack && !(jsonResponse['hasError'] ?? false)) {
          SnackBarHelper.showSuccessSnackBar(jsonResponse['message'] ?? "Variant types loaded successfully.");
        }
        return _filteredVariantTypes;
      } else {
        if (showSnack) {
          SnackBarHelper.showErrorSnackBar("Failed to load variant types: ${response.statusText}");
        }
        return [];
      }
    } catch (e) {
      if (showSnack) {
        SnackBarHelper.showErrorSnackBar("Error: ${e.toString()}");
      }
      rethrow;
    }
  }

  void filteredVariantTypes(String keyword) {
    if (keyword.isEmpty) {
      _filteredVariantTypes = List.from(_allVariantTypes);
    } else {
      final lowerKeyword = keyword.toLowerCase();
      _filteredVariantTypes = _allVariantTypes.where((variantType) {
        final name = variantType.name ?? '';
        return name.toLowerCase().contains(lowerKeyword);
      }).toList();
    }
    notifyListeners();
  }


  Future<List<Variant>> getAllVariant({bool showSnack = false}) async {
    try {
      Response response = await service.getItems(endpointUrl: 'variants');

      if (response.isOk) {
        final Map<String, dynamic> jsonResponse = response.body;

        // API থেকে ডাটা "data" ফিল্ডে আসবে ধরে নিচ্ছি
        final List<dynamic> dataList = jsonResponse['data'] ?? [];

        final List<Variant> variant= dataList
            .map((item) => Variant.fromJson(item as Map<String, dynamic>))
            .toList();

        _allVariants = variant;
        _filteredVariants = List.from(_allVariants);

        notifyListeners();

        if (showSnack && !(jsonResponse['hasError'] ?? false)) {
          SnackBarHelper.showSuccessSnackBar(jsonResponse['message'] ?? "Variant types loaded successfully.");
        }
        return _filteredVariants;
      } else {
        if (showSnack) {
          SnackBarHelper.showErrorSnackBar("Failed to load variant types: ${response.statusText}");
        }
        return [];
      }
    } catch (e) {
      if (showSnack) {
        SnackBarHelper.showErrorSnackBar("Error: ${e.toString()}");
      }
      rethrow;
    }
  }
  void filteredVariant(String keyword) {
    final searchText = keyword.trim().toLowerCase();

    if (searchText.isEmpty) {
      _filteredVariants = List.from(_allVariants);
    } else {
      _filteredVariants = _allVariants.where((variant) {
        final name = (variant.name ?? '').toLowerCase();
        return name.contains(searchText);
      }).toList();
    }

    notifyListeners();
  }

  Future<void> getAllProduct({bool showSnack = false}) async {
    try {
      Response response = await service.getItems(endpointUrl: 'products');
      ApiResponse<List<Product>> apiResponse = ApiResponse<List<Product>>.fromJson(
        response.body,
            (json) => (json as List).map((item) => Product.fromJson(item)).toList(),
      );

      _allProducts = apiResponse.data ?? [];
      _filteredProducts = List.from(_allProducts);
      notifyListeners();

      if (showSnack) SnackBarHelper.showSuccessSnackBar(apiResponse.message);
    } catch (e) {
      if (showSnack) SnackBarHelper.showErrorSnackBar(e.toString());
      rethrow;  // rethrow after showing snackbar
    }
  }

  void filterProducts(String keyword) {
    if (keyword.isEmpty) {
      _filteredProducts = List.from(_allProducts);
    } else {
      final lowerKeyword = keyword.toLowerCase();

      _filteredProducts = _allProducts.where((product) {
        final productNameContainsKeyword = (product.name ?? '').toLowerCase().contains(lowerKeyword);
        final subCategoryNameContainsKeyword = product.proSubCategoryId?.name?.toLowerCase().contains(lowerKeyword) ?? false;

        return productNameContainsKeyword || subCategoryNameContainsKeyword;
      }).toList();
    }
    notifyListeners();
  }

  Future<List<Coupon>> getAllCoupons({bool showSnack = false}) async {
    try {
      Response response = await service.getItems(endpointUrl: 'couponCodes');

      if (response.isOk) {
        ApiResponse<List<Coupon>> apiResponse =
        ApiResponse<List<Coupon>>.fromJson(
          response.body,
              (json) => (json as List<dynamic>)
              .map((item) => Coupon.fromJson(item as Map<String, dynamic>))
              .toList(),
        );

        _allCoupons = apiResponse.data ?? [];
        _filteredCoupons = List<Coupon>.from(_allCoupons);

        notifyListeners();

        if (showSnack) {
          SnackBarHelper.showSuccessSnackBar(apiResponse.message ?? '');
        }
      }
    } catch (e) {
      if (showSnack) {
        SnackBarHelper.showErrorSnackBar(e.toString());
      }
      rethrow;
    }

    return _filteredCoupons;
  }
  void filterCoupons(String keyword) {
    if (keyword.isEmpty) {
      _filteredCoupons = List.from(_allCoupons);
    } else {
      final lowerKeyword = keyword.toLowerCase();

      _filteredCoupons = _allCoupons.where((coupon) {
        return(coupon.couponCode ?? '').toLowerCase().contains(lowerKeyword);
      }).toList();
    }
    notifyListeners();
  }


  Future<List<Poster>> getAllPosters({bool showSnack = false}) async {
    try {
      // এখানে 'products' নয়, 'posters' হওয়া উচিত endpointUrl হিসেবে
      Response response = await service.getItems(endpointUrl: 'posters');

      ApiResponse<List<Poster>> apiResponse = ApiResponse<List<Poster>>.fromJson(
        response.body,
            (json) => (json as List).map((item) => Poster.fromJson(item)).toList(),
      );

      _allPosters = apiResponse.data ?? [];
      _filteredPosters = List.from(_allPosters);
      notifyListeners();

      if (showSnack) SnackBarHelper.showSuccessSnackBar(apiResponse.message);
      return _allPosters;  // Future ফাংশনে রিটার্ন দিতে ভুলবেন না
    } catch (e) {
      if (showSnack) SnackBarHelper.showErrorSnackBar(e.toString());
      rethrow;
    }
  }


  void filterPosters(String keyword) {
    if (keyword.isEmpty) {
      _filteredPosters = List.from(_allPosters);
    } else {
      final lowerKeyword = keyword.toLowerCase();

      _filteredPosters = _allPosters.where((poster) {
       return(poster.posterName ?? '').toLowerCase().contains(lowerKeyword);
      }).toList();
    }
    notifyListeners();
  }


  Future<List<MyNotification>> getAllNotifications({bool showSnack = false}) async {
    try {
      Response response = await service.getItems(endpointUrl: 'notification');

      if (response.isOk) {
        ApiResponse<List<MyNotification>> apiResponse =
        ApiResponse<List<MyNotification>>.fromJson(
          response.body,
              (json) => (json as List<dynamic>)
              .map((item) => MyNotification.fromJson(item as Map<String, dynamic>))
              .toList(),
        );

        _allNotifications = apiResponse.data ?? [];
        _filteredNotifications = List.from(_allNotifications);

        notifyListeners();

        if (showSnack) {
          SnackBarHelper.showSuccessSnackBar(apiResponse.message);
        }
      }
    } catch (e) {
      if (showSnack) {
        SnackBarHelper.showErrorSnackBar(e.toString());
      }
      rethrow;
    }

    return _filteredNotifications;
  }



  void filterNotifications(String keyword) {
    if (keyword.isEmpty) {
      _filteredNotifications = List.from(_allNotifications);
    } else {
      final lowerKeyword = keyword.toLowerCase();

      _filteredNotifications = _allNotifications.where((notification) {
        return (notification.title ?? '').toLowerCase().contains(lowerKeyword);
      }).toList(); // ← এখানে toList() মিসিং ছিল
    }
    notifyListeners();
  }




  Future<List<Order>> getAllOrders({bool showSnack = false}) async {
    try {
      Response response = await service.getItems(endpointUrl: 'orders');

      if (response.isOk) {
        ApiResponse<List<Order>> apiResponse =
        ApiResponse<List<Order>>.fromJson(
          response.body,
              (json) => (json as List<dynamic>)
              .map((item) => Order.fromJson(item as Map<String, dynamic>))
              .toList(),
        );
print(apiResponse.message);
        _allOrders = apiResponse.data ?? [];
        _filteredOrders= List<Order>.from(_allOrders);

        notifyListeners();

        if (showSnack) {
          SnackBarHelper.showSuccessSnackBar(apiResponse.message);
        }
      }
    } catch (e) {
      if (showSnack) {
        SnackBarHelper.showErrorSnackBar(e.toString());
      }
      rethrow;
    }

    return _filteredOrders;
  }


  void filterOrders(String keyword) {
    if (keyword.isEmpty) {
      _filteredOrders= List.from(_allOrders);
    } else {
      final lowerKeyword = keyword.toLowerCase();

      _filteredOrders = _allOrders.where((order) {
    bool nameMatches = (order.userID ?.name?? '').toLowerCase().contains(lowerKeyword);
      bool  statusMatches=( order.orderStatus?? '').toLowerCase().contains(lowerKeyword);

        return nameMatches || statusMatches;
      }).toList();
    }
    notifyListeners();
  }




  int calculateProductWithStatus(String? status) {
    int totalOrders = 0;

    // যদি quantity null হয়, তাহলে সব প্রোডাক্টের সংখ্যা রিটার্ন করবে
    if (status == null) {
      totalOrders = _allOrders.length;
    } else {
      for (Order order in _allOrders) {
        if ( order.orderStatus== status) {
           totalOrders +=1;
        }
      }
    }

    return totalOrders;
  }



  void filterProductsByQuantity(String productQntType) {
    if (productQntType == 'All Product') {
      _filteredProducts = List.from(_allProducts);
    } else if (productQntType == 'Out of Stock') {
      _filteredProducts = _allProducts.where((product) {
        return product.quantity != null && product.quantity == 0;
      }).toList();
    } else if (productQntType == 'Limited Stock') {
      _filteredProducts = _allProducts.where((product) {
        return product.quantity != null && product.quantity == 1;
      }).toList();
    } else if (productQntType == 'Other Stock') {
      _filteredProducts = _allProducts.where((product) {
        return product.quantity != null && product.quantity != 0 && product.quantity != 1;
      }).toList();
    } else {
      _filteredProducts = List.from(_allProducts);
    }
    notifyListeners();
  }


  int calculateProductWithQuantity(int? quantity) {
    int totalproduct = 0;

    // যদি quantity null হয়, তাহলে সব প্রোডাক্টের সংখ্যা রিটার্ন করবে
    if (quantity == null) {
      totalproduct = _allProducts.length;
    } else {
      for (Product product in _allProducts) {
        if (product.quantity != null && product.quantity == quantity) {
          totalproduct += 1;
        }
      }
    }

    return totalproduct;
  }




}
