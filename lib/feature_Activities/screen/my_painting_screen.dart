import 'package:flutter/material.dart';
import 'package:funcolor/feature_Activities/screen/animals_screen.dart';
import 'package:funcolor/widget/menu_drawer.dart';
import 'package:funcolor/widget/shimmer_loader.dart';

class MyPaintingScreen extends StatefulWidget {
  final ImageProvider? childPhoto;
  final String username;

  const MyPaintingScreen({Key? key, this.childPhoto, required this.username})
    : super(key: key);

  @override
  State<MyPaintingScreen> createState() => _MyPaintingScreenState();
}

class _MyPaintingScreenState extends State<MyPaintingScreen> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    // simulate data loading
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        _isLoading = false;
      });
    });
  }

  void _showLockedDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Locked"),
        content: const Text("Finish the previous to unlock."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<String> tileAssets = [
      'assets/images/Group 30.png',
      'assets/images/Group 30-2.png',
      'assets/images/Group 30-3.png',
      'assets/images/Group 30-4.png',
      'assets/images/Group 30-5.png',
      'assets/images/Group 30-4.png',
      'assets/images/Group 30-6.png',
      'assets/images/Group 30-7.png',
    ];

    final List<String> titles = [
      "Animals",
      "Flowers",
      "Fishes",
      "Vehicles",
      "Dinasour",
      "Characters",
      "Places",
      "Paint by numbers",
    ];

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
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Paintings",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 8),
              Image.asset(
                'assets/images/Activity Icons.png',
                width: 40,
                height: 40,
                fit: BoxFit.contain,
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
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Left photo
                _isLoading
                    ? const ShimmerLoader(width: 200, height: 300)
                    : Image.asset(
                        'assets/images/Group.png',
                        width: MediaQuery.of(context).size.width * 0.3,
                        fit: BoxFit.contain,
                      ),

                const SizedBox(width: 20),

                // Right grid
                _isLoading
                    ? const ShimmerLoader(
                        width: 750,
                        height: 500,
                        borderRadius: 44,
                      )
                    : Stack(
                        children: [
                          Container(
                            width: 750,
                            height: 500,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(44),
                              gradient: const LinearGradient(
                                colors: [Color(0xFF9C43F0), Color(0xFF722BFB)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.all(6),
                            width: 738,
                            height: 488,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(38),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20.0,
                                vertical: 30.0,
                              ),
                              child: GridView.count(
                                physics: const NeverScrollableScrollPhysics(),
                                crossAxisCount: 4,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 10,
                                childAspectRatio: 0.8,
                                children: List.generate(8, (index) {
                                  final isUnlocked = index == 0;
                                  return GestureDetector(
                                    onTap: () {
                                      if (isUnlocked) {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) => AnimalsScreen(
                                              childPhoto: widget.childPhoto,
                                              username: widget.username,
                                            ),
                                          ),
                                        );
                                      } else {
                                        _showLockedDialog(context);
                                      }
                                    },
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Stack(
                                          clipBehavior: Clip.none,
                                          children: [
                                            CircleAvatar(
                                              backgroundColor:
                                                  Colors.grey.shade200,
                                              backgroundImage: AssetImage(
                                                tileAssets[index],
                                              ),
                                              radius: 60,
                                            ),
                                            if (!isUnlocked)
                                              Positioned(
                                                top: 10,
                                                right: 0,
                                                child: Image.asset(
                                                  'assets/images/locked 1.png',
                                                  width: 28,
                                                  height: 28,
                                                ),
                                              ),
                                          ],
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          titles[index],
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.black,
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                      ],
                                    ),
                                  );
                                }),
                              ),
                            ),
                          ),
                        ],
                      ),
              ],
            ),
          ),

          // back button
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
