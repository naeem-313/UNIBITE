import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../layout/unibite_layout.dart';

class UnibiteBackButton extends StatelessWidget {
  const UnibiteBackButton({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    return GestureDetector(
      onTap: onTap ?? () => context.go('/home'),
      child: Container(
        width: scale(45),
        height: scale(45),
        decoration: const BoxDecoration(
          color: Colors.black,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Icon(Icons.arrow_back, color: unibiteOrange, size: scale(22)),
        ),
      ),
    );
  }
}
