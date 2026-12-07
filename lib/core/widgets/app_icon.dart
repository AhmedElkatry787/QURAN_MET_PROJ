import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppIcon extends StatelessWidget {
  const AppIcon(this.name, {super.key, this.size, this.color});

  final String name;
  final double? size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/icons/$name.svg',
      width: size,
      height: size,
      colorFilter: color == null
          ? null
          : ColorFilter.mode(color!, BlendMode.srcIn),
    );
  }
}

abstract final class AppIcons {
  static const logo = 'logo';
  static const settings = 'ic_settings';
  static const bookmark = 'ic_bookmark';
  static const chevLeft = 'ic_chev_left';
  static const book = 'ic_book';
  static const hands = 'ic_hands';
  static const beads = 'ic_beads';
  static const search = 'ic_search';
  static const navHome = 'nav_home';
  static const navBook = 'nav_book';
  static const navHands = 'nav_hands';
  static const navBeads = 'nav_beads';
}
