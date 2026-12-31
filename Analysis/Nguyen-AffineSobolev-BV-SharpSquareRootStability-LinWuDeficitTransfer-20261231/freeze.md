# Sharp affine Sobolev stability on the full BV class

## Exact sources and claim

Van Hoang Nguyen, New approach to the affine Pólya–Szegő principle and the stability version of the affine Sobolev inequality, Adv. Math. 302 (2016), 1080–1110, arXiv:1506.07335v3, https://arxiv.org/pdf/1506.07335, p.4–6. Nguyen defines BV(R^n) as the real L^p(R^n) functions, p=n/(n-1), with finite Radon weak gradient, not necessarily L^1. Let Df=σ_f |Df|, |σ_f|=1 |Df|-a.e. His affine L^1 energy E_1(f) is a dimensional constant times (∫_S [∫|u·σ_f|d|Df|]^(-n)du)^(-1/n), normalized by E_1(1_B)=nω_n (B unit ball, ω_n=|B|). Eq.(1.8) is E_1(f)≥nω_n^(1/n)||f||_p. For nonzero f he sets

    δ_a(f)= E_1(f)/(n ω_n^(1/n)||f||_p)−1,
    d_a(f,M)=inf{ ||f−w||_p^p/||f||_p^p : w=a 1_E, a≠0 real,
              E ellipsoid, ||w||_p=||f||_p }.

At f=0 take δ_a=d_a=0 by convention. Theorem 1.2 proves d_a≤C_n δ_a^(1/(1680n)). The immediately following p.6 paragraph conjectures exponent 1/2. This is exactly Nguyen's normalized L^p POWER distance, not the bare norm.

Youjiang Lin and Yuchi Wu, The sharp quantitative Petty projection inequality, arXiv:2612.43526v1, December 27, 2026, https://arxiv.org/pdf/2612.43526v1, source submission history direct latest v1 as of Dec31. Their Theorem 1.1 p.3, Eq.(1.9), states that for every convex body K (compact convex, nonempty interior),

    A(K)≤C_n sqrt(δ(K)),
    A(K)=inf_{ellipsoid E, |E|=|K|} |K△E|/|K|,
    δ(K)=ω_n |(ΠK)^°|^(-1/n)/(ω_(n−1)|K|^(1/p))−1.

Cauchy projection body formula (1.1) h_{ΠK}(u)=1/2∫|u·v| dS_K(v). Their Eq.(1.7)/(1.8) proves the precise normalization E_1(1_K)= n ω_n^(1+1/n) |(ΠK)^°|^(-1/n)/ω_(n−1), hence δ_a(1_K)=δ(K). Their stated scope is convex body characteristic functions only, not full BV; Theorem1.1 and §7 show 1/2 sharp for A(K), with origin-symmetric smooth perturbations K_epsilon for which A(K_epsilon)≥c_n ε and δ(K_epsilon)≤C_n ε². We explicitly USE Lin–Wu Theorem1.1, not independently reprove geometric stability or claim it here. The result below transfers it to the full class in Nguyen's conjecture, including signs and the normalization constraint.

Theorem. For every n≥2 and all real nonzero f in the homogeneous BV class defined by Nguyen,
   
    d_a(f,M) ≤ C_n δ_a(f)^(1/2).

Exponent 1/2 is optimal, even for indicators of smooth symmetric convex bodies. In particular the affine symmetric difference distance to an equal-volume ellipsoid for every measurable E of finite positive volume and finite perimeter is at most C_n sqrt(δ_a(1_E)), with sharp exponent. This is a direct consequence/reduction using the new geometric theorem and two classical results, explicitly credited.

## 1. The associated convex body and exact deficit factorization

The body used here is the classical LYZ body associated to a function, introduced on W^{1,1} by Lutwak–Yang–Zhang and extended to BV by T. Wang, The affine Sobolev–Zhang inequality on BV(R^n), Adv.Math.230(2012),2457–2473, DOI10.1016/j.aim.2012.04.022, https://www.sciencedirect.com/science/article/pii/S0001870812001624, actual Thm3.1 and Eq.(6), directional identity in proof of Thm4.4. The following short construction directly works also for Nguyen's homogeneous BV convention.

