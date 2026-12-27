# Exact analytic noninteger tilted Lyapunov eigenfunctions for logistic and Chebyshev maps

Independent internal mathematical and source audits passed; external priority provisional. Abstract dynamical systems and transfer operators only. Companion to the corresponding frozen proof

## 1. Explicit source open question and limits of priority

Defaveri–Smith, Remarkable similarities in distributions of dynamical observables in chaotic systems, PRE113 (2026)014202 DOI10.1103/2j32-wxjz, current arXiv:2505.09225v2 https://arxiv.org/pdf/2505.09225v2, §VII printed p11 Eq67 observable, Eq70 known dominant exponent (2k−1)log2 for k>1/2, Eqs73–74 integer eigenfunction attempts, and final sentence after Eq74 explicitly leaves analytic right eigenfunction for noninteger k>1/2 unresolved. Source tilt acts on preimage as Eq12 and actual logistic Eq17. We solve that concrete question by a classical Hurwitz-zeta dilation identity after exact conjugacy, not a new SCGF or central distribution law. The known SCGF, LDP and log-coth law credited to Grassberger–Badii–Politi (1988), Anteneodo (2004), Defaveri–Smith; companion contains quantitative tail results. The unweighted transfer-operator eigenfunction mechanism is classical in related settings: Hurwitz zeta multiplication relation, and L. Vepstas, The Bernoulli Operator (https://www.linas.org/math/bernoulli.pdf, §7.3) gives Hurwitz zeta eigenfunctions for the doubling transfer operator, including non-L1 eigenfunctions. Older unit tent map spectral decompositions use Bernoulli polynomials (arXiv:chao-dyn/9804022 App.B). These are not claimed new. The exact positive integrable tilted logistic eigenfunction and convergence at the source dominant growth rate are the specific application.

Direct current arXiv PDF p11 confirms literal Eq73 prefactor and open sentence; searchable HTML same. Targeted Defaveri–Smith + Hurwitz/right eigenfunction, exact ID, author publications and indexed specialty searches no matching solution identified. Live repo exact 2505.09225 file search zero, direct LTS issues zero. Full specialist registry coverage not certified. Priority provisional; no first or accepted-correction claim.

## 2. Exact theorem

Let T_b:[0,1]→[0,1] be the b-branch triangular tent map, b integer≥2: on the j-th branch [j/b,(j+1)/b], T_b(y)=by−j for j even, j+1−by for j odd (j=0,...,b−1). Then T_b^N=T_m with m=b^N, by cosine conjugacy cos(π T_b(y))=cos(bπ y). Let S(z)=sin(π z)>0 for 0<z<1; tilt weight W_q(y)=[S(T_b(y))/S(y)]^q (for q>1, positive except critical points and continuous with finite endpoint limits). Define P_{b,q}f(z)=b^−1 Σ_{y:T_b(y)=z} W_q(y) f(y), for a.e. z in the open interval, one preimage per branch. At endpoints use continuous extensions when f continuous. This is actual source preimage tilt; not output-weight convention.

For q>1, set

 h_q(z)=Σ_{j∈Z}|z+2j|^−q = 2^−q[ζ(q,z/2)+ζ(q,1−z/2)],
 F_q(z)=S(z)^q h_q(z),    F_q^r(z)=F_q(1−z).

Here ζ(q,a)=Σ_{j≥0}(j+a)^−q for q>1,a>0. Then F_q is analytic and strictly positive on (0,1), continuous on [0,1] with F_q(0)=π^q,F_q(1)=0. It is an exact right eigenfunction P_{b,q}F_q=b^{q−1}F_q for every b≥2. For odd b, F_q^r is a second independent eigenfunction at same eigenvalue.

For logistic f(x)=4x(1−x), source g*(x)=2 log|f'(x)|−log4 and parameter k>1/2, choose b=2, q=2k. Put z(x)=2π^{-1}arcsin√x. Its normalized positive right eigenfunction in source Lebesgue x-density convention is

  ψ_k(x)= [sin^{2k}(π z(x)) h_{2k}(z(x))]/[π√(x(1−x)) Z_{2k}],
  Z_q=∫_0^1 F_q(z)dz=π^q∫_0^∞ |sin(π w)/(π w)|^q dw.

