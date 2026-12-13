# Big Math Research — checkpoint 18

**13 December 2026 (US Central) · Six GPT-6.3 Astra / extra-high research tracks, six hostile reviews and one cross-package audit**

This checkpoint finds the sharp onset of the exact two-copy count in the tenth greedy gap, proves the next 41 stages of the restricted Shankar hierarchy, and reduces every rational quadratic recurrence defect to one explicitly isolated 173-adic candidate. Three other tracks strengthen large finite and asymptotic results without claiming their parent open problems. Every result is an AI-assisted proof proposal awaiting external specialist review, formal verification and priority confirmation.

## Complete theorem-level results in their stated scope

### 1. Sharp onset of the cost-two quasipolynomial

Let \(N_2(h)\) count skipped integers between the ninth and tenth greedy \(B_h\) terms whose minimum uncancelled collision multiplicity is exactly two. The [onset package](../Greedy-Bh/tenth/cost/density/onset/README.md) proves that the previously established eventual quasipolynomial of least period 298,378,080,000 is exact for every

\[
h\ge 53,324,
\]

and that this onset is sharp. At \(h=53,323\), the actual count is

\[
477,194,836,193,535,036,466,
\]

which exceeds the corresponding eventual value by **1,077**. The complete transition table begins at the tenth-term onset \(h=23,324\): it has 2,989 nonzero signed corrections, 2,871 positive and 118 negative, and records the last failure in each residue class modulo 30. At \(h=56,323\), four new and five missing vertex cones cancel exactly, illustrating why the geometric cutoff can be later than the counting onset.

The proof checks 9,480,359 cover boxes, 4,116 shifts, 1,667 bulk bases, 2,436 layer bases and 1,293 primitive sign tests. The hostile reviewer regenerated the full correction table, all 30 last-failure labels, the 1,077 discrepancy and the later cone cancellation with an alternate perturbation order.

### 2. Forty-one sharp stages beyond the first accumulation

The [beyond-omega package](../Shankar-lattice-words/log-concavity/beyond-omega/README.md) proves that after the first accumulation and removal of the \((12,4)\) obstruction, the next sharp exponent is

\[
\log_{30/23}\!\left(\frac{348520656050}{208247892669}\right)
=1.938133994639388\ldots,
\]

with equality only at \((19,4)\). It classifies **41 consecutive stages** after \(\omega\): 36 have a unique finite equality and five are strict residual-band limits, at offsets 47, 10, 49, 51 and 12. After all 41 removals, every retained comparison is strict at \(973/500=1.946\).

The proof checks 60,492 comparisons through row 285, 121,984 positive Newton coefficients with five leading cancellations, 1,395,301 main cover boxes and 1,611,643 altered-cover boxes. A deliberately overextended cumulant estimate fails in 141 diagnostic cases, so the size restriction is essential. The residual offset 53 gives the next upper candidate \(1.946103283749487\ldots\); its sharpness and the possible second accumulation remain open.

### 3. One 173-adic quadratic of defect two

For the five-cell derangement series, the [rational-parameter package](../Derangement-limits/transcendental/d-finite/equation/profile/compact/degree/locus/rational/parameters/README.md) proves that every admissible monic quadratic over \(\mathbb Q_{173}\) has defect \(\delta\le2\), and exactly one has \(\delta=2\). Its reductions are

\[
K_*\equiv z^2+157z+49,
\qquad D_*\equiv t^2+154t+29\pmod{173}.
\]

Consequently, over \(\mathbb Q\), defect one has a unique simple rational parameter, while defect two has at most one monic filter: the unique local lift above. If that lift is rational, both its filter and parameter polynomial have primitive height greater than \(10^{6000}\). The rationality of the local lift remains open, and the least rational defect degree therefore remains in \([2,20]\).

The proof exhausts all local interior, symbol, infinity and boundary reductions, verifies a nonsingular four-equation Jacobian, and lifts exact lattices through modulus \(173^{4096}\). The reviewer rebuilt the operator byte-for-byte and independently reproduced the full lift, height certificates and endpoint/tangent checks.

## Substantial partial theorems

### Tree-transmission ties

The [rational-lines package](../Tree-transmission/ties/arithmetic/effective/windows/count/height/derivative/gaps/lines/README.md) extends the exact census to **\(2^{100,000,000}\)**: only \((27,4)\) and \((86,7)\) tie. Every comparison from \(2^{260}\) through that endpoint has score difference greater than \(2^{-27}\sqrt n\) in magnitude. For every admissible point on a quadratic relation of height \(H\),

