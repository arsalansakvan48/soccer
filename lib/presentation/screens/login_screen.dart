import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tornet/bloc/auth/auth_bloc.dart';
import 'package:tornet/bloc/auth/auth_event.dart';
import 'package:tornet/bloc/auth/auth_state.dart';
import 'package:tornet/models/auth/login_request.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    if (_formKey.currentState!.validate()) {
      final loginRequest = LoginRequest(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );

      context.read<AuthBloc>().add(LoginRequested(loginRequest));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          final isLoading = state is AuthLoading;

          return Stack(
            children: [
              // Background Image
              SizedBox.expand(
                child: Image.asset(
                  'assets/images/background_of_login.png',
                  fit: BoxFit.cover,
                ),
              ),

              // Login Card
              Center(
                child: SingleChildScrollView(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    child: Form(
                      key: _formKey,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),

                          color: Colors.transparent,
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(30),
                          child:
                              // Main Card
                              Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  // Green Gradient Header
                                  Container(
                                    width:
                                        MediaQuery.of(context).size.width > 400
                                        ? 343
                                        : MediaQuery.of(context).size.width -
                                              40,
                                    constraints: const BoxConstraints(
                                      maxWidth: 343,
                                      minHeight: 365,
                                    ),
                                    decoration: const BoxDecoration(
                                      gradient: RadialGradient(
                                        center: const Alignment(
                                          0.7566 * 2 - 1,
                                          0.1369 * 2 - 1,
                                        ), // convert % to alignment (-1 to 1)
                                        radius: 0.8631, // 86.31%
                                        colors: const [
                                          Color(0xFFBBFF93),
                                          Color(0xFFEAFF98),
                                          Color(0xFFD3FF9A),
                                        ],
                                        stops: const [0.0, 0.725, 1.0],
                                      ),
                                    ),
                                    child: Column(
                                      children: [
                                        SizedBox(height: 40),
                                        const Text(
                                          'Welcome back!!!',
                                          style: TextStyle(
                                            fontSize: 24,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black,
                                          ),
                                        ),
                                        const Text(
                                          'Easier login from now on.',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xFF545852),
                                          ),
                                        ),
                                        SizedBox(height: 25),
                                        // Dark Gray Form Section
                                        Container(
                                          width:
                                              MediaQuery.of(
                                                    context,
                                                  ).size.width >
                                                  400
                                              ? 319
                                              : MediaQuery.of(
                                                      context,
                                                    ).size.width -
                                                    60,
                                          constraints: const BoxConstraints(
                                            maxWidth: 319,
                                            minHeight: 232,
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 32,
                                            horizontal: 16,
                                          ),
                                          decoration: const BoxDecoration(
                                            color: Color(0xFF1E2224),
                                            borderRadius: BorderRadius.all(
                                              Radius.circular(32),
                                            ),
                                          ),
                                          child: Column(
                                            children: [
                                              Container(
                                                width: double.infinity,
                                                constraints:
                                                    const BoxConstraints(
                                                      maxWidth: 287,
                                                    ),
                                                height: 44,
                                                child: // Email Field
                                                TextFormField(
                                                  controller: _emailController,
                                                  keyboardType: TextInputType
                                                      .emailAddress,
                                                  style: const TextStyle(
                                                    color: Colors.white,
                                                  ),
                                                  decoration: InputDecoration(
                                                    labelStyle: const TextStyle(
                                                      color: Colors.grey,
                                                    ),
                                                    hintText: 'Email',
                                                    hintStyle: TextStyle(
                                                      color:
                                                          Colors.grey.shade600,
                                                      fontSize: 15,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),

                                                    filled: true,
                                                    fillColor: Color(
                                                      0xFF2E3236,
                                                    ),

                                                    border: OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            12,
                                                          ),
                                                      borderSide:
                                                          BorderSide.none,
                                                    ),
                                                    focusedBorder:
                                                        OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                12,
                                                              ),
                                                          borderSide:
                                                              BorderSide.none,
                                                        ),
                                                    enabledBorder:
                                                        OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                12,
                                                              ),
                                                          borderSide:
                                                              BorderSide.none,
                                                        ),
                                                    errorBorder: OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            12,
                                                          ),
                                                      borderSide:
                                                          const BorderSide(
                                                            color: Colors.red,
                                                          ),
                                                    ),
                                                    contentPadding:
                                                        const EdgeInsets.symmetric(
                                                          vertical: 12.0,
                                                          horizontal: 15.0,
                                                        ),
                                                    focusedErrorBorder:
                                                        OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                12,
                                                              ),
                                                          borderSide:
                                                              const BorderSide(
                                                                color:
                                                                    Colors.red,
                                                              ),
                                                        ),
                                                  ),
                                                  validator: (value) {
                                                    if (value == null ||
                                                        value.isEmpty) {
                                                      return 'Please enter your email';
                                                    }
                                                    if (!value.contains('@')) {
                                                      return 'Please enter a valid email';
                                                    }
                                                    return null;
                                                  },
                                                ),
                                              ),

                                              const SizedBox(height: 10),

                                              // Password Field
                                              Container(
                                                width: double.infinity,
                                                constraints:
                                                    const BoxConstraints(
                                                      maxWidth: 287,
                                                    ),
                                                height: 44,
                                                child: TextFormField(
                                                  controller:
                                                      _passwordController,
                                                  obscureText: _obscurePassword,
                                                  style: const TextStyle(
                                                    color: Colors.white,
                                                  ),
                                                  decoration: InputDecoration(
                                                    labelStyle: const TextStyle(
                                                      color: Colors.grey,
                                                    ),
                                                    hintText: 'Password',
                                                    hintStyle: TextStyle(
                                                      color:
                                                          Colors.grey.shade600,
                                                      fontSize: 15,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),

                                                    suffixIcon: IconButton(
                                                      icon: Icon(
                                                        size: 20,
                                                        _obscurePassword
                                                            ? Icons
                                                                  .visibility_off_outlined
                                                            : Icons
                                                                  .visibility_outlined,
                                                        color: Colors.grey,
                                                      ),
                                                      onPressed: () {
                                                        setState(() {
                                                          _obscurePassword =
                                                              !_obscurePassword;
                                                        });
                                                      },
                                                    ),
                                                    filled: true,
                                                    fillColor: Color(
                                                      0xFF2E3236,
                                                    ),

                                                    border: OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            12,
                                                          ),
                                                      borderSide:
                                                          BorderSide.none,
                                                    ),
                                                    focusedBorder:
                                                        OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                12,
                                                              ),
                                                          borderSide:
                                                              BorderSide.none,
                                                        ),
                                                    enabledBorder:
                                                        OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                12,
                                                              ),
                                                          borderSide:
                                                              BorderSide.none,
                                                        ),
                                                    errorBorder: OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            12,
                                                          ),
                                                      borderSide:
                                                          const BorderSide(
                                                            color: Colors.red,
                                                          ),
                                                    ),
                                                    contentPadding:
                                                        const EdgeInsets.symmetric(
                                                          vertical: 12.0,
                                                          horizontal: 15.0,
                                                        ),
                                                    focusedErrorBorder:
                                                        OutlineInputBorder(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                12,
                                                              ),
                                                          borderSide:
                                                              const BorderSide(
                                                                color:
                                                                    Colors.red,
                                                              ),
                                                        ),
                                                  ),
                                                  validator: (value) {
                                                    if (value == null ||
                                                        value.isEmpty) {
                                                      return 'Please enter your password';
                                                    }
                                                    return null;
                                                  },
                                                ),
                                              ),
                                              const SizedBox(height: 25),

                                              // Login Button
                                              SizedBox(
                                                width: 287,
                                                height: 44,
                                                child: isLoading
                                                    ? const Center(
                                                        child:
                                                            CircularProgressIndicator(
                                                              strokeWidth: 3,
                                                              color:
                                                                  Colors.black,
                                                            ),
                                                      )
                                                    : ElevatedButton(
                                                        onPressed: _handleLogin,
                                                        style: ElevatedButton.styleFrom(
                                                          backgroundColor:
                                                              Colors
                                                                  .transparent,
                                                          elevation: 0,
                                                          padding:
                                                              EdgeInsets.zero,
                                                          shape: RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  8,
                                                                ),
                                                          ),
                                                        ),
                                                        child: Container(
                                                          decoration: BoxDecoration(
                                                            gradient: LinearGradient(
                                                              begin: Alignment(
                                                                -1.0,
                                                                0.0,
                                                              ), // left side
                                                              end: Alignment(
                                                                1.0,
                                                                0.0,
                                                              ), // right side
                                                              colors: [
                                                                Color(
                                                                  0xFF86F14D,
                                                                ), // #86F14D
                                                                Color(
                                                                  0xFFE6FF48,
                                                                ), // #E6FF48
                                                              ],
                                                              stops: [0.0, 1.0],
                                                            ),
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  12,
                                                                ),
                                                          ),
                                                          alignment:
                                                              Alignment.center,
                                                          child: const Text(
                                                            'Login',
                                                            style: TextStyle(
                                                              fontSize: 16,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              color:
                                                                  Colors.black,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // Footer
              Positioned(
                bottom: 40,
                left: 0,
                right: 0,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        RichText(
                          text: TextSpan(
                            text: 'Terms & Conditions',
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),

                        const SizedBox(width: 20),
                        RichText(
                          text: TextSpan(
                            text: 'Privacy Policy',
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Copyright © 2024 Torliga Ltd. All Rights Reserved.',
                      style: TextStyle(color: Colors.grey, fontSize: 11),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
