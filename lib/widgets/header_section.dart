import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {

    final double statusBarHeight =
        MediaQuery.of(context).padding.top;

    final double screenWidth =
        MediaQuery.of(context).size.width;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(

        /// STATUS BAR ICONS WHITE
        statusBarIconBrightness:
            Brightness.light,

        statusBarBrightness:
            Brightness.dark,

        /// STATUS BAR BG BLUE
        statusBarColor: Color(0xFF5189FB),
      ),

      child: Container(
        width: double.infinity,

        padding: EdgeInsets.only(
          top: statusBarHeight + 12,
          left: screenWidth * 0.04,
          right: screenWidth * 0.04,
          bottom: 20,
        ),

        decoration: const BoxDecoration(
          color: Color(0xFF5189FB),

          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(40),
            bottomRight: Radius.circular(40),
          ),
        ),

        child: Row(
          mainAxisAlignment:
              MainAxisAlignment.spaceBetween,

          children: [

            /// =========================
            /// LEFT SIDE
            /// =========================

            Expanded(
              child: Row(
                children: [

                  Icon(
                    Icons.menu_rounded,
                    color: Colors.white,
                    size: screenWidth * 0.078,
                  ),

                  SizedBox(width: screenWidth * 0.04),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [

                        Text(
                          "Hello, Sarah",

                          overflow:
                              TextOverflow.ellipsis,

                          style: TextStyle(
                            color: Colors.white,
                            fontSize:
                                screenWidth * 0.06,
                            fontWeight:
                                FontWeight.w700,
                          ),
                        ),

                        const SizedBox(height: 2),

                        Text(
                          "Here are your Analysis",

                          overflow:
                              TextOverflow.ellipsis,

                          style: TextStyle(
                            color: Colors.white70,
                            fontSize:
                                screenWidth * 0.035,
                            fontWeight:
                                FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(width: screenWidth * 0.03),

            /// =========================
            /// RIGHT SIDE
            /// =========================

            Row(
              children: [

                /// NOTIFICATION
                Stack(
                  clipBehavior: Clip.none,

                  children: [

                    Icon(
                      Icons.notifications_none_rounded,
                      color: Colors.white,
                      size: screenWidth * 0.075,
                    ),

                    /// RED DOT
                    Positioned(
                      right: 1,
                      top: 1,

                      child: Container(
                        height: 10,
                        width: 10,

                        decoration: BoxDecoration(
                          color: const Color(
                            0xFFFF4D4F,
                          ),

                          shape: BoxShape.circle,

                          border: Border.all(
                            color: const Color(
                              0xFF5189FB,
                            ),
                            width: 1.8,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(width: screenWidth * 0.045),

                /// PROFILE IMAGE
                Stack(
                  clipBehavior: Clip.none,

                  children: [

                    Container(
                      height: screenWidth * 0.14,
                      width: screenWidth * 0.14,

                      decoration:
                          const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFE8D8D8),
                      ),
                    ),

                    /// GREEN SMALL DOT
                    Positioned(
                      right: 1,
                      bottom: 1,

                      child: Container(
                        height: 12,
                        width: 12,

                        decoration: BoxDecoration(
                          color: const Color(
                            0xFF4ADE80,
                          ),

                          shape: BoxShape.circle,

                          border: Border.all(
                            color: Colors.white,
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}