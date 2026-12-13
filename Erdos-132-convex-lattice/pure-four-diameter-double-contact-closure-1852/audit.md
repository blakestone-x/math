# Independent review of 1852: five marks on a matched octagon

**Verdict: PASS** for the local theorem as stated and the application to the four-edge class in 1848. No assertion about the remaining 41 nonpure words (243 labels), other gaps or all nineteen-point sets. This is an internal review, not peer review or formal verification.

## Frozen source

```text
042609bbf4ca35368bb35751eea0cdeaa1753f27c70a2778c740931c99b57145  theorem.md
e9d59e6d6862630d9978728adce7ebd55e2487a56bb4b9f7f0a949b7b99444de  masks.py
4b4b40d7bad908f3461b68058bec5364a89df0fd722c26a0d4a56fcae5fc5bc0  turns.cpp
f98b90e14af2ee9a0b30c229ce40b933b0df17704dcb5cf0bc1931d74c856d01  replay.txt
```

## Scope and geometric reconstruction

* The 1803 local theorem uses the identical ten-site minimum, mutual low distances, upper bound one to each diameter endpoint, four disjoint diameters only, exactly five marks, seven low slots, factor-two palette and weak gap. It bounds doubles by four. Its strict convexity, step-four diameters, clockwise right junctions, $p<.172$ and pairwise contact rules apply without assuming full support or hull status. Four distinct doubles must be actual junctions in its 15 joint orbits.
* I independently expanded all 15 source rows from 1803's replay under the full dihedral group: 216 labels, no orbit overlap, with the stated orbit sizes. The supplied readings are genuine signed cyclic permutations. On all six-letter restrictions the only diameters are BF/PQ/YA and the marks are BQ/PF plus exactly BY or AF. Required junction pairs are occupied and low. In modes 3 and 4, the additional KY junction has no second support among those six and precedes YF clockwise. With the two other selected junctions it leaves at least seven further sites. These are precisely the hypotheses and offset charts of 1841, not its global census. In mode 1, position 3 has only the mark to A among the selected six; its diameter partner is outside them. It is not a support of X or Z. Counts are 4,2,4,5 in modes 0,1,3,4 respectively.
* For modes 0 and 1, strict clockwise convexity puts F and Q on the same side of BP. The equal cross marks and opposite diameters interchange the two distances to B,P, giving reflected points and $D^2=1+ab$. At F, A precedes B among the clockwise rays, and at A, Y precedes F and W precedes Y. All compared rays lie inside the corresponding strict vertex angle. Thus the three parametrized turns are positive, with normalized chord at most one since the opposite squared distance is $(D-1)^2+D s^2<1$. Expanding gives the programmed A and Y−F. The right intersection for U,V has perpendicular component $-J(V-U)\ell(r)/r$, so the A,B and Y,F junctions use $+JA$ and $+J(Y-F)$, and F,Q gives the upper intersection on the vertical through $x=a/2$. The six selected letters give nine low pairs, X adds four and Z adds five including X. In mode 1 the seventh letter adds seven lows including both X and Z; no bound from it is needed on further sites in completion.
* 1848's weak-gap four-edge application supplies precisely five internal marks, a doubly marked inactive hull vertex and three nonvertex doubles. All eleven further sites are mutually low, and at most one from the endpoints. The weak lower bound on $m$ follows by completing the square in $p\le m^2+\sqrt3m$. I matched the pure rows directly to the 1803 source: 15 words, 61 labels. No test on unrecorded contacts is imported from 1803/1841. I relied on the stated earlier results after checking their hypotheses, not a fresh audit of all antecedent interval searches.

## Exclusion logic

Closed intervals have scale $2^{-34}$. The signed shifts have the required floor behavior under C++20. Their negated version gives ceilings. Each stored endpoint stays within $2^{61}$ by the bounds/assertions, so ordinary signed sums and differences fit, products fit in signed 128 bits, and integer-corrected roots cover the radicals. Division denominators are strictly positive. Clipping $x,z$ is licensed by the palette floor and the low condition. Every clipped junction and possible completion point lies within one of the origin B, so clipping coordinates into $[-2,2]$ is safe. No floating evaluation decides the sign of a final proof predicate.

The low interval test rejects only failures of necessary bounds. A strict-order walk of seven edges forces eight ranks; the bit loop starts with one edge and extends it six times. For a strict comparison the upper squared value of the smaller interval times $4^k$ strictly below the lower squared value of the larger forces at least $k+1$ rank steps. All rank updates only raise necessary lower bounds; graph state is fresh per primary box and copied into each extension. The weak lower bound need not be checked again on extra slots for soundness.

Greedy disjoint intervals require distinct low ranks in order. At seven the intervals enclose all ranks, including the least low square in the first. X,Z are distinct further sites. Every remaining further site has low distances to both; all ordered radius choices, repetitions and both signs are included. A zero radicand is retained. A surviving box of squared diagonal strictly below the first lower endpoint holds at most one further site, and overlaps between boxes only weaken rejection. The six endpoint checks allow one. There are at least eight further sites besides X,Z even in mode 1. A primary rejection by extension requires failure on both halves through every level. Primary rectangles cover the full parameter ranges, with zero unresolved leaves.

## Replays and independent tests

Optimized GCC C++20 and GCC with undefined-behavior sanitizer and non-recovering errors both returned the exact replay SHA-256 shown above. As separate checks:

* cross.py reconstructs the dihedral cover and tests the output assignments directly against the 1803 and 1848 replay rows without importing the selector. It checks the turn formulas on 2,500 rational tuples using repeated complex squaring, 7,500 right-junction signs and unit-distance identities, and 34,884 small palette witnesses. These are algebra diagnostics, not realizable examples.
* variant.py derives a separate replay from the checked C++ file, changing precision to $2^{-35}$, changing product rounding to explicit signed division, using integer Newton roots from a bit-length bound, and replacing **all** rank logic by an acyclic longest-path pass in lower-endpoint order with iterated multiplication by four. It reuses the original geometry, completion code and branching, so is not a second independent implementation of the entire proof.

```text
mode 0: open 0 bounds 2054350 chain 10278806 gap 0 extension 10
mode 1: open 0 bounds 758299 chain 3012009 gap 0 extension 2118
82f15b85215dd877d15d46e89d1f5384382cef8bb7f44c21f6f22a8277301845  cross.py
5078eed2afbc4a1976d43e2e6892b134cb5e82b9c3707d956c40be254ba600c1  cross.txt
f3e9c47464780b66acebaf82978cea51cd6e30fd51635fbaba5635dfa45011cd  variant.py
6381c2dd82adbbf21a6b7802889eba878414a3b38b97bbbc1f5eee373f5070d3  variant.txt
```
