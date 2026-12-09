# Eulerian matrix square: exact contiguous certificate through row 1250

The [exact GMP verifier](verify_square_windows.cpp) from the [previous batch](exact-window-verifier.md) certifies every row from 1121 to 1250. The earlier certificates span rows 1–1120; thus all rows **1–1250** have a simple root at zero and all their other roots simple and negative. This extension certifies 153,985 further negative roots; the complete finite range contains 780,625 negative roots.

```sh
g++ -O3 -fopenmp verify_square_windows.cpp -lgmpxx -lgmp -o verify_square_windows
OMP_NUM_THREADS=4 ./verify_square_windows 1121 1250
```

The [replay](exact-window-gmp-replay-1121-1250.txt) uses exact coefficient formation and an integer sign certificate. It contains 406,504 exact sign samples and zero full-Horner fallbacks. In the sample ordering heuristic, no coefficient approximation can itself certify a root. The general all-degree assertion is not made: the finite check and the [effective high-edge result](effective-modules.md) do not cover the full gap to [eventual real-rootedness](eventual-real-rootedness.md).
