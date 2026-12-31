# Verification

## Exact scope

For each fixed integer r≥1, N tends to infinity with ambient dimension d=N−1−r. Pair distances are at least two. The theorem is unrestricted over all feasible Euclidean configurations. It supplies the sharp expansion and structural properties of minimizers, not a finite exact optimizer or uniqueness claim for r≥2. No new source-resolution count is claimed for r=1. The separate restricted four-active-vertex question is not needed or included.

## Analytical verification

Two independent nonauthor reviewers each reconstructed and passed the full second- and third-order arguments.

- Centered Gram characterization and explicit representative-clique feasibility: exact rank from contrast and symmetric 2-by-2 blocks; no numerical geometric optimization.
- Trace deficit and matching localization: nonnegative deficits, disjointness of high-projection edges, rank count, perturbative spectral separation, both diagonal and cross-pair mass identities.
- Refined Schur complement: exact nullity and complement gap, projection into the pair-difference space, inverse comparison with the factors 1/8 and 1/4, correct first and second powers of N, and comparison of core and outside-core excess.
- Matching lower and upper third coefficient, and row-imbalance argument for representative concentration. Uniformity is for fixed r only.
- Both reviews independently checked the exact prior r=1 scope and the finite-dimensional source normalization. No simulation or numerical eigenvalue calculation is used as a proof; no external formalization or peer review is asserted.

## Prior and overlap

Primary source: [2612.45060v1](https://arxiv.org/html/2612.45060v1), December 28, 2026, particularly the introductory formulation and finite candidate reduction, and Theorem 9.5 on five spheres. The repository already contains the [exact all-dimensional d+2 bipyramid theorem](https://github.com/blakestone-x/math/tree/df3f131cd4388f3be6ed305bbfaac747f3f01750/Geometry/Ayala-Hoffmann-Vilaxa-Sphere-Packing-DPlusTwo-Second-Moment-Bipyramid-20261229), stronger than the r=1 asymptotic. Exact source and relevant live paths, archived notes, recent ninety days and older primary literature were screened for fixed affine-rank deficit asymptotics. No exact matching r≥2 result was located in that search; this is provisional priority, not an exhaustive claim. Sloane–Hardin–Duff–Conway's original minimal-energy sphere clusters and Agrell's finite packing database are acknowledged; ordinary spherical codes and asymptotic density packings have different constraints.

## Reproduction

Compile the standalone LaTeX manuscript with pdfLaTeX twice. All substantive arguments are analytic; no external scripts, randomized experiments, or hidden computational certificates are required.