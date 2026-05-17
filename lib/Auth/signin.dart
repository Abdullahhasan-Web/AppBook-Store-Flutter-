import 'package:application/Auth/userDashboard.dart';
import 'package:application/view/main_tab/main_tab_view.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:google_fonts/google_fonts.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool isLoading = false;

  Future<void> loginUser() async {
    setState(() => isLoading = true);
    try {
      final userCred = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(userCred.user!.uid)
          .get();

      if (doc.exists) {
        final role = doc['role'];
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("$role Logged in Successfully.")),
        );

        if (role == 'admin') {
          Navigator.pushReplacementNamed(context, '/AdminDash');
        } else if (role == 'manager') {
          Navigator.pushReplacementNamed(context, '/ManagerDash');
        } else {
          // Navigator.pushReplacementNamed(context, '/UserDash');
          Navigator.pushReplacement(
  context,
  MaterialPageRoute(builder: (_) => const MainTabView()),
);

        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("User data not found.")),
        );
      }
    } on FirebaseAuthException catch (e) {
      String message;
      if (e.code == 'user-not-found') {
        message = 'No user found for that email.';
      } else if (e.code == 'wrong-password') {
        message = 'Wrong password provided.';
      } else {
        message = 'Login failed. Please try again.';
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    } finally {
      setState(() => isLoading = false);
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
          padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 60),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔹 Title
              Text(
                "Sign In",
                // style: GoogleFonts.poppins(
                //   fontSize: 30,
                //   fontWeight: FontWeight.bold,
                //   color: const Color(0xff212121),
                // ),
              ),
              const SizedBox(height: 40),

              // 🔹 Email Field
              TextField(
                controller: emailController,
                // style: textStyle,
                decoration: InputDecoration(
                  hintText: "Email",
                  // hintStyle: GoogleFonts.poppins(
                  //   color: Colors.black54,
                  //   fontSize: 15,
                  // ),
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
                  // hintStyle: GoogleFonts.poppins(
                  //   color: Colors.black54,
                  //   fontSize: 15,
                  // ),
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
              const SizedBox(height: 10),

              // 🔹 Forgot Password
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, '/resetPassword');
                  },
                  child: Text(
                    "Forgot Password?",
                    // style: GoogleFonts.poppins( 
                    //   color: greenColor,  
                    //   fontWeight: FontWeight.w500,
                    //   fontSize: 14,
                    // ),
                  ),
                ),
              ),
              const SizedBox(height: 35),

              // 🔹 Sign In Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: loginUser,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: greenColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    elevation: 0,
                  ),
                  child: isLoading
                      ? const CircularProgressIndicator(color: whiteColor)
                      : Text(
                          "Sign In",
                          // style: GoogleFonts.poppins(
                          //   color: whiteColor,
                          //   fontSize: 17,
                          //   fontWeight: FontWeight.w600,
                          // ),
                        ),
                ),
              ),
              const SizedBox(height: 25),

              // 🔹 Don't have an account?
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don’t have an account? ",
                    // style: GoogleFonts.poppins(
                    //   color: Colors.black54,
                    //   fontSize: 14,
                    // ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacementNamed(context, '/signup');
                    },
                    child: Text(
                      "Sign Up",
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
