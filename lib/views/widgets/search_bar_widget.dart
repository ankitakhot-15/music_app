import 'dart:async';

import 'package:flutter/material.dart';

class SearchBarWidget extends StatelessWidget {
  final Function(String) onChanged;
  final TextEditingController? controller;
  final String hintText;
  final IconData prefixIcon;
  final IconData? suffixIcon;
  final Color? backgroundColor;
  final TextStyle? textStyle;
  final int debounceMilliseconds;

  const SearchBarWidget({
    super.key,
    required this.onChanged,
    this.controller,
    this.hintText = 'Search...',
    this.prefixIcon = Icons.search,
    this.suffixIcon,
    this.backgroundColor,
    this.textStyle,
    this.debounceMilliseconds = 300,
  });

  @override
  Widget build(BuildContext context) {
    Timer? debounce;
    return Padding(
      padding: const EdgeInsets.all(8),
      child: TextField(
        controller: controller,
        style: textStyle,
        decoration: InputDecoration(
          hintText: hintText,
          prefixIcon: Icon(prefixIcon),
          suffixIcon: suffixIcon != null ? Icon(suffixIcon) : null,
          filled: true,
          fillColor: backgroundColor ?? Colors.grey.shade200,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade400, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.blue, width: 2),
          ),
        ),
        onChanged: (value) {
          if (debounce?.isActive ?? false) debounce!.cancel();
          debounce = Timer(Duration(milliseconds: debounceMilliseconds), () {
            onChanged(value);
          });
        },
      ),
    );
  }
}
