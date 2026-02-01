import 'package:flutter/material.dart';

class ToppingProduct extends StatelessWidget {
  final String image;
  final String topping;
  final VoidCallback onTap;
  final Color color;
  ToppingProduct({
    super.key,
    required this.color,
    required this.image,
    required this.topping,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: onTap,

        child: Container(
          width: 90,
          height: 99,
          color: color,

          child: Column(
            children: [
              // الصورة فوق
              Expanded(
                flex: 3,
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                  child: Image.network(image, height: 50, width: 50),
                ),
              ),

              // الجزء السفلي الغامق
              Expanded(
                flex: 2,
                child: Container(
                  decoration: const BoxDecoration(
                    color: Color(0xFF3C2F2F), // البني الغامق زي الصورة
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(16),
                      bottomRight: Radius.circular(16),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          topping,
                          //    textScaler: TextScaler.linear(1.1),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
