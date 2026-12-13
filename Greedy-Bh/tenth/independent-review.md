# Independent review of the tenth greedy gap

**13 December 2026 · AI-assisted mathematical and computational review**

I found no blocking defect in the [proof](proof.pdf) or its certificates. I treated the earlier project theorems as dependencies, checked the 17 imported code and data files against commit [a8fc0d2](https://github.com/blakestone-x/math/commit/a8fc0d2beaa279e537f4b2d7a5397c5acebe0a6c), and rebuilt the nine-page manuscript from source. Its extracted text matched the supplied PDF. The review does not supply formal verification or settle priority.

## Independent checks of the unusual skips

I rebuilt the first ten positive terms at orders one through five using integer bitsets. Starting with the single bit at zero, each next sumset is the bitwise union of copies of the preceding one shifted by the old weights, including zero. For a trial $x$ and multiplicity $m$, the $h$-sum bitset intersects the $(h-m)$-sum bitset shifted by $mx$ exactly when a collision exists. I tested increasing $x$ and increasing $m$ directly. The test for the first five orders uses no formula for the old terms.

At order five the old positive weights are $1,6,31,108,366,926,2286,5733,12905$. The first admissible tenth term is 27316. Among 14410 skipped integers only 21506 and 22663 fail the one-copy test. Their costs are three and two, respectively. The equality $3\cdot21506+6+1=5\cdot12905$ proves the upper bound at 21506. Four copies exceed the largest possible old sum. None of the preceding orders has a cost-three skip.

For all 171 proposed values I separately used a sign-symmetric residual search. Negating a negative residual interchanges the budgets. After this normalization, any residual at most the positive budget is achievable with units. A residual exceeding that budget times the largest remaining weight is impossible. With consecutive weights $a>b$, the only possible coefficients obey $-n\le k\le p$ and $t-pb\le ka\le t+nb$. I recursed after charging both budgets. All 423 possible accepted-value multiplicities failed. At both $(5,21506)$ and $(21,3048576791)$ the one- and two-copy tests failed and the three-copy test succeeded. The second signed vector in the paper has the stated dot product and meets both budgets.

A point test cannot rule out a smaller admissible value or a further rare skip. That part uses the prefix coverage. At each lower-digit box the upper trial digit $Q$ bounds every candidate below the current target. Since $v_9\ge-m$, the top charge $mq+v_9$ is nonnegative and nondecreasing for $q\ge1$. A shift certified for an upper digit therefore covers every smaller positive digit. For an unresolved singleton the direct test tries all possible multiplicities in increasing order. Even in generation mode decreasing the proposed value cannot hide an earlier admissible point. Restricting the initial pool of zero-sum shifts can only increase the work left to do.

The 169 initial step differences are strictly positive. The next difference is
$$
352716226601246485-357095147942363122=-4378921341116637.
$$
I separately reran the two orders in generation mode, omitting both proposed tenth terms.

## Quarter cover and strict margins

Canonical lower digits satisfy $0\le d_i\le\lfloor(w_{i+1}-1)/w_i\rfloor$. I checked the supplied shifts against the old weights, and verified that the 517 direct orders and the finite shared rows partition exactly $4,\ldots,23323$. The 4300 ray starts at or above 23324 cover every residue modulo 54000 with the appropriate step, 3000 or 10800. For each ray I independently checked all eight margins
$$
(1+B_{ii}(h))w_i(h)-w_{i+1}(h).
$$
On that ray each is a polynomial of degree at most eight by the earlier formulas. Nine evaluations gave a positive initial value and nonnegative forward differences of all higher orders. This proves the digit bounds on the whole ray. Interpolating the scaled matrix and the budget lower bounds in $1/h$ is valid. Floors on a lower budget and outward rounding on the shifts keep the enclosure conservative.

For a negative overrun $t$, increasing one coordinate by $t/m$ saves at least $t$ if its former negative contribution was at least $t$. The other budget already holds on the whole box. Hence any survivor lies at distance strictly less than $t/m$ from the lower endpoint. The reflected argument applies at the upper endpoint. Integral digits permit distance $\lfloor(t-1)/m\rfloor$, whereas a closed real cover can keep $\lceil t/m\rceil$. These are the respective conventions in the checkers. In the strict limiting cover the effective budgets are $299999-105000m$ and $299999$. In particular a cut based on a negative overrun must use $N_*-300000+1$. The code does so.

Once the quarter cover is established, the proof above the cutoff is immediate from $mx\le hW$. Every collision for $x>hW/4$ uses fewer than four copies. For $h<4$ the lower interval is empty. The bitset computation gives sharpness.

## Effective separation

I independently formed each inverse by rational row reduction and recomputed the five diagonal products and the entrywise error bound at every ray start. The largest entrywise error sum is $551873/3000<200$ and all inverse row sums are below 10. The earlier-weight ratio estimate follows inductively since $200+28(1+200/h)<230$ at and beyond $10^{10}$. There are eight ratios from the unit weight to $W$, giving the eighth power in the growth estimate.

For model 1 I minimized the larger of the two limiting costs on the integer scale 10800. With the top positive charge included the minima were 10801, 11270 and 12202 for one, two and three copies respectively. For this check I capped the initial objective at twice the scale. Any better candidate has carry norm at most $10(2+3)=50$ by the inverse bound. Descending over $[-50,50]$ with partial costs bounded by the current best is therefore exhaustive. Each minimum is strictly larger than the closed limiting budget. For the actual problem the inequality $\|z\|_\infty\le40+2000\|z\|_\infty/h$ forces $\|z\|_\infty<50$ and the rounding and perturbation error is at most $10027/h<1/10800$.

Outside model 1 the strict certificate saves $h/300000$. Clamping the digits to the limiting box costs at most $200m$ and shifting costs at most $20\cdot200$, including the ninth coordinate. The remaining slack exceeds two, enough for the smaller negative budget. Above $7hW/20$ even three copies exceed $hW$.

I checked the endpoint inequalities with rational arithmetic. At $10^{10}$ the upper and lower comparisons are approximately $0.00277814537$ and $0.00280544031$. The bounds improve thereafter. The step comparison uses $2779(h+1)^9<2805h^9$. It gives decreases into the five specified classes and increases out of them. Translation by no nonzero residue modulo 30 preserves that set. The conclusion on periods and the existence of a density use the earlier fixed-index quasipolynomiality theorem. These checks do not classify the other twenty step classes, the optimal effective threshold, or all orders which require three copies.

## Checking real cuts directly

I instrumented private copies of both real-box programs to test each endpoint change independently of the contraction formula. At every actual cut I formed the entire discarded slab, including the boundary plane retained by the search. For its two corners $a,b$ and shift enclosure $[l,r]$ I used 64-bit sums to demand both $P(mb+r)\le p$ and $N(ma+l)\le n$. In the strict checker I used the actual shift for both endpoints and the reduced budgets shown above. The checks passed at all 73,475,226 endpoint changes in the strict cover and all 64,730,154 changes in the simultaneous quarter cover. Each instrumented run also reproduced its full box-count transcript.

The initial matrices and integer grids are small enough for the original integer arithmetic. In the simultaneous cover each scaled component is bounded by $320\cdot43200+1$ and in the strict cover by $160\cdot300000$. Even the sum of eight coordinate magnitudes including the digit ranges fits signed 32 bits. The product before division in the shared cover is computed in 64 bits. In the direct programs each accepted zero-sum shift is checked as an identity in 128-bit arithmetic, with the required sign restriction on the highest coordinate.

## Full replay and scope

I rebuilt the programs and ran the complete four-worker replay. All output files compared successfully, including every prefix and every finite bridge row.

| Coverage | Reproduced boxes |
|---|---:|
| 171 proposed tenth terms | 220,236,061 |
| 517 direct quarter checks | 127,476,119 |
| 20 simultaneous quarter batches | 14,340,218 |
| Four strict limiting checks | 16,344,782 |

The prefix used four fallback points. Every other skipped point has a witness using at most two copies. The only orders with a surviving cost-three skip were 5 and 21. I also excluded collisions at the nine old weights in the first 171 rows by the separate signed procedure, testing the 1,571 multiplicities allowed for the additions after the unit. For the old weights, minimality over all smaller choices still uses the earlier project results.

The alternative [offset checker](pair.cpp) uses complementary corner bounds. For a box of nonnegative offsets $b\le a$, the proposed witness vector becomes $v+mb$. Its positive cost is bounded by the cost at $a$, its negative cost by the cost at zero. The descending recursion charges exactly these two corners. At a singleton it is exhaustive. During the multiplicity loop the first rejected product is at most $hW$ plus the largest proposed term, and a recursively feasible corner stays between $-hW$ and $hW$. Thus the 64-bit products and sums are safe for the two given rows.
