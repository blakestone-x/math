# Finite overlap search notes, 2026-12-23

The table gives upper witnesses. Some of the true minima may be smaller. Each bit in position $i$ (starting at 1) gives membership in $A$. The complement is $B$. All shifts are signed. No modular wrap or nearest-neighbour convention enters the computation. The maximum in column two is attained by the displayed partition. Control cases targeting 1, 1 and 3 at orders 3, 5 and 9 failed to violate the known lower bounds. A first implementation got the second-order swap corrections backward. Small tests exposed this bug, and none of those runs contribute to the table.

The first successful annealing run rediscovered orders 51, 58 and 71. Lo's table predates all three rediscoveries. Independent attempts at the rounded lower bound for 59, 64 and 87 did not produce a witness. The main search consequently targeted an additive-one interval. A failed heuristic attempt rules out no partition.

The search samples transpositions of opposite bits. The score penalizes squared excess over the target across signed shifts and, in some restarts, the number of tight shifts. The number of bits of each colour is preserved. A narrow central region and the ends stay unchanged in some runs. The exploratory code scored only a window of shifts for speed and discarded every candidate failing a full recount. An early truncated-window version indexed beyond the window on long swaps. Those runs were discarded. The data come from the corrected version. Small orders use lexicographic enumeration. At orders 84 and 99 we repeated each bit of the orders 28 and 33 witnesses three times. Final validation ignores the search score and recounts all ordered cross-pairs.

For comparison, close the tabulated upper bounds under three operations. Appending 10 increases the maximum by at most one, since each signed shift acquires at most one new pair. Deleting both endpoints and flipping one surviving bit if necessary also costs at most one. Replacing each bit by $k$ copies multiplies the bound by $k$, since a shift $kq+r$, $0\le r<k$, contributes $(k-r)D(q)+rD(q+1)$, where $D$ is the original signed count. The script iterates these operations to a fixed point over orders up to twice the larger of the last witness order and the last cited order. Its output is a comparison against those inputs and operations only.

The finite comparison uses [A393584](https://oeis.org/A393584), [Orakwue's words](https://oeis.org/A393584/a393584.txt), [Lo v1.7.0](https://doi.org/10.5281/zenodo.25455738), and [flash631's 2026-12-01 submission](https://github.com/Okidoki9903/unsolved-science/pull/3700). The latter already reports $M(63)=25$. A GitHub search for `"A393584" is:pr` located it even though searching READMEs alone did not. The [nixhound submission](https://github.com/Okidoki9903/unsolved-science/pull/3993) also treats 58 and 71. The [fractional approximation result](https://github.com/Okidoki9903/unsolved-science/pull/3730) permits nonbinary heights. The [finite error submission](https://github.com/vincentkoc/solved-conjectures/pull/1324) gives a substantially larger additive error valid for all orders.

Other checks on 2026-12-23 included the 68 DataCite titles matching `"minimum overlap" "Erdős"`, all five DataCite results for `A393584` (versions of Lo's work), GitHub searches `"M(55)" "minimum overlap" in:readme` and `"M(97)" "minimum overlap" in:readme`, and arXiv metadata for `"minimum overlap problem"`. No matching additive-one table was located. Absence from these searches cannot establish priority. Access to the original Erdős forum and the Zenodo search API returned HTTP 403.

The final file covers every order through 96 and 19 additional orders through 121. The six gaps are 97, 105, 110, 115, 118 and 120. Nine near misses at order 97 had exactly one signed lag at 39 and all other lags at most 38. This supplies no exclusion of 38. The strict comparison improvements occur at 11 orders through 96 and 21 orders overall. Their largest gain is two at each of 89, 109 and 119.

## Optional search replay

[search.cpp](search.cpp) preserves the fast search used for larger orders. It requires an x86 CPU with AVX-512BW and AVX-512VNNI. No such hardware is needed to verify the saved words. A test run was

```sh
g++ -O3 -march=native search.cpp -o search
./search 25 10 100 3791
```

The arguments are order, target, restarts and seed. A printed score of zero is a candidate for recounting because the optimization uses a restricted shift window. The fully checked maximum is obtained by the independent pair-count script. A trial with palindrome constraints failed to improve the missing orders. The quick way to reproduce the proof is to check the saved witnesses. The next unresolved search target here is $M(97)\le38$.
