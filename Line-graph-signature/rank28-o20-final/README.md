# Rank 28: complete ordinary order 20

For every connected simple cubic seed of ordinary order 20 and girth at least six, after any seventeen distinct links are subdivided once there is an acyclic matching of size thirteen. The deterministic [order-20 BFS census](../rank26-o20-final/README.md) reproduces 32 canonical higher-girth seed types. Each has exactly $\binom{30}{17}=119,759,850$ marking configurations.

For the first uncovered marking, the checker constructs thirteen explicit matching edges and records a cube of sufficient positive and negative literals. The independent checker reconstructs the universal endpoint superforest on all 26 endpoints and checks the explicit matching. It initializes its own complete weight-seventeen bitmap in reversed mask coordinates; it verifies the number of newly covered markings for every cube, requires the initiating marking to be initially uncovered, and requires the entire bitmap to be cleared. The result is distinct-union coverage, not a sum of possibly overlapping cube cardinalities.

| Canonical seed types | Distinct seed-mark instances | Independently audited matching cubes |
|---:|---:|---:|
| 32 | 3,832,315,200 | 19,565,651 |

Any initial greedy misses were resolved by the complete matching search before the witness was recorded. The retained canonical ledger lists each seed's exact-coverage transcript, independent-audit transcript and full witness-stream digest. Ledger SHA-256: `a57fe88476ad246877eb8d9543667b878f82e0fe2a629c9aefe21d9af7686633`.

```sh
set -eu
g++ -O3 -std=c++20 cubes.cpp -o cubes
g++ -O3 -std=c++20 audit-reverse.cpp -o audit-reverse
python3 run_full.py 0 32 fresh-result > fresh.ndjson
cmp full.ndjson fresh.ndjson
```

Use a fresh output directory on a volume with room for the transient witness archives. Lower ordinary girths and triangle cases use the transfers in the [main rank-28 proof](../rank-twenty-eight-exact-max.md).
