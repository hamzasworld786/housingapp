// import 'package:flutter/material.dart';
// import 'package:stacked/stacked.dart';
// import 'package:real_estate_app/app/app.locator.dart';
// import 'package:real_estate_app/app/app.router.dart';
// import 'package:stacked_services/stacked_services.dart';

// import 'home_viewmodel.dart';

// class HomeView extends StackedView<HomeViewModel> {
//   const HomeView({super.key});

//   @override
//   Widget builder(BuildContext context, HomeViewModel viewModel, Widget? child) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: SingleChildScrollView(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // --- Top Location + Bookmark ---
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: const [
//                         Text(
//                           "Location",
//                           style: TextStyle(fontSize: 14, color: Colors.grey),
//                         ),
//                         SizedBox(height: 2),
//                         Text(
//                           "Los Angeles, CA",
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ],
//                     ),
//                     GestureDetector(
//                       onTap: () =>
//                           locator<NavigationService>().navigateToWishlistView(),
//                       child: Container(
//                         decoration: BoxDecoration(
//                           color: Colors.grey.shade100,
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         padding: const EdgeInsets.all(8),
//                         child: const Icon(
//                           Icons.bookmark_border,
//                           size: 24,
//                           color: Colors.black87,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),

//                 const SizedBox(height: 20),

//                 // --- Title ---
//                 const Text(
//                   "Discover Best\nSuitable Property",
//                   style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//                 ),

//                 const SizedBox(height: 16),

//                 // --- Category Filters ---
//                 SizedBox(
//                   height: 40,
//                   child: ListView(
//                     scrollDirection: Axis.horizontal,
//                     children: [
//                       _buildCategoryButton("House", true),
//                       const SizedBox(width: 8),
//                       _buildCategoryButton("Apartment", false),
//                       const SizedBox(width: 8),
//                       _buildCategoryButton("Flot", false),
//                     ],
//                   ),
//                 ),

//                 const SizedBox(height: 24),

//                 // --- Best For You ---
//                 const Text(
//                   "Best for you",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
//                 ),
//                 const SizedBox(height: 12),

//                 // --- Featured Property Card ---
//                 GestureDetector(
//                   onTap: () =>
//                       locator<NavigationService>().navigateToDetailView(),
//                   child: _buildPropertyCard(
//                     image:
//                         "https://media.istockphoto.com/id/1483505738/photo/modern-house-with-solar-panels-on-the-roof.jpg?s=1024x1024&w=is&k=20&c=KhEIFklrjCmGY6oKDJGIM59cB5_VVdh-Qbh_jO4LaQg=",
//                     title: "CRAFTSMAN HOUSE",
//                     address: "520 N Btoudry Ave Los Angeles",
//                     beds: 4,
//                     baths: 4,
//                     garage: 1,
//                     isBig: true,
//                   ),
//                 ),

//                 const SizedBox(height: 24),

//                 // --- Nearby Your Location ---
//                 const Text(
//                   "Nearby your location",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
//                 ),
//                 const SizedBox(height: 12),

//                 GestureDetector(
//                   onTap: () =>
//                       locator<NavigationService>().navigateToDetailView(),
//                   child: _buildPropertyCard(
//                     image:
//                         "https://media.istockphoto.com/id/1450340107/photo/house-with-solar-panels-on-the-roof.jpg?s=2048x2048&w=is&k=20&c=JcUI9OSI6-yvWBy2a79iWYwnBoEvDz4XT0501VcRl6s=",
//                     title: "RANCH HOME",
//                     address: "520 N Btoudry Ave Los Angeles",
//                     beds: 4,
//                     baths: 4,
//                     garage: 1,
//                     isBig: false,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   // --- Category Button Widget ---
//   Widget _buildCategoryButton(String text, bool isSelected) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
//       decoration: BoxDecoration(
//         color: isSelected ? Colors.black : Colors.transparent,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: Colors.grey.shade400),
//       ),
//       child: Text(
//         text,
//         style: TextStyle(
//           color: isSelected ? Colors.white : Colors.black,
//           fontWeight: FontWeight.w500,
//         ),
//       ),
//     );
//   }

//   // --- Property Card Widget ---
//   Widget _buildPropertyCard({
//     required String image,
//     required String title,
//     required String address,
//     required int beds,
//     required int baths,
//     required int garage,
//     required bool isBig,
//   }) {
//     return Container(
//       margin: const EdgeInsets.only(right: 16),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(16),
//         color: const Color.fromARGB(255, 49, 48, 90),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.shade200,
//             blurRadius: 6,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // --- Image ---
//           ClipRRect(
//             borderRadius: const BorderRadius.only(
//               topLeft: Radius.circular(16),
//               topRight: Radius.circular(16),
//             ),
//             child: Image.network(
//               image,
//               height: isBig ? 200 : 120,
//               width: double.infinity,
//               fit: BoxFit.cover,
//             ),
//           ),

