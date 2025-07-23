import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class HomePageVideo extends StatelessWidget {
  const HomePageVideo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Background Video/Image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/image1.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Top tabs: Following | For You
          Positioned(
            top: 20,
            left: 16,
            child: Row(
              children: const [
                Text(
                  'Following',
                  style: TextStyle(
                    fontFamily: 'Manrope',
                    color: Colors.white70,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(width: 8),
                Text(
                  '|',
                  style: TextStyle(
                    fontFamily: 'Manrope',
                    color: Colors.white38,
                    fontSize: 16,
                  ),
                ),
                SizedBox(width: 8),
                Text(
                  'For You',
                  style: TextStyle(
                    fontFamily: 'Manrope',
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // Right side icons
          Positioned(
            right: 16,
            bottom: 120,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  backgroundImage: AssetImage('assets/images/avatarimage.png'),
                  radius: 26,
                ),
                const SizedBox(height: 24),
                Column(
                  children: const [
                    Icon(Iconsax.heart, color: Colors.white, size: 28),
                    SizedBox(height: 6),
                    Text(
                      '1.3M',
                      style: TextStyle(
                        fontFamily: 'Manrope',
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Column(
                  children: const [
                    Icon(Iconsax.message, color: Colors.white, size: 28),
                    SizedBox(height: 6),
                    Text(
                      '10.7M',
                      style: TextStyle(
                        fontFamily: 'Manrope',
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Column(
                  children: const [
                    Icon(Iconsax.send_2, color: Colors.white, size: 28),
                    SizedBox(height: 6),
                    Text(
                      '30.9K',
                      style: TextStyle(
                        fontFamily: 'Manrope',
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Bottom video info container
          //           Positioned(
          //             left: 16,
          //             bottom: 36,
          //             right: 90,
          //             child: Column(
          //               crossAxisAlignment: CrossAxisAlignment.start,
          //               children: [
          //                 Container(
          //                   width: 259,
          //                   height: 56,
          //                   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          //                   decoration: BoxDecoration(
          //                     color: Colors.white,
          //                     borderRadius: BorderRadius.circular(10),
          //                   ),
          //                   child: Column(
          //                     crossAxisAlignment: CrossAxisAlignment.start,
          //                     children: [

          //                       Text(
          //                         'Morning Workout',
          //                         style: TextStyle(color: Colors.white),
          //                       ),

          //                       SizedBox(width: 10),
          //                       Text(
          //                         'Time 60 mins',
          //                         style: TextStyle(color: Colors.white70, fontSize: 12),
          //                       ),
          //                       SizedBox(width: 10),
          //                       Text(
          //                         'Volume 2.78 KG',
          //                         style: TextStyle(color: Colors.white70, fontSize: 12),

          //                       const SizedBox(height: 4),
          //                       // Bottom Row: Time + Volume + Add Icon

          //                       // Added this part

          //                       // Top: "Morning Workout"
          //                       SizedBox(
          //                         width: 120,
          //                         height: 24,
          //                         child: const Text(
          //                           'Morning Workout',
          //                           style: TextStyle(
          //                             fontFamily: 'Manrope',
          //                             fontWeight: FontWeight.w600,
          //                             fontSize: 14,
          //                             color: Colors.black,
          //                           ),
          //                         ),
          //                       ),

          //                       const SizedBox(height: 4),

          //                       // Bottom Row: Time + Volume + Add Icon

          //                       SizedBox(
          //                         width: 187,
          //                         height: 20,
          //                         child: Row(
          //                           children: [
          //                             SizedBox(
          //                               width: 81,
          //                               height: 20,
          //                               child: const Text(
          //                                 'Time 60 mins',
          //                                 style: TextStyle(
          //                                   fontFamily: 'Manrope',

          //                                   fontSize: 15,

          //                                   fontSize: 11,

          //                                   color: Colors.black54,
          //                                 ),
          //                               ),
          //                             ),
          //                             const SizedBox(width: 6),
          //                             SizedBox(
          //                               width: 92,
          //                               height: 20,
          //                               child: const Text(
          //                                 'Volume 2.78 KG',
          //                                 style: TextStyle(
          //                                   fontFamily: 'Manrope',
          //                                   fontSize: 11,
          //                                   color: Colors.black54,
          //                                 ),
          //                               ),
          //                             ),
          //                             const SizedBox(width: 4),
          //                             const Icon(Icons.add, size: 14, color: Colors.green),
          //                           ],
          //                         ),

          //                       ),
          //                     ],
          //                   ),
          //                 ),

          //                 const SizedBox(height: 10),
          //                 Row(
          //                   children: const [
          //                     Text(
          //                       'JaneFisher',
          //                       style: TextStyle(
          //                         fontFamily: 'Manrope',
          //                         color: Colors.white,
          //                         fontWeight: FontWeight.bold,
          //                         fontSize: 13,
          //                       ),
          //                     ),
          //                     SizedBox(width: 4),
          //                     Icon(Icons.verified, color: Colors.blue, size: 14),
          //                   ],
          //                 ),
          //                 const SizedBox(height: 4),
          //                 const Text(
          //                   'Locked in a house together... #time #fyp #quarantine',
          //                   style: TextStyle(
          //                     fontFamily: 'Manrope',
          //                     color: Colors.white,
          //                     fontSize: 12,
          //                   ),
          //                   maxLines: 2,
          //                   overflow: TextOverflow.ellipsis,
          //                 ),
          // ],
          //             ),
          //           ),
        ],
      ),
    );
  }
}
