
import 'package:flutter/material.dart';
import 'package:rush_attire_ecomerce/core/constants/app_colors.dart';
import 'package:rush_attire_ecomerce/core/constants/text_style.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteColor,
      body: Padding(
        padding: const EdgeInsets.fromLTRB(24, 50, 24, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: primary1Color.withValues(alpha: 0.15),
                    ),
                    child: Icon(
                      Icons.arrow_back_ios_new,
                      color: primary1Color,
                      size: 18,
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Text(
                  'About Us',
                  style: style24.copyWith(
                    color: primary1Color,
                    fontSize: 24,
                  ),
                ),
              ],
            ),

            SizedBox(height: 18),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text.rich(
                      TextSpan(
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: blackColor,
                          height: 1.4,
                        ),
                        children: [
                          TextSpan(text: 'At '),
                          TextSpan(
                            text: 'RUSH ATTIRE',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                              color: Colors.black,
                            ),
                          ),
                          TextSpan(
                            text:
                            ' we provide you with an excellent shopping experience as our client’s satisfaction matters a lot. We have the perfect combination of best product that are tailored to meet your neediest through our standard shopping practice. Even if you are not sure of what you want, our e-shop has got several ways to help you identify your needs. Everything about ',
                          style: TextStyle(fontSize: 14 , fontWeight: FontWeight.w400)),
                          TextSpan(
                            text: 'RUSH ATTIRE',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                              fontSize: 14,
                            ),
                          ),
                          TextSpan(
                            text:
                            ' revolves around our commitment to help you look your best and inspire confidence in you.',
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 12),

                    Text(
                      'We have been operating for over One Year and we have managed to build up a reputable establishment online. We have a great team and aim to grow our business more and more, offering our customers the best product available.',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: blackColor,
                        height: 1.4,
                      ),
                    ),

                    SizedBox(height: 12),

                    Text.rich(
                      TextSpan(
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: blackColor,
                          height: 1.4,
                        ),
                        children: [
                          TextSpan(
                            text:
                            'If you have any questions about our products, or if would like to check the availability of an item, please use the “',
                          ),
                          TextSpan(
                            text: 'Contact Us',
                            style: TextStyle(
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          TextSpan(
                            text: '” page to get in touch.',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
