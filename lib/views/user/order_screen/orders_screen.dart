import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../../../providers/order_provider.dart';
import '../../../../data/model/order_model.dart';
import '../../../core/constants/app_colors.dart';
import '../../../widgets/order_cart_widget.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  double _tabTextWidth(String title, bool isSelected) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: title,
        style: TextStyle(
          fontSize: isSelected ? 16 : 14,
          fontWeight:
          isSelected ? FontWeight.w700 : FontWeight.w400,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    return textPainter.width;
  }
  Widget _buildTab({
    required String title,
    required int index,
    required OrderProvider provider,
  }) {
    final isSelected = provider.selectedTab == index;

    return GestureDetector(
      onTap: () {
        provider.changeTab(index);
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: Colors.white,
              fontSize: isSelected ? 16 : 14,
              fontWeight:
              isSelected ? FontWeight.w700 : FontWeight.w400,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            width: _tabTextWidth(title, isSelected),
            height: 2,
            decoration: BoxDecoration(
              color: isSelected
                  ? Colors.white
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(5),
            ),
          ),
        ],
      ),
    );
  }
  Future<void> _showCancelDialog(
      BuildContext context,
      OrderProvider provider,
      OrderModel order,
      int productIndex,
      ) async {
    final confirm = await showDialog<bool>(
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
                Navigator.pop(dialogContext, false);
              },
              child: const Text('No'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text('Yes, Cancel'),
            ),
          ],
        );
      },
    );

    if (confirm == true) {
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
    }
  }

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return Consumer<OrderProvider>(
      builder: (context, provider, child) {
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: const SystemUiOverlayStyle(
            statusBarColor: headerColor,
            statusBarIconBrightness: Brightness.light,
          ),
          child: Scaffold(
            backgroundColor: Colors.white,
            body: SafeArea(
              top: false,
              bottom: true,
              child: Column(
                children: [
                  // Header
                  Container(
                    width: double.infinity,
                    height: topPadding + 110,
                    padding: EdgeInsets.fromLTRB(
                      24,
                      topPadding + 20,
                      24,
                      0,
                    ),
                    decoration: const BoxDecoration(
                      color: headerColor,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(22),
                        bottomRight: Radius.circular(22),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Orders',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        const Spacer(),

                        // Tabs with space between
                        Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          children: [
                            _buildTab(
                              title: 'Pending',
                              index: 0,
                              provider: provider,
                            ),
                            _buildTab(
                              title: 'Delivered',
                              index: 1,
                              provider: provider,
                            ),
                            _buildTab(
                              title: 'Cancel',
                              index: 2,
                              provider: provider,
                            ),
                          ],
                        ),

                        const SizedBox(height: 9),
                      ],
                    ),
                  ),

                  // Orders List
                  Expanded(
                    child: _buildOrdersList(context, provider),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // Orders List
  Widget _buildOrdersList(
      BuildContext context,
      OrderProvider provider,
      ) {
    if (provider.isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (provider.error != null) {
      return Center(
        child: Text(provider.error!),
      );
    }

    final orders = provider.currentOrders;

    if (orders.isEmpty) {
      return const Center(
        child: Text('No orders found'),
      );
    }

    final List<Widget> orderCards = [];

    for (final order in orders) {
      for (int i = 0; i < order.products.length; i++) {
        final product = order.products[i];

        if (product.status != provider.selectedStatus) {
          continue;
        }

        orderCards.add(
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

    if (orderCards.isEmpty) {
      return const Center(
        child: Text('No orders found'),
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(17, 18, 17, 20),
      children: orderCards,
    );
  }
}
