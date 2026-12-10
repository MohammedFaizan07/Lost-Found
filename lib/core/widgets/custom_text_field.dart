import 'package:material_ui/material_ui.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final IconData icon;
  final int maxLines;
  final int? maxLength;
  final bool readOnly;
  final VoidCallback? onTap;
  final String? validationMessage;

  const CustomTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    required this.icon,
    this.maxLines = 1,
    this.maxLength,
    this.readOnly = false,
    this.onTap,
    this.validationMessage,
  });

  // Shared with CategoryDropdown so every form field looks the same.
  static InputDecoration decoration({
    required String label,
    required IconData icon,
    String? hint,
  }) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: Color(0xFFE9E9E7)),
    );
    return InputDecoration(
      labelText: label,
      hintText: hint,
      hintStyle: const TextStyle(color: Color(0xFF9A9DA5), fontSize: 14),
      labelStyle: const TextStyle(color: Color(0xFF686D77), fontSize: 14),
      prefixIcon: Icon(icon, color: const Color(0xFF777D88), size: 21),
      filled: true,
      fillColor: const Color(0xFFFAFAF9),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      border: border,
      enabledBorder: border,
      focusedBorder: border.copyWith(
        borderSide: const BorderSide(color: Color(0xFFFFC229), width: 1.5),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      maxLength: maxLength,
      readOnly: readOnly,
      onTap: onTap,
      textCapitalization: TextCapitalization.sentences,
      decoration: decoration(label: label, hint: hint, icon: icon),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return validationMessage ?? 'Please enter ${label.toLowerCase()}';
        }
        return null;
      },
    );
  }
}
