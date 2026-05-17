import 'package:application/Books/BookList.dart';
import 'package:application/Genres/GenreList.dart';
import 'package:application/products/product_list.dart';
import 'package:flutter/material.dart';
import '../../Category/add_category.dart';
import '../../Category/categoryList.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  int _selected = 0;

  final List<Map<String, dynamic>> menu = [
    {"title": "Dashboard", "icon": Icons.dashboard},
    {"title": "Categories", "icon": Icons.category},
    {"title": "Books", "icon": Icons.add_box},
    {"title": "Genres", "icon": Icons.add_box},

    {"title": "Users", "icon": Icons.people},
  ];

  Widget _loadPage() {
    switch (_selected) {
      case 0:
        return _DashboardBody();
      case 1:
        return const CategoryList();
      case 2:
        return const BookList();
      case 3:
        return const GenreList();
      case 4:
        return const Center(child: Text("Users Screen"));
      default:
        return _DashboardBody();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: Column(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.deepPurple),
              child: Row(
                children: const [
                  Icon(Icons.admin_panel_settings, size: 40, color: Colors.white),
                  SizedBox(width: 10),
                  Text("Admin Panel",
                      style: TextStyle(color: Colors.white, fontSize: 20)),
                ],
              ),
            ),

            // menu items
            ...List.generate(menu.length, (index) {
              return ListTile(
                leading: Icon(
                  menu[index]["icon"],
                  color: _selected == index
                      ? Colors.deepPurple
                      : Colors.grey[600],
                ),
                title: Text(
                  menu[index]["title"],
                  style: TextStyle(
                      color: _selected == index
                          ? Colors.deepPurple
                          : Colors.grey[700],
                      fontWeight:
                          _selected == index ? FontWeight.bold : FontWeight.w500),
                ),
                onTap: () {
                  setState(() => _selected = index);
                  Navigator.pop(context);
                },
              );
            }),

            const Spacer(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("Logout",
                  style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
              onTap: () {},
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),

      appBar: AppBar(
        title: Text(menu[_selected]["title"]),
        backgroundColor: Colors.deepPurple,
      ),

      body: _loadPage(),
    );
  }
}

// ---------------- SIMPLE DASHBOARD BODY ----------------
class _DashboardBody extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(" Admin Dashboard ",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),

          const SizedBox(height: 20),

          // Stats Cards
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _statCard("Categories", "24", Icons.category, Colors.blue),
              _statCard("Products", "80", Icons.add_box, Colors.orange),
              _statCard("Users", "1200", Icons.people, Colors.green),
            ],
          ),

          const SizedBox(height: 20),

          const Text("Recent Categories",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

          const SizedBox(height: 10),

          // SIMPLE category list (dummy)
          ...List.generate(
            3,
            (i) => Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.deepPurple.shade100,
                  child: const Icon(Icons.food_bank),
                ),
                title: Text("Category $i"),
                subtitle: const Text("Description here..."),
              ),
            ),
          ),

          const SizedBox(height: 20),

          const Text("Recent Products",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

          const SizedBox(height: 10),

          // SIMPLE product list (dummy)
          ...List.generate(
            3,
            (i) => Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.orange.shade100,
                  child: const Icon(Icons.add_box),
                ),
                title: Text("Product $i"),
                subtitle: const Text("Product description here..."),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _statCard(String title, String value, IconData icon, Color color) {
    return Container(
      width: 110,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))
          ]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 30),
          const SizedBox(height: 10),
          Text(value,
              style:
                  const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Text(title, style: TextStyle(color: Colors.grey[600])),
        ],
      ),
    );
  }
}
