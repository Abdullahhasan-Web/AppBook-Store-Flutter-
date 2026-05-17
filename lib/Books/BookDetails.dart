import 'dart:convert';
import 'package:flutter/material.dart';

class BookDetails extends StatelessWidget {
  final Map<String, dynamic> bookData;

  const BookDetails({super.key, required this.bookData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(bookData['title'] ?? "Book Details"),
        centerTitle: true,
        backgroundColor: Colors.green.shade600,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Book Image
            Center(
              child: Container(
                height: 250,
                width: 180,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.grey.shade100,
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4))],
                ),
                child: bookData['image'] != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.memory(
                          base64Decode(bookData['image']),
                          fit: BoxFit.cover,
                        ),
                      )
                    : Icon(Icons.image, size: 60),
              ),
            ),
            SizedBox(height: 20),

            // Title
            Text(
              bookData['title'] ?? "",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
            SizedBox(height: 12),

            // Author
            Text(
              "Author: ${bookData['author'] ?? ""}",
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            SizedBox(height: 8),

            // Category
            Text(
              "Category: ${bookData['category'] ?? ""}",
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            SizedBox(height: 8),

            // Genre
            Text(
              "Genre: ${bookData['genre'] ?? ""}",
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            SizedBox(height: 8),

            // Price
            Text(
              "Price: \$${bookData['price']?.toStringAsFixed(2) ?? ""}",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.green.shade700),
            ),
            SizedBox(height: 12),

            // Description
            Text(
              "Description:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
            SizedBox(height: 6),
            Text(
              bookData['description'] ?? "",
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}
