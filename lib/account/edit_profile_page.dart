import 'dart:io';
import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../common/color_extension.dart';

class EditProfilePage extends StatefulWidget {
  final Map data;
  const EditProfilePage({super.key, required this.data});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final user = FirebaseAuth.instance.currentUser;
  final nameCtrl = TextEditingController();
  final addressCtrl = TextEditingController();

  String? base64Image;

  @override
  void initState() {
    super.initState();
    nameCtrl.text = widget.data["name"] ?? "";
    addressCtrl.text = widget.data["address"] ?? "";
    base64Image = widget.data["image"];
  }

  Future pickImage() async {
    final img = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (img != null) {
      final bytes = await img.readAsBytes();
      base64Image = base64Encode(bytes);
      setState(() {}); // show image preview immediately
    }
  }

  Future saveProfile() async {
    try {
      await FirebaseFirestore.instance
          .collection("users")
          .doc(user!.uid)
          .update({
        "name": nameCtrl.text.trim(),
        "address": addressCtrl.text.trim(),
        "image": base64Image,
      });

      Navigator.pop(context); // go back to AccountView
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  ImageProvider getProfileImage() {
    if (base64Image != null && base64Image!.isNotEmpty) {
      try {
        return MemoryImage(base64Decode(base64Image!));
      } catch (_) {
        return const AssetImage("assets/Images/u1.png");
      }
    } else {
      return const AssetImage("assets/Images/u1.png");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Profile"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            GestureDetector(
              onTap: pickImage,
              child: CircleAvatar(
                radius: 60,
                backgroundColor: Colors.grey.shade200,
                backgroundImage: getProfileImage(),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(
                labelText: "Full Name",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: addressCtrl,
              decoration: const InputDecoration(
                labelText: "Shipping Address",
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
            ),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: TColor.primary,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: saveProfile,
                child: const Text("Save Changes"),
              ),
            )
          ],
        ),
      ),
    );
  }
}
