import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;

class CreateFormPage extends StatefulWidget {
  const CreateFormPage({super.key});

  @override
  State<CreateFormPage> createState() => _CreateFormPageState();
}

class _CreateFormPageState extends State<CreateFormPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 236, 236, 236),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.0,
        leadingWidth: 92,
        leading: IconButton(
          icon: Image.asset('assets/icons/back.png', height: 24, width: 24),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text(
              "Import CSV",
              style: TextStyle(
                fontSize: 14,
                color: Color.fromARGB(255, 46, 46, 46),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 2.0),
              child: Container(
                width: double.infinity,
                color: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 28,
                ),
                child: const _GeneralInformationSection(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 2.0),
              child: Container(
                width: double.infinity,
                color: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 28,
                ),
                child: const _FormsInformationSection(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 2.0),
              child: Container(
                width: double.infinity,
                color: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 28,
                ),
                child: const _CollectionsInformationSection(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Container(
                width: double.infinity,
                color: const Color.fromARGB(255, 133, 108, 108),

                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 28,
                ),
                child: const _PreviewAndSaveSection(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GeneralInformationSection extends StatefulWidget {
  const _GeneralInformationSection();

  @override
  State<_GeneralInformationSection> createState() =>
      _GeneralInformationSectionState();
}

class _GeneralInformationSectionState
    extends State<_GeneralInformationSection> {
  String? _selectedOption = "Gallery";

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "GENERAL INFORMATION",
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color.fromARGB(255, 119, 119, 119),
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          "Choose category",
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Color.fromARGB(255, 23, 23, 23),
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: 230,
          margin: const EdgeInsets.only(bottom: 8),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 245, 245, 245),
            border: Border.all(
              color: _selectedOption == "Gallery"
                  ? const Color.fromARGB(255, 155, 155, 155)
                  : const Color.fromARGB(255, 195, 195, 195),
              width: 1.2,
            ),
            borderRadius: BorderRadius.circular(4),
          ),
          child: RadioTheme(
            data: RadioThemeData(
              fillColor: WidgetStateProperty.resolveWith<Color>((states) {
                if (states.contains(WidgetState.selected)) {
                  return const Color.fromARGB(255, 79, 79, 79);
                }
                return const Color.fromARGB(255, 160, 160, 160);
              }),
            ),
            child: Theme(
              data: Theme.of(
                context,
              ).copyWith(visualDensity: VisualDensity.compact),
              child: RadioListTile<String>(
                value: "Gallery",
                groupValue: _selectedOption,
                controlAffinity: ListTileControlAffinity.trailing,
                contentPadding: const EdgeInsets.only(right: 16, left: 26),
                title: const Text(
                  "Gallery",
                  style: TextStyle(
                    fontSize: 14,
                    color: Color.fromARGB(255, 23, 23, 23),
                  ),
                ),
                onChanged: (value) {
                  setState(() => _selectedOption = value);
                },
              ),
            ),
          ),
        ),

        Container(
          width: 230,
          margin: const EdgeInsets.only(bottom: 8),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 245, 245, 245),
            border: Border.all(
              color: _selectedOption == "Repository"
                  ? const Color.fromARGB(255, 155, 155, 155)
                  : const Color.fromARGB(255, 195, 195, 195),
              width: 1.2,
            ),
            borderRadius: BorderRadius.circular(4),
          ),
          child: RadioTheme(
            data: RadioThemeData(
              fillColor: WidgetStateProperty.resolveWith<Color>((states) {
                if (states.contains(WidgetState.selected)) {
                  return const Color.fromARGB(255, 79, 79, 79);
                }
                return const Color.fromARGB(255, 160, 160, 160);
              }),
            ),
            child: Theme(
              data: Theme.of(
                context,
              ).copyWith(visualDensity: VisualDensity.compact),
              child: RadioListTile<String>(
                value: "Repository",
                groupValue: _selectedOption,
                controlAffinity: ListTileControlAffinity.trailing,
                contentPadding: const EdgeInsets.only(right: 16, left: 26),
                title: const Text(
                  "Repository",
                  style: TextStyle(
                    fontSize: 14,
                    color: Color.fromARGB(255, 23, 23, 23),
                  ),
                ),
                onChanged: (value) {
                  setState(() => _selectedOption = value);
                },
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          "Room's location",
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Color.fromARGB(255, 23, 23, 23),
          ),
        ),
        const SizedBox(height: 12),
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
      ],
    );
  }
}

