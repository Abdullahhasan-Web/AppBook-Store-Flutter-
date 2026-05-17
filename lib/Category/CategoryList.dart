import 'dart:convert';
import 'package:application/Category/add_category.dart';
import 'package:application/Category/update_category.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';




class CategoryList extends StatelessWidget {
  const CategoryList({super.key});

  // 📌 Delete Category
  Future<void> deleteCategory(String id, BuildContext context) async {
    try {
      await FirebaseFirestore.instance.collection("categories").doc(id).delete();
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Deleted successfully")));
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Categories"),
        centerTitle: true,
        elevation: 1,
        backgroundColor: Colors.green.shade600,
      ),

      // Add Button
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        child: Icon(Icons.add, color: Colors.white),
        onPressed: () {
          Navigator.push(
              context, MaterialPageRoute(builder: (_) => AddCategory()));
        },
      ),

      // Category List
      body: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection("categories")
            .orderBy("createdAt", descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return Center(child: CircularProgressIndicator());
          var data = snapshot.data!.docs;

          return ListView.builder(
            padding: EdgeInsets.all(12),
            itemCount: data.length,
            itemBuilder: (context, index) {
              var doc = data[index];
              String id = doc.id;

              return Container(
                margin: EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))
                    ]),
                child: ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.memory(base64Decode(doc["image"]),
                        width: 60, height: 60, fit: BoxFit.cover),
                  ),
                  title: Text(doc["name"],
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
                  subtitle: Text(doc["description"],
                      maxLines: 2, overflow: TextOverflow.ellipsis),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Edit
                      IconButton(
                        icon: Icon(Icons.edit, color: Colors.blue),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => UpdateCategory(
                                  docId: id,
                                  currentName: doc["name"],
                                  currentDescription: doc["description"],
                                  currentImage: doc["image"]),
                            ),
                          );
                        },
                      ),
                      // Delete
                      IconButton(
                        icon: Icon(Icons.delete, color: Colors.red),
                        onPressed: () async {
                          final confirm = await showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                    title: Text("Delete Category"),
                                    content: Text(
                                        "Are you sure you want to delete this category?"),
                                    actions: [
                                      TextButton(
                                          onPressed: () =>
                                              Navigator.pop(context, false),
                                          child: Text("Cancel")),
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(context, true),
                                        child: Text("Delete",
                                            style: TextStyle(color: Colors.red)),
                                      ),
                                    ],
                                  ));
                          if (confirm == true) deleteCategory(id, context);
                        },
                      )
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
