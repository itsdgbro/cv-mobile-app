import 'package:flutter/material.dart';

class HomeOptionCard extends StatelessWidget {
  final String title;
  final String imagePath;
  final bool isSelected;
  final double width;
  final double height;
  final VoidCallback onTap;

  const HomeOptionCard({
    super.key,
    required this.title,
    required this.imagePath,
    required this.width,
    required this.height,
    required this.onTap,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    final compact = width < 170;
    final cornerRadius = compact ? 16.0 : 20.0;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(cornerRadius),
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(cornerRadius),
            border: Border.all(
              color: isSelected ? Colors.orange : Colors.black,
              width: isSelected ? (compact ? 2 : 3) : 1,
            ),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                offset: Offset(2, 3),
                blurRadius: 3,
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                flex: 6,
                child: Padding(
                  padding: const EdgeInsets.only(left: 10, right: 2),
                  child: Text(
                    title,
                    style: TextStyle(
                      color: Color(0xff542185),
                      fontSize: compact ? 12 : 16,
                      fontWeight: FontWeight.bold,
                      height: 0.95,
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 4,
                child: Padding(
                  padding: const EdgeInsets.all(5),
                  child: Image.asset(imagePath, fit: BoxFit.contain),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