Equivalently numerator sin^{2k}=[4x(1−x)]^k. Eigenvalue 2^{2k−1}. Formula valid for every real k>1/2, not only integral k. It is positive and integrable; near x→0 behaves const x^−1/2, near x→1 behaves const(1−x)^{k−1/2}. Source operator's distinction of input/preimage vs output matters; no arbitrary-space spectral dominance claimed.

Moreover on C([0,1]) in the conjugate z-density variable, P_{b,q} is a bounded positive operator with spectral radius exactly b^{q−1}; for any continuous f0, its normalized powers converge uniformly:

 b^{−N(q−1)}P_{b,q}^N f0 → π^−q [f0(0)+f0(1)]F_q, b even;

 b^{−N(q−1)}P_{b,q}^N f0 → π^−q [f0(0)F_q+f0(1)F_q^r], b odd.

Consequently the dominant eigenspace in this function space has dimension one for even b and two for odd b. For nonnegative continuous initial densities with positive sum of endpoint values, normalized tilted endpoint laws converge in TV to corresponding normalized density. This includes invariant arcsine initial density in original x-variable, since that is constant density in z. If both endpoint values vanish, this normalized limit is zero and no alternate-growth statement is made. For q>1 the left eigenfunctional in C-dual is endpoint evaluation sum when b even, and either individual endpoint evaluation for odd b. The measures are singular endpoint deltas, not ordinary left densities.

## 3. Exact conjugation and zeta dilation

For z in the open interval, telescoping weight over N steps is (S(T_b^N(y))/S(y))^q. In particular one-step operator factors pointwise as

  P_{b,q}f(z)=S(z)^q P_b(f S^−q)(z),

where P_b is unweighted uniform-branch averaging. This equality is valid on the open interval even for f S^−q unbounded at endpoints, since all preimages of an interior z are interior (finite sum). Also W_q(y)≤b^q globally by |sin(bπy)|≤b sinπy, with endpoint limits b^q. Hence bounded positive action on C after harmless continuous extension.

The function h_q on R away from 2Z is even and 2-periodic, with absolutely locally uniformly convergent defining sum. For interior z, preimage y_j=(j+z)/b if j even and (j+1−z)/b if j odd. Multiplying the argument by b in h_q's defining sum and using evenness for odd branches gives, for j even, terms |z+j+2b l|^−q, and for j odd, terms |z−(j+1)+2b l|^−q, each with factor b^q. The residues j even and −(j+1) for odd j are all even residues modulo2b exactly once: the former list starts 0,2,... up to largest even <b; the latter list is 2b−2,2b−4,... down to smallest even≥b (or b+1 for odd b). Thus

  P_b h_q(z)=b^{q−1} Σ_{l∈Z}|z+2l|^−q=b^{q−1}h_q(z).

Multiplying by S^q proves F_q eigenidentity. For odd b, T_b(1−y)=1−T_b(y), so reflection commutes with P_{b,q} and proves the reflected identity. At endpoints continuity extends equality. Near z=0, h_q(z)=z^−q+bounded continuous remainder so F_q→π^q. Near z=1 h_q finite positive and S→0. Analyticity inside follows termwise derivative estimates on compact intervals.

For logistic, T_2 is conjugate by x=sin²(πz/2). Its derivative absolute ratio satisfies |f'(x)|/2=S(T_2(z))/S(z). Thus e^{k g*(x)}=(S(T_2(z))/S(z))^{2k}, exactly q=2k. Density Jacobian dx/dz=π√x(1−x), so formula transforms right density of z to right density of x with no missing factor. Since both transfer operators are pushforwards of weighted measures, this also directly proves the right eigenidentity in the source Eq17. Normalization integral: the numbers |z+2j|, j∈Z, for z∈(0,1) range respectively over adjacent disjoint unit intervals partitioning w>0 with Jacobian1, and |sinπw|=S(z) there; Tonelli gives Z_q formula. q>1 ensures convergence at infinity, and sinc near0 is finite.

## 4. Actual spectral selection, not just formal eigenfunction

For m=b^N, T_b^N=T_m, hence

 m^{1−q} P_{b,q}^N f0(z)= S(z)^q Σ_{j=0}^{m−1} [m S(y_j(z))]^−q f0(y_j(z)),

