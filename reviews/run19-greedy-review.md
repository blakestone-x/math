# Hostile review of the finite cost-two count in the tenth greedy gap

14 December 2026 · Internal mathematical review · [Proof](../Greedy-Bh/tenth/cost/density/finite/proof.md) · [Calculator](../Greedy-Bh/tenth/cost/density/finite/population.py) · [Reproduction](../Greedy-Bh/tenth/cost/density/finite/README.md)

**PASS after one initializer repair.** I found no remaining blocker to the stated computer-assisted results. The all-order count combines a finite terminating algorithm with a previously proved tail. The exact lookup below 23,324 has **19,561** entries. The other **3,762** are evaluator-only. The regional counts at 4,000 through 5,999 are lower bounds unless separately certified. The README distinguishes these claims and leaves the sharp onset open.

I used the [all-order tenth terms and two triples](../Greedy-Bh/tenth/finite/README.md), [quarter cover](../Greedy-Bh/tenth/README.md), [maximum cost](../Greedy-Bh/tenth/cost/README.md), [density construction](../Greedy-Bh/tenth/cost/density/README.md) and [onset](../Greedy-Bh/tenth/cost/density/onset/README.md). I replayed the onset package. I did not independently reprove all earlier minimality or maximum-cost results. This is an internal review of a computer-assisted proposal. Formal verification and external review remain open.

## The two exceptional gaps

I used the earlier weights and endpoints to search the full gaps, without the quarter cover, kernel shifts or the supplied signed solver. For budgets $p,n$ let $A_i(p,n)$ be the reachable signed sums on the first $i$ weights. Start with $A_1(p,n)=[-n,p]$ on the integers and use

$$
A_i(p,n)=\bigcup_{k=-n}^{p}\big(k w_i + A_{i-1}(p-\max(k,0),n-\max(-k,0))\big).
$$

Through weight four I stored packed sets with bit $j$ representing $j-nw_i$. For each window of at most 65,536 integers in $(W,Y)$ I removed the reachable bits with budgets $h,h-1$. Above weight four, a branch at $k$ can be skipped if the window misses $kw_i+[-nw_{i-1},pw_{i-1}]$. All branches can stop when the remaining mask is zero. For each surviving $x$ I tested singleton windows at $mx$ with budgets $h,h-m$ in increasing order of $m$.

| $h$ | $(W,Y)$ | Cost two | Cost three |
|---:|---|---|---|
| 5 | (12905, 27316) | 22663 | 21506 |
| 21 | (472608812, 3049442371) | 3034628085, 3034628547, 3041326314, 3043467803, 3048576813, 3049371202, 3049441909 | 3048576791 |

The larger triple lies 22 below a cost-two skip. Both triple subtractions matter.

## Direct count and termination

For $h\ge12$, the bound $k_9 W\ge-hw_8$ and $W>4w_8$ imply $k_9\ge-\lfloor h/4\rfloor$. Thus the top coefficient stays nonnegative on the layers being searched. The negative charge is fixed and the positive charge rises by one per layer. For $h\le11$ the separate layers retain both charges and omit the old endpoint.

In the descending recursion the sign of the $w_i-1$ term is positive in the upper bound on $k_iw_i$, since the lower canonical remainder is subtracted from the signed sum. Subtracting the separate minimum charges only enlarges the candidate list. I checked that box cuts require saving the excess plus one on the integer grid, threshold bounds persist after contraction and a singleton retries retained rules. The upper corner tests all canonical prefixes. Both extremal remainders matter before a block can be counted at a uniform top cap.

I checked $W<10^{33}$, $Y<10^{37}$ and every digit cap at most $h$ through 23,323. The telescoping box bound and depth bound of 120 fit the counter and recursion choices. The 156 direct rows give 685,761 rules, 273,548,388 visited boxes, 2,432,049 aggregated blocks and 26,167,758 escapes before the two subtractions. Reversing both order and rule traversal and choosing the last longest side on ties took 270,723,086 boxes. Every rule count, escape count and supplied list matched.

For all 3,762 missing entries I ran rule generation with signed overflow trapping, stopping before the box search. There were 19,778,353 shifts, from 4,518 at order 140 to 5,313 at 3,898. Of the missing entries, 2,100 are below 4,000. For the other 1,662, eight fail the initial optional cover test, which raises a caught arithmetic exception. The canonical algorithm remains available if a shortcut fails. I exercised both ends of the missing range with $N_2(122)=1457$ and $N_2(5998)=1,639,353,744,195$. These evaluations do not fill the published table.

