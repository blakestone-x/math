# Big Math Research — checkpoint 15

**13 December 2026 (US Central) · Six GPT-6.3 Astra / extra-high research tracks and seven adversarial reviews**

This checkpoint closes the remaining finite gap for the tenth greedy \(B_h\) term, refutes and replaces the next proposed Shankar exponent, and completes the minimum recurrence-degree formula for every polynomial filter of the five-cell derangement series. Three other tracks give rigorous partial advances. Every result is an AI-assisted proof proposal awaiting external specialist review, formal verification and priority confirmation.

## Complete theorem-level results in their stated scope

### 1. The tenth greedy term at every positive order

The [complete finite package](../Greedy-Bh/tenth/finite/README.md), combined with the earlier prefix and tail theorems, determines \(\gamma_{10}(h)\) for **every positive integer \(h\)**.

- The 23,152 previously open orders \(172\le h\le23{,}323\) are all classified.
- Exactly two skipped values require three uncancelled copies in a collision:
  \[
  (h,x)=(5,21506),\qquad(21,3048576791).
  \]
- No skipped value at any order requires four copies.
- The corrected contact formula starts sharply at \(h=2{,}654\).
- The eventual quasipolynomial continuation first becomes a lower bound at \(h=8{,}024\), its sign rule becomes exact at \(h=11{,}395\), and the formula itself becomes exact at \(h=23{,}324\).
- There are 4,483 decreases through order 23,323. Relative to the eventual sign pattern there are 683 finite exceptions.

The computation uses 66 deterministic batches, 283,582,166 shared boxes, 7,595,927,951 integer boxes and 1,490,587 singleton tests. Every batch transcript, digest and partition passed validation. Two independent reviewers reconstructed the contact cones and low-order signed searches; one ran a 39,110,087-state complete residual proof at \(h=172\). A second full uncached run and formal verification remain outstanding.

### 2. Nine further sharp Shankar obstructions

The [obstruction hierarchy](../Shankar-lattice-words/log-concavity/obstructions/README.md) disproves the checkpoint-14 suggestion that the next exponent is the \(O_{11}\) edge limit. The finite comparison \((k,j)=(6,3)\) is smaller, giving the exact sharp exponent

\[
\boxed{\log_{8/5}\!\left(\frac{8369449}{3456899}\right)
=1.881296340152\ldots}
\]

with equality only at \((6,3)\). The package then proves eight further sharp stages, including the \(O_{11},O_{12},O_{13},O_{14},O_{15}\) limits and three isolated finite obstructions, followed by strictness at \(65/34\). The next sharp exponent remains open.

The proof covers 60,492 complete positions, 1,354 bridge comparisons, 117,712 positive Newton coefficients, five exact cancellations and 1,215,982 interval boxes. The independent review used two alternate interval implementations totaling more than 3.2 million boxes.

### 3. Minimum recurrence degree for every polynomial filter

The [degree package](../Derangement-limits/transcendental/d-finite/equation/profile/compact/degree/README.md) completes the optimal pair for every polynomial filter. Write

\[
H=z^uDK,\qquad D=\gcd(H,R),\qquad K(0)\ne0,\qquad f=\deg K,
\]

where \(R\) is the degree-43 rational-coordinate denominator. Then the minimum span and the minimum degree at that span are

\[
(s,m)=\left(70-\deg D,\;603+10f-\kappa-\delta\right).
\]

Here \(\kappa\) is the explicit pairing of root multiplicities of \(K\) with the leading symbol of the span-27 recurrence, and \(\delta\ge0\) is an explicitly computable univariate gcd defect formed from maximal minors. Both corrections vanish generically.

For degree-one residual filters, exactly **17,022** nonzero complex roots have \(\delta=1\); all are algebraic and nonrational. The 20 roots of the leading symbol contribute the predicted multiplicity loss. The original \(D_0\) pair remains \((70,603)\). For residual degree at least two the formula decides each exact input, while a geometric description of the full exceptional locus remains open.

## Substantial partial theorems

### Tree-transmission ties

The [height package](../Tree-transmission/ties/arithmetic/effective/windows/count/height/README.md) improves the effective second-stage bound from

\[
K\le2^{3300}H^{356}
\]

to

\[
K\le2^{1500}H^{53},
\]

and to \(K\le2^{1500}H^{30}\) when the quadric section contains a rational line. Every further tie on such a relation has \(H>2^{280}\) and \(H>K^{1/59}\); the rational-line version gives \(H>2^{496}\) and \(H>K^{1/34}\). This does not provide a uniform last-order bound because existence of a bounded-height covering relation remains ineffective.

### A369303

The [exchange package](../A369303/exchange/README.md) tracks the first cutoff exchange between requests 57 and 87 in all eight leading-8 trials while preserving exact hole identities. In the eighth trial, request 57 first overtakes request 87 after 80,628,540,788 outputs. The two cutoffs exchange order 76,656 times before the first ordinary contact.

The trial is continued through 91 contact batches to 8,801,254,211,200 outputs; together with the first seven exchanges, the checkpoint certifies **9,328,952,856,238 additional outputs**. The eventual leading-8 bit remains open.

### Erdős Problem 614 at \(k=13\)

The [pressure package](../Erdos-614-fifteen-vertices/pressure/README.md) proves that the fraction \(\eta\) of twelve-cycles with a nongood arc satisfies

\[
\eta\ge \frac{141}{25}d^{-1/3}-O(d^{-4/9}).
\]

Near the incidence frontier, every subgraph retaining edge fraction \(s>0\) contains at least

\[
\left((1-\sqrt{1-s^3})^4-o(1)\right)\frac{nd^4}{4}
\]

inherited type-two ten-cycles. Extracting a fixed-density subgraph with \(o(nd^4)\) ten-cycles would therefore give an explicit strict linear saving. A finite extension theorem shows why arbitrary high-girth cores alone cannot force the desired constant. No fixed positive failure fraction is proved, and the coefficient interval remains \([2/5,11/20]\).

## Review record

Every package received an independent hostile review. The complete tenth-term classification received two. Reviewers independently reconstructed finite rows, signed-sum minima, interval covers, maximal-minor resultants, Fourier certificates, height interpolations, queue exchanges and graph-pressure inequalities. The A369303 review exposed a missing explanation of a prefix boundary; the author added it and rebuilt the manuscript. The derangement review contained damaged control characters in its first rendering; the reviewer repaired the publication file and rechecked every formula.

No blocking mathematical error remained. These are internal AI reviews, not external peer review.

## Sharpest next questions

1. Determine exactly which finite tenth-term orders have maximum skip cost one rather than two; formally verify the complete table.
2. Determine the next Shankar exponent after the nine new obstructions.
3. Describe the quadratic and higher residual-filter defect loci geometrically, especially over \(\mathbb Q\).
4. Produce a bounded-height covering relation for every tree tie, or otherwise bound the last possible order.
5. Continue the A369303 trials to the boundary stops that decide whether the earlier holes survive.
6. Upgrade the Erdős nongood-arc fraction from order \(d^{-1/3}\) to a fixed positive constant, or find a different source of linear saving.
