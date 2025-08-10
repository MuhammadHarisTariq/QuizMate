import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:quiz_app/login_screen.dart';
import 'package:quiz_app/wrapper_screen.dart';

class signup_screen extends StatefulWidget {
  @override
  State<signup_screen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<signup_screen> {
  final _from = GlobalKey<FormState>();

  final _namecontroll = TextEditingController();
  final _emailconroll = TextEditingController();
  final _passcontroll = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _loading = false;

  Future<void> SignUp() async {
    if (!_from.currentState!.validate()) return;

    setState(() {
      _loading = true;
    });

    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: _emailconroll.text,
            password: _passcontroll.text,
          );

      await credential.user!.updateDisplayName(_namecontroll.text);
      await credential.user!.reload();

      Navigator.pushReplacement(
  context,
  MaterialPageRoute(builder: (context) => LoginScreen()),
);


      ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: Text("Your account has been created successfully!"),
    backgroundColor: Colors.green,
  ),
);




    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? "Registration Failed")),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error:${e.toString()}")));
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xfff5f7fa), Color(0xffc3cfe2)],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: 150,
              left: 140,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 130,
                    width: 130,
                    child: Image.asset("assets/images/logo.png"),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 280,
              left: 135,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "QuizMate",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                      fontFamily: "font1", 
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 350,
              
              child: Text(
                "   Sign Up",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                  fontFamily: "font1", 
                ),
              ),
            ),

            Positioned(
              top: 400,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  height: 650,
                  width: 400,
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40),
                    ),
                  ),
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Form(
                      key: _from,
                      child: Column(
                        children: [
                          buildTextField(
                            "Full Name",
                            Icons.person,
                            controller: _namecontroll,
                          ),
                          buildTextField(
                            "Email",
                            Icons.email,
                            keyboardType: TextInputType.emailAddress,
                            controller: _emailconroll,
                          ),
                          buildPasswordField(
                            "Password",
                            true,
                            controller: _passcontroll,
                          ),
                          
                          SizedBox(height: 20),
                          Center(
                            child: SizedBox(
                              width: 300,
                              child: ElevatedButton(
                               onPressed: _loading ? null : () async {
  await SignUp(); 
},

                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color.fromARGB(
                                    255,
                                    61,
                                    123,
                                    189,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: _loading ? SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                ): Text("Sign Up",style: TextStyle(color: Colors.white),)
                                
                              ),
                            ),
                          ),
                         
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("Already have an account?"),
                              TextButton(
                                onPressed: () {
                                   Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (context) => LoginScreen()),
  );
                                },
                                child: Text(
                                  "Login",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildTextField(
    String label,
    IconData icon, {
    TextInputType keyboardType = TextInputType.text,
    required TextEditingController controller,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: SizedBox(
        width: 300,
        child: TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            prefixIcon: Icon(icon),
            labelText: label,
            labelStyle: TextStyle(color: Colors.grey.shade600),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide(color: Colors.black45),
            ),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "Please enter your $label";
            }
            return null;
          },
        ),
      ),
    );
  }

  Widget buildPasswordField(
    String label,
    bool isMainPassword, {
    required TextEditingController controller,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: SizedBox(
        width: 300,
        child: TextFormField(
          controller: controller,
          obscureText: isMainPassword
              ? _obscurePassword
              : _obscureConfirmPassword,
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.lock),
            suffixIcon: IconButton(
              icon: Icon(
                (isMainPassword ? _obscurePassword : _obscureConfirmPassword)
                    ? Icons.visibility_off
                    : Icons.visibility,
              ),
              onPressed: () {
                setState(() {
                  if (isMainPassword) {
                    _obscurePassword = !_obscurePassword;
                  } else {
                    _obscureConfirmPassword = !_obscureConfirmPassword;
                  }
                });
              },
            ),
            labelText: label,
            labelStyle: TextStyle(color: Colors.grey.shade600),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide(color: Colors.black),
            ),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "Please enter your $label";
            }
            return null;
          },
        ),
      ),
    );
  }
}
