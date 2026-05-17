import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:application/common/color_extension.dart';

class BookDetailsPage extends StatefulWidget {
  final Map<String, dynamic> bookData;
  const BookDetailsPage({super.key, required this.bookData});

  @override
  State<BookDetailsPage> createState() => _BookDetailsPageState();
}

class _BookDetailsPageState extends State<BookDetailsPage> {
  double userRating = 0.0;
  final TextEditingController reviewController = TextEditingController();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  void initState() {
    super.initState();
    userRating = widget.bookData["userRating"]?.toDouble() ?? 0.0;
  }

  Widget buildStars(double rating,
      {bool interactive = false, Function(double)? onRated}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        int starIndex = index + 1;
        return IconButton(
          onPressed: interactive
              ? () {
                  setState(() => userRating = starIndex.toDouble());
                  if (onRated != null) onRated(userRating);
                }
              : null,
          icon: Icon(
            starIndex <= rating ? Icons.star : Icons.star_border,
            color: Colors.amber,
            size: 28,
          ),
        );
      }),
    );
  }

  Future<void> saveRating(double rating) async {
    String bookId = widget.bookData["docId"];
    DocumentReference bookRef = _firestore.collection("books").doc(bookId);

    await bookRef.collection("ratings").add({
      "rating": rating,
      "createdAt": FieldValue.serverTimestamp(),
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Rating submitted!")),
    );
  }

  Future<void> addReview(String review) async {
    if (review.isEmpty) return;
    String bookId = widget.bookData["docId"];
    DocumentReference bookRef = _firestore.collection("books").doc(bookId);

    await bookRef.collection("reviews").add({
      "review": review,
      "likes": 0,
      "createdAt": FieldValue.serverTimestamp(),
    });

    reviewController.clear();
    setState(() {});
  }

  Future<void> likeReview(String reviewId) async {
    String bookId = widget.bookData["docId"];
    DocumentReference reviewRef =
        _firestore.collection("books").doc(bookId).collection("reviews").doc(reviewId);

    await reviewRef.update({"likes": FieldValue.increment(1)});
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.bookData;
    final name = data["title"] ?? "No Title";
    final author = data["author"] ?? "Unknown Author";
    final description = data["description"] ?? "No description available";
    final price = data["price"]?.toString() ?? "0";
    String bookId = data["docId"];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: TColor.primary,
        title: Text(name),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: data["image"] != null
                    ? Image.memory(
                        base64Decode(data["image"]),
                        height: 250,
                        width: 180,
                        fit: BoxFit.cover,
                      )
                    : Image.asset(
                        "assets/Images/placeholder.png",
                        height: 250,
                        width: 180,
                        fit: BoxFit.cover,
                      ),
              ),
            ),
            const SizedBox(height: 16),
            Text(name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text("by $author", style: TextStyle(fontSize: 16, color: Colors.grey[700])),
            const SizedBox(height: 12),

            // Average Rating
            StreamBuilder<QuerySnapshot>(
              stream: _firestore
                  .collection("books")
                  .doc(bookId)
                  .collection("ratings")
                  .snapshots(),
              builder: (context, snapshot) {
                double avgRating = 0.0;
                int totalRatings = 0;
                if (snapshot.hasData && snapshot.data!.docs.isNotEmpty) {
                  var docs = snapshot.data!.docs;
                  totalRatings = docs.length;
                  double sum = 0.0;
                  for (var doc in docs) {
                    sum += (doc.data() as Map<String, dynamic>)["rating"]?.toDouble() ?? 0.0;
                  }
                  avgRating = sum / totalRatings;
                }
                return Row(
                  children: [
                    buildStars(avgRating),
                    const SizedBox(width: 8),
                    Text(avgRating.toStringAsFixed(1) + " ($totalRatings)"),
                  ],
                );
              },
            ),

            const SizedBox(height: 16),
            const Text("Your Rating", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            buildStars(userRating, interactive: true, onRated: saveRating),
            const SizedBox(height: 16),
            const Text("Description", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(description, style: const TextStyle(fontSize: 14)),
            const SizedBox(height: 16),
            Text("Price: PKR $price",
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green)),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("$name added to cart")));
                },
                icon: const Icon(Icons.shopping_cart_outlined),
                label: const Text("Add to Cart"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: TColor.primary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),

            const SizedBox(height: 24),
            const Text("Add Review", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            TextField(
              controller: reviewController,
              decoration: InputDecoration(
                hintText: "Write your review...",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: () => addReview(reviewController.text),
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text("Reviews", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            StreamBuilder<QuerySnapshot>(
              stream: _firestore
                  .collection("books")
                  .doc(bookId)
                  .collection("reviews")
                  .orderBy("createdAt", descending: true)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Center(child: Text("No reviews yet"));
                }

                var reviews = snapshot.data!.docs;

                return ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: reviews.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    var reviewData = reviews[index].data() as Map<String, dynamic>;
                    String reviewText = reviewData["review"] ?? "";
                    int likes = reviewData["likes"] ?? 0;
                    String reviewId = reviews[index].id;

                    return ListTile(
                      tileColor: Colors.grey[100],
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      title: Text(reviewText),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(likes.toString()),
                          IconButton(
                            icon: const Icon(Icons.thumb_up_alt_outlined),
                            onPressed: () => likeReview(reviewId),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
