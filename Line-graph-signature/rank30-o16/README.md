# Rank 30: complete ordinary order 16

The [girth audit](../rank24-o16/README.md) authenticates the unique ordinary-girth-at-least-six cubic order-16 seed, ID 791. This packet verifies a fourteen-edge acyclic matching after each of the $\binom{24}{21}=2,024$ ways to mark and subdivide twenty-one distinct seed links. An independent program literally reconstructs all 2,024 endpoint-induced graphs and proves that each is a forest with a perfect matching. No fallback was needed.

```sh
set -eu
g++ -O3 -std=c++20 verify.cpp -o verify
g++ -O3 -std=c++20 audit.cpp -o audit
python3 replay.py 1 > fresh.ndjson
cmp direct.ndjson fresh.ndjson
```

Receipt SHA-256: `517190006f0f4024557f1a0bb582c3ba3c82f5e0d45fd70a344cb09d07097ad7`. The [portable switches](../rank30-reduction/README.md) handle all smaller girths, since a sterile triangle would require at least six unmarked links and this order has only three.
