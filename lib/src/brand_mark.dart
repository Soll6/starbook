import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'theme.dart';

class StarbookMark extends StatelessWidget {
  const StarbookMark({super.key, this.size = 18, this.boxed = false});

  final double size;
  final bool boxed;

  @override
  Widget build(BuildContext context) {
    final mark = SvgPicture.asset(
      'assets/images/starbook_mark.svg',
      width: size,
      height: size,
      semanticsLabel: 'StarBook',
    );

    if (!boxed) return mark;

    return Container(
      width: 32,
      height: 32,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: StarbookColors.background,
        border: Border.all(color: StarbookColors.line),
        borderRadius: BorderRadius.circular(6),
      ),
      child: mark,
    );
  }
}

class StarbookHeroMark extends StatelessWidget {
  const StarbookHeroMark({
    super.key,
    this.size = 80,
    this.iconSize = 46,
  });

  final double size;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: StarbookColors.noirScene,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: StarbookColors.pink, width: 2),
        boxShadow: [
          BoxShadow(
            color: StarbookColors.pink.withValues(alpha: 0.22),
            blurRadius: 18,
            spreadRadius: 3,
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.5),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: SvgPicture.asset(
        'assets/images/starbook_mark.svg',
        width: iconSize,
        height: iconSize,
        semanticsLabel: 'StarBook',
      ),
    );
  }
}