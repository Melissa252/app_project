import 'package:flutter/material.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});
  
  @override
  Widget build(BuildContext context) {
     return Scaffold(
      appBar: AppBar( 
        title: const Text(
          'Search',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 22),
        ),
        centerTitle: true,
      ),
  
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
          
            TextField(
              decoration: InputDecoration(
                hintText: "Search...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                
                print("Recherche : $value");
              },
            ),
            SizedBox(height:16),
            Padding(
              padding: const EdgeInsets.only(right: 172.0),
              child: Column(
                children: [
                  Text('Recent researches',style: TextStyle(fontWeight: FontWeight.w700,fontSize: 18,color:const Color(0xFF54408C),),),

                  SizedBox(height:8),

                  Padding(
                    padding: const EdgeInsets.only(right:64.0),
                    child: Column(
                      children: [
                        Text('The waiter',style: TextStyle(fontWeight: FontWeight.w400,fontSize: 16,color:Colors.grey,),),
                        SizedBox(height:16),
                        Text('Peppa Pig',style: TextStyle(fontWeight: FontWeight.w400,fontSize: 16,color:Colors.grey,),),
                      ],
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 20),

          
            const Expanded(
              child: Center(
                child: Text(
                  "type a keyword to search...",
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
