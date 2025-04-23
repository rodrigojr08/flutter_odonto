import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_odonto/telas/telas_emergencia/dente_movimentou_leite.dart';
import 'package:flutter_odonto/telas/telas_emergencia/dente_movimentou_permanente.dart';
import 'package:flutter_odonto/telas/telas_emergencia/dente_movimentou_sem_info.dart';

class DenteMovimentouMenu extends StatelessWidget {
  const DenteMovimentouMenu({super.key});

  static const routeName = '/denteMovimentouMenu';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.textoTituloPrimeirosSocorros),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.blue),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black, // Cor do ícone de voltar e do título
        elevation: 0, // Remove a sombra
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600), // Define a largura máxima
          child: Stack(
            children: [
              Column(
                children: [
                  Expanded(
                    child: PageView(
                      scrollDirection: Axis.vertical,
                      children: [
                        _buildPage(context),
                      ],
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

  Widget _buildPage(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20), // Espaço para o AppBar
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                border: Border.all(
                  color: const Color.fromARGB(255, 143, 203, 231),
                  width: 1,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, // Alinha o conteúdo à esquerda
                children: [
                  Text(
                    AppLocalizations.of(context)!.textoPrimeirosSocorrosTituloDenteMovimentou,
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.left, // Alinha o texto à esquerda
                  ),
                  const SizedBox(height: 5),
                  Text(
                    AppLocalizations.of(context)!.textoTituloPrimeirosSocorros,
                    style: const TextStyle(
                      fontSize: 17, // Fonte menor para o texto "primeiros socorros"
                    ),
                    textAlign: TextAlign.left, // Alinha o texto à esquerda
                  ),
                  const Divider(
                    color: Color.fromARGB(255, 143, 203, 231),
                    thickness: 1,
                    height: 20,
                    indent: 0, // Define o início do Divider
                    endIndent: 0, // Define o fim do Divider
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '• ${AppLocalizations.of(context)!.textoPrimeirosSocorrosDenteMovimentouTP1}',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.normal,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '• ${AppLocalizations.of(context)!.textoPrimeirosSocorrosDenteMovimentouTP2}',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.normal,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '• ${AppLocalizations.of(context)!.textoPrimeirosSocorrosDenteMovimentouTP3}',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.normal,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '• ${AppLocalizations.of(context)!.textoPrimeirosSocorrosDenteMovimentouTP4}',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.normal,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Center(
                      child: Text(
                        AppLocalizations.of(context)!
                            .textoMenuPrimeirosSocorrosDenteMovimentou,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.normal,
                          color: Colors.blue,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (BuildContext context) =>
                                    const DenteMovimentouLeite()));
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(255, 143, 203, 231),
                            minimumSize: const Size(200, 50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            AppLocalizations.of(context)!
                            .textoPrimeirosSocorrosDenteMovimentouTP6,
                            style: const TextStyle(
                              color: Color.fromARGB(255, 30, 112, 255),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (BuildContext context) =>
                                    const DenteMovimentouPermanente()));
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(255, 143, 203, 231),
                            minimumSize: const Size(200, 50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            AppLocalizations.of(context)!
                            .textoPrimeirosSocorrosDenteMovimentouTP8,
                            style: const TextStyle(
                              color: Color.fromARGB(255, 30, 112, 255),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (BuildContext context) =>
                                    const DenteMovimentouSemInfo()));
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(255, 143, 203, 231),
                            minimumSize: const Size(200, 50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            AppLocalizations.of(context)!
                            .textoPrimeirosSocorrosDenteMovimentouTP21,
                            style: const TextStyle(
                              color: Color.fromARGB(255, 30, 112, 255),
                              fontWeight: FontWeight.bold,
                            ),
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
      ],
    );
  }
}
