# Rank 20: all cyclically-four-edge-connected order-18 seeds of girth at least five

Every simple cyclically-four-edge-connected cubic graph of order 18 and girth at least five admits a nine-edge acyclic matching after any ten distinct seed links are subdivided once. Combined with the [exact-girth-four theorem](../rank20-o18-cyc4-girth4/README.md), this covers the entire triangle-free cyclically-four-edge-connected order-18 short-chain class. It does not cover the outstanding order-18 nontrivial-cut case or unrestricted rank 20.

## Coverage

The exact generator is based on the independently verified [rank-18 order-18 cubic census](../rank-eighteen-ordinary-eighteen.md), and finds all 455 connected simple cubic order-18 seeds of girth at least five. It separately deletes every edge subset of sizes one, two and three to retain the 454 cyclically-four-edge-connected types: 449 of exact girth five and five of girth at least six. This agrees with the pinned [smoothing-child high-girth census](../rank18-o18-smoothing-child-catalogue/README.md).

The [clean pentagon transfer](../rank-eighteen-ordinary-twenty-girth-five.md) now uses the stronger [rank-18 eight-edge unit theorem](../rank-eighteen-exact-max.md) after its rank drop of two. It disposes of the discarded patterns. The exact conflict-graph recurrence gives **6,106,448** retained masks in girth five. The five higher-girth graphs are treated without any mark filtering, giving **42,181,425** masks. A total of **48,287,873** explicit endpoint forests independently passed the leaf-pairing verification.

For exact coverage, each retained mask is assigned by its one, two, or three largest marked edge indices. Distinct prefixes are disjoint, with no shorter selected prefix also used as an ancestor. A separate exact recurrence reproduces every prefix count and their sums for every seed. The verifier reconstructs each decorated graph from a recorded mark mask and checks strict order within its prefix, all input predicates, the induced forest edge count, and the existence of a perfect matching on the 18 endpoints (by independent exact leaf pairing). The 69 bounded selectors exhaust the disjoint scopes with no fallback.

## Replay

```sh
g++ -std=c++20 -O3 -Wall -Wextra -pedantic census.cpp -o census
./census > census.txt
python3 gates_count.py
python3 make.py .
python3 audit_plan.py .
g++ -std=c++20 -O3 -Wall -Wextra -pedantic verify.cpp -o verify
g++ -std=c++20 -O3 -Wall -Wextra -pedantic audit.cpp -o audit
python3 - <<'PY' > args.txt
import json
for j,g,n,q,h in json.load(open('plan.json')):
    print(j,n,q)
PY
while read -r j n q; do
  (ulimit -Sv 184320 -t 40; timeout -k 1 50 ./verify "$j" "$n" "$q"; timeout -k 1 50 ./audit "$j" "$n" "$q") > "result-$j.txt"
done < args.txt
sha256sum -c combined-receipts-SHA.txt
for j in $(seq 0 68); do cat "result-$j.txt"; done > fresh-results.txt
cmp fresh-results.txt combined-results.txt
```

Keep assertions enabled. The binary outputs are regenerated; the hashes refer to little-endian native 32-bit mask/endpoint pairs. The plan SHA-256 is `4c208cdd1c8093c208141af0ae7f93f0fe32a902b9820aac7bbe5c72ccd0ca70` and the combined receipt list SHA-256 is `ea8e8167bcf396c4976908cdba8596a0f0407a89489498fe2a4927897e0b4e29`.