## Region and reverse inclusion

The triangular relations with successive $-1$ entries give the full kernel. The augmented permutation preserves the maximum of the two relevant charges. The nonnegative dual combinations still give valid bounds when a vertex disappears. I checked the inverse norm and diameter argument for injectivity, the inflated shift search and the nonfacet exclusions. The minimum margin was 50. As a separate endpoint check using the same chamber code with reversed perturbation, I set the last cap to $Q$, reconstructed the unperturbed coordinates at 1,609,098 active bases and tested the true lower remainder $X(y)-y_9W-y_8w_8$ against zero, $w_8$ and the endpoint remainder. This included the omitted coefficient in the inverse permutation. There were 27 distinct nonempty masks and one order with no active basis.

The full-rank positive dependences bound the counting regions. Outward infinitesimal perturbation preserves integer membership, with the first nonzero perturbation coefficient deciding a tie. The original modular calculation checks inverses and compressed keys. Injectivity bounds the true counts below the modulus. I compared all 16,103 component pairs in increasing order using reversed perturbation, character base 79 and modulus $2^{255}-19$ in place of base 71 and $2^{127}-1$. All matched. The fourteen rational cone checks also passed.

For the upper cover I checked the three-coordinate reduction against the actual relation errors, the translation of primary contacts and the shortest-path lower bound. A trial with negative last coordinate needs the budget $h-\max(1,z_8)$. The correlated bounds retain only fixed-sign terms at the charging corner. The opposite envelope in a correlated cut guarantees the saving for every order. Real cuts retain the boundary, while the integer transfer rounds inward even at negative endpoints. Discarding a trial can weaken the certificate. Closure still requires a valid collision, forced contacts or exhaustive subdivision.

The 12 batches cover 14,436 ordinary orders. The maximum-cost result supplies the other 2,888 zeros in the interval. I also reversed batch traversal while keeping rows increasing, moved the correlated test from depth $>43$ to $>42$, and changed transfer widths from 400, 180 and 1 to 365, 167 and 2.

| Run | Shared boxes | Individual boxes | Unresolved |
|---|---:|---:|---:|
| Supplied | 135,649,472 | 607,468,909 | 0 |
| Altered | 135,447,674 | 627,909,514 | 0 |

## The discrepancy at order 4,124

With the changed depth and transfer width 1,003 I obtained 6,475 different unresolved lower vectors. I evaluated $X$ directly as $w_j+\sum_i(w_{\pi(i)}-w_j)y_i$ with $w_0=0$ and omitted index $j$. I descended from the highest layer below $Y$ and tested the signed sums by scalar recursion. Above $hW/4$ a one-copy trial has positive last coefficient. Replacing one copy of $W$ by $w_j$ proves the stopping rule. Every extra passed the two-copy test and the strict remainder separation from the region.

Exactly 6,458 vectors contribute one layer apiece and 17 contribute two. The 6,492 distinct values reproduced the published SHA-256 digest. Adding them to $37,120,084,630+13,365,807,297$ gives **50,485,898,419**. The four controls have zero additional points. This establishes a genuine discrepancy at 4,124 and leaves room for others below 6,000.

## Lookup reconciliation and replay scope

I rebuilt the lookup from the maximum-cost changes, direct rows, five special checks and the regional counts from 6,000. Every presence, absence and returned number agreed below 23,324. The sum of the 19,561 known entries is **596,028,801,823,720,988,324**, including **596,028,799,840,263,895,591** from 6,000 through 23,323. The latter interval ends at a count of 244,705,412,844,080,734. The SHA-256 digest of the known rows in increasing order as ASCII `h N2\n` without a header is `7978940a9300b04fbddaae115f0085bb084ff1bbc5299c7c8df7db86e78c99ce`.

On residues $1,5,11,15,21$ modulo 30 the respective totals are 2,210,500, 1,446,285, 12,230,122, 8,112,218 and 2,004,969. These sum to **26,004,094** at 51 orders. The last positive case is 178 at order 421.

I ran all six parts of `python3 -B replay.py` together on the incoming snapshot. All seven reference files matched byte for byte. In `cover.cpp`, copying a partially populated row could copy indeterminate members. The repaired source uses `Row temp{};`. I reran `python3 -B replay.py cover example` on the repaired source, including geometry, and repeated the altered cover and discrepancy checks. The affected transcripts matched. I did not run a second combined six-part invocation after this edit or compute every evaluator-only entry.
