---
ia-translate: true
title: dart install
description: Instalar ferramentas CLI Dart para uso global.
---

:::version-note
Dart 3.10 introduziu `dart install`.
Dart 3.12 introduziu a sintaxe de descritor de pacote `@<descriptor>`.
:::

O comando `dart install` compila e instala ferramentas CLI do Dart para uso global
como executáveis nativos independentes.
Ele substitui o comando legado `dart pub global activate`.

Para executar um executável de um pacote remoto sem instalá-lo globalmente,
use [`dart run <package>@`][remote-run] no lugar.

[remote-run]: /tools/dart-run#run-an-executable-from-a-remote-package

<FragmentTarget id="install-a-general-package" />

## Instalar um pacote {:#install-a-package}

Para instalar um pacote, passe o nome dele e, opcionalmente,
um [descritor de pacote][package descriptor] depois de um símbolo `@`:

```plaintext
dart install <package>[@<descriptor>] [options]
```

Este comando compila todos os executáveis declarados na seção
[`executables`][] do `pubspec.yaml` do pacote e coloca os executáveis instalados no
[diretório `$DART_DATA_HOME/install/bin`](#add-installed-tools-to-your-path).
Se o mesmo pacote já estiver instalado,
`dart install` substitui a instalação anterior.

[`executables`]: /tools/pub/pubspec#executables

<FragmentTarget id="install-a-pubdev-package" />

### Instalar a partir do pub.dev {:#install-from-pub-dev}

Para instalar a versão estável compatível mais recente de um pacote do [pub.dev][],
passe o nome do pacote:

```console
$ dart install markdown
```

Para escolher uma versão específica ou uma restrição de versão,
adicione `@` seguido de uma [restrição de versão][version constraint].
Coloque entre aspas duplas as restrições que contenham espaços ou operadores de shell,
como `^`, `<` ou `>`:

```console
$ dart install "markdown@^7.0.0"
$ dart install "markdown@>=7.0.0 <8.0.0"
```

[pub.dev]: {{site.pub}}
[version constraint]: /tools/pub/dependencies#version-constraints

### Instalar de um servidor de pacotes personalizado {:#install-from-a-custom-package-server}

Para instalar um pacote de um repositório de pacotes personalizado,
passe um [descritor de pacote][package descriptor] hospedado em YAML no estilo flow.
Coloque entre aspas duplas os descritores YAML para que o shell passe cada um
como um único argumento no macOS, Linux e Windows:

```console
$ dart install "my_package@{hosted: https://dart-packages.example.com, version: ^1.0.0}"
```

<FragmentTarget id="install-a-git-package" />

### Instalar a partir de um repositório Git {:#install-from-a-git-repository}

Para instalar um pacote hospedado em um repositório Git,
passe um [descritor de pacote][package descriptor] do Git:

```console
$ dart install "my_package@{git: https://git.example.com/example_org/my_package.git}"
```

Para escolher um branch, tag, commit ou subdiretório específico,
inclua as chaves `ref` ou `path` no descritor:

```console
$ dart install "my_package@{git: {url: https://git.example.com/example_org/my_repo.git, ref: main, path: pkgs/my_package}}"
```

### Instalar a partir de um caminho local {:#install-from-a-local-path}

Para instalar um pacote de um diretório local na sua máquina,
passe um caminho como [descritor de pacote][package descriptor]:

```console
$ dart install "my_package@{path: ../my_package}"
```

:::note
Dart 3.12 introduziu a sintaxe `@<descriptor>` para alinhar `dart install`
com `dart run`, `dart pub add` e `dart pub unpack`.
As formas posicionais antigas e as flags
(`--git-path`, `--git-ref`, `--hosted-url` e restrições de versão separadas por espaço)
continuam aceitas por compatibilidade,
mas prefira `@<descriptor>` em novos comandos e scripts.
:::

## Adicionar ferramentas instaladas ao seu PATH {:#add-installed-tools-to-your-path}

`dart install` coloca os executáveis instalados em `$DART_DATA_HOME/install/bin`.
Quando `DART_DATA_HOME` não estiver definida,
o Dart usa os seguintes diretórios padrão:

| Plataforma | Caminho padrão |
| :--- | :--- |
| **macOS** | `$HOME/Library/Application Support/Dart/install/bin` |
| **Linux** | `$HOME/.local/state/Dart/install/bin` (ou `$XDG_STATE_HOME/Dart/install/bin`) |
| **Windows** | `%LOCALAPPDATA%\Dart\install\bin` |

Adicione esse diretório à variável de ambiente `PATH`
para executar os executáveis instalados pelo nome, a partir de qualquer diretório.

No macOS, adicione a linha a seguir ao seu arquivo de configuração do shell
(como `~/.zshrc`):

```bash
export PATH="$HOME/Library/Application Support/Dart/install/bin:$PATH"
```

No Linux, adicione a linha a seguir ao seu arquivo de configuração do shell
(como `~/.bashrc` ou `~/.zshrc`):

```bash
export PATH="$HOME/.local/state/Dart/install/bin:$PATH"
```

No Windows, adicione `%LOCALAPPDATA%\Dart\install\bin` à variável de ambiente
`Path` do seu usuário.

:::tip Evite sombreamento por executáveis antigos do `pub global`
Coloque o diretório `bin` do `dart install` antes do diretório `bin` do cache do pub
no `PATH`, ou remova as ativações antigas executando
`dart pub global deactivate <package>`.
:::

## Referência de comandos {:#command-reference}

Use os comandos a seguir para instalar, inspecionar e remover ferramentas CLI globais do Dart.
Execute `dart help` para ver as opções globais que se aplicam a todos os comandos `dart`.

<FragmentTarget id="options-for-the-dart-install-command" />
<FragmentTarget id="overwrite" />

### dart install

Instala ou atualiza uma ferramenta CLI do Dart para uso global.

```plaintext
dart install <package>[@<descriptor>] [options]
```

| Opção | Descrição |
| :--- | :--- |
| `-h, --help` | Imprime informações de uso de `dart install`. |
| `--overwrite` | Sobrescreve executáveis com o mesmo nome instalados por outros pacotes. |

Por exemplo, o comando a seguir instala `package:markdown`
e sobrescreve qualquer executável conflitante de outro pacote:

```console
$ dart install markdown --overwrite
```

### dart installed

Lista as ferramentas CLI do Dart instaladas globalmente.

```plaintext
dart installed [options]
```

| Opção | Descrição |
| :--- | :--- |
| `-h, --help` | Imprime informações de uso de `dart installed`. |
| `-a, --[no-]all` | Inclui pacotes instalados inativos que não têm executáveis no `PATH`. |

Por exemplo, o comando a seguir lista as ferramentas instaladas ativas:

```console
$ dart installed
```

### dart uninstall

Remove todas as versões instaladas de um pacote
e remove os executáveis dele do `PATH`.

```plaintext
dart uninstall <package> [options]
```

Por exemplo, o comando a seguir remove `package:markdown`:

```console
$ dart uninstall markdown
```

[package descriptor]: /tools/pub/dependencies#package-descriptors
