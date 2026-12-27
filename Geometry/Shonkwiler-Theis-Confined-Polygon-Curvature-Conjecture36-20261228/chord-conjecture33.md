# Full Shonkwiler–Theis Conjecture 33: exact all-index boundary chord generating function and uniform two-boundary profile

Two independent internal mathematical/source audits passed; priority provisional.

Source: Clayton Shonkwiler and Kandin Theis, Direct Sampling of Confined Polygons in Linear Time, SIAM J. Discrete Math. 40 (2026), 505–535, DOI10.1137/25M1747610, direct published full text https://epubs.siam.org/eprint/KDF2FGIFAMTEXDAGYRI7/full §6 Conjecture 33 lines694–701; arXiv:2501.04885v3 physical p22 calls it Conjecture31. For d_k=|v_{k+2}−v_1| in a closed n-edge unit-equilateral polygon rooted at v_1 and confined in the unit ball, each fixed k≥2 as n→∞, they conjecture
\[
\mathbb E d_k\sim\sum_{\ell=1}^{k-2}(-1)^{\ell+1}
\frac{\ell E_{k-\ell}\pi^{k-\ell-1}}{2^{k-\ell-1}(k-\ell)!}
+(-1)^k(2\lfloor k/2\rfloor-2k/\pi),
\]
with E_j Euler zigzag numbers. Their published Thm31 (preprint29) already gives exact finite-n values via marked linear extensions, and Cor32 (preprint30) first seven limit values. Their Cor6 gives bulk value 1/2+2/π². Their CPOP transfer kernel and positive eigenfunction are known. No novelty claim on these. Direct published text retains conjecture; live repo search exact source+Conj31/chord lengths no hits, conventional search no subsequent exact proof, and author's publication list https://www.math.colostate.edu/~clayton/research/ lists the published paper. Provisional priority. The same operator was previously used in separate frozen curvature program, but this addresses a distinct named conjecture.

## Radial bridge and fixed boundary law
m=n−2, r_0=r_m=1, r_k=d_k (1≤k≤m−1). Source fan action-angle theorem yields uniform radius vector on constraints r_i∈[0,1], r_i+r_{i+1}≥1. Define q=π/2, (Tf)(x)=∫_{1-x}^1 f(y)dy, A=qT, φ(x)=sin(qx). Aφ=φ. Compact self-adjoint A has orthonormal basis ψ_j(x)=√2 sin((2j+1)qx) (ordinary mixed Dirichlet-Neumann sine basis), eigenvalues (-1)^j/(2j+1) by elementary integral. Nonprincipal absolute spectral radius 1/3. Since A(1,x)=q a.e., e_j(x)=A^j(1,x)−2φ(x) has L² norm ≤C3^{-j} for j≥1, and is orthogonal to φ. Consequently split m into two positive powers to obtain A^m(1,1)=2+O(3^{-m}). It is strictly positive for m≥2, since all intermediate radii in [3/4,1] form a feasible positive-volume box; thus uniformly bounded away from zero.
Exact mean:
\[
\mathbb E d_k=\frac{\int_0^1 A^k(1,x)x A^{m-k}(x,1)\,dx}{A^m(1,1)},\quad 1\le k\le m-1.
\]
For fixed k and m→∞, limit a_k=(A^k h)(1), h(x)=xφ(x), with a_0=1. This follows by L² convergence of the long factor, and no angular dependence.

## Exact recurrence
Write c(x)=cos(qx). Direct integration gives A1=qx, Ac=1−c, Aφ=φ, Ah=(1−x)φ+(1−c)/q. Therefore (I+A)h=φ+(1−c)/q and (I+A)(1−c)=qx, hence
\[
(I+A)^2 h=2φ+x.
\]
Also (A^j 1)(1)=q^j E_j/j!: T^j1(1) is the unit-cube volume under consecutive sum≥1, and complementing alternating coordinates converts it to alternating weak inequalities, hence E_j equal-volume permutation chambers out of j!. Classical André formula E(z)=Σ E_j z^j/j!=sec z+tan z (source references André 1879,1881). Evaluating A^k times the identity at1 yields exact
\[
a_{k+2}+2a_{k+1}+a_k=2+q^k E_{k+1}/(k+1)!,\quad a_0=1,\quad a_1=1/q .
\]
All a_k∈[0,1] as limits of means. Sum for |z|<1:
\[
(1+z)^2 F(z)=1+(2+1/q)z+2z^2/(1-z)+z(E(qz)-1)/q,\qquad
F(z)=\sum_{k\ge0}a_k z^k.
\]
Therefore
\[
\boxed{F(z)=1/(1-z^2)+z(\sec(qz)+\tan(qz))/(q(1+z)^2).}
\]
Rewrite F=1+z(E(qz)−1−qz)/(q(1+z)^2)−(1−1/q)z/(1+z)^2+z/(1−z²). For k≥2 first nonconstant term gives Σ_{\ell=1}^{k−2}(−1)^{\ell+1}\ell E_{k−\ell}q^{k−\ell−1}/(k−\ell)!; last two give (−1)^k(1−1/q)k+1_{k odd}=(−1)^k(2 floor(k/2)−k/q). This exactly matches source. Positivity follows from positive admissible path integrals through [3/4,1], so actual asymptotic equivalence holds.

## Spectral refinement
a_∞=2∫x sin²(qx)dx=1/2+2/π², prior bulk constant. For j≥1 product-to-sum and ∫_0^1 x cos(lπx)dx=((−1)^l−1)/(lπ)^2 give
\[
\langle h,\psi_j\rangle\psi_j(1)=2/[\pi^2(2\lfloor j/2\rfloor+1)^2].
\]
Indeed the two frequencies are jπ and (j+1)π; product-to-sum integral before multiplying by 2(-1)^j is −1/(jπ)^2 for odd j, +1/((j+1)π)^2 for even j. Coefficients of h in the sine basis are absolutely summable, so its sine expansion uniformly equals the continuous h (first L²). Thus for all k≥0,
\[
a_k=a_\infty+\frac2{\pi^2}\sum_{j\ge1}
\frac{((-1)^j/(2j+1))^k}{(2\lfloor j/2\rfloor+1)^2}.
\]
All even indices have strictly positive excess and decrease to bulk; all odd indices have negative excess and increase to bulk. Odd assertion follows by pairing j=2l−1 and 2l (each negative pair increases strictly as k→k+2): x^{-k}(1−x^{-2}) strictly decreases on x≥3 for k≥1 and denominators do not decrease. Summable coefficients also give exact leading alternating correction
\[
a_k-a_\infty=(2/\pi^2)(-1/3)^k+O(5^{-k}).
\]
For all finite n and all 1≤k≤m−1, expand numerator using A^j(1,x)=2φ+e_j, so it is 2a∞+2(a_k−a∞)+2(a_{m−k}−a∞)+O(3^{-m}) (cross term Cauchy-Schwarz and bounded x). Denominator =2+O(3^{-m}) uniformly positive, and all terms bounded. Hence uniform
\[
\boxed{\mathbb E d_k=a_k+a_{m-k}-a_\infty+O(3^{-m}),\quad m=n-2.}
\]
This answers both the declared fixed-index formula and sharp uniform whole-polygon boundary profile. No claim of novel finite-n combinatorial formula, curvature monotonicity, other confinement measures, or self-avoidance conditioning beyond generic measure-a.e. embedding. No external acceptance asserted.
