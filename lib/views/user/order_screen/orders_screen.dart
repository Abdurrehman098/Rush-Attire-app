
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../../providers/order_provider.dart';
import '../../../../data/model/order_model.dart';
import '../../../core/constants/app_colors.dart';
import '../../../widgets/order_cart_widget.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  static const Color headerColor = Color(0xFF938071);

  // Tab widget
  Widget _tab(
      String title,
      int index,
      OrderProvider provider,
      ) {
    final isSelected = provider.selectedTab == index;

    return Expanded(
      child: GestureDetector(
        onTap: () => provider.changeTab(index),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: isSelected
                    ? FontWeight.w700
                    : FontWeight.w400,
              ),
            ),
            const SizedBox(height: 6),
            Container(
              height: 2,
              width: isSelected ? 55 : 0,
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }

  // Top header
  Widget _header(
      BuildContext context,
      OrderProvider provider,
      ) {
    final topPadding = MediaQuery.of(context).padding.top;

    return Container(
      height: 122,
      padding: EdgeInsets.fromLTRB(
        18,
        topPadding + 20,
        18,
        0,
      ),
      decoration: const BoxDecoration(
        color: headerColor,
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(22),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Orders',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const Spacer(),
          Row(
            children: [
              _tab('Pending', 0, provider),
              _tab('Delivered', 1, provider),
              _tab('Cancel', 2, provider),
            ],
          ),
          const SizedBox(height: 9),
        ],
      ),
    );
  }

  // Orders list
  Widget _ordersList(
      BuildContext context,
      OrderProvider provider,
      ) {
    if (provider.isLoading) {
      return const Center(
        child: CircularProgressIndicator(
          color: primaryColor,
        ),
      );
    }

    if (provider.error != null) {
      return Center(
        child: Text(
          provider.error!,
          style: const TextStyle(fontSize: 12),
        ),
      );
    }

    final orders = provider.currentOrders;

    if (orders.isEmpty) {
      return const Center(
        child: Text(
          'No orders found',
          style: TextStyle(
            fontSize: 13,
            color: Colors.grey,
          ),
        ),
      );
    }

    final List<Widget> cards = [];

    for (final order in orders) {
      for (int i = 0; i < order.products.length; i++) {
        final product = order.products[i];

        // Show only products of selected tab
        if (product.status != provider.selectedStatus) {
          continue;
        }

        cards.add(
          OrderCard(
            product: product,
            status: product.status,

            onCancel: () {
              _showCancelDialog(
                context,
                provider,
                order,
                i,
              );
            },

            onTrack: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Order tracking is not available yet.',
                  ),
                ),
              );
            },

            onReview: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Review feature will be added soon.',
                  ),
                ),
              );
            },
          ),
        );
      }
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(17, 18, 17, 20),
      children: cards,
    );
  }

  // Cancel confirmation dialog
  void _showCancelDialog(
      BuildContext context,
      OrderProvider provider,
      OrderModel order,
      int productIndex,
      ) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Cancel Product'),
          content: const Text(
            'Are you sure you want to cancel this product?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('No'),
            ),
            TextButton(
              onPressed: () async {
                Navigator.pop(dialogContext);

                final success = await provider.cancelProduct(
                  orderId: order.id,
                  productIndex: productIndex,
                );

                if (!context.mounted) return;

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      success
                          ? 'Product cancelled successfully'
                          : 'Unable to cancel product',
                    ),
                  ),
                );
              },
              child: const Text(
                'Yes, Cancel',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<OrderProvider>(
      builder: (context, provider, child) {
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: const SystemUiOverlayStyle(
            statusBarColor: headerColor,
            statusBarIconBrightness: Brightness.light,
            statusBarBrightness: Brightness.dark,
          ),
          child: Scaffold(
            backgroundColor: Colors.white,
            body: SafeArea(
              top: false,
              bottom: false,
              child: Column(
                children: [
                  _header(context, provider),
                  Expanded(
                    child: _ordersList(context, provider),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
