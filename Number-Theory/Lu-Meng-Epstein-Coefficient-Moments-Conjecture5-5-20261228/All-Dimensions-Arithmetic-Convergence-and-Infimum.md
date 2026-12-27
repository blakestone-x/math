# All dimensions: exact convergence transition and sharp variational relaxation of Epstein representation moments

Independently internally audited mathematical theorem. Companion to Lu–Meng Conj5.5 planar solution, not a new named conjecture count. Source Lu–Meng, *Asymptotic estimate on the distance energy of lattices*, Contributions to Discrete Mathematics 20(2) (2025), 422–437, DOI10.55016/ojs/cdm.v20i2.76744, arXiv2211.12682v1. Direct final p429 Eq5.8 and Conj5.5 https://cdm.ucalgary.ca/article/download/76744/58629/272969#page=8 concern planar forms; §4 treats single-distance energy in arbitrary d≥3 for square grids, not coefficient-moment optimization across lattices. This is a natural new generalization, no claim that source already states an all-d conjecture. The planar special case is in exact13065B Lu-Meng-Epstein-Zeta-CoefficientMoments-Conjecture5-5-AllOrders-AllExponents-Exact-Unattained-Hexagonal-Infimum-PrimitiveArithmetic-ShellSplitting-Review-20261228.md. Classical pieces: ordinary Epstein convergence s>d/2, determinant normalization, unique ideal factorization in imaginary quadratic fields, divisor bounds and generic length-splitting. Published prior on moments of representation counts includes Blomer–Granville, *Estimates for representation numbers of quadratic forms* (Duke Math. J. 135(2006),261–302), direct https://dms.umontreal.ca/~andrew/PDF/quadraticforms1.pdf , and Lu–Meng's own §4. We do not claim novelty for standard fixed-form polynomial representation bounds or abscissa derivable from them; distinctive result is uniform approximation by arithmetic lattices attaining sharp global infimum of the nonlinear moment functional above exact arithmetic convergence threshold. Targeted searches for that nonlinear variational relaxation found no exact predecessor; general priority provisional. No external edits.

## 1. The variational phase

Fix integer d≥2, real k≥1 and c>0. A quadratic form means q(z)=zᵀQz, Q real symmetric positive definite d×d, det Q=c², corresponding to lattice covolume c. Let R_q={q(z):0≠z∈Z^d}, r_q(u)=#{z:q(z)=u}, and
  F_k(q;s)=Σ_{u∈R_q} r_q(u)^k u^(−s)
for real s (allowed +∞). Thus F_1 is ordinary Epstein zeta. Arithmetic means q is a positive scalar multiple of an integral-coefficient positive definite form, equivalently all monomial coefficients have rational span dimension one. Primitive integral representatives always obtained by dividing out common coefficient gcd. Generic means monomial coefficients are rationally linearly independent, which is dense after scalar determinant normalization.

Define
  s_c(d,k)=1+k(d−2)/2=d/2+(k−1)(d−2)/2.
(i) Every arithmetic q has F_k(q;s)<∞ iff s>s_c(d,k). Endpoint diverges. Every generic q has F_k(q;s)<∞ iff s>d/2; at or below d/2 every real q diverges.
(ii) For all s>d/2 write I_d(s,c)=inf_{det Q=c²} F_1(q;s), the ordinary Epstein infimum. Then over all real forms
  inf F_k(q;s)=2^(k−1) I_d(s,c).
This requires no identification of the minimizing ordinary lattice in d≥3. Over arithmetic fixed-covolume forms:
- If s>s_c(d,k), the identical finite infimum holds.
- If s≤s_c(d,k), every value is +∞. In particular for d≥3,k>1, the intermediate region d/2<s≤s_c exhibits a sharp arithmetic divergence versus finite generic energy.
(iii) If d≥3,k>1 and s>s_c, the arithmetic infimum is never attained, because no arithmetic q can have r_q(u)=2 for all realized positive u. For d=2 the preceding planar companion proves nonattainment even among all real forms by the classical hexagonal minimum. For general real d≥3, attainment of the formula is exactly equivalent to ordinary Epstein minimization by a lattice whose every nonzero squared-length shell has multiplicity exactly two; no existence or nonexistence of such an ordinary minimizer asserted. For k=1 everything reduces to the classical ordinary zeta problem.
(iv) Stronger local statement: for each target form q_* of covolume c and all fixed k≥1,s>s_c, we give an explicit sequence of arithmetic q_m→q_* with
  F_k(q_m;s)→2^(k−1)F_1(q_*;s).
This single construction works for all fixed pairs in that range. It does not claim a single finite m works uniformly near the critical abscissa.

## 2. Sharp abscissa for arithmetic forms

For integer-coefficient P positive definite, q=λP scaling preserves convergence because F_k(q;s)=λ^(−s)F_k(P;s). Fix P. Standard volume approximation by lattice cubes yields
  #{z∈Z^d : P(z)≤R}=v_P R^(d/2)+O_P(R^((d−1)/2)+1), v_P>0.
