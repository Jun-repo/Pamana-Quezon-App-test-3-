import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

class FormsInformationSection extends StatelessWidget {
  const FormsInformationSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "FORMS INFORMATION",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color.fromARGB(255, 119, 119, 119),
              ),
            ),
            CircleAvatar(
              radius: 12,
              backgroundColor: const Color.fromARGB(255, 195, 195, 195),
              child: Image.asset(
                'assets/icons/forms_information.png',
                height: 16,
                width: 16,
                color: Colors.white,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const Text(
          "Forms name",
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: Color.fromARGB(255, 23, 23, 23),
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          style: const TextStyle(color: Colors.black87),
          decoration: InputDecoration(
            hintText: "Enter here...",
            hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4),
              borderSide: const BorderSide(
                color: Color.fromARGB(255, 195, 195, 195),
                width: 1.2,
              ),
            ),
            filled: true,
            fillColor: const Color.fromARGB(255, 245, 245, 245),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4),
              borderSide: const BorderSide(
                color: Color.fromARGB(255, 155, 155, 155),
                width: 1.2,
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              vertical: 12,
              horizontal: 12,
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          "Documentation reference number",
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: Color.fromARGB(255, 23, 23, 23),
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          style: const TextStyle(color: Colors.black87),
          decoration: InputDecoration(
            hintText: "Enter here...",
            hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4),
              borderSide: const BorderSide(
                color: Color.fromARGB(255, 195, 195, 195),
                width: 1.2,
              ),
            ),
            filled: true,
            fillColor: const Color.fromARGB(255, 245, 245, 245),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4),
              borderSide: const BorderSide(
                color: Color.fromARGB(255, 155, 155, 155),
                width: 1.2,
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              vertical: 12,
              horizontal: 12,
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          "Effectivity date",
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: Color.fromARGB(255, 23, 23, 23),
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          style: const TextStyle(color: Colors.black87),
          decoration: InputDecoration(
            hintText: "September 14, 2025",
            hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4),
              borderSide: const BorderSide(
                color: Color.fromARGB(255, 195, 195, 195),
                width: 1.2,
              ),
            ),
            filled: true,
            fillColor: const Color.fromARGB(255, 245, 245, 245),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4),
              borderSide: const BorderSide(
                color: Color.fromARGB(255, 155, 155, 155),
                width: 1.2,
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              vertical: 12,
              horizontal: 12,
            ),
            suffixIcon: const Icon(Icons.calendar_today, size: 16),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          "Version number",
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: Color.fromARGB(255, 23, 23, 23),
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          style: const TextStyle(color: Colors.black87),
          decoration: InputDecoration(
            hintText: "Enter here...",
            hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4),
              borderSide: const BorderSide(
                color: Color.fromARGB(255, 195, 195, 195),
                width: 1.2,
              ),
            ),
            filled: true,
            fillColor: const Color.fromARGB(255, 245, 245, 245),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4),
              borderSide: const BorderSide(
                color: Color.fromARGB(255, 155, 155, 155),
                width: 1.2,
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              vertical: 12,
              horizontal: 12,
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Create Questions
        const Text(
          "Create Questions",
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color.fromARGB(255, 119, 119, 119),
          ),
        ),
        const SizedBox(height: 12),

        DottedBorder(
          options: RectDottedBorderOptions(
            color: Color.fromARGB(255, 195, 195, 195),
            strokeWidth: 1.2,
            dashPattern: [5, 3], // 5px dash, 3px gap
            strokeCap: StrokeCap.round,
            padding: EdgeInsets.zero,
          ),
          child: Container(
            height: 200,
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 245, 245, 245),
              borderRadius: BorderRadius.all(Radius.circular(4)),
            ),
            padding: const EdgeInsets.all(16),
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "No list of questions created!",
                    style: TextStyle(
                      fontSize: 14,
                      color: Color.fromARGB(255, 119, 119, 119),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Click the button to create new questions.",
                    style: TextStyle(
                      fontSize: 12,
                      color: Color.fromARGB(255, 119, 119, 119),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 128, 128, 128),
            minimumSize: const Size(double.infinity, 48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          child: const Text(
            "Create",
            style: TextStyle(
              fontSize: 14,
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
