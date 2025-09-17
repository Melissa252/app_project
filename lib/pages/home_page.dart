import 'package:app_project/navigation/navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:app_project/functions/fetch_functions.dart';
import 'package:app_project/pages/see_all_books.dart';
import 'package:app_project/widgets/booksWidget.dart'; 
import 'package:app_project/pages/see_all_vendors.dart';
import 'package:app_project/pages/search_page.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.search, color: Colors.black),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SearchPage()),
            );
          },
          iconSize: 28,
        ),
        title: const Text(
          'Home',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 22),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: IconButton(
              icon: const Icon(
                Icons.notifications_none,
                color: Colors.black,
              ),
              iconSize: 28,
              onPressed: () {},
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 16.0),
        child: Column(
          children: [


            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Special Offer',
                          style: TextStyle(
                              fontWeight: FontWeight.w700, fontSize: 18),
                        ),
                        const Text(
                          'Discount 25%',
                          style: TextStyle(
                              fontWeight: FontWeight.w400, fontSize: 12),
                        ),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF54408C),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24),
                            ),
                          ),
                          child: const Text(
                            'Order Now',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        )
                      ],
                    ),
                    Image.asset('assets/images/book1.png',
                        width: 124, height: 168),
                  ]),
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                const Text(
                  'Top of Week',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.only(right: 12.0),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SeeAllBooks()),
                      );
                    },
                    child: const Text(
                      'See all',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF54408C),
                      ),
                    ),
                  ),
                ),
              ],
            ),

          const SizedBox(height: 16),
          BooksList(),

          //SizedBox(height: 16),

   Row(
          children:[
              Text(
                  'Top of Week',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Spacer(),
                Padding(
                  padding: EdgeInsets.only(right: 12.0),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SeeAllVendors()),
                      );
                    },
                  child:Text(
                    'See all',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF54408C),
                ),
              ),
             )
            ),
          ],
        ),

        const SizedBox(height: 8),

            SizedBox(
              height: 160,
              child: FutureBuilder<List<Map<String, dynamic>>>(
                future: fetchLogos(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  }

                  final logos = snapshot.data ?? [];

                  if (logos.isEmpty) {
                    return const Center(child: Text("No logos found"));
                  }

                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: logos.length,
                    itemBuilder: (context, index) {
                      final logo = logos[index];
                      return Container(
                        width: 100,
                        margin: const EdgeInsets.only(right: 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.network(
                              logo['logo_url'],
                              height: 90,
                              fit: BoxFit.contain,
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              )
           ),
        ],),
      ),
      bottomNavigationBar:NavigationBarWidget() ,
    );
  }
}

