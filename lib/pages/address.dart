import 'package:flutter/material.dart';

class AddressPage extends StatelessWidget {
  const AddressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(
      title: Text('Location'),
      centerTitle: true,
    ),
    body: Column(children: [
     Image.asset('assets/images/localisation.png')
  ],),
  );
  }
}