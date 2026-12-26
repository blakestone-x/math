# High-dimensional Poisson polyhedra: all fixed face counts concentrate, with exact rank-body law and neighborliness limits

Mathematical manuscript, 26 December 2026. Two independent internal cold mathematical audits passed; original research priority provisional. Not formally verified or externally peer reviewed. Exact frozen audit source SHA256: ff366abe7e6491ae3e634dbce14423b2fd0957956c59d598c220e06f3fd6d257.

Source Zakhar Kabluchko, *Face numbers of high-dimensional Poisson zero cells*, arXiv:2110.08201, Proc. Amer. Math. Soc.151 (2023),401–415, DOI10.1090/proc/16085. Direct primary https://arxiv.org/pdf/2110.08201 physical pp3–4: Theorem1.5 gives expected fixed face counts for Π_{d,α} intensity ||x||^{-d−α}; Open question1.8 asks variance and specifically concentration Eq(1.10); Conjecture1.9 asks limiting proportion of vertex k-tuples that span faces at α=1, with proposed p_k assuming concentration. We prove concentration, stronger L^p for every fixed p>0, vanishing relative variance, and exact conjectured proportion, in fact all α>0. No exact leading variance asymptotic, growing-k/d LDP, or typical-cell LDP. The latter are different questions. Prior source expectation formula indispensable to proof. 

## 1. The result
Fix α>0 and positive integer k. In every dimension d let S_i (i≥1) be consecutive points of a unit rate PPP on (0,∞), and G_i independent standard Gaussian vectors of R^d, independent of S. Write
X_i=S_i^{-1/α} G_i,     P_d=conv{X_i:i≥1},     D_d=d^{1+α/2}.
The Gaussian marks are essential to this particular index/rank statement; they induce an exact isotropic power-law Poisson process up to global rescaling. The labels i here are decreasing *pre-Gaussian radial coefficient* ranks, not initially assumed ranks of ||X_i||. A direct actual-norm rank transfer is noted below.

Let M_α=E(G_+)^α=2^{α/2−1} Γ((α+1)/2)/√π for a scalar G~N(0,1), and
b_α=[α/(α+2)] M_α^{-2/α},    K_{α,k}={x∈[0,∞)^k:Σ x_j^{2/α}≤b_α}.
Let F_d denote unordered k-subsets I={i_1<...<i_k} of positive integers whose X_i span a (k−1)-face of P_d. Let K_d denote all such tuples with (i_1,...,i_k)/D_d in K_{α,k}. Then 
 |F_d Δ K_d|/D_d^k →0 in L^p for every fixed p>0.                 (1)
In particular the empirical face-index measure (unordered labels, ordered coordinates) converges weakly in probability, and for bounded continuous test functions in every L^p, to Lebesgue measure on K_{α,k}∩{x_1≤...≤x_k}. The number of faces satisfies
 f_{k−1}(P_d)/D_d^k → c_{α,k}
   = b_α^{αk/2} Γ(1+α/2)^k/[k! Γ(1+αk/2)]                     (2)
in every L^p. The same result (2) holds in the original source intensity model, since global deterministic scaling preserves all faces.

In particular f/Ef→1 in probability and L², and Var(f)/(Ef)^2→0. Because P_d is a.s. simplicial,
 f_{k−1}/binom(f_0,k) → c_{α,k} k!/c_{α,1}^k
   = Γ(1+α/2)^k/Γ(1+αk/2) ∈(0,1) for k≥2                   (3)
in probability and all L^p (bounded by 1); this is the conditional probability given P_d that a uniform unordered k-tuple of vertices spans a face. Its unconditional probability has same limit. Hence the probability of k-neighborliness tends to zero. At α=1 this is π^{k/2}/[2^kΓ(1+k/2)], exactly conjectured p_k. Eq(2) identifies expected scale and relative variance only, not precise variance exponent/constant.

## 2. Exact Gaussian-mark representation and finite tail

