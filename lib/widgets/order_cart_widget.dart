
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

  // Custom Button
  Widget _smallButton({
    required String title,
    required VoidCallback onTap,
    required double width,
    bool filled = false,
  }) {
    return SizedBox(
      width: width,
      height: 31,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: filled
              ? primaryColor
              : const Color(0xFFEFEDEC),
          foregroundColor:
          filled ? Colors.white : Colors.black87,
          elevation: 0,
          padding: EdgeInsets.zero,
          minimumSize: Size(width, 31),
          maximumSize: Size(width, 31),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(34),
          ),
        ),
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 9,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentStatus = status.toLowerCase().trim();

    final isPending = currentStatus == 'pending';

    final isDelivered = currentStatus == 'delivered';

    final isCancelled =
        currentStatus == 'cancel' ||
            currentStatus == 'cancelled';

    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: SizedBox(
              width: 156,
              height: 132,
              child: AppImage(
                imageUrl: product.imageUrl,
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(width: 9),

          // Product Details
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Product Name
                  Text(
                    product.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.left,
                    style: const TextStyle(
                      fontSize: 12,
                      height: 1.3,
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                    ),
                  ),

                  const SizedBox(height: 6),

                  // Color and Size
                  Text(
                    '${product.color}   -   ${product.size}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),

                  const SizedBox(height: 6),

                  // Price
                  Text(
                    '\$${product.price.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),

                  const SizedBox(height: 9),

                  // Pending Buttons
                  if (isPending)
                    Wrap(
                      spacing: 7,
                      runSpacing: 5,
                      children: [
                        _smallButton(
                          title: 'Cancel',
                          width: 74,
                          onTap: onCancel ?? () {},
                        ),
                        _smallButton(
                          title: 'Track',
                          width: 74,
                          filled: true,
                          onTap: onTrack ?? () {},
                        ),
                      ],
                    ),

                  // Delivered Review Button
                  if (isDelivered)
                    _smallButton(
                      title: 'Add review',
                      width: 102,
                      filled: true,
                      onTap: onReview ?? () {},
                    ),

                  // Cancelled Review Button
                  if (isCancelled)
                    _smallButton(
                      title: 'Add review',
                      width: 102,
                      filled: true,
                      onTap: onReview ?? () {},
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
