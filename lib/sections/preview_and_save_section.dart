import 'package:flutter/material.dart';

class PreviewAndSaveSection extends StatelessWidget {
  const PreviewAndSaveSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 30),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 230, 230, 230),
                minimumSize: const Size(150, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              child: const Text(
                "PREVIEW",
                style: TextStyle(
                  fontSize: 14,
                  color: Color.fromARGB(255, 46, 46, 46),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 78, 78, 78),
                minimumSize: const Size(150, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              child: const Text(
                "SAVE ALL",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 50),
        Text(
          "Review all the information you’ve entered above before saving. "
          "Make sure the details, images, and quantities are accurate. "
          "Once you’re satisfied, press Save All above this page if your all done.",
          style: TextStyle(
            fontSize: 13,
            color: Color.fromARGB(255, 165, 165, 165),
            height: 1.4,
          ),
          textAlign: TextAlign.start,
        ),
      ],
    );
  }
}
