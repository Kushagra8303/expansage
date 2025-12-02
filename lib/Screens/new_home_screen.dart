// new_home_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:uiproject/component/transaction_list.dart';
import '../Widgets/home_Screen_Widegets/Income_Help_Banner.dart';
import '../Widgets/home_Screen_Widegets/balance_card.dart';
import '../Widgets/home_Screen_Widegets/home_header.dart';
import 'incomeTax&Expenses_help_Screen.dart';

class NewHomeScreen extends StatefulWidget {
  const NewHomeScreen({super.key});

  @override
  State<NewHomeScreen> createState() => _NewHomeScreenState();
}

class _NewHomeScreenState extends State<NewHomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller =
    AnimationController(duration: const Duration(seconds: 4), vsync: this)
      ..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _showHelpOverlay(BuildContext context) {
    showGeneralDialog(
      barrierLabel: "Help Form",
      barrierDismissible: true,
      barrierColor: Colors.black.withOpacity(0.5), // background blur
      transitionDuration: const Duration(milliseconds: 500),
      context: context,
      pageBuilder: (context, anim1, anim2) {
        return Align(
          alignment: Alignment.bottomCenter,
          child: const Money_Help_Option_screen(), // ✅ no Hero needed here now
        );
      },
      transitionBuilder: (context, anim1, anim2, child) {
        return SlideTransition(
          position: Tween(begin: const Offset(0, 1), end: Offset.zero)
              .animate(CurvedAnimation(
              parent: anim1, curve: Curves.easeOutCubic)),
          child: FadeTransition(opacity: anim1, child: child),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final mediaHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              Stack(
                children: [
                  SizedBox(height: mediaHeight * 0.3, child:  HomeHeader()),

                  Padding(
                    padding: EdgeInsets.only(
                        left: 30.0, right: 30, top: mediaHeight * 0.22),
                    child: const BalanceCard(),
                  ),

                  IncomeHelpBanner(),
                  /// 🟢 Help Container

                ],
              ),
            ],
          ),
          SizedBox(
            height: 10.h,
          ),
          /// 🧾 Scrollable Transaction List
          Padding(
            padding: EdgeInsets.only(top: mediaHeight * 0.465),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: isDarkMode
                          ? Theme.of(context).scaffoldBackgroundColor
                          : Colors.white,
                    ),
                    child: const TransactionList(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
































// // NEW UPDATED FILE: new_home_screen.dart
//
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:uiproject/component/transaction_list.dart';
// import '../Widgets/home_Screen_Widegets/balance_card.dart';
// import '../Widgets/home_Screen_Widegets/home_header.dart';
//
// class NewHomeScreen extends StatefulWidget {
//   const NewHomeScreen({super.key});
//
//   @override
//   State<NewHomeScreen> createState() => _NewHomeScreenState();
// }
//
// class _NewHomeScreenState extends State<NewHomeScreen>   with SingleTickerProviderStateMixin{
//   late AnimationController _controller;
//
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     _controller = AnimationController(
//       duration: Duration(seconds: 4),
//       vsync: this,
//     )..repeat();
//   }
// @override
// void dispose() {
//   _controller.dispose();
//   super.dispose();
// }
//
//
//
// @override
//   Widget build(BuildContext context) {
//     final isDarkMode = Theme.of(context).brightness == Brightness.dark;
//     final mediaHeight = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//       body: Stack(
//         children: [
//           // Background: HomeHeader and BalanceCard (fixed)
//           Column(
//             children: [
//
//
//              Stack(
//                children: [
//
//                  SizedBox(
//                    height: mediaHeight * 0.3,
//                    child:  HomeHeader(),
//                  ),
//                   Padding(
//                    padding: EdgeInsets.only(left: 30.0,right: 30,top: mediaHeight * 0.23),
//                    child: BalanceCard(),
//                  ),
// //////////////////////////////////////////////////////////////////////////////////
//                  Padding(
//                    padding:  EdgeInsets.only(left: 20.0,right: 20,top: 120.h),
//                    child: Center(
//                      child: AnimatedBuilder(
//                        animation: _controller,
//                        builder: (context, child) {
//                          return Container(
//                            padding:isDarkMode? EdgeInsets.all(3):EdgeInsets.all(1), // border thickness
//                            decoration: BoxDecoration(
//                              borderRadius: BorderRadius.circular(20),
//                              gradient: SweepGradient(
//                                startAngle: 0.0,
//                                endAngle: 3.14 * 2,
//                                colors:isDarkMode
//                                     ?[Color(0xFFD44D5C), Colors.blue, Color(0xFFD44D5C)]
//                                    :[Colors.white.withOpacity(0.7),
//                                  Colors.white.withOpacity(0.7), Colors.white.withOpacity(0.7)],
//                                transform: GradientRotation(_controller.value * 6.28),
//                              ),
//                            ),
//                            child: Container(
//                              height: 40.h,
//                              padding: EdgeInsets.symmetric(horizontal: 16),
//                              decoration: BoxDecoration(
//                                borderRadius: BorderRadius.circular(20),
//                                color: isDarkMode?Theme.of(context).scaffoldBackgroundColor:
//                                    Theme.of(context).colorScheme.primary.withOpacity(0.1),
//
//                              ),
//                              child: Row(
//                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                children: [
//                                  FaIcon(
//                                    FontAwesomeIcons.handHoldingDollar,
//                                    color: isDarkMode
//                                        ? Color(0xFFD44D5C)
//                                        : Theme.of(context).colorScheme.primary,
//                                  ),
//                                  Text("Hii did need any Help",style: TextStyle(fontSize: 18.sp,fontWeight: FontWeight.bold),),
//                                  InkWell(
//                                      onTap:(){
//
//                                      },
//                                      child: Icon(Icons.arrow_forward_ios_outlined,color:isDarkMode?Color(0xFFD44D5C): Theme.of(context).colorScheme.primary,)),
//                                ],
//                              ),
//                            ),
//                          );
//                        },
//                      ),
//                    ),
//                  ),
//                ],
//              ),
//
//
//             ],
//           ),
//
//           // Foreground: Scrollable content
//           Padding(
//             padding: EdgeInsets.only(top: mediaHeight * 0.45),
//             child: SingleChildScrollView(
//
//               child: Column(
//
//                 children: [
//                   Container(
//
//                     decoration: BoxDecoration(
//                       color: isDarkMode
//                           ? Theme.of(context).scaffoldBackgroundColor
//                           : Colors.white
//                       ,
//                     ),
//                     child: const TransactionList(),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//           // Container(
//           //   height: 20.h,
//           //
//           //   decoration: BoxDecoration(
//           //     borderRadius: BorderRadius.circular(20),
//           //     color:Theme.of(context).scaffoldBackgroundColor,
//           //     border: Border.(
//           //         gradient:
//           //     )
//           //
//           //   ),
//           //   child:Row(
//           //     children: [
//           //       FaIcon(FontAwesomeIcons.handHoldingDollar, color:isDarkMode?Color(0xFFD44D5C):Colors.yellowAccent,),
//           //       SizedBox(width: 20.w,),
//           //       Text("Hii did need any Help"),
//           //       SizedBox(width: 20.w,),
//           //       Icon(Icons.arrow_forward_ios_outlined)
//           //     ],
//           //   ) ,
//           // )
//         ],
//       ),
//     );
//   }
// }
//
































// import 'package:flutter/material.dart';
// import 'package:uiproject/Widgets/home_Screen_Widegets/transaction_list.dart';
//
// import '../Widgets/home_Screen_Widegets/balance_card.dart';
// import '../Widgets/home_Screen_Widegets/home_header.dart';
//
//
// class NewHomeScreen extends StatefulWidget {
//   const NewHomeScreen({super.key});
//
//   @override
//   State<NewHomeScreen> createState() => _NewHomeScreenState();
// }
//
// class _NewHomeScreenState extends State<NewHomeScreen> {
//   int _selectedIndex = 0;
//
//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final isDarkMode = Theme.of(context).brightness == Brightness.dark;
//     return SizedBox(
//       child: Stack(
//         children: [
//           Scaffold(
//             body: SingleChildScrollView(
//               child: Stack(
//                 children:[ Container(
//                   child: Column(
//                     children: [
//                       Stack(
//                         children: [
//                           HomeHeader(),
//                           const Positioned(
//                             child: Padding(
//                               padding: EdgeInsets.only(left: 30.0,right: 30,top: 180),
//                               child: SizedBox(
//
//                                 child: BalanceCard(),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 20),
//
//                       // Transaction History Section
//                       SizedBox(
//                         child: Padding(
//                           padding:  EdgeInsets.symmetric(horizontal: 0),
//                           child: Container(
//                             decoration:  BoxDecoration(
//                               color:isDarkMode?Theme.of(context).scaffoldBackgroundColor : Colors.white,
//
//                             ),
//                             child:  TransactionList(),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//
//                 ]
//               ),
//             ),
//
//             // bottomNavigationBar:
//             //     BottomNavBar(),
// //bottomNavigationBar: BottomNavBar(),
//           ),
//
//         ],
//       ),
//     );
//   }
// }
