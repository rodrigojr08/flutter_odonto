import 'package:flutter/material.dart';
import 'package:flutter_odonto/telas/home.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_odonto/telas/telas_traumas/tela_cuidados_necessarios.dart';
import 'package:flutter_odonto/telas/telas_traumas/tela_menu_traumas_consequencias.dart';
import 'package:flutter_odonto/telas/telas_traumas/tela_prevencao_trauma.dart';

class TelaMenuTraumas extends StatelessWidget {
  const TelaMenuTraumas({super.key});

  static const routeName = '/telaMenuTraumas';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Define o fundo da página como branco
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.blue),
          onPressed: () {
            Navigator.pushNamed(context, Home.routeName);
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
              Padding(
                padding: const EdgeInsets.fromLTRB(
                    15, 15, 15, 50), // Reduz a distância inferior
                child: Column(
                  mainAxisAlignment:
                      MainAxisAlignment.center, // Centraliza verticalmente
                  crossAxisAlignment:
                      CrossAxisAlignment.center, // Centraliza horizontalmente
                  children: [
                    Text(
                      AppLocalizations.of(context)!
                          .textoTituloInformacoesTrauma,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.normal,
                        color: Colors.blue,
                      ),
                    ),
                    const SizedBox(
                        height: 10), // Espaço entre o texto e a imagem
                    Image.asset(
                      'assets/images/icones/icon_dente_safe.png',
                      width: 42,
                      height: 42,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),
              SizedBox(
                width: 250, // Defina a largura desejada para os botões
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (BuildContext context) =>
                            const PrevencaoTrauma()));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(
                        255, 201, 225, 236), // Cor de fundo alterada
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                          8), // Bordas arredondadas maiores
                    ),
                    minimumSize:
                        const Size.fromHeight(60), // Aumenta a altura do botão
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10), // Padding igual ao segundo botão
                  ),
                  child: Row(
                    mainAxisAlignment:
                        MainAxisAlignment.start, // Centraliza o conteúdo
                    children: [
                      const Icon(Icons.info,
                          color: Colors.black,
                          size: 42), // Ícone com tamanho ajustado
                      const SizedBox(width: 8),
                      Text(
                        AppLocalizations.of(context)!
                            .textoBotaoInfoTraumaComoPrevenir,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20), // Espaçamento entre os botões
              SizedBox(
                width: 250, // Define a largura dos botões
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (BuildContext context) =>
                            const CuidadosNecessarios()));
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
                      const Icon(Icons.health_and_safety,
                          color: Colors.black, size: 42), // Ícone de cuidados
                      const SizedBox(width: 8),
                      Text(
                        AppLocalizations.of(context)!
                            .textoBotaoInfoTraumaCuidados,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20), // Espaçamento entre os botões
              SizedBox(
                width: 250, // Define a largura dos botões
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (BuildContext context) =>
                            const TelaMenuTraumasConsequencias()));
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
                      const Icon(Icons.warning_amber_rounded,
                          color: Colors.black,
                          size: 42), // Ícone de consequência
                      const SizedBox(width: 8),
                      Text(
                        AppLocalizations.of(context)!
                            .textoBotaoInfoTraumaConsequencias,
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