For clarity this follows by comparing scaled ellipsoid to union of cubes centered at lattice points; all boundary-discrepant cubes lie in a shell of Euclidean thickness at most √d, equivalently in differences of homothetic ellipsoids between radii √R±C_P. Hence annulus (R,2R] contains ≥c_P R^(d/2) nonzero vectors for all sufficiently large R. There are at most 2R distinct possible integer levels. Jensen or power mean for k≥1 therefore gives
  Σ_{R<N≤2R}r_P(N)^k≥c_{P,k} R^{kd/2−k+1}=c R^{s_c}.
For fixed real s each N^(−s) on that interval is ≥C_s R^(−s). At s≤s_c each dyadic interval contributes at least a positive constant, or grows, so divergence. This also shows arithmetic d≥3 has unbounded multiplicities, because average over O(R) levels grows without bound.

For upper convergence we require the following uniform norm reduction, useful also in §4. Let P have integer coefficients bounded by H≥1 in absolute value and be positive definite. Fix the last d−2 coordinates w, and write
  P(x,y,w)=a x²+bxy+h y²+e(w)x+f(w)y+g(w).
Here a,h positive integers, b integer, Δ=4ah−b²>0 an integer. On an actual representation P(z)=N, let X=2ax+by+e and L=4af−2be. Multiplying out gives
  4a(N−g)=X²+Δ y²+Ly−e².
Thus the integer pair
  U=2Δ y+L, V=2X
satisfies U²+Δ V²=M with
  M=4Δ(4a(N−g)+e²)+L².
The map (x,y)→(U,V) is injective since Δ,a positive. For M<0 no solutions; M=0 at most one; M>0, map U+V√(−Δ) to an algebraic integer in imaginary quadratic field. Its norm M, unit count≤6 and ideal count≤τ(M) give at most 6τ(M) solutions. This holds even when Δ square or not fundamental, because field is always imaginary quadratic; integer ring of integers qualifies. Classical divisor bound τ(M)≤C_δ M^δ any δ>0 uniform in all M. No homogeneous binary-form restriction; this works after fixing w even with mixed linear and constant terms.

For a fixed P, ellipticity gives |z|≤C√N, thus O_P((1+N)^((d−2)/2)) possible w. Coefficients e,f=O_P(√N), g=O_P(N), and M=O_P(N) uniformly in such w. For any ε>0,
  r_P(N)≤C_{ε,P}(1+N)^((d−2)/2+ε).
Then rewriting F_k as sum over z of P(z)^(−s)r_P(P(z))^(k−1), upper bounded by constant times Σ_{z≠0}|z|^{−2s+(d−2)(k−1)+2ε(k−1)}, convergent exactly in claimed strict range by choosing ε sufficiently small (for k=1 immediately). Thus exact threshold with endpoint. For generic q, equality q(z)=q(w) rational linear independence forces all products z_i z_j=w_i w_j, whence zzᵀ=wwᵀ and w=±z by rank-one equality. Then F_k=2^(k−1)F_1, ordinary threshold d/2. For all real q lower F_k≥2^(k−1)F_1 proves divergence at or below d/2 as stated.

## 3. Unrestricted variational lower and generic recovery

Every nonzero shell has even multiplicity≥2, so for k≥1,
  F_k(q;s)=Σ_{z≠0}q(z)^(−s)r_q(q(z))^(k−1)≥2^(k−1)F_1(q;s)≥2^(k−1)I_d(s,c).
For s>d/2, ordinary F_1 continuous locally in positive definite Q by pointwise convergence and fixed lower ellipticity bound; it is finite for every positive definite q. Choose approximate minimizers of F_1; each can be perturbed arbitrarily slightly to rationally independent monomial coefficients by avoiding the countable union of hyperplanes with rational defining vectors, then normalize scalar to covolume c, preserving rational independence and nearness. Generic q have exact F_k=2^(k−1)F_1, proving all-real infimum even in intermediate phase. For k>1 equality requires all shells multiplicity two and ordinary F_1=I_d, and these conditions are sufficient. We need no general attainment theorem for ordinary Epstein (though classical compactness provides it). Arithmetic d≥3 cannot have multiplicity two on every shell by annulus average, so arithmetic nonlinear infimum strictly unattainable if finite.

## 4. Explicit arithmetic recovery sequence at any target

Choose any q_*(z)=Σ_{1≤i≤j≤d} α_{ij} z_i z_j with Q_* positive definite det c². Enumerate the D=d(d+1)/2 monomials M_j(z)=z_i z_l, including all cross terms, j=0,...,D−1. For m integer≥2 let A_m(z)=Σ_j a_{m,j}M_j(z) with a_{m,j}=nearest integer to m times α_j, any deterministic tie rule. Then A_m/m→q_*; coefficients may be negative for mixed terms, no issue. Define integral
  P_m(z)=m^D A_m(z)+Σ_{j=0}^{D−1}m^j M_j(z).
