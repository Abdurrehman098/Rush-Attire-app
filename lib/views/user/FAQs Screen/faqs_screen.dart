
import 'package:flutter/material.dart';
import 'package:rush_attire_ecomerce/core/constants/app_colors.dart';
import 'package:rush_attire_ecomerce/core/constants/text_style.dart';

class FAQsScreen extends StatelessWidget {
  const FAQsScreen({super.key});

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
                  'FAQs',
                  style: style24.copyWith(
                    color: primary1Color,
                    fontSize: 24,
                  ),
                ),
              ],
            ),

            SizedBox(height: 20),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'What currency are the prices do I see in the site?',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: blackColor,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'All prices are in USD.',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: blackColor,
                        height: 1.4,
                      ),
                    ),

                    SizedBox(height: 18),

                    Text(
                      'I just placed an order, when will it ship?',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: blackColor,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text.rich(
                      TextSpan(
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: blackColor,
                          height: 1.4,
                        ),
                        children: [
                          TextSpan(
                            text:
                            'We try our best to ship items as fast as we can. Please allow 4–7 days production time for your order to ship out, average shipping times are 15–21 days. Tracking numbers will be updated 3–5 days after your order has been SHIPPED. If you don\'t have a tracking number after 7 business please email us at ',
                          style: TextStyle(fontSize: 12 , fontWeight: FontWeight.w400 , color: Colors.black)),
                          TextSpan(
                            text: 'info@rushattire.com',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 18),

                    Text(
                      'I am not in love with my order, can it be returned? What if there is an issue?',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: blackColor,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text.rich(
                      TextSpan(
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w400,
                          color: blackColor,
                          height: 1.4,
                        ),
                        children: [
                          TextSpan(
                            text:
                            'We offer a 100 % money back guarantee, if the product is defective or damaged. We give you 30 days to send it back to us for a full refund. You must ship it back at your own expense, once we have received the product we will refund the full amount of your original purchase. Please Include all a name and order number on the returned parcels.\n\n',
                          style: TextStyle(color: Colors.black , fontSize: 12, fontWeight: FontWeight.w400)),
                          TextSpan(
                            text: 'Please note: ',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                              fontSize: 12
                            ),
                          ),
                          TextSpan(
                            text:
                            'If your package is on the way, you must wait for it to arrive and return it before receiving a refund.',
                          style: TextStyle(fontSize: 12 , fontWeight: FontWeight.w400 , color: Colors.black)),
                        ],
                      ),
                    ),

                    SizedBox(height: 18),

                    Text(
                      'Can I cancel my order?',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: blackColor,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'You are able to cancel your order with no penalty! You must cancel your order before it ships. If the item is already sent please use our easy return system to get a full refund.',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: blackColor,
                        height: 1.4,
                      ),
                    ),

                    SizedBox(height: 18),

                    Text(
                      'I have entered an incorrect address what do I do now?',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: blackColor,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text.rich(
                      TextSpan(
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: blackColor,
                          height: 1.4,
                        ),
                        children: [
                          TextSpan(
                            text:
                            'If you have miss spelled or auto filled in a incorrect address, simply reply to your order confirmation email. Once you double check if the address given is wrong kindly notify us via email at ',
                          ),
                          TextSpan(
                            text: 'info@rushattire.com',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                          ),
                          TextSpan(
                            text:
                            '. If the given address is wrong we can change the address to the correct one within 24 hours. No refund will be given after the 24 hours of incorrect submission.',
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 18),

                    Text(
                      'How long does shipping take?',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: blackColor,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Shipping times vary as we do ship worldwide from different fulfillment centers based on your location. The average shipping time is 15–25 business days.',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: blackColor,
                        height: 1.4,
                      ),
                    ),

                    SizedBox(height: 18),

                    Text(
                      'I have a question that wasn\'t answered, can you please help?',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: blackColor,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text.rich(
                      TextSpan(
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: blackColor,
                          height: 1.4,
                        ),
                        children: [
                          TextSpan(
                            text:
                            'Absolutely! Please send us an email to ',
                          ),
                          TextSpan(
                            text: 'info@rushattire.com',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                              fontSize: 12,
                            ),
                          ),
                          TextSpan(
                            text:
                            ' and we will be happy to assist you in any way we can.\n\nWe do receive a large number of emails, If you wish to get a prompt response please attach your order number and address the problem clearly, thanks.',
                          style: TextStyle(color: Colors.black , fontSize: 12, fontWeight: FontWeight.w400)),
                        ],
                      ),
                    ),

                    SizedBox(height: 20),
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
