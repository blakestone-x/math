# Delta: Gumbel fluctuations of maximum Euclidean triangle angle

Companion to sharp acute-set threshold freeze7658B SHA7338cb23a61c664d84e6749402805ff208eff0ff64e67be36b30d6c3cccfbff9, retaining notation beta,C,M_d and k,c_d,Q_d,a_d. For m/M_d→t>0, write Θ_{d,m} for maximum of the 3 binom(m,3) ordinary Euclidean angles of triangles among the sample points. Then for every real x,

 Pr[d(Θ_{d,m}−π/2) ≤ x] → exp(−(Ct³/2)e^{-x}).

Moreover the number of angles exceeding π/2+x/d converges in total variation to Poisson(Ct³ e^{-x}/2); the corresponding triangles are vertex-disjoint with probability tending to one. This is full affine-chord angle, not pairwise central angles.

## 1. One-angle tail ratio across all real x

For one triangle A,B,C_0, condition on u=||A+B||/2∈(0,1). Put e=(A+B)/(2u), e'=(A−B)/(2√(1−u²)), two orthonormal directions. Then A=u e+√(1−u²)e', B=u e−√(1−u²)e'. Write C_0=z e+√(1−z²) W where z∈(−1,1) has density c_d(1−z²)^k and W uniform on sphere in e⊥, independent of z. Let w=W·e'; E w²=1/(d−1). Thus A·C_0=u z+√(1−u²)√(1−z²)w; B·C_0=u z−√(1−u²)√(1−z²)w. Exact cosine of angle θ at C_0 is

 cos θ = −u(z−u)/D(u,z,w),
 D(u,z,w) = √[(1−uz)^2 − (1−u²)(1−z²)w²].

This is the chord formula from dot products, D>0 almost surely and D≤2 since each of (1−A·C_0),(1−B·C_0)≤2. For fixed x and d sufficiently large so π/2+x/d∈(0,π), the exceedance θ>π/2+x/d implies

 z≥u−2|x|/(du)

(the strict inequality may be weakened), since −cosθ=u(z−u)/D > sin(x/d)≥−|x|/d. Write y=d(z−u). Outside u in [η,1−η] for η sufficiently small (independent of d), simply bound conditional probability by1; maximum of 4u²(1−u²) on that complement is strictly below beta²=16/27. Its contribution is exponentially smaller than a_d, using p_d(u)=4c_d u[4u²(1−u²)]^k from main proof.

On the compact interval u∈[η,1−η], the exceedance implies y≥−2|x|/η. For d large the corresponding lower z=u−2|x|/(du) is positive. It follows by the cap estimate uniform on compact intervals from the main proof that its conditional probability is at most Q_d(u−2|x|/(du)) ≤C_x,η Q_d(u). The ratio is bounded because both thresholds stay in a common compact subset of (0,1), their difference O(1/d), and log(1−u²) has bounded derivative there. Thus we may further restrict u to a small fixed compact neighborhood J of u_*=1/√3, losing o(a_d), by the main proof's saddle bound for p_d Q_d.

On u∈J perform z=u+y/d, and rescale u=u_*+v/√k. Extend integrand by zero whenever outside the actual u,z domains. The joint density in du dy (after averaging over w) is

 (4 c_d²/d) u F(u)^k [(1−(u+y/d)²)/(1−u²)]^k,

times the conditional indicator expectation, with F(u)=4u²(1−u²)². For fixed v,y, as d→∞, u→u_*, ratio to power k tends to exp(−r y), r=u_*/(1−u_*²)=√3/2, by Taylor, since k/d→1/2. Also w→0 in probability by second moment, D→1−u_*²=2/3, and d(θ−π/2)=d arcsin(−cosθ)→r y in probability. For y≠x/r, the indicator expectation tends to 1{r y>x}.

