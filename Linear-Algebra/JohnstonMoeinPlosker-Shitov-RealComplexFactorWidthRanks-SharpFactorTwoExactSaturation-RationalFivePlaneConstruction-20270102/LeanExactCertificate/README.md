# Real-complex factor-width rank: exact five-plane certificate

Source https://github.com/blakestone-x/math/blob/603e8e96f0e675d881c69df4f03da2f6dbf84e01/Linear-Algebra/JohnstonMoeinPlosker-Shitov-RealComplexFactorWidthRanks-SharpFactorTwoExactSaturation-RationalFivePlaneConstruction-20270102/proof.md

Actual integer X,Y,D from Section 2 and five explicit annihilator matrices B_j (integer-scaled rational nullspace bases). The 15 by 15 integer symmetric coefficient matrix M uses the source upper triangular row order and three consecutive columns per plane. A provided explicit inverse over ZMod 101 satisfies inverse*M=I, checked by ordinary kernel decide, no native_decide. The integer determinant is proved nonzero. The original integer Gram identities and annihilator equalities are checked exactly.

For the actual row encoding WZ on Fin 5 × Fin 11, explicit integer-scaled dual and residual matrices prove each annihilator kernel equals the corresponding two-column image over every characteristic-zero field, and a scaled integer left-inverse certificate gives LK*WK=1. This package covers concrete algebraic certificates and plane membership, not yet full factor-width minima. Support/root-count and real/complex factorization follow as companions.

Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Set MATHLIB_ROOT and LEAN_BIN, run bash build.sh. Fresh module and import axiom checks.
