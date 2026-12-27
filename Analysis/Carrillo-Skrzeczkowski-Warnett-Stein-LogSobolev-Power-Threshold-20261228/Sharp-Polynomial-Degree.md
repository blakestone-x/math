# Exact polynomial degree thresholds for Gaussian Bessel Stein–KL power inequalities

Internally independently audited theorem in the same source program. No separate source conjecture count or priority certification.

## Statement
Fix d≥1, B≥0, alpha≥1. Let π be standard Gaussian density, w=(1+|x|²)^{B/2}, and K(x,y)=w(x)k(x−y)w(y), with real positive Bessel convolution kernel having Fourier multiplier (1+|ξ|²)^{-1} under Fourier e^{-2πiξ·x}. This is positive definite in distribution sense, nonnegative and L¹ via heat-kernel mixture. Write F=w(∇ρ+xρ) distributionally and D=||F||_{H^{-1}}. Consider all probability densities ρ with finite D, with entropy allowed extended-real a priori. There exists λ>0 independent of ρ such that λ KL(ρ||π)^alpha≤D² if and only if:
* alpha=2 and B>d/2+1; OR
* alpha>2 and B≥d/2+alpha−1.
For 1≤alpha<2 no B works. In particular, the exact polynomial exponent threshold for ordinary Bessel convolution at KL power two is open at the endpoint, while for higher powers it is closed. This is classification for the specified radial weights and Fourier norm (equivalent two-sided quadratic Fourier multipliers obey same classification), not all polynomial f or all L^r convolution kernels.

## Source and provenance
Carrillo–Skrzeczkowski–Warnett arXiv:2412.10295v1 https://arxiv.org/html/2412.10295v1 Eq1.4, Thm1.4(F2) and its commentary. Their printed failure interval is beta<(2−1/(2r))d+1, whereas their proof in §5.2 Eq5.5 requires beta<1+d/(2r). PRIOR explicit identification of precisely this mismatch: Pith machine review dated August 11, 2026, Objection 2, https://pith.science/paper/2412.10295. This review only flags proof insufficiency; it does not supply positive counterexample or sharp classification. It also identifies a Fourier coefficient display error in their Lemma3.1, where iπ should be i/(4π) with their half-drift normalization. Our proof below independently rederives needed Gaussian coercivity using corrected factors. Prior source Thm1.1(B) already proves unweighted conjugated Gaussian coercivity; Duncan–Nüsken–Szpruch JMLR24 (2023) compactness and gap failure prior. Same-author 2605.03627 follows exponential weighting, not this degree threshold. Direct source and recent ordinary/specialty indexed searches did not identify matching degree theorem; priority provisional. Same-program antecedent: energy lane's exact 17558B F1/F2 note, independently audited, gives existence for B>d/2+max(2,alpha), fails all alpha<2. This companion sharpens the precise degree and proves endpoint necessity, and offers independent coercivity derivation.

## 1. Coercivity and finite-energy bootstrap
For B>d/2, put g=w(ρ−π), b=∇log w=B x/(1+|x|²), D_w=∇+x−b. We prove ||g||₂≤C D, without assuming g globally L².

First on g∈L² with D_wg∈H−1. Write D_0=∇+x. For h∈L², D_0h∈H−1, Fourier u=hat h has weak gradient locally L² and gradient weighted by (1+|ξ|²)^{-1/2} globally L², because hat(D_0h)=i(2πξ u+(1/(2π))∇u). Integration by parts gives
 ||D_0h||_{H−1}² = ∫ [ (1/(4π²))|∇u|²/(1+|ξ|²) + q(ξ)|u|² ] dξ,
 q=4π²|ξ|²/(1+|ξ|²) − div(ξ/(1+|ξ|²)).
