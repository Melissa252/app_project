import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_project/functions/fetch_functions.dart';
import 'package:app_project/functions/riverpod/wishlist_provider.dart';
import 'package:app_project/navigation/navigation_bar.dart';

class WishlistPage extends ConsumerWidget {
  const WishlistPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wishlist = ref.watch(wishlistProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Wishlist", style:  TextStyle(fontWeight: FontWeight.w700, fontSize: 24),),
        centerTitle: true,
      ),
      

      body: 
        FutureBuilder<List<Map<String, dynamic>>>(
        future: fetchBooks(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final books = snapshot.data ?? [];
          final filteredBooks =
              books.where((book) => wishlist.contains(book["id"])).toList();

          if (filteredBooks.isEmpty) {
            return const Center(
              child: Text("No books in your wishlist.",style: TextStyle(fontWeight: FontWeight.w700, fontSize:18,),),
            );
          }

          return ListView.builder(
            itemCount: filteredBooks.length,
            itemBuilder: (context, index) {
              final book = filteredBooks[index];
              return ListTile(
                leading: 
                Image.network(book['cover_url'], width: 55,height:70,fit: BoxFit.cover,),

                title: Text(book['title'],style: TextStyle(fontWeight: FontWeight.w700, fontSize:16,),),

                subtitle: Text("\$${book['price']}",style: TextStyle(fontWeight: FontWeight.w500, fontSize:13,color:const Color(0xFF54408C),),),

                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: const Color(0xFF54408C),),
                  onPressed: () {
                    ref.read(wishlistProvider.notifier).state = {
                      ...wishlist
                    }..remove(book["id"]);
                  },
                ),
              );
            },
          );
        },
      ),
      bottomNavigationBar:NavigationBarWidget() ,
    );
  }
}
