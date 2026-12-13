# Review of the complete ninth greedy term classification

13 December 2026 · Independent internal mathematical review

**Pass after correction of the real-coordinate rounding rule.** I found an inward rounding error in the initial proof and implementation of the common cover. The replacement uses an outward ceiling for real coordinates and keeps the sharper integer cut. The corrected argument, the finite counts and the boundary with the earlier uniform theorem passed the checks below.

## The rounding issue

For an overrun $t>0$ and copy count $m$, a point surviving a one-sided budget test must have distance $d<t/m$ from the indicated extreme, provided that coordinate can supply the required reduction. The initial shared-box proof retained only $d\le\lfloor t/m\rfloor$. This implication fails for real $d$. For example take $a=0,b=1$, shift $-3$, positive budget 0, negative budget 2, and $m=2$. The maximum negative cost is 3, so $t=1$. The initial rule shrinks to zero even though the point $1/4$ has negative cost $5/2$ and survives this shift.

The corrected shared cut retains distances through $\lceil t/m\rceil$. The integer cut retains distances through $\lfloor(t-1)/m\rfloor$. Both follow directly from the strict inequality. A coordinate with maximal contribution $c$ lowers the upper bound by at least $\min(c,md)$, so the cuts for different coordinates can be imposed together. The implementation's stronger trigger $c>t$ in the shared case is conservative.

The example concerns the claimed real implication. It does not exhibit an incorrect ninth term. Indeed at the original scale $G=38{,}400$ and $h\le23{,}323$, the only problematic rounding case has $m=2$ and odd $t$. A point dropped by the original cut then has cost strictly below the shared budget plus one. A violation of an actual integer budget would cost at least $G/h>1$ above that order's scaled budget, which is at least the shared budget. The corrected rule avoids needing this extra observation.

## Coverage and multiplicities

I reconstructed the finite weights from the ordinary lower-term polynomials and the eighth exception table for every order from 113 through 23,323. The earlier direct rows supply orders 1 through 112. I checked that the 80 batches partition all 23,211 remaining orders exactly once, that every model-1 row is in the specified set of five residues and conversely, and that all 162,477 relation columns have the required weighted sums. Upper bounds on the digit coordinates follow by successively dividing the remainder by the next largest weight. The relation search need only propose valid shifts. Discarding a shift during the search can increase the number of unresolved boxes but cannot prove a false cover.

In particular, if $z\le m$ and $1\le q\le Q$, then $0\le mq-z\le mQ-z$. Thus the shift with lower part $v$ needs only the two lower tests $P(md+v)\le h-mQ+z$ and $N(md+v)\le h-m$. The code takes the maximum over scaled upper shifts, minimum over scaled lower shifts and minimum over rounded-down budgets. Both intervals include the shared splitting plane. On returning to an order, the intersection of a real box with that scaled lattice uses a ceiling at the lower end and a floor at the upper end. The individual integer splits are disjoint and exhaustive. Tightening $Q$ by the weighted sum of lower endpoints is safe by monotonicity. The one-copy verifier checks the full zero-sum identity explicitly on its proposed shifts.

The direct one-copy script covered all 97 designated rows including the empty gap with 9,976,077 boxes and 381,959 direct point tests. I separately formed the old sumsets for $h=1,\ldots,8$ by bitset shifts. For each multiplicity I tested $mx$ in the difference of the $h$-sum and $(h-m)$-sum sets, allowing zero padding. The maxima on the first eight gaps are $0,1,1,1,1,1,1,2$.

I compared the corrected transcript with the 50 freshly generated model and range outputs, re-aggregating all 80 batches by model. The two sets of files agree exactly. At $G=38{,}400$ the corrected run accounts for 10,781,092 shared boxes, 1,575,283,637 individual boxes, and no direct fallback tests. The correction changes 35 batch summaries. I checked that all 3,868 orders in model 1 used only one-copy coverage.

The arithmetic ranges are consistent with the chosen machine types. The first seven shift coefficients have absolute value at most $140(h+1)$, so rounding on the common grid stays below six million in absolute value. The scaling products use 64 bits and seven-coordinate cost sums fit signed 32 bits. The actual weights satisfy $W<10^{30}$, giving ample room for the signed 128-bit target residuals. I also ran the independent signed checks with signed overflow trapping.

## Separate exclusion search

My separate C++ program used breadth-first residual states $(T,p,n)$ starting at $(mx,h,h-m)$. At descending weight $a$ with next weight $b$, I tried every coefficient $k\in[-n,p]$ within
$$
1+\left\lfloor\max(p,n)b/a\right\rfloor
$$
of the quotient $T/a$ truncated toward zero. This suffices by $|T-ka|\le\max(p,n)b$ and the truncation error of less than one. I retained the next state only when
$$
 -(n-[-k]_+)b\le T-ka\le(p-[k]_+)b.
$$
At the unit weight these inequalities are sufficient. This search uses neither a shift list nor the author's tighter recursive coefficient limits.

The program examined 10,108,211 states. It ruled out all admissibility collisions at all 23,323 proposed answers. The highest multiplicities requiring examination were $0,1,2,3$ at $1,2,4{,}001,19{,}319$ orders respectively. For every nonempty gap it found a one- or two-copy rejection of the final skipped point. All 3,395 stored and 15,963 scaled witnesses lay strictly inside their gaps, admitted a two-copy collision and failed the one-copy test. Together with the covers and the earlier prefix proof this establishes the finite copy classification. The last discrepancy with the residue rule for the copy count is 358.

## Value and sign thresholds

I evaluated the earlier ninth-term continuation using its expanded degree-eight constituents, separately checking the digit calculator. All 7,284 exceptions change the answer, with 7,188 actual answers above the continuation and 96 below it. The continuation is at or below the old maximum only at 1 and 3. I recovered the same 25 admissible but too-large predictions, the last at 341. The last actual value below the prediction is at 1,013 by 142,735,646,262,933,066. These checks give the sharp thresholds 342 and 1,014.

Direct successive differences including the transition to 23,324 gave 4,300 negative steps, 19,023 positive steps and no ties. Exactly 433 decreases lie outside the five predicted residue classes, from 127 through 19,708. Inside the classes the decreasing orders are exactly the finite portions of the five rays starting at 111, 131, 135, 151 and 155 with step 30. All 433 extra decreases have copy cost two and all ray decreases have cost one. The last extra decrease has magnitude 10,414,231,081,952,253,269,184,399,582. This gives the sharp sign threshold 19,709.

For an additional tail check I shifted each adjacent difference polynomial to the first order at least 23,324 in its residue class modulo 54,000. After multiplication by the predicted sign, each had positive constant coefficient and all other coefficients nonnegative. This checks the sign implication for every later order assuming the previous value formula. The uniform ninth-term value and copy results, the prefix bounds and the lower-term theorems remain inherited dependencies. This is an internal review, with no formal verification or priority claim.
