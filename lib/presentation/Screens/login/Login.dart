import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart' as launcher;
import '../../../data/Brand/DataSource/GetBrandRemotoData.dart';
import 'package:kyuser/presentation/Controllar/LoginProvider.dart'; // Assuming this path is correct
import 'package:kyuser/network/RestApi/Comman.dart';

import 'widgets/mobile_view.dart';
import 'widgets/web_view.dart';
import 'package:easy_localization/easy_localization.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  static var token;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscureText = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Handle login similar to the old screen
  void _handleLogin(LoginProvider model) {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      toast('please_fill_in_all_fields'.tr());
    } else if (_passwordController.text.length < 6) {
      toast('incorrect_password'.tr());
    } else {
      model.loginWithUserAndPassword(
        context: context,
        email: _emailController.text,
        password: _passwordController.text,
      );
    }
  }

  void _togglePasswordVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isWeb = kIsWeb || size.width > 900;

    return Scaffold(
      body: isWeb
          ? WebLoginView(
              emailController: _emailController,
              passwordController: _passwordController,
              obscureText: _obscureText,
              togglePasswordVisibility: _togglePasswordVisibility,
              handleLogin: _handleLogin,
              handleForgotPassword: _handleForgotPassword,
              handleContactUs: _handleContactUs,
            )
          : MobileLoginView(
              emailController: _emailController,
              passwordController: _passwordController,
              obscureText: _obscureText,
              togglePasswordVisibility: _togglePasswordVisibility,
              handleLogin: _handleLogin,
              handleForgotPassword: _handleForgotPassword,
              handleContactUs: _handleContactUs,
            ),
    );
  }

  void _handleForgotPassword() async {
    final getBrandRemoteData = GetBrandRemoteData();
    await getBrandRemoteData.adminPhone().then((value) {
      openWhatsappCrossPlatform(
        context: context,
        number: value,
        text: 'please_send_me_my_password'.tr(),
      );
    });
  }

  void _handleContactUs() async {
    try {
      final getBrandRemoteData = GetBrandRemoteData();
      final String phoneNumber = await getBrandRemoteData.adminPhone();
      
      if (phoneNumber.isNotEmpty) {
        await openWhatsappCrossPlatform(
          context: context,
          number: phoneNumber,
          text: 'please_i_want_to_create_a'.tr(),
        );
      }
    } catch (e) {
      print('Error in _handleContactUs: $e');
    }
  }

  Future<void> openWhatsappCrossPlatform({
    required BuildContext context,
    required String number,
    required String text,
  }) async {
    String formattedNumber = number.replaceAll('+', '');
    String encodedText = Uri.encodeComponent(text);
    final String urlString = kIsWeb
        ? "https://web.whatsapp.com/send?phone=$formattedNumber&text=$encodedText"
        : "https://wa.me/$formattedNumber?text=$encodedText";
    final Uri url = Uri.parse(urlString);

    try {
      if (kIsWeb) {
        // On web, open in a new tab to avoid same-tab navigation issues
        await launcher.launchUrl(
          url,
          mode: launcher.LaunchMode.externalApplication,
          // Forces new tab/window
          webOnlyWindowName: '_blank',
        );
      } else {
        // On mobile, use external application mode
        await launcher.launchUrl(
          url,
          mode: launcher.LaunchMode.externalApplication,
        );
      }
    } catch (e) {
      print('Error: $e');
    }
  }
}
