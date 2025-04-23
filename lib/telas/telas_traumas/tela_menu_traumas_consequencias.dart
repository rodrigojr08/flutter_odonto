import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_odonto/telas/telas_traumas/tela_dentes_leite.dart';
import 'package:flutter_odonto/telas/telas_traumas/tela_dentes_permanentes.dart';
import 'package:flutter_odonto/telas/telas_traumas/tela_menu_traumas.dart';

class TelaMenuTraumasConsequencias extends StatelessWidget {
  const TelaMenuTraumasConsequencias({super.key});

  static const routeName = '/telaMenuTraumasConsequencias';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Define o fundo da página como branco
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.blue),
          onPressed: () {
            Navigator.pushNamed(context, TelaMenuTraumas.routeName);
          },
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints:
              const BoxConstraints(maxWidth: 600), // Define a largura máxima
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(15, 15, 15, 50),
                child: Text(
                  'Selecione uma das opções',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: 250, // Defina a largura desejada para os botões
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (BuildContext context) => const DenteLeite()));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(
                        255, 201, 225, 236), // Nova cor de fundo
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(8), // Bordas arredondadas
                    ),
                    minimumSize:
                        const Size.fromHeight(60), // Define a altura do botão
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10), // Ajuste de padding
                  ),
                  child: Row(
                    mainAxisAlignment:
                        MainAxisAlignment.start, // Centraliza o conteúdo
                    children: [
                       Image.asset(
                      'assets/images/icones/icone_dente_de_leite.png',
                      width: 42,
                      height: 42,
                    ), // Ícone de cuidados
                      const SizedBox(width: 8),
                      Text(
                        AppLocalizations.of(context)!.textoBotaoMenuTraumaLeite,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: 250, // Defina a largura desejada para os botões
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (BuildContext context) => const MyCarousel()));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(
                        255, 201, 225, 236), // Nova cor de fundo
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(8), // Bordas arredondadas
                    ),
                    minimumSize:
                        const Size.fromHeight(60), // Define a altura do botão
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10), // Ajuste de padding
                  ),
                  child: Row(
                    mainAxisAlignment:
                        MainAxisAlignment.start, // Centraliza o conteúdo
                    children: [
                    Image.asset(
                      'assets/images/icones/icone_dente_permanente.png',
                      width: 42,
                      height: 42,
                    ), // Ícone de cuidados
                      const SizedBox(width: 8),
                      Text(
                        AppLocalizations.of(context)!
                            .textoBotaoMenuTraumaPermanente,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.black,
                        ),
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
}
