# The complete cost-two table and two sharp geometric cutoffs

**14 December 2026 · Blake Stone math project · AI-assisted computer proof proposal**

[Proof](proof.md) · [All 23,323 finite counts](N2.txt) · [All-order calculator](values.py) · [Signed corrections](corrections.txt) · [Audit](audit.txt)

Start the greedy $B_h$-set at zero, allowing repetitions in sums of $h$ elements. Between the ninth and tenth positive terms, let $N_2(h)$ count the skipped integers whose minimum collision multiplicity after cancellation is exactly two.

## Result

The [earlier thirteen inequalities](../proof.md) use the actual old weights, repaired relation columns and the top two Euclidean digits of the accepted endpoint minus one. Continue this prescription to all positive orders, taking zero on $1,5,11,15,21\pmod{30}$. Call its lattice count $L(h)$.

| Permanent property | First order | Final failure | $L$ at failure | $N_2$ at failure |
|---|---:|---:|---:|---:|
| $L(h)\le N_2(h)$ | **800** | 799 | 2,175,787 | 98,744 |
| $L(h)=N_2(h)$ | **5,647** | 5,646 | 1,565,962,541,677 | 1,565,962,541,678 |

Exactly **463** orders have a nonzero correction $N_2-L$, with 412 positive and 51 negative. Between 4,000 and 5,999 the 22 corrections add 21,886 skips. The only additional skip at 5,646 is

$$
16{,}549{,}265{,}699{,}476{,}337{,}368{,}911{,}203{,}054{,}213.
$$

The [eventual quasipolynomial](../../onset/README.md) has its own sharp onset of 53,324. Its corrections are relative to a different formula.

All **3,762** previously untabulated values are now included. They sum to 696,362,471,493,361. For $1\le h\le23,323$ the count is positive at 18,330 orders and totals **596,029,498,186,192,481,685**. The two triple orders still have $N_2(5)=1$ and $N_2(21)=7$.

## Reproduction

In this directory of a full checkout use Python 3.10 or later. The calculator needs no compiler. The proof replay uses GNU C++17 with signed 128-bit support. The direct counter uses AVX2 when available and otherwise invokes the previous scalar counter. Full searches can take tens of minutes.

~~~sh
python3 -B values.py 5 21 122 799 800 4124 5646 5647 23323 23324 53323 53324
python3 -B replay.py audit geometry
python3 -B replay.py region reverse
python3 -B replay.py upper
python3 -B replay.py cover --batch M14 --batch a4
python3 -B replay.py --jobs 2
python3 -B replay.py controls
python3 -B replay.py prior
~~~

The default replay includes audit, geometry, region, reverse, direct and all 20 covers. Additional options include the earlier six-part replay (`prior`), the separate upper-order tests (`upper`), the cross-check rows (`controls`) and the full scalar direct pass (`scalar`).

| Evidence | Scope |
|---|---|
| [Direct count](direct.cpp) · [rows](direct.txt) | 408 orders, 1,844,690,074 integer boxes. Each row gives $h$, rules, boxes, aggregate blocks and count. |
| [Enclosures](inputs20.py) · [bounds and input hashes](geometry.txt) | 3,354 other orders. The final 30 shifts comprise the 13 facets and 17 exclusions. |
| [Transfer](transfer.cpp) · [residuals](residual.cpp) · [20 reports](coverage.txt) | 369,838,250 shared boxes, 3,394,759,846 integer boxes and 21,442,480 residual vectors. The 81 resulting positive corrections contribute 24,436,161 skips. |
| [Cones](chamber20.py) · [region rows](region.txt) · [reverse checks](cones.txt) | Each ordinary $h<4000$ has a bulk count and top-layer count. All 3,332 rows and eight controls passed reversed perturbation with rational arithmetic. |
| [Boundary tests](upper.py) · [checksums](upper.txt) | Second signed recursion on each new extra at $4000\le h<6000$. Separate single-order covers at 5,646 and 5,647. |
| [Join and checks](audit20.py) · [46 scalar comparisons](scalar.txt) · [21 direct controls](controls.txt) | Input and table digests, all joins and signs, last failures by residue, damaged-table tests, direct verification of five positive corrections. |
| [Previous six-part replay](prior.txt) | Completed after the earlier initialization repair. |

Each new search ran to completion, with selected replays. A second independent run of all new searches remains desirable. Earlier minimality, triple classification, quarter-cover and infinite-range proofs are dependencies. Specialist review, formal verification and priority checks remain open.

**Next question.** Do the 81 new positive corrections from the transfer, together with the previous correction at 4,124, admit a direct formula from one or more additional systems of contact inequalities? Such a formula could explain the repeated counts and replace millions of point tests.
