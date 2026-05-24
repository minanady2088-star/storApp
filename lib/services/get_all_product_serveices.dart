import 'package:stor_app/models/product_model.dart';
import 'package:stor_app/helper/api.dart';

class AllProductServeices {
  Future<List<ProductModel>> getAllProducts() async {
    try {
      // استخدام كلاس Api بدلاً من Dio لتوحيد التعامل مع الشبكة
      List<dynamic> data = await Api().get(
        url: 'https://fakestoreapi.com/products',
      );

      // تحويل البيانات إلى List من ProductModel
      List<ProductModel> productsList = data
          .map((item) => ProductModel.fromJson(item))
          .toList();

      return productsList;
    } catch (e) {
      print('Error fetching products: $e');
      throw Exception('فشل تحميل المنتجات: $e');
    }
  }
}
