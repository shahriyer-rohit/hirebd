
import 'package:flutter/material.dart';

class SearchBarWidget extends StatelessWidget {
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onClear;
  final String hintText;
  final bool isLoading;

  const SearchBarWidget({
    super.key,
    this.controller,
    this.onChanged,
    this.onClear,
    this.hintText = 'Search',
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: Colors.grey),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              decoration: InputDecoration.collapsed(
                hintText: hintText,
                hintStyle: TextStyle(color: Colors.grey.shade400),
              ),
            ),
          ),
          Builder(builder: (context) {
            final text = controller?.text ?? '';
            if (isLoading) {
              return SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.blue.shade300));
            }
            if (text.isNotEmpty && onClear != null) {
              return IconButton(
                icon: const Icon(Icons.clear, color: Colors.grey),
                onPressed: onClear,
              );
            }
            return const SizedBox.shrink();
          }),
        ],
      ),
    );
  }
}

