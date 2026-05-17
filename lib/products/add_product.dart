import 'dart:convert';
import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class AddProduct extends StatefulWidget {
  const AddProduct({super.key});

  @override
  State<AddProduct> createState() => _AddProductState();
}

class _AddProductState extends State<AddProduct> {
  final nameController = TextEditingController();
  final priceController = TextEditingController();
  final descriptionController = TextEditingController();

  String? selectedCategoryId;
  String? selectedCategoryName;
  String? base64Image;

  // ---------------- PICK IMAGE ----------------
  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);

    if (picked != null) {
      Uint8List bytes = await picked.readAsBytes();
      setState(() {
        base64Image = base64Encode(bytes);
      });
    }
  }

  // ---------------- ADD PRODUCT ----------------
  Future<void> addProduct() async {
    final name = nameController.text.trim();
    final price = priceController.text.trim();
    final desc = descriptionController.text.trim();

    if (name.isEmpty || price.isEmpty || desc.isEmpty || selectedCategoryId == null || base64Image == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("All fields are required")),
      );
      return;
    }

    try {
      await FirebaseFirestore.instance.collection("products").add({
        "name": name,
        "price": double.tryParse(price) ?? 0.0,
        "description": desc,
        "categoryId": selectedCategoryId,
        "categoryName": selectedCategoryName,
        "image": base64Image,
        "createdAt": Timestamp.now(),
      });

      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Product added successfully")),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }

  // ---------------- UI ----------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Product")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --------- Product Name ----------
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Product Name",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            // --------- Price ----------
            TextField(
              controller: priceController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Price (PKR)",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            // --------- Description ----------
            TextField(
              controller: descriptionController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: "Description",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            // --------- CATEGORY DROPDOWN ----------
            const Text("Select Category", style: TextStyle(fontSize: 15)),
            const SizedBox(height: 5),

            StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance.collection("categories").snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const CircularProgressIndicator();
                }

                var categories = snapshot.data!.docs;

                return DropdownButtonFormField<String>(
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                  ),
                  value: selectedCategoryId,
                  hint: const Text("Choose Category"),
                  items: categories.map((cat) {
                    return DropdownMenuItem<String>(
                      value: cat.id,
                      child: Text(cat["name"]),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedCategoryId = value;
                      selectedCategoryName = categories
                          .firstWhere((c) => c.id == value)["name"];
                    });
                  },
                );
              },
            ),

            const SizedBox(height: 20),

            // -------- IMAGE PICKER --------
            Center(
              child: InkWell(
                onTap: pickImage,
                child: base64Image == null
                    ? Container(
                        height: 150,
                        width: 150,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.grey.shade300,
                        ),
                        child: const Icon(Icons.camera_alt, size: 40),
                      )
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.memory(
                          base64Decode(base64Image!),
                          height: 150,
                          width: 150,
                          fit: BoxFit.cover,
                        ),
                      ),
              ),
            ),

            const SizedBox(height: 25),

            // -------- BUTTON --------
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: addProduct,
                icon: const Icon(Icons.add),
                label: const Text("Add Product"),
              ),
            )
          ],
        ),
      ),
    );
  }
}