\[
K\le2^{1,750,430}H^{25614/833}U^{32/5},
\qquad U=\max(1,|D|).
\]

Every later tie requires every relation to satisfy \(H>2^{1,622,483}\) and \(H>K^{50/1541}\). Integral scores on any rational line of the 88 shifted cubic surfaces satisfy \(|D|<2^{93000}\), and the line direction has rational height below \(2^{15699}\). A separate negative theorem proves that any fixed proper rational projection below the ten quadratic coordinates loses the desired power saving on the relevant real branches, leaving integral-lattice, varying-coefficient and higher-degree routes open.

The independent replay tested 9,855,581,085 coefficient pairs, retained 501,178,460, matched all 202 transcript rows and reproduced all 88 incidence polynomials with fresh modular witnesses. It found no additional tie. No argument yet forces a sufficiently small relation at every later tie, so the global last tie remains open.

### A369303

The [retirement package](../A369303/retirement/README.md) proves two earlier necessary tests for clearing the protected final holes before the singleton-8 stopping event. Complete clearance requires more than **32.60%** of the protected band to disappear before \(\tau_5\); before \(\tau_6\), the requirements rise above **72.52%** of the band and **63.85%** of the no-8 subset. The exact lower bounds are

\[
a_5\ge3,543,448,163,854,419,891,939,
\]

\[
a_6\ge7,880,985,694,159,978,768,575,
\qquad
x_6\ge486,876,886,768,632,858,362.
\]

Under the explicit condition that none of four shared requests reaches the last hundred before \(\tau_7\), the proof supplies a simultaneous five-test ladder from \(\tau_3\) through \(\tau_7\), ending at the prior 91.32%/95.96% clearance threshold. An exact replay at \(B=8,000\) violates the large-scale capacity bound, showing that the stated scale hypotheses are necessary. These are necessary conditions only; the actual late-scale counts and the eventual leading-8 bit remain open.

### Erdős Problem 614 at \(k=13\)

The [variance package](../Erdos-614-fifteen-vertices/variance/README.md) improves the negative \(n^{14/15}\) multiplier in the upper bound from 1.89 to **\(48/25=1.92\)**:

\[
g(n)\le(n/2)^{6/5}+\frac{11}{20}n
-\frac{48}{25}\frac{2^{1/15}}{10}n^{14/15}+O(n^{13/15}).
\]

Separately, for the split graph of an admissible girth-at-least-seven graph of mean degree \(d\ge(n/2)^{1/5}\), the fraction \(\eta\) of twelve-cycles with a nongood four-edge arc satisfies

\[
\eta\ge\frac{63}{4}d^{-1/3}-O(d^{-2/5}).
\]

The reviewer found a real overestimate for large incomplete charts. The corrected proof uses the valid bound \(F_r\ge18a-26\) on the guaranteed half of each chart; the weighted mean still exceeds \(2a\) for \(a>200\). The reviewer then reproduced all 134,160 exact certificate points. Both improved coefficients survive, but the guarantee still tends to zero and the limsup linear coefficient remains in \([2/5,11/20]\).

## Review record

Each package received an independent hostile review, followed by a seventh cross-package scope and link audit. Review forced one substantive repair to the Erdős large-chart argument before publication. The tree reviewer independently rebuilt the graph-distance bridge, line equations and full 9.8-billion-pair sieve. The other reviews used alternate perturbations, regenerated row tables, a complete 173-adic lift, independent decimal-word counts and damaged-certificate controls.

No blocking mathematical error remained in the final packages. These are internal AI reviews, not external peer review; novelty and priority remain provisional. The tree last-tie problem, A369303 eventual bit, Erdős linear coefficient, rationality of the derangement lift, and next Shankar accumulation are not claimed solved.

## Sharpest next questions

1. Count cost-two skips below order 23,324, including the two cost-three orders.
2. Decide whether residual offset 53 is sharp at Shankar stage \(\omega+42\), then classify any second accumulation.
3. Decide whether the isolated 173-adic quadratic lift is rational.
4. Use integrality on the tree zero-score cubic to force a relation of height at most \(K^{50/1541}\) at every remaining tie.
5. Evaluate the actual A369303 protected-hole count at the first singleton 8 reaching \(5T\).
6. In the Erdős problem, force a fixed fraction of missing arrows or uncovered arcs when heavy branches are sparse.
