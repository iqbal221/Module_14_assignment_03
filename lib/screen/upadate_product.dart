import 'dart:convert';
import 'package:assignment_03/models/product.dart';
import 'package:assignment_03/screen/product_list.dart';
import 'package:assignment_03/utils/urls.dart';
import 'package:assignment_03/widget/snackbar_message.dart';
import 'package:http/http.dart';

import 'package:flutter/material.dart';

class UpdateProduct extends StatefulWidget {
  const UpdateProduct({super.key, required this.product});

  final ProductModel product;

  @override
  State<UpdateProduct> createState() => _UpdateProductState();
}

class _UpdateProductState extends State<UpdateProduct> {
  bool _updateInProgress = false;

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  final TextEditingController _namecontroller = TextEditingController();
  final TextEditingController _codecontroller = TextEditingController();
  final TextEditingController _quantitycontroller = TextEditingController();
  final TextEditingController _unitpricecontroller = TextEditingController();
  final TextEditingController _imagecontroller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _namecontroller.text = widget.product.name;
    _codecontroller.text = widget.product.code.toString();
    _quantitycontroller.text = widget.product.qty.toString();
    _unitpricecontroller.text = widget.product.unitPrice.toString();
    _imagecontroller.text = widget.product.image;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Update Product",
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Form(
        key: _formkey,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            spacing: 12,
            children: [
              TextFormField(
                controller: _namecontroller,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  hintText: "Product Name",
                  labelText: "Name",
                ),
                validator: (String? value) {
                  if (value?.trim().isEmpty ?? true) {
                    return "Enter Name";
                  }
                  return null;
                },
              ),

              TextFormField(
                controller: _codecontroller,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  hintText: "Product Code",
                  labelText: "Code",
                ),
                validator: (String? value) {
                  if (value?.trim().isEmpty ?? true) {
                    return "Enter code";
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _quantitycontroller,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  hintText: "Quantity",
                  labelText: "Quantity",
                ),
                validator: (String? value) {
                  if (value?.trim().isEmpty ?? true) {
                    return "Enter Quantity";
                  }
                  return null;
                },
              ),

              TextFormField(
                controller: _unitpricecontroller,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: "Unit Price",

                  labelText: "Price",
                ),
                validator: (String? value) {
                  if (value?.trim().isEmpty ?? true) {
                    return "Enter price";
                  }
                  return null;
                },
              ),

              TextFormField(
                controller: _imagecontroller,
                decoration: InputDecoration(
                  hintText: "Image",
                  labelText: "Image URL",
                ),
                validator: (String? value) {
                  if (value?.trim().isEmpty ?? true) {
                    return "Enter image url";
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              Visibility(
                visible: _updateInProgress == false,
                replacement: CircularProgressIndicator(),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(padding: EdgeInsets.all(15)),
                  onPressed: _onTabUpdateButton,
                  child: Text("Update Product", style: TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _onTabUpdateButton() async {
    if (_formkey.currentState!.validate() == false) {
      return;
    }

    _updateInProgress == true;
    setState(() {});
    // prepare url to request
    Uri uri = Uri.parse(Urls.updateProductsUrl(widget.product.id));

    // request data
    int totalPrice =
        int.parse(_quantitycontroller.text) *
        int.parse(_unitpricecontroller.text);

    Map<String, dynamic> requestBody = {
      "ProductName": _namecontroller.text.trim(),
      "ProductCode": int.parse(_codecontroller.text.trim()),
      "Qty": int.parse(_quantitycontroller.text.trim()),
      "UnitPrice": int.parse(_unitpricecontroller.text.trim()),
      "Img": _imagecontroller.text.trim(),
      "TotalPrice": totalPrice,
    };

    // post request with data
    Response response = await post(
      uri,
      headers: {"Content-type": "application/json"},
      body: jsonEncode(requestBody),
    );

    print(response.statusCode);
    print(response.body);

    if (response.statusCode == 200) {
      final decodedJson = jsonDecode(response.body);
      if (decodedJson["status"] == "success") {
        clearTextFields();
        showSnackbarMessage(context, "Product updated successfully");
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ProductList()),
        );
      } else {
        String errorMessage = decodedJson["data"];
        showSnackbarMessage(context, errorMessage);
      }
    }
    _updateInProgress = false;
    setState(() {});
  }

  void clearTextFields() {
    _namecontroller.clear();
    _codecontroller.clear();
    _quantitycontroller.clear();
    _unitpricecontroller.clear();
    _imagecontroller.clear();
  }

  @override
  void dispose() {
    _namecontroller.dispose();
    _codecontroller.dispose();
    _quantitycontroller.dispose();
    _unitpricecontroller.dispose();
    _imagecontroller.dispose();
    super.dispose();
  }
}
