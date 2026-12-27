# Gruber Problem 2: exact sharp small-gap basis stability for the planar Epstein zeta minimum

Independently internally audited companion. Same-program companion to the Lu–Meng higher-coefficient work; this is ordinary Epstein zeta, not their coefficient powers. No priority or external-review claim.

## Source and prior

Peter M. Gruber, Regular hexagonal configurations (2006), §3.1 printed p6, Problem 2, https://www.dmg.tuwien.ac.at/gruber/gruber_arbeiten/hexagon.pdf#page=6 asks for a simple small function f(ε) for each fixed s>1 such that every planar determinant-one lattice L with ζ(L,s)<m+ε has a basis c_1,c_2 and comparison vectors b_1,b_2 of common three pairwise lengths ||b_1||=||b_2||=||b_1−b_2||=(2/√3)^{1/2}, with max_i ||b_i−c_i||≤f(ε). Here ζ(L,s)=Σ_{l∈L\{0}} ||l||^{-2s}, m=ζ(L_hex,s), unique minimum up to rotations/reflections by source Theorem 6(i), citing Rankin, Cassels, Ennola, Diananda and Montgomery. We use that classical theorem, not reprove it.

Later direct Gruber, Application of an idea of Voronoĭ to lattice zeta functions (2012), Proc. Steklov Inst. Math. 276,103–124, DOI10.1134/S0081543812010099, https://www.mathnet.ru/php/archive.phtml?jrnid=tm&option_lang=eng&paperid=3359&wshow=paper, develops quadratic minima by weighted second/fourth spherical moments (its zeta exponent is s, rather than the source's 2s). Thus the later prior already supplies the quadratic local mechanism/rate; we do NOT claim new square-root stability order. The extra theorem here is the exact sharp leading coefficient in Gruber's actual max-of-two-basis-vector Euclidean metric, with a uniform O(ε) remainder, obtained by explicit optimization over both the lattice basis and comparison rotation. Current title/problem/registry searches did not establish this sharp coefficient as prior; repo search Gruber Epstein stability zero at gate. Attribution provisional.

## Statement

Fix s>1 and ℓ=(2/√3)^{1/2}. Set
d_B(L)=inf max_{i=1,2} ||c_i−b_i||,
where c_1,c_2 range over ordered lattice bases and b_1,b_2 have all three lengths as in source. Thus d_B is exactly the metric relevant to source Problem2, not an operator-norm or moduli-space distance. Define the optimal modulus F_s(ε)=sup{d_B(L): det L=1, ζ(L,s)<m+ε}. Then
F_s(ε)=ℓ sqrt(ε/[m s(s−1)])+O_s(ε) as ε↓0.
In particular no smaller leading coefficient works uniformly. For all ε>0 a simple finite bound is
F_s(ε)≤ℓ+sqrt(((m+ε)/2)^{1/s}+ℓ²/4).
Together these give a valid small-gap modulus of the sharp form ℓ sqrt(ε/[m s(s−1)])+C_s ε for sufficiently small ε, and the explicit finite bound otherwise. We do not claim an explicit global optimal F_s or effective numerical value of the small-gap threshold here.

## 1. Compactness and local charts, all bases

Write L_0 for the determinant-one triangular lattice with basis v_1=ℓ(1,0), v_2=ℓ(1/2,√3/2). Every lattice with ζ≤M has a shortest vector length a≥(2/M)^{1/(2s)}, using ± shortest vector. It is primitive and extends to a lattice basis: write its coordinates in any basis as a primitive integer pair and use Bezout. Choose its complementary vector b modulo integral shifts to have parallel projection ≤a/2 in absolute value; perpendicular component length 1/a from determinant. Since a is shortest, a²≤||b||²≤a^{-2}+a²/4, hence a≤ℓ and ||b||≤sqrt((M/2)^{1/s}+ℓ²/4). This proves the claimed global bound by comparison against any fixed triangular basis and also elementary compactness of lattice matrices on energy sublevels (choose oriented bases determinant+1; all entries bounded and limits invertible).

On compact invertible matrix sets, ζ(BZ²,s)=Σ||Bk||^{-2s} is continuous by domination const||k||^{-2s}, summable for s>1. If ζ(L_j,s)→m, reduced basis matrices have subsequential limits; each gives triangular lattice by source Thm6(i). Change basis by a fixed unimodular matrix on the subsequence and rotate to make that limiting basis the fixed triangular one. Polar decomposition then writes L_j=R_j exp(H_j)L_0 with H_j real symmetric traceless, h_j=||H_j||op→0. Reflections can be absorbed by symmetry of triangular L_0. This sequential proof shows that uniformly for all sufficiently small gap every L admits such a representation with arbitrarily small h, else a contradictory sequence. All rotations preserve gap and d_B. For all such charts the same estimates below are uniform in direction of H.

