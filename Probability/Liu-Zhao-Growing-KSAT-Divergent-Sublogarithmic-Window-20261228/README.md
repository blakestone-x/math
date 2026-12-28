# Random growing-K-SAT just below logarithmic width: exact shifted critical window and Gaussian-marked Poisson cubes

Two independent mathematical audits passed. This is NOT the first resolution of Liu–Zhao's finite-positive boundary open question. Their arXiv:2611.36117v1 https://arxiv.org/html/2611.36117v1 §6.2 asks for the law of X at a_N=N2^-K→a∈(0,∞) and bounded mean λ_N→λ. The Omega Institute/trureturing already has a Dec1 2026 exact theorem for that question, maximal cubes, independent Poisson marks ν_d=λ e^-a a^d/(2^d d!), all moments and TV: https://the-omega-institute.github.io/trureturing-mdbook/Problems/liu-zhao-2026-random-ksat-boundary-law.html , issue https://github.com/the-omega-institute/trureturing/issues/37191 . We independently rediscovered the same central-root mechanism before finding this prior; it is credited explicitly, including the entire finite-a method. The new scope here is divergent a with shifted, diverging mean, not the finite boundary. Coja-Oghlan–Panagiotou, https://arxiv.org/abs/1310.2728 proves prior large-fixed-K asymptotic threshold 2^K ln2−(1+ln2)/2+o_K(1) in the iterated limit; Ding–Sly–Sun arXiv1411.0650 establishes actual fixed-large-K density threshold. No first claim to this second-order coefficient. This theorem proves simultaneous growing-width sharp distribution window and marked cluster statistics, beyond that iterated-limit density result. Source ensemble exact: K distinct variables uniformly sampled in each independent indexed clause, independent uniform signs, repeated clauses allowed.

## 1. Theorem

Let n→∞ through any increasing integers, K=K(n), p=2^-K, q=1−p, a=np, λ_n=2^n q^M. Suppose
 a→∞, a=o(log n), λ_n exp(−a/2)→θ∈(0,∞).                 (1)
Equivalently K=log₂n−log₂a and
 M=n(2^K ln2−(1+ln2)/2)−2^K log θ+o(2^K).             (2)
Let X_n be the number of satisfying assignments. With probability 1−o(1), every connected component of the graph joining solutions at Hamming distance one is a coordinate cube, distinctly separated by Hamming distance n/2+o(n). Let C_n count components and let d_j be their dimensions in arbitrary order. Then the finite point measure
 Ξ_n=Σ_{j≤C_n} δ_{(d_j−a/2)/√(a/2)}
converges weakly in law to a Poisson point process on R of finite intensity θ times standard normal distribution. In particular C_n⇒Pois(θ), P(SAT)→1−e^-θ, actual component-mark count vectors on finitely many disjoint continuity sets converge jointly to independent Poisson variables. Conditional on SAT,
 (log₂ X_n−a/2)/√(a/2) ⇒ max of a Pois(θ) number of iid N(0,1) marks, conditioned count≥1.
Equivalently for x∈R the limiting conditional CDF is
 [exp(−θ(1−Φ(x)))−exp(−θ)]/(1−exp(−θ)).
The unconditional extended-log version taking log₂0=−∞ has CDF exp(−θ(1−Φ(x))). Ordinary uniqueness probability→0 since cube dimensions diverge on each nonempty component. By monotone clause addition the SAT probability tends to 0 or 1 whenever λ_n e^-a/2→0 or ∞ respectively, for the same a→∞, a=o(log n), even if λ_n not of subpolynomial order there. These are distribution/statistical conclusions, not convergence of ordinary solution-count moments in the growing regime.

In fact the proof also recovers the finite-positive a theorem (without its all actual moments strengthening), but that is exact prior above and not claimed here.

## 2. Scales and central tuple law

Write c=ln2, L=−ln q. From (1),
 Mp=nc+O(a+1), Mp/q=nc+O(a+1), Mp²=O(a), K=O(log n), p=n^-1+o(1), λ_n=n^{o(1)}.
