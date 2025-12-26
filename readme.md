## Reproducer for GHC #26682

This repository contains a reproducer for [GHC ticket #26682](https://gitlab.haskell.org/ghc/ghc/-/issues/26682).

To reproduce, run

```sh
ghc TestConvQuickCheck.hs -O1 -fspecialise-aggressively
```

with a recent-enough GHC (>= 9.14).
