# Exact pointwise spherical Fourier mean of every convex polytope: opposite-facet overlaps and width phase classification
AI-assisted manuscript dated 27 December 2026. Two independent internal mathematical/source audits passed; priority provisional.

## Source and prior

T. Beretti, *The Fourier transform of planar convex bodies and discrepancy over intervals of rotations*, arXiv:2408.15412v3, §3 Lemma3.9 and following comment p8, discusses perimeter constants in the spherical squared Fourier averages and higher dimensions. Our companion C¹ convex theorem proves sharp limsup Per/π², uniquely balls within C¹ convex. This packet gives the exact leading oscillatory formula for every full-dimensional convex polytope, including many nonsmooth equality cases; it does not establish the arbitrary convex body case.

Prior essential: L. Brandolini, L. Colzani, G. Travaglini, *Average decay of Fourier transforms and integer points in polyhedra*, Arkiv för Matematik 35 (1997) 253–275, DOI10.1007/BF02559969, https://archive.ymsc.tsinghua.edu.cn/pacm_download/116/7682-11512_2007_Article_BF02559969.pdf, introduction p254 (iii), proves the spherical L^p decay \(O((2+R)^{-1-(d-1)/p})\), p>1, of a d-dimensional polyhedron. BHI math/0303188 Theorem1.1 extends the p=2 rate to arbitrary convex bodies; we use either result for facets viewed as lower-dimensional convex polytopes. L. Brandolini, M. Rigoli, G. Travaglini, *Average decay of Fourier transforms and geometry of convex sets*, Rev. Mat. Iberoam. 14 (1998) 519–560, DOI10.4171/RMI/244, direct https://ems.press/content/serial-article-files/37944?nt=1, introduction and main theorem §2, records sharp order of spherical L^p means and vanishing lower subsequences even for squares; no claim to newly find these. The exact opposite-footprint overlap and torus phase formula are the distinct targets. BCT97 explicit facet contribution and known Plancherel/torus criteria credited. Conventional exact formula searches did not identify the same statement; priority provisional and further exact direct and specialist checks warranted.

## 1. Exact all-polytope formula

Use \(\hat f(\xi)=\int e^{-2\pi i x\cdot\xi}f(x)dx\) and unnormalized spherical measure. Let K⊂R^d, d≥2, be a convex polytope with nonempty interior. Its facets are the maximal (d−1)-dimensional faces; do not duplicate coplanar subdivisions. Let \(\mathcal N\) denote the finite set of its *unoriented normal lines*. Choose unit representative n for each line.

Write F_n^+ for the facet of outward normal n, if present, and F_n^- for the facet of normal -n, if present. There is at most one of each by convexity. Denote their footprints by \(A_n^\pm=P_{n^\perp}F_n^\pm\) in the common tangent plane, with the empty set for an absent facet. The corresponding (d−1)-volumes are a_n^\pm. If both facets exist, write \(w_n=h_K(n)+h_K(-n)>0\) for their separation, the width of K in this normal direction. Otherwise width may still be defined the same way but does not enter any oscillation. Put \(b_n=|A_n^+\cap A_n^-|_{d-1}\), zero if either absent. Then \(P(K)=\sum_n(a_n^++a_n^-)\).

**Theorem.** For every continuous angular test ψ on the sphere,
\[
 \begin{split}
 &R^{d+1}\int_{S^{d-1}}\psi(\omega)|\widehat{1_K}(R\omega)|^2\,d\sigma(\omega)\\
 &\quad =\frac1{4\pi^2}\sum_{n\in\mathcal N}
   (\psi(n)+\psi(-n))
       \{a_n^++a_n^- -2b_n\cos(2\pi R w_n)\}+o(1). \tag{1}
 \end{split}
\]
All quantities are geometrically intrinsic, including the footprints' common-plane overlap; translating K translates both footprints together and does not affect the formula. If one facet is missing, its cross term is zero. In particular,
\[
 R^{d+1}E_K(R)
   =\frac{P(K)-2\sum_n b_n\cos(2\pi Rw_n)}{2\pi^2}+o(1). \tag{2}
\]
This exact leading expression can have oscillations even for many noncongruent facet pairs. It is not only a two-sided order bound.