This identity for complex u follows by taking real cross term; rigor use expanding compact smooth cutoffs equal1 on growing balls, weighted derivative integrable and cross term bounded by Cauchy; derivative boundary error ≤C ∫_{|ξ|>R}|u|²→0. The potential q is bounded and bounded below by positive c outside a fixed radius. Hence
 ||h||₂² ≤ C (||D_0h||_{H−1}²+∫_{|ξ|<R}|u|²).
For a bounded sequence h_n with D_0h_n bounded, gradients hat h_n locally L² bounded, so Fourier transforms have strongly L² convergent subsequence on fixed ball by Rellich. If D_0h_n also strongly converges H−1, applying previous inequality to differences proves h_n strongly convergent L².

Multiplication by b:L²→H−1 compact: localized inclusion L²→H−1 is dual Rellich, tails sup|b|→0. If no weighted gap ||g||₂≤C||D_wg||_{H−1} on zero mass ∫g/w=0, take unit g_n with D_wg_n→0. Then D_0g_n=b g_n+o converges strongly along subsequence, and previous Fourier compactness gives strong L² limit g of norm1. Distribution D_wg=0 implies ∇[g/(w exp(−|x|²/2))]=0 locally, hence g=cwπ. Zero mass preserved since 1/w∈L², contradiction. Subtract mass times wπ to obtain arbitrary mass gap
 ||g||₂≤C(||D_wg||_{H−1}+|∫g/w|).
This is a self-contained proof of compact perturbation using the same correctly normalized underlying Gaussian mechanism as source (B).

For finite score F=D_wg and g only L¹loc initially, translated local L1 norms grow polynomially in center z because ρ,π probability densities and w polynomial. Fix integer s>d/2. A cutoff on B(z,2) yields H^{-s} norm polynomial in 1+|z| by bounded Fourier transform. With nested cutoffs χ, identity ∇(χg)=χF−χ(x−b)g+∇χ g and bounded smooth multiplier action on H^{-s} (duality to H^s) show χg, ∇(χg) in H^{-s}, hence χg in H^{1−s}. Repeat s times to get local L² on B(z,1), polynomial bound uniformly in z depending linearly on 1+D. Let jε=(1+ε|x|²)^{-M}, M large enough so jε g∈L² for every fixed ε>0. Then D_w(jε g)=jε F+(∇log jε)jε g. Uniform W^{1,∞} multiplier bounds jε on H−1, ||∇log jε||∞≤M√ε. Arbitrary-mass gap with |∫jε g/w|≤2 and small ε absorbs commutator, yielding uniform L²; Fatou gives g∈L², now actual zero mass proves
 ||w(ρ−π)||₂≤CD. (1)
In particular finite score forces weighted L². All constants fixed d,B.

## 2. Moment control by scalar cutoff and dual score
Suppose B>d/2+1. Let χ_R smooth radial outer cutoff 0 on |x|<R, 1 on |x|>2R, derivative ≤C/R, R≥1. φ_R=xχ_R/w, H¹ norm ≤C R^{d/2+1−B} by |φ|≤C|x|^{1−B}, derivative ≤C|x|^{-B}. Using compact outer truncation χ_R times cutoff equal1 on large ball, with derivative O(1/L) in its transition annulus, we obtain distribution identity
 <F, x χ/w> = ∫ρ (|x|²χ−div(xχ)).
For these smooth compact cutoffs |div(xχ)|≤C uniformly, thus nonnegative truncated second moment integral ≤ C+C D R^{d/2+1−B}; H¹ norms same bound uniformly for L≥2R. Fatou or monotone limit shows finite second moment and
 ∫|x|²ρ≤C R²+C D R^{d/2+1−B}. (2)
This uses no prior moment assumption. Choose R=max(1,D^{1/(B+1−d/2)}). For D≥1, (2) ≤C D^{2/(B+1−d/2)}. Entropy identity KL=∫ρlogρ+const+½∫|x|²ρ is valid since finite moment and L²; lower entropy bound follows comparison e^{−|x|²} normalized or integrability of its negative part by splitting where ρ below this Gaussian. Jensen ∫ρlogρ≤log||ρ||²₂≤C+2log D by (1). Consequently for D≥1, KL≤C D^{2/(B+1−d/2)}. When B≥d/2+alpha−1, KL^alpha≤CD² in large D regime.

