# ELM with formatting, linting and test

## Setup

### Automatic installation

Prefer this method for **better reproducibility**

<details name="installation">
<summary>Toggle instructions</summary>

Requirements :

* Install [Nix](https://nixos.org/download/#download-nix-accordion) package manager : to install dependencies (NixOS is not required)
* Install [DirEnv](https://direnv.net) : to install dependencies and set environment variables
* Install [Git](https://git-scm.com) : to init the repository and commit the changes

Then execute :

```sh
NIX_CONFIG="extra-experimental-features = flakes nix-command" \
nix run "gitlab:pinage404/nix-sandboxes#v2" -- init --sandbox elm --path ./new_project
```

</details>

### Dev Containers installation

Prefer this method if you want to **isolate the file system**

<details name="installation">
<summary>Toggle instructions</summary>

Requirements :

* Verify that your [editor support Dev Containers](https://containers.dev/supporting#editors)

Steps :

1. [Download the folder](https://gitlab.com/pinage404/nix-sandboxes/-/archive/main/nix-sandboxes-main.zip?ref_type=heads&path=elm)

    ```sh
    curl "https://gitlab.com/pinage404/nix-sandboxes/-/archive/main/nix-sandboxes-main.zip?ref_type=heads&path=elm" --output=elm.zip
    ```

1. Extract the archive

    ```sh
    unzip elm.zip
    ```

1. Open the folder with your editor

    ```sh
    ${EDITOR:-echo '$EDITOR environment variable is not settled, open manually'} ./nix-sandboxes-main-elm/elm
    ```

1. Follow instruction of [your editor to open Dev Container](https://containers.dev/supporting#editors)

Note :
this installation method will download dependencies in a container ;
this is less optimal than the automatic installation
which share same dependencies across projects

</details>

### Manual installation

Prefer this method if you **can't use Nix** and **can't use Dev Containers**

You need to **know how to install dependencies** with compatible versions using your own package manager

<details name="installation">
<summary>Toggle instructions</summary>

It is also possible to copy files and install everything necessary manually

But reproducibility cannot be guaranteed because you might install other software versions with compatibility issues

1. [Download the folder](https://gitlab.com/pinage404/nix-sandboxes/-/archive/main/nix-sandboxes-main.zip?ref_type=heads&path=elm)

    ```sh
    curl "https://gitlab.com/pinage404/nix-sandboxes/-/archive/main/nix-sandboxes-main.zip?ref_type=heads&path=elm" --output=elm.zip
    ```

1. Extract the archive

    ```sh
    unzip elm.zip
    ```

1. Open the folder

    ```sh
    cd ./nix-sandboxes-main-elm/elm
    ```

1. Install every dependency with your package manager (Brew, APT, Mise, Chocolatey...) from the file [`.config/nix/shells/default/packages.nix`](.config/nix/shells/default/packages.nix)
1. Run the tests

    ```sh
    mask test
    ```

</details>

## Commands

[Available commands](./maskfile.md)

Or just execute

```sh
mask help
```

## Useful links

[Elm](https://elm-lang.org) language

[NodeJS](https://nodejs.org) JavaScript runtime to execute commande line tools

[elm-json](https://github.com/zwilias/elm-json) package manager

[elm-format](https://github.com/avh4/elm-format) formatter

[elm-review](https://github.com/jfmengels/elm-review) linter

[elm-test-rs](https://github.com/mpizenberg/elm-test-rs) test runner

[Learn Elm in Y Minutes](https://learnxinyminutes.com/docs/elm/)

[Search for a package with Packages search](https://package.elm-lang.org)

[Awesome Elm](https://github.com/sporto/awesome-elm#readme)

---

<!-- @IGNORE:APOS_SPACE_CONTRACTION@ -->
This folder has been set up from the [`nix-sandboxes`'s template ![](https://img.shields.io/gitlab/stars/pinage404/nix-sandboxes?style=social)](https://nix-sandboxes.is-cool.dev) ;
[Read the code on GitLab](https://gitlab.com/pinage404/nix-sandboxes/-/tree/main/elm)
