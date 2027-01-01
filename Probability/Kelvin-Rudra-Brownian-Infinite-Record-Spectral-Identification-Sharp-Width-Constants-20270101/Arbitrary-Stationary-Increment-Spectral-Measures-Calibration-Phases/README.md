# Exact infinite-record identification for arbitrary stationary Gaussian increments

**Status:** complete analytical proof; dual independent mathematical reviews passed, external priority and peer acceptance provisional. Companion to the [Brownian infinite-record theorem (immutable predecessor)](https://github.com/blakestone-x/math/tree/0329becd98d6e5610ff8cd9fac48d03b21c7b0ff/Probability/Kelvin-Rudra-Brownian-Infinite-Record-Spectral-Identification-Sharp-Width-Constants-20270101).

We solve the long-record version of [Rudra's cyclic diffusion identification model](https://arxiv.org/html/2612.49237v1) for Gaussian source levels constructed by cumulative sums of stationary increments starting from zero. The spectral measure κ of the increments may be any finite nonzero symmetric positive measure on the circle, including atomic, singular continuous, absolutely continuous and mixed spectra.

Let λ be normalized circle Haar, h(θ)=2−2cosθ, w(θ)=2+2cosθ. Normalize the source's positive and negative spectral masses by M, obtaining a₊,a₋. For unknown white readout covariance the exact infinite-record temporal region consists of a for which two scalars b₊,b₋≥0 make the four crossed integrals of the positive Jordan part of aₛκ−bₛhλ plus the opposite sign's negative part ≤1, with weights 1 and w. Every such pair has a coherent infinite Gaussian equal-law realization by an initial-level Toeplitz boundary patch. This region is the intersection of all finite regions and of their closures.

## Exact phases

- The only unbounded case is κ proportional to hλ. All other spectra give compact infinite regions and finite-region Hausdorff convergence.
- Unknown covariance leaves the calibrated square unchanged **if and only if κ is purely singular** with respect to λ. Equivalently, the axis (total-width) gain is strict exactly when the absolutely continuous component is nonzero.
- Let κ=kλ+κ_sing and v=max(∫1 dκ, ∫w dκ). The diagonal (balanced-contrast) gain is strict **if and only if** for every active weight r∈{1,w} with ∫r dκ=v, the set {k>0} carries more than half of the total weighted mass of rhλ. The paper supplies exact scalar minimizations for both width constants.
- These phases differ: a nonzero density confined to a sufficiently small arc around zero gives strict axis gain but no diagonal gain.

Source finite arbitrary-K reduction, compressed closure and spatial-width formulas are prior. New exact infinite spectral region, coherent kernel construction and calibration phases are analytical, not sampling-error estimates. Scope cumulative stationary increments with deterministic start, positive mismatch, fixed two-lag budget, unknown white readout covariance; no arbitrary added initial covariance, arbitrary nonstationary source, colored readout or universal finite-record rate. The separate Brownian theorem supplies a specific quantitative rate.

Read the eight-page typeset proof paper.pdf.
