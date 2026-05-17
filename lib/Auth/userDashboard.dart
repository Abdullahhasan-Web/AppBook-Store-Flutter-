import 'dart:convert';
import 'package:application/Books/BookDetailsPage.dart';
import 'package:application/common/color_extension.dart';
import 'package:application/common_widget/genres_cell.dart';
import 'package:application/common_widget/top_picks_cell.dart';
import 'package:application/common_widget/best_seller_cell.dart';
import 'package:application/common_widget/recently_cell.dart';
import 'package:application/common_widget/round_button.dart';
import 'package:application/common_widget/round_textfield.dart';
import 'package:application/view/book_reading/book_reading_view.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:application/Auth/userDashboard.dart';
import 'package:firebase_auth/firebase_auth.dart';


class UserDashboard extends StatefulWidget {
  final GlobalKey<ScaffoldState>? sideMenuScaffoldKey;
  const UserDashboard({super.key, this.sideMenuScaffoldKey});

  @override
  State<UserDashboard> createState() => _UserDashboardState();
}


class _UserDashboardState extends State<UserDashboard> {
  TextEditingController txtName = TextEditingController();
  TextEditingController txtEmail = TextEditingController();

  List topPicksArr = [
    {
      "name": "The Dissapearance of Emila Zola",
      "author": "Michael Rosen",
      "img": "assets/Images/1.jpg"
    },
    {
      "name": "Fatherhood",
      "author": "Marcus Berkmann",
      "img": "assets/Images/2.jpg"
    },
    {
      "name": "The Time Travellers Handbook",
      "author": "Stride Lottie",
      "img": "assets/Images/3.jpg"
    }
  ];

  List recentArr = [
    {
      "name": "The Fatal Tree",
      "author": "by Jake Arnott",
      "img": "assets/Images/10.jpg"
    },
    {
      "name": "Day Four",
      "author": "by LOTZ, SARAH",
      "img": "assets/Images/11.jpg"
    },
    {
      "name": "Door to Door",
      "author": "by Edward Humes",
      "img": "assets/Images/12.jpg"
    }
  ];
  
   Future<void> logout() async {
    await FirebaseAuth.instance.signOut();
    Navigator.pushReplacementNamed(context, '/loginuser');
  }

