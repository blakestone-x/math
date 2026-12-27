# All arc separations: corrected sharp local mean-chord exponent 3 csc²(πu/L)
Two independent internal mathematical/source audits passed, 27 December 2026. No accepted erratum or priority assertion.

## Source and theorem
Exner–Fraas–Harrell, *On the critical exponent in an isoperimetric inequality for chords*, Phys. Lett. A 368 (2007), 1–6; arXiv:math-ph/0703020v1, https://arxiv.org/pdf/math-ph/0703020. Theorem 2, physical p6, Eq(7) claims exponent (4−cos(2πu/L))/(1−cos(2πu/L)) = 1+3/(2 sin²(πu/L)) for 0<u≤L/2. Authors' abstract and their 2019 upload https://archive.ymsc.tsinghua.edu.cn/pacm_paperurl/20191020133149671879731 explicitly say 5/2 at half-length. Complete publisher typesetting was not retrieved. Prior Exner–Harrell–Loss 2006 gives global p≤2; original 2007 corrects an earlier 2006 claim. Dietze–Kachmar–Lotoreichik, J. Spectr. Theory14 (2024), 1537–1562, https://ems.press/content/serial-article-files/48797 Proposition5.6, Remark5.7, establish exponent3 for central radial perturbations of the centered position moment, which is equivalent to mean antipodal chords on centrally symmetric loops. All are credited.

The following corrects the 2007 local exponent at every separation, extending the exact 9539-byte antipodal frozen parent note.

**Theorem.** Fix L>0 and 0<u≤L/2. In the class of closed unit-speed planar curves of length L, modulo rigid motions, set J_p=(1/L)∫_0^L |Γ(t+u)−Γ(t)|^p dt with periodic arclength parameter. The circle is a strict local maximizer in uniform tangent topology for every 0<p<p_*(u)=3/sin²(πu/L); there is a quantitative quadratic deficit in the normalized mean-zero angular L² deviation. For p>p_*(u), the circle is a saddle, even among smooth strictly convex centrally symmetric curves. No claim at equality or global optimum. In particular the literal source p_c is too small for every separation, not only half-length.

## 1. Exact all-separation Hessian
Normalize L=2π by scaling, let a=u/2 ∈(0,π/2], x=sin²a. Rotate and translate a sufficiently tangent-uniform close curve to write Γ′(t)=e^{it}e^{ih(t)}, with h real, 2π-periodic and mean zero after constant rotation. Unit-speed closure E e^{it}e^{ih(t)}=0 implies |h_{−1}|≤C E h², where E denotes normalized integration and h_n=E h(t)e^(−int); reality gives same for h1. This follows from e^{ih}=1+ih+O(h²).

Define
H_a g(t)=(1/(2 sin a))∫_{−a}^a e^{iv}g(t+v)dv.
The centered chord normalized by its circle length 2 sin a is e^{it}H_a(e^{ih}); H_a1=1. The multipliers are c_n=sin((n+1)a)/((n+1)sin a), with removable c_{−1}=a/sin a. H_a bounded on L²,L∞ by a/sin a. Taylor and Parseval give
J_p/(2 sin a)^p =1+(p/2) Σ_{n≥1} |h_n|² T_n(p)+O_{a,p}(||h||∞||h||₂²),
T_n(p)=c_n²+c_{−n}²−2+((p−2)/2)(c_n−c_{−n})².
For completeness, H_a(e^{ih})=1+iH_ah−H_a(h²)/2+r, ||r||₁≤C_a||h||∞||h||₂². Its increment z satisfies ||z||∞≤C_a||h||∞ and ||z||₂≤C_a||h||₂. Taylor |1+z|^p=1+pRe z+(p/2)|z|²+(p(p−2)/2)(Re z)²+O_p(|z|³) holds uniformly for |z|≤1/2. Integrating, E Re z=−Eh²/2+O(||h||∞||h||₂²), and replacing z with iH_ah in the quadratic terms costs same error by ||H_a(h²)||₂≤C_a||h||∞||h||₂. In frequency pair n,−n the imaginary-part norm contributes |h_n|²(c_n−c_{−n})²/2, since individual Fourier amplitude is (c_n−c_{−n})h_n/(2i). This is the essential half factor. Mean zero removes n0; n1 is negligible O(||h||∞²||h||₂²).

For n2, c_{−2}=1 and c_2=1−4x/3, hence
T_2(p)=(8x²/9)(p−3/x).
All remaining modes are strictly negative at p=3/x, proved below.

## 2. Exact source correction and independent Chebyshev sign proof
Write N=n², D=(N−1)²x for n≥2. The source trigonometric expression in Eq(9), physical p8, denoted here F(n,u,q), is
F=−[2n⁴−6n²−2(N−1)²cos u+(n+1)²cos((n−1)u)+(n−1)²cos((n+1)u)]
 +2(q−2)[−2n cos(na)sin a+2cos a sin(na)]².
