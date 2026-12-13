# Sharpened dimension gap at (B=1000)

**Status, 13 December 2026:** internally reviewed computer-assisted theorem.
Two structurally different exact dual implementations and an independent
physical-coordinate primal replay pass.  External peer review and formal
proof-assistant verification remain outstanding.

For the height-one slab with (2\pi)-periodic horizontal variables, let
(N_d(B)) denote the optimal vertical flux in total dimension (d), with
mean conductivity (I+\frac12\sum_j u_j\otimes u_j) and normalized total
gradient energy at most (B^2).  The exact certificates give

\[
N_3(1000)\le
\frac{
58257937876823474153945993285803569510771964129594023607988
}{
214401178564933891465512923434616375103875498261190682875
}
=271.7239628381024959\ldots
\]

and

\[
\frac{5000000000000000000000000}{18400822603157160215809}
=271.7269824199117262\ldots\le N_4(1000).
\]

Therefore

\[
\boxed{N_4(1000)-N_3(1000)>0.00301958180923022.}
\]

The planar dual was constructed from the nine squared radii

\[
32,34,485,3601,3866,21640,100570,530180,3898161.
\]

These radii select the certificate.  The result does not assert that this is
the optimizer support or that any displayed shell is necessary.

## Three exact replays

`independent_nine_shell.py` is a standard-library verifier.  It regenerates
shifted Legendre polynomials by recurrence, uses four degree-elevation steps
for its Bernstein bound, changes the scalar pivot order, starts block tests
at all integers, and directly searches every unresolved integer for a
representation (x^2+y^2).  It makes 1,845 exact form calls; all 24
represented unresolved leaves pass.

`independent_replay_80000.py` uses NumPy arrays of Python integers and
fractions, raw monomial bubbles, a different pointwise tail bound, nearest
rounding, left-first elimination, and an independently implemented
sum-of-two-squares traversal.  It makes 1,802 exact form calls and checks 18
admissible leaves directly.  Its tail cutoff differs from the first replay,
as expected from the different valid range enclosure.

`independent_primal.py` expands every cubic-Hermite panel in rational physical
coordinates, rounds the energy upward, bounds each reciprocal conductivity
panel with exact Bernstein data, and proves the four-dimensional lower
rational above.  It imports neither dual implementation.

The multiplier uses the conservative relative reserve (1/80000).  A
separate exact search located the failure threshold of this quantized witness
between (1/90538) and (1/90539), but the tighter threshold is not used in
the theorem.

## Reproduction

Use Python 3.10 or later.  The second replay additionally requires NumPy.

```bash
sha256sum -c SHA256SUMS
python3 -B independent_nine_shell.py
python3 -B independent_replay_80000.py
python3 -B independent_primal.py
```

Expected outputs are in `transcript.txt` and
`independent_replay_80000.txt`.  `theorem-applicability.md` audits the budget,
shell set, interval cover, local remainder, tail, directed rounding, and
strict comparison.  `referee-80000.md` records the independent adversarial
reconstruction.

## Claim boundary

This is a strict finite-budget comparison in the fixed periodic covariance
model.  It does not determine either exact optimum, prove uniqueness or
necessity of the nine-shell certificate support, determine the minimum number
of real stochastic drivers, or establish a budget interval on which the gap
persists.
