import 'package:flutter/material.dart';

class HelpPage extends StatelessWidget {
  const HelpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Help Center",style: TextStyle(color:const Color(0xFF54408C),fontWeight: FontWeight.w700,fontSize:22),), centerTitle: true,),
      body: const Center(child: Text("Help Center Page",style: TextStyle(color:Colors.grey,fontWeight: FontWeight.w400,fontSize:18),)),
    );
  }
}