Direct multiplier multiplication gives **2D T_n(p)=F(n,u,1+p/2)**. Indeed the baseline 2D(c_n²+c_{−n}²−2) is the bracket with minus sign via sin² z=(1−cos2z)/2, and sqrt(D)(c_n−c_{−n}) =2n cos(na)sin a−2cos a sin(na). The last term in 2D T_n is (p−2) times the square, while Eq9 has 2(q−2). Thus the source Eq9 trigonometric sign comparison at source q_c=1+3/(2x) is precisely the true comparison at p_*=3/x. The following independently verifies the comparison with a short finite alternating polynomial argument, without relying on the Taylor-remainder estimate in source Eqs(13)–(14).

For n≥3 put S=−(1−cos u)F(n,u,1+3/(2x))=−4xD T_n(3/x). Let C(x)=cos(nu)=cos(2n arcsin√x), a degree-n polynomial (Chebyshev polynomial of 1−2x). Using the source S expression after Eq9, or expanding the square directly,
S=A+B C−24x(1−x)C′,
where A=−12−16(N−1)x+8N(N−1)x² and B=12−8(N+2)x.
In particular this identity uses 12n sin u sin(nu)=−24x(1−x)C′, true on 0<x<1 by differentiation and extended polynomially. We show S>0 on 0<x≤1.

**Small x: x≤4/N.** Write C=Σ_{j=0}^n C_j x^j, C0=1. Chebyshev differential equation, equivalently differentiating cos(nu) with x=(1−cos u)/2, gives
x(1−x)C″+(1/2−x)C′+NC=0.
Matching coefficients yields C_j/C_{j−1}=−4(N−(j−1)²)/[(2j)(2j−1)] for 1≤j≤n; C_{n+1}=0. Thus C_j alternates sign. In S, beyond the degree-two A term, coefficient at j≥3 is
(12−24j)C_j+[24(j−1)−8(N+2)]C_{j−1}
=−8(j−3)(N−1)C_{j−1}/j.
This is valid through j=n+1, using the zero at n+1. The j0,1,2 coefficients cancel exactly against A (C1=−2N), and j3 is zero. Consequently S is a finite alternating polynomial starting with a strictly positive j4 term and ending at j=n+1. For n3 it is one strictly positive term. For n≥4, the ratio of successive nonzero absolute terms is
2(j−2)(N−(j−1)²)x / [(j−3)(j+1)(2j−1)]  ≤ 16/35 <1
for j≥4, since (j−2)/(j−3)≤2, (j+1)(2j−1)≥35 and Nx≤4. Pairing consecutive positive-negative terms proves S>0. In particular x=4/N covered.

**Large x: x>4/N.** Rewrite S=A+B cos(nu)+E sin(nu) with E=12n sin u. Since Nx>4, A=8(N−1)x(Nx−2)−12>64(N−1)/N−12>0. Direct polynomial expansion using sin²u=4x(1−x) gives
A²−B²−E²=64 N(N−1)²(Nx−4)x³>0.
Therefore S≥A−sqrt(B²+E²)>0, completing the sign proof. This second region is exactly source Eq12; our first region proof avoids any analytic derivative remainder bound.

Since x,D>0, S>0 proves T_n(3/x)<0 for every n≥3. The slope in p of every T_n is nonnegative (it can vanish for some modes, which does not affect conclusion). For fixed a and p<3/x, every n≥2 therefore strictly negative. As c±→0, T_n→−2. Consequently the negative gap is uniform in frequencies, though constants may depend on fixed a,p.

## 3. Genuine local theorem and saddle
Let τ>0 satisfy T_n≤−τ for all n≥2. Parseval mean-zero h gives ||h||₂²=2Σ_{n≥1}|h_n|², while closure |h1|²≤C||h||∞²||h||₂². Absorb the forbidden first harmonic and controlled Taylor error into the gap at sufficiently small ||h||∞ to obtain
J_p/(2 sin a)^p≤1−c_{a,p}||h||₂².
Equality only h=0, i.e. circular tangent after rotation. This applies also to Lipschitz unit-speed loops with essentially uniformly close tangent. It is a true neighborhood estimate, stronger than negativity for individual smooth perturbations.

For p>3/x use h(t)=ε cos 2t. Tangent satisfies Γ′(t+π)=−Γ′(t), so exact closure for all ε; it is smooth and strictly convex for sufficiently small ε. The expansion has coefficient
(p/8)T_2(p)=p x²(p−3/x)/9 >0
on ε², establishing strict increase. Choose any sufficiently large even n for a strict decrease, since T_n(p)→−2; exact closed smooth convex family h=ε cos nt works again. This proves saddle. Scaling restores general L and chord normalization (L/π)sin(πu/L).

## Priority and scope
The primary source's subsequent trigonometric argument already has the correct sign inequality after replacing its mistaken physical parameter p by 1+p/2. Credit this as prior algebraic mechanism, and the 2024 DKL central antipodal local threshold as material prior. Our finite alternating Chebyshev proof independently validates the trig inequality; the corrected Hessian, full uniform tangent neighborhood, exact closure and all-separation exponent are the stated result. Direct original arXiv, publisher abstract, author archive and DKL primary PDF inspected. Recent exact indexed searches for corrected Exner exponent returned source and DKL, not an all-separation corrected theorem. Specialty archive coverage is incomplete; no first-priority or accepted erratum assertion. The local result does not prove the global mean-chord inequality, source p=critical case, or DKL global question.