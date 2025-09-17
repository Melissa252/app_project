import 'package:flutter/material.dart';
import 'package:app_project/functions/fetch_functions.dart';
import 'package:app_project/pages/search_page.dart';

class SeeAllVendors extends StatelessWidget {
  const SeeAllVendors({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
          iconSize: 28,
        ),
        title: const Text(
          'Vendors',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 22),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: IconButton(
            icon: const Icon(Icons.search, color: Colors.black),
            onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SearchPage()),
            );
          },
            iconSize: 28,
           ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            const Text(
              "Our Vendors",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              "Vendors",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF54408C),
              ),
            ),
            const SizedBox(height: 20),

          
            Expanded(
              child: FutureBuilder<List<Map<String, dynamic>>>(
                future: fetchVendors(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(child: Text("Error: ${snapshot.error}"));
                  }

                  final vendors = snapshot.data ?? [];

                  if (vendors.isEmpty) {
                    return const Center(
                      child: Text(
                        "No vendors available.",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                        ),
                      ),
                    );
                  }

                  return GridView.builder(
                    itemCount: vendors.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3, 
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.75,
                    ),
                    itemBuilder: (context, index) {
                      final vendor = vendors[index];

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          
                          Container(
                            height: 80,
                            width: 80,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Colors.grey[100],
                            ),
                            child: vendor["logo_url"] != null
                                ? Image.network(
                                    vendor["logo_url"],
                                    fit: BoxFit.contain,
                                  )
                                : const Icon(Icons.store, size: 40),
                          ),
                          const SizedBox(height: 8),
                          
                          Text(
                            vendor["name"] ?? "Unnamed",
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 4),
                          
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.star,
                                  color: Colors.amber, size: 16),
                              const SizedBox(width: 4),
                              Text(
                                vendor["stars"] != null
                                    ? vendor["stars"].toString()
                                    : "0.0",
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
