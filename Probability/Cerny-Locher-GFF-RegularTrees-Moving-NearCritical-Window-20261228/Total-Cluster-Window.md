# Full near-critical total cluster size law for the regular-tree GFF: tempered three-halves rare density, infinite-cluster atom, and finite-cluster moments

Two independent mathematical audits passed; same-program companion. Antecedent exact22435B Generation-Window.md covers moving finite-generation survival and type measures. This companion treats total progeny and uses its uniform spectral facts only.

## 1. Source, model, new theorem

Jiří Černý and Ramon Locher, *Critical and near-critical level-set percolation of the Gaussian free field on regular trees*, Ann IHP61(2025)746–767, arXiv2302.02753, https://arxiv.org/pdf/2302.02753, Thm2.3 critical total cluster tail and Thm2.6 first-order supercritical infinite survival. Their *Scaling limits for the critical level-set percolation of the Gaussian free field on regular trees*, arXiv2510.14786, https://arxiv.org/pdf/2510.14786, Thm2.1–2.3 fixed-critical generation survival, Yaglom and CRT. Original critical cluster nonpercolation, exact critical total-size tail, Perron bifurcation and infinite-horizon nearcritical priority credited. Finite-type Galton–Watson total progeny and Brownian hitting-time inverse Gaussian law classical; new provisional scope is full moving total-size crossover for this unbounded Gaussian type branching model, both phases, including all finite-size moment orders. No coefficient-level local limit on individual integer total sizes claimed.

Use d≥2, ν=N(0,d/(d−1)), P reversible OU transition x→x/d+N(0,(d+1)/d), L_h=d1_[h,∞)P1_[h,∞). On forward tree each vertex d potential children, independent conditional types, killed below h. Root of full tree has d+1 children instead. Let λ_h simple Perron norm, χ_h positive unit L² eigenfunction, h* unique λ=1, χ=χ_h*, a=⟨1,χ⟩>0, c=(d−1)/(2d)⟨χ³,1⟩>0, K=χ(h*)²ρν(h*) (antecedent proof also K/c matches source Thm2.6 C2). Let n(λ_{h_n}−1)→b∈R, equivalently n(h*−h_n)→b/K. Total cardinality S_h includes root if retained, and ∞ if infinite cluster; root below h gives S=0. Write S_n=S_{h_n}.

For roots x_n→x≥h* with x_n≥h_n eventually, set C_root=χ(x); for unconditional ν root set C_root=a. For full tree multiply C_root by (d+1)/d. All following limits use these constants; fixed x<h* eventually killed and exact boundary x=h* requires admissibility as stated.

For s>0,
 n E(1−e^{−s S_n/n²})→C_root U_b(s),
 U_b(s)=(b+√(b²+4ca s))/(2c),                               (1)
convention e^-∞=0. As locally finite rare measures on (0,∞] (away from zero),
 n Law(S_n/n²) ⇒ C_root [ (b_+/c)δ_∞ + (√(a/c)/(2√π)) t^-3/2 e^{-b²t/(4ca)}dt ],       (2)
vague on compact sets bounded away from0, embedding infinity as endpoint. Consequently for every t>0,
 n P(S_n>t n²)→C_root [b_+/c + (√(a/c)/(2√π))∫_t∞ r^-3/2e^{-b²r/(4ca)}dr].
Moreover nP(S_n=∞)→C_root b_+/c (exact infinite atom separately), so same finite tail limit without atom. At b=0 this reproduces exact critical source constant C_root√(a/(π c)) for sqrt-tail at scaled t, or uniform critical-window equivalent, not first critical result. At b>0 infinite atom is existing prior 2025 first-order survival, not new.

For b≠0, all p>0 finite-cluster moments have complete phase:
 - If p>1/2,
 n^{1−2p} E[S_n^p; S_n<∞] → C_root (√(a/c)/(2√π)) Γ(p−1/2) (4ca/b²)^{p−1/2}.         (3)
 - If p=1/2,
 E[√S_n; S_n<∞]/log n → C_root √(a/(π c)).                  (4)
 - If 0<p<1/2, E[S_n^p; S_n<∞]→E[S_{h*}^p] for stationary ν or fixed admissible root, more generally moving root x_n→x≥h*, x_n≥h_n, with critical same root convention. Full-root same (root always considered retained at critical x≥h*).
