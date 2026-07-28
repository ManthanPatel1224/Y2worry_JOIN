import 'package:flutter/material.dart';

import '../../../core/utils/app_size.dart';

class ProfileHeader extends StatefulWidget {
  const ProfileHeader({super.key});

  @override
  State<ProfileHeader> createState() => _ProfileHeaderState();
}

class _ProfileHeaderState extends State<ProfileHeader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  late Animation<double> _fade;

  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fade = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );

    _slide = Tween<Offset>(
      begin: const Offset(0, .08),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutCubic,
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _bubble(
      double size,
      double opacity,
      ) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            Colors.white.withOpacity(opacity),
            Colors.white.withOpacity(.01),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(
        position: _slide,
        child: Container(
          width: double.infinity,

          padding: EdgeInsets.only(
            top: MediaQuery.of(context).padding.top + 20,
            left: AppSize.w(22),
            right: AppSize.w(22),
            bottom: AppSize.h(30),
          ),

          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xff2572BC),
                Color(0xff4FA3FF),
              ],
            ),

            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(34),
              bottomRight: Radius.circular(34),
            ),

            boxShadow: [
              BoxShadow(
                color: const Color(0xff2572BC).withOpacity(.25),
                blurRadius: 25,
                offset: const Offset(0, 12),
              ),
            ],
          ),

          child: Stack(
            clipBehavior: Clip.none,
            children: [
              /// BUBBLES

              Positioned(
                top: -90,
                right: -60,
                child: _bubble(220, .10),
              ),

              Positioned(
                top: -30,
                left: -80,
                child: _bubble(180, .07),
              ),

              Positioned(
                bottom: -60,
                left: 80,
                child: _bubble(170, .06),
              ),

              Positioned(
                bottom: -20,
                right: -30,
                child: _bubble(130, .07),
              ),

              Positioned(
                top: 90,
                right: 70,
                child: _bubble(60, .15),
              ),

              Positioned(
                top: 140,
                left: 120,
                child: _bubble(40, .15),
              ),

              Column(
                children: [
                  Row(
                    children: [
                      Text(
                        "Profile",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: AppSize.sp(26),
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const Spacer(),

                      Container(
                        height: 46,
                        width: 46,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(.15),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(
                          Icons.edit_outlined,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: AppSize.h(26)),

                  Hero(
                    tag: "profile",
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(.15),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: CircleAvatar(
                            radius: 46,
                            backgroundColor: Colors.white,
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: const Color(0xff2572BC).withOpacity(.10),
                              ),
                              child: const Center(
                                child: Icon(
                                  Icons.person_rounded,
                                  size: 52,
                                  color: Color(0xff2572BC),
                                ),
                              ),
                            ),
                          ),
                        ),

                        /// Online / Verified Dot
                        Positioned(
                          right: 4,
                          bottom: 4,
                          child: Container(
                            height: 20,
                            width: 20,
                            decoration: BoxDecoration(
                              color: const Color(0xff10B981),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white,
                                width: 3,
                              ),
                            ),
                            child: const Icon(
                              Icons.check,
                              size: 10,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: AppSize.h(18)),

                  Text(
                    "Dr. Priya Sharma",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: AppSize.sp(24),
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: AppSize.h(8)),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(.15),
                      borderRadius: BorderRadius.circular(30),
                    ),

                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.verified_rounded,
                          size: 16,
                          color: Colors.white,
                        ),

                        SizedBox(width: 6),

                        Text(
                          "Verified Professional",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: AppSize.h(18)),

                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        color: Colors.amber,
                        size: 18,
                      ),

                      const SizedBox(width: 5),

                      Text(
                        "4.9",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: AppSize.sp(15),
                        ),
                      ),

                      const SizedBox(width: 8),

                      Text(
                        "(328 Reviews)",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: AppSize.sp(13),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: AppSize.h(20)),

                  SizedBox(
                    width: 170,
                    child: ElevatedButton.icon(
                      onPressed: () {},

                      icon: const Icon(
                        Icons.edit,
                        size: 18,
                      ),

                      label: const Text(
                        "Edit Profile",
                      ),

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor:
                        const Color(0xff2572BC),

                        elevation: 0,

                        minimumSize:
                        const Size.fromHeight(46),

                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(30),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}