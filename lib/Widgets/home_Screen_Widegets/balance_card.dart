import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BalanceCard extends StatelessWidget {
  const BalanceCard({super.key});



  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Container(
      height: 195.h,
      padding:  EdgeInsets.all(20),
      decoration: BoxDecoration(

        color: Theme.of(context).colorScheme.secondary,//Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color:isDarkMode? Color(0xFFD44D5C):Colors.white.withOpacity(0.9),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Total Balance Header
           Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    'Total Balance',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(width: 8),
                  Icon(
                    Icons.keyboard_arrow_down,
                    color: Colors.white,

                    size: 20.sp,
                  ),
                ],
              ),
              Icon(
                Icons.more_horiz,
                color: Colors.white,
                size: 24.sp,

              ),
            ],
          ),

          const SizedBox(height: 10),

          // Balance Amount
           Text(
            '\$ 2,453.00',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28.sp,
              fontWeight: FontWeight.bold,
            ),
          ),

           SizedBox(height: 18.h),

          // Income and Expenses Row
          Row(
            children: [
              // Income Section
              Expanded(
                child: Row(
                  children: [
                    Container(
                      padding:  EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color:isDarkMode? Color(0xFFD44D5C): Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child:  Icon(
                        Icons.arrow_downward,
                        color: Colors.white,
                        size: 16.5.sp,
                        fontWeight:FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 12),
                     Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Income',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14.3.sp,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          '\$ 1,840.00',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
SizedBox(width: 15.w,),
              // Expenses Section
              Expanded(
                child: Row(
                  children: [
                    Container(
                      padding:  EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color:isDarkMode? Color(0xFFD44D5C): Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child:  Icon(
                        Icons.arrow_upward,
                        color: Colors.white,
                        size: 16.5.sp,
                        fontWeight:FontWeight.bold,

                      ),
                    ),
                     SizedBox(width: 12),
                     Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Expenses',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14.3.sp,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          '\$ 284.00',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
