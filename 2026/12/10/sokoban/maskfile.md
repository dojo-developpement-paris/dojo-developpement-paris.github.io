# Commands

## start

```sh
pnpm start
```

## test

```sh
pnpm test
```

### test watch

```sh
pnpm test --watch
```

## lint

```sh
yes | elm-review --fix
```

## format

```sh
elm-format --yes src/ tests/
```

## update

```bash
set -o errexit -o nounset -o pipefail -o errtrace

nix flake update
direnv exec . \
    pnpm update --latest
direnv exec . \
    elm-json upgrade --unsafe --yes
pushd "./review"
direnv exec . \
    elm-json upgrade --unsafe --yes
```

---

<!-- markdownlint-disable-next-line MD045 @IGNORE:APOS_SPACE_CONTRACTION@ -->
This folder has been set up from the [`nix-sandboxes`'s template ![](https://img.shields.io/gitlab/stars/pinage404/nix-sandboxes?style=social)](https://nix-sandboxes.is-cool.dev)
