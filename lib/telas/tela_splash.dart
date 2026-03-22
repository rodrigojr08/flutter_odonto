import 'package:flutter/material.dart';

class TelaSplash extends StatefulWidget {
  const TelaSplash({super.key});

  @override
  TelaSplashState createState() => TelaSplashState();
}

class TelaSplashState extends State<TelaSplash> {
  @override
  void initState() {
    super.initState();
    // Timer(const Duration(seconds: 2), () {
    //   Navigator.pushReplacement(
    //     context,
    //     MaterialPageRoute(builder: (context) =>  const TelaIdioma()),
    //   );
    // });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final logoSize = screenWidth < 400 ? 200.0 : 400.0;

    return Scaffold(
      body: Center(
        child: Image.asset(
          'assets/images/logo.png',
          width: logoSize,
          height: logoSize,
        ),
      ),
    );
  }
}
