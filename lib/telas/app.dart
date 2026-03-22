import 'package:flutter_odonto/telas/home.dart';
import 'package:flutter_odonto/telas/tela_idioma.dart';
import 'package:flutter_odonto/telas/tela_referencias.dart';
import 'package:flutter_odonto/telas/tela_splash_texto.dart';
import 'package:flutter_odonto/telas/telas_emergencia/dente_entrou_gengiva.dart';
import 'package:flutter_odonto/telas/telas_emergencia/dente_entrou_lesao.dart';
import 'package:flutter_odonto/telas/telas_emergencia/dente_movimentou_leite.dart';
import 'package:flutter_odonto/telas/telas_emergencia/dente_movimentou_menu.dart';
import 'package:flutter_odonto/telas/telas_emergencia/dente_movimentou_permanente.dart';
import 'package:flutter_odonto/telas/telas_emergencia/dente_movimentou_sem_info.dart';
import 'package:flutter_odonto/telas/telas_emergencia/dente_quebrou_page.dart';
import 'package:flutter_odonto/telas/telas_emergencia/dente_saiu_leite.dart';
import 'package:flutter_odonto/telas/telas_emergencia/dente_saiu_menu.dart';
import 'package:flutter_odonto/telas/telas_emergencia/dente_saiu_permanente.dart';
import 'package:flutter_odonto/telas/telas_emergencia/dente_saiu_sem_info.dart';
import 'package:flutter_odonto/telas/telas_emergencia/telas_primeiros_socorros.dart';
import 'package:flutter_odonto/telas/telas_traumas/tela_cuidados_necessarios.dart';
import 'package:flutter_odonto/telas/telas_traumas/tela_dentes_leite.dart';
import 'package:flutter_odonto/telas/telas_traumas/tela_dentes_permanentes.dart';
import 'package:flutter_odonto/telas/telas_traumas/tela_menu_traumas.dart';
import 'package:flutter_odonto/telas/telas_traumas/tela_menu_traumas_consequencias.dart';
import 'package:flutter_odonto/telas/telas_traumas/tela_prevencao_trauma.dart';
import 'package:flutter_odonto/theme/app_theme.dart';

import '/sample_feature/sample_item_details_view.dart';
import '/settings/settings_controller.dart';
import '/settings/settings_view.dart';

import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

class MyApp extends StatefulWidget {
  const MyApp({
    super.key,
    required this.settingsController,
  });

  final SettingsController settingsController;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.settingsController,
      builder: (BuildContext context, Widget? child) {
        return MaterialApp(
          restorationScopeId: 'app',
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          locale: widget.settingsController.locale,
          onGenerateTitle: (BuildContext context) =>
              AppLocalizations.of(context)!.appTitle,
          theme: AppTheme.lightTheme(),
          themeMode: widget.settingsController.themeMode,
          builder: (context, child) {
            return MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: TextScaler.linear(1.0)),
              child: child!,
            );
          },
          onGenerateRoute: (RouteSettings routeSettings) {
            return MaterialPageRoute<void>(
              settings: routeSettings,
              builder: (BuildContext context) {
                switch (routeSettings.name) {
                  case SettingsView.routeName:
                    return SettingsView(controller: widget.settingsController);
                  case SampleItemDetailsView.routeName:
                    return const SampleItemDetailsView();
                  case TelaIdioma.routeName:
                    return TelaIdioma(
                      setLocale: widget.settingsController.updateLocale,
                    );
                  case TelaSplashTexto.routeName:
                    return const TelaSplashTexto();
                  case Home.routeName:
                    return const Home();
                  case DenteQuebrado.routeName:
                    return const DenteQuebrado();
                  case Referencias.routeName:
                    return const Referencias();
                  case CarrosselPrimeirosSocorros.routeName:
                    return const CarrosselPrimeirosSocorros();
                  case TelaMenuTraumas.routeName:
                    return const TelaMenuTraumas();
                  case MyCarousel.routeName:
                    return const MyCarousel();
                  case DenteLeite.routeName:
                    return const DenteLeite();
                  case PrevencaoTrauma.routeName:
                    return const PrevencaoTrauma();
                  case CuidadosNecessarios.routeName:
                    return const CuidadosNecessarios();
                  case DenteGengiva.routeName:
                    return const DenteGengiva();
                  case TelaMenuTraumasConsequencias.routeName:
                    return const TelaMenuTraumasConsequencias();
                  case DenteLesao.routeName:
                    return const DenteLesao();
                  case DenteMovimentouLeite.routeName:
                    return const DenteMovimentouLeite();
                  case DenteMovimentouMenu.routeName:
                    return const DenteMovimentouMenu();
                  case DenteMovimentouPermanente.routeName:
                    return const DenteMovimentouPermanente();
                  case DenteMovimentouSemInfo.routeName:
                    return const DenteMovimentouSemInfo();
                  case DenteSaiuLeite.routeName:
                    return const DenteSaiuLeite();
                  case DenteSaiuMenu.routeName:
                    return const DenteSaiuMenu();
                  case DenteSaiuPermanente.routeName:
                    return const DenteSaiuPermanente();
                  case DenteSaiuSemInfo.routeName:
                    return const DenteSaiuSemInfo();
                  default:
                    return TelaIdioma(
                      setLocale: widget.settingsController.updateLocale,
                    );
                }
              },
            );
          },
        );
      },
    );
  }
}
