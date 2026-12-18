# Independently signed or missing pins in arbitrarily many grid layers

December 18, 2026. Independently cold audited. This extends the [unrooted positive-pin theorem](https://github.com/blakestone-x/math/blob/56c6c984174e34711fd0e769d2bae2db6e58eda4/Derangement-limits/unrooted-pins-arbitrarily-many-layers-3793/theorem.md). Keep its geometry: \(r\ge2\) fixed positive \(2\times b\) layers, \(b=2\) or 3, and one tight run per interface of the first row block, in reversed row order at one fixed interstage column gap. Write \(g=2b\).

**Theorem.** The fixed nonempty length formula of 3793 holds for any fixed choice of increasing or decreasing sign independently at each pin. When signs and lengths are free, replace the fixed-length factor \(g^{-\sum k_i}\) there by
\[
   \left(\frac{g+1}{g(g-1)}\right)^{r-1}.
\]
In this union, permitting any subset of the pins to be empty leaves the leading equivalent unchanged. Equivalently the factors above multiply the unsigned, unpinned-scale terms
\[
 \begin{cases}
  r(3\sqrt3/\pi)^r\,2^{-(r-1)}(5/6)\,6^n(\log n)^{r-1}/n,& b=3,\\
  (2/\Gamma(r/2))\,4^n n^{r/2-1},& b=2.
 \end{cases}
\]
Everything is for a fixed number of layers and fixed gap placement, in the distinct unmarked count. No uniform estimate as \(r\) grows with \(n\).

## Intrinsic identification with both signs

Use the common bottom-value prefix of a regular original interpretation and any alternate interpretation, for total pin length bounded by a fixed cap, as in 3793. Its cutoff is above every original pin by more than the localization error. Every original bottom layer piece in every stage survives. There are \(b+r-1\) chunks, consisting of the \(b\) stages and the \(r-1\) intervening pins in prescribed order.

Every original chunk boundary is a **nonunit descent**, namely a drop of at least two in original value ranks. At a boundary involving an ordinary stage, the first or last active layer piece gives a second distinct value on the correct side of the boundary: by positivity it lies entirely below or above the neighboring pin row. At an ordinary interstage boundary the upper layer of the preceding stage similarly gives the extra value. Between consecutive pins an entire active bottom layer row lies between their value intervals. On the other hand an increasing pin has no descents, and a decreasing pin has only unit descents inside, since it uses all integer ranks of its tight row; prefix restriction can only trim an end of that consecutive interval. Every alternate interpretation therefore has at most \(b+r-2\) nonunit descents, because its chunks have none internally. The original attains that maximum. This forces every alternate chunk to be nonempty and identifies all boundaries, then every pin interval. The same cutoff-extreme argument as 3793 excludes a partial alternate pin. Thus on the common regular event all pin placements are canonically determined even across signs and lengths. Singleton signs describe the same plot; longer recovered intervals determine their sign from their internal order.

The terminal endpoint-star calculation of 3793 is unchanged: the pinned runs fix the same strip barriers regardless of sign, so the coarse active orbit and word-end tests are identical. Summing the length penalty with its multiplicity gives \(g^{-1}+2\sum_{j\ge2}g^{-j}=(g+1)/(g(g-1))\) independently at each run. The bounded-length identification extends to the full union by the geometric tail estimate in 3793 with at most a factor \(2^{r-1}\).

## Missing runs merge layers

Fix the subset of missing pins. Across a missing horizontal barrier, merge the two adjacent layers simultaneously in each active row block and each active column block. These mergers preserve positive monotonicity because the equal-layer contributions to each resulting cell concatenate southwest to northeast. No surviving pin lies within the merged row block or at any within-stage column divider; the fixed interstage barrier survives. Each nonempty pattern with at least one missing pin therefore lies in a template with at most \(r-1\) active layers. The marked convolution bound for those layers, summed over all remaining pin lengths and signs with the same polynomial times geometric envelope, loses at least one logarithm when \(b=3\) or a factor \(n^{1/2}\) when \(b=2\). The completely absent option collapses to one layer. Thus adding all missing-run choices does not change the leading count.

Run the [exact decoder checker](check.cjs) with Node.js: it tests 8,192 common-prefix decoder instances for \(2\le r\le7\), both \(b\), and independent monotone signs. This is a finite check of intrinsic decoding, not an enumeration proof or a substitute for the asymptotic word-end argument. Uses the exact localized grid model of 3793 and its credited [Alshammari–Bevan framework](https://arxiv.org/abs/2408.00607). No external peer review or priority claim.
