{
  pkgs,
}:

[
  pkgs.coreutils.out # to always accept suggestion of elm-review
  pkgs.nodejs-slim.out # Elm transpile to JavaScript, to execute JavaScript
  pkgs.pnpm # to download dependencies
  pkgs.mask # to execute commands in the maskfile.md
  pkgs.bashInteractive.out # to execute commands in the maskfile.md
  pkgs.git-gamble # to be able to gamble on the tests result
]
