import 'package:flutter/material.dart';
import 'package:assignment/services/productmodel.dart';

import 'services/api_service.dart';

class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  late Future<List<ProductModel>> productList;

  @override
  void initState() {
    super.initState();
    productList = ApiService().getAllProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Product Store"),
        centerTitle: true,
      ),
      body: FutureBuilder<List<ProductModel>>(
        future: productList,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text("Failed to load products"));
          }

          final products = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];

              return Card(
                elevation: 5,
                color: Colors.cyanAccent,
                margin: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      //Product Name
                      Text(
                        product.name ?? "No Name",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),


                      // Color
                      Row(
                        children: [
                          const Icon(Icons.color_lens, size: 18),
                          const SizedBox(width: 8),
                          Text(
                            product.data?.dataColor ?? "No Color",
                            style: const TextStyle(fontSize: 14),
                          ),
                        ],
                      ),

                      const SizedBox(height: 6),



                      //Capacity
                      Row(
                        children: [
                          const Icon(Icons.storage, size: 18),
                          const SizedBox(width: 8),
                          Text(
                            product.data?.dataCapacity ?? "No Capacity",
                            style: const TextStyle(fontSize: 14),
                          ),
                        ],
                      ),

                      // Price
                      Row(
                        children: [
                          const Icon(Icons.attach_money, size: 18),
                          const SizedBox(width: 8),
                          Text(
                            product.data?.dataPrice?.toString() ?? "No Price",
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
