import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_colors.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_font_sizes.dart';
import 'package:iconsax/iconsax.dart';

import '../../../core/constants/app_spacings.dart';
import '../../pages/cart/cart_page.dart';

class CartButton extends StatelessWidget {
  final Color? iconColor;
  final Color? backgroundColor;
  final double? radius;
  final int itemCount;
  const CartButton({
    super.key,
    this.iconColor,
    required this.itemCount,
    this.backgroundColor,
    this.radius,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => CartPage()),
            );
          },
          icon: Icon(Iconsax.bag_2),
          // color: Theme.of(context).colorScheme.primary,
          color: iconColor ?? Theme.of(context).colorScheme.primary,
          style: IconButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radius ?? 12),
            ),
            backgroundColor:
                backgroundColor ??
                Theme.of(
                  context,
                ).colorScheme.primary.withAlpha((0.2 * 255).toInt()),
          ),
        ),
        itemCount > 0
            ? Positioned(
                right: 0,
                top: 0,
                child: Container(
                  padding: EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.purpleAccent,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    itemCount.toString(),
                    style: TextStyle(color: AppColors.white, fontSize: 8),
                  ),
                ),
              )
            : SizedBox(),
      ],
    );
  }
}
