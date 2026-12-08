# Rank 26: ordinary order 16

There is only one possible ordinary-girth-at-least-six seed, as independently audited in the [rank-24 order-16 proof](../rank24-o16/README.md). This packet gives a twelve-edge acyclic matching after every one of its $\binom{24}{17}=346,104$ possible decorations. Endpoints use independent 64-bit reconstruction and all pass the literal induced forest and perfect leaf-pairing audit. There was no fallback. The [rank-26 structural proof](../rank26-reduction/README.md) applies the portable transfers to lower ordinary girths and triangles, so together these cases finish ordinary order 16.

```sh
set -eu
g++ -O3 -std=c++20 verify.cpp -o verify
g++ -O3 -std=c++20 audit.cpp -o audit
python3 replay.py 1 > fresh.ndjson
cmp direct.ndjson fresh.ndjson
```

Receipt SHA-256: `b26d018017e0ee43141c7cf48d5c100ff8d0a05b374057811a7887dc9b8e0a81`.
