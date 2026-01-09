import 'package:flutter/material.dart';

/// Reusable button for social login options
class SocialLoginButton extends StatelessWidget {
  final String text;
  final String iconAsset; // Path to asset icon or use IconData if preferred
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? textColor;
  final IconData? iconData;

  const SocialLoginButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.iconAsset = '',
    this.backgroundColor,
    this.textColor,
    this.iconData,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      height: 50,
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: backgroundColor ?? Colors.white,
          side: const BorderSide(color: Colors.grey, width: 0.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (iconData != null)
              Icon(iconData, color: textColor ?? Colors.black)
            else if (iconAsset.isNotEmpty)
              Image.asset(iconAsset, height: 24, width: 24),

            const SizedBox(width: 12),
            Text(
              text,
              style: TextStyle(
                color: textColor ?? Colors.black87,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