Its highest-power perturbation has coefficients≤m^(D−1), so P_m/m^(D+1)→q_* in coefficient norm. For all large m it is positive definite; discard finitely many smaller ones. Let Q(P_m) be its symmetric coefficient matrix (mixed terms divided by 2), and set
  λ_m=(c²/det Q(P_m))^(1/d), q_m=λ_m P_m .
Then det q_m matrix=c² exactly and λ_m m^(D+1)→1, hence q_m→q_* and λ_m comparable to m^(−D−1). Uniform ellipticity C_1|z|²≤q_m(z)≤C_2|z|². Coefficient magnitude H_m≤C m^(D+1). If P_m not primitive, divide its coefficients by gcd and compensate λ_m; q_m unchanged. Thus q_m is a fixed-covolume arithmetic lattice, with primitive integral representative.

### 4.1 Uniform splitting of low shells

If q_m(z)=q_m(w)=u≤ηm with η sufficiently small that 2η/C_1<1, then |M_j(z)−M_j(w)|≤|z|²+|w|²≤2u/C_1<m. From P_m(z)=P_m(w),
  m^D[A_m(z)−A_m(w)]+Σ_{j=0}^{D−1}m^j[M_j(z)−M_j(w)]=0.
Reduce modulo m, giving M_0(z)=M_0(w); divide by m, reduce again, and repeat through D digits. Each difference an integer absolute value<m, so zero. Thus all products z_i z_j=w_i w_j. For nonzero z, pick coordinate j with z_j≠0; diagonal equality w_j=±z_j; cross equality forces every w_i the same global sign times z_i, including zeros. Hence r_{q_m}(u)=2 exactly for all realized positive u≤ηm, all representatives included by uniform ellipticity.

### 4.2 Uniform tail bound in m

At u=q_m(z)>ηm, represent q_m level as P_m(z)=N=u/λ_m, an integer. Put H=H_m. Then N=O(H' u) with H'=m^(D+1), H=O(H'). All possible w have |w|≤C√u by uniform normalized ellipticity, so number O((1+u)^((d−2)/2)). For these w the binary coefficients a,b,h are O(H'), Δ=O(H'^2), e,f=O(H'√u), g=O(H'u), with constants depending only on target and d. Consequently |L|=|4af−2be|=O(H'^2√u) and
  |M|=|4Δ(4a(N−g)+e²)+L²|≤C H'^4 u.
Since u>ηm, H'^4 u=m^(4D+4)u≤C'(1+u)^(4D+5). The uniform ideal/divisor bound from §2, with arbitrary divisor exponent δ=ε/(4D+5), implies ≤C_ε(1+u)^ε binary solutions for each w (including zero/negative M cases). Thus uniformly in large m and every realized u>ηm,
  r_{q_m}(u)≤C_ε(1+u)^((d−2)/2+ε).
This is enough for the sharp critical range; no discriminant-dependent constants grow with m.

### 4.3 Full series convergence along arithmetic recovery sequence

Take s>s_c and k≥1. For k=1 ordinary continuity sufficient. For k>1 choose ε>0 with
  s−(k−1)((d−2)/2+ε)>d/2.
The excess F_k(q_m;s)−2^(k−1)F_1(q_m;s) nonnegative; terms vanish for u≤ηm. All remaining z have |z|≥c'√m and the uniform tail bound gives
  excess ≤ C Σ_{|z|≥c'√m}|z|^{−2s+(d−2)(k−1)+2ε(k−1)}.
The exponent exceeds d in absolute negative value, so the sum tends zero, indeed O(m^{s_c−s+ε(k−1)}). Ordinary F_1(q_m;s)→F_1(q_*;s) by dominated convergence, proving local recovery statement (iv). This yields arithmetic infimum equality by applying recovery to every approximate ordinary minimizer and using universal lower bound. If s≤s_c arithmetic divergence already established, so no arithmetic recovery possible there. No interchange of uncontrolled infinite tails.

## 5. Consequences, limitations and prior

The arithmetic convergence gap in d≥3 comes from Θ(R^{d/2}) lattice vectors but only O(R) integer energy levels. However, rational-shape perturbations can split *all* low levels up to diverging radius despite their large-level multiplicity; above exact convergence threshold the high levels give uniformly vanishing excess. Thus arithmetic and real variational infima agree whenever arithmetic series converge, even though the ordinary higher-dimensional Epstein minimizing lattice may be unknown. This is a precise variational reduction, not a solution of ordinary Epstein minimization in high dimension, nor a classification of intermediate rational rank >1 nongeneric lattices. All-real infimum may or may not be attained for d≥3; the exact equivalent condition is given. Source planar k=1 classical and planar k>1 exact attained lower impossible from hexagonal multiplicity six. No analytic continuation or claims regarding complex values outside convergence, and no source first-priority guarantee.