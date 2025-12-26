import 'package:flutter/material.dart';
import '../widgets/rounded_input.dart';
import 'create_account_screen.dart';
import 'recovery_password_screen.dart';
import '../utils/navigation_helper.dart';

class SignInScreen extends StatefulWidget {
  static const routeName = '/';
  @override
  _SignInScreenState createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  final FocusNode _emailFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  String? _emailValidator(String? v) {
    if (v == null || v.trim().isEmpty) return 'Please enter email';
    final emailRegex = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$");
    if (!emailRegex.hasMatch(v.trim())) return 'Enter valid email';
    return null;
  }

  String? _passwordValidator(String? v) {
    if (v == null || v.isEmpty) return 'Please enter password';
    if (v.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  void _submit() {
    final ok = _formKey.currentState?.validate() ?? false;
    if (!ok) {
      // validation failed; errors are shown by the fields
      return;
    }
    // Proceed with sign-in flow (API call or navigation)
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Sign in successful (demo)')),
    );
    // Example: NavigationHelper.pushNamed(context, HomeScreen.routeName);
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final scaffoldBg = brightness == Brightness.light
        ? const Color(0xFFF5F6F8)
        : const Color(0xFF0E161B);

    final size = MediaQuery.of(context).size;
    final vh = size.height;
    final double horizontalPadding = 20.0;
    final double topGap = (vh < 700) ? 8 : 18;
    final double titleGap = (vh < 700) ? 20 : 26;
    final double fieldSpacing = (vh < 700) ? 12 : 16;
    final double controlSpacing = (vh < 700) ? 10 : 16;
    final double footerHeightReserve = 70.0;
    final double keyboardInset = MediaQuery.of(context).viewInsets.bottom;

    return Scaffold(
      backgroundColor: scaffoldBg,
      resizeToAvoidBottomInset: false, // keep footer behavior as before
      body: SafeArea(
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      8,
                      horizontalPadding,
                      16 + footerHeightReserve + keyboardInset),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: topGap),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: GestureDetector(
                            onTap: () => NavigationHelper.handleBack(context),
                            child: CircleAvatar(
                              radius: 18,
                              backgroundColor: brightness == Brightness.light
                                  ? Colors.white
                                  : const Color(0x141414),
                              child: Icon(Icons.arrow_back_ios_new,
                                  size: 18,
                                  color: brightness == Brightness.light
                                      ? Colors.black87
                                      : Colors.white70),
                            ),
                          ),
                        ),
                        SizedBox(height: titleGap),
                        Center(
                          child: Column(
                            children: [
                              Text('Hello Again!',
                                  style: TextStyle(
                                      fontSize: 28,
                                      fontWeight: FontWeight.w700,
                                      color: brightness == Brightness.light
                                          ? Colors.black87
                                          : Colors.white)),
                              const SizedBox(height: 6),
                              Text("Welcome Back You’ve Been Missed!",
                                  style: TextStyle(
                                      fontSize: 13,
                                      color: brightness == Brightness.light
                                          ? Colors.black45
                                          : Colors.white60)),
                            ],
                          ),
                        ),
                        SizedBox(height: 26),
                        Text('Email Address',
                            style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: brightness == Brightness.light
                                    ? Colors.black87
                                    : Colors.white70)),
                        const SizedBox(height: 8),
                        RoundedInput(
                            controller: _email,
                            hintText: 'Enter your email',
                            keyboardType: TextInputType.emailAddress,
                            focusNode: _emailFocus,
                            validator: _emailValidator),
                        SizedBox(height: fieldSpacing),
                        Text('Password',
                            style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: brightness == Brightness.light
                                    ? Colors.black87
                                    : Colors.white70)),
                        const SizedBox(height: 8),
                        RoundedInput(
                            controller: _password,
                            hintText: 'Enter your password',
                            isPassword: true,
                            focusNode: _passwordFocus,
                            validator: _passwordValidator),
                        SizedBox(height: controlSpacing / 2),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            // THIS is the only place that navigates to RecoveryPasswordScreen
                            onPressed: () => NavigationHelper.pushNamed(
                                context, RecoveryPasswordScreen.routeName),
                            child: Text('Recovery Password',
                                style: TextStyle(
                                    color: brightness == Brightness.light
                                        ? Colors.black54
                                        : Colors.white60)),
                          ),
                        ),
                        SizedBox(height: controlSpacing),
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          // IMPORTANT: Sign In button now runs _submit(), DOES NOT navigate to recovery
                          child: ElevatedButton(
                            onPressed: _submit,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF66A7E6),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(28)),
                              elevation: 0,
                            ),
                            child: const Text('Sign In',
                                style: TextStyle(
                                    fontSize: 16, color: Colors.white)),
                          ),
                        ),
                        const SizedBox(height: 18),
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: OutlinedButton(
                            onPressed: () {},
                            style: OutlinedButton.styleFrom(
                              backgroundColor: brightness == Brightness.light
                                  ? Colors.white
                                  : const Color(0xFF0E1215),
                              side: BorderSide(color: Colors.transparent),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(28)),
                            ),
                            child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset('assets/images/google_logo.png',
                                      width: 22,
                                      height: 22,
                                      fit: BoxFit.contain),
                                  const SizedBox(width: 12),
                                  Text('Sign in with google',
                                      style: TextStyle(
                                          fontSize: 15,
                                          color: brightness == Brightness.light
                                              ? Colors.black87
                                              : Colors.white70)),
                                ]),
                          ),
                        ),
                        SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ),
              if (keyboardInset == 0)
                SafeArea(
                  top: false,
                  child: Padding(
                    padding: const EdgeInsets.only(
                        bottom: 80.0, left: 20, right: 20, top: 8),
                    child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Don't Have An Account? ",
                              style: TextStyle(
                                  color: brightness == Brightness.light
                                      ? Colors.black54
                                      : Colors.white60)),
                          GestureDetector(
                              onTap: () => NavigationHelper.pushNamed(
                                  context, CreateAccountScreen.routeName),
                              child: Text('Sign Up For Free',
                                  style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      color: brightness == Brightness.light
                                          ? Colors.black87
                                          : Colors.white))),
                        ]),
                  ),
                )
              else
                const SizedBox.shrink(),
            ],
          ),
        ),
      ),
    );
  }
}
