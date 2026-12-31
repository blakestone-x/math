# Weighted shared groups and joint metric–tilt optimization

Two scoped analytical extensions to the canonical positive-basis cosine-measure reduction.

## Results

1. When the normalized Gale extremes form a simplex (q=k) and there are at most three shared directions, arbitrary residual dimensions d_i satisfy R² ≥ sum d_i²+3r. Thus every near-maximal deficit t=n−k, k≥t, in this structural class obeys the sharp balanced value k+3t with the usual orthogonal triangle/pair equality. The three-shared result reuses the previously exact all-angle certificates through weighted nonnegative-mean witnesses. The weighted central radius cap and all required old domain bounds are checked explicitly; there is no assumption of pointwise unweighted domination on negative coordinates.
2. For a fixed retained central coordinate arrangement in the finite-deficit tilt problem, joint optimization of the linear metric and tilt is a finite union of attained semidefinite programs. A finite choice of witness extreme rays encodes shared essentiality. Rational data give rational SDP coefficients; no universal rational optimizer is asserted.

Neither theorem solves unrestricted t≥4, the remaining varying-arrangement optimization, or arbitrary spherical covering.

## Reproduce

Compile `paper.tex` twice with `pdflatex`. These are analytical extensions. The existing exact interval checkers and their replay evidence are pinned in the earlier full-size three-shared theorem; no fresh checker run or changed checker domain is claimed here.

## Pinned dependencies

- [Original conjecture](https://arxiv.org/abs/2612.30920).
- [Weighted two-shared preceding partial result](https://github.com/blakestone-x/math/tree/7ec2e394227deda0c8571607166d702b12f9114f).
- [Complete size 2n−3 exact witness certificates](https://github.com/blakestone-x/math/tree/e2f2e4c58ef0a7c3a96c96f617466857c708cbfb).
- [Canonical reduction](https://github.com/blakestone-x/math/tree/a2190aeb428a9f84b7e7a9e2ec9236b3d3b3e3e6/Geometry/Kelvin-Jarry-Bolduc-Acute-Two-Shared-Paired-Positive-Basis-Sharp-20261231/All-Size-Lossless-Canonical-Gale-Core-Criterion).
- [Finite-deficit active tilt theorem](https://github.com/blakestone-x/math/tree/72459886).

Credit to [Evidence Press](https://doi.org/10.5281/zenodo.24242263) for direct-sum/shifted-hull mechanisms, [Liu](https://hexagonmath.org/pdf/2612.04835v1) for centered cone-volume mean, and classical Schur complement/polyhedral extreme-ray tools.