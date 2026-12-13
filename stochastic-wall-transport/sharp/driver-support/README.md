# Seven-driver lower bound and Fourier-support history

## Unrestricted rank theorem

The [seven-coordinate theorem](seven-driver-lower/README.md) proves that every pointwise orthonormal real eigenframe on shells \(32,33,441,2466,2467\) of \(\mathbb T^3\) has target dimension at least seven. It has no Fourier-support-size assumption. The proof uses cofactor completion, a midpoint restriction on the second-largest shell, exact spacing of the signed permutations of \((0,21,45)\), and a coefficient-space dimension obstruction. Two independent reconstructions and a hostile objection review passed.

This supersedes the open larger-support status recorded by the historical finite enumerations below. It does not prove that seven coordinates suffice, and its heat-transport application separately inherits the certified optimizer-to-eigenframe reduction.

## Completion of the enumerated total-support-12 cases

The [final-role obstruction](total-twelve-final/README.md) eliminates the remaining rank-six support pattern with shell multiplicities (1,1,2,4,4) on shells (32,2466,33,441,2467). A fixed (2+2+2) coefficient-space splitting and a Laurent-polynomial determinant reduce the problem to (d^2+a^2=1) for scalar carriers on distinct positive shells 1 and 409, which is impossible. A fresh referee and hostile reconstruction replayed every collision and shell shift.

Together with the earlier frozen partition replays, every enumerated total-support-12 role is excluded in rank six. This does **not** prove a global seven-driver lower bound: larger support totals remain unless a support-minimality reduction is proved.


## Status

**Internally reviewed proof proposal, 12 December 2026.** Two clean exact
enumerations and a separate adversarial reconstruction passed. External peer
review and proof-assistant verification remain outstanding.

The supported statement is:

> Let \(F_t:\mathbb T^3\to\mathbb R^6\), for
> \(t\in\{32,33,441,2466,2467\}\), be pointwise orthonormal real
> eigenmaps satisfying \(-\Delta F_t=tF_t\). Then the union of their
> Fourier supports contains at least eleven antipodal pairs.

The theorem is conditional on existence of a six-driver frame. It does not
prove that six drivers suffice or that seven drivers are necessary.

## Prominent correction history

An earlier private argument used shared half-sum/half-difference axes as if
they described every collision between two two-pair supports. That was
false: it omitted three-line collisions such as
\[
 p+q=-p+u.
\]
Every conclusion depending on that half-axis-only reduction was withdrawn.

This package does not use that reduction. It starts from the complete
identity
\[
 a_1+b_1=a_2+b_2
 \quad\Longleftrightarrow\quad
 a_1-a_2=b_2-b_1
\]
and represents supports by their full signed-difference sets. The corrected
enumeration was then rebuilt independently. The withdrawal history should
remain in any future public version.

## Files

- support_obstruction.tex — editable manuscript source.
- certificate.py — self-contained exact enumeration.
- fourpair_certificate.py — exact census and energy-polygon check for the
  final ten-pair pattern.
- verify_difference_exhaustive.py — direct signed-sum validation on
  1,161,405 support pairs.
- certificate-output.txt — frozen expected output.
- REVIEW-CHECKLIST.md — required mathematical and computational checks.
- review-a.md and review-b.md — independent reconstruction and objection review.
- independent_fourpair.py and independent_census.py — structurally separate
  exact implementations of the final ten-pair obstruction.

## Reproduction

From this directory run:

    python certificate.py
    python fourpair_certificate.py
    python verify_difference_exhaustive.py
    python independent_fourpair.py
    python independent_census.py
    sha256sum -c SHA256SUMS

The main certificate should include:

    (2,2,2,2,1) four-cliques [0, 0, 0, 0, 0]
    (2,2,2,2,2) five-cliques 0
    (3,2,2,1,1) assignment rows 12 survivors 0
    (3,2,2,2,1) candidate counts [132, 1596, 4296, 17184, 32220, 2952, 984] survivors 0
    dual-triple shell table {(32, 441): [(2466, 24)], (33, 441): [(2466, 48)], (441, 2466): [(2467, 48)]}

The exhaustive verifier should report:

    exhaustive shell-32 support-pair comparisons 1161405

The four-pair certificate should end with:

    energy polygon 2466 > 506 on (32, 33, 441, 2466)
    fully labeled necessary configurations [(32, 2467, 33, (441, 2466), 2016), (32, 2467, 441, (33, 2466), 1008), (32, 2467, 2466, (33, 441), 1008)] total 4032

All certificate decisions use exact integer tuples, sets and counts. There
is no floating-point feasibility threshold.

## What remains open

Supports with eleven or more pairs remain open. The result is a support
lower bound in target dimension six, not a proof that six drivers are
impossible.

A current primary-literature search found no directly matching support theorem,
but this is not a priority determination. External specialist review remains
necessary before relying on the result.