Let \(\mathcal I=\{n:b_n>0\}\), m=|\mathcal I|, and \(G_w\) be the closure in (R/Z)^m of the continuous one-parameter subgroup \(t\mapsto (t w_n)_{n\in\mathcal I}\mod1\), t∈R. For m=0 use the trivial subgroup. Then
\[
 \liminf_{R\to\infty}R^{d+1}E_K(R)
      =\frac{P(K)-2\sum_n b_n}{2\pi^2}, \tag{3}
\]
\[
 \limsup_{R\to\infty}R^{d+1}E_K(R)
      =\max_{z\in G_w}
           \frac{P(K)-2\sum_{n\in\mathcal I}b_n\cos(2\pi z_n)}{2\pi^2}
      \le\frac{P(K)}{\pi^2}. \tag{4}
\]
The entire set of subsequential finite limits as R→∞ is the closed interval between (3) and (4). An ordinary limit exists exactly when all b_n are zero, in which case it is P(K)/(2π²). The uniform-time empirical distribution of R^{d+1}E_K(R) over R∈[0,T] converges, as T→∞, to the pushforward of Haar probability on G_w by the displayed cosine function. In particular its mean Cesàro limit is P(K)/(2π²).

**Equality in the sharp upper bound.** The limsup equals P(K)/π² if and only if both following conditions hold:
1. Every facet is paired with an opposite parallel facet, and for every pair the two footprints \(A_n^+,A_n^-\) coincide up to null sets (equivalently, coincide as convex compact sets of full (d−1)-dimension).
2. Every integer relation \(\sum_{n\in\mathcal N}k_n w_n=0\) among the pair widths, k_n∈Z, has even \(\sum_n k_n\).

The second is an exact arithmetic phase condition, not an assumption of rational independence. Cubes satisfy both. Rectangular boxes with positive side lengths satisfying an odd-sum integer relation, e.g. lengths a and 2a among their dimensions, fail the phase condition despite matched footprints. Any unpaired facet has a positive area deficit and prevents equality. The liminf is zero if and only if condition 1 holds, irrespective of condition 2.

## 2. Exact Fourier contributions of individual facets

The polytope divergence theorem gives
\[
 \widehat{1_K}(R\omega)
 =-\frac1{2\pi iR}F_R(\omega),\qquad
 F_R(\omega)=\sum_F
    (\omega\cdot n_F)\int_F e^{-2\pi i R\omega\cdot x}\,d\sigma_F(x).
 \tag{5}
\]
For one facet F of outward unit normal v, let \(c=h_K(v)\) and A=P_{v^\perp}F. Since x=c v+y, y∈A, its summand is
\[
 F_{F,R}(\omega)=(\omega\cdot v)e^{-2\pi i Rc\,\omega\cdot v}
                     \widehat{1_A}(R P_{v^\perp}\omega). \tag{6}
\]
In particular this includes the important extra multiplier \(\omega\cdot v\), which even softens the equatorial projection Jacobian.

We show that each facet summand is concentrated, on the R^{d−1}-scaled squared L² norm, in arbitrarily small fixed caps around ±v. Write t=|P_{v^\perp}\omega| and parameterize both hemispheres by \(\omega=y\pm\sqrt{1-|y|^2}\,v,\ y\in v^\perp,\ |y|<1\). The surface Jacobian is \(d\sigma=dy/\sqrt{1-|y|^2}\); the equator is null. Thus from (6)
\[
 R^{d-1}\int_{t\ge t_0}|F_{F,R}(\omega)|^2d\sigma
 =2R^{d-1}\int_{t_0\le |y|<1}\sqrt{1-|y|^2}\,
                          |\widehat{1_A}(Ry)|^2\,dy
 \ \le\ 2\int_{|\zeta|\ge R t_0}|\widehat{1_A}(\zeta)|^2\,d\zeta
 \ \longrightarrow0 \tag{7}
\]
for every fixed t0>0, simply by Plancherel in dimension d−1. In fact the full R^{d−1}-scaled norm is bounded by 2|A|, and tends exactly to 2|A| by dominated convergence. This proof does not even require BCT/BHI's lower-dimensional decay rate; it gives a simpler direct route to the required little-o than the available prior order estimates. Crucially the factor |ω·v|² in (6) is included. No unweighted surface-transform projection singularity is incorrectly ignored.