For f nonzero, define μ=(σ_f)_#|Df|, the finite positive measure on S^{n−1}, and its even part μ_e=(μ+(-id)_#μ)/2. It has zero first moment. For any unit vector u,

    V_u(f)=∫|u·v| dμ_e(v)=∫|u·σ_f(x)|d|Df|(x)=|D_u f|(R^n).

If μ_e were concentrated on some great subsphere u^⊥, this quantity would vanish. Then D_u f=0 as a distribution, so f convolved with any smooth compactly supported mollifier would be constant on each line parallel to u (smooth derivative zero). By Young's inequality the convolution is in L^p, thus is identically zero: a nonzero continuous value would have a transverse open neighborhood of values bounded away from zero, extending along all lines, contradicting finite integral. Approximate identity convergence in L^p would give f=0. Thus μ_e is nonzero and not concentrated on a great subsphere.

By the classical Minkowski existence and uniqueness theorem for finite measures on the sphere (Schneider, Convex Bodies: The Brunn–Minkowski Theory, 2nd ed. 2014; see also Wang 2012 §1, theorem statement following Eq.(3), and proof Thm3.1), there is a convex body K with surface area measure S_K=μ_e, unique up to translation. It is origin-symmetric after choosing its centroid at zero: reflection preserves the even surface area measure, so uniqueness up to translation and equal centroids give −K=K. In particular zero is interior.

Since |u·v| is even and continuous, Cauchy's formula gives

    2 h_{ΠK}(u)=∫|u·v|dS_K(v)=V_u(f)=|D_u f|(R^n).

Also V_u(1_K)=2h_{ΠK}(u) by the reduced-boundary expression D1_K=−ν_K H^{n−1}|∂*K and the surface area measure of a convex body (the normal pushforward of boundary area). Thus E_1(f)=E_1(1_K) from the exact affine energy definition, irrespective of dimensional constant.

For the anisotropic variation of f with gauge h_K, write

    TV_K(f)=∫h_K(−σ_f)d|Df|=∫h_K dμ_e=∫h_K dS_K=n|K|.          (2)

Here the second equality uses symmetry; the last is the Minkowski volume formula (or divergence theorem for convex Lipschitz boundary with h_K(ν)=x·ν). The anisotropic Sobolev inequality TV_K(f)≥n|K|^(1/n)||f||_p follows, for example, from Figalli–Maggi–Pratelli 2013 Eq.(1.1), and extension to homogeneous class is justified below. Put

    m=||f||_p>0,          b=|K|^(1/p)/m≥1,
    Δ_K(f)=TV_K(f)/(n|K|^(1/n)m)−1=b−1.

Using E_1(f)=E_1(1_K) and Lin–Wu exact normalization δ_a(1_K)=δ(K),

    1+δ_a(f)= b (1+δ(K)).                                      (3)

Classical Petty inequality δ(K)≥0 and b≥1 show both Δ_K(f)≤δ_a(f) and δ(K)≤δ_a(f). All terms are dimensionally consistent and no normalization of K beyond symmetry is required. Equation (3) makes the geometric and anisotropic deficits separately controlled by the affine one.

## 2. Quantitative anisotropic Sobolev theorem and homogeneous extension

A. Figalli, F. Maggi and A. Pratelli, Sharp stability theorems for the anisotropic Sobolev and log-Sobolev inequalities on functions of bounded variation, Adv. Math. 242 (2013), 80–101, DOI10.1016/j.aim.2013.04.007. Actual preprint https://people.math.ethz.ch/~afigalli/papers-pdf/Sharp-stability-theorems-for-the-anisotropic-Sobolev-and-log-Sobolev-inequalities-on-functions-of-bounded-variation.pdf pp.1–3, Eqs.(1.1),(1.5),(1.6), Theorem1.1 and Remark1.2. For a bounded open convex set K containing zero, its gauge is h_K. For real signed f with ||f||_p=1 (their class M0), Theorem1.1 gives an extremizer g=a 1_{x_0+a r K}, a≠0 real, r>0 chosen so ||g||_p=1, and

    TV_K(f) ≥ n |K|^(1/n) [1+(d(f,g)/C_1(n))²],

