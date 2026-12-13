# Eight-coordinate lower bound for the five certified shells

Let

\[
P,D,A,Q,B:\mathbb T^3\longrightarrow\mathbb R^M
\]

be pointwise orthonormal real eigenmaps on squared Fourier shells

\[
32,\quad 33,\quad 441,\quad 2466,\quad 2467.
\]

The manuscript in this directory proves, with no bound on Fourier-support
size,

\[
M\ge 8.
\]

Thus the unrestricted rank range for this exact five-shell frame is now

\[
8\le M\le10.
\]

The upper bound assigns an independent cosine--sine plane to each shell.
Whether eight coordinates suffice remains open.

## Proof architecture

1. A codimension-two real orthonormal eigenframe with odd shell sum is
   completed by two trigonometric-polynomial normal columns.  A rank-one
   Hermitian Laurent factorization and the parity translation on the torus
   show that one normal is a pure eigenmap on the largest shell, coefficient
   by coefficient proportional to the largest original column.  The other
   normal has lower Fourier radius.
2. If the second normal is pure on shell 2466, exact midpoint sets force
   coefficient-space orthogonality to shell 32.  A rotation and Laplace
   identity reduce the problem to five fields in a fixed five-space, where
   a four-shell dimension obstruction closes the branch.
3. If the second normal has energy below 2466, a nonzero imbalance forces
   a chord of shell 2467 centered on shell 2466.  Cancellation at a unit
   center forces two nondegenerate hyperbolic Gram pairs.  Exact uniqueness
   of their cross sums makes the shell-32 field a single Fourier pair.
   The shell-33 coefficients then have zero projection onto the remaining
   nondegenerate line, forcing an impossible scalar unit eigenfunction.

## Files and review status

- [`Eight.pdf`](Eight.pdf) and [`Eight.tex`](Eight.tex): manuscript and source.
- [`check_eight.py`](check_eight.py), [`check_eight.txt`](check_eight.txt):
  primary full-shell arithmetic.
- [`EIGHT-RECONSTRUCTION.md`](EIGHT-RECONSTRUCTION.md),
  [`audit_eight.py`](audit_eight.py), [`audit_eight.txt`](audit_eight.txt):
  independent reconstruction and separate exact implementation.
- [`EIGHT-HOSTILE.md`](EIGHT-HOSTILE.md), [`probe_eight.py`](probe_eight.py),
  [`probe_eight.txt`](probe_eight.txt): fresh hostile objection review and
  an additional signed-orbit replay.

The theorem is internally reviewed and ready for independent specialist
assessment.  It has not been externally peer reviewed or formalized in a
proof assistant.  Its application to stochastic heat transport uses the
separate optimizer-to-eigenframe reduction for the certified five-shell
design; the pure-shell theorem itself is independent of that reduction.

The Laurent rank-one normalization used in the completion step is adjacent
to Theorem S1 of Liu--Liang--Gao,
[*The Locality Cost of Fully Flat Hopf Insulators*](https://arxiv.org/abs/2609.02199v1).
The manuscript also supplies a direct algebraic proof adapted to the torus
parity argument.
