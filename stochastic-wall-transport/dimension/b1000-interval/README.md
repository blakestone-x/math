# A certified interval of strict dimension separation near B=1000

**Internally reviewed computer-assisted theorem, 12 December 2026.** Two fresh
exact reconstructions and an adversarial endpoint review passed. External peer
review and proof-assistant verification remain outstanding. This package
extends `stochastic-wall-transport/dimension/b1000-sharp` without altering it.

For the height-one slab with `2π`-periodic horizontal variables, let `N_d(B)`
be the optimal vertical heat flux in total dimension `d`, with mean
conductivity

\[
I+\frac12\sum_j u_j\otimes u_j
\]

and normalized total gradient energy at most `B²`.

## Proposed theorem

For every

\[
B\in\left[\frac{1999993}{2000},\frac{2000007}{2000}\right]
=[999.9965,1000.0035],
\]

the exact fixed-witness certificate proves

\[
\boxed{N_4(B)-N_3(B)>\frac{47}{500000}=0.000094.}
\]

The checker establishes the exact chain

\[
N_3(B)\le U_3(B_+)
<\frac{135862713}{500000}
<\frac{3396569}{12500}
<L_4(B_-)\le N_4(B).
\]

## Proof idea

The public nine-shell planar dual is feasible independently of `B`.  Its
objective is

\[
U_3(B)=\frac{J+(B^2/2)\lambda}{I^2},
\]

so it is increasing for `B>0`.  Therefore every `B≤B+` satisfies
`N3(B)≤U3(B)≤U3(B+)`.

For the lower bound, the public seven-radius four-dimensional shape has true
energy `E` and an exact upward-rounded bound `Ebar≥E`.  Scaling all velocity
amplitudes by `Bminus/sqrt(Ebar)` produces a physical trial with energy at most
`Bminus²`.  The covariance coefficient is then
`Bminus²/(2 Ebar)`.  This one trial remains feasible at every larger budget,
so `N4(B)≥L4(Bminus)` throughout the interval.

The argument is an endpoint enclosure, not numerical continuation.  No claim
is inferred from sampled `B` values.

## Reproduction

Place this directory beside the public `b1000-sharp` directory, or pass its
location explicitly:

```bash
python3 -B certify_interval.py --source /path/to/b1000-sharp
python3 -B independent_interval_review.py
python3 -B falsification.py
sha256sum -c SHA256SUMS
```

The full command replays the B-independent all-shell dual proof before checking
the interval.  For development only, `--quick` skips that spectral replay while
retaining all exact interval arithmetic.

The checker verifies the SHA-256 hashes of all three public dependencies before
use.  Expected output is in `transcript.txt`.  The theorem note is supplied as
`Interval-Theorem.pdf` with editable source `Interval-Theorem.tex`; the detailed
proof boundary is in `PROOF.md`.

## Claim boundary

- The nine planar radii are support of a dual certificate, not a claimed
  optimizer support.
- The seven four-dimensional radii describe one feasible trial, not a necessary
  or unique support.
- The result does not prove optimizer uniqueness, support persistence, minimum
  stochastic rank, or differentiability with respect to `B`.
- The exact checker is not a formal proof-assistant development.
- External specialist review remains outstanding.

The final internal reviews are `review-a.md` and `review-b.md`.  The first
reconstructs both endpoint fractions without importing the main interval
checker; the second reruns the full 1,845-form spectral cover and challenges
every monotonicity and endpoint direction.
