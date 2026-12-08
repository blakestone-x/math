# Rank 24: ordinary order 16, with the last high-girth seed certified

The [earlier order-16 catalogue](../rank22-o16-complete/README.md) uses the field 5 to mean **no square**, not necessarily exact girth five. Computing the actual girth afresh shows degrees and cycles as expected, with 48 exact-girth-five seeds and one exact-girth-six seed. The prior reading of that field in the rank-24 reduction is corrected here.

For completeness, the catalogue omits two-edge cuts and nontrivial three-edge cuts before reporting these rows. At ordinary girth at least six, neither omission loses an order-16 seed: a smaller shore of a two-edge cut has at most eight vertices and is impossible by the [two-terminal edge-rooted count](../rank22-final-transfers/README.md#ordinary-girth-at-least-six-a-short-shore-is-impossible). With 3-edge connectivity, a smaller shore of a nontrivial three-edge cut has odd order at most seven. At order three or five it already contains too short a cycle by its edge count. At order seven it contains a cubic-to-cubic edge, since its nine links outnumber the at most six incident to terminals. Two levels around that edge would require at least eleven vertices as in the [three-terminal count](../rank24-reduction/README.md#two-equality-forms-of-the-connected-bound), again impossible. Therefore the high-girth rows give an exhaustive domain at order 16.

The unique order-16 high-girth seed is catalogue ID 791. For each of the $\binom{24}{15}=1,307,504$ marked-link assignments, the builder gives a witness with 22 selected endpoints. The independent verifier reconstructs the decorated graph and checks each witness induces a forest admitting a perfect matching. There are no omissions and no search fallback. Lower ordinary girths then follow by the portable square, pentagon and triangle arguments in the [rank-24 reduction](../rank24-reduction/README.md).

```sh
set -eu
g++ -O3 -std=c++20 ../rank22-o16-complete/census.cpp -o census
./census | python3 filter_girth.py > fresh-seeds.txt
cmp high-seeds.txt fresh-seeds.txt
g++ -O3 -std=c++20 verify.cpp -o verify
g++ -O3 -std=c++20 audit.cpp -o audit
python3 replay.py 1 > fresh.ndjson
cmp direct.ndjson fresh.ndjson
```

Receipt SHA-256: `ecefd69d36f2536a1af0aa16d90ce4a959ba75578423701c2dabaf724d441763`.
