# Checkpoint 19 · Cross-package review of claims and evidence

14 December 2026 · Independent internal review · AI-assisted

**PASS in the stated scopes.** I compared the six proof proposals, data and individual reviews against [checkpoint 18](../notes/Big-Math-Research-2026-12-13-18.md). I found no outstanding mathematical or publication blocker. These are internal checks. Specialist review, formal verification and priority assessment remain open.

## Greedy sums

[Proof](../Greedy-Bh/tenth/cost/density/finite/proof.md) · [Calculator](../Greedy-Bh/tenth/cost/density/finite/population.py) · [Individual review](run19-greedy-review.md)

The count concerns **distinct skips of minimum cost two**. At orders 5 and 21, removing the known triple in each case leaves one and seven such skips. The quarter cover, old terms, tenth-term minimality and maximum-cost classification remain inputs. I combined the earlier exceptions with the direct table and recovered all 51 nonzero orders in the five eventually zero classes. Their total is 26,004,094. The last is order 421 with 178.

For 6,000 through 23,323, the twelve cover groups contain 14,436 ordinary orders. Adding 2,888 zero orders accounts for the full interval. The box totals are 135,649,472 shared and 607,468,909 individual, with no unresolved points. Summing the regional counts in this interval gives **596,028,799,840,263,895,591**. At 4,124 the region undercounts by 6,492, despite only 6,475 unresolved vectors. The corrected count is 50,485,898,419. The sharp onset of equality for this repaired count remains open.

The exact lookup covers 19,561 orders below 23,324 and leaves 3,762 for the terminating evaluator. I reproduced the individual review’s digest and the sum 596,028,801,823,720,988,324 for the known entries alone. Separately I recovered 1,457 at the untabulated order 122. The counts at 23,323 and 23,324 are 244,705,412,844,080,734 and 295,556,237,330,272,200. The latter uses the earlier signed correction method. The sharp eventual quasipolynomial onset remains 53,324.

## Shankar descents

[Proof](../Shankar-lattice-words/log-concavity/second-accumulation/proof.pdf) · [Schedule](../Shankar-lattice-words/log-concavity/second-accumulation/schedule.tsv) · [Individual review](run19-shankar-review.md)

The restricted hierarchy keeps the original degree and coefficients. I matched the previous 41 entries, then independently recovered every argument and base in the 694-row schedule. I used complete rows through 285, differences starting at row 66 for fixed columns, and step-two differences starting at 100 or 101 for the upper offsets. I also checked all truncated logarithms at 80-digit working precision. The rigorous comparisons use the paper's rational enclosures.

| Stages | Unique equalities | Strict offset limits | Strict column limits |
|---|---:|---:|---:|
| $\omega+1$ through $\omega+41$ | 36 | 5 | 0 |
| $\omega+42$ through $\omega+649$ | 604 | 2 | 2 |
| $\omega\cdot2$ through $\omega\cdot2+44$ | 37 | 6 | 2 |

The first new stage is the strict offset-53 infimum $1.946103283749487\ldots$. Between the last two rows of the table above come infinitely many alternating column-5 equalities, starting at $(602,5),(631,5)$. I checked the reversal at 602 and the interleaving numerically through even row 2,022. The polynomial signs extend it indefinitely. The exponents tend to $1.949590516164873\ldots$. Taking the union of removals gives a higher sharp exponent $1.949626499255022\ldots$ at $\omega\cdot2$, attained only at $(24,33)$.

The Newton totals are 134,435 positives and 27 leading zeros. Doubling the two central bounds and allowing the stated errors leaves both negative on both grids. The earlier packing, sampling and central reductions remain inputs. After the last removal all comparisons are strict at $1.9545$. The value $1.954746313366800\ldots$ from $(44,4)$ is an upper bound for the next stage. Its sharpness remains open. Shankar's original question concerns ordinary log-concavity.

## Derangement recurrences

[Proof and checks](../Derangement-limits/transcendental/d-finite/equation/profile/compact/degree/locus/rational/parameters/irrational/README.md) · [Individual review](run19-d0-review.md)

For monic quadratics with nonzero constant term, the normalized defect is at most one over $\mathbb Q_{293}$. The 283 lifting families concern integral linear coefficient, unit constant coefficient and integral parameter. The Jacobian transcript confirms the $(t,b)$ minor is nonzero in all 283 cases. This is stronger than the final disjunctive assertion in the script and is needed to prescribe the lift of $c$. The projective classes balance as $85556+585+2=86143$. The 9,354 direction tests above the 26 symbol pairs are separate. At $(160,82)$ the normalized minor gives 47 and 181 at $-32,-31$, ruling out the apparent degree-two case.

At 173 the projective total is 30,103. I checked the determinant 14, filter roots 27 and 162 and irreducibility of the parameter quadratic on reduction. Gcd degree survives embeddings, so the unique local defect-two filter cannot have **both** coefficients rational. Its coefficient field has one embedding into $\mathbb Q_{173}$, none into $\mathbb Q_{293}$, trivial automorphism group and degree at least three. The normalizer argument and closure under composita exclude at least one coefficient from every finite nilpotent Galois extension of $\mathbb Q$. The proof does not specify which coefficient or exclude all solvable extensions.

The previous rational exclusions give $\kappa=0$ and primitive height above 32,768 for any positive rational quadratic defect. The only remaining possibility has one simple rational parameter and optimal coefficient degree $623-1=622$ at minimum span. Rational existence is open. The least rational residual degree admitting a defect remains in $[2,20]$.

