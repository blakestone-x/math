# Big Math Research — checkpoint 14

**13 December 2026 (US Central) · Six GPT-6.3 Astra / extra-high research tracks and seven adversarial reviews**

This checkpoint attacks every lead left by checkpoint 13. Four tracks produce complete theorem-level answers in their stated scope. Two give substantial partial advances without resolving their parent open problems. All claims are AI-assisted proof proposals awaiting external specialist review, formal verification and priority confirmation.

## Complete theorem-level results in their stated scope

### 1. Exact eventual tenth greedy term

The [tenth-tail package](../Greedy-Bh/tenth/tail/README.md) gives the exact tenth positive greedy \(B_h\) term for every order

\[
h\ge 23{,}324.
\]

The onset is sharp: the formula fails at \(h=23{,}323\). The 57,000 quasipolynomial rays have least common period **324,000**. The sign of the step \(\gamma_{10}(h+1)-\gamma_{10}(h)\) has least period **36,000** and decreases with exact density

\[
\frac{188}{1125}.
\]

From the onset, every skipped integer has collision cost one on residues \(1,5,11,15,21\pmod {30}\) and at most two elsewhere. Thus there are no further three-copy skips in the tail. The 23,152 orders \(172\le h\le23{,}323\) remain unclassified.

The package certifies 57,000 target rays, 22,500 witness rays and 28,664,791 interval boxes. Two hostile reviews independently regenerated the rays, least periods, sign counts, direct boundary searches and alternate covers.

### 2. Eight further sharp Shankar exponents

The [deeper hierarchy](../Shankar-lattice-words/log-concavity/deeper/README.md) proves that, after the checkpoint-13 omissions, the next sharp exponent is

\[
\log_{6/5}\!\left(\frac{1796915573306919}{1298811411973240}\right)
=1.780492019839\ldots .
\]

It then determines seven more successive sharp stages: the \(O_6,O_7,O_8,O_9\) edge limits, the isolated equalities at \((6,2)\) and \((4,3)\), and the \(O_{10}\) edge limit. After those obstructions are removed, strict exponent \(15/8\) holds. The next exact exponent remains between \(15/8\) and the \(O_{11}\) limit \(1.883083608398\ldots\).

The proof uses 60,492 exact finite comparisons, 117,921 positive Newton coefficients, six exact cancellations and 835,649 interval boxes. The referee independently regenerated every complete row through 285, checked 56,924 upper entries and ran an alternate 1,924,652-box partition.

### 3. Optimal polynomial filtering of the derangement recurrence

The [compact recurrence package](../Derangement-limits/transcendental/d-finite/equation/profile/compact/README.md) keeps the original \(D_0\) theorem unchanged: minimum span 70 and minimum degree 603. It classifies every polynomial filter.

If \(R\) is the degree-43 rational-coordinate denominator and \(H\ne0\), the minimum eventual recurrence span of \([z^N]H(z)D_0(z)\) is exactly

\[
70-\deg\gcd(H,R).
\]

No polynomial filter can beat span **27**. For every divisor \(H\mid R\), the full span-degree frontier translates exactly. Filtering by \(R\) yields a \(27\times28\) determinant evaluator and reconstructs the original counts from 27 filtered and 43 original values. All 954 updates through index 1024 agree with the independent moment expansion. The minimum coefficient degree for arbitrary filters not dividing \(R\) remains open.

### 4. Effective global count for tree-transmission ties

The [tie-count package](../Tree-transmission/ties/arithmetic/effective/windows/count/README.md) proves:

- at most 12 ties in a fixed shift triple in each original short power window;
- at most 24 ties on any fixed projected rational line for \(K\ge2^{16384}\);
- fewer than \(2\cdot10^{37}\) possible tie pairs globally.

The result replaces the prior \(2.2\cdot10^{39}\) exceptional candidate count and, crucially, bounds points on the exceptional lines. It covers singular irreducible cubic sections and excludes the extra rational resultant root. It does **not** locate the last tie or prove that orders 27 and 86 are the complete list.

## Substantial partial results

### A369303

The [grouped-request algorithm](../A369303/groups/README.md) separates nine temporarily coalesced requests while preserving every hole identity. It processes

\[
115{,}004{,}406{,}131{,}650
\]

genuine greedy outputs across the eight leading-8 trials, in polynomial digit time, and records exact restart states. At the next state two exceptional pair requests can both depend on the suffix. The eventual leading-8 bit remains open.

### Erdős Problem 614 at \(k=13\)

The [twelve-cycle package](../Erdos-614-fifteen-vertices/twelve-cycles/README.md) proves, in the split graphs used by the linear-error method,

\[
\#C_{12}(H)=\frac{nd^7}{24}+O(nd^{13/2}),
\]

with a uniform four-path completion estimate. If a positive fraction \(\varepsilon\) of these cycles fails the required distinct-neighbor pattern, the upper linear coefficient improves by \(\varepsilon/144\). No positive \(\varepsilon\) is yet proved.

A separate infinite construction achieves the local \(1/4\) incidence frontier with genuine endpoint maps, but its radius-six balls are too large for the finite \(O(d^5)\)-vertex regime. It therefore clarifies why endpoint consistency alone is insufficient without resolving the finite coefficient. The interval remains \([2/5,11/20]\).

## Review record and corrections

Every package received an independent hostile review. The greedy theorem received two. Reviewers rebuilt exact ranks, rays, periods, resultants, interval covers, recurrence residuals, finite graph counts and symbolic queue endpoints. No blocking mathematical defect remained. One A369303 README typesetting defect was corrected before publication.

The reviews rely on the explicitly cited earlier packages for inherited theorems; they are not external peer review.

## Sharpest next questions

1. Classify the finite tenth-term gap \(172\le h\le23{,}323\), especially any further three-copy skips.
2. Determine whether the next Shankar exponent is the \(O_{11}\) limit.
3. Determine the minimum degree at optimal span for filters \(H\nmid R\).
4. Convert the finite tree-tie count into an explicit last-order bound or eliminate every remaining pair.
5. Track the first cutoff exchange between the two exceptional A369303 pairs.
6. Prove a positive distinct-neighbor failure fraction in the Erdős twelve-cycle theorem.
