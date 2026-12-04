{
  pkgs,
}:

[
  pkgs.cabal-install # package manager of Haskell
  pkgs.fourmolu # formatter for Haskell source files
  pkgs.hlint.out # linter for Haskell
  pkgs.jq # needed by the script that install the exact versions of dependencies
  pkgs.mask # to execute commands in the maskfile.md
  pkgs.watchexec # to re-execute tests when sources files change
  pkgs.bashInteractive.out # to execute commands in the maskfile.md
  pkgs.git-gamble # to be able to gamble on the tests result
]
