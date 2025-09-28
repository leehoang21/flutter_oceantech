import 'package:flutter/material.dart';

class ProductDetailButtonWidget extends StatelessWidget {
  const ProductDetailButtonWidget(
      {super.key,
      required this.color,
      required this.title,
      required this.icon,
      this.onPressed,
      this.width,
      required this.height});
  final Color color;
  final String title;
  final Widget icon;
  final Function()? onPressed;
  final double? width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return RawMaterialButton(
        onPressed: onPressed,
        child: SizedBox(
          height: height,
          width: width,
          child: Container(
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                icon,
                const SizedBox(width: 5),
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ));
  }
}