When b=0, (2) still exact; for p>1/2 the corresponding normalized rare finite moment diverges (possibly infinite already). No universal p=1/2 `log n` upper in b=0 since true distance from critical may be much smaller or exactly zero. For p<1/2 ordinary convergence holds even b=0 by a uniform tail argument below using actual spectral distance. No statement about moments of infinite clusters (excluded); no local PMF or total-size-conditioned genealogy.

## 2. Uniform operator toolkit (from antecedent, cited and checked)

As h→h*, L_h compact selfadjoint operator norm converges by HS kernel dominated convergence. Positive χ_h→χ in all finite L^p (hypercontractive bootstrap and simple eigenprojection), λ_h→1, Q_h complement with ||L_h Q_h||₂≤γ<1 uniformly. χ_h increasing on [h,∞) by iterating monotone positive initial indicator, so χ_h≥m>0 there uniformly near critical (boundary value χ_h(h)=dPχ_h(h)/λ_h→χ(h*)). Pointwise evaluation |L_hf(x)|≤C_J||f||₂ uniformly x within any compact J∩[h,∞). Hypercontractivity L²→L^5 and L²→L^{2d}; as usual source Prop3.2. For 0≤u≤1 supported above h, z=L_h u≤d pointwise and
 F_h(u)=1−(1−L_hu/d)^d=z−a_d z²+O(z³), a_d=(d−1)/(2d).
Uniform z−F≥c_d z²; ||F−Lu||₂≤C||u||₂². For α=⟨χ_h,u⟩, w=Q_hu, scalar quadratic expansion
 ⟨χ_h,F_h(u)⟩=λα−c_h α²+O(||u||₂³+α||w||₂+||w||₂²),
 c_h=a_d λ_h² ⟨χ_h³⟩→c.
By weighted Jensen ⟨χ_h,F_h(u)⟩≤λα−c0 α², uniform positive c0. All claims from elementary Taylor and Gaussian hypercontractivity described in 22435B proof.

## 3. Fixed-point total Laplace transform and scalar reduction

For r>0, u_{h,r}(x)=E_x[1−e^{-r S_h}] is in [0,1], support [h,∞). Exact branching recurrence (independent child subtrees):
 u=1_support (1−e^-r (1−L_hu/d)^d)
   = e^-r F_h(u)+(1−e^-r)1_support.                         (5)
For infinite size e^-r S=0, same recursion holds by monotone limit over finite depth truncation. Pair (5) with positive χ_h; set α,w as above, a_h=⟨χ_h,1⟩→a.
 α≤ e^-r(λα−c0 α²)+(1−e^-r)a_h.
For 0<r≤1 this implies c' α²≤(λ−1)_+ α+r, hence α≤C[(λ−1)_++√r]. Also χ_h≥m and 0≤u≤1 give ||u||₂²≤C α. Complement contraction from (5):
 ||w||₂ ≤γ||w||₂+C||u||₂²+Cr,
so ||w||₂=O(α+r), and ||u||₂≤C(α+r). Applying the same bound again improves ||w||₂=O((α+r)²+r). These are exact inequalities for each solution; no appeal to uniqueness or stability of fixed points. In particular r=s/n², n(λ−1)→b, gives α=O_s(1/n), ||u||₂=O_s(n^-1), ||w||₂=O_s(n^-2). Scalar expansion of (5):
 0=(λ−1)α−c_hα²+a_h r+O(n^-3)
uniform fixed s, since multiplication e^-r differs from1 by O(n^-2). Therefore c(nα)²−b(nα)−a s→0. Because α≥0 and s>0, positive root unique (other negative), and bounded nα converges to U_b(s). Thus n u→χ U_b(s) in L². Pointwise compact moving roots via (5) and bounded evaluation of L_h plus quadratic pointwise error O(n^-2). Stationary root via integrate L². Full initial root instead d+1 exponent, (5) root evaluation becomes 1−e^-r(1−L_hu/d)^{d+1}; factor (d+1)/d on leading n u, root contribution r negligible, quadratic ||Lu||_4² bounded, proving same limit with factor. This proves (1).

