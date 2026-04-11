import 'package:animoo_app/core/resources/routes_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyAnimoo extends StatelessWidget {
  const MyAnimoo({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(375, 812),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(scaffoldBackgroundColor: Color(0xffFFFFFF)),
        onGenerateRoute: RoutesManager.onGenerateRoute,
      ),
    );
  }
}
