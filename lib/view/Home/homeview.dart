import 'package:application/common/color_extension.dart';
import 'package:application/common_widget/genres_cell.dart';
import 'package:application/view/book_reading/book_reading_view.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';




import '../../common_widget/top_picks_cell.dart';
import '../../common_widget/best_seller_cell.dart';
import '../../common_widget/genres_cell.dart';
import '../../common_widget/recently_cell.dart';
import '../../common_widget/round_button.dart';
import '../../common_widget/round_textfield.dart';

import '../main_tab/main_tab_view.dart';

class HomeView extends StatefulWidget {
   final GlobalKey<ScaffoldState>? sideMenuScaffoldKey;
  const HomeView({super.key, this.sideMenuScaffoldKey});
  // const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {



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

  List bestArr = [
    {
      "name": "Fatherhood",
      "author": "by Christopher Wilson",
      "img": "assets/Images/4.jpg",
      "rating": 5.0
    },
    {
      "name": "In A Land Of Paper Gods",
      "author": "by Rebecca Mackenzie",
      "img": "assets/Images/5.jpg",
      "rating": 4.0
    },
    {
      "name": "Tattletale",
      "author": "by Sarah J. Noughton",
      "img": "assets/Images/6.jpg",
      "rating": 3.0
    }
  ];