Infinite-cluster survival η_h=P(S_h=∞), exact η=F_h(η). If λ≤1, no infinite cluster by Černý–Locher critical nonpercolation and monotonicity. For λ>1 near critical, same estimates with r=0 give α≤C(λ−1), ||η||₂=O(λ−1), w=O((λ−1)²). Need α order lower to select nonzero root: source Thm2.6 gives ⟨χ_h,η_h⟩∼(λ−1)/c, since their L^{2−ε} convergence and χ_h bounded L^p, physical derivative K/c constant. Alternatively from ||u||₂≤Cα (r=0) and w=O(α²), exact scalar 0=(λ−1)α−c_hα²+O(α³) with α>0 because supercritical has positive survival; divide by α and obtain α∼(λ−1)/c without needing prior except nonzero survival established by Sznitman. Thus n η→χ b_+/c in L² and pointwise moving allowed root; same full-root factor, stationarity. This reproves known source first-order infinite survival in spectral coordinates, no priority claim. We will use uniform η∼(λ−1)_+ χ/c and complement O((λ−1)^2) for supercritical tilted moments.

## 4. Rare measure convergence, finite tail, critical match

For compactified z∈[0,∞], define finite measures m_n(dz)= n (1−e^-z) Law(S_n/n²)(dz), zero at z=0, positive weight1 at∞. By (1) total mass→C_root U_b(1). For s>0,
 ∫ [(1−e^-s z)/(1−e^-z)] m_n(dz)→C_root U_b(s),
where ratio extended continuously to z=0 by s and z=∞ by1. Compactness gives subsequential weak limits. These tests determine unique finite measure: for integer s=k≥1 ratio=1+e^-z+...+e^{-(k−1)z}; differences give all moments of variable e^-z on [0,1], polynomials dense. Candidate finite measure m(dz)=(1−e^-z)×R(dz), with R as RHS of (2). Direct integral identity
 ∫₀∞ (1−e^-s t) t^-3/2 e^-k t dt =2√π(√(k+s)−√k), k≥0, s>0
(from integrating derivative in s, valid by monotone convergence), shows its transform C_root[b_+/c+(√(a/c))(√(b²/(4ca)+s)−|b|/(2√(ca)))]=C_root U_b(s). At ∞ ratio1, at 0 no atom. Thus m_n weak→m, divide by weight bounded away0 on each z≥t>0 to get desired vague (2) and total tail for continuous threshold t>0 including∞. Separately infinite atom convergence from §3 subtracts to give finite tail (and rules out spurious mass escape to ∞ in supercritical limit). This applies if b=0 with infinite atom zero. At b=0 t-tail =C_root√(a/(π c))/√t, matching Černý–Locher critical Thm2.3.

Uniform bound for all root conventions and h near h*: for any u≥1 integer/real size cutoff R, choose r=1/R; from §3 ||u_{h,r}||₂≤C[(λ−1)_++R^-1/2+r], pointwise via (5) same. Since on S≥R, deficit≥1−e^-1, obtain
 P(S_h≥R)≤C[(λ_h−1)_++R^-1/2].                            (6)
For full root use union/degree factor or exact recursion, and stationary by integration. Constants uniform on compact allowable root parameters. In particular n P(S_n≥t n²)≤C(1+t^-1/2) for all t>0, large n (if t n²<1 use n≤t^-1/2). Needed at small t for moments.

## 5. Uniform exponential moment of finite-cluster S/n² for b≠0

Prove for any sequence n(λ−1)→b≠0, some fixed s0>0 and constant C,
 n E[(e^{s0 S_n/n²}−1); S_n<∞]≤C,                           (7)
all sufficiently large n. For moving compact root or stationary/full analog, constants may depend on root bound and b. This provides uniform large-t tail for the finite part of rare measure, essential because weak rare law alone cannot transfer moments. We prove existence of exponential moment by monotone truncated-depth iteration, not assuming analytic continuation.

First b<0, eventually subcritical finite cluster a.s. Define g_k(x)=E_x[e^{r S_h^{(≤k)}}−1], finite depth partial total with r=s0/n², support≥h. Initialize g_-1=0 and iterate
 G(g)=1_support[e^r (1+L_hg/d)^d−1].
Nonnegative monotone, g_k increases, and by monotone convergence limit g=E(e^{rS}−1) possibly infinite. For g∈L² nonnegative with ||g||₂≤R0/n, expansion using L²→L^{2d} controls polynomial of terms degree≤d,
 ||G(g)||₂≤λ ||g||₂+C||g||₂²+C r
(λ bound absorbs e^r correction into Cr and higher terms small). Since λ≤1−|b|/(2n) eventually, choose R0>0 small with C R0²≤|b|R0/8, then s0>0 small with C s0≤|b|R0/8. Radius R0/n invariant: λ R0/n+C R0²/n²+Cs0/n²≤ R0/n. Starting0 all finite-depth iterates fit, hence monotone g finite a.e. and ||g||₂≤R0/n by Fatou. Pointwise exact branching recursion and L_h evaluation bound g(x)≤C_J/n, stationary integrate L², full root analogous degree d+1 polynomial at pointwise eval or stationary use Gaussian L²→L^{d²+1} for Lg; here degree d+1≤d²+1, L¹ product integrability enough. This proves (7).

