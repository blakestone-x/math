# Independent audit: absolute pressure and entropy supports

Internal verdict: **PASS** on the following files, using the stated
geometric dependencies. This is neither external peer review nor
a claim of concavity without the entropy correction.

```
52046efe2e64947440a955ca154ea32efcc4e0af7ffc0804590d3d2231deec5f  theorem.md
f87efd5c7951389f627892685b5d3b840e1b8c2f1a7f530bc87376233d59d8c8  check.py
f4e2259d5441a1f290c99fbe1c51af25c3eedd37e9e8ced0a260b2cc78a2e543  replay.txt
e522a7f98fe8a6154689955e5c9e9ed3f91e1859812c1c46bdd621fa6fc0ddb0  sources.md
```

I replayed `python3 -IB check.py` without differences: 31,948 grid
prefixes, 13,824 weighted inputs (150 nonsymmetric matrices), and
14,641 determinant examples. These are arithmetic diagnostics.
I checked the analytic argument separately:

1. **Comparison in either direction.** The added disk is admissible
   since prescribed labels need not be connected. In the deletion
   direction grid Fubini counts two axes and two sides. Sorting
   by trace cost per unit area gives a prefix of area at most 2t
   with mean at most 4/√t. Cutting only the last square by a line
   costs at most √t, including if it meets existing arcs. Interior
   relabeling adds no new seam on the old graph. The lower bound
   on the change for a negative increment follows by reversing
   the disk comparison; it does not need monotonicity.
2. **Norm and trace.** The upper length bound and perimeter bound
   in 1757, Theorem A, suffice at a fixed absolute smoothing scale.
   The Fourier matrix multiplier has unit Frobenius norm; the
   distributional normalization includes the origin term in
   physical space as in 1757, repair §2. Integrating Jensen against
   the interface measure costs the supremum of its convolution,
   finite uniformly at that scale. The derivative matrix obeys
   B_ij/A_i=B_ji/A_j, hence is similar to a real symmetric matrix
   by conjugation with diag(1/√A_i). The column norm therefore
   controls the weighted Hilbert norm of B−I without area-ratio
   loss.
3. **Exact repair.** If the determinant error has weighted norm
   at most C times the squared input norm, take 16Cδ≤1. The
   inverse bound two now gives the required radius factor four;
   the derivative can independently be made at most 1/4.
   Continuity is automatic for the quadratic remainder, and
   global inversion is by contraction. Neither the size of the
   network nor uniform displacement enters this argument. The
   first variation has the stated sign (outward dilation of
   a single round chamber increases length). The determinant
   has an absolute ℓ¹ bound by disjointness and the Frobenius
   inequality, so the pressure remainder costs O(M) times the
   squared norm. Taking the step against the sign of a largest
   absolute pressure absorbs it uniformly.
4. **Globalization and scaling.** The entropy remainder dominates
   one third of the local squared norm. Opposite increments at
   interior mesh points give nonincreasing differences even
   along a boundary face. The prescribed support at the starting
   point bounds the first difference; differentiability is not
   needed. Length scaling gives the coefficient K/√a. For the
   large step t=A_i^(2/3)/2, temporarily lowering the normalized
   floor to 1/2 is legitimate. Balancing 1/√t and t/A_i and
   then undoing the scaling gives a^(−1/6)A_i^(−1/3).
   The summed quadratic mesh error vanishes, yielding the
   claimed two-sided comparison.
5. **Recovery.** In 1746 normalize by the maximum b rather than
   the minimum a. With Δ the discrepancy from p_*/√b,
   aΔ²≤C min(1,bΔ²) follows from the absolute bound.
   Multiplication by b converts the normalized excess to
   √b I(A)−ρ∑A_i. This is for minimizers, not all stationary
   networks.

The cited [Paolini–Tamagnini Theorem 2.3](https://cvgmt.sns.it/media/doc/paper/3120/cluster.pdf#page=5)
covers the equality-constrained qualitative input. The comparisons
to [Resende Theorem 5](https://arxiv.org/pdf/2006.14929#page=9)
and [Milman–Neeman Theorem 1.9](https://arxiv.org/pdf/2307.08164#page=9)
do not require identifying the new estimate with their results.
No priority claim was checked.
