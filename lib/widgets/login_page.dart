import 'package:flutter/material.dart';
import 'package:app_project/widgets/social_button.dart';

class LogInPage  extends StatelessWidget {
  const LogInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(

     appBar: AppBar(leading: Padding(
       padding: const EdgeInsets.only(left: 20.0),
       child: Icon(Icons.arrow_back),
     )),

     body: Padding(
       padding: const EdgeInsets.only(left: 24.0),
       child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 4),

          Column(children: [
           Text('Welcome Back👋' , style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold,),),

           Padding(
             padding: const EdgeInsets.only(right: 80.0),
             child: Text('Sign to your account', style: TextStyle(color: Colors.grey, fontSize: 18),),
           ),
          ],),
        
        SizedBox(height: 20),

        Text('Email', style: TextStyle(fontFamily: 'Roboto', fontWeight: FontWeight.w500),),
       
        TextField(
          decoration: InputDecoration(
           labelText: "Your email",
           labelStyle: TextStyle(color: Colors.grey),
           border: OutlineInputBorder(
           borderRadius: BorderRadius.circular(4),
           borderSide: BorderSide.none,
          ),
           filled: true,
           fillColor: const Color.fromARGB(179, 243, 243, 243),
        ),
        ),
       
        Text('Password', style: TextStyle(fontFamily: 'Roboto', fontWeight: FontWeight.w500),),
       
        TextField(
          decoration: InputDecoration(
           labelText: "Your password",
           labelStyle: TextStyle(color: Colors.grey),
           border: OutlineInputBorder(
           borderRadius: BorderRadius.circular(4),
           borderSide: BorderSide.none,
          ),
           filled: true,
           fillColor: const Color.fromARGB(179, 243, 243, 243),
        ),
        ),
        
        SizedBox(height: 24),

        Text('Forgot Password?', style: TextStyle(fontFamily: 'Roboto', fontWeight: FontWeight.w600 , color: const Color(0xFF54408C)),),
       
         SizedBox(height: 20),

        ElevatedButton(
         onPressed: (){},
         
         style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF54408C),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
           borderRadius: BorderRadius.circular(25)
          ),
           
         padding: EdgeInsets.symmetric(horizontal: 154),
         ),
       
         child: Text('Login', style: TextStyle(fontFamily: 'Roboto', fontWeight: FontWeight.w700, fontSize: 16)),
        ),
       
        SizedBox(height: 20),

        Row(children: [
         Text("Don't have an account?", style: TextStyle(color: Colors.grey,fontWeight: FontWeight.w500, fontSize:16 ),),
         
         SizedBox(width:4),
       
         Text("Sign Up", style: TextStyle(color: const Color(0xFF54408C),fontWeight: FontWeight.w500, fontSize:16 ),)
        ],),
       
        SizedBox(height: 28),

        Row(children: [
        Expanded(
        child: Divider(
          color: const Color.fromARGB(255, 190, 190, 190),
          thickness: 1,
          endIndent: 10,
        ),
           ),
       Text(
        "Or with",
        style: TextStyle(
           color: Colors.grey,
           fontSize: 14,
           fontWeight: FontWeight.w400,
        ),
           ),
       Expanded(
        child: Divider(
          color: const Color.fromARGB(255, 190, 190, 190),
          thickness: 1,
          indent: 10, 
        ),
           ),
      ],),
          
      SizedBox(height: 20),
 
      SocialButton(
        text: "Sign in with Google",
        imagePath: "assets/images/google_logo.png",
        onPressed: () {},
           ),
       
      SizedBox(height: 8),

      SocialButton(
        text: "Sign in with Apple",
        imagePath: "assets/images/apple_logo.png",
        onPressed: () {},
           )
           ],),
     )
    );
  }
}