  @override
  Widget build(BuildContext context) {
    
    var media = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              alignment: Alignment.topCenter,
              children: [
                Align(
                  child: Transform.scale(
                    scale: 1.2,
                    origin: Offset(0, media.width * 0.8),
                    child: Container(
                      width: media.width,
                      height: media.width,
                      decoration: BoxDecoration(
                        color: TColor.primary,
                        borderRadius: BorderRadius.circular(media.width * 0.5),
                      ),
                    ),
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(height: media.width * 0.1),
//                     // AppBar with menu
//                     AppBar(
//                       backgroundColor: Colors.transparent,
//                       elevation: 0,
//                       title: const Text(
//                         "Our Top Picks",
//                         style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 22,
//                             fontWeight: FontWeight.w700),
//                       ),
//                       leading: null,
//                       actions: [
//                         IconButton(
//                           icon: const Icon(Icons.menu),
//                        onPressed: () {
//   widget.sideMenuScaffoldKey?.currentState?.openEndDrawer();
// },

//                         )
//                       ],
//                     ),
                   
                   
AppBar(
  backgroundColor: Colors.transparent,
  elevation: 0,
  title: const Text(
    "Our Top Picks",
    style: TextStyle(
      color: Colors.white,
      fontSize: 22,
      fontWeight: FontWeight.w700,
    ),
  ),

  leading: null,

  actions: [
    // ✔ USER NOT LOGGED IN → Show LOGIN button
    if (FirebaseAuth.instance.currentUser == null)
      TextButton(
        onPressed: () {
          Navigator.pushNamed(context, "/loginuser");
        },
        child: const Text(
          "Login",
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
      ),

    // ✔ USER LOGGED IN → Show LOGOUT icon
    if (FirebaseAuth.instance.currentUser != null)
      IconButton(
        icon: const Icon(Icons.logout, color: Colors.white),
        onPressed: () async {
          await FirebaseAuth.instance.signOut();
          Navigator.pushReplacementNamed(context, "/loginuser");
        },
      ),

    // ✔ MENU BUTTON — only works when logged in
    IconButton(
      icon: const Icon(Icons.menu),
      onPressed: () {
        // final user = FirebaseAuth.instance.currentUser;

        // if (user == null) {
        //   // If not logged in → go to login screen
        //   Navigator.pushNamed(context, "/loginuser");
        // } else {
        //   // If logged in → open drawer
        // }
          widget.sideMenuScaffoldKey?.currentState?.openEndDrawer();
      },
    ),
  ],
),
                   
                    SizedBox(
                      width: media.width,
                      height: media.width * 0.9,
                      child: CarouselSlider.builder(
                        itemCount: topPicksArr.length,
                        itemBuilder:
                            (BuildContext context, int itemIndex, int _) {
                          var iobj = topPicksArr[itemIndex] as Map? ?? {};
                          return TopPicksCell(iObj: iobj);
                        },
                        options: CarouselOptions(
                          autoPlay: true,
                          aspectRatio: 1,
                          enlargeCenterPage: true,
                          viewportFraction: 0.45,
                          enlargeFactor: 0.4,
                          enlargeStrategy: CenterPageEnlargeStrategy.zoom,
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),

            

            // ---------------------- CATEGORIES ----------------------
            StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection("categories")
                  .orderBy("createdAt", descending: true)
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Center(child: Text("No categories found"));
                }

                var categories = snapshot.data!.docs;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                      child: Text(
                        "Categories",
                        style: TextStyle(
                            fontSize: 22, fontWeight: FontWeight.w700),
                      ),
                    ),
                    SizedBox(
                      height: 140,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: categories.length,
                        itemBuilder: (context, index) {
                          var cat = categories[index].data() as Map<String, dynamic>;

                          return Container(
                            width: 120,
                            margin: const EdgeInsets.only(right: 16),
                            decoration: BoxDecoration(
                              color: TColor.textbox.withOpacity(0.3),
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: const [
                                BoxShadow(
                                    color: Colors.black12,
                                    blurRadius: 4,
                                    offset: Offset(0, 2)),
                              ],
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: cat["image"] != null
                                      ? Image.memory(
                                          base64Decode(cat["image"]),
                                          height: 70,
                                          width: 70,
                                          fit: BoxFit.cover,
                                        )
                                      : Image.asset(
                                          "assets/Images/placeholder.png",
                                          height: 70,
                                          width: 70,
                                          fit: BoxFit.cover,
                                        ),





















                                ),
                                const SizedBox(height: 8),
                                Text(
                                  cat["name"] ?? "No Name",
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                )
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
            ),


// ---------------------- BOOKS ----------------------


// StreamBuilder<QuerySnapshot>(
//   stream: FirebaseFirestore.instance
//       .collection("books")
//       .orderBy("createdAt", descending: true)
//       .snapshots(),
//   builder: (context, snapshot) {
//     if (snapshot.connectionState == ConnectionState.waiting) {
//       return const Center(child: CircularProgressIndicator());
//     }
  
//     if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
//       return const Center(child: Text("No books found"));
//     }

//     var books = snapshot.data!.docs;

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Padding(
//           padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//           child: Text(
//             "Books",
//             style: TextStyle(
//               fontSize: 22,
//               fontWeight: FontWeight.w700,
//             ),
//           ),
//         ),

//         // Horizontal List of Books
//         SizedBox(
//           height: 300, // increased height for description
//           child: ListView.separated(
//             scrollDirection: Axis.horizontal,
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             separatorBuilder: (context, index) => const SizedBox(width: 16),
//             itemCount: books.length,
//             itemBuilder: (context, index) {
//               var data = books[index].data() as Map<String, dynamic>;

//               String name = data["title"] ?? "No Name";
//               String author = data["author"] ?? "Unknown Author";
//               String description = data["description"] ?? "No description available";
//               String price = data["price"]?.toString() ?? "0";

//               return GestureDetector(
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => BookDetailsPage(bookData: data),
//                     ),
//                   );
//                 },
//                 child: Container(
//                   width: 180,
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(16),
//                     boxShadow: const [
//                       BoxShadow(
//                           color: Colors.black12,
//                           blurRadius: 4,
//                           offset: Offset(0, 2)),
//                     ],
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Book Image
//                       ClipRRect(
//                         borderRadius: const BorderRadius.only(
//                           topLeft: Radius.circular(16),
//                           topRight: Radius.circular(16),
//                         ),
//                         child: data["image"] != null
//                             ? Image.memory(
//                                 base64Decode(data["image"]),
//                                 height: 150,
//                                 width: double.infinity,
//                                 fit: BoxFit.cover,
//                               )
//                             : Image.asset(
//                                 "assets/Images/placeholder.png",
//                                 height: 150,
//                                 width: double.infinity,
//                                 fit: BoxFit.cover,
//                               ),
//                       ),

//                       Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             // Book Name
//                             Text(
//                               name,
//                               maxLines: 1,
//                               overflow: TextOverflow.ellipsis,
//                               style: const TextStyle(
//                                   fontWeight: FontWeight.bold, fontSize: 14),
//                             ),
//                             const SizedBox(height: 2),
//                             // Author
//                             Text(
//                               author,
//                               maxLines: 1,
//                               overflow: TextOverflow.ellipsis,
//                               style: TextStyle(
//                                 fontSize: 12,
//                                 color: Colors.grey[700],
//                               ),
//                             ),
//                             const SizedBox(height: 4),
//                             // Description
//                             Text(
//                               description,
//                               maxLines: 2,
//                               overflow: TextOverflow.ellipsis,
//                               style: TextStyle(
//                                 fontSize: 12,
//                                 color: Colors.grey[600],
//                               ),
//                             ),
//                             const SizedBox(height: 4),
//                             // Price
//                             Text(
//                               "PKR $price",
//                               style: const TextStyle(
//                                 color: Colors.green,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             const SizedBox(height: 6),
//                             // Add to Cart Button
//                             SizedBox(
//                               width: double.infinity,
//                               child: ElevatedButton.icon(
//                                 onPressed: () {
//                                   ScaffoldMessenger.of(context).showSnackBar(
//                                     SnackBar(content: Text("$name added to cart")),
//                                   );
//                                 },
//                                 icon: const Icon(Icons.shopping_cart_outlined),
//                                 label: const Text("Add to Cart"),
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor: TColor.primary,
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(12),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),

//         const SizedBox(height: 16), // spacing after slider
//       ],
//     );
//   },
// ),

StreamBuilder<QuerySnapshot>(
  stream: FirebaseFirestore.instance
      .collection("books")
      .orderBy("createdAt", descending: true)
      .snapshots(),
  builder: (context, snapshot) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return const Center(child: CircularProgressIndicator());
    }

    if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
      return const Center(child: Text("No books found"));
    }

    var books = snapshot.data!.docs;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Text(
            "Books",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),

        SizedBox(
          height: 300,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            separatorBuilder: (context, index) => const SizedBox(width: 16),
            itemCount: books.length,
            itemBuilder: (context, index) {
              var doc = books[index];
              var data = doc.data() as Map<String, dynamic>;
              data["docId"] = doc.id;

              String name = data["title"] ?? "No Title";
              String author = data["author"] ?? "Unknown Author";
              String description = data["description"] ?? "No description available";
              String price = data["price"]?.toString() ?? "0";

              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BookDetailsPage(bookData: data),
                    ),
                  );
                },
                child: Container(
                  width: 180,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [
                      BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                          offset: Offset(0, 2)),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(16),
                          topRight: Radius.circular(16),
                        ),
                        child: data["image"] != null
                            ? Image.memory(
                                base64Decode(data["image"]),
                                height: 150,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              )
                            : Image.asset(
                                "assets/Images/placeholder.png",
                                height: 150,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 14),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              author,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[700],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              description,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[600],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "PKR $price",
                              style: const TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton.icon(
                                    onPressed: () {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                            content: Text("$name added to cart")),
                                      );
                                    },
                                    icon: const Icon(Icons.shopping_cart_outlined),
                                    label: const Text("Add to Cart"),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: TColor.primary,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Container(
                                  decoration: BoxDecoration(
                                    color: TColor.primary,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: IconButton(
                                    icon: const Icon(Icons.bookmark_border,
                                        color: Colors.white),
                                    onPressed: () async {
                                      final userId =
                                          FirebaseAuth.instance.currentUser!.uid;
                                      await FirebaseFirestore.instance
                                          .collection("users")
                                          .doc(userId)
                                          .collection("wishlist")
                                          .doc(data["docId"])
                                          .set({
                                        "title": data["title"],
                                        "author": data["author"],
                                        "price": data["price"],
                                        "image": data["image"],
                                        "createdAt": FieldValue.serverTimestamp(),
                                      });

                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                            content: Text("$name added to Wishlist")),
                                      );
                                    },
                                  ),
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  },
),


// ---------------------- GENRES ----------------------
StreamBuilder<QuerySnapshot>(
  stream: FirebaseFirestore.instance
      .collection("genres")
      .orderBy("createdAt", descending: true)
      .snapshots(),
  builder: (context, snapshot) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return const Center(child: CircularProgressIndicator());
    }

    if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
      return const Center(child: Text("No genres found"));
    }

    var genres = snapshot.data!.docs;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Text(
            "Genres",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),

        SizedBox(
          height: 160, // slightly taller for description
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            separatorBuilder: (context, index) => const SizedBox(width: 16),
            itemCount: genres.length,
            itemBuilder: (context, index) {
              var g = genres[index].data() as Map<String, dynamic>;

              String name = g["name"] ?? "No Name";
              String description = g["description"] ?? "No description available";

              return Container(
                width: 140,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: TColor.textbox.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(
                        color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Dynamic Genre Image
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: g["image"] != null
                          ? Image.memory(
                              base64Decode(g["image"]),
                              height: 70,
                              width: 70,
                              fit: BoxFit.cover,
                            )
                          : Image.asset(
                              "assets/Images/placeholder.png",
                              height: 70,
                              width: 70,
                              fit: BoxFit.cover,
                            ),
                    ),
                    const SizedBox(height: 8),
                    // Genre Name
                    Text(
                      name,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                    const SizedBox(height: 4),
                    // Genre Description
                    Text(
                      description,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: TColor.subtitle.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 16), // spacing after slider
      ],
    );
  },
),

            // ---------------------- RECENTLY VIEWED ----------------------
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Text(
                "Recently Viewed",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
              ),
            ),
            SizedBox(
              height: media.width * 0.7,
              child: ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 8),
                  scrollDirection: Axis.horizontal,
                  itemCount: recentArr.length,
                  itemBuilder: ((context, index) {
                    var bObj = recentArr[index] as Map? ?? {};
                    return RecentlyCell(iObj: bObj);
                  })),
            ),

            const SizedBox(height: 20),

            // ---------------------- NEWSLETTER ----------------------
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Text(
                "Monthly Newsletter",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
              ),
            ),
            Container(
              width: double.maxFinite,
              margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
              decoration: BoxDecoration(
                  color: TColor.textbox.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(15)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Receive our monthly newsletter and receive updates on new stock, books and the occasional promotion.",
                    style: TextStyle(
                      color: TColor.subtitle,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 15),
                  RoundTextField(
                    controller: txtName,
                    hintText: "Name",
                  ),
                  const SizedBox(height: 15),
                  RoundTextField(
                    controller: txtEmail,
                    hintText: "Email Address",
                  ),
                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      MiniRoundButton(
                        title: "Sign Up",
                        onPressed: () {},
                      )
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