The marked mapping theorem applied to a PPP on (0,∞) with independent isotropic Gaussian marks: for radial coefficient R=S^{-1/α}, intensity α R^{-α−1} dR, and Gaussian direction independent of length W=||G||. Transformed length r=RW has intensity α E W^α r^{-α−1} dr, independent uniform direction. Thus point intensity w.r.t. Lebesgue is a positive deterministic multiple of ||x||^{-d−α}; a global deterministic dilation adjusts it to the source. No approximation or dependence on Gaussian normalizations. This recoupling is the key to applying random-subspace geometry with exact independent constraints. Almost surely all finite sets are in general affine position (continuous Gaussian law conditional on S); countably many subsets preserve this. The source shows P_d is finite simplicial polytope a.s.; the quantitative finite truncation below also proves boundedness and eventual finite hull directly.

We need the following uniform rank cutoff. Constants c,C,K may depend on fixed α but not d nor real R≥1. For d sufficiently large and every R≥1, take m=ceil(C d R), n=ceil(K d^{1+α/2} R^{1+α}), with K sufficiently large that n≥m. Then
 P(P_d≠conv{X_1,...,X_n}) ≤ C' exp(−c' d R).                 (4)
Moreover on its proof event all vertices come from ranks≤n (strict tail inclusion).

First, Gaussian directional hull: for every m≥Cd, convex hull of G_1,...,G_m contains c_0 B_d except probability ≤C exp(−c m). Indeed for fixed unit w the sum Σ (G_i·w)_+² has expectation m/2, and its probability of being below m/4 is ≤e^{-cm} by a one-sided Chernoff bound (finite Laplace of negative argument, derivative −1/2 at zero). The Gaussian d×m matrix norm ≤C_1 √m with failure ≤e^{-cm}: use 1/4-nets of both unit spheres of cardinalities≤9^d,9^m, each bilinear form N(0,1), and take supremum times elementary net factor 2. Then F(w)=||(G^T w)_+|| is C_1√m-Lipschitz (coordinate positive-part is 1-Lipschitz). A constant-radius net on S^{d−1} of mesh ≤1/(4C_1) and cardinality≤(1+8C_1)^d guarantees via union bound F(w)≥√m/4 uniformly, for sufficiently large m≥Cd. Consequently for each w some positive G_i·w≥1/4; support≥1/4 in all directions. Take c_0=1/4.

Second, P(S_m>2m)≤e^{-cm} by exponential sums Chernoff, and P(∃i≥n:S_i<i/2)≤Σ_{i≥n}e^{-ci}≤C e^{-cn}. On the good first-m event, P_m contains (c_0/(2m)^{1/α}) B_d: for every direction pick a positive G_i·w≥c_0, then S_i^{-1/α}≥S_m^{-1/α}. Denote this inner radius r_m. To ensure all i>n lie strictly within half r_m it is enough on S_i≥i/2 that
 ||G_i|| < (c_0/2) (i/(4m))^{1/α}.
For m≤C_2 dR, n≥K d^{1+α/2} R^{1+α}, the RHS ≥ c_2 (K/C_2)^{1/α} √d R (i/n)^{1/α}. Choose K so this ≥4√d R (i/n)^{1/α}. For any t≥4√d, chi-square MGF at 1/4 yields P(||G_i||≥t)≤2^{d/2}e^{-t²/4}≤e^{-t²/8}. Hence failure tail sum ≤Σ_{i>n} exp(−2 d R² (i/n)^{2/α}) ≤ C_α(n+1)e^{-c_α dR²}. Explicit bound: since integrand decreasing, sum≤e^{-2dR²}+n∫_1∞exp(−2dR² y^{2/α})dy; split exponent half and bound integral by ∫_1∞exp(−y^{2/α})dy finite. Polynomial n≤C d^{1+α/2}R^{1+α} is absorbed into exp(c_α dR²/2) uniformly R≥1 for sufficiently large d (log R≤R² and log d=o(d)). Combine first-m and arrival failures to get (4). This proves uniform constants across all α>0 fixed, including α large. For each d sufficiently large take R arbitrary and probability tending to zero proving finite hull a.s. directly. 