Here and below n^{o(1)} can absorb fixed powers of log n and e^{C_r a}; constants r fixed independently of n. Expanding L=p+p²/2+O(p³) and M L=nc−a/2−log θ+o(1) gives (2) because n p²=o(1) and a p=o(1).

For fixed small α>0 choose Δ=n^{1−α}, inner central band |h−n/2|≤Δ/2 and outer band |h−n/2|≤Δ. Set R=floor(n/K³), H=ceil(log n). Use α<.01, and below fixed b=1/32. For either central band and any fixed number r of deterministic distinct roots with every pair distance central, condition them all to be solutions. Independent clauses then remain independent, each conditioned to pass all r. Write s_r for one-slot pass probability. For any two roots distance h, one-slot joint failure =p ρ(h), ρ(h)=binom(n−h,K)/binom(n,K). Uniformly central, ρ(h)=p[1+O(K n^-α+K²/n)] by product expansion of hypergeometric ratio. Three binary roots have common agreement set size n−(h12+h13+h23)/2=n/4+O(Δ); their joint failure ≤p(1/4+O(n^-α))^K=O(p³). Larger joint failures bounded by triple. Hence
 s_r=q^r+O_r(p² K n^-α+p²K²/n+p³),
 P(all r roots solve)=s_r^M=q^{rM}(1+O(n^-α+o(1)))       (3)
uniformly, because Mp²=O(a)=n^{o1}. The notation O(n^-α+o(1)) in this note means exponent −α+o(1), not additive o(1).

## 3. Quantitative conditional shell bounds

For test assignment τ, put h_i=d(τ,σ_i), h=min_i h_i, i a nearest root. The single-slot failure conditional on planting all r roots is at least [p(1−Σ_jρ(h_j))]/s_r (negative bound harmless). Consequently
 P_r(τ solves)≤q^M exp(C Mp Σ_jρ(h_j)).                    (4)
Sharper near a nearest root: probability of failure at τ despite success at root i alone is u_h=p(1−ρ(h))/q. Subtracting failures of other roots and using s_r≤q, s_r≥1−rp, gives conditional failure ≥u_h−C_r pΣ_{j≠i}ρ(h_j). Thus
 P_r(τ solves)≤(1−u_h)^M exp(C_r Mp Σ_{j≠i}ρ(h_j)).     (5)
The constants hold uniformly since 1−u_h≥1/2 eventually. These are finite conditional probability bounds, not asserted independence.

(a) h≤R: triangle inequality h_j≥n/2−Δ−R for other roots, so ρ(h_j)≤C p via product and K(Δ+R)/n=o(1). Other-root exponential in (5) ≤e^{C_r a}. From 1−ρ(h)≥1−exp(−Kh/n)≥Kh/n−(Kh/n)²/2, and Mp/q=nc+O(a), obtain
 binom(n,h)(1−u_h)^M≤(a e^{C/K})^h/h! .             (6)
Indeed quadratic term O(K²h²/n)≤C h/K and linear error O(aKh/n)≤h/K eventually. Thus all near shells contribute at most r exp(C_r a)=n^{o1}. Those h>H have sum n^{-A} for every fixed A eventually: a/H→0, factorial tail ≤2(e C a/H)^H, multiply e^{C_r a}=n^{o1}.

