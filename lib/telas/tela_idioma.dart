import 'package:flutter/material.dart';
import 'package:flutter_odonto/telas/tela_splash_texto.dart';

class TelaIdioma extends StatefulWidget {
  final Function(Locale) setLocale;

  const TelaIdioma({super.key, required this.setLocale});

  static const routeName = '/idioma';

  @override
  TelaIdiomaState createState() => TelaIdiomaState();
}

class TelaIdiomaState extends State<TelaIdioma> {
@override
Widget build(BuildContext context) {
  final screenWidth = MediaQuery.of(context).size.width;

  return Scaffold(
    appBar: AppBar(
      title: const Text('Selecione o Idioma'),
    ),
    body: Center(
      child: SingleChildScrollView( // ⬅ Permite rolagem em telas pequenas
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Padding(
            padding: const EdgeInsets.all(16.0), // ⬅ Padding para evitar colar nas bordas
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'SELECIONE O IDIOMA',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                _buildButton('PORTUGUÊS', 'pt', 'assets/images/brazil_flag.png', screenWidth),
                const SizedBox(height: 20),
                _buildButton('INGLÊS', 'en', 'assets/images/eua_flag.png', screenWidth),
                const SizedBox(height: 20),
                _buildButton('ESPANHOL', 'es', 'assets/images/spain_flag.png', screenWidth),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

Widget _buildButton(String label, String locale, String flagAsset, double screenWidth) {
  double buttonWidth = screenWidth * 0.8;
  if (buttonWidth > 260) buttonWidth = 260;

  return SizedBox(
    width: buttonWidth,
    height: 75,
    child: ElevatedButton(
      onPressed: () {
        widget.setLocale(Locale(locale));
        Navigator.restorablePushNamed(context, TelaSplashTexto.routeName);
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color.fromARGB(255, 201, 225, 236),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.symmetric(vertical: 15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            flagAsset,
            width: 30,
            height: 20,
          ),
          const SizedBox(width: 10),
          Text(
            label,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 30, 112, 255),
            ),
          ),
        ],
      ),
    ),
  );
}
}
