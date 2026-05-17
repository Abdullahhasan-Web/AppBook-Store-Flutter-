import 'package:application/Auth/userDashboard.dart';
import 'package:application/Wishlist/BookListView.dart';
import 'package:application/account/account_view.dart';
import 'package:application/common/color_extension.dart';
import 'package:application/view/search/search_view.dart';
import 'package:flutter/material.dart';
import '../our_book/out_books_view.dart';
import 'package:firebase_auth/firebase_auth.dart';


class MainTabView extends StatefulWidget {
  const MainTabView({super.key});

  @override
  State<MainTabView> createState() => _MainTabViewState();
}

class _MainTabViewState extends State<MainTabView> with TickerProviderStateMixin {
  TabController? controller;
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  int selectedMenu = 0;

  final List<Map<String, dynamic>> menuItems = [
    {"name": "Home", "icon": Icons.home},
    {"name": "Our Books", "icon": Icons.book},
    {"name": "Our Stores", "icon": Icons.storefront},
    {"name": "Careers", "icon": Icons.business_center},
    {"name": "Sell With Us", "icon": Icons.attach_money},
    {"name": "Newsletter", "icon": Icons.newspaper},
    {"name": "Pop-up Leasing", "icon": Icons.open_in_new},
    {"name": "Account", "icon": Icons.account_circle},
  ];

  @override
  void initState() {
    controller = TabController(length: 5, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size;

    return Scaffold(
      key: scaffoldKey,
      endDrawer: _buildSideMenu(media),
      body: TabBarView(
        controller: controller,
        children: [
          UserDashboard(sideMenuScaffoldKey: scaffoldKey),
          const SearchView(),
          const BookListView(),
          const  AccountView(),
          const  AccountView(),

        ],
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  // --------------------- SIDE MENU ---------------------
  Widget _buildSideMenu(Size media) {
    return Drawer(
      width: media.width * 0.7,
      child: Container(
        decoration: BoxDecoration(
          color: TColor.dColor,
        ),
        child: Column(
          children: [
            const SizedBox(height: 60),
            Expanded(
              child: ListView.builder(
                itemCount: menuItems.length,
                itemBuilder: (context, index) {
                  var item = menuItems[index];
                  bool isSelected = selectedMenu == index;

                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                    selected: isSelected,
                    selectedTileColor: TColor.primary.withOpacity(0.2),
                    leading: Icon(
                      item["icon"],
                      color: isSelected ? TColor.primary : TColor.primary,
                      size: 28,
                    ),
                    title: Text(
                      item["name"],
                      style: TextStyle(
                        color: isSelected ? TColor.primary :  TColor.primary,
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                      ),
                    ),
                    onTap: () {
                      setState(() {
                        selectedMenu = index;
                      });
                      if (index == 1) {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const OurBooksView()));
                      } else if (index == 7) {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const AccountView()));
                      }
                      scaffoldKey.currentState?.closeEndDrawer();
                    },
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.settings, color: TColor.subtitle),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text("Terms", style: TextStyle(color: TColor.subtitle)),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text("Privacy", style: TextStyle(color: TColor.subtitle)),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  // --------------------- BOTTOM NAV ---------------------
  Widget _buildBottomNavigationBar() {
    return Container(
      decoration: BoxDecoration(
        color: TColor.primary,
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, -2)),
        ],
      ),
      child: TabBar(
        controller: controller,
        indicatorColor: Colors.transparent,
        labelColor: Colors.white,
        unselectedLabelColor: Colors.white54,
        tabs: const [
          Tab(icon: Icon(Icons.home), text: "Home"),
          Tab(icon: Icon(Icons.search), text: "Search"),
          Tab(icon: Icon(Icons.menu), text: "Wishlist"),
          Tab(icon: Icon(Icons.shopping_bag), text: "Cart"),
          Tab(icon: Icon(Icons.settings), text: "Account"),

        ],
      ),
    );
  }
}
