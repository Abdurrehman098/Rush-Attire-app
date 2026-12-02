
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/home_provider.dart';
import '../core/constants/app_colors.dart';

class FilterBottomSheet extends StatelessWidget {
  const FilterBottomSheet({super.key});

  static const Color lightColor = Color(0xFFF0EEEC);
  static const Color textColor = Color(0xFF222222);

  // FILTER OPTIONS
  static const List<String> colors = [
    'Brown',
    'Black',
    'White',
    'Blue',
    'Yellow',
    'Purple',
    'Grey',
  ];

  static const List<String> sizes = [
    'XS',
    'S',
    'M',
    'L',
    'XL',
    'XXL',
  ];

  static const List<String> categories = [
    'All',
    "Men's",
    "Women's",
    "Kid's Boy",
    "Kid's Girl",
    'Summer',
    'Winter',
  ];

  // CATEGORY WIDTHS
  static const List<double> categoryWidths = [
    48, 57, 75, 74, 72, 70, 60,
  ];

  // SHOW FILTER SHEET
  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black54,
      enableDrag: true,
      builder: (_) => const FilterBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HomeProvider>();

    return FractionallySizedBox(
      heightFactor: 0.78,

      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(28),
          ),
        ),

        child: Column(
          children: [

            const SizedBox(height: 12),

            // TOP HANDLE
            Container(
              height: 4,
              width: 85,
              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: BorderRadius.circular(10),
              ),
            ),

            // FILTER CONTENT
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),

                padding: const EdgeInsets.fromLTRB(
                  18, 17, 18, 8,
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // FILTER TITLE
                    const Text(
                      'Filter',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: textColor,
                      ),
                    ),

                    const SizedBox(height: 9),

                    Divider(
                      color: primaryColor.withValues(alpha: 0.65),
                      thickness: 0.8,
                      height: 1,
                    ),

                    const SizedBox(height: 17),


                    // PRICE RANGE

                    _title('Price Range'),

                    const SizedBox(height: 10),

                    const Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '\$0',
                          style: TextStyle(
                            fontSize: 8,
                            color: textColor,
                          ),
                        ),
                        Text(
                          '\$200',
                          style: TextStyle(
                            fontSize: 8,
                            color: textColor,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 2),

                    SizedBox(
                      height: 28,

                      child: SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          trackHeight: 3,
                          activeTrackColor: Colors.black,
                          inactiveTrackColor:
                          const Color(0xFF929292),

                          rangeThumbShape:
                          const _OutlinedThumbShape(),

                          overlayShape:
                          SliderComponentShape.noOverlay,

                          showValueIndicator:
                          ShowValueIndicator.never,
                        ),

                        child: RangeSlider(
                          values: provider.selectedPriceRange,
                          min: 0,
                          max: 200,
                          divisions: 200,
                          onChanged: provider.updatePriceRange,
                        ),
                      ),
                    ),

                    const SizedBox(height: 13),


                    // COLOR


                    _title('Color'),

                    const SizedBox(height: 12),

                    _buildGrid(
                      items: colors,
                      columns: 4,
                      spacing: 7,
                      runSpacing: 8,
                      selectedItems: provider.selectedColors,
                      onTap: provider.toggleFilterColor,
                    ),

                    const SizedBox(height: 20),


                    // SIZE


                    _title('Size'),

                    const SizedBox(height: 12),

                    _buildGrid(
                      items: sizes,
                      columns: 6,
                      spacing: 9,
                      runSpacing: 9,
                      selectedItems: provider.selectedSizes,
                      onTap: provider.toggleFilterSize,
                    ),

                    const SizedBox(height: 20),


                    // CATEGORY


                    _title('Category'),

                    const SizedBox(height: 12),

                    Wrap(
                      spacing: 9,
                      runSpacing: 9,

                      children: List.generate(
                        categories.length,
                            (index) {
                          final category = categories[index];

                          return SizedBox(
                            width: categoryWidths[index],

                            child: _chip(
                              label: category,

                              selected:
                              provider.selectedFilterCategory ==
                                  category,

                              onTap: () {
                                provider.updateFilterCategory(
                                  category,
                                );
                              },
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),


            // BOTTOM BUTTONS


            Container(
              padding: EdgeInsets.fromLTRB(
                18,
                9,
                18,
                15 + MediaQuery.paddingOf(context).bottom,
              ),

              color: Colors.white,

              child: Row(
                children: [

                  // DISCARD
                  Expanded(
                    child: _button(
                      text: 'Discard',
                      color: lightColor,
                      foregroundColor: textColor,
                      onTap: () {
                        provider.resetFilters();
                      },
                    ),
                  ),

                  const SizedBox(width: 12),

                  // APPLY
                  Expanded(
                    child: _button(
                      text: 'Apply',
                      color: primaryColor,
                      foregroundColor: Colors.white,
                      onTap: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // SECTION TITLE
  static Widget _title(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: textColor,
      ),
    );
  }

  // COLOR AND SIZE GRID
  static Widget _buildGrid({
    required List<String> items,
    required int columns,
    required double spacing,
    required double runSpacing,
    required Set<String> selectedItems,
    required Function(String) onTap,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width =
            (constraints.maxWidth -
                spacing * (columns - 1)) /
                columns;

        return Wrap(
          spacing: spacing,
          runSpacing: runSpacing,

          children: items.map((item) {
            return SizedBox(
              width: width,

              child: _chip(
                label: item,
                selected: selectedItems.contains(item),
                onTap: () => onTap(item),
              ),
            );
          }).toList(),
        );
      },
    );
  }

  // REUSABLE CHIP
  static Widget _chip({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        height: 29,
        alignment: Alignment.center,

        decoration: BoxDecoration(
          color: selected ? primaryColor : lightColor,
          borderRadius: BorderRadius.circular(9),
        ),

        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,

          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w500,
            color: selected ? Colors.white : textColor,
          ),
        ),
      ),
    );
  }

  // REUSABLE BUTTON
  static Widget _button({
    required String text,
    required Color color,
    required Color foregroundColor,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      height: 38,

      child: ElevatedButton(
        onPressed: onTap,

        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: foregroundColor,
          elevation: 0,
          padding: EdgeInsets.zero,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),

        child: Text(
          text,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}


// CUSTOM RANGE SLIDER THUMB


class _OutlinedThumbShape extends RangeSliderThumbShape {
  const _OutlinedThumbShape();

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) {
    return const Size(14, 14);
  }

  @override
  void paint(
      PaintingContext context,
      Offset center, {
        required Animation<double> activationAnimation,
        required Animation<double> enableAnimation,
        bool isDiscrete = false,
        bool isEnabled = true,
        bool isOnTop = false,
        bool isPressed = false,
        required SliderThemeData sliderTheme,
        TextDirection textDirection = TextDirection.ltr,
        Thumb thumb = Thumb.start,
      }) {
    final canvas = context.canvas;

    final fillPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final borderPaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    canvas.drawCircle(center, 5.5, fillPaint);
    canvas.drawCircle(center, 5.5, borderPaint);
  }
}
