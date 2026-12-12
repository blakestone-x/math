# Rank 20: complete ordinary-order-16 short seeds

**Theorem.** Every connected bridgeless simple cubic seed of order 16 has a nine-edge acyclic matching after any 11 distinct edges are subdivided once. This closes one of the remaining ordinary orders in the [rank-20 reduction](../rank20-reduction/README.md), not unrestricted rank 20.

## Exact domain and gates

- For a 2-edge cut, the smaller shore has size 4 or 6, covered by the full internal-coverage caps, or the split is 8+8 and some shore has at most five of the eleven marks, within the cap seven. Use the [portable port refinements](../rank-eighteen-port-refinement.md): their drop-two and drop-one cases now have eight-edge witnesses at [fictitious rank 18](../rank-eighteen-exact-max.md) and [rank 19](../rank-nineteen-exact-max.md), respectively, and gain one.
- In a 3-edge-connected seed, a marked triangle is already handled by the port proof. For an unmarked triangle with unmarked spokes, contract it, add one artificial spoke mark, use the just-proved order-14 twelve-mark theorem, and apply the [absorption lemma](../rank18-sterile-triangle-absorbs-spoke-subdivision.md). A repeated exterior neighbor would violate 3-edge-connectivity. This handles triangle-bearing seeds without assuming anything about triangles after contraction.
- Any nontrivial 3-edge cut in a remaining triangle-free order-16 seed has a smaller shore of order 5 or 7, both within the full internal caps. The residual is precisely the 607 triangle-free cyclically-four-edge-connected connected simple cubic types in the reconstructed exact census, 558 square-bearing and 49 square-free.
- Each residual square is induced, has four distinct exterior neighbors, and has connected outside. Otherwise there is a smaller cut, or a five-side 3-edge cut. The checked 247 square masks remove any marked square edge or opposite marked spokes. The verified [clean pentagon transfer](../rank-eighteen-ordinary-twenty-girth-five.md) is applied only to induced pentagons with distinct exterior ports and connected exterior. It removes two internal marks or an internal marked edge together with any of its three forbidden spokes. These portable transfers drop fictitious rank by two and lift the eight-edge rank-18 witness by one.

The independent count program reconstructs the clean rings from the exact seed list and verifies the fixed-weight conflict count exactly. After these gates, the square-bearing group has 165,279 remaining masks on 11 active seeds. The square-free group has 2,501,122 on four active seeds, including 2,496,144 on the single girth-at-least-six graph. Zero residual masks on a seed means every mask was covered by a proven transfer, not that it was skipped without proof.

All **2,666,401** remaining masks have a direct nine-edge acyclic matching. A separate checker rebuilds the decorated graph for each emitted endpoint mask, verifies its induced graph is a forest, and then independently constructs a perfect matching there by leaf pairing. No fallback or unresolved mask occurred.

## Replay

```sh
g++ -std=c++20 -O3 -Wall -Wextra -pedantic census.cpp -o census
./census > census.txt
python3 gates_count.py
python3 make_scopes.py
g++ -std=c++20 -O3 -Wall -Wextra -pedantic verify_o16_all.cpp -o verify
g++ -std=c++20 -O3 -Wall -Wextra -pedantic audit_o16_all.cpp -o audit
for j in small g6 square; do
  (ulimit -Sv 184320 -t 40; timeout -k 1 50 ./verify "$j"; timeout -k 1 50 ./audit "$j") > "replay-$j.txt"
  cmp "replay-$j.txt" "final-$j.txt"
done
```

The exact gate rows and all endpoint streams are freshly generated. Their binary witness files are not needed in the review branch. The census and conflict table hashes and three exact scope hashes are asserted by the input builder.
