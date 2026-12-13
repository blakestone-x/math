# Big Math Research — checkpoint 16

**13 December 2026 (US Central) · Six GPT-6.3 Astra / extra-high research tracks and six adversarial reviews**

This checkpoint completely classifies the maximum collision cost in every tenth greedy gap, proves six further sharp stages in the restricted Shankar hierarchy, and gives a geometric classification of recurrence-degree defects for every residual filter degree at least two. Three other tracks give rigorous partial advances. Every result is an AI-assisted proof proposal awaiting external specialist review, formal verification and priority confirmation.

## Complete theorem-level results in their stated scope

### 1. Maximum collision cost in every tenth greedy gap

The [cost package](../Greedy-Bh/tenth/cost/README.md), together with the earlier minimality and tail theorems, determines the maximum uncancelled multiplicity needed by a skipped integer between the ninth and tenth greedy terms for **every positive order**.

- At order 1 the gap is empty.
- The maximum cost is three only at orders 5 and 21, for the skips 21,506 and 3,048,576,791 respectively.
- From the sharp onset 4,124, the cost is one exactly on the five residue classes \(1,5,11,15,21\pmod {30}\), and two on the other 25 classes.
- Before that onset there are exactly 1,207 corrections: 1,156 changes to one, 49 changes to two and the two changes to three.
- The least eventual period is 30, with densities \(1/6\) and \(5/6\). From the sharp joint onset 11,395, the cost/sign process has least period 36,000; \(375/376\) of decreases land in a cost-one gap in relative density.

The finite proof partitions every order below 23,324. It validates 17,030 short witnesses and covers 2,954 residual orders with 55 exhaustive batches totaling 107,635,939 shared boxes, 3,740,733,488 integer boxes and 422,401 singleton tests. The hostile reviewer replayed the aggregate checks and six scalar batches, independently recomputed 18,330 proposed points, the two triples, every cumulative count and both period claims. A second full replay of all 55 new batches remains desirable.

### 2. Six further sharp Shankar stages

After the fifteen odd edge bands and eight finite comparisons removed in checkpoint 15, the [six-stage package](../Shankar-lattice-words/log-concavity/six-stages/README.md) proves that the next sharp exponent is

\[
\boxed{\log_{16/11}\!\left(\frac{16749018724}{8173756085}\right)
=1.914661517657\ldots}
\]

with equality only at \((k,j)=(10,11)\). Cumulative omission then gives, in order, the \(O_{16}\) edge limit, finite obstructions at \((10,12)\) and \((12,14)\), the \(O_{17}\) edge limit, and the finite obstruction \((12,13)\). After all six omissions every comparison is strict at exponent \(123/64\).

The proof covers 60,492 complete positions, 1,354 bridge comparisons, 117,430 positive Newton coefficients, two exact leading cancellations and 1,591,545 interval boxes. The reviewer reproduced both Python transcripts and the submitted grid, then certified an independent 2,482,851-box interval cover and direct transitions through row 70. The proposed \((10,3)\) value is only the next upper candidate, not a proved sharp stage.

### 3. Geometry of every recurrence-degree defect locus

For the five-cell derangement series, let \(K\) be a monic residual filter of degree \(f\ge2\). The [defect-locus package](../Derangement-limits/transcendental/d-finite/equation/profile/compact/degree/locus/README.md) proves that the projective closure \(C_f\) of filters with positive extra degree defect is a single absolutely irreducible hypersurface over \(\mathbb Q\) of degree

\[
\boxed{\deg C_f=16,742+280f.}
\]

Its general point has defect one. For quadratics, \(C_2\) is a plane curve of degree 17,302; away from filters dividing the square of the leading symbol, membership is exactly the exceptional condition. The normalization has genus at least 106, so every fixed number field contains only finitely many exceptional monic quadratics. Whether an admissible rational quadratic exists remains open.

For every \(f\ge20\) there is a rational exceptional family of dimension \(f-2\); for \(f\ge28\), the whole hypersurface is rational over \(\mathbb Q\) and rational exceptions are Zariski dense. The review independently checked three modular transitivity witnesses, a second birationality fiber, all 210 symbol-pair exclusions, endpoint ramification, degree 17,302, genus 106 and the two rationality thresholds. These statements inherit the previously proved operator and degree theorems.

## Substantial partial theorems

### Tree-transmission ties

The [derivative package](../Tree-transmission/ties/arithmetic/effective/windows/count/height/derivative/README.md) gives three effective single-relation bounds, including

\[
K\le 2^{27000}H^{31},
\]

and an effectively computable exponent \(15+\sqrt{246}+\eta\) for every \(\eta>0\). A translated continued-fraction sieve classifies every order through \(2^{1,200,000}\): only orders 27 and 86 tie. Every further tie must satisfy both \(H>2^{18,787}\) and \(H>K^{1/32}\) on every quadratic relation. A separate obstruction proves that the near-tie strip alone cannot produce the needed covering relation. The last possible tie order remains unknown.

The reviewer caught a lower-endpoint exposition error; the author repaired the proof and exact checker before publication. Two full sieve variants then returned zero surviving residues, and all exact identity and stress tests passed.

### A369303

The [boundary package](../A369303/boundary/README.md) advances the eight exact restart states by **41,707,605,252,385,401,166,641,012,112** choices in aggregate. At the first crossing of \(8T\), the certified terminal band contains 10,866,939,237,259,914,118,047 specified holes, including **762,499,536,049,318,910,019** that lack the digit 8.

An initial enlargement argument failed while the manuscript was being written. The corrected proof uses factor 14 at general contacts and factor two only when exactly two selector pairs can be missing. The reviewer independently rebuilt all seven terminal-band counts and the contact induction. These holes need not survive until the output equals \(8T\), so the eventual leading-8 bit remains open.

### Erdős Problem 614 at \(k=13\)

The [adjacent-mark package](../Erdos-614-fifteen-vertices/adjacent/README.md) improves the negative \(n^{14/15}\) multiplier from 1.88 to \(189/100=1.89\), and doubles the certified nongood-arc coefficient:

\[
\eta\ge \frac{567}{50}d^{-1/3}-O(d^{-4/9}).
\]

The proof uses two score thresholds and an exact adjacent-mark correction on twelve-cycles. The reviewer replayed all 97,917 rational mesh values and independently checked the spectral and interpolation margins. The gain is sublinear: no fixed positive failure fraction is proved, and the linear coefficient interval remains \([2/5,11/20]\).

## Review record

Each package received an independent hostile review. Reviewers reconstructed modular elimination, interval covers, finite signed collisions, continued-fraction sieves, decimal-contact bounds and spectral cycle counts. The tree reviewer forced an endpoint correction before publication. The A369303 author discarded an invalid enlargement step and replaced it with a weaker certified argument before review. No blocking mathematical error remained in the final packages.

These are internal AI reviews, not external peer review. Claims of novelty and priority remain provisional.

## Sharpest next questions

1. Determine the asymptotic fraction of skips attaining cost two in each of the 25 eventual two-copy residue classes.
2. Prove or refute the candidate next Shankar exponent at \((10,3)\).
3. Decide whether \(C_2(\mathbb Q)\) contains an admissible exceptional quadratic, and determine the least rational defect degree.
4. Force a quadratic relation of height at most \(K^{1/32}\) at every tree tie beyond the census, or derive a different absolute last-order bound.
5. Determine whether the 762,499,536,049,318,910,019 specified A369303 holes can all acquire predecessors before the output equals \(8T\).
6. Convert the Erdős adjacent-mark gain into a fixed positive nongood fraction or another linear saving.
