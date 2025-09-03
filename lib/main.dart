import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:statemanegprd/Provider/Slider_Provider.dart';
import 'package:statemanegprd/Provider/Theme_Provider.dart';
import 'package:statemanegprd/Provider/fvtProvider.dart';
import 'package:statemanegprd/Screens/count_Screen.dart';
import 'package:statemanegprd/Theme/Dark_Theme.dart';
import 'package:statemanegprd/Theme/Light_Theme.dart';

import 'Provider/Count_Provider.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {






    return MultiProvider( //if we have multiple provider class we will use this
      providers: [
        ChangeNotifierProvider(create: (_)=>CountProvider()),
        ChangeNotifierProvider(create: (_)=>SliderProvider()),
        ChangeNotifierProvider(create: (_)=>FvtProvider()),
        ChangeNotifierProvider(create: (_)=>ThemeProvider()),

      ],
      child: Consumer<ThemeProvider>(builder: (context, value, child) {
        return MaterialApp(
          title: 'Flutter Demo',
          themeMode: value.myThemeData,
          darkTheme: DarkMode,
          theme: LightMode,
          debugShowCheckedModeBanner: false,
          home: CountScrren(),
        );

      }),

    );





    // return ChangeNotifierProvider(// we provide this class to the whole app. we provide the global context of the class
    //   create: (_)=>CountProvider(),
    //   child: MaterialApp(
    //     title: 'Flutter Demo',
    //     debugShowCheckedModeBanner: false,
    //     theme: ThemeData(
    //         fontFamily: "Inter"
    //
    //     ),
    //     home: CountScrren(),
    //   ),
    //
    // );

  }
}
