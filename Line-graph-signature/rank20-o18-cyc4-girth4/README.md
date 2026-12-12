# Rank 20: exact-girth-four, cyclically-four-edge-connected order-18 seeds

Let a simple cyclically-four-edge-connected cubic graph on 18 vertices have girth exactly four. After any ten distinct links are subdivided once, the resulting graph has a nine-edge acyclic matching. This proves only this order-18 cut and girth class. In particular it does not certify nontrivial 9+9 three-edge cuts or smaller-mark/other-rank variants.

The [pinned order-18 smoothing catalogue](../rank18-o18-smoothing-child-catalogue/README.md) independently gives all 5,646 simple cyclically-four-edge-connected square-bearing cores. Each square is induced with four distinct neighbors outside and connected exterior: a chord would give a smaller cut, a repeated neighbor a five-side nontrivial cut, and two exterior components would each need at least three spokes. Thus the [portable square comparison](../rank-eighteen-port-refinement.md) handles internal marks and opposite marked spokes. The [clean pentagon comparison](../rank-eighteen-ordinary-twenty-girth-five.md) is used only on an induced ring with distinct exterior neighbors and connected exterior. It handles two internal marks or any one internal mark plus one of the certified three spoke positions. Both comparisons drop fictitious rank by two, take the [eight-edge rank-18 unit witness](../rank-eighteen-exact-max.md), and lift by at least one.

The independent conflict-graph recurrence counts 1,015,362,024 masks after square gates and exactly **8,524,084** after both gates, with 727 active seeds. All retained masks are directly matched. The solver emits each valid mask in increasing numerical order with its 18 selected endpoints. A separate verifier checks the exact per-seed count, strict order, cardinality and mask predicates to rule out gaps and repetitions. It rebuilds each marked graph, checks the induced endpoint graph is a forest, and then independently finds a perfect matching by leaf pairing. No fallback was needed.

## Replay

Set `CATALOGUE` to the pinned `smoothing-child-complete-final.txt` from the linked catalogue certificate. The input builder verifies its exact SHA-256, extracts all 5,646 girth-four rows, and independently reconstructs the 14 disjoint scopes.

```sh
python3 make_inputs.py "$CATALOGUE"
python3 gates_count.py > fresh-projection.txt
cmp fresh-projection.txt projection.txt
python3 make_inputs.py "$CATALOGUE" scopes > run-args.tsv
g++ -std=c++20 -O3 -Wall -Wextra -pedantic verify.cpp -o verify
g++ -std=c++20 -O3 -Wall -Wextra -pedantic audit.cpp -o audit
while IFS="$(printf '\t')" read -r j a b q; do
  (ulimit -Sv 184320 -t 40; timeout -k 1 50 ./verify "$j" "$a" "$b" "$q"; timeout -k 1 50 ./audit "$j" "$a" "$b" "$q") > "fresh-$j.txt"
  cmp "fresh-$j.txt" "result-$j.txt"
done < run-args.tsv
sha256sum -c receipts-SHA.txt
```

Files `endpoints-*.bin` are regenerated. Their deterministic hashes in the receipt manifest use little-endian native 32-bit mask pairs. The correctness audit does not rely only on those hashes.
