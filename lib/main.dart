import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:news_c15_str/Screens/home_screen.dart';
import 'package:news_c15_str/models/NewsDataResponse.dart';
import 'package:news_c15_str/models/sources_reponse.dart';
import 'package:news_c15_str/observer.dart' show MyBlocObserver;

void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(SourcesAdapter());
  Hive.registerAdapter(SourcesResponseAdapter());
  Hive.registerAdapter(NewsDataResponseAdapter());
  Hive.registerAdapter(ArticlesAdapter());
  Bloc.observer = MyBlocObserver();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GlobalLoaderOverlay(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: HomeScreen.routeName,
        routes: {HomeScreen.routeName: (context) => HomeScreen(),

        },
      ),
    );
  }
}
