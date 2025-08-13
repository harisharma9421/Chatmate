import 'package:chatmate/common/widgets/error.dart';
import 'package:chatmate/common/widgets/loader.dart';
import 'package:chatmate/features/auth/controller/auth_controller.dart';
import 'package:chatmate/firebase_options.dart';
import 'package:chatmate/router.dart';
import 'package:chatmate/screens/home_screen.dart';
import 'package:chatmate/screens/widgets/colors.dart';
import 'package:chatmate/screens/widgets/mobile_layout_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
);
  runApp(const ProviderScope(child: MyApp(),
  ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
     debugShowCheckedModeBanner: false,
     title: 'ChatMate UI',
     theme: ThemeData.dark().copyWith(
      scaffoldBackgroundColor: backgroundColor,
      appBarTheme: const AppBarTheme(
        color: backgroundColor
      )
     ),
     onGenerateRoute: (settings) => generateRoute(settings),
     home: ref.watch(userDataAuthProvider).when(data: (user) {
      if(user == null){
        return const HomeScreen();
      }
      return const MobileLayoutScreen();
     }, 
     error: (err, trace){
      return ErrorScreen(error: err.toString(),
      );
     }, loading: ()=> const Loader(),
     ),
    );
  }
}

