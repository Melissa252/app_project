import 'package:flutter/material.dart';

class MyAccountPage extends StatelessWidget {
  const MyAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(title: Text('My Account',style:TextStyle(fontWeight:FontWeight.w700,fontSize: 24)),centerTitle: true,),
     body: Padding(
       padding: const EdgeInsets.symmetric(horizontal: 12.0),
       child: Column(
       crossAxisAlignment: CrossAxisAlignment.start,
       children: [
       SizedBox(height:8),
       Padding(
         padding: const EdgeInsets.only(left: 150.0),
         child: Column(
           children: [
             CircleAvatar(
             radius:44,
             backgroundColor: Colors.black,
             child: Icon(
             Icons.person, 
             color: Colors.white, 
             size: 45,
             ),
             ),
             SizedBox(height:12),
             Text('Change Picture',style: TextStyle(fontWeight: FontWeight.w700,color:const Color(0xFF54408C) ),)
           ],
         ),
       ),
       
      SizedBox(height:28),

      const Text(
        'Name',
        style: TextStyle(fontFamily: 'Roboto', fontWeight: FontWeight.w500),
      ),
       
      TextField(
        decoration: InputDecoration(
        labelStyle: const TextStyle(color: Colors.grey),
        border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: const Color.fromARGB(179, 243, 243, 243),
       ),
      ),
       
      SizedBox(height:16),

      const Text(
        'Email',
        style: TextStyle(fontFamily: 'Roboto', fontWeight: FontWeight.w500),
      ),
       
      TextField(
        decoration: InputDecoration(
        labelStyle: const TextStyle(color: Colors.grey),
        border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: const Color.fromARGB(179, 243, 243, 243),
       ),
      ),
       
      SizedBox(height:16),

      const Text(
        'Phone Number',
        style: TextStyle(fontFamily: 'Roboto', fontWeight: FontWeight.w500),
      ),
       
      SizedBox(height:16),

      TextField(
        decoration: InputDecoration(
        labelStyle: const TextStyle(color: Colors.grey),
        border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: const Color.fromARGB(179, 243, 243, 243),
       ),
           ),
           
       SizedBox(height:16),

      const Text(
        'Password',
        style: TextStyle(fontFamily: 'Roboto', fontWeight: FontWeight.w500),
      ),
            
      TextField(
        decoration: InputDecoration(
        labelStyle: const TextStyle(color: Colors.grey),
        border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: const Color.fromARGB(179, 243, 243, 243),
      ),
    ),
       
    SizedBox(height:20),

           ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF54408C),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              minimumSize: const Size(double.infinity, 50), 
            ),
            child: const Text(
              'Save Changes',
              style: TextStyle(
                fontFamily: 'Roboto',
                fontWeight: FontWeight.w700,
                fontSize: 16, 
              ),
            ),
          )

         
         ],),
     ),
  );
  }
}