---
ia-translate: true
title: "dart: A ferramenta de linha de comando do Dart"
shortTitle: Dart CLI
description: >-
  Conheça a CLI 'dart' e seus subcomandos disponíveis.
---

A ferramenta `dart` é a interface de linha de comando para o [Dart SDK][].
A ferramenta está disponível não importa como você obtém o Dart SDK—seja
você baixar o Dart SDK explicitamente
ou baixar apenas o [Flutter SDK][].

[Dart SDK]: /tools/sdk
[Flutter SDK]: {{site.flutter}}

## Exemplo de uso {:#usage-example}

Aqui está como você pode usar a ferramenta `dart`
para criar, analisar, testar e executar um aplicativo:

```console
$ dart create -t console my_app
$ cd my_app
$ dart analyze
$ dart test
$ dart run bin/my_app.dart
```

Você também pode executar [comandos `pub`][pub] usando a ferramenta `dart`:

```console
$ dart pub get
$ dart pub outdated
$ dart pub upgrade
```

## Comandos disponíveis {:#available-commands}

A tabela a seguir mostra quais comandos você pode usar com a ferramenta `dart`.

| Comando    | Formato do comando                                      | Mais informações                                                                                         |
|------------|--------------------------------------------------------|----------------------------------------------------------------------------------------------------------|
<<<<<<< pt
| `analyze`  | <code>dart analyze [<DIRECTORY&#124;DART_FILE>]</code> | Analisa o código-fonte Dart do projeto.<br>[Saiba mais.][analyze]                                       |
| `build`    | `dart build <APP_TYPE>`                                | Compila um aplicativo Dart, incluindo [code assets][].<br>[Saiba mais.][build]               |
| `compile`  | `dart compile <FORMAT>`                                | Compila Dart para vários formatos (executável nativo, JavaScript, WebAssembly).<br>[Saiba mais.][compile] |
| `create`   | `dart create <DIRECTORY>`                              | Cria um novo projeto.<br>[Saiba mais.][create]                                                          |
| `devtools` | `dart devtools`                                        | Abre o Dart DevTools, um conjunto de ferramentas de depuração e desempenho para Dart.<br>[Saiba mais.][devtools]     |
| `doc`      | `dart doc <DIRECTORY>`                                 | Gera documentação de referência da API.<br>[Saiba mais.][doc]                                             |
| `fix`      | <code>dart fix <DIRECTORY&#124;DART_FILE></code>       | Aplica correções automáticas ao código-fonte Dart.<br>[Saiba mais.][fix]                                       |
| `format`   | <code>dart format <DIRECTORY&#124;DART_FILE></code>    | Formata o código-fonte Dart.<br>[Saiba mais.][format]                                                       |
| `info`     | `dart info`                                            | Exibe informações de diagnóstico das ferramentas Dart.<br>[Saiba mais.][info]                                      |
| `migrate`  | `dart migrate [<DIRECTORY...>]`                        | Migra pacotes Dart para versões mais recentes do SDK.<br>[Saiba mais.][migrate]                                  |
| `pub`      | `dart pub <PUB_COMMAND>`                               | Trabalha com pacotes.<br>Substitui `pub`.<br>[Saiba mais.][pub]                                            |
| `run`      | `dart run <DART_FILE>`                                 | Executa um programa Dart.<br>[Saiba mais.][run]                                                               |
| `test`     | <code>dart test <DIRECTORY&#124;DART_FILE></code>      | Executa os testes deste pacote.<br>[Saiba mais.][test]                                                       |
| _(nenhum)_   | `dart <DART_FILE>`                                     | Executa um programa Dart.<br>Prefira [`dart run`][run].                                                        |
||||||| base_en
| `analyze`  | <code>dart analyze [<DIRECTORY&#124;DART_FILE>]</code> | Analyzes the project's Dart source code.<br>[Learn more.][analyze]                                       |
| `build`    | `dart build <APP_TYPE>`                                | Builds a Dart app including [code assets][].<br>[Learn more.][build]               |
| `compile`  | `dart compile <FORMAT>`                                | Compiles Dart to various formats (native executable, JavaScript, WebAssembly).<br>[Learn more.][compile] |
| `create`   | `dart create <DIRECTORY>`                              | Creates a new project.<br>[Learn more.][create]                                                          |
| `devtools` | `dart devtools`                                        | Opens Dart DevTools, a suite of debugging and performance tools for Dart.<br>[Learn more.][devtools]     |
| `doc`      | `dart doc <DIRECTORY>`                                 | Generates API reference documentation.<br>[Learn more.][doc]                                             |
| `fix`      | <code>dart fix <DIRECTORY&#124;DART_FILE></code>       | Applies automated fixes to Dart source code.<br>[Learn more.][fix]                                       |
| `format`   | <code>dart format <DIRECTORY&#124;DART_FILE></code>    | Formats Dart source code.<br>[Learn more.][format]                                                       |
| `info`     | `dart info`                                            | Outputs Dart tooling diagnostic information.<br>[Learn more.][info]                                      |
| `migrate`  | `dart migrate [<DIRECTORY...>]`                        | Migrates Dart packages to newer SDK versions.<br>[Learn more.][migrate]                                  |
| `pub`      | `dart pub <PUB_COMMAND>`                               | Works with packages.<br>Replaces `pub`.<br>[Learn more.][pub]                                            |
| `run`      | `dart run <DART_FILE>`                                 | Runs a Dart program.<br>[Learn more.][run]                                                               |
| `test`     | <code>dart test <DIRECTORY&#124;DART_FILE></code>      | Runs tests in this package.<br>[Learn more.][test]                                                       |
| _(none)_   | `dart <DART_FILE>`                                     | Runs a Dart program.<br>Prefer [`dart run`][run].                                                        |
=======
| `analyze`  | <code>dart analyze [<DIRECTORY&#124;DART_FILE>]</code> | Analyzes the project's Dart source code.<br>[Learn more.][analyze]                                       |
| `build`    | `dart build <APP_TYPE>`                                | Builds a Dart app including [code assets][].<br>[Learn more.][build]               |
| `compile`  | `dart compile <FORMAT>`                                | Compiles Dart to various formats (native executable, JavaScript, WebAssembly).<br>[Learn more.][compile] |
| `create`   | `dart create <DIRECTORY>`                              | Creates a new project.<br>[Learn more.][create]                                                          |
| `devtools` | `dart devtools`                                        | Opens Dart DevTools, a suite of debugging and performance tools for Dart.<br>[Learn more.][devtools]     |
| `doc`      | `dart doc <DIRECTORY>`                                 | Generates API reference documentation.<br>[Learn more.][doc]                                             |
| `fix`      | <code>dart fix <DIRECTORY&#124;DART_FILE></code>       | Applies automated fixes to Dart source code.<br>[Learn more.][fix]                                       |
| `format`   | <code>dart format <DIRECTORY&#124;DART_FILE></code>    | Formats Dart source code.<br>[Learn more.][format]                                                       |
| `info`      | `dart info`                                            | Outputs Dart tooling diagnostic information.<br>[Learn more.][info]                                      |
| `install`   | `dart install <PACKAGE>[@<DESCRIPTOR>]`                | Installs or upgrades a Dart CLI tool for global use.<br>[Learn more.][install]                           |
| `installed` | `dart installed`                                       | Lists globally installed Dart CLI tools.<br>[Learn more.][installed]                                     |
| `migrate`   | `dart migrate [<DIRECTORY...>]`                        | Migrates Dart packages to newer SDK versions.<br>[Learn more.][migrate]                                  |
| `pub`       | `dart pub <PUB_COMMAND>`                               | Works with packages.<br>Replaces `pub`.<br>[Learn more.][pub]                                            |
| `run`       | <code>dart run [&lt;DART_FILE&gt;&#124;&lt;PACKAGE_TARGET&gt;]</code> | Runs a Dart program from a file or from a local or remote package.<br>[Learn more.][run] |
| `test`      | <code>dart test <DIRECTORY&#124;DART_FILE></code>      | Runs tests in this package.<br>[Learn more.][test]                                                       |
| `uninstall` | `dart uninstall <PACKAGE>`                             | Removes a globally installed Dart CLI tool.<br>[Learn more.][uninstall]                                  |
| _(none)_    | `dart <DART_FILE>`                                     | Runs a Dart program.<br>Prefer [`dart run`][run].                                                        |
>>>>>>> new_en

{:.table .table-striped .nowrap}

[code assets]: /tools/hooks#assets

[analyze]: /tools/dart-analyze
[build]: /tools/dart-build
[compile]: /tools/dart-compile
[create]: /tools/dart-create
[devtools]: /tools/dart-devtools
[doc]: /tools/dart-doc
[fix]: /tools/dart-fix
[format]: /tools/dart-format
[info]: /tools/dart-info
[install]: /tools/dart-install
[installed]: /tools/dart-install#dart-installed
[migrate]: /tools/dart-migrate
[pub]: /tools/pub/cmd
[run]: /tools/dart-run
[test]: /tools/dart-test
[uninstall]: /tools/dart-install#dart-uninstall

## Saiba mais {:#learn-more}

Para obter ajuda com qualquer um dos comandos, execute `dart help <command>`.
Você também pode obter detalhes sobre os comandos `pub`.

```console
$ dart help pub outdated
```