with d(f,g)=∫|f−g|^p + d_0(f,g), d_0≥0, and the constant C_1(n) dimension-only. Their p.2 text explicitly covers negative a and reflects K for negative extremizers; our K is origin-symmetric so a r K=|a|rK. We may replace K by its interior without changing volume/gauge or indicator a.e. Scaling f by its norm yields the precise required bound

    inf_g ||f−g||_p^p/m^p ≤ C_1(n) sqrt(Δ_K(f)),                (4)

where g=a1_{x_0+sK}, a real nonzero, s>0, ||g||_p=m, with no sign restriction. This uses their original stronger distance only by discarding its nonnegative second term; no need to reduce to nonnegative f.

For clarity (4) extends from conventional integrable BV to the possibly nonintegrable homogeneous BV of Nguyen. For f∈L^p and finite |Df|, take smooth cutoffs χ_R with 0≤χ_R≤1, equal to 1 on B_R, supported in B_{2R}, |∇χ_R|≤C/R, and f_R=χ_R f. Then f_R∈L^1∩L^p and its weak derivative is χ_R Df+f∇χ_R dx. The first difference χ_R Df−Df tends to zero in total variation by dominated convergence. For the second,

    ∫|f∇χ_R| ≤ C R^-1 |B_{2R} \ B_R|^(1−1/p) ||f||_{L^p(B_{2R}\B_R)}
              ≤ C_n ||f||_{L^p(|x|≥R)} →0,

because 1−1/p=1/n. Therefore Df_R→Df in measure total variation norm and f_R→f in L^p. Since h_K is the norm of a symmetric convex body (bounded by R_K times Euclidean norm), TV_K is the corresponding total variation norm; |TV_K(f_R)−TV_K(f)|≤R_K |Df_R−Df|(R^n)→0. One may also obtain this from the Borel partition definition of FMP. The anisotropic Sobolev inequality passes to f, establishing b≥1 in (3).

For sufficiently large R, m_R=||f_R||_p>0. Apply (4) to f_R, choose g_R of norm m_R with the FMP bound, and replace by (m/m_R)g_R in the competitor class for f. Then ||(m/m_R)g_R−g_R||_p=|m−m_R|→0 and by the ordinary triangle inequality

    inf_{||g||_p=m} ||f−g||_p/m
    ≤ limsup_R [||f−f_R||_p + ||f_R−g_R||_p + |m−m_R|]/m
    ≤ [C_1(n) sqrt(Δ_K(f))]^(1/p).

Taking pth powers proves (4) in exactly Nguyen's domain. Attainment of this infimum is not needed; use arbitrarily near minimizers. No L^1 assumption remains.

## 3. Proof of the sharp full conjecture

Given any η>0, choose g=a1_{x_0+sK} with ||g||_p=m and ||f−g||_p^p/m^p≤C_1(n) sqrt(Δ_K(f))+η, by (4). By Lin–Wu Theorem1.1, choose ellipsoid E of volume |K| with

    |K△E|/|K| ≤ C_2(n) sqrt(δ(K))+η.

Set w=a1_{x_0+sE}. It is a valid comparison function in Nguyen's M, with ||w||_p=||g||_p=m. Exact scaling gives

    ||g−w||_p^p/m^p
      = |a|^p s^n |K△E|/(|a|^p s^n |K|)=|K△E|/|K|.

