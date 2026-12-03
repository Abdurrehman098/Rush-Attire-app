
import 'package:flutter/material.dart';

import '../../../../data/model/order_model.dart';
import '../../../../core/constants/app_colors.dart';
import 'app_image.dart';

class OrderCard extends StatelessWidget {
  final OrderProduct product;
  final String status;
  final VoidCallback? onCancel;
  final VoidCallback? onTrack;
  final VoidCallback? onReview;

  const OrderCard({
    super.key,
    required this.product,
    required this.status,
    this.onCancel,
    this.onTrack,
    this.onReview,
  });

  Widget _smallButton({
    required String title,
    required VoidCallback onTap,
    bool filled = false,
  }) {
    return SizedBox(
      height: 24,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: filled
              ? primaryColor
              : const Color(0xFFEFEDEC),
          foregroundColor:
          filled ? Colors.white : Colors.black87,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        child: Text(
          title,
          style: const TextStyle(fontSize: 9),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image
          ClipRRect(
            borderRadius: BorderRadius.circular(17),
            child: SizedBox(
              width: 114,
              height: 97,
              child: AppImage(
                imageUrl: product.imageUrl,
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(width: 9),

          // Product Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10,
                    height: 1.3,
                    color: Colors.black,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  '${product.color}   -   ${product.size}',
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  '\$${product.price.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                const SizedBox(height: 8),

                if (status == 'Pending')
                  Row(
                    children: [
                      _smallButton(
                        title: 'Cancel',
                        onTap: onCancel ?? () {},
                      ),
                      const SizedBox(width: 7),
                      _smallButton(
                        title: 'Track',
                        filled: true,
                        onTap: onTrack ?? () {},
                      ),
                    ],
                  ),

                if (status == 'Delivered')
                  _smallButton(
                    title: 'Add review',
                    filled: true,
                    onTap: onReview ?? () {},
                  ),

                if (status == 'Cancel')
                  const Text(
                    'Order Cancelled',
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 10,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
