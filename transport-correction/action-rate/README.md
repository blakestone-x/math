# Near-exponential convergence of the optimal transport action

This internally reviewed supplement strengthens the previously published
`O(1/T)` action remainder.  For the reduced clamped-profile action

\[
 P(T)=\inf\left\{\frac18\sum_i E_{k_i}(w_i)
       +\int_0^1\frac{dz}{\sum_i w_i(z)^2+e^{-T}}\right\},
\]

over arbitrary finite lists, repeated admissible radii, and real
`H^2_0(0,1)` profiles, it proves that there are constants `C_*` and
`c>0` such that

\[
 P(T)=4T+C_*+O\!\left(e^{-cT/\log T}\right).
\]

The admissible radius set may be any fixed set containing every positive
integer.  This includes every horizontal lattice dimension in the
stochastic wall-to-wall transport reduction.

If `M(B)` denotes the optimal stochastic heat flux under total gradient
budget `B^2`, put `b=B^2/2` and let `U>0` solve

\[
 Ue^U=e^{C_*/4-1}\frac b{16}.
\]

Then

\[
 \frac b{M(B)}=32U(U+2)+O\!\left(e^{-cU/\log U}\right),
\]

after decreasing `c` if necessary.  Equivalently,

\[
 \frac{B}{16\sqrt{M(B)}}
 =\frac12\sqrt{U^2+2U}+O\!\left(e^{-cU/\log U}\right).
\]

Thus the full Lambert expression has a near-exponential remainder.  If
`T e^T=b/16`, its elementary expansion begins

\[
 \frac{B}{16\sqrt{M(B)}}
 =\frac T2+\frac{C_*}{8}
  +\frac{1/4-C_*/8}{T}+O(T^{-2}).
\]

## Evidence and review status

- [`PROOF.md`](PROOF.md) is the comparison/localization proof.
- [`INDEPENDENT-RECONSTRUCTION.md`](INDEPENDENT-RECONSTRUCTION.md) is a
  separate weighted first-variation proof with an independent convex-dual
  conversion to the fixed-budget problem.
- [`ADVERSARIAL-REVIEW.md`](ADVERSARIAL-REVIEW.md) records the hostile
  reconstruction and the precise repairs it required.
- [`check_exact.py`](check_exact.py) and [`check_exact.txt`](check_exact.txt)
  reproduce the exact algebraic identities used in the audit.

The result does **not** identify `C_*` numerically, prove the displayed rate
sharp, restrict the number of profiles, or establish a full exponential
remainder.  It has passed independent internal reconstruction and hostile
review, but not external peer review or formal proof verification.

## Relation to prior work

The motivating stochastic transport model is Flandoli--Lange--Nobili,
*Wall-to-wall heat transport by stochastic velocity fields*,
[arXiv:2611.41078v1](https://arxiv.org/abs/2611.41078).  The present theorem
concerns the subsequently derived optimizing action and its correction
rate; no claim of priority is made pending external literature review.
