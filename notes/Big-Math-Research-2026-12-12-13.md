# Big Math Research — checkpoint 13

**12 December 2026 (US Central) · Six parallel GPT-6.3 Astra / extra-high research tracks and eight independent adversarial reviews**

This checkpoint follows the strongest unfinished leads from checkpoint 12. Every package distinguishes an internally checked theorem proposal from prior work, finite evidence, and open claims. Nothing here has external specialist review or formal verification, and no priority claim is made.

## Strongest complete results in their stated scope

### 1. Exact recurrence frontier for the five-cell derangement series

The [shortest-recurrence package](../Derangement-limits/transcendental/d-finite/equation/profile/README.md) completely classifies polynomial-coefficient recurrences for the series `D_0`. A nonzero eventual recurrence of shift span at most `s` and coefficient degree at most `m` exists if and only if

\[
s\ge 70,\qquad m\ge10,\qquad (s-69)(m-9)>593.
\]

Thus the minimum span is **70**, and at that span the minimum degree is **603**. If the recurrence must include index zero, replace 593 by 594. If the associated differential output must vanish, the exact frontier is `(s-69)(m-10)>655`. The primitive shortest recurrence is forward-solvable at every step from `N=71`; its newest-term coefficient has rational roots exactly `0,1,...,7,9/2`.

The proof reduces the differential system to exact matrix pencils, certifies 46 boundary ranks, 15 variant determinants and 49 additional ranks, and tests four exact residuals through index 1024. Two independent reviews used distinct primes and bases; a separate reviewer derived and checked the forward-solvability addendum.

### 2. Sharp collision multiplicity in the tenth greedy `B_h` gap

The [tenth-term package](../Greedy-Bh/tenth/README.md) proves that **three uncancelled copies always suffice and are sometimes necessary** for every positive order. The first sharp example is order five:

\[
3\cdot 21506+6+1=5\cdot12905,
\]

and exact signed recursion rules out every one- or two-copy collision. Only one further three-copy skip occurs through order 171, at order 21. The first decrease of the tenth column is `170 -> 171`, by `4,378,921,341,116,637`.

For `h >= 10^10`, five residue classes modulo 30 force decreases on entry and complementary classes force increases on exit. Consequently `gamma_10(h)/h^9` has no limit, every eventual quasipolynomial period is divisible by 30, and decreases have lower density at least `1/6`. This does not give the exact tenth term at every order or decide whether a three-copy skip exists beyond order 21.

### 3. Five successive sharp normalized exponents

The [restricted Shankar package](../Shankar-lattice-words/log-concavity/restricted/README.md) determines five successive sharp exponents after prescribed edge comparisons are omitted:

1. `log_4 9`;
2. `log_(3/2)(12612768/6555995)`;
3. `log_(4/3)(2789469147/1715044912)`;
4. `log_2(147/44)`;
5. `log_(5/4)(2748504776380/1862834171643)`.

After also removing the fourth odd edge band, the proof gives strict exponent `7/4`; the next sharp exponent is still open. The certificates cover 60,492 exact comparisons, 79,015 positive Newton coefficients, and 4,526,212 interval boxes. An independent reconstruction checked all five obstructions and 7,475,665 boxes.

## Substantial partial theorems and negative findings

- **Tree-transmission ties.** The [window theorem](../Tree-transmission/ties/arithmetic/effective/windows/README.md) shows that a cluster of more than 12 ties in one fixed shift triple forces every tie in the short power window onto one rational line, with two simultaneous Diophantine approximations and explicit denominator bounds. This reduces the problem to fewer than `2*10^36` exceptional lines plus fewer than `2.2*10^39` isolated candidates, but does not locate the final tie or bound points on an exceptional line.
- **OEIS A369303.** The [symbolic queue package](../A369303/symbolic/README.md) reduces each of eight leading-8 trials below `10^28` outputs at scale `10^31`, while proving that two request cutoffs switch order more than `6*10^21` times. A referee found that the first interval-score recursion understated matched proper-set prefixes; the recursion was replaced by exact prefix/suffix/interval maxima and the entire package was rerun. The eventual leading-8 bit remains unknown.
- **Erdos Problem 614 at `k=13`.** The [arc-frontier package](../Erdos-614-fifteen-vertices/arc-frontier/README.md) constructs, for every tournament, finite admissible girth-ten graphs saturating both current colored-triangle inequalities. It proves `C_2/S=(m-1)/8` is unbounded and the covered-path frontier tends to `3/2`. Therefore the shared-middle-edge incidence inequalities alone cannot improve the linear coefficient interval `[2/5,11/20]`. A global endpoint-consistency saving remains possible and would improve the upper coefficient by exactly `delta/3`.

## Review record

Every research package received an independent Astra/xhigh adversarial review. The derangement frontier and its forward addendum received three reviews total. Reviewers replayed the advertised exact computations, rebuilt key ranks or interval covers independently, and checked source dependencies. The A369303 review forced a substantive correction before publication; the Erdos review forced removal of a contradictory extra arrow in an intermediate construction. No blocking error remained in the corrected packages.

## Sharpest next questions

1. Expand or evaluate the optimal span-70 derangement recurrence without the `886 x 887` pencil.
2. Decide whether any order above 21 needs three copies in the tenth greedy gap, then derive the exact tenth-term quasipolynomial.
3. Determine the next restricted Shankar exponent after omitting the fourth odd edge band.
4. Bound integral points uniformly on one exceptional tree-tie plane cubic.
5. Preserve hole identity while separating temporarily coalesced A369303 request queues.
6. Prove or refute a global `C_2 <= (1/4-delta) n d^4 + o(nd^4)` consistency saving for Erdos 614.
