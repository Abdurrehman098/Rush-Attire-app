import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rush_attire_ecomerce/core/constants/app_colors.dart';
import 'package:rush_attire_ecomerce/core/constants/text_style.dart';
import '../../../providers/auth_provider.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                  "Setting",
                  style: style24.copyWith(color: primary1Color),
                ),
              ],
            ),
            SizedBox(height: 20),
            Text(
              "Logout Everywhere",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: blackColor,
              ),
            ),
            SizedBox(height: 5),
            Text(
              "If you've lost a device or have security concerns, log \n out everywhere to ensure the security of your \n account.",
              style: TextStyle(
                color: blackColor,
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: 110),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(32),
                ),
                minimumSize: Size(double.infinity, 56),
                maximumSize: Size(double.infinity, 56),
                backgroundColor: primary1Color,
              ),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (dialogContext) {
                    return AlertDialog(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      title: Text("Logout"),
                      content: Text(
                        "Are you sure you want to logout?",
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(dialogContext);
                          },
                          child: Text(
                            "Cancel",
                            style: TextStyle(color: primary1Color),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(dialogContext);
                            context.read<MyAuthProvider>().logout();
                          },
                          child: Text(
                            "Logout",
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
              child: Text(
                "Logout",
                style: TextStyle(
                  color: whiteColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            SizedBox(height: 10),
            Center(
              child: Text(
                "You will be logout on this device as well",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: Colors.black,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
