# Quantum incidence algebras of arbitrary finite posets

**Status:** full mathematical proof, internally independently audited; external peer review and priority confirmation pending.

## What is established

For every field and every non-root-of-unity quantum parameter, Fornaroli–Khrypchenko–Santulo's quantum incidence algebra of any finite poset with fixed linear extension is the natural FRT coordinate quotient. The proof gives:

- All minimal prime ideals and their domain PBW bases, classified by maximal rectangle-closed subdiagrams.
- An exact formula for rectangle closure, with every forbidden support witnessed by at most three cells.
- A complete classification of semiprimeness by the absence of a selected 3×3 subrectangle with exactly its center missing.
- Cubic generators for the nilpotent prime radical, and an explicit six-vertex height-one poset showing this degree is sharp through a nonzero square-zero radical cubic.
- The Hilbert series of the semiprime quotient and exact GK dimension of the full algebra.

The structural statements apply to **arbitrary coordinate diagrams**, not only incidence diagrams; the latter specialize the result to bialgebras.

## Source and limits

Fornaroli, Khrypchenko and Santulo, [Quantum incidence algebras](https://arxiv.org/html/2612.25374v1), arXiv:2612.25374v1, December 15, 2026. The authors explicitly leave the general-poset zero-product case for future work. Their chain case and zero-product occurrence criterion are credited; classical FRT, Goodearl–Letzter generic complete primality and quantum matrix PBW foundations are credited as inputs.

No root-of-unity classification, all-prime classification beyond minimal primes, or independence from the fixed linear extension is claimed.

## Reproduce

Read `paper.tex` / `paper.pdf`, and run `python3 check_closure.py` for the exact finite corroboration. See `VERIFICATION.md` for audit and novelty scope. The analytic proof, not the finite diagnostic, establishes the theorem for all finite sizes.

