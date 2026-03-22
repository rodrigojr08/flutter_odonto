# Flutter Odonto

Aplicativo Flutter voltado para orientacao em traumatismo dentario pediatrico, com foco em primeiros socorros, prevencao e consulta de referencias cientificas.

## Visao Geral

O projeto foi desenvolvido para apoiar pais, responsaveis e educadores em situacoes de emergencia odontologica infantil, oferecendo orientacao visual e organizada por cenarios.

## Funcionalidades

- Fluxos de primeiros socorros para:
	- Dente quebrou
	- Dente movimentou
	- Dente entrou na gengiva
	- Dente saiu inteiro
	- Lesao em labios e tecidos
- Conteudo educativo sobre:
	- Prevencao de trauma
	- Cuidados apos atendimento
	- Consequencias do trauma
- Suporte a multiplos idiomas:
	- Portugues
	- Ingles
	- Espanhol
- Interface otimizada para uso em dispositivos moveis
- Tema visual personalizado para contexto pediatrico

## Tecnologias Utilizadas

- Flutter
- Dart
- Material 3
- Localizacao com ARB
- url_launcher
- shared_preferences
- google_fonts

## Requisitos

- Flutter SDK com Dart compativel com a faixa definida no projeto
- Android Studio ou VS Code com extensoes Flutter e Dart
- Emulador Android ou dispositivo fisico

## Como Executar

1. Clonar o repositorio.
2. Instalar dependencias:

```bash
flutter pub get
```

3. Executar o aplicativo:

```bash
flutter run
```

## Comandos Uteis

- Listar dispositivos disponiveis:

```bash
flutter devices
```

- Executar em dispositivo especifico:

```bash
flutter run -d ID_DO_DISPOSITIVO
```

- Analise estatica:

```bash
flutter analyze
```

- Testes:

```bash
flutter test
```

## Estrutura Do Projeto

- `lib/l10n`: arquivos de internacionalizacao
- `lib/telas`: telas principais da aplicacao
- `lib/telas/telas_emergencia`: fluxos de primeiros socorros
- `lib/telas/telas_traumas`: conteudo educativo de trauma
- `lib/widgetsComuns`: componentes reutilizaveis de interface
- `lib/theme`: tema global e tokens visuais
- `lib/settings`: gerenciamento de configuracoes (tema e idioma)

## Internacionalizacao

A aplicacao utiliza arquivos ARB para traducao e geracao automatica de localizacoes, permitindo alternancia de idioma em tempo de execucao.

## Status Do Projeto

Em evolucao continua de UI e UX, com foco em clareza de navegacao e melhor experiencia para contextos de urgencia odontologica pediatrica.