with y_j preimages under T_m. Fix finitely many j near left endpoint. Then m y_j=2l+z or 2l+2−z, and m S(y_j)→π(m y_j) uniformly in z after taking the ratio to its argument, including zero by continuity. Corresponding summands converge uniformly to π^−q f0(0) S(z)^q times the reciprocal power of the displayed distances (for j=0 possible z=0 cancellation since S(z)/z→π). The entire left-endpoint list gives h_q(z), as above. Right-endpoint list follows by reflection: T_m(1−y)=T_m(y) for m even and =1−T_m(y) for m odd. Thus reflected terms converge to π^−q f0(1)F_q(z) or F_q^r(z), respectively. Again uniform at both endpoints.

To justify taking the infinite list, for any nonextreme j, y_j∈[j/m,(j+1)/m] and m S(y_j)≥2 min(j,m−1−j) by sinπy≥2 min(y,1−y). Thus for all cells at distance≥J from both endpoints, absolute sum bounded uniformly by C||f0||∞ Σ_{j≥J} j^−q, tending zero as J→∞. Combining finite-term uniform convergence with this tail proves full uniform limits. No interchange at singular endpoints without cancellation; continuity and term bounds handle them.

Since P_{b,q} is positive on C, ||P_{b,q}^N||=||P_{b,q}^N 1||∞. Normalized powers on 1 converge to nonzero bounded function, giving spectral radius b^{q−1} by Gelfand formula. This prove actual dominance on specified C space. If any f is eigenfunction at this eigenvalue, its normalized iterates equal f; the limit forces f in displayed span, and conversely all span functions are eigenfunctions. In the even case, evaluating operator at z=0,1 gives P f(0)=b^{q−1}(f(0)+f(1)), P f(1)=0, since only endpoint preimages survive after cancellation. Odd case gives each endpoint separately b^{q−1} times its own value. Therefore left endpoint-functional claims hold, and limits are genuine idempotent projections (F_q endpoint values specified above). For normalized nonnegative densities f0, uniform convergence ensures L1 convergence after division by total mass whenever the limit is nonzero. This is the selected tilted final-point law; not a statement about arbitrary L1 initial singularities, intermediate-time Doob dynamics, or all other spectral values.

## 5. Source integer checks and precise printed prefactor issue

From classical partial fractions h_2(z)=(π²/4)csc²(π z/2). Thus F_2(z)∝cos²(πz/2)=1−x and ψ_1(x)∝√(1−x)/√x, exactly source Eqs73–74a. For higher positive integer k, put a=csc²(π z/2)=1/x. Termwise differentiation gives h_{q+2}=h_q''/[q(q+1)], derivatives with respect to z. In particular

 h_4=(π⁴/16)(a²−2a/3),   
 h_6=(π⁶/64)(a³−a²+2a/15).

Substituting into sin^{2k}πz h_{2k} and density Jacobian gives for k=2,3

 ψ_2(x)∝(1−x)^{3/2} x^−1/2(1−2x/3),
 ψ_3(x)∝(1−x)^{5/2} x^−1/2(1−x+2x²/15).

The polynomials reproduce exactly source Eqs74b–c. The printed arXiv v2 Eq73 prefactor (1−x)^{k/2}/√x appears a typographical exponent slip: the correct one is (1−x)^{k−1/2}/√x. This is also directly forced by the original Eq17: as x→1 both preimages approach 1/2, e^{k g*(y±)}=[4(1−x)]^k and denominator=4√(1−x); for a positive continuous interior eigenfunction this yields behavior const(1−x)^{k−1/2}, not k/2 unless k=1. No allegation that the source polynomial coefficients are wrong and no claim of published journal corrigendum. Direct PDF verified exact arXiv expression; journal full PDF not independently opened. (The source Eq72 also appears to omit x^−1/2 relative to its source Lebesgue density convention, since k=0 must give invariant arcsine density; we do not rely on it or claim a separate correction.)

The analytic noninteger right eigenfunction explicitly requested in source §VII is thereby supplied, with actual tilted selection and exact endpoint-functional decomposition for general integer tent/Chebyshev maps. All novelty statements provisional. 
