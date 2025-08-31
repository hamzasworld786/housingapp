// import 'package:flutter/material.dart';

// class DetailView extends StatelessWidget {
//   const DetailView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Top bar
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text(
//                     "Detail",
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

//               // Image
//               ClipRRect(
//                 borderRadius: BorderRadius.circular(16),
//                 child: Image.network(
//                   "https://media.istockphoto.com/id/1483505738/photo/modern-house-with-solar-panels-on-the-roof.jpg?s=1024x1024&w=is&k=20&c=KhEIFklrjCmGY6oKDJGIM59cB5_VVdh-Qbh_jO4LaQg=",
//                   height: 220,
//                   width: double.infinity,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//               const SizedBox(height: 12),

//               // Title and Favorite
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         "CRAFTSMAN HOUSE",
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           fontSize: 18,
//                         ),
//                       ),
//                       Text(
//                         "520 N Beaudry Ave, Los Angeles",
//                         style: TextStyle(color: Colors.grey),
//                       ),
//                     ],
//                   ),
//                   Icon(Icons.bookmark_border, color: Colors.black54, size: 28),
//                 ],
//               ),
//               const SizedBox(height: 12),

//               // Features
//               Row(
//                 children: [
//                   const Icon(Icons.bed, color: Colors.amber, size: 20),
//                   const SizedBox(width: 4),
//                   Text("4 Beds", style: TextStyle(color: Colors.grey.shade700)),
//                   const SizedBox(width: 16),
//                   const Icon(Icons.bathtub, color: Colors.amber, size: 20),
//                   const SizedBox(width: 4),
//                   Text(
//                     "4 Baths",
//                     style: TextStyle(color: Colors.grey.shade700),
//                   ),
//                   const SizedBox(width: 16),
//                   const Icon(Icons.garage, color: Colors.amber, size: 20),
//                   const SizedBox(width: 4),
//                   Text(
//                     "1 Garage",
//                     style: TextStyle(color: Colors.grey.shade700),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 20),

//               // Owner Info + Call button
//               Row(
//                 children: [
//                   const CircleAvatar(
//                     radius: 22,
//                     backgroundImage: NetworkImage(
//                       "https://i.imgur.com/BoN9kdC.png",
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   const Expanded(
//                     child: Text(
//                       "Rebecca Tetha\nOwner Craftsman House",
//                       style: TextStyle(fontSize: 13, color: Colors.black),
//                     ),
//                   ),
//                   ElevatedButton.icon(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: const Color(0xFF0B0C1E),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                     onPressed: () {},
//                     icon: const Icon(Icons.call, size: 18),
//                     label: const Text("Call"),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 20),

//               // Description
//               const Text(
//                 "Completely redone in 2021. 4 bedrooms, 2 bathrooms. "
//                 "1 garage, amazing curb appeal and entertain areawater views. "
//                 "Tons of built-ins & extras.",
//                 style: TextStyle(fontSize: 13, color: Colors.black87),
//               ),
//               const SizedBox(height: 20),

//               // Gallery
//               const Text(
//                 "Gallery",
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 12),
//               SizedBox(
//                 height: 80,
//                 child: ListView(
//                   scrollDirection: Axis.horizontal,
//                   children: [
//                     _galleryImage(
//                       "https://media.istockphoto.com/id/2191583988/photo/bright-bathroom-with-modern-tub-and-large-windows.jpg?s=2048x2048&w=is&k=20&c=eMv_iMl0zn_CDW-72j-hyDjXTuMoITANOCu3rl9wmQU=",
//                     ),
//                     _galleryImage(
//                       "https://media.istockphoto.com/id/1344082102/photo/large-glass-enclosed-balcony.jpg?s=2048x2048&w=is&k=20&c=_6m4odu5nVejKL74F8t_51-hOAEeHtFlUiFHw9Bcu-w=",
//                     ),
//                     _galleryImage(
//                       "https://cdn.pixabay.com/photo/2017/11/08/11/22/lounge-2930070_1280.jpg",
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 20),

