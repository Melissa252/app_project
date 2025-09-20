import 'package:flutter/material.dart';

class AddressPage extends StatelessWidget {
  const AddressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(
      title: const Text("Location",style: TextStyle(color:const Color(0xFF54408C),fontWeight: FontWeight.w700,fontSize:22),), centerTitle: true,
    ),
    body: const Center(child: Text("No Address available",style: TextStyle(color:Colors.grey,fontWeight: FontWeight.w400,fontSize:18),)),
  );
  }
}