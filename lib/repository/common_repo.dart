import 'package:dio/dio.dart';

import '../model/product_list_model.dart';

Dio dio = Dio();

class ApiRepo {
  Future<List<ProductListModel>> productList() async {
    try {
      final response = await dio.get(
        'https://fakestoreapi.com/products',
        options: Options(
          followRedirects: false,
          validateStatus: (status) => status! < 500,
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        ),
      );

      print('Response>>>>>>>>>>>>:$response');

      // Since response.data is already a List of Map<String, dynamic>
      List<ProductListModel> products = List<ProductListModel>.from(
        response.data.map((x) => ProductListModel.fromJson(x)),
      );

      return products;
    } catch (e) {
      print('Error in productList(): $e');
      return []; // Return empty list on error
    }
  }
}