//               // Price + Buy Button
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text(
//                     "\$5990000",
//                     style: TextStyle(
//                       fontSize: 22,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black,
//                     ),
//                   ),
//                   ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: const Color(0xFF0B0C1E),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 30,
//                         vertical: 12,
//                       ),
//                     ),
//                     onPressed: () {},
//                     child: const Text("BUY NOW"),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _galleryImage(String url) {
//     return Container(
//       margin: const EdgeInsets.only(right: 10),
//       width: 80,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12),
//         image: DecorationImage(image: NetworkImage(url), fit: BoxFit.cover),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

class DetailView extends StatelessWidget {
  const DetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Detail",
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

              // Image
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  "https://media.istockphoto.com/id/1483505738/photo/modern-house-with-solar-panels-on-the-roof.jpg?s=1024x1024&w=is&k=20&c=KhEIFklrjCmGY6oKDJGIM59cB5_VVdh-Qbh_jO4LaQg=",
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 12),

              // Title and Favorite
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "CRAFTSMAN HOUSE",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      Text(
                        "520 N Beaudry Ave, Los Angeles",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                  Icon(Icons.bookmark_border, color: Colors.black54, size: 28),
                ],
              ),
              const SizedBox(height: 12),

              // Features
              Row(
                children: [
                  const Icon(Icons.bed, color: Colors.amber, size: 20),
                  const SizedBox(width: 4),
                  Text("4 Beds", style: TextStyle(color: Colors.grey.shade700)),
                  const SizedBox(width: 16),
                  const Icon(Icons.bathtub, color: Colors.amber, size: 20),
                  const SizedBox(width: 4),
                  Text(
                    "4 Baths",
                    style: TextStyle(color: Colors.grey.shade700),
                  ),
                  const SizedBox(width: 16),
                  const Icon(Icons.garage, color: Colors.amber, size: 20),
                  const SizedBox(width: 4),
                  Text(
                    "1 Garage",
                    style: TextStyle(color: Colors.grey.shade700),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Owner Info + Call button
              Row(
                children: [
                  const CircleAvatar(
                    radius: 22,
                    backgroundImage: NetworkImage(
                      "https://i.imgur.com/BoN9kdC.png",
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      "Rebecca Tetha\nOwner Craftsman House",
                      style: TextStyle(fontSize: 13, color: Colors.black),
                    ),
                  ),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0B0C1E),
                      foregroundColor: Colors.white, // text & icon white
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {},
                    icon: const Icon(Icons.call, size: 18),
                    label: const Text("Call"),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Description
              const Text(
                "Completely redone in 2021. 4 bedrooms, 2 bathrooms. "
                "1 garage, amazing curb appeal and entertain areawater views. "
                "Tons of built-ins & extras.",
                style: TextStyle(fontSize: 13, color: Colors.black87),
              ),
              const SizedBox(height: 20),

              // Gallery
              const Text(
                "Gallery",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 80,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _galleryImage(
                      "https://media.istockphoto.com/id/2191583988/photo/bright-bathroom-with-modern-tub-and-large-windows.jpg?s=2048x2048&w=is&k=20&c=eMv_iMl0zn_CDW-72j-hyDjXTuMoITANOCu3rl9wmQU=",
                    ),
                    _galleryImage(
                      "https://media.istockphoto.com/id/1344082102/photo/large-glass-enclosed-balcony.jpg?s=2048x2048&w=is&k=20&c=_6m4odu5nVejKL74F8t_51-hOAEeHtFlUiFHw9Bcu-w=",
                    ),
                    _galleryImage(
                      "https://cdn.pixabay.com/photo/2017/11/08/11/22/lounge-2930070_1280.jpg",
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Price + Buy Button
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Price",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "\$5990000",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0B0C1E),
                          foregroundColor: Colors.white, // text white
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 30,
                            vertical: 12,
                          ),
                        ),
                        onPressed: () {},
                        child: const Text("BUY NOW"),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _galleryImage(String url) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      width: 80,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: DecorationImage(image: NetworkImage(url), fit: BoxFit.cover),
      ),
    );
  }
}
