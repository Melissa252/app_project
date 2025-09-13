import 'package:flutter/material.dart';

class SignUpPage  extends StatelessWidget {
  const SignUpPage({super.key});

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
           Padding(
             padding: const EdgeInsets.only(right: 245.0),
             child: Text('Sign Up' , style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold,),),
           ),

           SizedBox(height: 4),

           Padding(
             padding: const EdgeInsets.only(right: 80.0),
             child: Text('Create account and choose favorite menu', style: TextStyle(color: Colors.grey, fontSize: 14, fontWeight: FontWeight.w400),),
           ),
          ],),
        
        SizedBox(height: 24),

        Text('Name', style: TextStyle(fontFamily: 'Roboto', fontWeight: FontWeight.w500),),
       
        TextField(
          decoration: InputDecoration(
           labelText: "Your name",
           labelStyle: TextStyle(color: Colors.grey),
           border: OutlineInputBorder(
           borderRadius: BorderRadius.circular(4),
           borderSide: BorderSide.none,
          ),
           filled: true,
           fillColor: const Color.fromARGB(179, 243, 243, 243),
        ),
        ),
       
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
       
         child: Text('Register', style: TextStyle(fontFamily: 'Roboto', fontWeight: FontWeight.w700, fontSize: 14)),
        ),
       
        SizedBox(height: 20),

        Padding(
          padding: const EdgeInsets.only(left: 76.0),
          child: Row(children: [
           Text("Have an account?", style: TextStyle(color: Colors.grey,fontWeight: FontWeight.w500, fontSize:16 ),),
           
           SizedBox(width:4),
                 
           Text("Sign In", style: TextStyle(color: const Color(0xFF54408C),fontWeight: FontWeight.w500, fontSize:16 ),)
          ],),
        ),
       
        SizedBox(height: 194),

        Padding(
          padding: const EdgeInsets.only(left: 52.0),
          child: Column(children: [
           Text("By clicking Register, you agree to our", style: TextStyle(color: Colors.grey
           ,fontWeight: FontWeight.w500, fontSize:14 ),),
           
           Text("Terms,Data Policy.", style: TextStyle(color: const Color(0xFF54408C),fontWeight: FontWeight.w500, fontSize:15 ),)
          ],),
        )
        
       ],),
     )
    );
  }
}


