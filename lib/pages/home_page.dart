import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      leading: IconButton(
        icon: const Icon(Icons.search, color: Colors.black),
        onPressed: () {},
        iconSize: 28,
      ),

      title: const Text('Home', style:TextStyle(fontWeight: FontWeight.w700, fontSize: 22)),
      centerTitle: true,

      actions: [
        Padding(
          padding: const EdgeInsets.only(right:8.0),
          child: IconButton(
                icon: const Icon(Icons.notifications_none, color: Colors.black,),
                iconSize: 28,
                onPressed: () {},
          ),
        ),
      ],
    ),

    body: 
     Padding(
       padding: const EdgeInsets.only(left: 16.0),
       child: Column(
         children: [
           Padding(
             padding: const EdgeInsets.symmetric(horizontal: 20.0),
             child: Row(
               mainAxisAlignment: MainAxisAlignment.spaceBetween, 
               
               children:
               
               [Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                Text('Special Offer',style:TextStyle(fontWeight: FontWeight.w700, fontSize:18) , ), Text('Discount 25%', style:TextStyle(fontWeight: FontWeight.w400, fontSize: 12)), 
                SizedBox(height: 12),
                ElevatedButton( 
                onPressed: () {}, style: ElevatedButton.styleFrom( backgroundColor: const Color(0xFF54408C), foregroundColor: Colors. white, 
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8), shape: RoundedRectangleBorder( borderRadius: 
                BorderRadius. circular(24), ), ), child: const Text( 'Order Now', style: TextStyle( fontSize: 14, fontWeight: FontWeight.w700, ), ), ) ],), 
               
                Image.asset('assets/images/book1.png', width: 124, height:168), 
               ]),
           ),
          SizedBox(height:16),
       
          Row(children: [
           const Text( 'Top of Week', style: TextStyle( fontSize: 18, fontWeight: FontWeight.w700, ), ),
       
           SizedBox(width: 212),
       
           const Text( 'See all', style: TextStyle( fontSize: 14, fontWeight: FontWeight.bold, color:const Color(0xFF54408C)), ),
         ],),
       
       
       
         SizedBox(height: 16),
          SizedBox(
          height: 220, 
            child: ListView(
              scrollDirection: Axis.horizontal, 
              children: [
                Container(
                  width: 136,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset('assets/images/book1.png', height: 155),
                      const SizedBox(height: 8),
                      Padding(
                      padding: const EdgeInsets.only(left: 32.0), 
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "The Kite Runner",
                            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            "\$14.99",
                            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 12,color: const Color(0xFF54408C),),
                          ),
                        ],
                      ),
                    )
                    ],
                  ),
                ),
               Container(
                  width: 136,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset('assets/images/book1.png', height: 155),
                      const SizedBox(height: 8),
                      Padding(
                      padding: const EdgeInsets.only(left: 32.0), 
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "The Kite Runner",
                            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            "\$14.99",
                            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 12,color: const Color(0xFF54408C),),
                          ),
                        ],
                      ),
                    )
                    ],
                  ),
                ),
                Container(
                  width: 136,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset('assets/images/book1.png', height: 155),
                      const SizedBox(height: 8),
                      Padding(
                      padding: const EdgeInsets.only(left: 32.0), 
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "The Kite Runner",
                            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            "\$14.99",
                            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 12,color: const Color(0xFF54408C),),
                          ),
                        ],
                      ),
                    )
                    ],
                  ),
                ),
                Container(
                  width: 136,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset('assets/images/book1.png', height: 155),
                      const SizedBox(height: 8),
                      Padding(
                      padding: const EdgeInsets.only(left: 32.0), 
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "The Kite Runner",
                            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            "\$14.99",
                            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 12,color: const Color(0xFF54408C),),
                          ),
                        ],
                      ),
                    )
                    ],
                  ),
                ),
              ],
            ),
          ),
       
          SizedBox(height:16),
       
          Row(children: [
           const Text( 'Best Vendors', style: TextStyle( fontSize: 18, fontWeight: FontWeight.w700, ), ),
       
           SizedBox(width: 200),
       
           Padding(
             padding: const EdgeInsets.only(right: 16.0),
             child: const Text( 'See all', style: TextStyle( fontSize: 14, fontWeight: FontWeight.bold, color:const Color(0xFF54408C)), ),
           ),
         ],),
         
          SizedBox(height:8),
    
         SizedBox(
              height: 160, 
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  Container(
                    width: 100,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(
                          'assets/images/vendor1.png',
                          height: 90, 
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                  Container(
                    width: 100,
                    margin: const EdgeInsets.only(right: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(
                          'assets/images/vendor2.png',
                          height: 90,
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                  Container(
                    width: 100,
                    margin: const EdgeInsets.only(right: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(
                          'assets/images/vendor2.png',
                          height: 90,
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                  Container(
                    width: 100,
                    margin: const EdgeInsets.only(right: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(
                          'assets/images/vendor2.png',
                          height: 90,
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                ],
              ),
            )
        ],
           ),
     ),
  ); 
}}