## 3. Linear KL bound all B>d/2+1 via smooth cells
This is the missing small-score endpoint argument. Choose nonnegative smooth translation partition of unity η_j, j∈Z^d, support within fixed radius of j, uniformly bounded derivatives and bounded overlap, ∫η_j dx=1. Construct from positive bump on a ball containing the unit lattice cell, normalized by sum of translates; all integrals equal 1 by integrating over unit cube. Let μ_j(dx)=η_j(x)dx, a_j=∫ρ dμ_j, p_j=∫π dμ_j>0; both masses sum1 and a_j≤1. Let δ_j=||ρ−π||_{L²(μ_j)}. Weighted Cauchy and bounded overlap imply
 ∑ (1+|j|)δ_j≤ C ||w(ρ−π)||₂≤CD, (3)
because ∑ (1+|j|)²/(1+|j|²)^B finite exactly for B>d/2+1. On each support |log(π/p_j)|≤C(1+|j|): Gaussian log variation within fixed diameter is O(1+|j|), and p_j is average relative to probability μ_j.

KL decomposes on joint (j,x), drawn from common Markov partition j given x via η_j, as
 KL(ρ||π) = ∑ a_j log(a_j/p_j) + ∑_{a_j>0} a_j KL_{μ_j}(ρ/a_j || π/p_j).
All terms finite or nonnegative after replacing discrete term by L(a,p)=a log(a/p)−a+p; chain rule valid for probability measures and extended entropy, proof by direct logarithmic splitting or general KL chain rule. We bound conditional terms first.

If a=a_j≤2p, write f_t=(1−t)π+tρ, a_t=(1−t)p+t a. The functional
 H(f)=∫ f log(f/∫ f) dμ_j −∫ f log(π/p)dμ_j
has H(π)=0 and H(ρ)=a KL, with zero convention a=0. For t<1, derivative H'(f_t)=∫(ρ−π)[log(f_t/a_t)−log(π/p)] dμ_j. This follows differentiation under integral on compact subinterval 0≤t≤t0<1, f_t≥(1−t0)π positive on support and log positive ≤C sqrt(f_t/a_t), with δ_j finite; near t=0 domination by C(1+sqrtρ) on compact interval. For t<1, a_t≤2p, hence f_t/a_t≥(1−t)π/(2p), so negative log part bounded by C(1+|j|)+|log(1−t)|. Positive log part satisfies L²(μ_j) bound C from ∫f_t/a_t=1, since log_+s≤C sqrt s. Thus absolute derivative ≤Cδ_j(1+|j|+|log(1−t)|). Integration and Fatou at t↑1 (or continuity from L² and bounded π/p) give a KL≤C(1+|j|)δ_j. If a=0, conditional contribution identically zero.

If a>2p, then a≤2(a−p)≤2δ_j and ||π||_{L²(μ_j)}≤p exp(C(1+|j|)). Jensen relative to f/a yields
 a KL ≤ a log(||ρ||²_{L²(μ_j)}/a²)+C a(1+|j|).
Since ||ρ||₂/a≤δ_j/a + (p/a) exp(C(1+|j|)), log of this sum bounded above by C(1+|j|)+log(1+δ_j/a), and a log(1+δ_j/a)≤δ_j. This gives identical conditional bound. Sum using (3).

