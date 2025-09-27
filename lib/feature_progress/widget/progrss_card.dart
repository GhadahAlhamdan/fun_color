import 'package:flutter/material.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import '../controller/progress_controller.dart';

class ProgressCard extends StatelessWidget {
  final ProgressController controller;

  const ProgressCard({Key? key, required this.controller}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: GradientBoxBorder(
          gradient: const LinearGradient(
            colors: [Color(0xFF9B59B6), Color(0xFFE91E63)],
          ),
          width: 3,
        ),
        color: Colors.white,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // LEFT SIDE: icons + text
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: controller.items.map((item) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 30),
                child: Row(
                  children: [
                    Image.asset(item.image, width: 250, height: 200),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        Text(
                          item.subtitle,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }).toList(),
          ),

          // RIGHT SIDE: progress images
          Column(
            children: controller.rightSideImages.map((img) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Image.asset(img, width: 300, height: 250),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