Choose small mutually disjoint angular caps about all of the oriented directions ±n, n∈\mathcal N. On the complement all summands have negligible scaled squared norm by (7), and finitely many summands may be combined by the L² triangle inequality. On a cap about n all summands except the one or two with facet normals ±n also have negligible scaled norm. Since the retained contributions have uniformly bounded normalized L² norms, the cross errors involving omitted contributions vanish by Cauchy–Schwarz. This permits computing cap-by-cap limits with only those one or two facets.

## 3. Exact tangent-frequency cap calculation

Consider a small cap near n, use \(\omega=y+\sqrt{1-|y|^2}\,n\) with \(|y|<\delta\), and write \(s(y)=\sqrt{1-|y|^2}\). The upper facet lies in n-coordinate \(h_+=h_K(n)\), the lower facet in n-coordinate \(-h_-=-h_K(-n)\); either h may be negative if K is not centered, but their sum w>0. Formula (6), with the opposite facet's negative multiplier, gives
\[
 F_{n,R}(\omega)
  =s(y)\left[e^{-2\pi iRh_+s(y)}\widehat{1_{A_n^+}}(Ry)
       -e^{2\pi iRh_-s(y)}\widehat{1_{A_n^-}}(Ry)\right].
\]
If a facet is missing use zero transform. Set ζ=Ry. For each fixed ζ, s(ζ/R)→1 and \(\omega\to n\), and
\[
 Rw\bigl(s(\zeta/R)-1\bigr)\longrightarrow0
\]
since \(1-s(t)\le C|t|^2\) for small t. The cap contribution to \(R^{d-1}\int\psi|F|^2\) is therefore
\[
 \psi(n)\left[
     \|\hat1_{A^+}\|_2^2 +\|\hat1_{A^-}\|_2^2
    -2\operatorname{Re}\left(e^{-2\pi iRw}
         \int\hat1_{A^+}(\zeta)\overline{\hat1_{A^-}(\zeta)}d\zeta\right)
        \right]+o(1). \tag{8}
\]
This statement about an R-dependent phase requires a minor explicit justification: extract \(e^{-2\pi iRw}\), whose modulus is one, and then dominated convergence applies to the remaining multiplier \(e^{-2\pi iRw(s(\zeta/R)-1)}\) times \(s(\zeta/R)\psi(\omega)\mathbf1_{|\zeta|<R\delta}\), which tends pointwise to ψ(n) and is uniformly bounded. The product of footprint transforms is in L¹ by Cauchy–Schwarz. Diagonal terms use squared L² integrability. By full Plancherel in the common tangent plane the self norms are exactly a^+,a^-, and the cross integral is exactly the overlap b (real nonnegative), not the geometric mean of the facet areas. Thus (8) is \(\psi(n)\{a^++a^- -2b\cos(2\pi Rw)\}+o(1)\).

At the antipodal cap the same leading expression holds with ψ(-n), either by the reality/evenness of \(|\widehat{1_K}|\) or direct opposite chart. Summing cap formulas and using (5) proves (1) and (2). All residues are o(1) for the fixed finite polytope and fixed angular test; no uniformity over polytopes of increasing facet complexity or varying aspect ratio is claimed.

## 4. Phase closure and sharpness

For \(\mathcal I\) nonempty, G_w is a compact connected subgroup (the closure of the image of connected real line). The forward tails \(R\ge R_0\) are dense in the same G_w: compactness of torus gives arbitrarily large positive times with orbit point approaching identity (e.g. by pigeonhole recurrence of integer-time rotations, including the periodic case), hence any point of the two-sided orbit can be approached by positive arbitrarily large times, and then any point of its closure. Since the leading continuous cosine function in (2) is periodic on the torus and its error tends zero, subsequential limit set is its full image of G_w, a compact connected interval. Its minimum occurs at identity, where every cosine equals one, giving (3). Its maximum is (4).

