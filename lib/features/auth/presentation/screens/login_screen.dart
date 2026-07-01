import 'package:flutter/material.dart';
import 'package:gst_filing/features/auth/presentation/widgets/login_card_widget.dart';
import 'package:gst_filing/features/auth/presentation/widgets/login_header_widget.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final headerSize = size.height * 0.36;
    final cardTop = headerSize - 36;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: headerSize,
              child: const LoginHeader(),
            ),
            // header
            Positioned(
              top: cardTop,
              right: 0,
              left: 0,
              bottom: 0,
              child: LoginCard(),
            ),
          ],
        ),
      ),
    );
  }
}
