import 'package:application/common/color_extension.dart';
import 'package:flutter/material.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  int page = 0;
PageController controller = PageController();
List pageArr =[
  {"title" : "Discounted\nSecondhand Books","sub_title" : "Used and near new secondhand books at great price.","image" : "assets/images/on_1.png"},
  {"title" : "20 Book Grocers \n Nationally","sub_title" : "We've successfully opened 20 stores across Australia","image" : "assets/images/on_2.png"},
  {"title" : "Sell or Recyle Your Old \n Books With Us ","sub_title" : "If you're looking to downsize, sell or recycle old books, the book Grocer can help.","image" : "assets/images/on_3.png"}

];

@override
  void initState() {
    // TODO: implement initState
    super.initState();


    controller.addListener((){
page = controller?.page?.round() ?? 0;
if(mounted){
setState(() {
  
});
};
setState(() {
  
});

    });
  }


  @override
  Widget build(BuildContext context) {  
    var media = MediaQuery.of(context).size;


    return Scaffold(


backgroundColor: Colors.white,



      body: SafeArea( child: 
        
        Stack(children: [
          PageView.builder(
            controller: controller,
            itemCount: pageArr.length,
            
            itemBuilder: (context, index){
              var pobj =pageArr[index] as Map? ?? {};
            return Container(
              width: media.width,
              padding: const EdgeInsets.symmetric(horizontal: 15 , vertical: 50),
              child: Column(
                // mainAxisAlignment: ,
                children: [
                  Text(
                    
                    pobj["title"].toString(),
                    textAlign: TextAlign.center,
                     style: TextStyle(
                      color: TColor.primary,
                       fontSize: 30 , 
                       fontWeight: FontWeight.w600
                       )),

 const SizedBox(height: 15,),

  Text(
                    
                    pobj["sub_title"].toString(),
                    textAlign: TextAlign.center,
                     style: TextStyle(
                      color: TColor.primarylight,
                       fontSize:14 ,
                        
                       ),
                       
                       
                       ),


 SizedBox(width: media.width * 0.8),
                    
Image.asset(
  pobj["image"].toString(),
   width: media.width * 0.8,
   height: media.width * 0.8,
   fit: BoxFit.fitWidth,
   
   ),


                ],
              ),
            );









          })
        ],)
    ),
    );
  }
}