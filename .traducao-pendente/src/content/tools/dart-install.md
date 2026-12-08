---
ia-translate: true
title: dart install
description: Instalar ferramentas CLI Dart para uso global.
---

:::version-note
<<<<<<< pt
O suporte para `dart install` foi introduzido no Dart 3.10.
||||||| base_en
Support for `dart install` was introduced in Dart 3.10.
=======
Dart 3.10 introduced `dart install`.
Dart 3.12 introduced `@<descriptor>` package descriptor syntax.
>>>>>>> new_en
:::

<<<<<<< pt
O comando `dart install` instala ferramentas CLI Dart para uso global.
É uma alternativa mais recente ao `dart pub global activate`.
||||||| base_en
The `dart install` command installs Dart CLI tools for global use.
It is a newer alternative to `dart pub global activate`.
=======
The `dart install` command compiles and installs Dart CLI tools
for global use as standalone native executables.
It replaces the legacy `dart pub global activate` command.
>>>>>>> new_en

<<<<<<< pt
## Instalar um pacote {:#install-a-package}

Existem algumas maneiras de instalar um pacote. Para saber mais,
consulte as seções a seguir.

### Instalar um pacote geral {:#install-a-general-package}

O seguinte comando instala todos os executáveis especificados na
seção [executables][] do `pubspec.yaml` de um pacote no
PATH.

```console
$ dart install [arguments] <package> [version-constraint]
```

Por exemplo:
||||||| base_en
## Install a package

There are a few ways to install a package. To learn more,
see the following sections.

### Install a general package

The following command installs all executables specified in
a package's `pubspec.yaml` [executables][] section on the
PATH.

```console
$ dart install [arguments] <package> [version-constraint]
```

For example:
=======
To run an executable from a remote package without installing it globally,
use [`dart run <package>@`][remote-run] instead.
>>>>>>> new_en

<<<<<<< pt
```console
$ dart install markdown
```

### Instalar um pacote do pub.dev {:#install-a-pub-dev-package}
||||||| base_en
```console
$ dart install markdown
```

### Install a pub.dev package
=======
[remote-run]: /tools/dart-run#run-an-executable-from-a-remote-package
>>>>>>> new_en

<<<<<<< pt
O seguinte comando especifica um pacote no site pub.dev
para instalar.
||||||| base_en
The following command specifies a package on the pub.dev
site to install.
=======
<FragmentTarget id="install-a-general-package" />
>>>>>>> new_en

## Install a package

<<<<<<< pt
Por exemplo:
||||||| base_en
For example:
=======
To install a package, pass its name and an optional [package descriptor][]
after an `@` symbol:
>>>>>>> new_en

```plaintext
dart install <package>[@<descriptor>] [options]
```

<<<<<<< pt
### Instalar um pacote Git {:#install-a-git-package}

Os seguintes comandos podem ser usados para instalar um pacote
em um repositório Git.
||||||| base_en
### Install a Git package