For the sharp upper bound, \(2b_n\le 2\min(a_n^+,a_n^-)\le a_n^++a_n^-\), with equality iff both nonempty positive-volume footprints agree a.e. (every actual facet has positive area). Therefore \(\sum2b_n\le P(K)\), strictly if any unpaired facet or nonmatching pair. This proves upper and liminf statements and necessity of condition 1 for sharp upper or zero lower. If condition 1 holds, every b_n is positive; maximizing to P/π² further requires every cosine be -1, i.e. the torus point z=(1/2,…,1/2) belongs to G_w. By the standard character characterization of closed torus subgroups (Kronecker), the annihilator of G_w consists exactly of the integer vectors k with k·w=0, and a point z belongs to G_w iff k·z∈Z for all such k. Indeed the continuous-time orbit has character \(e^{2\pi it k\cdot w}\) identically one precisely when k·w=0; the double-annihilator theorem identifies the subgroup. Applying to half-vector gives condition 2 exactly. Rational independence is sufficient but not necessary. Compactness ensures that the maximum is attained on G_w, so a failure of either condition gives a genuine strict gap, not an unattained supremum at the upper bound.

If at least one b_n>0, the cosine function is nonconstant along the real orbit: near t=0 each cosine with positive width strictly decreases for sufficiently small positive t, and all coefficients have the same sign in the decrease. Hence no ordinary limit. If all b_n=0 equation (2) gives convergence. This establishes the exact ordinary-limit criterion.

For the time empirical distribution, the orbit \(R w\) is equidistributed in Haar probability of G_w as R runs continuously from 0 to T and T→∞: for characters, the integral T^−1∫_0^T e^{2πiR k·w}dR tends one for annihilator characters and zero otherwise, exactly the Haar coefficients. Trigonometric polynomial approximation suffices for continuous tests on G_w. Equation (2) has bounded leading part and a vanishing error; deletion of fixed initial times has negligible average effect, and any bounded continuous function of the normalized energy can be uniformly approximated on its bounded tail range. This proves the asserted pushforward law. Since each width is positive, each coordinate cosine has zero Haar mean, yielding P/(2π²).

## 5. Optional planar interval endpoint interpretation

Equation (1) uses continuous ψ and ordinary unnormalized angular measure. It implies exact direction-resolved interference for every finite collection of facet-normal directions. For a planar angular interval whose endpoint is exactly a facet normal, a discontinuous angular cutoff cannot just be substituted into (1): a tangent half-line rather than the full tangent line enters the cap calculation. The analogous calculation still gives half the self facet energy, because each real footprint transform modulus square is even, but cross half-line integrals may be complex and produce a sine as well as a cosine term. Thus a uniform formula for arbitrary endpoint intervals is not claimed from weak angular convergence alone. If one subsequently averages over dilation, those finite-frequency cross terms average to zero, giving the half-weight for endpoint facet masses, distinct from an incorrect full-weight assertion. This optional observation is not required in the main theorem and is not counted separately.

## 6. Review and priority

- BCT97 p254 (iii) and BRT98 introduction/main theorem are direct exponent/order precedents; they do not, in the accessible statements, give the exact opposite footprint overlap formula and Kronecker width classification. BHI arbitrary convex exponent and Beretti precise source open perimeter question acknowledged.
- Direct source/title searches and the usual conventional exact-formulation queries did not identify equivalent formula; earlier project code search 2408.15412 returned zero. Priority remains provisional, and the main C¹ packet and phase-space packet share the program rather than separate named-source solve counts.
- Mathematical audit should verify the divergence factor 1/(2πR), the \(\omega\cdot v\) normal multiplier removing equator singularity, Plancherel off-cap little-o (independent of other facet smoothness), cross overlap in the *same tangent plane* including translations, exact coefficient factor two from antipodal caps, strict unpaired deficit, and continuous-time torus annihilator condition rather than the discrete-time version. No arbitrary nonsmooth proof and no external contact or publication.