  List genresArr = [
    {
      "name": "Graphic Novels",
      "img": "assets/Images/g1.png",
    },
    {
      "name": "Graphic Novels",
      "img": "assets/Images/g1.png",
    },
    {
      "name": "Graphic Novels",
      "img": "assets/Images/g1.png",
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



  @override
  Widget build(BuildContext context) {

var media = MediaQuery.of(context).size;

    return 
    
  Scaffold(
      backgroundColor: Colors.white,
      body:
      SingleChildScrollView(
child: Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Stack(
      alignment: Alignment.topCenter,
      children: [
        Align(
          child: Transform.scale(
            scale: 1.2,
            origin: Offset(0, media.width * 0.8,),
            child:Container(width: media.width, 
            height: media.width,
            decoration: BoxDecoration(
              color: TColor.primary,
              borderRadius: BorderRadius.circular(media.width * 0.5)),
              ),
          ) 
          
          ),
        



Column(
  mainAxisAlignment: MainAxisAlignment.start,
  mainAxisSize: MainAxisSize.min,

  children: [

    SizedBox(height: media.width * 0.1,),

// AppBar(
//   backgroundColor: Colors.transparent,
//   elevation: 0,

//   title:  Row(children: const [ Text("Our Top Picks", 
  
  
//   style:  TextStyle(color: Colors.white,fontSize: 22 , 
//   fontWeight: FontWeight.w700),)
  
  
//    ],
  
  
  
  
//   ),
//   leading: Container(),
//   leadingWidth: 1,

  
  
  
//   // , leading: Container(),
//   actions: [
//   IconButton(onPressed: (){



//     // sideMenuScaffoldKey.currentState?.openEndDrawer();
//     // Scaffold.of(context).openEndDrawer();
//      widget.sideMenuScaffoldKey?.currentState?.openEndDrawer();

// // sideMenuScaffoldKey.

    
//   }, icon: Icon(Icons.menu))
// ],),

AppBar(
  backgroundColor: Colors.transparent,
  elevation: 0,
  title: Row(
    children: const [
      Text(
        "Our Top Picks",
        style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.w700),
      ),
    ],
  ),
  leading: null, // make sure it’s null
  actions: [


    
    // IconButton(
    //   onPressed: () {
    //     widget.sideMenuScaffoldKey?.currentState?.openEndDrawer();
    //   },
    //   icon: Icon(Icons.menu),
    // )

    IconButton(
  icon: Icon(Icons.menu),
  onPressed: () {
    widget.sideMenuScaffoldKey?.currentState?.openEndDrawer();
  },
)

  ],
),





// SizedBox(height: media.width * 0.1,),





SizedBox(

  width: media.width,
  height: media.width * 0.9,
    child: CarouselSlider.builder(
  itemCount: topPicksArr.length,
  itemBuilder: (BuildContext context, int itemIndex, int pageViewIndex) {
   var iobj = topPicksArr[itemIndex] as Map? ?? {};
    return
    TopPicksCell(
           iObj: iobj,
                          );



  }, options: CarouselOptions(
    autoPlay: true,
    aspectRatio: 1,
    enlargeCenterPage: true,
    viewportFraction: 0.45,
    enlargeFactor: 0.4,
    enlargeStrategy: CenterPageEnlargeStrategy.zoom,


  ),
    
),
),


  Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(children: [
                        Text(
                          "Bestsellers",
                          style: TextStyle(
                              color: TColor.text,
                              fontSize: 22,
                              fontWeight: FontWeight.w700),
                        )
                      ]),
                    ),
                   
                   
//   SizedBox(
//                       height: media.width * 0.9,
//                       child: ListView.builder(
//                           padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 8),
//                           scrollDirection: Axis.horizontal,
//                           itemCount: bestArr.length,
//                           itemBuilder: ((context, index) {
//                             var bObj = bestArr[index] as Map? ?? {};
// return
// BestSellerCell(bObj: bObj);
//                             // return GestureDetector(
//                             //   onTap: (){
//                             //     Navigator.push(context, MaterialPageRoute(builder: (context) => BookReadingView(bObj: bObj,) ) );
//                             //   },
//                             //   child: BestSellerCell(
//                             //     bObj: bObj,
//                             //   ),
                            
//  return GestureDetector(
//                               onTap: (){
//                                 Navigator.push(context, MaterialPageRoute(builder: (context) => BookReadingView(bObj: bObj,) ) );
//                               },
//                               child: BestSellerCell(
//                                 bObj: bObj,
//                               ),
//                             );



//                           })),
//                     ),


 SizedBox(
                      height: media.width * 0.9,
                      child: ListView.builder(
                          padding: const EdgeInsets.symmetric(
                              vertical: 15, horizontal: 8),
                          scrollDirection: Axis.horizontal,
                          itemCount: bestArr.length,
                          itemBuilder: ((context, index) {
                            var bObj = bestArr[index] as Map? ?? {};

                            return GestureDetector(
                              onTap: (){
                                Navigator.push(context, MaterialPageRoute(builder: (context) => BookReadingView  (bObj: bObj,) ) );
                              },
                              child: BestSellerCell(
                                bObj: bObj,
                              ),
                            );
                          })),
                    ),




  Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(children: [
                        Text(
                          "Genres",
                          style: TextStyle(
                              color: TColor.text,
                              fontSize: 22,
                              fontWeight: FontWeight.w700),
                        )
                      ]),
                    ),
                   
                   

  SizedBox(
                      height: media.width * 0.6,
                      child: ListView.builder(
                          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 8),
                          scrollDirection: Axis.horizontal,
                          itemCount: genresArr.length,
                          itemBuilder: ((context, index) {
                            var bObj = genresArr[index] as Map? ?? {};
return
GenresCell(
                              bObj: bObj,
                              bgcolor: index % 2 == 0
                                  ? TColor.color1
                                  : TColor.color2,
                            );
                            // return GestureDetector(
                            //   onTap: (){
                            //     Navigator.push(context, MaterialPageRoute(builder: (context) => BookReadingView(bObj: bObj,) ) );
                            //   },
                            //   child: BestSellerCell(
                            //     bObj: bObj,
                            //   ),
                            
                          })),
                    ),

SizedBox(
                      height: media.width * 0.1,
                    ),

                    
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(children: [
                        Text(
                          "Recently Viewed",
                          style: TextStyle(
                              color: TColor.text,
                              fontSize: 22,
                              fontWeight: FontWeight.w700),
                        )
                      ]),
                    ),


                     SizedBox(
                      height: media.width * 0.7,
                      child: ListView.builder(
                          padding: const EdgeInsets.symmetric(
                              vertical: 15, horizontal: 8),
                          scrollDirection: Axis.horizontal,
                          itemCount: recentArr.length,
                          itemBuilder: ((context, index) {
                            var bObj = recentArr[index] as Map? ?? {};

                            return RecentlyCell(
                              iObj: bObj,
                            );
                          })),
                    ),


                     SizedBox(
                      height: media.width * 0.1,
                    ),

                     Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(children: [
                        Text(
                          "Monthly Newsletter",
                          style: TextStyle(
                              color: TColor.text,
                              fontSize: 22,
                              fontWeight: FontWeight.w700),
                        )
                      ]),
                    ),














   Container(
                      width: double.maxFinite,
                      margin: const EdgeInsets.symmetric(
                          vertical: 20, horizontal: 20),
                      padding: const EdgeInsets.symmetric(
                          vertical: 15, horizontal: 15),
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

                             const SizedBox(
                              height: 15,
                            ),

                             RoundTextField(
                              controller: txtName,
                              hintText: "Name",
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            RoundTextField(
                              controller: txtEmail,
                              hintText: "Email Address",
                            ),

                            const SizedBox(
                              height: 15,
                            ),

                            Row(mainAxisAlignment: MainAxisAlignment.end,children: [
                              MiniRoundButton(title: "Sign Up", onPressed: 
                              (){}, )
                            ],)


                          ]),
                    ),
                  













                     SizedBox(
                      height: media.width * 0.1,
                    ),
                    

],)

      ],
    )
  ],
),
      ),
    );
 
  }
}