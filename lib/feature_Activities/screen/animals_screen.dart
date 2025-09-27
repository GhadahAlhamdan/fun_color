import 'package:flutter/material.dart';
import 'package:funcolor/widget/menu_drawer.dart';
import 'package:funcolor/widget/shimmer_loader.dart';

class AnimalsScreen extends StatefulWidget {
  final ImageProvider? childPhoto;
  final String username;

  const AnimalsScreen({Key? key, this.childPhoto, required this.username})
    : super(key: key);

  @override
  State<AnimalsScreen> createState() => _AnimalsScreenState();
}

class _AnimalsScreenState extends State<AnimalsScreen> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    // Simulate data loading
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        _isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<String> animalAssets = [
      'assets/images/Group 27.png',
      'assets/images/Group 28.png',
      'assets/images/Group 29.png',
      'assets/images/Group 32.png',
      'assets/images/Group 30-8.png',
      'assets/images/Group 31.png',
      'assets/images/Group 32.png',
      'assets/images/Group 33.png',
      'assets/images/Group 34.png',
      'assets/images/Group 35-2.png',
    ];

    final screenWidth = MediaQuery.of(context).size.width;
    final imageSize = (screenWidth - 60) / 5; // 5 per row

    return Scaffold(
      endDrawer: ActivityDrawer(
        username: widget.username,
        childPhoto: widget.childPhoto,
      ),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(90),
        child: AppBar(
          backgroundColor: Colors.white,
          elevation: 2,
          centerTitle: true,
          automaticallyImplyLeading: false,
          title: const Text(
            "Paintings",
            style: TextStyle(
              color: Colors.black,
              fontSize: 28,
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
            if (widget.childPhoto != null)
              Padding(
                padding: const EdgeInsets.only(right: 8.0, top: 10),
                child: CircleAvatar(
                  radius: 30,
                  backgroundImage: widget.childPhoto,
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

      body: Stack(
        children: [
          Container(color: Colors.white),

          // Main content
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  'Animals',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 20),

                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 10,
                  runSpacing: 20,
                  children: List.generate(animalAssets.length, (i) {
                    return SizedBox(
                      width: imageSize,
                      height: imageSize,
                      child: _isLoading
                          ? ShimmerLoader(
                              width: imageSize,
                              height: imageSize,
                              borderRadius: 12,
                            )
                          : Image.asset(animalAssets[i], fit: BoxFit.cover),
                    );
                  }),
                ),
              ],
            ),
          ),

          // Back button
          Positioned(
            left: 16,
            bottom: 16,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: 70,
                height: 70,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage('assets/images/Logo Btn.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
