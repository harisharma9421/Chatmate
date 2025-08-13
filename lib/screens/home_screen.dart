import 'package:chatmate/common/widgets/custom_button.dart';
import 'package:chatmate/features/auth/screens/login_screen.dart';
import 'package:chatmate/screens/widgets/colors.dart';
import 'package:flutter/material.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  void navigateToLoginScreen(BuildContext context){
    Navigator.pushNamed(context, LoginScreen.routeName);
  }
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return  Scaffold(
       body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 50),
            const Text('Welcome to Chat Mate',
            style: TextStyle(
              fontSize: 33,
              fontWeight: FontWeight.w600,
            ),
            ),
            SizedBox(height: size.height/12),
            Image.asset('images/chatmate_logo.png',
            ),
            SizedBox(height: size.height/8),
            const Padding(
              padding: EdgeInsets.all(20.0),
              child: Text('ChatMate revolutionizes your mobile experience by combining seamless chatting, social media browsing, and document scanning into one sleek application. Stay connected, informed, and organized with ChatMate - your all-in-one digital companion.',style: TextStyle(color:greyColor,
              fontSize: 15,
              ),
              ),
            ),
            SizedBox(height: size.height/10),
            const Padding(
              padding: EdgeInsets.all(20.0),
              child: Text('Read our Privacy Policy. Tap "Agree and continue" to accept the Terms of Service.',style: TextStyle(color:greyColor,
              fontSize: 15,
              fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
              ),
              
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: size.width*0.85,
              child: CustomButton(text:'AGREE AND CONTINUE', onPressed: () => navigateToLoginScreen(context),
              ),
              ),
          ],
        ),
       )
    );
  }
}