import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  String selectedRole = 'User';
  final List<String> roles = ['User', 'Admin', 'Manager'];

  Future<void> registerUser() async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields.")),
      );
      return;
    }

    try {
      UserCredential usersCred = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      await FirebaseFirestore.instance
          .collection('users')
          .doc(usersCred.user!.uid)
          .set({
        'email': emailController.text.trim(),
        'role': selectedRole.toLowerCase(),
        'createdAt': FieldValue.serverTimestamp(),
      });

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(content: Text("User Registered Successfully!")),
        );

      await Future.delayed(const Duration(seconds: 2));
      Navigator.pushReplacementNamed(context, '/loginuser');
    } on FirebaseAuthException catch (e) {
      String message;
      if (e.code == 'email-already-in-use') {
        message = 'This email is already registered.';
      } else if (e.code == 'weak-password') {
        message = 'Password must be at least 6 characters.';
      } else if (e.code == 'invalid-email') {
        message = 'Invalid email format.';
      } else {
        message = 'Registration failed. Please try again.';
      }

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    const greenColor = Color(0xff5ABD8C);
    const whiteColor = Colors.white;

    // final textStyle = GoogleFonts.poppins(
    //   color: const Color(0xff212121),
    //   fontWeight: FontWeight.w500,
    // );

    return Scaffold(
      backgroundColor: whiteColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔹 Title
              Text(
                "Sign Up",
                // style: GoogleFonts.poppins(
                //   fontSize: 30,
                //   fontWeight: FontWeight.bold,
                //   color: const Color(0xff212121),
                // ),
              ),
              const SizedBox(height: 40),

              // 🔹 Full Name Field
              TextField(
                // style: textStyle,
                decoration: InputDecoration(
                  hintText: "Enter Full Name",
                  // hintStyle:
                  //     GoogleFonts.poppins(color: Colors.black54, fontSize: 15),
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                ),
              ),
              const SizedBox(height: 20),

              // 🔹 Email Field
              TextField(
                controller: emailController,
                // style: textStyle,
                decoration: InputDecoration(
                  hintText: "Email",
                  // hintStyle:
                  //     GoogleFonts.poppins(color: Colors.black54, fontSize: 15),
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                ),
              ),
              const SizedBox(height: 20),

              // 🔹 Password Field
              TextField(
                controller: passwordController,
                obscureText: true,
                // style: textStyle,
                decoration: InputDecoration(
                  hintText: "Password",
                  // hintStyle:
                  //     GoogleFonts.poppins(color: Colors.black54, fontSize: 15),
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                ),
              ),
              const SizedBox(height: 20),

              // 🔹 Role Dropdown
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: selectedRole,
                    isExpanded: true,
                    items: roles.map((role) {
                      return DropdownMenuItem<String>(
                        value: role,
                        child: Text(
                          role,
                          // style: GoogleFonts.poppins(
                          //   color: Colors.black87,
                          //   fontSize: 15,
                          // ),
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedRole = value!;
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(height: 35),

              // 🔹 Sign Up Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: registerUser,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: greenColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    elevation: 0,
                  ),
                  child: Text(
                    "Sign Up",
                    // style: GoogleFonts.poppins(
                    //   color: whiteColor,
                    //   fontSize: 17,
                    //   fontWeight: FontWeight.w600,
                    // ),
                  ),
                ),
              ),
              const SizedBox(height: 25),

              // 🔹 Already Have Account
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account? ",
                    // style: GoogleFonts.poppins(
                    //   color: Colors.black54,
                    //   fontSize: 14,
                    // ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacementNamed(context, '/loginuser');
                    },
                    child: Text(
                      "Login",
                      // style: GoogleFonts.poppins(
                      //   color: greenColor,
                      //   fontWeight: FontWeight.w600,
                      //   fontSize: 14.5,
                      // ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
