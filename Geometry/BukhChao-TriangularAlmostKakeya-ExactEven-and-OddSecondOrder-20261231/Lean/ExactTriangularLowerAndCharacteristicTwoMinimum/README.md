# Triangular almost-Kakeya exact lower bound and characteristic-two attainment

This is a standalone Lean formalization of Theorem 1 in [the parent paper](https://github.com/blakestone-x/math/blob/701a4bf62c524be1416dda93600c47d339a81842/Geometry/BukhChao-TriangularAlmostKakeya-ExactEven-and-OddSecondOrder-20261231/paper.md), Git blob bb682e00306dd4b83a488b4b50367d0e582f6f79, SHA-256 ce734edf0042d2043a4dc90708ea98280df173031b09c9c2e0481774bb64bc30. The primary source is Bukh–Chao, Discrete Analysis 2021:26, arXiv:2108.00074v2, whose general leading bound and stated second-order question are credited.

The actual set is the image of the map on F×(Fin d→F) whose first coordinate is the slope s and ith coordinate is sx_i+f_i(x_0,...,x_i), for arbitrary coordinate functions. The exact card lower bound for q=|F| is
q^(d+1)/2^d * 2^floor(d/q) * (1+d/q−floor(d/q)).
The weaker second-order lower bound q^(d+1)(1+d/q)/2^d is also proved. For characteristic two, the bound is attained.

* Tree.lean implements the arbitrary recursive triangular maps; exact output fibre-tree mass ≤1 and lower bound.
* Collision.lean proves exact single-coordinate ordered-pair first moment q(2q−1) and exact total integer deficit d q^d.
* Jensen.lean derives the integer supporting-line inequality and both all-field lower bounds without invoking analytic Jensen.
* Squares.lean proves literal shifted square map fibre size and independent coordinate product formula in characteristic two.
* Balanced.lean constructs balanced shift multiplicities from an actual enumeration of the field and obtains the exact attained cardinality.
* Tuples.lean proves the recursive model and ordinary Fin d tuples are equivalent, transports all arbitrary coordinate functions, and proves the actual finite-coordinate-image lower bound and exact minimum in characteristic two.

Final statements: `literal_coordinate_lower`, `literal_coordinate_even_exact`. The unrestricted almost-Kakeya problem, the odd-field dimension-three exact minimum from Theorem 2, odd asymptotic upper expansion, quadratic nontriangular companion, and classification of equality functions are not formalized here. The characteristic-two statement uses the exact field equation (2:F)=0.

## Reproduction

Lean 4.30.0-rc1; Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2, with required imported modules built:
```bash
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```
All sources are hash-pinned, compiled from scratch and audited through independent fresh imports; source and fresh-import axiom reports must agree.