The following commands can both be used to install a package
in a Git repository.
=======
This command compiles every executable declared in the package's
`pubspec.yaml` [`executables`][] section and places installed executables
in your [`$DART_DATA_HOME/install/bin` directory](#add-installed-tools-to-your-path).
If the same package is already installed,
`dart install` replaces the previous installation.
>>>>>>> new_en

[`executables`]: /tools/pub/pubspec#executables

<<<<<<< pt
O seguinte exemplo instala o pacote `async_await` do
[GitHub][]:
||||||| base_en
The following example installs the `async_await` package from
[GitHub][]:
=======
<FragmentTarget id="install-a-pubdev-package" />
>>>>>>> new_en

### Install from pub.dev

<<<<<<< pt
Pub espera encontrar o pacote na raiz do repositório Git.
Para especificar um local diferente, use a opção `--git-path` com
um caminho relativo à raiz do repositório:
||||||| base_en
Pub expects to find the package in the root of the Git repository.
To specify a different location, use the `--git-path` option with
a path relative to the repository root:
=======
To install the latest compatible stable release of a package from [pub.dev][],
pass the package name:
>>>>>>> new_en

```console
$ dart install markdown
```

<<<<<<< pt
Pub usa o branch padrão do repositório Git. Para especificar um
branch ou commit diferente, use a opção `--git-ref`:
||||||| base_en
Pub uses the default branch of the Git repository. To specify a
different branch or commit, use the `--git-ref` option:
=======
To target a specific version or version constraint,
append `@` followed by a [version constraint][].
Double-quote constraints that contain spaces or shell operators
such as `^`, `<`, or `>`:
>>>>>>> new_en

```console
$ dart install "markdown@^7.0.0"
$ dart install "markdown@>=7.0.0 <8.0.0"
```

<<<<<<< pt
## Referência de comandos {:#command-reference}

Os seguintes comandos são úteis para instalar,
desinstalar e verificar o estado de instalação de uma
ferramenta CLI Dart.
||||||| base_en
## Command reference

The following commands are useful for installing,
uninstalling, and checking the install state of a
Dart CLI tool.
=======
[pub.dev]: {{site.pub}}
[version constraint]: /tools/pub/dependencies#version-constraints
>>>>>>> new_en

### Install from a custom package server

<<<<<<< pt
Instala um pacote para Dart.
||||||| base_en
Installs a package for Dart.
=======
To install a package from a custom package repository,
pass a hosted [package descriptor][] in flow-style YAML.
Double-quote YAML descriptors so your shell passes them as a single argument
across macOS, Linux, and Windows:
>>>>>>> new_en

```console
$ dart install "my_package@{hosted: https://dart-packages.example.com, version: ^1.0.0}"
```

<<<<<<< pt
| Argumentos             | Descrição                                                                                              |
| :--------------------- | :----------------------------------------------------------------------------------------------------- |
| **`--git-path`**       | Caminho do pacote git dentro do repositório. Isso se aplica apenas ao usar uma URL git para `<package>`. |
| **`--git-ref`**        | O branch ou commit git específico a recuperar. Isso se aplica apenas ao usar uma URL git para `<package>`. |
| **`--overwrite`**      | Permite sobrescrever executáveis de outros pacotes que tenham o mesmo nome.                            |
| **`-u, --hosted-url`** | Uma URL de servidor pub personalizada para o pacote. Isso se aplica apenas ao usar um nome de pacote para `<package>`.  |

No exemplo a seguir, o pacote markdown é instalado
sem argumentos ou restrições de versão:

```console
$ dart install markdown
```
||||||| base_en
| Arguments              | Description                                                                                            |
| :--------------------- | :----------------------------------------------------------------------------------------------------- |
| **`--git-path`**       | Path of the git package within the repository. This only applies when using a git URL for `<package>`. |
| **`--git-ref`**        | The specific git branch or commit to retrieve. This only applies when using a git URL for `<package>`. |
| **`--overwrite`**      | Allows overwriting executables from other packages that have the same name.                            |
| **`-u, --hosted-url`** | A custom pub server URL for the package. This only applies when using a package name for `<package>`.  |

In the following example, the markdown package is installed
with no arguments or version constraints:

```console
$ dart install markdown
```
=======
<FragmentTarget id="install-a-git-package" />
>>>>>>> new_en

### Install from a Git repository

<<<<<<< pt
Desinstalar um pacote para Dart.
||||||| base_en
Uninstall a package for Dart.
=======
To install a package hosted in a Git repository,
pass a Git [package descriptor][]:
>>>>>>> new_en

```console
$ dart install "my_package@{git: https://git.example.com/example_org/my_package.git}"
```

<<<<<<< pt
Por exemplo:
||||||| base_en
For example:
=======
To target a specific branch, tag, commit, or subdirectory,
include `ref` or `path` keys in the descriptor:
>>>>>>> new_en

```console
$ dart install "my_package@{git: {url: https://git.example.com/example_org/my_repo.git, ref: main, path: pkgs/my_package}}"
```

### Install from a local path

<<<<<<< pt
Verificar quais pacotes estão instalados
||||||| base_en
Check which packages are installed
=======
To install a package from a local directory on your machine,
pass a path [package descriptor][]:
>>>>>>> new_en

```console
$ dart install "my_package@{path: ../my_package}"
```

<<<<<<< pt
## Opções para o comando dart install {:#options-for-the-dart-install-command}

Essas opções podem ser usadas para o comando `dart install`.
Para opções que se aplicam a todos os comandos pub, consulte
[Global options][].

### -h, --help
||||||| base_en
## Options for the dart install command

These options can be use for the `dart install` command.
For options that apply to all pub commands, see
[Global options][].

### -h, --help
=======
:::note
Dart 3.12 introduced `@<descriptor>` syntax to align `dart install`
with `dart run`, `dart pub add`, and `dart pub unpack`.
Older positional forms and flags
(`--git-path`, `--git-ref`, `--hosted-url`, and space-separated
version constraints) remain accepted for backward compatibility,
but prefer `@<descriptor>` for new commands and scripts.
:::
>>>>>>> new_en

<<<<<<< pt
Use a opção `-h` ou `--help` para obter ajuda para um comando específico.
Por exemplo, os seguintes comandos produzem uma visão geral e lista
de argumentos disponíveis para `dart install`:
||||||| base_en
Use the `-h` or `--help` option to get help for a specific command.
For example, the following commands produce an overview and list
of arguments available to `dart install`:
=======
## Add installed tools to your PATH
>>>>>>> new_en

`dart install` places installed executables in `$DART_DATA_HOME/install/bin`.
When `DART_DATA_HOME` isn't set,
Dart uses the following default directories:

| Platform | Default path |
| :--- | :--- |
| **macOS** | `$HOME/Library/Application Support/Dart/install/bin` |
| **Linux** | `$HOME/.local/state/Dart/install/bin` (or `$XDG_STATE_HOME/Dart/install/bin`) |
| **Windows** | `%LOCALAPPDATA%\Dart\install\bin` |

Add this directory to your `PATH` environment variable
so you can run installed executables by name from any directory.

<<<<<<< pt
Use a opção `--git-path` para especificar o caminho do
pacote no repositório Git.
||||||| base_en
Use the `--git-path` option to specify the path of the
package in the Git repository.
=======
On macOS, add the following line to your shell configuration file
(such as `~/.zshrc`):
>>>>>>> new_en

```bash
export PATH="$HOME/Library/Application Support/Dart/install/bin:$PATH"
```

<<<<<<< pt
Por exemplo:
||||||| base_en
For example:
=======
On Linux, add the following line to your shell configuration file
(such as `~/.bashrc` or `~/.zshrc`):
>>>>>>> new_en

```bash
export PATH="$HOME/.local/state/Dart/install/bin:$PATH"
```

On Windows, add `%LOCALAPPDATA%\Dart\install\bin` to your user `Path`
environment variable.

<<<<<<< pt
Use a opção `--git-ref` para especificar o branch ou commit Git
a ser recuperado.
||||||| base_en
Use the `--git-ref` option to specify the Git branch or commit
to be retrieved.
=======
:::tip Avoid shadowing from legacy `pub global` executables
Place the `dart install` `bin` directory ahead of your pub cache `bin`
directory on `PATH`, or remove legacy activations by running
`dart pub global deactivate <package>`.
:::
>>>>>>> new_en

## Command reference

<<<<<<< pt
Por exemplo:
||||||| base_en
For example:
=======
Use the following commands to install, inspect,
and remove global Dart CLI tools.
Run `dart help` to view global options that apply to all `dart` commands.
>>>>>>> new_en

<FragmentTarget id="options-for-the-dart-install-command" />
<FragmentTarget id="overwrite" />

### dart install

<<<<<<< pt
Use a opção `--overwrite` para sobrescrever quaisquer
executáveis globais previamente instalados com o mesmo nome. Se você não especificar
esta flag, o executável preexistente não será substituído.
||||||| base_en
Use the `--overwrite` option to overwrite any previously
installed global executables with the same name. If you don't specify
this flag, the preexisting executable will not be replaced.
=======
Installs or upgrades a Dart CLI tool for global use.
>>>>>>> new_en

```plaintext
dart install <package>[@<descriptor>] [options]
```

<<<<<<< pt
Por exemplo:
||||||| base_en
For example:
=======
| Option | Description |
| :--- | :--- |
| `-h, --help` | Prints usage information for `dart install`. |
| `--overwrite` | Overwrites executables with the same name installed by other packages. |

For example, the following command installs `package:markdown`
and overwrites any conflicting executable from another package:
>>>>>>> new_en

```console
$ dart install markdown --overwrite
```

<<<<<<< pt
### --hosted-url

Use a opção `--hosted-url` para especificar uma URL de servidor pub
personalizada para o pacote. Isso se aplica apenas ao usar um nome de pacote
para `<package>`.

```console
$ dart install --hosted-url <url>
```
||||||| base_en
### --hosted-url

Use the `--hosted-url` option to specify a custom pub server
URL for the package. This only applies when using a package name
for `<package>`.

```console
$ dart install --hosted-url <url>
```
=======
### dart installed
>>>>>>> new_en

<<<<<<< pt
Por exemplo:
||||||| base_en
For example:
=======
Lists globally installed Dart CLI tools.
>>>>>>> new_en

```plaintext
dart installed [options]
```

| Option | Description |
| :--- | :--- |
| `-h, --help` | Prints usage information for `dart installed`. |
| `-a, --[no-]all` | Includes inactive installed packages that have no executables on `PATH`. |

<<<<<<< pt
Use a opção `version-constraint` para especificar uma versão específica
do pacote.
||||||| base_en
Use the `version-constraint` option to specify a specific version
of the package.
=======
For example, the following command lists active installed tools:
>>>>>>> new_en

```console
$ dart installed
```

<<<<<<< pt
Por exemplo, o seguinte comando
puxa a versão 0.6.0 do pacote `markdown`:
||||||| base_en
For example, the following command
pulls the 0.6.0 version of the `markdown` package:
=======
### dart uninstall
>>>>>>> new_en

Deletes all installed versions of a package
and removes its executables from `PATH`.

```plaintext
dart uninstall <package> [options]
```

<<<<<<< pt
Se você especificar um intervalo, pub escolhe a melhor versão que atende essa
restrição. Por exemplo:
||||||| base_en
If you specify a range, pub picks the best version that meets that
constraint. For example:
=======
For example, the following command removes `package:markdown`:
>>>>>>> new_en

```console
$ dart uninstall markdown
```

[package descriptor]: /tools/pub/dependencies#package-descriptors