Uniform domination: y lower-bounded by −2|x|/η, negative y interval bounded so ratio^k≤C_x,J by compactness. For y≥0, use derivative of log(1−z²), at z≥u≥min J>0, uniformly ≤−c<0, so ratio^k≤e^{−ck y/d}≤e^{−c' y} for d large. At the saddle F(u)^k/F(u_*)^k≤e^{−c''v²} by choosing J sufficiently small and Taylor negative Hessian. The factor u is bounded. Thus dominated convergence in (v,y) gives

 a_d(x)=Pr(θ>π/2+x/d)
 ∼ [4 c_d²/(d√k)] F(u_*)^k u_* · (∫_R e^{−9v²}dv) · (∫_{x/r}^∞ e^{−ry}dy).

The same expression at x=0 represents a_d exactly asymptotically, by the same argument; the ratio of y-integrals is e^{-x}. Hence a_d(x)∼e^{-x}a_d for every fixed x∈R (including negative).

## 2. Uniform overlap exponents, including angles at endpoints of shared edge

For any shared A,B, u=||A+B||/2 and u'=||A−B||/2. Every exceedance at C_0 satisfies z≥u−2|x|/(du) as above. The cap bound is now

 Q_{d,x}^+(s)=c_d(1−max(0,s−2|x|/(ds))²)^k
             ≤c_d(1−s²+4|x|/d)^k, 0<s<1.

For s−2|x|/(ds)≤0 the first expression c_d bounds any probability for d large as c_d≥1. Otherwise it bounds a positive cap by its integral-length≤1 and maximum density. The final inequality follows by expanding the square when positive, or s²≤2|x|/d when nonpositive. For angles at A or B, use (B−A)·(C_0−A)=2u'(C_0·e'+u') where now e'=(B−A)/(2u'); dividing by 2u'||C_0−A|| gives cosθ_A=(C_0·e'+u')/||C_0−A||. The threshold implies −C_0·e'>u'−2|x|/d≥u'−2|x|/(du'). Angle at B analogous. Thus any two angles on distinct triples sharing A,B have conditional exceedance probabilities each bounded by Q_{d,x}^+(u) or Q_{d,x}^+(u'), depending on their center. Given A,B the third vertices independent. Cauchy–Schwarz and U' equal in law to U yield unconditional joint ≤B_{d,x}=E[(Q_{d,x}^+(U))²]. Global bound

 B_{d,x} ≤4c_d³∫_0^1 u [4u²(1−u²)(1−u²+4|x|/d)²]^k du
         =O_x(d^{3/2} gamma^d),

with gamma=3√3/8 from main proof. Indeed the polynomial in brackets differs uniformly by O_x(1/d) from 4u²(1−u²)^3 with maximum gamma²=27/64>0. Raising to k=(d−3)/2 multiplies max^k by at most a fixed x-dependent constant.

If two distinct angles of the SAME triple exceed π/2+x/d, then this is impossible for x≥0, and for x<0 the third angle is <2|x|/d. By sine law the edge opposite this small angle has length at most 2 sin(2|x|/d)/cos(|x|/d)=O_x(1/d) (each side≤2 and either large-angle sine≥cos(|x|/d) for d large, because both large angles confined within |x|/d of π/2). The probability of any pair in a given triple having distance≤C_x/d is superexponentially small: its dot product ≥1−O_x(d^{-2}), so density bound and interval length give ≤c_d O_x(d^{-2})[O_x(d^{-2})]^k. Multiplying by3 pairs doesn't change this. Thus same-triple distinct-exceedance joint is o(e^{-Ld}) for every fixed L.

## 3. Count all angle indicators

Index one Bernoulli variable per triangle and selected center, three per triple. Neighbors are all angle indices whose triangles intersect. Disjoint-point dependency exact; one-point sharing independent by conditional rotation as in main proof. Number indices O(m³), neighborhood O(m²), pairs sharing two vertices O(m⁴), same triple O(m³). Chen–Stein terms thus bounded by

 b_1+b_2=O_x(m^5 a_d(x)^2 + m^4 B_{d,x}) + m³ o(e^{-Ld})→0

choosing sufficiently large fixed L, since m exponential; all other arguments identical. The mean 3 binom(m,3)a_d(x)→(Ct³/2)e^{-x}, giving count convergence and no-exceedance probability as asserted. The b₂ bound also shows that no two distinct exceeding angles belong to intersecting triangles with probability 1−o(1); then each violating triangle has one violating angle and they are disjoint, so the minimum deletion count to make every angle ≤π/2+x/d has same Poisson limit. For x=0, main acute-set threshold and exact deletion corollary are recovered.