class _FormsInformationSection extends StatefulWidget {
  const _FormsInformationSection();

  @override
  _FormsInformationSectionState createState() =>
      _FormsInformationSectionState();
}

class _FormsInformationSectionState extends State<_FormsInformationSection> {
  final TextEditingController _dateController = TextEditingController();

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            datePickerTheme: DatePickerThemeData(
              dayOverlayColor: WidgetStateProperty.all(
                const Color.fromARGB(255, 133, 108, 108),
              ),

              backgroundColor: const Color.fromARGB(
                255,
                245,
                245,
                245,
              ), // Match background
              headerBackgroundColor: const Color.fromARGB(255, 133, 108, 108),
              headerForegroundColor: Colors.white, // Match button text color
              dayBackgroundColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return const Color.fromARGB(
                    255,
                    128,
                    128,
                    128,
                  ); // Selected day matches button
                }
                return null;
              }),
              dayForegroundColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return Colors.white; // Selected day text
                }
                return const Color.fromARGB(
                  255,
                  23,
                  23,
                  23,
                ); // Match text color
              }),
              todayBorder: const BorderSide(
                color: Color.fromARGB(255, 195, 195, 195),
                width: 1.2,
              ),
              yearBackgroundColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return const Color.fromARGB(
                    255,
                    128,
                    128,
                    128,
                  ); // Selected year matches button
                }
                return null;
              }),
              yearForegroundColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return Colors.white; // Selected year text
                }
                return const Color.fromARGB(
                  255,
                  23,
                  23,
                  23,
                ); // Match text color
              }),
              surfaceTintColor: Colors.transparent, // Remove tint
              dividerColor: const Color.fromARGB(
                255,
                195,
                195,
                195,
              ), // Match border color
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  6,
                ), // Match 4px border radius
                side: const BorderSide(
                  color: Color.fromARGB(
                    255,
                    195,
                    195,
                    195,
                  ), // Match border color
                  width: 1.2, // Match border width
                ),
              ),
              confirmButtonStyle: ButtonStyle(
                backgroundColor: WidgetStateProperty.all(
                  const Color.fromARGB(255, 78, 78, 78),
                ),
                foregroundColor: WidgetStateProperty.all(
                  Colors.white,
                ), // Match button text
                textStyle: WidgetStateProperty.all(
                  const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500, // Match Create button
                  ),
                ),
                shape: WidgetStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4), // Match 4px radius
                  ),
                ),
                padding: WidgetStateProperty.all(
                  const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 16,
                  ), // Match padding
                ),
              ),
              cancelButtonStyle: ButtonStyle(
                backgroundColor: WidgetStateProperty.all(
                  const Color.fromARGB(
                    255,
                    245,
                    245,
                    245,
                  ), // Match TextField background
                ),
                foregroundColor: WidgetStateProperty.all(
                  const Color.fromARGB(
                    255,
                    119,
                    119,
                    119,
                  ), // Match secondary text
                ),
                textStyle: WidgetStateProperty.all(
                  const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
                shape: WidgetStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4), // Match 4px radius
                    side: const BorderSide(
                      color: Color.fromARGB(255, 195, 195, 195), // Match border
                      width: 1.2,
                    ),
                  ),
                ),
                padding: WidgetStateProperty.all(
                  const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                ),
              ),
            ),
            textTheme: const TextTheme(
              bodyMedium: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700, // Match label text
                color: Color.fromARGB(255, 23, 23, 23),
              ),
              labelMedium: TextStyle(
                fontSize: 14,
                color: Color.fromARGB(255, 119, 119, 119), // Match hint text
              ),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _dateController.text = DateFormat("MMMM d, y").format(picked);
      });
    }
  }

  @override
  void dispose() {
    _dateController.dispose();
    super.dispose();
  }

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
        const SizedBox(height: 20),
        const Text(
          "Forms name",
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Color.fromARGB(255, 23, 23, 23),
          ),
        ),
        const SizedBox(height: 12),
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
        const SizedBox(height: 20),
        const Text(
          "Documentation reference number",
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Color.fromARGB(255, 23, 23, 23),
          ),
        ),
        const SizedBox(height: 12),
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
        const SizedBox(height: 20),
        const Text(
          "Effectivity date",
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Color.fromARGB(255, 23, 23, 23),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _dateController,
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
            suffixIcon: IconButton(
              icon: Image.asset(
                'assets/icons/calendar.png',
                height: 18,
                width: 18,
              ),
              onPressed: () => _selectDate(context),
            ),
          ),
          readOnly: true,
          onTap: () => _selectDate(context),
        ),
        const SizedBox(height: 20),
        const Text(
          "Version number",
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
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
        const SizedBox(height: 20),
        const Text(
          "Create Questions",
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Color.fromARGB(255, 23, 23, 23),
          ),
        ),
        const SizedBox(height: 12),
        DottedBorder(
          options: RectDottedBorderOptions(
            color: Color.fromARGB(255, 195, 195, 195),
            strokeWidth: 1.2,
            dashPattern: [5, 3],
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
        const SizedBox(height: 20),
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

class _CollectionsInformationSection extends StatefulWidget {
  const _CollectionsInformationSection();

  @override
  State<_CollectionsInformationSection> createState() =>
      _CollectionsInformationSectionState();
}

class _CollectionsInformationSectionState
    extends State<_CollectionsInformationSection> {
  final List<_UploadItem> _uploads = [];
  final ImagePicker _picker = ImagePicker();
  final TextEditingController _categoryController = TextEditingController(
    text: "Geological",
  );

  final TextEditingController _previousQuantityController =
      TextEditingController();
  final TextEditingController _actualQuantityController =
      TextEditingController();

  String _selectedGroup = "";

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (pickedFile != null) {
      final file = File(pickedFile.path);
      final size = await file.length(); // in bytes
      final fileName = p.basename(file.path);

      final uploadItem = _UploadItem(
        file: file,
        name: fileName,
        size: _formatFileSize(size),
        isUploading: true,
      );

      setState(() {
        _uploads.add(uploadItem);
      });

      // Fake upload with progress
      uploadItem.isUploading = true;
      for (int i = 1; i <= 20; i++) {
        await Future.delayed(const Duration(milliseconds: 200));
        if (!mounted) return;
        setState(() {
          uploadItem.progress =
              i / 20; // step 0.05 every 100ms (2 seconds total)
        });
      }
      setState(() {
        uploadItem.isUploading = false;
        uploadItem.isCompleted = true;
        uploadItem.progress = 1.0;
      });
    }
  }

  String _formatFileSize(int bytes) {
    if (bytes < 1024) return "$bytes B";
    if (bytes < 1024 * 1024) {
      return "${(bytes / 1024).toStringAsFixed(1)} KB";
    }
    return "${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB";
  }

  @override
  void dispose() {
    _actualQuantityController.dispose();
    _previousQuantityController.dispose();
    _categoryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "COLLECTIONS INFORMATION",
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
                'assets/icons/collections_information.png',
                height: 18,
                width: 18,
                color: Colors.white,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Choose Collections",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color.fromARGB(255, 23, 23, 23),
              ),
            ),
            const SizedBox(height: 8),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Showcase
                Container(
                  width: 150, // adjust size
                  margin: const EdgeInsets.only(right: 12),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 245, 245, 245),
                    border: Border.all(
                      color: _selectedGroup == "items"
                          ? const Color.fromARGB(255, 155, 155, 155)
                          : const Color.fromARGB(255, 195, 195, 195),
                      width: 1.2,
                    ),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: RadioTheme(
                    data: RadioThemeData(
                      fillColor: WidgetStateProperty.resolveWith<Color>((
                        states,
                      ) {
                        if (states.contains(WidgetState.selected)) {
                          return const Color.fromARGB(255, 79, 79, 79);
                        }
                        return const Color.fromARGB(255, 160, 160, 160);
                      }),
                    ),
                    child: Theme(
                      data: Theme.of(
                        context,
                      ).copyWith(visualDensity: VisualDensity.compact),
                      child: RadioListTile<String>(
                        value: "items",
                        groupValue: _selectedGroup,
                        controlAffinity: ListTileControlAffinity.trailing,
                        contentPadding: const EdgeInsets.only(
                          right: 12,
                          left: 16,
                        ),
                        title: const Text(
                          "Items",
                          style: TextStyle(
                            fontSize: 14,
                            color: Color.fromARGB(255, 23, 23, 23),
                          ),
                        ),
                        onChanged: (value) {
                          setState(() {
                            _selectedGroup = value!;
                            _categoryController.clear();
                          });
                        },
                      ),
                    ),
                  ),
                ),

                // Artifacts
                Container(
                  width: 150, // adjust size
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 245, 245, 245),
                    border: Border.all(
                      color: _selectedGroup == "artifacts"
                          ? const Color.fromARGB(255, 155, 155, 155)
                          : const Color.fromARGB(255, 195, 195, 195),
                      width: 1.2,
                    ),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: RadioTheme(
                    data: RadioThemeData(
                      fillColor: WidgetStateProperty.resolveWith<Color>((
                        states,
                      ) {
                        if (states.contains(WidgetState.selected)) {
                          return const Color.fromARGB(255, 79, 79, 79);
                        }
                        return const Color.fromARGB(255, 160, 160, 160);
                      }),
                    ),
                    child: Theme(
                      data: Theme.of(
                        context,
                      ).copyWith(visualDensity: VisualDensity.compact),
                      child: RadioListTile<String>(
                        value: "artifacts",
                        groupValue: _selectedGroup,
                        controlAffinity: ListTileControlAffinity.trailing,
                        contentPadding: const EdgeInsets.only(
                          right: 12,
                          left: 16,
                        ),
                        title: const Text(
                          "Artifacts",
                          style: TextStyle(
                            fontSize: 14,
                            color: Color.fromARGB(255, 23, 23, 23),
                          ),
                        ),
                        onChanged: (value) {
                          setState(() {
                            _selectedGroup = value!;
                            _categoryController.clear();
                          });
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            const Text(
              "Select Category",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color.fromARGB(255, 23, 23, 23),
              ),
            ),
            const SizedBox(height: 12),

            // Category Picker
            GestureDetector(
              onTap: _selectedGroup.isEmpty
                  ? null // disable until a group is selected
                  : () async {
                      final showcaseCategories = [
                        "Clothing and Ornaments",
                        "Subsistence Economy",
                        "Musical Instruments",
                        "Trade and Interconnections",
                        "Traditional Alphasyllabic Writing Systems",
                        "Interactive Section",
                      ];

                      final artifactCategories = [
                        "Archaelogical",
                        "Botanical",
                        "Zoological",
                        "Geological",
                      ];

                      final categories = _selectedGroup == "items"
                          ? showcaseCategories
                          : artifactCategories;

                      String tempSelected = _categoryController.text.isNotEmpty
                          ? _categoryController.text
                          : categories.first;

                      final selected = await showModalBottomSheet<String>(
                        context: context,
                        backgroundColor: Colors.transparent,
                        isScrollControlled: true,
                        builder: (BuildContext context) {
                          return Container(
                            margin: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            padding: const EdgeInsets.only(top: 16, bottom: 8),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                  ),
                                  child: Text(
                                    _selectedGroup == "items"
                                        ? "Showcase Items Collection"
                                        : "Artifacts Collection",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 200,
                                  child: CupertinoPicker(
                                    itemExtent: 40,
                                    scrollController:
                                        FixedExtentScrollController(
                                          initialItem: categories.indexOf(
                                            tempSelected,
                                          ),
                                        ),
                                    onSelectedItemChanged: (index) {
                                      tempSelected = categories[index];
                                    },
                                    children: categories
                                        .map(
                                          (c) => Center(
                                            child: Text(
                                              c,
                                              style: const TextStyle(
                                                fontSize: 18,
                                              ),
                                            ),
                                          ),
                                        )
                                        .toList(),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(context),
                                        child: const Text(
                                          "Cancel",
                                          style: TextStyle(
                                            color: Color.fromARGB(
                                              255,
                                              128,
                                              128,
                                              128,
                                            ),
                                          ),
                                        ),
                                      ),
                                      TextButton(
                                        onPressed: () {
                                          Navigator.pop(context, tempSelected);
                                        },
                                        child: const Text(
                                          "Done",
                                          style: TextStyle(
                                            color: Color.fromARGB(
                                              255,
                                              23,
                                              23,
                                              23,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      );

                      if (selected != null) {
                        setState(() {
                          _categoryController.text = selected;
                        });
                      }
                    },
              child: AbsorbPointer(
                child: TextFormField(
                  controller: _categoryController,
                  readOnly: true,
                  enabled: _selectedGroup
                      .isNotEmpty, // disable input until group picked
                  decoration: InputDecoration(
                    hintText: _selectedGroup.isEmpty
                        ? "Choose collections type first"
                        : "Select category",
                    hintStyle: TextStyle(
                      color: Colors.grey.shade400,
                      fontSize: 14,
                    ),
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
                    suffixIcon: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Image.asset(
                        'assets/icons/dropdown.png',
                        height: 12,
                        width: 12,
                        color: const Color.fromARGB(255, 128, 128, 128),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        const Text(
          "Description",
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Color.fromARGB(255, 23, 23, 23),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          style: const TextStyle(color: Colors.black87),
          decoration: InputDecoration(
            hintText: "Enter Description",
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
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Previous Quantity",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color.fromARGB(255, 23, 23, 23),
                    ),
                  ),
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: () async {
                      int tempSelected =
                          int.tryParse(_previousQuantityController.text) ?? 0;

                      final selected = await showModalBottomSheet<int>(
                        context: context,
                        backgroundColor: Colors.transparent,
                        isScrollControlled: true,
                        builder: (BuildContext context) {
                          return Container(
                            margin: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            padding: const EdgeInsets.only(top: 16, bottom: 8),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Header
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                  ),
                                  child: Text(
                                    "Select Quantity",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 200,
                                  child: CupertinoPicker(
                                    itemExtent: 40,
                                    scrollController:
                                        FixedExtentScrollController(
                                          initialItem: tempSelected,
                                        ),
                                    onSelectedItemChanged: (index) {
                                      tempSelected =
                                          index; // update temp while scrolling
                                    },
                                    children: List.generate(
                                      1000,
                                      (index) => Center(
                                        child: Text(
                                          index.toString(),
                                          style: const TextStyle(fontSize: 18),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(context),
                                        child: const Text(
                                          "Cancel",
                                          style: TextStyle(
                                            color: Color.fromARGB(
                                              255,
                                              128,
                                              128,
                                              128,
                                            ),
                                          ),
                                        ),
                                      ),

                                      TextButton(
                                        onPressed: () {
                                          Navigator.pop(context, tempSelected);
                                        },
                                        child: const Text(
                                          "Done",
                                          style: TextStyle(
                                            color: Color.fromARGB(
                                              255,
                                              23,
                                              23,
                                              23,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      );

                      if (selected != null) {
                        setState(() {
                          _previousQuantityController.text = selected
                              .toString();
                        });
                      }
                    },
                    child: AbsorbPointer(
                      child: TextFormField(
                        controller: _previousQuantityController,
                        readOnly: true,
                        decoration: InputDecoration(
                          hintText: "0",
                          hintStyle: TextStyle(
                            color: Colors.grey.shade400,
                            fontSize: 14,
                          ),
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
                          suffixIcon: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Image.asset(
                              'assets/icons/dropdown.png',
                              height: 12,
                              width: 12,
                              color: const Color.fromARGB(255, 128, 128, 128),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Actual Quantity",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color.fromARGB(255, 23, 23, 23),
                    ),
                  ),
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: () async {
                      int tempSelected =
                          int.tryParse(_actualQuantityController.text) ?? 0;

                      final selected = await showModalBottomSheet<int>(
                        context: context,
                        backgroundColor: Colors.transparent,
                        isScrollControlled: true,
                        builder: (BuildContext context) {
                          return Container(
                            margin: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            padding: const EdgeInsets.only(top: 16, bottom: 8),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Header
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                  ),
                                  child: Text(
                                    "Select Quantity",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 200,
                                  child: CupertinoPicker(
                                    itemExtent: 40,
                                    scrollController:
                                        FixedExtentScrollController(
                                          initialItem: tempSelected,
                                        ),
                                    onSelectedItemChanged: (index) {
                                      tempSelected =
                                          index; // update temp while scrolling
                                    },
                                    children: List.generate(
                                      1000,
                                      (index) => Center(
                                        child: Text(
                                          index.toString(),
                                          style: const TextStyle(fontSize: 18),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(context),
                                        child: const Text(
                                          "Cancel",
                                          style: TextStyle(
                                            color: Color.fromARGB(
                                              255,
                                              128,
                                              128,
                                              128,
                                            ),
                                          ),
                                        ),
                                      ),

                                      TextButton(
                                        onPressed: () {
                                          Navigator.pop(context, tempSelected);
                                        },
                                        child: const Text(
                                          "Done",
                                          style: TextStyle(
                                            color: Color.fromARGB(
                                              255,
                                              23,
                                              23,
                                              23,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      );

                      if (selected != null) {
                        setState(() {
                          _actualQuantityController.text = selected.toString();
                        });
                      }
                    },
                    child: AbsorbPointer(
                      child: TextFormField(
                        controller: _actualQuantityController,
                        readOnly: true,
                        decoration: InputDecoration(
                          hintText: "0",
                          hintStyle: TextStyle(
                            color: Colors.grey.shade400,
                            fontSize: 14,
                          ),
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
                          suffixIcon: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Image.asset(
                              'assets/icons/dropdown.png',
                              height: 12,
                              width: 12,
                              color: const Color.fromARGB(255, 128, 128, 128),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        const Text(
          "Accession number",
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Color.fromARGB(255, 23, 23, 23),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          style: const TextStyle(color: Colors.black87),
          decoration: InputDecoration(
            hintText: "Enter accession number",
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

        const SizedBox(height: 20),
        const Text(
          "Add Image",
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Color.fromARGB(255, 23, 23, 23),
          ),
        ),
        const SizedBox(height: 12),
        DottedBorder(
          options: RectDottedBorderOptions(
            color: const Color.fromARGB(255, 195, 195, 195),
            strokeWidth: 1.2,
            dashPattern: [5, 3],
            strokeCap: StrokeCap.round,
            padding: EdgeInsets.zero,
          ),
          child: Container(
            height: 240,
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 245, 245, 245),
              borderRadius: BorderRadius.all(Radius.circular(4)),
            ),
            padding: const EdgeInsets.all(8),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Icon(
                  Icons.cloud_upload,
                  size: 80,
                  color: Color.fromARGB(255, 230, 230, 230),
                ),
                const SizedBox(height: 2),
                ElevatedButton(
                  onPressed: _pickImage,
                  style: ElevatedButton.styleFrom(
                    elevation: 0.0,
                    backgroundColor: const Color.fromARGB(255, 255, 255, 255),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    side: const BorderSide(
                      color: Color.fromARGB(255, 195, 195, 195),
                    ),
                  ),
                  child: const Text(
                    "Upload image",
                    style: TextStyle(
                      color: Color.fromARGB(255, 94, 94, 94),
                      fontSize: 12,
                    ),
                  ),
                ),
                const Text(
                  "click Upload image to choose on gallery, or drag & drop here.\nJPEG, JPG, PNG formats, up to 50 MB.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    color: Color.fromARGB(255, 119, 119, 119),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Column(
          children: _uploads.map((upload) {
            return Container(
              margin: const EdgeInsets.symmetric(vertical: 6),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(
                  color: const Color.fromARGB(255, 195, 195, 195),
                ),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Image.file(
                        upload.file,
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                      ),
                      const SizedBox(width: 8),

                      // Upload Status
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // File name
                            Text(
                              upload.name,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),

                            Row(
                              children: [
                                Text(
                                  upload.size,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                upload.isUploading
                                    ? const SizedBox(
                                        width: 16,
                                        height: 16,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Color.fromARGB(
                                            255,
                                            128,
                                            128,
                                            128,
                                          ),
                                        ),
                                      )
                                    : const Icon(
                                        Icons.check_circle,
                                        color: Colors.green,
                                        size: 18,
                                      ),
                                const SizedBox(width: 6),
                                Text(
                                  upload.isUploading
                                      ? "Uploading..."
                                      : "Completed",
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black87,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      // Delete button
                      IconButton(
                        icon: Image.asset(
                          'assets/icons/delete.png',
                          height: 20,
                          width: 20,
                          color: const Color.fromARGB(255, 128, 128, 128),
                        ),

                        onPressed: () {
                          setState(() {
                            _uploads.remove(upload);
                          });
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  // Linear Progress Bar Indicator
                  TweenAnimationBuilder<double>(
                    tween: Tween<double>(
                      begin: 0,
                      end: upload.isUploading ? upload.progress : 1.0,
                    ),
                    duration: const Duration(
                      milliseconds: 3000,
                    ), // animation speed
                    curve: Curves.easeInOut,
                    builder: (context, value, child) {
                      return LinearProgressIndicator(
                        value: value,
                        backgroundColor: const Color.fromARGB(
                          255,
                          230,
                          230,
                          230,
                        ),
                        color: upload.isUploading
                            ? Colors.blueAccent
                            : Colors.green,
                        minHeight: 4,
                        borderRadius: BorderRadius.circular(12),
                      );
                    },
                  ),
                ],
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 20),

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
            "Add",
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

class _PreviewAndSaveSection extends StatelessWidget {
  const _PreviewAndSaveSection();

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
        const SizedBox(height: 40),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ClipRRect(
                  child: Image.asset(
                    'assets/images/Tabon_Cave.png',
                    width: 220,
                    height: 90,

                    fit: BoxFit.cover,
                  ),
                ),
                ClipRRect(
                  child: Image.asset(
                    'assets/images/icon.png',
                    width: 60,
                    height: 60,

                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

//Sub Classes
class _UploadItem {
  final File file;
  final String name;
  final String size;
  bool isUploading;
  bool isCompleted;
  double progress;

  _UploadItem({
    required this.file,
    required this.name,
    required this.size,
    required bool isUploading,
  }) : isUploading = false,
       isCompleted = false,
       progress = 0.0;
}