## Tree transmission

[Proof and checks](../Tree-transmission/ties/arithmetic/effective/windows/count/height/derivative/gaps/lines/spectrum/README.md) · [Individual review](run19-tree-review.md)

The result holds on the bounded rounding strip with $4P-3U-\tau=O(K^{-1})$ for finitely many fixed shifts in $\mathbb Q(\sqrt2,\sqrt3)$. Every fixed $0<\varepsilon<1/4$ allows the five-coordinate minimum $K^{1+o(1)}H^{-4}$ up to $K^{1/4-\varepsilon}$ and its dual $K^{o(1)}Q^{-1/4}$ up to $K^{1-\varepsilon}$. The exact denominator $K/\gcd(K,J,N)$ gives a subpower gcd bound. The order-186 example has gcd two.

I checked the two covolume exponents against the successive minima for relations of total degree at most two. The rank-five kernel has covolume of order $K$ and the rank-nine kernel of order $K^2$. With the norm separation and lower bound, Minkowski gives exponents $1/5$ for the first five and $1/4$ for the last four, summing to two. The Subspace Theorem argument is ineffective. Since $1/5>50/1541$, the strip alone cannot force the earlier sufficient short relation at all large points. This leaves the exceptional points on the zero-score cubic unresolved. The census through $2^{100\,000\,000}$ with only $(27,4)$ and $(86,7)$ is inherited, and the last tie remains unknown.

## A369303

[Proof and checks](../A369303/predecessors/README.md) · [Individual review](run19-a369-review.md)

Use the eighth trial at $T=10^{29}$ with its inherited holes, or a sufficiently large true scale. The crossing is the first output at least $8T$, the stop is the output equal to $8T$, and each count is taken **strictly before** the first singleton 8 answered at or above $pT$ during this transition. Coincident tests are allowed. Clearance of the eight protected no-8 targets in the last ten requires all six bounds.

| Test | Protected uses | Protected no-8 uses | Respective shares exceeded |
|---|---:|---:|---|
| $\tau_5$ | 5,423,434,055,082,122,928,005 | 292,928,710,989,526,849,594 | 49.90% and 38.41% |
| $\tau_6$ | 10,584,490,831,702,275,069,411 | 611,103,148,438,666,970,952 | 97.40% and 80.14% |
| $\tau_7$ | 10,861,601,877,696,992,124,920 | 757,162,176,486,396,916,909 | 99.95% and 99.30% |

I verified each strict percentage against the full sets by cross-multiplication. The sets outside the final hundred are smaller by 82 and 65. The conditional order uses both strict deficits $a_1<10{,}091{,}699{,}258{,}363{,}787{,}001{,}793$ and $a_5<10{,}640{,}392{,}219{,}244{,}275{,}054{,}338$. With clearance these force $B-6$ before $\tau_5$ and consecutive $B-10,B-3,B-9$ by $7,97,7$ after it, where $B=8T$. Failure of a necessary count forces a survivor and the sparse alternative. The bounds give no converse. The actual counts and the eventual leading-8 bit remain unknown.

## Erdős 614

[Proof and checks](../Erdos-614-fifteen-vertices/extreme-scores/README.md) · [Individual review](run19-erdos-review.md)

For $k=13$, the original graph must be admissible, have girth at least seven and mean degree $d\ge(n/2)^{1/5}$. The new estimate measures the fraction of simple twelve-cycles **in the split graph** with a nongood four-edge arc. It improves the coefficient from $63/4$ to $16$ in $\eta\ge16d^{-1/3}-O(d^{-2/5})$.

The score and variance estimates use the same tournament completion. Removing arrows retains the vertex charges, and the corrected large-chart argument gives a mean of at least $9a-14>7a/3$ for $a>200$ in the low-missing-edge case. I recovered the sample counts 121,300 and 196,248 and checked all six integral margins exceed $1/5000$. The paired-weight cancellation and earlier adjacent-mark estimate give $12(8/3)/2=16$. The marking and sampling enumerations are diagnostics. The guarantee tends to zero. The negative $n^{14/15}$ multiplier $48/25$ and limsup interval $[2/5,11/20]$ remain unchanged. The linear coefficient and general problem are open.

## Verification coverage

I replayed the Greedy audit and calculator examples, Shankar finite and diagnostic checks on hash-matched rows and both central grids, both derangement checks on the regenerated operator, the tree checker, all three A369303 transcripts and the Erdős certificate. The individual reviews describe the independent implementations and the larger runs. The Greedy reviewer ran the full six-part replay before the row-initialization repair, then reran the affected covers, examples and geometry checks after the repair. I confirmed that the corrected file and all package files match the final Greedy manifest. There was no second combined six-part run in this audit.

I checked the package and review links at their intended paths and the five PDFs, with lengths 9, 11, 13, 10 and 7 pages for A369303, derangements, Erdős, Shankar and trees. All local targets and internal PDF destinations resolved. The 78 earlier repository targets counted by path and revision resolved. Pinned targets matched the corresponding objects at the reviewed base `2a082ee2`. The tree source list gives page 257 for Zhao's Theorem 7.9.4. I checked the cited Schmidt and Minkowski statements, the signed greedy criterion, the OEIS prefix and the UCSD problem definition. I relied on the earlier project record for the precise Shankar citation because the versioned arXiv text was unavailable in this check.
