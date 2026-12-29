# Affine forms and split polynomial systems: exact support corollaries

**Date:** December 29, 2026. **Status:** direct corollaries of the companion theorems, checked by two independent internal mathematical reconstructions. These are not separate new proof methods or independently claimed priority results.

- [Main finite-abelian theorem (immutable manuscript)](https://github.com/blakestone-x/math/blob/449f4cd05b7aa3a5bac80de0ae16f691212cab52/Number-Theory/Caolin-PrimePowerAdditiveFunctions-AllFiniteAbelianPatterns-PositiveNaturalLowerDensity-20261229/manuscript.pdf)
- [All arithmetic progressions (immutable manuscript)](https://github.com/blakestone-x/math/blob/b25947c00be422eaf5b31d07eebad1dfe5d759f9/Number-Theory/Caolin-PrimePowerAdditiveFunctions-AllFiniteAbelianPatterns-PositiveNaturalLowerDensity-20261229/AllArithmeticProgressions/manuscript.pdf)

## 1. Arbitrary affine forms, including proportional forms

Let \(A\) be finite abelian and \(F(n)=\sum_p h_p(v_p(n))\), with \(h_p(0)=0\). Assume the defect-generation hypothesis of the progression theorem for every modulus: for each positive integer \(M\), those values \(c=h_p(2)-2h_p(1)\) attained over primes \(p\equiv1\pmod M\) with divergent reciprocal sum generate \(A\).

Fix a finite list of affine forms \(L_j(n)=a_jn+b_j\), where \(a_j\) is a positive integer and \(b_j\) is an integer, and a starting progression \(n\equiv r\pmod {M_0}\). Work above a fixed cutoff where all arguments are positive. Let
\[
D=\operatorname{lcm}_j a_j,\qquad B_j=(D/a_j)b_j,
\]
and put
\[
\Delta_j(n)=\sum_{p\mid D}
\left[h_p\left(v_p(L_j(n))+v_p(D/a_j)\right)
-h_p(v_p(L_j(n)))\right].
\]
Then \(F(Dn+B_j)=F(L_j(n))+\Delta_j(n)\).

**Corollary 1.** For any target labels \(y_j\in A\), the following are equivalent.

1. The tuple \((F(L_j(n)))_j=y\) occurs for some valid \(n\) in the starting progression.
2. There is some valid \(n_0\) in that progression such that \(y_i+\Delta_i(n_0)=y_j+\Delta_j(n_0)\) whenever \(B_i=B_j\).
3. The tuple occurs with strictly positive ordinary lower density in that progression.

In particular, when the rational roots \(-b_j/a_j\) are distinct, every tuple occurs with positive lower density. This includes all joint residues of \(\omega(L_j(n))\pmod q\) for every \(q\ge2\), also after any completely additive cyclic-group perturbation.

**Proof.** (3) implies (1), and (1) implies (2) by equality of the integer inputs for repeated \(B_j\). For (2) implies (3), fix a witness \(n_0\). Choose \(M_1\) divisible by \(M_0\) and by \(p^{v_p(L_j(n_0))+1}\) for all \(p\mid D\) and all \(j\). Thus \(n\equiv n_0\pmod{M_1}\) fixes each of those valuations, hence all the corrections. Put \(B_*=\min_j B_j\) and \(m=Dn+B_*\). Such \(m\) lie in the single progression \(m\equiv Dn_0+B_*\pmod{DM_1}\), and every sufficiently large \(m\) in that progression gives a unique valid \(n\).

At the distinct nonnegative offsets \(B_j-B_*\), prescribe \(F(m+B_j-B_*)=y_j+\Delta_j(n_0)\). Condition (2) makes repeated prescriptions consistent. Fill intervening offsets arbitrarily and apply the progression theorem. It gives positive lower natural density of \(m\) satisfying these prescriptions. Passing from \(m\le DN+B_*\) to \(n\le N\) multiplies the density normalization by \(D\), with only a fixed finite initial omission. The original tuple therefore has positive lower natural density. ∎

## 2. Completely split polynomial systems

Now suppose \(F\) is strongly additive: \(h_p(e)=g_p\) for \(e\ge1\), and \(h_p(0)=0\). Keep the all-moduli defect-generation hypothesis above. Let \(P_i\) be a fixed finite system of nonzero integer polynomials of positive leading coefficient that split over the rationals:
\[
P_i(n)=c_i\prod_{j=1}^{m}L_j(n)^{e_{ij}},
\]
with \(c_i\) positive integers, \(e_{ij}\ge0\), and distinct primitive affine factors \(L_j=a_jn+b_j\) of positive leading coefficient and distinct roots. This factorization follows from Gauss's lemma; constant polynomials are allowed.

Let \(S\) be the finite set of primes dividing any \(c_i\) or any nonzero resultant \(a_jb_\ell-a_\ell b_j\), \(j\ne\ell\). Outside \(S\), no prime divides two distinct factors at the same integer. Strong additivity therefore gives
\[
F(P_i(n))=\sum_{j:e_{ij}>0}F(L_j(n))+K_i(n),
\]
where
\[
K_i(n)=\sum_{p\in S}g_p\left(\mathbf1_{p\mid P_i(n)}
 -\sum_{j:e_{ij}>0}\mathbf1_{p\mid L_j(n)}\right).
\]
Let \(T:A^m\to A^k\) be the homomorphism of the Boolean incidence matrix \(T_{ij}=\mathbf1_{e_{ij}>0}\).

**Corollary 2.** For target \(y\in A^k\) and a fixed starting progression, these are equivalent:

1. The tuple \((F(P_i(n)))_i=y\) occurs at some sufficiently large valid \(n\) in the progression.
2. There is a valid \(n_0\) in that progression with \(y-K(n_0)\in\operatorname{im}T\).
3. The tuple occurs with positive ordinary lower density in the progression.

**Proof.** The displayed identity proves (1) implies (2). Given (2), choose \(x\in A^m\) with \(Tx=y-K(n_0)\). Refine the progression to a residue containing \(n_0\) modulo the least common multiple of its modulus and all primes in \(S\). This fixes every divisibility indicator in the correction \(K\). The factors have distinct roots, so Corollary 1 gives positive lower density of \(n\) with \((F(L_j(n)))_j=x\) on the refinement. The identity yields the desired tuple there. (3) implies (1). The case \(m=0\) is constant and immediate. ∎

If \(T\) is surjective, all tuples occur in every starting progression; for example, each polynomial may have a unique affine factor that is shared by none of the others. For \(F=\omega\pmod q\), the support criterion is finite and explicit: enumerate the compatible residues modulo \(\operatorname{lcm}(M_0,\prod_{p\in S}p)\), compute each correction \(K\), and test finite module image membership (e.g. via Smith normal form). Multiplicities of polynomial factors are immaterial to \(\omega\). This is a support result, not a formula for densities.

## Prior and limitations

- Tian Caolin, [The Topological Entropy of the Unitary Möbius Function](https://arxiv.org/abs/2612.24742), arXiv:2612.24742v1, gives positive natural lower density for every binary consecutive word of \((-1)^\omega\). Its prime-square, entropy-decrement and nilfactor method is the antecedent of both linked manuscripts.
- Tao–Teräväinen, [Value patterns of multiplicative functions and related sequences](https://arxiv.org/abs/1904.05096), Forum Math. Sigma 7 (2019), e33, Theorem 1.3 gives all length-three patterns modulo 3 with positive lower density for both \(\omega\) and \(\Omega\).
- Qi-Yang Zheng, [Divisor counts and distinct prime factors on consecutive integers and linear forms](https://hexagonmath.org/pdf/2612.03710v1), Hexagon 2612.03710v1, Theorems 1–2 and Section 8, gives exact prescribed sufficiently large \(\omega\) counts and simultaneous divisor counts on distinct-root affine forms, with counts bounded below by a constant times \(X/(\log X)^K\). In particular, prior residue attainability infinitely often and the common-multiple affine reduction are already present there. Our conclusion is different quantitatively: it concerns **positive natural lower density of residue patterns**, not exact prescribed counts.
- The two support criteria above are direct consequences of the progression theorem. No claim is made for irreducible nonlinear polynomial factors, \(\Omega\) alone, actual limiting densities, uniformity in the modulus or pattern length, or independence.
