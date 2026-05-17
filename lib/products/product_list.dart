import 'dart:convert';
import 'package:application/products/UpdateProduct.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'add_product.dart';
import 'package:application/products/UpdateProduct.dart'; // You will create this later

class ProductList extends StatelessWidget {
  const ProductList({super.key});

  // -------- DELETE PRODUCT ----------
  Future<void> deleteProduct(String id, BuildContext context) async {
    try {
      await FirebaseFirestore.instance.collection("products").doc(id).delete();
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Deleted successfully")));
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  // -------- VIEW PRODUCT ----------
  void viewProduct(BuildContext context, Map<String, dynamic> data) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(data["name"]),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            data["image"] != null
                ? Image.memory(base64Decode(data["image"]), height: 150)
                : Container(),
            const SizedBox(height: 10),
            Text("Price: ${data["price"]} PKR"),
            Text("Category: ${data["categoryName"] ?? ""}"),
            const SizedBox(height: 10),
            Text("Description: ${data["description"]}"),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Close"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Products"),
        centerTitle: true,
      ),

      // -------- ADD PRODUCT BUTTON --------
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green.shade600,
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddProduct()),
          );
        },
      ),

      // -------- PRODUCT LIST ----------
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("products")
            .orderBy("createdAt", descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

          var products = snapshot.data!.docs;

          if (products.isEmpty) {
            return const Center(child: Text("No products found"));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: products.length,
            itemBuilder: (context, index) {
              var doc = products[index];
              Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
              String id = doc.id;

              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: ListTile(
                  leading: data["image"] != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.memory(
                            base64Decode(data["image"]),
                            width: 60,
                            height: 60,
                            fit: BoxFit.cover,
                          ),
                        )
                      : null,
                  title: Text(data["name"], style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text("Price: ${data["price"]} PKR\nCategory: ${data["categoryName"] ?? ""}"),
                  isThreeLine: true,
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // VIEW
                      IconButton(
                        icon: const Icon(Icons.visibility, color: Colors.blue),
                        onPressed: () => viewProduct(context, data),
                      ),

                      // EDIT
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.orange),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => UpdateProduct(
                                docId: id,
                                currentName: data["name"],
                                currentPrice: data["price"].toString(),
                                currentDescription: data["description"],
                                currentCategoryId: data["categoryId"],
                                currentCategoryName: data["categoryName"],
                                currentImage: data["image"],
                              ),
                            ),
                          );
                        },
                      ),

                      // DELETE
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () async {
                          final confirm = await showDialog<bool>(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: const Text("Delete Product"),
                              content: const Text("Are you sure you want to delete this product?"),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context, false),
                                  child: const Text("Cancel"),
                                ),
                                TextButton(
                                  onPressed: () => Navigator.pop(context, true),
                                  child: const Text("Delete", style: TextStyle(color: Colors.red)),
                                ),
                              ],
                            ),
                          );

                          if (confirm == true) deleteProduct(id, context);
                        },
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
