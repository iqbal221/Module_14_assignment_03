import 'dart:convert';

import 'package:assignment_03/models/product.dart';
import 'package:assignment_03/screen/add_product.dart';
import 'package:assignment_03/utils/urls.dart';
import 'package:assignment_03/widget/product_item.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

class ProductList extends StatefulWidget {
  const ProductList({super.key});

  @override
  State<ProductList> createState() => _ProductListState();
}

class _ProductListState extends State<ProductList> {
  final List<ProductModel> _productList = [];
  bool _getProductInProgress = false;

  @override
  void initState() {
    super.initState();
    _getProductList();
  }

  Future<void> _getProductList() async {
    _productList.clear();
    _getProductInProgress = true;
    setState(() {});

    Uri uri = Uri.parse(Urls.getProductsUrl);

    Response response = await get(uri);

    // debugPrint(response.statusCode.toString());
    // debugPrint(response.body);

    if (response.statusCode == 200) {
      final decodedJson = jsonDecode(response.body);

      for (Map<String, dynamic> productJson in decodedJson["data"]) {
        ProductModel productModel = ProductModel.fromJson(productJson);

        _productList.add(productModel);
      }
    }

    _getProductInProgress = false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Product List",
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            onPressed: _getProductList,
            icon: Icon(Icons.refresh_outlined),
          ),
        ],
      ),
      body: Visibility(
        visible: _getProductInProgress == false,
        replacement: Center(child: CircularProgressIndicator()),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: ListView.separated(
            itemCount: _productList.length,
            itemBuilder: (context, index) {
              return ProductItem(
                product: _productList[index],
                refreshProductList: () {
                  _getProductList();
                },
              );
            },
            separatorBuilder: (context, index) {
              return Divider(indent: 70, endIndent: 20);
            },
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddProduct()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
