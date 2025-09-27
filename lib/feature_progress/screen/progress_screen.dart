import 'package:flutter/material.dart';
import 'package:funcolor/feature_profile/controller/user_profile_controller.dart';
import 'package:funcolor/feature_progress/controller/progress_controller.dart';
import 'package:funcolor/feature_progress/widget/progrss_card.dart';
import 'package:funcolor/widget/menu_drawer.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({Key? key}) : super(key: key);

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    // Simulate loading for 2 seconds
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final profile = Provider.of<UserProfileController>(context);

    final controller = ProgressController();

    return Scaffold(
      endDrawer: ActivityDrawer(
        username: profile.username,
        childPhoto: profile.childPhoto,
      ),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(90),
        child: AppBar(
          backgroundColor: Colors.white,
          elevation: 2,
          centerTitle: true,
          automaticallyImplyLeading: false,
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Progress",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 8),
              Image.asset(
                'assets/images/Activity Icons-2.png',
                width: 28,
                height: 28,
              ),
            ],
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
            if (profile.childPhoto != null)
              Padding(
                padding: const EdgeInsets.only(right: 8.0, top: 10),
                child: CircleAvatar(
                  radius: 30,
                  backgroundImage: profile.childPhoto,
                ),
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
        color: const Color(0xFFF1E3F4),
        padding: const EdgeInsets.all(16.0),
        child: _isLoading
            ? _buildShimmer()
            : ProgressCard(controller: controller),
      ),
    );
  }

  Widget _buildShimmer() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: ListView.builder(
        itemCount: 3,
        itemBuilder: (_, __) {
          return Container(
            margin: const EdgeInsets.symmetric(vertical: 8),
            height: 120,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
          );
        },
      ),
    );
  }
}
