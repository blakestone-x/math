# Lift-free explicit cochain correction for Musin's mod-two Hopf-attachment invariant

**Status:** internally independently audited proof and exact symbolic checks. No external acceptance or priority guarantee.

Musin's [Discrete Novikov–Whitehead formulas](https://arxiv.org/abs/2612.47445v1), Theorem 25, identify the fourth homotopy group of the even Hopf attachment Y_n with Z/2 using a functional Steenrod square on a circle-bundle lift. His §9 leaves a source-only correction as an explicit remaining problem.

This paper gives that correction directly. With integral first primitive u, A=f*a mod 2, C=f*c mod 2, B=ubar cup A, D=A cup A, T=B+C, and mod-two v satisfying δv=T, use

`R = ubar cup (B cup_2 A+B) + binom(u,2) cup (A cup_1 A) + C cup_2 B + D cup_3 B (mod 2)`.

All operations are ordinary binary cup-i products plus a pointwise integer carry binom(u,2) mod 2. No bundle lift, Moore projection, auxiliary target correction, cone evaluation, or higher Cartan operation is needed in the actual calculation. The invariant is the pairing of v cup v+v cup_1 δv+R with the four-sphere fundamental class. The source normalization and its detection theorem are retained.

The proof uses a normalized universal cochain identity, derived from Medina–Mardones's effective Cartan formula and a zero-edge cone. It is explicitly checked as a symbolic GF(2) algebraic identity. The integer primitive modulo four is needed; a purely mod-two-input formula is not claimed.

## Reproduce

`paper.tex` contains the proof. Run `python checker.py` (standard library only) for the independent exact polynomial identity checks:

```
Cartan PASS 333 333
R_B PASS 80 80
carry differential PASS
```

See `VERIFICATION.md` for the separate independent review and additional exact checks.


[Read the six-page proof (PDF)](paper.pdf).
