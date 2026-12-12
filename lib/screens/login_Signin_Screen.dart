import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:fresh_track/auth_Service.dart';
import 'package:lottie/lottie.dart';

// ignore: camel_case_types
class login_Screen extends StatefulWidget {
  const login_Screen({super.key});

  @override
  State<login_Screen> createState() => _login_ScreenState();
}

// ignore: camel_case_types
class _login_ScreenState extends State<login_Screen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Sign Up Controllers
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
  TextEditingController();

  // Login Controllers
  final TextEditingController loginEmailController = TextEditingController();
  final TextEditingController loginPasswordController = TextEditingController();

  final GlobalKey<FormState> signUpFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();

  bool _isLoginPasswordVisible = false;
  bool _isSignUpPasswordVisible = false;
  bool _confirmPasswordVisible = false;

  bool _isLoginChecked = false;
  bool _isSignUpChecked = false;
  bool _isLoading = false;

  final AuthService authService = AuthService();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    emailController.dispose();
    passwordController.dispose();
    fullNameController.dispose();
    confirmPasswordController.dispose();
    loginEmailController.dispose();
    loginPasswordController.dispose();
    super.dispose();
  }

  // Forgot Password Dialog
  void _showForgotPasswordDialog() {
    final TextEditingController resetEmailController =
    TextEditingController(text: loginEmailController.text);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset Password'),
        content: TextField(
          controller: resetEmailController,
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(
            labelText: 'Enter your registered email',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.deepOrange),
            onPressed: () {
           //   Navigator.pop(context);authService.resetPassword(context, resetEmailController.text);
            },
            child:
            const Text('Send Link', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/img.png'),
          fit: BoxFit.cover,
          opacity: 0.3,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          top: false,
          child: Column(
            children: [
              const SizedBox(height: 50),
              TabBar(
                controller: _tabController,
                indicatorColor: Colors.deepOrange,
                indicatorWeight: 5,
                splashBorderRadius: BorderRadius.circular(10),
                unselectedLabelColor: Colors.green,
                labelColor: Colors.deepOrange,
                tabs: const [
                  Tab(text: 'Log In'),
                  Tab(text: 'Sign Up'),
                ],
              ),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildLoginTab(),
                    _buildSignUpTab(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================= LOG IN TAB =================
  Widget _buildLoginTab() {
    return Padding(
      padding: const EdgeInsets.all(30),
      child: Form(
        key: loginFormKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Lottie.asset(
                  'res/login.json',
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 10),
              const Center(
                child: Text(
                  'Welcome Back!',
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const Center(
                child: Text(
                  'Login to continue and order\nfresh, quality vegetables',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15, color: Colors.white),
                ),
              ),
              const SizedBox(height: 30),
              const Text('Email address', style: TextStyle(color: Colors.white)),
              const SizedBox(height: 10),
              TextFormField(
                controller: loginEmailController,
                keyboardType: TextInputType.emailAddress,
                style: const TextStyle(color: Colors.white),
                validator: (val) =>
                val == null || val.isEmpty ? 'Please enter your email' : null,
                decoration: InputDecoration(
                  hintText: 'Enter your E-Mail',
                  hintStyle: const TextStyle(color: Colors.white70),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  prefixIcon: const Icon(Icons.email, color: Colors.white),
                ),
              ),
              const SizedBox(height: 20),
              const Text('Password', style: TextStyle(color: Colors.white)),
              const SizedBox(height: 10),
              TextFormField(
                obscureText: !_isLoginPasswordVisible,
                controller: loginPasswordController,
                style: const TextStyle(color: Colors.white),
                validator: (val) => val == null || val.isEmpty
                    ? 'Please enter your password'
                    : null,
                decoration: InputDecoration(
                  hintText: 'Enter your password',
                  hintStyle: const TextStyle(color: Colors.white70),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  prefixIcon: const Icon(Icons.lock, color: Colors.white),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        _isLoginPasswordVisible = !_isLoginPasswordVisible;
                      });
                    },
                    icon: Icon(
                      _isLoginPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: _showForgotPasswordDialog,
                  child: const Text(
                    'Forgot Password?',
                    style: TextStyle(color: Colors.orange, fontSize: 15),
                  ),
                ),
              ),
              Row(
                children: [
                  Checkbox(
                    activeColor: Colors.deepOrange,
                    checkColor: Colors.white,
                    value: _isLoginChecked,
                    onChanged: (bool? value) {
                      setState(() {
                        _isLoginChecked = value ?? false;
                      });
                    },
                  ),
                  Expanded(
                    child: RichText(
                      text: const TextSpan(
                        children: [
                          TextSpan(
                            text: 'I agree to the ',
                            style: TextStyle(color: Colors.white),
                          ),
                          TextSpan(
                            text: 'Terms & Conditions',
                            style: TextStyle(color: Colors.deepOrange),
                          ),
                          TextSpan(
                            text: ' and ',
                            style: TextStyle(color: Colors.white),
                          ),
                          TextSpan(
                            text: 'Privacy Policy',
                            style: TextStyle(color: Colors.orange),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrangeAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: _isLoading
                      ? null
                      : () async {
                    if (!loginFormKey.currentState!.validate()) return;
                    if (!_isLoginChecked) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                              'Please accept Terms & Conditions to continue'),
                        ),
                      );
                      return;
                    }
                    setState(() => _isLoading = true);
              //      await authService.loginWithEmail(context: context,
                //      email: loginEmailController.text, password: loginPasswordController.text,
                  //  );
                    if (mounted) setState(() => _isLoading = false);
                  },
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                    'Log In',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Center(
                child: Text(
                  '---------  or continue with  ---------',
                  style: TextStyle(color: Colors.white),
                ),
              ),
              const SizedBox(height: 25),
              Center(
                child: SizedBox(
                  width: 190,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrangeAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(100),
                      ),
                    ),
                    onPressed: () async {
                      await authService.signInWithGoogle(context);
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset('assets/google_logo.jpg',
                            width: 24, height: 24),
                        const SizedBox(width: 12),
                        const Text(
                          'Google',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Center(
                child: RichText(
                  text: TextSpan(
                    children: [
                      const TextSpan(
                        text: "Don't have an account? ",
                        style: TextStyle(color: Colors.white, fontSize: 15),
                      ),
                      TextSpan(
                        text: 'Sign Up',
                        style: const TextStyle(
                          color: Colors.deepOrangeAccent,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            _tabController.animateTo(1);
                          },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================= SIGN UP TAB =================
  Widget _buildSignUpTab() {
    return Padding(
      padding: const EdgeInsets.all(30),
      child: Form(
        key: signUpFormKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Lottie.asset(
                  'res/singin.json',
                  width: 90,
                  height: 90,
                  fit: BoxFit.cover,
                ),
              ),
              const Center(
                child: Text(
                  'Create Your Account',
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              const Center(
                child: Text(
                  'Join ZEVORA for a fresh,\neasier way to shop',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15, color: Colors.white),
                ),
              ),
              const SizedBox(height: 20),
              const Text('Full Name', style: TextStyle(color: Colors.white)),
              const SizedBox(height: 8),
              TextFormField(
                controller: fullNameController,
                style: const TextStyle(color: Colors.white),
                validator: (val) => val == null || val.trim().isEmpty
                    ? 'Please enter your full name'
                    : null,
                decoration: InputDecoration(
                  hintText: 'Enter your full name',
                  hintStyle: const TextStyle(color: Colors.white70),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  prefixIcon: const Icon(Icons.person, color: Colors.white),
                ),
              ),
              const SizedBox(height: 15),
              const Text('Email address', style: TextStyle(color: Colors.white)),
              const SizedBox(height: 8),
              TextFormField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                style: const TextStyle(color: Colors.white),
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return 'Please enter your email';
                  }
                  if (!val.contains('@')) {
                    return 'Enter a valid email address';
                  }
                  return null;
                },
                decoration: InputDecoration(
                  hintText: 'Enter your email',
                  hintStyle: const TextStyle(color: Colors.white70),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  prefixIcon: const Icon(Icons.email, color: Colors.white),
                ),
              ),
              const SizedBox(height: 15),
              const Text('Password', style: TextStyle(color: Colors.white)),
              const SizedBox(height: 8),
              TextFormField(
                obscureText: !_isSignUpPasswordVisible,
                controller: passwordController,
                style: const TextStyle(color: Colors.white),
                validator: (val) {
                  if (val == null || val.isEmpty) {
                    return 'Please enter your password';
                  }
                  if (val.length < 6) {
                    return 'Password must be at least 6 characters';
                  }
                  return null;
                },
                decoration: InputDecoration(
                  hintText: 'Enter your password',
                  hintStyle: const TextStyle(color: Colors.white70),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  prefixIcon: const Icon(Icons.lock, color: Colors.white),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        _isSignUpPasswordVisible = !_isSignUpPasswordVisible;
                      });
                    },
                    icon: Icon(
                      _isSignUpPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              const Text('Confirm Password',
                  style: TextStyle(color: Colors.white)),
              const SizedBox(height: 8),
              TextFormField(
                controller: confirmPasswordController,
                obscureText: !_confirmPasswordVisible,
                style: const TextStyle(color: Colors.white),
                validator: (val) {
                  if (val == null || val.isEmpty) {
                    return 'Please re-enter your password';
                  }
                  if (val != passwordController.text) {
                    return 'Passwords do not match';
                  }
                  return null;
                },
                decoration: InputDecoration(
                  hintText: 'Re-enter your password',
                  hintStyle: const TextStyle(color: Colors.white70),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  prefixIcon: const Icon(Icons.lock, color: Colors.white),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        _confirmPasswordVisible = !_confirmPasswordVisible;
                      });
                    },
                    icon: Icon(
                      _confirmPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              Row(
                children: [
                  Checkbox(
                    activeColor: Colors.deepOrange,
                    value: _isSignUpChecked,
                    onChanged: (bool? value) {
                      setState(() {
                        _isSignUpChecked = value ?? false;
                      });
                    },
                  ),
                  Expanded(
                    child: RichText(
                      text: const TextSpan(
                        children: [
                          TextSpan(
                            text: 'I agree to the ',
                            style: TextStyle(color: Colors.white),
                          ),
                          TextSpan(
                            text: 'Terms & Conditions',
                            style: TextStyle(color: Colors.deepOrange),
                          ),
                          TextSpan(
                            text: ' and ',
                            style: TextStyle(color: Colors.white),
                          ),
                          TextSpan(
                            text: 'Privacy Policy',
                            style: TextStyle(color: Colors.deepOrange),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: _isLoading
                      ? null
                      : () async {
                    if (!signUpFormKey.currentState!.validate()) return;
                    if (!_isSignUpChecked) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                              'Please accept Terms & Conditions to continue'),
                        ),
                      );
                      return;
                    }

                    setState(() => _isLoading = true);
                    // bool success = await authService.signUpWithEmail(
                    //   context: context,
                    //   fullName: fullNameController.text,
                    //   email: emailController.text,
                    //   password: passwordController.text,
                    // );
                    if (mounted) setState(() => _isLoading = false);

                    // if (success && mounted) {
                    //   // Login email-ல் fill செய்துவிட்டு Log In tab-க்கு மாற்றுகிறோம்
                    //   loginEmailController.text = emailController.text;
                    //   fullNameController.clear();
                    //   emailController.clear();
                    //   passwordController.clear();
                    //   confirmPasswordController.clear();
                    //
                    //   ScaffoldMessenger.of(context).showSnackBar(
                    //     const SnackBar(
                    //       content: Text(
                    //           'Account created successfully! Please Log In.'),
                    //       backgroundColor: Colors.green,
                    //     ),
                    //   );
                    //   _tabController.animateTo(0);
                    // }
                  },
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                    'Create Account',
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}