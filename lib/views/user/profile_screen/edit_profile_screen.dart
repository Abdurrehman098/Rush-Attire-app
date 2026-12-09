import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../providers/profile_provider.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();

  final List<TextEditingController> addressControllers = [];

  String? photoBase64;
  bool initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!initialized) {
      final profile = context.read<ProfileProvider>().profile;

      if (profile != null) {
        nameController.text = profile.name;
        emailController.text = profile.email;
        photoBase64 = profile.photoBase64;

        for (final address in profile.addresses) {
          addressControllers.add(TextEditingController(text: address));
        }
      }

      if (addressControllers.isEmpty) {
        addressControllers.add(TextEditingController());
      }

      initialized = true;
    }
  }

  void addAddress() {
    setState(() {
      addressControllers.add(TextEditingController());
    });
  }

  Future<void> selectImage() async {
    try {
      final image = await context.read<ProfileProvider>().pickImage();

      if (image != null && mounted) {
        setState(() {
          photoBase64 = image;
        });
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  Future<void> saveProfile() async {
    if (!formKey.currentState!.validate()) return;

    final addresses = addressControllers
        .map((controller) => controller.text.trim())
        .where((address) => address.isNotEmpty)
        .toList();

    final success = await context.read<ProfileProvider>().updateProfile(
      name: nameController.text.trim(),
      addresses: addresses,
      photoBase64: photoBase64,
    );

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile updated successfully.'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context);
    } else {
      final error = context.read<ProfileProvider>().error;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(error ?? 'Profile update failed.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();

    for (final controller in addressControllers) {
      controller.dispose();
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ProfileProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading && provider.profile == null) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 25),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Profile',
                      style: TextStyle(
                        color: primaryColor,
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    const SizedBox(height: 32),

                    Center(
                      child: Stack(
                        children: [
                          Container(
                            height: 136,
                            width: 136,
                            padding: const EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: primaryColor, width: 2),
                            ),
                            child: CircleAvatar(
                              backgroundColor: fieldColor,
                              backgroundImage:
                                  photoBase64 != null && photoBase64!.isNotEmpty
                                  ? MemoryImage(base64Decode(photoBase64!))
                                  : null,
                              child: photoBase64 == null || photoBase64!.isEmpty
                                  ? const Icon(
                                      Icons.person,
                                      size: 55,
                                      color: primaryColor,
                                    )
                                  : null,
                            ),
                          ),

                          Positioned(
                            right: 0,
                            bottom: 85,
                            child: GestureDetector(
                              onTap: selectImage,
                              child: Container(
                                width: 32,
                                height: 32,
                                decoration: const BoxDecoration(
                                  color: primaryColor,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.camera_alt,
                                  color: Colors.white,
                                  size: 15,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),

                    SizedBox(
                      height: 56,
                      child: TextFormField(
                        controller: nameController,
                        style: const TextStyle(
                          fontSize: 14,
                          color: primary1Color,
                        ),
                        decoration: _decoration('Name'),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter your name';
                          }
                          return null;
                        },
                      ),
                    ),

                    const SizedBox(height: 10),

                    SizedBox(
                      height: 56,
                      child: TextFormField(
                        controller: emailController,
                        readOnly: true,
                        style: const TextStyle(
                          fontSize: 14,
                          color: primary1Color,
                        ),
                        decoration: _decoration('Email'),
                      ),
                    ),

                    const SizedBox(height: 22),

                    const Text(
                      'Address',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),

                    const SizedBox(height: 8),

                    ...List.generate(addressControllers.length, (index) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: SizedBox(
                          height: 56,
                          child: TextFormField(
                            controller: addressControllers[index],
                            style: const TextStyle(
                              fontSize: 14,
                              color: primary1Color,
                            ),
                            decoration: _decoration('Add Address'),
                          ),
                        ),
                      );
                    }),

                    SizedBox(
                      width: 123,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: addAddress,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: fieldColor,
                          foregroundColor: primary1Color,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                        ),
                        child: const Text('+ Add'),
                      ),
                    ),

                    const SizedBox(height: 32),

                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: provider.isSaving ? null : saveProfile,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          disabledBackgroundColor: primaryColor,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: provider.isSaving
                            ? const SizedBox(
                                height: 22,
                                width: 22,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text(
                                'Update',
                                style: TextStyle(fontSize: 14),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  InputDecoration _decoration(String hint) {
    return InputDecoration(
      filled: true,
      fillColor: primary1Color.withValues(alpha: 0.15),
      hintText: hint,
      hintStyle: const TextStyle(fontSize: 14, color: primary1Color),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: primaryColor),
      ),
    );
  }
}
