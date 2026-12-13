# Second review of the ninth-term finite classification

13 December 2026 · Review of the corrected [proof](proof.pdf) and [covering program](verify.cpp)

**Pass after the ceiling correction.** I tested both signs of the shared contraction directly, including the counterexample from the first review. I used the corrected batch records and independently recomputed the finite classifications. The same five progressions and 433 additional decreases remain. The sharp sign threshold is 19,709. The sharp copy threshold is 359.

## The rounding distinction

For a positive-budget overrun $t=A-p>0$, fix a coordinate whose maximal positive contribution $c=[mb_i+u_i]_+$ is at least $t$. At a point $d$ its actual contribution is at most $[c-m(b_i-d_i)]_+$. All other contributions are bounded by their separate maxima. Whenever the opposite budget holds throughout, the point is therefore covered if $m(b_i-d_i)\ge t$. A necessary condition for survival is $b_i-d_i<t/m$. The reflected statement uses $d_i-a_i$ and $[-ma_i-l_i]_+$.

With real coordinates the interval through distance $\lceil t/m\rceil$ retains every survivor. With integral coordinates the tighter distance $\lfloor(t-1)/m\rfloor$ works. In the shared code the trigger $c>t$ omits one possible contraction and is safe. In the individual code the stored overrun is already reduced by one, so the trigger there includes $c=t$. Both implementations use nonnegative numerators. Within one rule the tested extreme for each coordinate stays fixed while the other endpoint moves. Each cut alone is necessary for survival, and later rules recompute their maxima on the smaller box.

I called the shared routine directly with a single nonzero coordinate and no subdivision. In each case I checked the repaired routine and a control with only the two old floor expressions restored.

| Box | $m$ | Shift | $(p,n)$ | Uncovered point | Old retained interval | Repaired interval |
|---|---:|---:|---:|---:|---|---|
| $[0,1]$ | 2 | $-3$ | $(0,2)$ | $1/4$ | $[0,0]$ | $[0,1]$ |
| $[0,1]$ | 2 | $1$ | $(2,0)$ | $3/4$ | $[1,1]$ | $[0,1]$ |
| $[0,6]$ | 2 | $-12$ | $(0,7)$ | $9/4$ | $[0,2]$ | $[0,3]$ |
| $[0,6]$ | 2 | $0$ | $(7,0)$ | $15/4$ | $[4,6]$ | $[3,6]$ |

The first row has negative cost $5/2>2$. The last two have distance $9/4$ at overrun 5. This pinpoints the gap in the former real-interval argument without implying that any published greedy value was wrong.

I also exercised the corrected routine with undefined-behavior checks enabled on 5,000 synthetic two-coordinate systems. Each had four interval shifts and copy counts in $\{1,2\}$, with longest-side subdivision down to width three. I sampled the $49\times49$ grid of eighths on $[0,6]^2$ in each system. Of 12,005,000 grid points the procedure discarded 5,092,125. At every discarded point I independently found a shift satisfying both inequalities even with the positive and negative contributions separately maximized over its interval of shifts.

## Corrected coverage

Because $z\le m$ and $q\ge1$, the last coefficient $mq-z$ stays nonnegative. The positive charge at $Q$ bounds the charge for all smaller permitted $q$. The shared lower budgets are rounded down and shifts are enclosed on both sides. The two closed children retain the splitting plane. Intersecting with a row's lattice uses the ceiling of the rescaled lower endpoint and the floor of the rescaled upper endpoint. The later integer split is disjoint. These operations leave no untested boundary layer. The tested relations certify the shifts individually. A discarded shift or a restricted search for shifts can cause extra work but cannot discard a point.

I compared the final coverage file to the individual logs from the corrected run. All 80 records agree, totaling 10,781,092 shared and 1,575,283,637 individual boxes with zero fallback tests. The final PDF, source and README carry these totals. I checked that the batches partition the 23,211 orders from 113 through 23,323, that model 1 is exactly the indicated residue set, and that all 162,477 input relations have the stated weighted sums. I did not treat the earlier floor-based transcript as evidence.

I separately recompiled the ceiling version with size optimization and reran every model for orders 113 through 219. These 21 batches reproduced the 107 targets, 521,975 shared boxes and 14,506,144 individual boxes. My independent replay of the large covering program was restricted to these batches. The full corrected run supplies the remainder. The separate one-copy replay passed all 97 rows, including the empty gap, with 9,976,077 boxes and 381,959 direct tests.

## Classification checks

To check the continuation at each finite order I evaluated the earlier formula at nine later orders in the same residue class, all in the uniform range. The ninth forward difference vanishes, so
$$
F(h)=\sum_{j=1}^9(-1)^{j+1}\binom9j F(h+54000j).
$$
This reproduced the calculator's extrapolation at every order from 1 through 23,324, including the step out of the finite range.

I implemented a separate recursive collision test. When a residual is negative, negate it and interchange the budgets. For a nonnegative residual $t$ and current and next weights $a>b$, try all integers in $[-n,p]$ satisfying $t-pb\le ka\le t+nb$. Reduce the two budgets by the positive and negative charges and recurse. Residuals at most $p$ are achievable by unit copies, and residuals exceeding $pa$ are impossible. The test excludes every proposed answer from every possible collision for the first 23,323 orders. The maximum candidate multiplicity is three at 19,319 orders. I verified the skipped witnesses for all 19,358 two-copy rows, requiring failure at one copy and success at two. The one-copy proofs and earlier uniform result give the complementary bounds.

The finite classifications from these tests are as follows.

* Exactly 7,284 orders differ from the extrapolation, ending at 23,323. At 96 orders the extrapolation is too large. The last is 1,013, with excess 142,735,646,262,933,066. At 25 of those orders it is admissible, ending at 341. Thus 1,014 and 342 are sharp for the respective claims.
* The gap costs 0, 1 and 2 occur at 1, 3,964 and 19,358 orders. The first cost two is at 8. The final discrepancy with the residue prediction for cost is at 358, giving threshold 359.
* There are 4,300 strict decreases and 19,023 strict increases. The decreases are precisely the five stated progressions, truncated at the finite boundary, plus 433 orders outside their residue classes. Those 433 are exactly the decreases of cost two. The last extra decrease is at 19,708, of magnitude 10,414,231,081,952,253,269,184,399,582. This proves the threshold 19,709 on adjoining the tail.

A separate direct check at $h=8$ enumerated multisets with repetition from the nine old values including zero. The 6-, 7- and 8-sum sets have cardinalities 3,003, 6,435 and 12,870. For $x=336859$, the 8-sum set is disjoint from the 7-sum set shifted by $x$, and its intersection with the 6-sum set shifted by $2x$ is exactly $\{714367\}$. This confirms the explicit obstruction at the first order needing two copies.

The uniform tail from 23,324, the earlier direct prefix through 112 and the lower-term formulas remain dependencies. This is an internal mathematical and computational review, with no formal verification.