Supercritical b>0: finite-cluster tilt needs actual extinction event, not naïve using negative b in original process. Put η=P_x(S=∞), supported above h; extinction probability q_ext=1−η including below-h types. On retained support q_ext=(1−L_hη/d)^d. For g_k(x)=E_x[(e^{r S_h^{(≤k)}}−1); S_h<∞], initialize0. Conditional child extinction events independent, so
 G_η(g)=1_support [ e^r (1−L_hη/d+L_hg/d)^d − (1−L_hη/d)^d],               (8)
exact recursion using finite-depth total and eventual extinction. All g_k nonnegative increasing, limit desired finite-part exponential moment. The linearization of (8) is T_h g=B_h L_hg, B_h=(1−L_hη/d)^{d−1} on support; injection O(r) plus nonlinear remainder O(||g||₂²+r||g||₂) in L², uniformly η in [0,1], factor bounded. More precisely G_η(g)=L_hg+(B_h−1)L_hg+R_g, ||R_g||₂≤C(||g||₂²+r) for ||g||₂ small. From §3 ||η||₂=O(1/n), η=(b/(cn)+o(1/n))χ_h+w_η, ||w_η||₂=O(n^-2). By hypercontractivity ||B_h−1||₄≤C||L_hη||₄=O(1/n), and
 ||(B_h−1)L_hg||₂≤C/n ||g||₂.                               (9)
Projection of linear part on χ_h is
 ⟨χ_h,T_h χ_h⟩ = λ + λ∫χ_h²(B_h−1)dν
 = λ−λ(d−1)/d ∫χ_h² L_hη dν +O(n^-2)
 = 1−b/n+o(n^-1).                                          (10)
Here polynomial remainder in B bounded by C(Lη)^2, integrate with χ_h² via uniform L^4 or higher and L^4 of Lη; leading ∫χ_h²Lη=(b/(cn)+o(n^-1))λ⟨χ_h³⟩+O(n^-2), coefficient (d−1)/d⟨χ³⟩=2c, so correction 2b/n. λ=1+b/n+o. For g=αχ_h+w, α≥0, then from (8)–(10)
 α_new≤(1−b/(2n))α + C||w||₂/n + C(||g||₂²+r),
 ||w_new||₂≤γ||w||₂ + C||g||₂/n + C(||g||₂²+r).              (11)
This avoids needing an unproved norm contraction for nonsymmetric T_h. Choose R0 small such that C(2R0)^2<bR0/8, then s0 small such that Cs0<bR0/8. Choose D finite large depending R0,s0 with (1−γ)D≥C(2R0+4R0²+s0)+1. For n large enough, invariant box
 0≤α≤R0/n, ||w||₂≤D/n².
Indeed ||g||₂≤R0/n+D/n²≤2R0/n. In complement (11) bounds ≤γD/n²+C(2R0+4R0²+s0)/n²≤D/n². In scalar bound, maximum contribution from first term (1−b/(2n))R0/n plus C D/n³ and C(4R0²+s0)/n² ≤R0/n for large n by smallness. Start g=0, exact map monotone and positivity, so all iterates have these bounds, monotone limit finite and L²≤C/n. Pointwise and full/stationary root evaluation same as subcritical: root formula(8) uses d+1 exponent to convert subtree g with original mean L_h/d; difference polynomial in g, bounded factors 1−Lη/d≤1, leading C/n and higher integrable by L²→L^{d²+1}. This proves (7) for b>0.

## 6. Complete finite-cluster moment phases

For b≠0, (7) gives for t>0
 n P(S_n>n²t, S_n<∞) ≤ C/(e^{s0 t}−1).
Combined near-zero (6), bound by C(1+t^-1/2) for t≤1, Ce^-s0t for t≥1 (adjust constants). By layer-cake for nonnegative finite-size powers and tail convergence (2), for p>1/2 dominated integration against p t^{p−1}dt (integrable near0 and∞) gives finite rare moment convergence; integral of density in (2) yields (3). For b=0 and p>1/2 Fatou on bounded t intervals gives divergence since limit density t^-3/2 with no tempering. Infinite atom separately removed using nη→0.

