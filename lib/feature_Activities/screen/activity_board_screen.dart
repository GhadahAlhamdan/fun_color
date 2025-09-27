import 'package:flutter/material.dart';
import 'package:funcolor/feature_Activities/screen/learning_colors.dart';
import 'package:funcolor/feature_Activities/screen/my_painting_screen.dart';
import 'package:funcolor/feature_profile/controller/user_profile_controller.dart';
import 'package:funcolor/widget/menu_drawer.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

class ActivityBoardScreen extends StatefulWidget {
  const ActivityBoardScreen({Key? key}) : super(key: key);

  @override
  State<ActivityBoardScreen> createState() => _ActivityBoardScreenState();
}

class _ActivityBoardScreenState extends State<ActivityBoardScreen> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    // simulate initial data loading
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        _isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<UserProfileController>(
      builder: (context, profile, child) {
        return Scaffold(
          endDrawer: ActivityDrawer(
            username: profile.username,
            childPhoto: profile.childPhoto,
          ),
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(90),
            child: AppBar(
              automaticallyImplyLeading: false,
              backgroundColor: Colors.white,
              elevation: 2,
              centerTitle: true,
              title: Text(
                profile.username,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              flexibleSpace: Container(
                color: Colors.white,
                padding: const EdgeInsets.only(left: 16.0, top: 40),
                alignment: Alignment.centerLeft,
                child: Image.asset(
                  'assets/images/logo.png',
                  width: 120,
                  height: 80,
                  fit: BoxFit.contain,
                ),
              ),
              actions: [
                Consumer<UserProfileController>(
                  builder: (context, profile, child) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0, top: 10),
                      child: CircleAvatar(
                        radius: 30,
                        backgroundImage: profile.childPhoto,
                      ),
                    );
                  },
                ),
                Builder(
                  builder: (context) => IconButton(
                    icon: const Icon(Icons.menu, color: Colors.black),
                    onPressed: () => Scaffold.of(context).openEndDrawer(),
                  ),
                ),
              ],
            ),
          ),
          body: Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/Light Game Board.png'),
                fit: BoxFit.cover,
              ),
            ),
            child: Center(
              child: _isLoading
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Shimmer.fromColors(
                          baseColor: Colors.grey[300]!,
                          highlightColor: Colors.grey[100]!,
                          child: Container(
                            width: 450,
                            height: 400,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                        Shimmer.fromColors(
                          baseColor: Colors.grey[300]!,
                          highlightColor: Colors.grey[100]!,
                          child: Container(
                            width: 450,
                            height: 400,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                      ],
                    )
                  : SizedBox(
                      width: 1000,
                      height: 400,
                      child: Stack(
                        children: [
                          // Gradient border
                          Container(
                            width: 1000,
                            height: 400,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              gradient: const LinearGradient(
                                colors: [Colors.purple, Colors.blue],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                            ),
                          ),
                          // Inner container with background and images
                          Container(
                            margin: const EdgeInsets.all(4),
                            width: 992,
                            height: 392,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => MyPaintingScreen(
                                          username: profile.username,
                                          childPhoto: profile.childPhoto,
                                        ),
                                      ),
                                    );
                                  },
                                  child: Image.asset(
                                    'assets/images/Frame 91.png',
                                    width: 450,
                                    height: 400,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => LearningColorsScreen(
                                          username: profile.username,
                                          childPhoto: profile.childPhoto,
                                        ),
                                      ),
                                    );
                                  },
                                  child: Image.asset(
                                    'assets/images/Frame 101.png',
                                    width: 450,
                                    height: 400,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
          ),
        );
      },
    );
  }
}
