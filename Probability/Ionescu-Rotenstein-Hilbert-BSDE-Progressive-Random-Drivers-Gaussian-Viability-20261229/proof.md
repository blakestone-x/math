# Full Gaussian viability criterion for Hilbert-space BSDEs with progressively measurable Lipschitz drivers

Frozen 29 December 2026. Primary Aureliu Ionescu and Eduard Rotenstein, *Viability for Backward Stochastic Differential Equations in Hilbert Spaces: A Gaussian Characterization*, arXiv:2612.23961v1 Dec15, https://arxiv.org/html/2612.23961v1 . Source Assumption3(A) (lines138–139) is arbitrary progressively measurable random driver, but their full Theorem3.1 explicitly assumes 3(D), deterministic and uniformly time-continuous as lines140–145 and 275 show. Proposition2.1 already proves convexity necessity under A. We extend the exact full Gaussian criterion to all of A with product-a.e. time and event quantifier (and prove common exceptional null set). No new general Gaussian semigroup or BSDE contraction theory: source Lemmas2.1,3.1–3.4, discretization, BQR finite-dimensional viability and Pardoux–Peng classical machinery are credited. Own exact source ID0. Initial rolling90d/24mo/historical and source-linked HTML/abs searches no duplicate; direct WRS/registry priority requested. Not a literal named conjecture but removes full D restriction in main theorem and bridges source-A vs source-D. No unbounded generator, jump, or random moving constraint result. No publication before dual fresh audits.

## 1. Exact theorem

Use source Hilbert spaces H,Ξ separable real, Ξ nonzero; W cylindrical Wiener process with completed natural filtration. T>0. Let f(ω,t,y,z) satisfy source Assumption3(A): jointly progressive in (ω,t) and Borel in parameters, uniformly L-Lipschitz in (y,z) for dP dt-a.e. (ω,t) and all pairs (a globally Lipschitz version can be chosen), E∫_0^T||f(t,0,0)||²dt<∞. Here z∈L_2(Ξ,H), Hilbert–Schmidt norm. Let K⊂H nonempty closed deterministic. Viability means for every deterministic τ∈(0,T] and K-valued ξ∈L²(Fτ;H), unique BSDE
 Y_t=ξ+∫_t^τ f(r,Y_r,Z_r)dr−∫_t^τ Z_r dW_r
 has Y∈K for all t∈[0,τ] a.s., exactly source Def2.2.

For convex K write φ(y)=d_K(y)², Dφ=2(y−Π_K y), 2-Lipschitz; Q_h(y,z)=[E_g φ(y+√h zg)−φ(y)]/h, Γ(y,z)=liminf_{h↓0}Q_h(y,z); independent canonical Gaussian g, expectation source Section2.1. Then equivalent:
(a) K viable.
(b) K convex and exists deterministic C≥0 such that for dP dt-a.e. (ω,t), **simultaneously all y,z**,
 ⟨Dφ(y), f(ω,t,y,z)⟩ ≤ Γ(y,z)+Cφ(y).
