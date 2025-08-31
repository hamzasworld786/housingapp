// import 'package:flutter/material.dart';
// import 'package:real_estate_app/ui/screens/detail/detail_view.dart';

// class WishlistView extends StatelessWidget {
//   const WishlistView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Top Bar
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text(
//                     "Wishlist",
//                     style: TextStyle(
//                       fontSize: 22,
//                       fontWeight: FontWeight.bold,
//                       color: Color(0xFF0B0C1E),
//                     ),
//                   ),
//                   IconButton(
//                     icon: const Icon(Icons.arrow_back_ios_new, size: 20),
//                     onPressed: () => Navigator.pop(context),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 16),

//               // Wishlist Items
//               Expanded(
//                 child: ListView(
//                   children: [
//                     _wishlistCard(
//                       context,
//                       image:
//                           "https://cdn.pixabay.com/photo/2016/07/29/13/53/new-home-1553256_1280.jpg",
//                       title: "CRAFTSMAN HOUSE",
//                       address: "520 N Btoudiry Ave Los Angeles",
//                       beds: 4,
//                       baths: 4,
//                       garage: 1,
//                     ),
//                     const SizedBox(height: 16),
//                     _wishlistCard(
//                       context,
//                       image:
//                           "https://cdn.pixabay.com/photo/2016/07/25/17/02/new-home-1540871_1280.jpg",
//                       title: "CRAFTSMAN HOUSE 1",
//                       address: "520 N Btoudiry Ave Los Angeles",
//                       beds: 4,
//                       baths: 4,
//                       garage: 1,
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _wishlistCard(
//     BuildContext context, {
//     required String image,
//     required String title,
//     required String address,
//     required int beds,
//     required int baths,
//     required int garage,
//   }) {
//     return InkWell(
//       onTap: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => const DetailView()),
//         );
//       },
//       child: Container(
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(16),
//           color: Color(0xFF0B0C1E),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black12,
//               blurRadius: 6,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Image
//             ClipRRect(
//               borderRadius: const BorderRadius.only(
//                 topLeft: Radius.circular(16),
//                 topRight: Radius.circular(16),
//               ),
//               child: Image.network(
//                 image,
//                 fit: BoxFit.cover,
//                 height: 150,
//                 width: double.infinity,
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(12),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     title,
//                     style: const TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     address,
//                     style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
//                   ),
//                   const SizedBox(height: 8),
//                   Row(
//                     children: [
//                       const Icon(Icons.bed, size: 18, color: Colors.amber),
//                       Text(
//                         " $beds Beds   ",
//                         style: TextStyle(
//                           fontSize: 12,
//                           color: Colors.grey.shade700,
//                         ),
//                       ),
//                       const Icon(Icons.bathtub, size: 18, color: Colors.amber),
//                       Text(
//                         " $baths Baths   ",
//                         style: TextStyle(
//                           fontSize: 12,
//                           color: Colors.grey.shade700,
//                         ),
//                       ),
//                       const Icon(Icons.garage, size: 18, color: Colors.amber),
//                       Text(
//                         " $garage Garage",
//                         style: TextStyle(
//                           fontSize: 12,
//                           color: Colors.grey.shade700,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:real_estate_app/ui/screens/detail/detail_view.dart';

class WishlistView extends StatelessWidget {
  const WishlistView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Wishlist",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0B0C1E),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Wishlist Items
              Expanded(
                child: ListView(
                  children: [
                    _wishlistCard(
                      context,
                      image:
                          "https://cdn.pixabay.com/photo/2016/07/29/13/53/new-home-1553256_1280.jpg",
                      title: "CRAFTSMAN HOUSE",
                      address: "520 N Btoudiry Ave Los Angeles",
                      beds: 4,
                      baths: 4,
                      garage: 1,
                    ),
                    const SizedBox(height: 16),
                    _wishlistCard(
                      context,
                      image:
                          "https://cdn.pixabay.com/photo/2016/07/25/17/02/new-home-1540871_1280.jpg",
                      title: "CRAFTSMAN HOUSE 1",
                      address: "520 N Btoudiry Ave Los Angeles",
                      beds: 4,
                      baths: 4,
                      garage: 1,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _wishlistCard(
    BuildContext context, {
    required String image,
    required String title,
    required String address,
    required int beds,
    required int baths,
    required int garage,
  }) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const DetailView()),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: const Color(0xFF0B0C1E),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
              child: Image.network(
                image,
                fit: BoxFit.cover,
                height: 150,
                width: double.infinity,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white, // <-- title text is now white
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    address,
                    style: TextStyle(color: Colors.grey.shade400, fontSize: 12),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.bed, size: 18, color: Colors.amber),
                      Text(
                        " $beds Beds   ",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade200, // lighter for visibility
                        ),
                      ),
                      const Icon(Icons.bathtub, size: 18, color: Colors.amber),
                      Text(
                        " $baths Baths   ",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade200,
                        ),
                      ),
                      const Icon(Icons.garage, size: 18, color: Colors.amber),
                      Text(
                        " $garage Garage",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade200,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
