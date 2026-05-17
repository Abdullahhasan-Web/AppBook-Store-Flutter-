import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';

class UpdateCategory extends StatefulWidget {
  final String docId;
  final String currentName;
  final String currentDescription;
  final String currentImage;

  const UpdateCategory({
    super.key,
    required this.docId,
    required this.currentName,
    required this.currentDescription,
    required this.currentImage,
  });

  @override
  State<UpdateCategory> createState() => _UpdateCategoryState();
}

class _UpdateCategoryState extends State<UpdateCategory> {
  late TextEditingController nameController;
  late TextEditingController descriptionController;
  String? base64Image;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.currentName);
    descriptionController = TextEditingController(text: widget.currentDescription);
    base64Image = widget.currentImage;
  }

  // 📌 Pick Image
  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      Uint8List bytes = await picked.readAsBytes();
      setState(() {
        base64Image = base64Encode(bytes);
      });
    }
  }

  // 📌 Update Category
  Future<void> updateCategory() async {
    await FirebaseFirestore.instance.collection("categories").doc(widget.docId).update({
      "name": nameController.text.trim(),
      "description": descriptionController.text.trim(),
      "image": base64Image,
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Category updated successfully")),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff5f5f5),
      appBar: AppBar(
        title: Text("Update Category"),
        centerTitle: true,
        backgroundColor: Colors.green.shade600,
        elevation: 1,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(blurRadius: 8, color: Colors.black12, offset: Offset(0, 4))
                ]),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Edit Category",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                SizedBox(height: 20),

                // Name
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                      labelText: "Category Name",
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none)),
                ),
                SizedBox(height: 18),

                // Description
                TextField(
                  controller: descriptionController,
                  maxLines: 3,
                  decoration: InputDecoration(
                      labelText: "Description",
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none)),
                ),
                SizedBox(height: 18),

                // Image Picker
                GestureDetector(
                  onTap: pickImage,
                  child: Container(
                    height: 150,
                    width: double.infinity,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: Colors.grey.shade100,
                        border: Border.all(color: Colors.grey.shade300)),
                    child: base64Image == null
                        ? Center(child: Icon(Icons.image, size: 40))
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: Image.memory(
                              base64Decode(base64Image!),
                              fit: BoxFit.cover,
                            ),
                          ),
                  ),
                ),
                SizedBox(height: 25),

                // Save Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: updateCategory,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green.shade600,
                        padding: EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12))),
                    child: Text("Save Changes",
                        style:
                            TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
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