(b') same criterion with possibly different exceptional null set for each deterministic y,z.
(c) K convex and there exist deterministic C≥0 and e(h)→0 for h↓0, such that for dP dt-a.e. (ω,t), simultaneously all y,z,h∈(0,1],
 ⟨Dφ(y),f(ω,t,y,z)⟩ ≤ Q_h(y,z)+Cφ(y)+e(h)[1+||y||²+||z||²+||f(ω,t,0,0)||²].
Necessity (b),(b') holds with C=2L+L², exactly source constant. In (c) obtained from (b') we retain this C and can take e(h)=C_1√h depending only on L,C,d_K(0). Conversely (c) ⇒ (b) directly letting h↓0. The common-null-set property is not assumed from pointwise parameter facts, since Γ may be discontinuous in y; Gaussian averaging is used to prove it. No deterministic pointwise t condition possible for general progressive drivers (changes on time-null set do not affect BSDE).

## 2. Necessity for each deterministic (y,z)

Source Proposition2.1 already gives convexity under A, using bounded two-valued terminal data on a short Brownian interval to recover every convex combination. Thus assume convex K, φ etc. Source Lemma3.1 contraction proof does not need D, and strengthens to conditional estimate:
 φ(Y_t)≤e^{C_0(τ−t)} E[φ(ξ)|F_t], C_0=2L+L².
Indeed compare to solution (Y',Z') with terminal Π_K ξ, viable Y'_t∈K. Conditional Ito formula for e^{C_0 r}||Y_r−Y'_r||² gives conditional contraction (localize, then class D via S²; same standard Young bound 2L|ΔY||ΔZ|≤L²|ΔY|²+|ΔZ|²). More explicitly e^{C_0 r}||ΔY_r||² is submartingale: drift after differentiating forward is e^{C_0r}[C_0||ΔY||²−2⟨ΔY,f(Y,Z)−f(Y',Z')⟩+||ΔZ||²]≥0. S² makes supremum integrable, finite energy gives true submartingale via localization and dominated convergence.

Fix deterministic y∈H,z∈L_2. For deterministic t<T and 0<h≤min(1,T−t), on [t,t+h] solve with terminal ξ=y+z(W_{t+h}−W_t); denote (Y^{t,h},Z^{t,h}), existence from source A. Since restriction of full horizon solution agrees, viability contraction applies. Brownian increments independent F_t give conditional RHS deterministic:
 φ(Y_t^{t,h})≤e^{C_0h}[φ(y)+hQ_h(y,z)] almost surely.           (1)

For Lebesgue-a.e. deterministic t, the Bochner L²(Ω;H) Lebesgue differentiation property yields
 h^{-1} ∫_t^{t+h} E||f(r,y,z)−f(t,y,z)||² dr →0.             (2)
This is the standard strong Lebesgue point theorem for an L² Bochner function; prove from scalar Lebesgue differentiation of norm squared together with differentiation of Bochner averages, or approximating in L² by simple functions and maximal differentiation. The process is measurable, Bochner square-integrable by A; natural completed Brownian sigma-algebra has separable L² (mod null), or strongly measurable by standard Fubini approximation. For each fixed t satisfying (2), F_t measurable f(t,y,z). Thus local average of E||f(r,y,z)||² bounded as h↓0.

Compare to the zero-driver solution Ŷ_r=y+z(W_r−W_t), Ẑ_r=z. Standard a priori estimate for difference with driver evaluated at Ŷ,z (same Lipschitz constant) gives
 E sup_[t,t+h]||Y−Ŷ||²+E∫_t^{t+h}||Z−z||²dr
 ≤ C E(∫_t^{t+h}||f(r,Ŷ_r,z)||dr)²
 ≤ C h∫_t^{t+h} E||f(r,y,z)||² dr + C h³ ||z||² = O_{t,y,z}(h²).  (3)
This standard short-time estimate is source Lemma3.2's comparison, with integrable origin instead of uniform bound. Uses E||Ŷ_r−y||²=(r−t)||z||². Conditional equation at t:
 (Y_t−y)/h= E[ h^{-1}∫_t^{t+h} f(r,Y_r,Z_r)dr |F_t].
Subtract f(t,y,z), using conditional expectation contraction in L² and Jensen. Time-only term tends to0 by (2). Lipschitz differences in Y,Z have L² norm bounded by C[(E sup||Y−Ŷ||²)^(1/2)+√h||z||+(h^{-1}E∫||Z−z||²)^(1/2)], tending to0 by (3). Thus for each such deterministic t,
 (Y_t^{t,h}−y)/h→f(t,y,z) in L²(Ω;H) as h↓0, with no time continuity hypothesis. (4)

Now take deterministic h_j↓0 (can depend on y,z,t) attaining Q_h→Γ(y,z). Extract a subsequence so (4) holds a.s.; φ∈C^{1,1}, so by its first-order Taylor expansion,
 [φ(Y_t^{t,h_j})−φ(y)]/h_j→⟨Dφ(y), f(t,y,z)⟩ a.s.
Indeed ||Y_t−y||/h_j convergent a.s., remainder≤||Y_t−y||²/h_j→0. Subtract φ(y) in (1), divide by h_j, and use e^{C_0h_j}=1+C_0h_j+o(h_j), Q_h bounded by ||z||², yielding (b') almost surely for each t satisfying (2). The set of failures of (b') for fixed y,z is measurable as f progressive and all other terms deterministic. Ordinary Fubini in t gives dP dt-a.e. No joint measurability of solution indexed by (t,h) is needed, since the final inequality uses f directly and proof for each t individually. This proves necessity for each fixed pair.

## 3. Upgrade from parameter-dependent null sets using Gaussian smoothing

Set A(ω,t;y,z)=⟨Dφ(y),f(ω,t,y,z)⟩−Cφ(y). On a common full product-measure set of Lipschitz f, A is continuous in y,z. For fixed (ω,t) in this set let b0=||f(ω,t,0,0)||. From source Lemma2.1 and growth of f, for all y,y',z
 |A(y',z)−A(y,z)|≤C_2 ||y'−y||[1+||y||+||y'||+||z||+b0],   (5)
where C_2 depends only on C,L,d_K(0). Indeed ||Dφ(y)||≤2(d_K(0)+||y||), its Lipschitz norm2, f growth b0+L(||y||+||z||), and φ difference bounded by ||y'−y||[2d_K(0)+||y||+||y'||].

Assume (b') for each deterministic pair. For every fixed y,z,h>0, integrate the inequalities A(ω,t;y+√s zg,z)≤Γ(y+√s zg,z) over s∈(0,h) and the independent auxiliary Gaussian. Precisely, the failure indicator is jointly measurable (Γ Borel jointly by Q_r continuity in y,z,h>0 and countable liminf; f jointly measurable, auxiliary gaussian y shift measurable for fixed z). For every fixed s,g it is zero dP dt-a.e. by (b'), hence Fubini gives the integrated inequality outside a null set that may depend on the three fixed parameters. All integrals finite as Γ≤||z||² and A growth at most quadratic in y, affine in b0. Apply source Lemma3.3:
 Q_h(y,z)≥ h^{-1}∫_0^h E_g Γ(y+√s zg,z) ds
 ≥ h^{-1}∫_0^h E_g A(ω,t;y+√s zg,z) ds.
 
Using (5), E||zg||²=||z||² and Cauchy/Young,
 |E_g A(y+√s zg,z)−A(y,z)|
 ≤ C_3√s [1+||y||²+||z||²+b0²],  0<s≤1.
Consequently A(y,z)≤Q_h(y,z)+C_4√h[1+||y||²+||z||²+b0²], for every fixed y,z,h, product-a.e.

Take countable dense y,z in the separable spaces and rational h∈(0,1]; intersect these full measure sets. Q_h jointly continuous for positive h by L² gaussian coupling z→zg, φ growth/locally Lipschitz, and f joint Lipschitz in parameters; continuity in h>0 also holds. Extend the finite-h inequality to all y,z,h simultaneously outside that common null set. This proves (c) with the original C. Taking liminf over h now gives (b), including every y,z on one common full measure set. Reverse (b)⇒(b') immediate. Important: this step does not assume Γ lower/upper semicontinuous in y. The Gaussian averaging is essential for this quantifier upgrade. One could also use (c) directly for sufficiency.

## 4. Sufficiency under A (full source grid estimates with random time integration)

Assume (c). Fix deterministic τ and K-valued ξ∈L², solution (Y,Z)∈S²×H² by source A. For t<τ partition uniform h=(τ−t)/n≤1; t_i, I_i=[t_i,t_{i+1}), s=t_i. Let f_r=f(r,Y_r,Z_r), φ=d², u_i=Eφ(Y_s),
 G=Y_{t_{i+1}}, m=E[G|F_s], Fbar=h^{-1}E[∫_{I_i} f_r dr|F_s],
 Zbar=h^{-1}E[∫_{I_i}Z_r dr|F_s].
By conditional BSDE, Y_s=m+hFbar, and G−m=∫Z dW−(∫f−E_s∫f).
Source Lemma3.4 gives step projection Zbar^π→Z in L²(dt dP), with contractions of norm, independent of D. We repeat the essential grid inequalities explicitly.

Source Lemma2.1 for R(a,b)=φ(b)−φ(a)−⟨Dφ(a),b−a⟩ gives 0≤R≤||b−a||²,
 |R(m,b)−R(m,c)|≤2 max(||b−m||,||c−m||)||b−c||,
 |R(m,m+k)−R(y,y+k)|≤4||m−y||||k||.

Conditional Taylor and Jensen:
 φ(Y_s)≤E_s φ(G)−E_s R(m,G)+h⟨Dφ(m),Fbar⟩+h²||Fbar||².
Put U=Zbar(W_{t_{i+1}}−W_s), centered conditional Gaussian. The two R-Lipschitz inequalities give
 E_s R(m,G)≥E_s R(Y_s,Y_s+U)−α_i=h Q_h(Y_s,Zbar)−α_i,
 α_i=2E_s[(||G−m||+||U||)||G−m−U||]+4h||Fbar|| E_s||U||.
Then change gradient in drift from Dφ(m) to Dφ(Y_s) at cost≤2h²||Fbar||². Replace the drift integrand f_r by f(r,Y_s,Zbar), not by f(s,Y_s,Zbar): 
 h⟨Dφ(m),Fbar⟩
 ≤ E_s∫_{I_i}⟨Dφ(Y_s), f(r,Y_s,Zbar)⟩ dr + 2h²||Fbar||² + β_i,
 β_i=2L d_K(Y_s) E_s∫_{I_i}(||Y_r−Y_s||+||Z_r−Zbar||)dr.
This is the only place source (D) time regularity was needed in its proof; here there is no time approximation. By (c), outside its common null set, the integrand at each r satisfies the finite-h bound with random frozen F_s-measurable Y_s,Zbar. Integrating conditional in r gives
 E_s∫⟨Dφ(Y_s),f(r,Y_s,Zbar)⟩dr
 ≤h Q_h(Y_s,Zbar)+Chφ(Y_s)+e(h) E_s∫_{I_i}[1+||Y_s||²+||Zbar||²+||f(r,0,0)||²]dr.
The common exceptional set makes substitution legitimate; Q_h independent of r. It cancels the negative Jensen gap. Taking expectations therefore
 u_i≤u_{i+1}+Chu_i+Eα_i+Eβ_i+3h²E||Fbar||²
    +e(h) E∫_{I_i}[1+||Y_s||²+||Zbar||²+||f(r,0,0)||²]dr.  (6)

All total errors vanish. Specifically Jensen gives Σ h² E||Fbar||²≤h E∫_t^τ||f_r||²dr→0. The e(h) sum≤e(h)[T+T E sup||Y||²+E∫||Z||²+E∫||f(r,0,0)||²]→0. For α_i first part, write
 a_i=E||G−m−U||² ≤ 2E∫_{I_i}||Z−Zbar||²dr+2hE∫_{I_i}||f_r||²dr,
 b_i=E(||G−m||+||U||)² ≤ C(E∫_{I_i}||Z||²dr+hE∫_{I_i}||f_r||²dr).
Conditional centering contracts L² and Ito isometry plus conditional variance justify these inequalities. Then Σ2√(a_i b_i)→0 by Z step projection and Cauchy. The second part uses E_s||U||≤√h||Zbar|| and Cauchy across cells:
 Σ4h^(3/2)E||Fbar||||Zbar|| ≤4√h(E∫||f_r||²)^(1/2)(E∫||Z_r||²)^(1/2)→0.
Finally Σ Eβ_i≤2L(E sup_r d_K(Y_r)²)^(1/2) (E(∫[||Y_r−Y^π_r||+||Z_r−Zbar^π_r||]dr)²)^(1/2)→0. Y^π left-step convergence in L²(dt dP) follows continuous paths and S² dominated convergence; Z convergence as above. f_r square integrable by A and growth. This is source Step4 without its ω(h) term and with added f00 in e(h) controlled by A.

For Ch<1/2, iterate (6) with (1−Ch)^−1≤e^(2Ch), terminal u_n=0. Let h→0: u_0=Eφ(Y_t)=0. Since t arbitrary deterministic, rational t and continuity give all times a.s. Hence viable. This completes equivalences and exact extension.

## 5. Priority/scope

Source full deterministic D theorem and convexity proof under A, Gaussian correction, averaging, and mesh calculus are prior. Classical finite-dimensional random-driver viability Buckdahn–Quincampoix–Răşcanu *Viability property for a backward stochastic differential equation and applications to partial differential equations* (1999/2000 source ref2) must be credited; exact short-time random-driver BSDE representation and standard Pardoux–Peng estimates are classical. The new scoped implication is full Hilbert-space progressive random drivers in source A, no time regularity, including quantifier conversion from pair-dependent null set to simultaneous via smoothed lower bound. Not claim general first random BSDE viability, and no need to assert new result finite dimensional. Source actual main Thm3.1 lines275–293 verified, A/D exact lines137–150, source linked HTML generic reporting issue only (no author supplementary). Priority provisional pending direct gate and two independent mathematical reviews.
