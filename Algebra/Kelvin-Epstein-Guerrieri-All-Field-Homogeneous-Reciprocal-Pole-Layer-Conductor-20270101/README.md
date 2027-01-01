# Homogeneous reciprocal complements over finite and infinite fields

A complete pole-layer description of the homogeneous reciprocal complement of K[x,y], answering the finite-field membership question explicitly left open in Epstein–Guerrieri arXiv:2612.09878v1, Section 6.

After writing t=x/y and z=1/y, the ring is a direct sum of z^m V_m, where V_m is the span of reciprocals of univariate polynomials of degree at most m. For every monic irreducible p of degree d, a pole is allowed up to J=floor(m/d). Every coefficient at a lower pole order is free; the coefficient at the highest permitted order J must lie in the K-span of inverses modulo p of polynomials of degree at most m−Jd. All these fraction spaces are independent. The criterion yields a finite-field membership algorithm by univariate factorization, Euclidean inverses and Gaussian elimination, and the exact graded Hilbert function.

The source normalization theorem is credited explicitly. Its conductor is zero over every finite field. Over infinite non-algebraically-closed fields it consists of precisely the positive-weight homogeneous components with no saturated nonlinear pole, and in particular is nonzero. The algebraically closed normal case is source prior.

The new result concerns the homogeneous reciprocal complement R_H, not the ordinary reciprocal complement R(D) over finite fields or higher variables. The authors' announced forthcoming general algebra/geometry study is credited, but its full text could not be located; no absolute priority or external acceptance is claimed.

## Files

- `paper.tex`: full analytical proofs and source references.
- `checker.js` and `checker-output.txt`: exact 24-fixture diagnostic over F2, F3, F4 and F5.
- `VERIFICATION.md`: mathematical and computational checking.

Run `node checker.js`. The checker compares the direct reciprocal span with the predicted individual partial-fraction subspaces after multiplication by their common least common multiple; equal direct/predicted/union ranks prove equality in each finite fixture.

[Compiled paper](paper.pdf).