For p=1/2,b≠0, write Acrit=C_root√(a/(π c)). For every sequence m=m(n)→∞ with m/n→0, n-index h_n satisfies m(λ_h−1)→0, so (2) applied with normalization m instead of n gives
 m P(S_{h_n}>m², S_{h_n}<∞)→Acrit.
Here infinite atom removed, and root conventions identical. This implies uniform intermediate-scale equivalent P(S_n>R,S_n finite)~Acrit R^-1/2 whenever R→∞ and R/n²→0, by take m=√R or integer floor with threshold R/m²→1 and squeeze continuity in t. Explicit quantifier: for any ε>0 choose M large and δ>0 small such that for sufficiently large n, for all M≤R≤δ n² ratio √R P(S_n>R,finite) lies within ε of Acrit; otherwise build diagonal n_j,M_j→∞,δ_j→0 contradictory to sequential property. Then layer-cake
 E[√S_n;finite]=(1/2)∫₀∞ R^-1/2 P(S_n>R,finite)dR.
On [M,δn²] integral between (Acrit±ε)/2 × log(δn²/M), giving coefficient Acrit log n. Below M bounded contribution O(√M). Above δn² use scaled finite tail bound (7) to obtain ≤(C/2)∫_δ∞ t^-1/2/(e^{s0t}−1)dt finite constant depending δ. Divide by log n and send ε→0, proving (4).

For p<1/2, need ordinary UI even b=0. Uniform finite-tail bound over levels h in some neighborhood of h*:
 P(S_h>R,S_h<∞)≤C/√R for R≥1.                             (12)
For λ≤1 (h≥h*), immediate from (6) (regardless exact equality). For h>supercritical in eigenvalue sense λ>1 near1, let ε_h=λ−1>0, n_h=⌈1/ε_h⌉. Then n_h(λ−1)→1 as h→h* from below. The proof of (7) with b=1 gives uniform constants along all such h eventually (all operator estimates uniform, or sequential contradiction if constants fail). For R≤n_h², (6) ≤C(ε_h+R^-1/2)≤C'/√R; for R≥n_h², finite moment bound (7) at n_h yields C/n_h exp(−s0 R/n_h²)≤C'/√R because sqrt(t)e^-s0 t bounded. This proves (12) for all h sufficiently close critical, all R≥1. Same argument can be used for stationary/full roots and compact admissible deterministic roots. Thus powers p<1/2 uniformly integrable via (12) tail integration.

Finally couple GFF across h by the same Gaussian field, stationary or fixed root. At critical h* cluster finite a.s. by prior, all finitely many non-root vertices in that cluster and its outer neighbor frontier have field values distinct from threshold a.s. Thus for sufficiently close levels h_n, the same finite cluster is retained and every frontier neighbor remains excluded; exact eventual equality on each sample. If root x_n→x and x≥h*, x_n≥h_n, couple children noises identically; each non-root type along descendants changes continuously by factor d^-depth (x_n−x), and same finite cluster/frontier margin argument works. Root at x=h* stays retained by assumed x_n≥h_n. Consequently S_n→S_{h*} finite a.s. and 1_finite eventual1. Uniform tail (12) gives moment convergence p<1/2, including b=0. This covers true finite-cluster powers only.

## 7. Prior, interpretation and limits

Critical total-tail exponent/constant and supercritical infinite atom match Černý–Locher 2302.02753 exactly; moving finite-cluster size rare measure and moment crossover above are broader. Feller excursion integrated mass classical has same inverse-Gaussian Lévy measure; no novelty claimed for that law in isolation. Here derive it directly from exact Gaussian type branching recursion, not by assuming process convergence or area under the generation FDD. Uniform finite-cluster exponential tilt in supercritical phase needs the actual extinction-conditioned fixed-point (8), including spectral eigenvalue flip; this is distinct from prior fixed-supercritical exponential moments or critical results. Standard subcritical branching mgf argument and finite-type nearcritical prior credited. Source and direct exact priority gate recorded in antecedent 22435B: WRS13,941 versions/101,186 pages exact source IDs and Locher Gaussian free field all zero; Diderot330, Luminary807 same zero; internal repo exact IDs/author zero. Current author 2026 Basel thesis covered critical total-size and infinite-horizon nearcritical only. Conventional exact nearcritical total-size cutoff searches to be repeated separately before release. No proof individual mass function asymptotics at each integer size, moving conditional CRT, finite-graph window, or unrestricted high moments without conditioning on finite cluster.
