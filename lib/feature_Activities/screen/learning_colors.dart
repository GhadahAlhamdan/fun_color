import 'package:flutter/material.dart';
import 'package:funcolor/widget/menu_drawer.dart';
import 'package:funcolor/widget/shimmer_loader.dart';

class LearningColorsScreen extends StatefulWidget {
  final ImageProvider? childPhoto;
  final String username;

  const LearningColorsScreen({
    Key? key,
    this.childPhoto,
    required this.username,
  }) : super(key: key);

  @override
  State<LearningColorsScreen> createState() => _LearningColorsScreenState();
}

class _LearningColorsScreenState extends State<LearningColorsScreen> {
  bool _isLoading = true;

  final List<String> images = [
    'assets/images/lesson1.png', // unlocked
    'assets/images/lesson2.png', // locked
    'assets/images/lesson3.png', // locked
  ];

  final List<String> labels = [
    'Primary Colors',
    'Secondary Colors',
    'Tertiary Colors',
  ];

  @override
  void initState() {
    super.initState();
    // Simulate data laoding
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
                "Learning",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 8),
              Image.asset(
                'assets/images/Activity Icons-2.png',
                width: 40,
                height: 40,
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
          Container(color: Colors.white),

          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(images.length, (index) {
                    final isUnlocked = index == 0;

                    return GestureDetector(
                      onTap: () {
                        if (!_isLoading) {
                          if (isUnlocked) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('You clicked ${labels[index]}'),
                              ),
                            );
                          } else {
                            _showLockedDialog(context);
                          }
                        }
                      },
                      child: Column(
                        children: [
                          _isLoading
                              ? ShimmerLoader(
                                  width: 250,
                                  height: 250,
                                  borderRadius: 20,
                                )
                              : Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    Container(
                                      width: 250,
                                      height: 250,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFF1E3F4),
                                        borderRadius: BorderRadius.circular(20),
                                        image: DecorationImage(
                                          image: AssetImage(images[index]),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    if (isUnlocked)
                                      Positioned(
                                        top: 35,
                                        right: 60,
                                        child: Image.asset(
                                          'assets/images/primary.png',
                                          width: 28,
                                          height: 28,
                                        ),
                                      ),
                                  ],
                                ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: 120,
                            child: Text(
                              labels[index],
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),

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
