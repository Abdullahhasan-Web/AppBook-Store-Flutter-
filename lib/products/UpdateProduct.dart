import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';

class UpdateProduct extends StatefulWidget {
  final String docId;
  final String currentName;
  final String currentPrice;
  final String currentDescription;
  final String currentCategoryId;
  final String currentCategoryName;
  final String? currentImage;

  const UpdateProduct({
    super.key,
    required this.docId,
    required this.currentName,
    required this.currentPrice,
    required this.currentDescription,
    required this.currentCategoryId,
    required this.currentCategoryName,
    this.currentImage,
  });

  @override
  State<UpdateProduct> createState() => _UpdateProductState();
}

class _UpdateProductState extends State<UpdateProduct> {
  late TextEditingController nameController;
  late TextEditingController priceController;
  late TextEditingController descriptionController;

  String? selectedCategoryId;
  String? selectedCategoryName;
  String? base64Image;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.currentName);
    priceController = TextEditingController(text: widget.currentPrice);
    descriptionController = TextEditingController(text: widget.currentDescription);

    selectedCategoryId = widget.currentCategoryId;
    selectedCategoryName = widget.currentCategoryName;
    base64Image = widget.currentImage;
  }

  // ---------- PICK IMAGE ----------
  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      Uint8List bytes = await picked.readAsBytes();
      setState(() {
        base64Image = base64Encode(bytes);
      });
    }
  }

  // ---------- UPDATE PRODUCT ----------
  Future<void> updateProduct() async {
    final name = nameController.text.trim();
    final price = priceController.text.trim();
    final desc = descriptionController.text.trim();

    if (name.isEmpty || price.isEmpty || desc.isEmpty || selectedCategoryId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("All fields are required")),
      );
      return;
    }

    try {
      await FirebaseFirestore.instance.collection("products").doc(widget.docId).update({
        "name": name,
        "price": double.tryParse(price) ?? 0,
        "description": desc,
        "categoryId": selectedCategoryId,
        "categoryName": selectedCategoryName,
        "image": base64Image,
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Product updated successfully")),
      );

      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),
      appBar: AppBar(
        title: const Text("Edit Product"),
        centerTitle: true,
        backgroundColor: Colors.green.shade600,
        elevation: 1,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(0, 4),
                )
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Edit Product",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 20),

                // ---------- NAME ----------
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    labelText: "Product Name",
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 18),

                // ---------- PRICE ----------
                TextField(
                  controller: priceController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Price",
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 18),

                // ---------- DESCRIPTION ----------
                TextField(
                  controller: descriptionController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: "Description",
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 18),

                // ---------- CATEGORY DROPDOWN ----------
                StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance.collection("categories").snapshots(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return const CircularProgressIndicator();
                    }
                    var categories = snapshot.data!.docs;
                    return DropdownButtonFormField<String>(
                      value: selectedCategoryId,
                      decoration: InputDecoration(
                        labelText: "Select Category",
                        filled: true,
                        fillColor: Colors.grey.shade100,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      items: categories.map((doc) {
                        var cat = doc.data() as Map<String, dynamic>;
                        return DropdownMenuItem<String>(
                          value: doc.id,
                          child: Text(cat["name"]),
                        );
                      }).toList(),
                      onChanged: (value) {
                        var cat = categories.firstWhere((doc) => doc.id == value).data() as Map<String, dynamic>;
                        setState(() {
                          selectedCategoryId = value;
                          selectedCategoryName = cat["name"];
                        });
                      },
                    );
                  },
                ),
                const SizedBox(height: 18),

                // ---------- IMAGE PICKER ----------
                GestureDetector(
                  onTap: pickImage,
                  child: Container(
                    height: 150,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: Colors.grey.shade100,
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: base64Image == null
                        ? const Center(child: Icon(Icons.image, size: 40))
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: Image.memory(
                              base64Decode(base64Image!),
                              fit: BoxFit.cover,
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 25),

                // ---------- SAVE BUTTON ----------
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: updateProduct,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green.shade600,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      "Save Changes",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
