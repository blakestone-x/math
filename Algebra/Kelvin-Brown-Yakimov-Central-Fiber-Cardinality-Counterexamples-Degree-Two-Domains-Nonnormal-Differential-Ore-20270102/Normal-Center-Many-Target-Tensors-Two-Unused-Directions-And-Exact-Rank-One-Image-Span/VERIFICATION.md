# Verification record

## Exact mathematical audit

- The exact 10,688-byte candidate on the rank-one-component image nilradical-span classification and the exact 6,953-byte candidate on the two-unused-direction arbitrary one-target tensor realization each received independent full PASS verdicts from Binary and Jordan, in addition to the coordinating review.
- The exact 7,136-byte extension to arbitrary multiple endpoint pairs with shared source ideals also received independent full PASS verdicts from Binary and Jordan, with coordinating review. The optional dimension-one zero target was separately checked by Binary. The shared basis and joint column dependencies, unused intervals, and common axis membership work even for interspersed zero-image targets.
- The proof checks include the dimension of the degree-one nilradical of a nonprincipal target ideal's fiber cone, analytic spread over normal local domains, disjoint-interval polynomial tensor encoding, exact source generator counts with arbitrary column dependencies, complementary factor correction and its positive-characteristic choice of exponents, all zero and small-target cases, scalar weighting, the actual trace-closed order, and domain transfer with enlarged center.
- The final integrated source is 36,117 bytes (SHA-256 7c3aa5fa474837e8dbcae3670cc06417b90d573a449bd3fda5a058a024b8c60b). It subsumes the earlier one-target two-spare-direction sufficient result, but retains the exact high-line-span criterion only for a single target. No fixed-surface-domain assertion is added. Matroid performed an independent complete final fidelity audit of the exact 36,117-byte integrated source and gave FULL PASS without changes.

## Exact computational diagnostics

Executed `python3 check.py` with the recorded PASS output:

- 5,178 component fixtures over F2, F3 and F5, including 144 simultaneous shared-target fixtures;
- 79,329 generator entries;
- 102,111 target product comparisons and 829,229 product monomial terms;
- 90 axis-factor correction fixtures over F257, testing both split two-axis and pure-axis cases in the common target, with 1,152 exact product comparisons;
- 243 many-endpoint fixtures, 22,608 generator entries, 70,039 target product comparisons, and 1,065,460 product monomial terms. These include 249 two-dimensional targets and 227 one-dimensional zero-image targets.

The diagnostic uses exact polynomial coefficient arithmetic and finite-field row reduction, verifying disjoint exponent intervals, independence, reduction modulo the maximal ideal times the target, shared source ideals and exact perturbed-factor corrections via polynomial Euclidean inversion. It is not a formal proof or a novelty certificate.

## Current canonical and external prior gate

Latest canonical main pinned at 32572dd3bdf1a61a4b7de28f0bfb1392c06f6ac2. Complete untruncated category sweeps: Algebra 4,044 entries, Algebraic Geometry 479, Representation Theory 32, notes 3,236, Papers 160, papers 89, Combinatorics 3,578. Main index, both historical archives, README and both README archives, release/catalog/ledger/backlog, programs and coordination ledger were reviewed. The directly adjacent canonical results are the higher-array one-unused-output construction, universal generic-division-chart feasibility theorem, and small-target/common-image-line normal-center classification, cited by immutable revision.

Rolling 90-day external search from 2026-10-04, refreshed 2027-01-02: the nearest primary recent works are Dawn–Saloni arXiv:2612.35244v1 (December 21, 2026), on regularity of Rees algebras and fiber cones for equigenerated two-variable monomial ideals, and Chase et al., *Weighted Veronese rings via convex semigroups*, BLMS DOI 10.1112/blms.70536 (October 27, 2026), on normal semigroup/Veronese rings and their determinantal structure. Older primary directly checked sources include Northcott–Rees 1954 ideal reductions, Herzog–Qureshi–Mohammadi Saem arXiv:1711.08775 (fiber cones of two-variable monomial ideals), Herzog–Zhu arXiv:1904.04988 (three- and four-generator fiber cones), and Eliahou–Herzog–Mohammadi Saem arXiv:1801.07672 (tiny ideal squares). These works concern classical ingredients or adjacent generator, cone and regularity properties, rather than the prescribed multiplication classification/realization theorems. No exact overlap was located in this scoped search. External priority remains provisional.

## Artifact integrity

The final source was compiled twice with pdfTeX/LaTeX. The ten-page PDF was rendered and visually inspected, with no final build warnings. All files have a SHA-256 manifest. No external referee acceptance or formal proof-assistant verification is claimed.
