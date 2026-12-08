# Exact pentagon-only count on the full no-surviving-square stratum

## Conclusion

Take the rank-18 ordinary-order-22 simple-short seeds obtained by expanding two independent vertices of a cyclically-four-edge-connected simple cubic order-18 core of **girth exactly four** into two sterile triangles. Here a sterile triangle has no subdivision on a triangle link or one of its three spokes. Restrict to pairs hitting **every** core square. These are exactly the **94,149** expanded isotypes in this core-girth lane that have no surviving square. With exactly six marked eligible links (each marked link subdivided once), there are **5,108,901,336** raw cases across those fixed seed representatives. Of these, **4,566,407,775** are discharged by the existing clean-pentagon reduction, and **542,493,561** survive that reduction. Thus the existing reduction already settles all markings on **1,000** of the 94,149 types.

The count is exact but entirely symbolic. No list of raw masks was generated. This is not a post-hexagon workload, and it does not prove an eight-edge witness for the survivors. The 528,348 square-core expansion types with a surviving square are outside this count, as are core-girth-at-least-five expansions, other triangle counts, and other rank/order families.

## Mathematical specification

The [pinned exact square-core orbit census and 32-type witness certificate](https://github.com/blakestone-x/math/blob/a24572277c162173cbec95242e89b853136585ea/Line-graph-signature/rank18-o22-two-triangles-squarecore/README.md) fixes the core and orbit-representative order, proves that squares survive exactly when they avoid the centers, and proves the clean-cycle projection. The [smoothing catalogue](https://github.com/blakestone-x/math/blob/35adaa40e5aa2ac35be60bf428a4fccbf01a1bb9/Line-graph-signature/rank18-o18-smoothing-child-catalogue/README.md) enumerates all 5,646 eligible core graphs with exact canonical adjacency equality. The five-link inside/spoke conditions are the pinned [pentagon comparison](https://github.com/blakestone-x/math/blob/d194dd022ef1e2227f48a66c3baed85a93db559f/Line-graph-signature/rank-eighteen-ordinary-twenty-girth-five.md), already used for triangle-containing expanded seeds in the [three-triangle proof](https://github.com/blakestone-x/math/blob/5fbe2060b603bb134f81fededa85c1a4c88d68c6/Line-graph-signature/rank18-o22-three-triangles/README.md).

The new implementation enumerates core squares by opposite pairs and exact common neighbors. For the remaining pair, it enumerates only induced pentagons in the core. A clean induced pentagon in the expansion cannot enter a triangle: one triangle edge would force a repeated exterior neighbor, while two would give a chord. A projected core pentagon is therefore an induced pentagon avoiding the centers. Its exterior is connected because it has five outgoing links and each component would require at least three; expansion of exterior vertices into connected triangles preserves connectedness. Its exterior neighbors become all distinct exactly when each repeated core exterior neighbor is a selected center. The repetition test is applied separately for each pentagon and each center pair; unclean pentagons are ignored. This is an equivalence, not a heuristic filter.

Build a conflict graph whose vertices are the 21 markable core links, the links avoiding both centers. For each clean pentagon add the ten conflict pairs of distinct internal links, and add the fifteen internal/spoke pairs consisting of internal side (i) and spoke (i,i+1), or (i+3), indices modulo five. If a spoke is unmarkable, no conflict need be added. The local transfer's cut and marking hypotheses are satisfied by the clean geometry, so its complement is precisely the six-element independent sets of this conflict graph. Every marking outside those sets already has the transferred eight-edge witness from the local theorem. Distinct center orbits count distinct unmarked seed types; the \(\binom{21}{6}\) choices per type are placements in the labeled representative, not a quotient of the markings under its stabilizer.

For the number \(F(Q,k)\) of independent (k)-subsets of a remaining vertex set (Q), \(F(Q,0)=1\), \(F(Q,k)=0\) when (k>|Q|), and \(F(Q,k)=\binom{|Q|}{k}\) if (Q) has no conflicts. Otherwise choose a highest-degree conflicting vertex (v) and use \(F(Q,k)=F(Q-\{v\},k)+F(Q-\{v\}-N(v),k-1)\). Choosing and not choosing (v) are disjoint exhaustive cases. Memoization preserves exactly this recursion and is reset for each graph. This avoids all fixed-weight mask iteration. The recurrence is separately checked against the 64 fixed types in the [sibling symbolic pilot](symbolic-hexagon-pilot.md), whose generic signed-cube solver returns the same per-type counts; that solver itself was reconciled with all 32 pinned literal-filter fixtures.

## Exact result and limits

| Clean pentagons in type | Types | Types with any survivors | Surviving six-mark placements |
| ---: | ---: | ---: | ---: |
| 0 | 2,672 | 2,672 | 144,993,408 |
| 1 | 13,016 | 13,016 | 211,321,812 |
| 2 | 29,467 | 29,467 | 143,071,147 |
| 3 | 30,188 | 30,188 | 37,170,841 |
| 4 | 15,080 | 15,000 | 5,536,277 |
| 5 | 3,381 | 2,670 | 394,519 |
| 6 | 334 | 136 | 5,557 |
| 7 | 11 | 0 | 0 |
| **Total** | **94,149** | **93,149** | **542,493,561** |

The exact per-type count fold over stratum ordinal, global ordinal, core ID, center mask and count is `4c248d8a9d2a7eb2`. There were 7,628,775 DP calls, at most 315 per type; peak memo size 157 and 111,794 memo hits. The hard DP caps are 14,000,000 calls, 100,000 calls and 100,000 memo entries per type. Orbit regeneration retains 711,396 labeled pairs, 20,000 automorphism-search nodes per core, ten million globally, and 94,149 tested types as explicit bounds. One replay took 0.624 seconds, with 15 CPU seconds, 20 wall seconds and 100,000 KiB shell bounds. This stage does not generate any hexagon, run a hex chart, or attempt a new witness.

## Replay

Inputs: the complete smoothing output `cores.txt` with SHA-256 `75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084`, and the sibling 64-type signed-cube output `nosquare-pilot-final.txt` with SHA-256 `38f498598a2b3b7619d751a4cd9f771f1bb418780cc93ca94204bb119ac6ee91`.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic count_o22_t2_squarecore_nosquare_penta.cpp -o countp
(ulimit -Sv 100000 -t 15; timeout 20s ./countp cores.txt nosquare-pilot-final.txt > nosquare-penta-complete-final.txt)
sha256sum count_o22_t2_squarecore_nosquare_penta.cpp nosquare-penta-complete-final.txt
```

Expected source SHA-256 `0989101bbf5c097497403a3a6d8a6437db54d70e62c8bf405064ad1506beb641`; expected output SHA-256 `64aa1a0e0ff451e48a3b25db2c9ef163679430984c934788eb506995243d8fc1`.
