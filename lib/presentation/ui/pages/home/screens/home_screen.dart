// presentation/ui/pages/home/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:vector_graphics/vector_graphics_compat.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  
    
    Scaffold(
      backgroundColor: Colors.black,
      body:
      Stack(
         fit: StackFit.expand, 
        children: [
           SvgPicture(
            const AssetBytesLoader('assets/backgrounds/cosmic_background.svg.vg'),
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
      
      SingleChildScrollView( 
       child : SafeArea(
        child:Center(child: Text("Home Screen"))),
      ),
        ]
      ),  
    );
  }
}
