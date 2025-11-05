import 'package:flutter/material.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final maxWidth = 400.0;
    final containerWidth = screenWidth > maxWidth ? maxWidth : screenWidth - 32;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      height: 56,
      width: containerWidth,
      constraints: BoxConstraints(maxWidth: maxWidth),
      decoration: BoxDecoration(
        color: const Color(0xFF2E3236),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavButton(
            image: "assets/images/Home.png",
            isSelected: currentIndex == 0,
            onTap: () => onTap(0),
          ),
          _NavButton(
            image: "assets/images/ball 1.png",
            isSelected: currentIndex == 1,
            onTap: () => onTap(1),
          ),
          _NavButton(
            image: "assets/images/shirt.png",
            isSelected: currentIndex == 2,
            onTap: () => onTap(2),
          ),
          _NavButton(
            image: "assets/images/cup 1.png",
            isSelected: currentIndex == 3,
            onTap: () => onTap(3),
          ),
          _NavButton(
            image: "assets/images/Category.png",
            isSelected: currentIndex == 4,
            onTap: () => onTap(4),
          ),
        ],
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  final String image;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavButton({
    required this.image,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 61,
        height: 48,
        constraints: const BoxConstraints(minWidth: 45, maxWidth: 61),
        decoration: BoxDecoration(
          gradient: isSelected
              ? const LinearGradient(
                  colors: [Color(0xFF86F14D), Color(0xFFE6FF48)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: isSelected ? null : const Color(0xFF3A3F44),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Image.asset(image, width: 24, height: 24),
      ),
    );
  }
}
