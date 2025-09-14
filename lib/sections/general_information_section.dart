import 'package:flutter/material.dart';

class GeneralInformationSection extends StatefulWidget {
  const GeneralInformationSection({super.key});

  @override
  State<GeneralInformationSection> createState() =>
      _GeneralInformationSectionState();
}

class _GeneralInformationSectionState extends State<GeneralInformationSection> {
  String? _selectedOption = "Gallery";
  final TextEditingController _locationController = TextEditingController();
  String? _locationError;

  bool validate() {
    setState(() {
      _locationError = _locationController.text.isEmpty
          ? "Room's location is required"
          : null;
    });

    return _locationController.text.isNotEmpty;
  }

  @override
  void dispose() {
    _locationController.dispose();
    super.dispose();
  }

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
        const SizedBox(height: 12),
        const Text(
          "Choose category",
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: Color.fromARGB(255, 23, 23, 23),
          ),
        ),
        const SizedBox(height: 8),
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
        const SizedBox(height: 16),
        const Text(
          "Room's location",
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: Color.fromARGB(255, 23, 23, 23),
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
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
            errorText: _locationError,
            errorStyle: const TextStyle(
              fontSize: 12,
              color: Color.fromARGB(255, 188, 47, 47),
            ),
          ),
          onChanged: (value) {
            if (value.isNotEmpty && _locationError != null) {
              setState(() {
                _locationError = null;
              });
            }
          },
        ),
        if (_locationError != null) const SizedBox(height: 4),
      ],
    );
  }
}