For discrete relative entropy, if a≤p, L(a,p)≤p−a≤δ_j; if a>p, integrating derivative log(s/p) and a≤1 gives L(a,p)≤(a−p)log(1/p) ≤C(a−p)(1+|j|²). Bound second moment positive differences as follows. Let S(x)=∑_{j:a_j>p_j}η_j(x), hence 0≤S≤1 and derivative uniformly bounded independent of subset. φ=xS/w belongs to H¹ with uniformly bounded norm when B>d/2+1, even though ∇S term scales |x|^{1−B} (integrable precisely as required). Distribution equation, compact cutoffs then limit using finite second moment (2), gives
 <F,φ>=∫(ρ−π)[|x|² S−d S−x·∇ S].
Therefore ∫(ρ−π)|x|²S≤CD+C∫|ρ−π|(1+|x|)≤CD by (1), since w^{-1}(1+|x|)∈L². Also replacing |x|² in each cell by |j|² incurs ≤C∫|ρ−π|(1+|x|) by bounded support radius and partition overlap. Hence
 ∑_{a_j>p_j} |j|²(a_j−p_j) ≤CD.
This positive sum is finite by (2); signed score identity controls exactly this coarse positive moment, not the stronger generally problematic full absolute weighted second moment. The discrete KL is thus ≤CD by (3). Combining conditional and discrete estimates:
 KL(ρ||π)≤ CD for every finite score, B>d/2+1. (4)
For D≤1 and alpha≥2, (4) implies KL^alpha≤CD². With large-score bound §2, sufficiency complete: alpha2 all strict B>d/2+1, alpha>2 all B≥d/2+alpha−1 including equality.

## 4. Necessity
(a) alpha<2: as previous note, take ρ=(1−p)π+p χ(x−Re1), fixed smooth compact probability bump, p=e^{−R²/4}. Then D²≤||F||²₂≤C p² R^{2B+2}; binary data processing yields KL≥cpR², ratio tends zero every B.

(b) alpha≥2, B<d/2+alpha−1: fixed smooth annular probability χ supported 1<|x|<2, dilate ρ_R=R^{-d}χ(x/R). Exact entropy KL=−d log R+O(1)+(R²/2)∫|y|²χ(y)dy, so ≥c R². Score F=w(∇ρ_R+xρ_R) has L² norm squared ≤C R^{2B+2−d} (gradient smaller by R^{-2}), so ratio D²/KL^alpha tends zero. Works in all d and any B≥0.

(c) alpha2 endpoint B=d/2+1: smooth radial density ρ_R=Z_R^{-1}(1+|x|²)^{−(d+2)/2} ψ(x/R), ψ compact nonnegative smooth, equals1 on unit ball and zero outside radius2. Z_R uniformly bounded away0 and infinity. Second moment ≥c log R, first absolute moment bounded; entropy lower bound ∫ρ_R logρ_R≥−C from relative entropy against normalized exp(−|x|). Thus KL≥c log R. Weighted score w xρ_R has L² squared ≤C(1+log R), since for 1<|x|<2R magnitude ≤C |x|^{-d/2}; weighted gradient term ∇ power decays two powers faster, cutoff derivative term supported R<|x|<2R contributes O(R^{-4}). Consequently D²≤C log R while KL²≥c log² R. This excludes endpoint exactly. All tests have finite entropy and finite score. If smooth strictly positive densities are required, replace compact tests by fixed half Gaussian mixture; F scales by 1/2, while KL of mixture is at least half original KL minus log2 via joint entropy decomposition with label; still same divergences and exponents.

This proves all claimed degree thresholds. At alpha=2 source F2 literal printed theorem contradicted already for d≥1? For r=1 printed bound beta<3d/2+1, positive B>d/2+1 exists within it for EVERY d≥1; e.g. d=1 B=2, printed upper 2.5. Thus new exact refinement also closes d1 printed contradiction, unlike earlier broader existence theorem needing d≥2. Actual proof range beta<1+d/2 is consistent with exact endpoint and strict positive regime. No claim about general potential or flow wellposedness; ordinary SLSI alpha1 remains negative. Two independent mathematical audits passed, particularly weighted-cell chain derivative and signed dual score, exponent and endpoint necessity.