Let V_d=f_0(P_d). Eq(4) yields P(V_d/D_d > K' R^{1+α})≤C'e^{-c'dR}, so sup_{d≥d0} E(V_d/D_d)^q<∞ for every q>0 by layer cake. All normalized f_{k−1} ≤ (V_d/D_d)^k are uniformly integrable to any fixed higher power. This bounds exceptional events, not merely typical finite rank. For subsequent cone proof take R=1, N=n and event A_d that P_m has inner radius and every rank>N strictly inside. N is polynomial d, A_d probability 1−O(e^{-cd}). Gaussian support of P_N then certifies actual P_d face for any strict witness among first N, since all later points strictly interior P_N.

## 3. Conditional face cone and one-sided kinematic estimate

Conditional on all S_i, r_i=S_i^{-1/α} deterministic, and A=[G_1,...,G_N] is d×N iid Gaussian. For fixed k-subset I⊂[N], define closed convex polyhedral cone C_I⊂R^N by
 r_i z_i=s for every i∈I, s≥0, and r_l z_l≤s for l∉I.
Its relative interior is precisely the same equalities but s>0 and all unselected inequalities strict: take s=1, z_i=1/r_i for selected, z_l=0 otherwise, giving strict feasible point in equality subspace. If rowspace L=range(A^T) intersects ri C_I, writing z=A^T w gives supporting hyperplane w·X=s>0 exactly containing selected and no other of first N. Since selected k≤d are affinely independent a.s., their hull is a (k−1)-face. On A_d it is a face of full P_d.

We use standard cone alternative: if C_I^∘∩L^⊥={0}, then ri C_I∩L is nonempty. For explicit proof, C_I polyhedral, hence its orthogonal projection to L^⊥ is closed convex cone (classical linear-image theorem for polyhedral cones, e.g. by Fourier–Motzkin elimination). Its polar in L^⊥ is C_I^∘∩L^⊥={0}, hence projection is all L^⊥ by bipolarity. For z0∈ri C_I, choose z1∈C_I with projection −projection z0. Then z0+z1∈L∩ri C_I: equality constraints add, all homogeneous strict inequalities for z0 remain strict after adding nonstrict ones. In particular selected support s>0, excluding zero. No reliance on interior of lower-dimensional cone.

For a deterministic closed convex cone B⊂R^N, statistical dimension δ(B)=E||Proj_B g||², g standard R^N Gaussian. Moreau decomposition gives δ(C_I^∘)=E dist²(g,C_I). The prior approximate kinematic theorem of Amelunxen–Lotz–McCoy–Tropp, *Living on the edge: Phase transitions in convex programs with random data*, arXiv:1303.6672, Info. Inference3 (2014),224–294, direct https://arxiv.org/pdf/1303.6672 physical pp24–25, Theorems6.1,7.1, implies
 P(B∩L^⊥≠{0}) ≤4 exp(−λ²/[8(min(δ(B),N−δ(B))+λ)])
 whenever d≥δ(B)+λ, λ>0.
Here L^⊥ is a Haar (N−d)-subspace conditional on S because A iid Gaussian, full row rank a.s. Crucially use intrinsic transition width min(δ,N−δ), not ambient N: for δ≤(1−ζ)d choose λ=ζd, giving ≤4 exp(−ζ²d/8). This also follows from Gordon's escape-through-mesh using Gaussian width≤√δ. ALMT theorem exact finite cone input prior. Thus δ(C_I^∘)≤(1−ζ)d implies every fixed selected tuple strict supporting witness with ≥1−4e^{-ζ²d/8} probability conditional on S. No independence between tuple events required; union bound over polynomial N^k will suffice.

## 4. Exact rank threshold from a scalar trial

For g∼N(0,I_N), Euclidean distance to C_I is minimized by choosing s≥0, setting selected z_i=s/r_i and other z_l=min(g_l,s/r_l). Thus
 δ(C_I^∘)=E min_{s≥0}{Σ_{i∈I}(g_i−s/r_i)²+Σ_{l∉I}(g_l−s/r_l)_+²}
 ≤ k+s² Σ_{i∈I} S_i^{2/α}+Σ_{l=1}^N h(s S_l^{1/α}),
where h(a)=E(G−a)_+² for a≥0. We need only an upper trial bound, never an invalid exchange of E and min. Fix u>0 and s=u d^{-1/α}. For a common infinite arrival sequence S_i, S_i/i→1 a.s. As d→∞,
 (1/d) Σ_{l=1}^N h(u (S_l/d)^{1/α}) → ∫_0∞h(u x^{1/α})dx=A_α u^{-α}.
Indeed on any compact interval x∈[ε,M], S_l/l→1 uniformly for l≥εd and h continuous; ordinary Riemann sums. Initial l<εd bounded by εh(0). Far l>Md, for sufficiently large d a.s. S_l≥l/2, h(a) ≤ E[G² 1_{G>a}] ≤ C e^{-a²/4} for a≥0. Thus tails bounded by integrable decaying Riemann sums, M→∞. N/d→∞. Constants
 A_α= ∫_0∞ E(G−x^{1/α})_+² dx
 = E(G_+)^{α+2} ∫_0^1(1-y^{1/α})²dy 
 = 2 E(G_+)^{α+2}/[(α+1)(α+2)]
 = 2 M_α/(α+2),
using Tonelli, scaling x=G^α y for G>0, and Gaussian integration recurrence E G_+^{α+2}=(α+1)E G_+^α.

Write x_i=i/D_d for selected ranks. Since d^{-1}s² S_i^{2/α}=u² (S_i/D_d)^{2/α}, for ranks with x_i≤K_0 fixed we have uniformly S_i/D_d−i/D_d→0 a.s.: S_i−i=o(i) as i→∞, finitely many small i contribute o(1). Continuity of nonnegative power on compact interval yields uniform convergence of the selected quadratic cost to u²Σ x_i^{2/α} (k fixed). Thus for such I,
 δ(C_I^∘)/d ≤u² Σ x_i^{2/α}+A_α u^{-α}+o(1),
where o(1) a.s. uniform over all I in the bounded rank region, on the coupled arrival sequence. Explicit trial u_* = M_α^{1/α} satisfies A_α u_*^{-α}=2/(α+2) and u_*² b_α=α/(α+2). In fact it minimizes at threshold b_α, but not needed. For any fixed ε∈(0,b_α), all tuples with Σ x_i^{2/α}≤b_α−ε have δ/d≤1−ζ for all sufficiently large d a.s. on arrivals, where ζ=u_*² ε/2>0. K_0 finite because each x_i bounded by threshold; N/D_d≥K chosen large enough to contain these ranks for all d, increasing K in (4) if necessary. Conditional bad event for any such tuple ≤4 N^k exp(−ζ²d/8)→0. Integrate over S by DCT using the a.s. eventual bound; no assumption on convergence rate arrival LLN required. Intersect A_d with probability→1. Therefore with probability tending to 1, EVERY tuple in deterministic shrunken rank body is a face of full P_d. This includes small indices and no lower cutoff needed. Dimension k=1 allowed; eventual d≥k.

## 5. Prior expectation identity saturates the lower body

By elementary Riemann sums and measure-zero equality/diagonal boundaries,
 |K_d|/D_d^k→c_{α,k}, and shrinking b_α by ε changes limit continuously. Volume of nonnegative body with Σ x_i^{2/α}≤b_α: put y_i=x_i^{2/α}; Jacobian (α/2)^k Π y_i^{α/2−1}, integrate over simplex, yielding b_α^{αk/2} Γ(1+α/2)^k/Γ(1+αk/2). Ordered tuples divide by k!. The body and diagonal boundaries have zero volume, including axes, via Fubini or coordinate monotone graph. Exact same count for shrunken body. It follows from §4 that E |K_d\F_d|/D_d^k→0: for each ε the loss inside shrunken body is bounded by its deterministic count times failure probability, outside shrink count tends to volume difference→0 as ε↓0.

Source Theorem1.5 gives
 E f_{k−1}(conv Π_{d,α})/D_d^k→ [1/(k!Γ(1+αk/2))] [α√π Γ(α/2)/(Γ((α+1)/2)(2+4/α)^{α/2})]^k.
Direct algebra using Gaussian M_α reveals
 b_α^{α/2} Γ(1+α/2)= [α/(α+2)]^{α/2} Γ(1+α/2)/M_α
 = α√π Γ(α/2)/(Γ((α+1)/2)(2+4/α)^{α/2}).
Thus the deterministic rank body has EXACT same count coefficient as source mean. Because conditional Gaussian representation has same face counts as source,
 E |F_d\K_d|/D_d^k = [Ef_{k−1}−|K_d|+E|K_d\F_d|]/D_d^k→0.
This is the key saturation: no upper cone threshold, second moments of f-vector, or pair independence needed to prove concentration. Both errors tend to zero in L¹ and in probability. All higher moments normalized |F_d Δ K_d| bounded uniformly by sum of normalized deterministic K_d count and (V_d/D_d)^k via (4). Uniform integrability at every requested p upgrades to L^p convergence of difference. Equation(1), face measure test convergence by total variation difference plus Riemann sums, and Eq(2) follow. In particular expected variance relative to d^{2k(1+α/2)} vanishes. Quotient convergence Eq(3) since c_{α,1}>0, and ratio in [0,1]. For k≥2, Γ(1+α/2)^k < Γ(1+kα/2) by strict convexity of log Γ and Γ(1)=1 (or integrate monotone digamma), hence limit strictly between zero and one. All-vertices k-neighborliness means ratio1, so P(condition)→0. At α=1 ratio exactly p_k of source. There are almost surely ≥d+1 vertices, so conditional ratio defined eventually d≥k.

## 6. Actual radial rank (optional transfer, not needed for source concentration)

The pre-Gaussian label law (1) already gives exact geometric interpretation of p_k. It can also transfer to ranks of true norms of X_i, as follows. On polynomial indices i≤N, uniform ||G_i||/√d→1 in probability by chi-square concentration and union bound (for any fixed tolerance failure ≤N e^{-cd}). Arrival LLN implies uniformly S_i/D_d−i/D_d→0 for i≤N since N/D_d fixed. For i/D_d in any compact interval [a,M] with a>0 and M<N/D_d, the actual scaled norms ||X_i||/(√d D_d^{-1/α}) are uniformly close in probability to (i/D_d)^−1/α. More generally for any fixed ε>0, all indices j whose j/D_d is at least ε above i/D_d have strictly smaller norm, and all at least ε below have larger norm, uniformly i/D_d∈[a,M] and j≤N on high-prob event. For j near zero use monotonic S_j≤S_{floor(aD_d/2)} and uniform Gaussian norms; same strict comparison away from boundary. Choose N cutoff (increase constant K in §2) enough that ensuing tail outside N not just interior but smaller in norm than the smallest considered rank: with R=1, tail bound can make max_i>N ||X_i|| ≤c d^{-1/α}/2 by taking K large, where c<M^{-1/α} chosen fixed. This follows same chi sum replacing inner radius by c fixed d^{-1/α}; polynomial-size union valid. Thus actual ordinal rank i' of each such pre-Gaussian index satisfies |i'/D_d−i/D_d|≤2ε for all considered i simultaneously with probability→1. Norm ties probability zero. To pass bounded continuous test functions, restrict tuples to compact x_i≥a, upper bound M covering K_{α,k}; discarded count normalized vanishes in probability as a↓0 by (1), volume near axes and error. Uniform continuity on enlarged compact gives same limiting index measure with actual ranks, after sorting: sorting coordinates is sup-norm 1-Lipschitz. For the stronger actual ordinal rank symmetric-difference law, the permutation of labels maps every good tuple inside compact a≤x_i≤M except those within O(ε) of boundary of K to same membership (all actual-rank distances small). Tuples of K with actual coordinates near axes/outside this compact can be bounded by deterministic count in a boundary strip, and image set size equals K count; hence its difference from deterministic actual-rank body is o(D_d^k) in probability. Using (1) and bijective rank permutation yields actual-rank symmetric difference law. Uniform moments preserved since counts unchanged. This optional transfer is included for clarity; core proof §2–5 independent of it.

## 7. Prior and scope

Source direct Theorem1.5 expectation is essential, not re-proved or claimed new. ALMT conic statistical dimension and Gaussian kernel transition prior, elementary marked PPP mapping, Chernoff and convex cone separation classical. Source arXiv2110.08201, indexed current author page, conventional exact source/neighborliness/Poisson zero cell concentration queries returned source and adjacent recent high-dimensional Poisson–Voronoi shape papers (different model), not matching solution to Eq1.10 or Conj1.9. Exact live GitHub code search for source ID 2110.08201 returned zero, latest main queried around 21:30 UTC, prior-gate provisional; specialist AI archives incomplete. No established first priority, external review, or accepted status. This solves specific concentration part of Open question1.8, and Conjecture1.9 (plus non-neighborliness and all fixed k,α extension) after two independent cold mathematical audits. Does NOT give exact leading variance asymptotics asked in first sentence of Q1.8, growing face dimension law, solid angle question1.3, or typical-cell LDP1.12. The original source zero-cell case α=1 is by polarity, while volume-biased typical-cell is not same law.