Using |X+Y|^p≤2^(p−1)(|X|^p+|Y|^p) pointwise,

    d_a(f,M) ≤ 2^(p−1) [C_1(n) sqrt(Δ_K(f)) + C_2(n) sqrt(δ(K)) +2η]
              ≤ 2^(p−1) [C_1(n)+C_2(n)] sqrt(δ_a(f)) +2^p η.

Let η↓0. This proves the full square-root conjecture for all homogeneous real BV. The proof only invokes the recently established Lin–Wu convex theorem and established FMP and LYZ/Wang tools. It does not prove a stronger raw L^p norm square-root estimate: that norm has the bound δ_a^(1/(2p)) after taking pth roots.

## 4. Sharpness and all finite-perimeter sets

Lin–Wu's sharpness of A(K) does not by itself immediately imply sharpness of d_a(1_K,M) because amplitudes and volumes of model ellipsoids can vary. The necessary comparison holds for every measurable H of finite positive measure, not just convex: define A(H)=inf over ellipsoids E0 with |E0|=|H| of |H△E0|/|H|. Then

    d_a(1_H,M)≤A(H)≤5 d_a(1_H,M).                               (5)

First inequality restricts comparisons to amplitudes a=1 with equal volume. For the reverse, let a1_E be any comparison satisfying |a|^p |E|=|H| and let e=||1_H−a1_E||_p^p/|H|. If e≥1/2 then A(H)≤2≤4e; if a≤0 then e≥1, so only a>0 and e<1/2 remain. Set θ=|E|/|H|=a^-p. Since the integrand equals 1 on H\E and a^p on E\H, we get

    |H\E|≤e |H|,           |E\H|≤e |E|.

Consequently the intersection has measure ≥(1−e)|H| and ≥(1−e)|E|, so 1−e≤θ≤1/(1−e)≤1+2e. Dilate E about its center to E0 of volume |H|. Because the ellipsoids are nested, |E△E0|/|H|=|θ−1|≤2e. Thus

    |H△E0|/|H|≤e+θ e+2e≤5e,

as θ<2. Infimize over a,E. This proves (5), with no geometric assumption on H. Applying (5) to each finite-perimeter H and the main functional bound proves the equal-volume affine asymmetry estimate on arbitrary finite-perimeter sets. Classical examples are H=K, and the affine perimeter used here is exactly that from the directional variation, not an arbitrary visual silhouette of a nonconvex set.

For the sharp exponent, choose the smooth symmetric bodies K_ε in Lin–Wu §7 with δ(K_ε)≤C ε² and A(K_ε)≥c ε. The latter is proved there by a fourth-order spherical harmonic perturbation and comparison to all equal-volume ellipsoids. Then δ_a(1_Kε)=δ(Kε) and d_a(1_Kε,M)≥A(Kε)/5≥(c/5)ε. Any purported estimate with exponent α>1/2 would yield c ε/5 ≤ C' ε^(2α), impossible as ε→0. No new geometric sharpness sequence claimed; we establish the equivalence needed to transfer their known example to Nguyen's actual comparison class.

## Prior and exact scope

Source Nguyen 2016 proof explicitly uses FMP and quantitative Busemann–Petty centroid/older Böröczky exponent (see §5). Our LYZ construction and its directional identity are classical Wang 2012 (actual Thm3.1 and Thm4.4 proof). The new transfer combines Lin–Wu's December 27 convex-only sharp theorem with this alternative exact factorization and FMP, and accounts for homogeneous BV and amplitude variation. Classical tools fully credited; no new geometric Petty theorem claimed. Own GitHub exact source 2612.43526 zero; raw WRS and AIRR title/abstract/source search exact, Petty projection and BV affine Sobolev terms zero. Direct recent and historical searches for full Nguyen half-exponent result returned Lin–Wu convex-only, Nguyen older exponent, and p>1 stability works not the BV endpoint. The latest source arXiv submission history showed only v1. Independent current/historical broad priority and cold reconstruction requested. This is an explicit consequence of the recently posted source theorem; its validity relies on that cited theorem as in any theorem application.