## 2. Exact isotropic quadratic energy

For h=||H||op>0, H has eigenvalues ±h. If θ denotes angle between nonzero l and positive eigenvector, then
||exp(H)l||²/||l||²=cosh(2h)+sinh(2h)cos(2θ).
For |h| small Taylor gives
[cosh(2h)+sinh(2h)cos(2θ)]^{-s}
=1−2s h cos(2θ)+h²[−2s+2s(s+1)cos²(2θ)]+O_s(h³),
uniform in θ by compact derivative bound. Each nonzero point has a six-element orbit under 60-degree rotations. On each such orbit averages cos2θ=0, cos²2θ=1/2, since the sums of the nontrivial second and fourth Fourier modes vanish. As each orbit has common ||l||^{-2s}, summing over all nonzero l with absolute uniform remainder bounded by C_s m h³ yields
ζ(exp(H)L_0,s)−m=m s(s−1)h²+O_s(h³).
This is the explicit hexagonal specialization of the prior second/fourth-moment mechanism. Inverting uniformly, h≤sqrt(ε/[m s(s−1)])+O_s(ε) for ζ−m<ε. Choosing c_i=exp(H)v_i and b_i=v_i after rotation gives
d_B(L)≤ℓ ||exp(H)−I||op=ℓ(e^h−1)=ℓ h+O(h²).
Thus the claimed uniform upper estimate follows.

## 3. Sharpness after optimizing all comparison vectors and all lattice bases

Take H=h D, D=diag(1,−1), aligning positive stretch with a shortest direction of L_0. Let L_h=exp(hD)L_0. We prove d_B(L_h)=ℓ h+O(h²) as h↓0. The upper estimate already holds. For the lower, it suffices to examine every pair attaining error ≤2ℓh (other pairs exceed the bound for sufficiently small h). Such c_i and b_i satisfy ||c_i||≤ℓ+2ℓh and c_i=exp(hD)u_i with u_i∈L_0. So ||u_i||≤e^h(ℓ+2ℓh). The next possible nonzero lattice length above ℓ is strictly larger by discreteness (indeed √3ℓ). For all sufficiently small h, each u_i is among the six shortest vectors. Comparison angle is 60 degrees, so ||b_1−b_2||=ℓ. Since b_i−u_i=O(h), the discrete finite short pairs imply ||u_1−u_2||=ℓ for all sufficiently small h. Thus the ordered u_i themselves form a triangular pair with angle 60 degrees. Every other lattice basis is thereby excluded uniformly, not merely the initially chosen basis.

There exists an orthogonal R with b_i=Ru_i, since the Gram matrices agree. The condition ||b_i−u_i||=O(h) for a triangular pair implies ||R−I||op=O(h) (uniform inverse norm of the two-column u matrix), and hence R lies in SO(2) for sufficiently small h. Write R=exp(ωJ), J=[[0,−1],[1,0]], with |ω|=O(h), uniformly. Let k=ω/h. For θ_i direction of u_i,
||exp(hD)u_i−Ru_i||²/(ℓ²h²)=||(D−kJ)(cosθ_i,sinθ_i)||²+O(h)=1+k²+2k sin(2θ_i)+O(h).
The remainder is uniform for bounded k and the six possible u directions. Since directions θ_i are integer multiples of π/3, their sin2θ values run periodically 0,+√3/2,−√3/2. Adjacent triangular directions differ by ±π/3; their two sin2θ values are never both strictly positive or both strictly negative. Consequently for every real k, at least one of 2k sin2θ_i is nonnegative, so max_i (1+k²+2k sin2θ_i)≥1. Taking square roots yields every relevant pair error ≥ℓh−O(h²), and the same bound trivially for the irrelevant pairs. Hence d_B(L_h)=ℓh+O(h²) with all basis and rotation optimization taken into account.

Finally let a_s=m s(s−1)>0. For small ε choose h=sqrt(ε/a_s)−K_s ε>0 with K_s large enough that the uniform O_s(h³) error in energy satisfies ζ(L_h,s)<m+ε (the leading inward correction is of order ε^{3/2}, with arbitrarily large coefficient). The lower estimate gives F_s(ε)≥ℓ sqrt(ε/a_s)−O_s(ε). This matches §2.

## Scope

Sharp asymptotic in the literal Problem2 metric, not a claim of the exact optimal function for finite gap. The leading Hessian and square-root order are prior-derived. Further quantitative global explicit constants require a separate effective sublevel exclusion or explicit global energy estimate; the elementary finite bound above is included only to cover all ε. No higher-dimensional lattice or many-point energy crystallization assertion.