//           // --- Details ---
//           Padding(
//             padding: const EdgeInsets.all(12.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   address,
//                   style: const TextStyle(fontSize: 13, color: Colors.grey),
//                 ),
//                 const SizedBox(height: 8),
//                 Row(
//                   children: [
//                     _buildIconText(Icons.bed, "$beds Beds"),
//                     const SizedBox(width: 12),
//                     _buildIconText(Icons.bathtub, "$baths Baths"),
//                     const SizedBox(width: 12),
//                     _buildIconText(Icons.directions_car, "$garage Garage"),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildIconText(IconData icon, String text) {
//     return Row(
//       children: [
//         Icon(icon, size: 16, color: Colors.amber),
//         const SizedBox(width: 4),
//         Text(
//           text,
//           style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
//         ),
//       ],
//     );
//   }

//   @override
//   HomeViewModel viewModelBuilder(BuildContext context) => HomeViewModel();
// }
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:real_estate_app/app/app.locator.dart';
import 'package:real_estate_app/app/app.router.dart';
import 'package:stacked_services/stacked_services.dart';

import 'home_viewmodel.dart';

class HomeView extends StackedView<HomeViewModel> {
  const HomeView({super.key});

  @override
  Widget builder(BuildContext context, HomeViewModel viewModel, Widget? child) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- Top Location + Bookmark ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Location",
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                        SizedBox(height: 2),
                        Text(
                          "Los Angeles, CA",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () =>
                          locator<NavigationService>().navigateToWishlistView(),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.all(8),
                        child: const Icon(
                          Icons.bookmark_border,
                          size: 24,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // --- Title ---
                const Text(
                  "Discover Best\nSuitable Property",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 16),

                // --- Category Filters ---
                SizedBox(
                  height: 40,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _buildCategoryButton("House", true),
                      const SizedBox(width: 8),
                      _buildCategoryButton("Apartment", false),
                      const SizedBox(width: 8),
                      _buildCategoryButton("Flot", false),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // --- Best For You ---
                const Text(
                  "Best for you",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 12),

                // --- Featured Property Card ---
                GestureDetector(
                  onTap: () =>
                      locator<NavigationService>().navigateToDetailView(),
                  child: _buildPropertyCard(
                    image:
                        "https://media.istockphoto.com/id/1483505738/photo/modern-house-with-solar-panels-on-the-roof.jpg?s=1024x1024&w=is&k=20&c=KhEIFklrjCmGY6oKDJGIM59cB5_VVdh-Qbh_jO4LaQg=",
                    title: "CRAFTSMAN HOUSE",
                    address: "520 N Btoudry Ave Los Angeles",
                    beds: 4,
                    baths: 4,
                    garage: 1,
                    isBig: true,
                  ),
                ),

                const SizedBox(height: 24),

                // --- Nearby Your Location ---
                const Text(
                  "Nearby your location",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 12),

                GestureDetector(
                  onTap: () =>
                      locator<NavigationService>().navigateToDetailView(),
                  child: _buildPropertyCard(
                    image:
                        "https://media.istockphoto.com/id/1450340107/photo/house-with-solar-panels-on-the-roof.jpg?s=2048x2048&w=is&k=20&c=JcUI9OSI6-yvWBy2a79iWYwnBoEvDz4XT0501VcRl6s=",
                    title: "RANCH HOME",
                    address: "520 N Btoudry Ave Los Angeles",
                    beds: 4,
                    baths: 4,
                    garage: 1,
                    isBig: false,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- Category Button Widget ---
  Widget _buildCategoryButton(String text, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? Colors.black : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade400),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.black,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  // --- Property Card Widget ---
  Widget _buildPropertyCard({
    required String image,
    required String title,
    required String address,
    required int beds,
    required int baths,
    required int garage,
    required bool isBig,
  }) {
    return Container(
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: const Color.fromARGB(255, 49, 48, 90),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 6,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- Image ---
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
            child: Image.network(
              image,
              height: isBig ? 200 : 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          // --- Details ---
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white, // <-- changed to white
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  address,
                  style: const TextStyle(fontSize: 13, color: Colors.grey),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _buildIconText(Icons.bed, "$beds Beds"),
                    const SizedBox(width: 12),
                    _buildIconText(Icons.bathtub, "$baths Baths"),
                    const SizedBox(width: 12),
                    _buildIconText(Icons.directions_car, "$garage Garage"),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIconText(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.amber),
        const SizedBox(width: 4),
        Text(
          text,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  @override
  HomeViewModel viewModelBuilder(BuildContext context) => HomeViewModel();
}