(b) R<h≤n/K: same lower bound 1−ρ(h)≥(1−e^-1)Kh/n, and binomial entropy h log(en/h)≤h(1+3log K+o1)=o(Kh). Other-root distances ≥n/2−Δ−bn, if h≤bn, giving ρ(h_j)≤(1/2+b+o1)^K=p^{γ+o1} for fixed γ=−log₂(1/2+b)>0. Thus other-root amplification exp(n^{1−γ+o1}) is negligible compared to exp(−c' n/K²). Sum (5) over these shells superpolynomially small.

(c) n/K<h≤bn: 1−ρ(h)≥1−e^-1 and binomial entropy H_2(b)<c(1−e^-1) (natural log entropy; e.g. b=1/32). Other-root factor as (b) subexp. Sum ≤exp(−c'' n). 

(d) h>bn: all ρ(h_j)≤(1−b)^K=p^β with β=−log₂(1−b)>.04. On assignments failing centrality relative to at least one root (either band), uniform assignment union proportion ≤2r exp(−c_0 n^{1−2α}) by binomial Chernoff. Multiply by 2^n q^M=λ_n and weight exp(C n^{1−β+o1}) in (4); since 2α<β, sum superpolynomially small. For those central to all roots, exact (3) for r+1 vs r gives conditional survival q^M(1+O(n^-α+o1)), so expected count ≤λ_n(1+o1)=n^{o1}. 

Consequences, uniformly fixed r planted central roots: conditional total expected X ≤n^{o1}, and expected number of solutions neither within H of a planted root nor central to all roots is superpolynomially small. Bounds apply to narrower central band even if given roots use outer band, since other-root estimates use at most outer Δ and binomial union for test assignment uses inner Δ/2; no later need near a band endpoint.

## 4. Exact local cube uniformly after multi-root planting

Fix one planted σ_i. A blocking category B_{i,j} consists of a clause whose unique true literal at σ_i lies on coordinate j. Its unconditional probability pK/n. Conditional on all roots pass, each category has probability b_{i,j}=b_0(1+O_r(p)), b_0=pK/(nq). Indeed if another central root fails while this category holds, chosen other K−1 indices must lie in their agreement set, conditional probability ≤C p, regardless of j's bit agreement. Divide by s_r=1+O_r(p); this also proves Mb_{i,j}=Kc+O(n^-1+o1). Categories disjoint within a root. The number D_i of free coordinates is number of absent categories. Thus for fixed s≤2H, E_r(D_i)_s ≤(C a)^s and P_r(D_i>H)≤(C a)^H/H!, superpolynomial.

For any S with h=|S|≤H, let A_S mean all directions S free, V_S mean σ_i flipped on S is a solution. A one-slot mismatch between blocking any j∈S and failure at flipped σ_i, among clauses passing σ_i, has unconditional mass ≤C p K² h²/n². Proof: failure without blocking requires at least two true literals on S, so bound by choosing pair of S selected and exact sign pattern failing at flipped assignment (probability p); blocking without failure requires selection of a second S coordinate, and unique true on one S coordinate, same bound. Conditional mass under all roots pass differs by ≤factor 1/s_r≤2. The probability A_S xor V_S thus at most
 M C p K²h²/n² [(1−h b_min)^{M−1}+ P_r(σ_i^S solves)/(1−v_S)]
where v_S is one-slot failure probability of flipped root, 1−v_S≥1/2. This follows by picking one witnessing mismatch slot; all other slots must pass one of the two one-slot constraints. By (6),(5) and b_min formula, sum over all S, h≤H bounded by
 C K²/n Σ_{h≤H} h² [ (Ca)^h/h! + e^{C_r a}(a e^{C/K})^h/h! ] = n^-1+o1.
No fixed-h constants hidden: pair union bound polynomial in h, and all bound uniform h≤H. Together with D_i≤H and §3 near-tail (for any σ_i shell h∈(H,R], it is nearest root since 2R≪n/2), this proves probability 1−n^-1+o1 that the complete solution set in B(σ_i,R) equals cube of its free coordinates, dimension ≤H. Its radius ≤H. This cube is the maximal connected component: every Hamming edge from a cube vertex stays within R around σ_i for n large, and any solution there is already in cube.

## 5. Global good event with polynomially small failure conditional on inner roots

Define G_n independent of conditioning: every solution belongs to a coordinate-cube component of dimension≤H, and every pair in distinct components has distance in outer band. For any fixed tuple of r inner-central roots conditioned to solve (or r=0), we show
 P_r(G_n^c)=n^-1+o1                                             (7)
with upper bound notation.

For r≥1, by §4 all r root cubes exact except polynomial-small failure, and §3 classifies every other solution as inner-central to all roots except superpolynomial failure. Now sum over deterministic extra assignment σ inner-central to all roots with its conditional survival weight (total ≤n^{o1}). Conditional on its survival, the r+1 roots are inner-central. Apply §4 to σ and §3 to all r+1 roots: its local ball exact cube except n^-1+o1; any other solution τ either within H of one of these roots or inner-central to all of them, except superpolynomial failure. Weighted sum of failures ≤n^-1+o1. On joint success, all solutions have cube components, and if σ is an extra solution and τ is not in its cube, then τ either inner-central to σ or within H of an old root, whose distance from σ is inner-central. Both imply outer central because H≪Δ/2. For pairs involving only old-root cubes use their inner distance ±2H≤outer. Thus G_n holds. For r=0 sum directly over all possible roots with weight q^M, total λ_n=n^{o1}, condition each root, use §4 and §3 (r=1) to establish its local maximal cube and all noncomponent partners outer-central. This again yields (7). This rare failure is strong enough for factorial-moment transfer after imposing canonical-root marks of probability n^-o1.

## 6. Uniform joint vacancy law relative to rare canonical marks

For planted roots with central distances, also suppose each root's Hamming weight is n/2+O(Δ). Partition its free-coordinate count into D_{i,0},D_{i,1} according to its bit values. Write n_{i,b} for number of coordinates of bit b. We prove
 dTV(L_r((D_{i,b})_{i≤r,b∈{0,1}}), ⊗_{i,b} Pois(p n_{i,b})) ≤ n^-1+o1.       (8)
For a chosen list of s≤H distinct category indices (distinct within each root), the conditional union mass =s b_0+O_r(s² b_0 p). Individual category errors §4. For different roots and same coordinate, simultaneous blocking requires all other selected indices to agree, probability ≤C p b_0; for different coordinates, both must be selected, and remaining K−2 indices must agree, giving ≤C p b_0 K/n≤C p b_0. These bounds follow from conditional hypergeometric containment with at most n/2+Δ agreement coordinates, and fixed unique sign pattern. Divide by s_r≥1/2. For every such list, simultaneous absence probability
 (1−s b_0+O_r(s² b_0p))^M=p^s(1+O(n^-1+o1))
uniformly s≤H: Mb_0=Kc+O(aK/n), union correction M s² b_0p=O(s² Kp), log-square M s² b_0²=O(s² pK²/n). All polynomial-log errors absorbed. Consequently for group factorial exponents k_{i,b}, total s≤H,
 E_r ∏(D_{i,b})_{k_{i,b}} = ∏(p n_{i,b})^{k_{i,b}} (1+O(n^-1+o1)).
Counting labels gives ∏(n_{i,b})_{k_{i,b}}, with ratio to powers 1+O(H²/n) since all groups ≥n/3.

To avoid any unjustified inclusion-exclusion tail at large s, for complex |z_{i,b}|≤1 expand along t∈[0,1] the product ∏[1+t(z_{i,b}−1)]^{D_{i,b}} to order H−1 at t=0. Its absolute Hth derivative ≤2^H(D_tot)_H since every remaining factor modulus≤1. Uniform factorial estimate above summed multinomial gives E_r(D_tot)_H≤2(ra)^H. Thus expected Taylor remainder ≤2(2ra)^H/H!=n^{-A} any A. Same bound for independent Poisson target. Difference of polynomial terms ≤ n^-1+o1 exp(2ra)=n^-1+o1. Hence joint characteristic functions differ uniformly by n^-1+o1 on torus; Fourier inversion bounds each atom by same. Restrict all coordinates≤H using factorial tail, multiply by (H+1)^{2r}=n^{o1}; this proves (8). Means p n_{i,b}=a/2+O(a n^-α). Note (8) compares exact means, not incorrectly claims TV n^-1 to identical mean a/2.

Canonical root of a cube is unique vertex with all free coordinate bits zero. On G_n, planted σ_i is this root iff D_{i,1}=0, and its dimension D_{i,0}. For any fixed disjoint or arbitrary continuity intervals I_i of standard normal law, (8) gives
 P_r(D_{i,1}=0 and (D_{i,0}−a/2)/√(a/2)∈I_i for all i)
 =e^{-ra/2}[∏Φ(I_i)+o(1)]                              (9)
uniformly inner or outer tuples with balanced bit weights. Actual target factor exp(−Σ_i p n_{i,1})=e^-ra/2(1+o1), and independent Poisson standardized counts tend to normal uniformly means differ o(1) by elementary Poisson CLT. Absolute error n^-1+o1 is o(e^-ra/2), as required. For inner tuples, inserting G_n into event changes by ≤n^-1+o1 by (7), preserving (9).

## 7. Marked factorial moments on good event; no unsupported bad-event UI

Define Z_n on G_n as point measure of actual cube canonical reps standardized dimensions, and zero measure on G_n^c. Thus differs from Ξ_n with probability o1. For fixed finite family disjoint normal-continuity sets I_l, count Z_n(I_l). Mixed factorial moment of order r (sum orders) is sum over ordered distinct r-tuples of assignments, each must be canonical rep of distinct component on G_n with matching mark. On G_n each such tuple is outer-central; noncentral tuples contribute zero. Among all 2^{nr} independently uniform tuples, those not inner-central or not individually balanced |weight−n/2|≤Δ/2 have proportion at most C_r exp(−c n^{1−2α}) by union Chernoff. For exceptional tuples that are outer-central, bound joint survival by (3), without canonical restrictions; contribution ≤ λ_n^r (1+o1) times that exponentially small proportion=o1. The remaining inner-central balanced tuples have fraction→1 and are necessarily distinct. For each, conditions (3),(9) with G_n inserted give probability
 q^{rM} e^-ra/2 [∏Φ(I_i)+o1]
uniformly; they are distinct components on G_n since pairwise distance ≫H. Summing yields product θ^r ∏Φ(I_i). This covers total count by I=R. All mixed factorial moments of truncated good-event counts converge; independent Poisson vector determined by moments, tightness and UI of any fixed lower moment from next moments. Therefore all finite disjoint marked counts converge, including tail sets. Tightness of total count and vanishing mark tail probabilities (first moment and normal tails) give weak finite-point-measure convergence to PPP. Transfer from Z_n to Ξ_n by P(G_n^c)=o1. Crucially no claim actual untruncated growing factorial moments by this argument.

On G_n, X=Σ 2^{d_j}. If C_n≥1,
 max_j d_j ≤log₂ X≤max_j d_j+log₂ C_n.
Since C_n tight and a→∞, error/√(a/2)→0 on nonempty event; PPP mark maximum CDF exp(−θ(1−Φ(x))) where empty maximum −∞. Thus statements of §1. Uniqueness probability≤P(G_n^c)+P(Z_n has at least one mark≤−√(a/2))→0 by tight mark measure, or use maximum/minimum of Gaussian marks conditional nonempty. For λ_n e^-a/2→0 or ∞, compare actual M with reference M_n(θ) rounded at arbitrary fixed θ>0 under common infinite iid clause sequence; monotonicity and limiting reference probabilities sandwich, then θ→0 or ∞. No growth assumption on extreme λ_n required.

## 8. Source and prior scope

Exact finite-a trureturing priority above explicitly overlaps entire proof architecture, including central tuple shell estimate and marked Poisson counts; our quantitative moving parameter extension is a distinct claim, not first source answer. Coja-Oghlan–Panagiotou arXiv1310.2728 and Ding–Sly–Sun arXiv1411.0650 exact fixed-k threshold prior credited; source Liu–Gao–Xu2012 covers logarithmic K> (1/2+ε)log₂ n but broader relative n^-1/2 window, not sharp shifted distribution. Direct WRS 13,878 PDF versions and 100,792 pages, source ID, SAT free directions cube, SAT boundary compound Poisson, Liu Zhao solution independence all zero. Direct Diderot330 entries source ID, solution independence, random satisfiability all no matches; SAT broad unrelated. Luminary807 source ID 0, random SAT one unrelated set-coloring Van der Waerden, satisfiability two unrelated. Traditional source+compound Poisson exact search located trureturing prior, read actual problem dossier (Dec1) with hypothesis finite a and λ; no divergent-window extension in the statement. Targeted search random growing-width shifted threshold and trureturing divergent SAT found no matching theorem; broader prior provisional. No public changes.