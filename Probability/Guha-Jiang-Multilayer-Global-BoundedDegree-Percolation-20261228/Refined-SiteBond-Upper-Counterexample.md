# The refined conditional site-bond upper bound also fails: exact rational witness and sharp exponential separation for all M≥2

Independent internal mathematical audits passed; external priority remains provisional. This addresses a distinct explicit conjecture of the source, beyond its simpler Remark5 finite-M upper bound, whose authors' own §III.A key-site obstruction is prior (see our separately frozen prior-credit editorial). No first-resolution claim pending external priority.

Primary Guha–Towsley–Nain–Çapar–Swami–Basu, *Spanning connectivity in a multilayer network and its relationship to site-bond percolation*, Phys Rev E93 062310 (2016), DOI10.1103/PhysRevE.93.062310, https://arxiv.org/pdf/1402.7057v4 §IV.A printed p9, accepted journal manuscript https://link.aps.org/accepted/10.1103/PhysRevE.93.062310 physical p10. The authors propose mapping M-layer occupation q to iid site-bond parameters

 Q=1−(1−q)^M,   P=[1−(1−q²)^M]/Q²,

which match site presence and single-edge presence conditional on occupied endpoints. Because adjacent links in actual process have stronger conditional positive correlation, they propose that iid site-bond percolation at (P,Q) suffices for actual multilayer percolation on same graph. Defining q*(M) by the true site-bond critical boundary (not an approximate boundary), proposed upper inequality q*(M)≥q_c(M), and they explicitly say “we haven’t found a single graph for which this upper bound is violated.” This is not the earlier bound purely from iid bond p_c. Their argument and claims concern arbitrary graphs and finite large networks' giant transition. We retain exact mapping and provide negative examples with genuine strict inequalities and no approximate critical-line issue.

## 1. Exact model on same bounded-degree tree-diamond family

Let T be infinite 3-regular tree, replace each edge by k internally disjoint length-two paths using distinct intermediates, removing original edge. G=T_k simple, connected, quasi-transitive, locally finite, bounded degrees 3k and2. For every fixed integer M≥2 consider site occupation q in M iid layers, edge retained iff endpoints share any active layer (K=1). Hub types are subsets A⊆[M] with μ_q(A)=q^{|A|}(1−q)^{M−|A|}. A hub is active iff A≠∅, with probability s=Q. Write p=1−(1−q²)^M, P=p/s².

Under usual independent site-bond percolation at (P,s), conditional both endpoints hubs occupied, any particular intermediate gives a traversable two-edge path with probability

 t_SB=s P²=p²/s³.

Intermediate sites and bonds are independent across paths and different decorated blocks. Thus effective base tree is independent mixed site-bond with site parameter s and edge parameter u_SB=1−(1−t_SB)^k (conditional on occupied hubs). It percolates iff s u_SB>1/2, by forward Bin(2,s u_SB) GW criterion. Exact q*_k =unique root

 s(q*) [1−(1−t_SB(q*))^k]=1/2.                (1)

Uniqueness: conditional nonempty mark size N is Bin(M,q)|N≥1, stochastically increasing in q by monotone likelihood ratio on sizes. Couple nested conditional marks by nested uniform subsets of a single random permutation with coupled nondecreasing sizes. Take independent such couplings for two endpoints; intersection probability P is nondecreasing. P>0 and s strictly increasing, hence t_SB=sP² strictly increasing and continuous in (0,1); product in (1) also. Endpoints product0,1 (at q→0, s→0 even if P limit nonzero). Thus unique root. Let a=1−2^{-1/M}, so s(a)=1/2. q*_k>a, and q*_k→a as k→∞ by any fixed q>a having t_SB(q)>0.

Actual multilayer: conditional hub types A,B nonempty, one independent intermediate X~μ_q joins both iff X meets A and B. Probability

 t(A,B)=1−(1−q)^{|A|}−(1−q)^{|B|}+(1−q)^{|A∪B|}.

Conditional on hub marks the block traversability events are independent and have respective probability 1−(1−t(A,B))^k. The one-step finite mean mark kernel on nonempty types is

 H_k(A,B)=μ_q(B)[1−(1−t(A,B))^k].

Self-adjoint on L² of μ_q restricted to nonempty types, strictly positive entries when 0<q<1, PF eigenvalue r_k(q). A hub connected to parent gives up to two child hubs independently conditional on its type and past, since child marks and all block intermediate marks independent. This is finite-type Galton–Watson with mean 2H_k, bounded offspring2. Irreducibility and nonzero probability of no child imply survival iff 2r_k>1, including extinction at equality by standard finite-type GW criterion. The root has three children, which affects survival probability but not its positivity. Infinite component iff some infinite hub component, because intermediate vertices only have adjacent hubs. Thus exact actual q_{c,k}=unique q with r_k(q)=1/2. To see strict monotonicity, realize all hub marks by common independent U[0,1] labels, and represent H_k as symmetric integral kernel on this common mark space (nonzero spectrum unchanged). For q2>q1 the traversability kernel increases pointwise. On any pair of old nonempty marks, even keeping A,B fixed, t(A,B) strictly increases with intermediate q: an increasing event of X that is nonconstant (empty fails, full succeeds) has strictly increasing product-Bernoulli probability. Hence Rayleigh test with positive old PF eigenvector yields strict increase on (0,1). Continuous eigenvalues, limit0 at q=0 (row sum≤s) and limit1 at q=1 (constant Rayleigh or exact all-full limit). Uniqueness follows.

Note t(A,B)≥q² (choose one label in each), with equality iff A,B are distinct singleton sets. Indeed if A∩B≠∅ one common label suffices, t≥q>q². If disjoint, t=(1−(1−q)^|A|)(1−(1−q)^|B|), each factor≥q with equality only size1. This elementary observation is the key: rare pair of incompatible singleton hub types forces unusually high block failure, surviving amplification over many parallel paths. All short-path conditional correlations can have the sign found by source, yet the rare long-block failure reverses threshold comparison.

## 2. Exact rational small counterexample M=2,k=16,q=3/10

For this q, s=51/100, p=1719/10000. Then t_SB=p²/s³=2954961/13265100>2/9 because 9·2954961=26594649>26530200=2·13265100. The iid site-bond effective product satisfies
 s[1−(1−t_SB)^16] > (51/100)[1−(7/9)^16] >1/2,
 since 51·7^16=1694879459049651 <1853020188851841=9^16. The comparator is strictly supercritical.

For actual process permutation symmetry reduces PF kernel to hub cardinalities 1,2; define
 v_s=1−(7/10)^16 (same singleton or singleton/full),
 v_d=1−(91/100)^16 (distinct singleton),
 v_f=1−(49/100)^16 (both full).
 Then
 B=[[(21/100)(v_s+v_d),(9/100)v_s],
    [(42/100)v_s,(9/100)v_f]].
 Indeed per singleton probability .21 and full .09, intermediate success same singleton q, distinct singleton q², full pair s. PF eigenvector depends only on size by label symmetry; matrix is exact. We have v_s,v_f<1 and v_d<4/5 because (91/100)^4>17/25 and (17/25)^4=83521/390625>1/5. Test positive h=(1,11/10):
 (Bh)_1 < (21/100)(1+4/5)+(9/100)(11/10)=477/1000<1/2,
 (Bh)_2 < 42/100+(9/100)(11/10)=519/1000<11/20.
 Thus componentwise Bh<(1/2)h, and PF/Collatz–Wielandt gives r_k<1/2 strictly. So actual process subcritical at q=.3, while source-matched independent site-bond process supercritical. Exact integers/rationals verify all inequalities; no numeric spectral estimate. By continuous thresholds q*_16<.3<q_{c,16}. Simple bounded-degree quasi-transitive graph max degree48.

## 3. All fixed M≥2 and exact separation as k→∞

Fix M≥2. At a=1−2^{-1/M}, s=1/2, a∈(0,1). Show t_SB(a)>a². Let q=a. Then Mq≥s=1/2 by union bound, q≤log2/M<(3/4)/M. Bernoulli/binomial identities or integral yield
 p=1−(1−q²)^M≥M q²(1−q²)^{M−1},
 hence
 p/q≥ Mq [1−(M−1)q²] ≥ (1/2)(1−9/64)=55/128>1/√8,
 using (M−1)/M²≤1/4. Squaring yields 8p²>q², which is t_SB>q² at s=.5. Strict inequality persists on a fixed compact neighborhood of a. Both q*_k and q_{c,k} tend a: actual threshold lower≥a because no infinite active hub cluster at s≤.5, and upper for fixed q>a follows from H_k→all-ones active kernel with PF s>.5, or from conditional t≥q².

We now derive exact exponential threshold shifts. Let b(q)=1−q² and e(A)=s^{-1/2} for A≠∅, unit vector in L²(μ restricted active). Let J=e⊗e orthogonal rank-one projection. Decompose H_k=sJ−D_k, where D_k has symmetric kernel (1−t(A,B))^k (matrix entries multiplied by μ(B)). Operator norm ≤Hilbert–Schmidt norm≤s b(q)^k. On a compact neighborhood U⊂(0,1) of a, fixed M finite types, t(A,B)>q² strictly except distinct singleton pairs. By continuity, there is ε>0 uniformly for all nonexceptional pairs, t(A,B)≥q²+ε. If needed shrink ε to have b(q)−ε positive on U. Then normalized constant Rayleigh loss is

 d_k=⟨e,D_ke⟩
     =C(q)b(q)^k + O((b(q)−ε)^k),
 C(q)=M(M−1) [q(1−q)^{M−1}]² / s(q)>0,

uniformly. (Ordered distinct singleton pairs M(M−1).)

Its top eigenvalue r_k lies within ||D_k|| of s by self-adjoint variational principle. On e-perpendicular compression C_k=−P_⊥D_kP_⊥, norm≤s b^k. Cross block g_k=−P_⊥D_ke with same norm bound. For large k uniformly q∈U, r_k≥s−||D_k|| bounded away from zero, so r_k−C_k invertible with uniformly bounded inverse. PF positive eigenvector has nonzero inner product with e. Exact Schur complement
 r_k=s−d_k+⟨g_k,(r_k−C_k)^{-1}g_k⟩
 therefore yields
 r_k(q)=s(q)−C(q)b(q)^k+O((b(q)−ε)^k+b(q)^{2k})
       =s(q)−C(q)b(q)^k[1+o(1)]                 (2)
 uniformly on U (C(q) bounded below there).

At q_{c,k}→a, (2) implies
 s(q_{c,k})−1/2=C(q_{c,k}) b(q_{c,k})^k[1+o(1)].
 Because s'(q)=M(1−q)^{M−1}>0 uniformly near a, q_{c,k}≥a and hence b(q_{c,k})≤b(a), this first gives q_{c,k}−a=O(b(a)^k). In particular k(q_{c,k}−a)→0 and b(q_{c,k})^k/b(a)^k→1 by smooth log b. Thus exact
 q_{c,k}−a ~ [C(a)/s'(a)](1−a²)^k.              (3)
For comparator, from equation (1), 
 s(q*_k)−1/2=s(q*_k)(1−t_SB(q*_k))^k.
 Since t_SB increasing, q*_k≥a, and q*_k→a, first q*_k−a=O((1−t_SB(a))^k), so k(q*_k−a)→0. Smooth log(1−t_SB) near a gives exact
 q*_k−a ~ [1/(2s'(a))](1−t_SB(a))^k.           (4)
By t_SB(a)>a², the ratio (q_{c,k}−a)/(q*_k−a) diverges exponentially, and q_{c,k}>q*_k for all sufficiently large k. This is a strict failure of the refined upper bound for every fixed M≥2, and asymptotically quantified. For M=1 source equality holds exactly, no claim otherwise. We do not claim the threshold ratio q_c/q* diverges: both tend to same positive a, only the excess ratio diverges.

## 4. Finite genuine giant-component version

Take uniform simple 3-regular graph B_n, even n, decorate each base edge with k distinct two-edge paths as above, obtain simple G_{n,k}, N=n+3kn/2. Work at fixed k,M,q, then n→∞. Connected components of actual or comparator have hub projections exactly components under the traversable-block relation; any component with h hubs has at most (1+3k)h vertices (each intermediate adjacent to an included hub), and one without hubs has size1. Therefore existence of a component proportional to N equivalent to existence of traversable hub component proportional to n (k fixed).

For actual multilayer with r_k(q)<1/2, uniform expected hub component size bounded, independently of particular B_n. Indeed from a specified hub there are at most 3·2^{l−1} simple base paths of length l≥1. Each such path traversability probability is ⟨1,H_k^l1⟩ in restricted-active L²(μ), since hub marks independent and block intermediates disjoint across path edges. Bound by s r_k^l≤r_k^l by self-adjoint norm/PF. Hence expected component size ≤1+Σ 3·2^{l−1} r_k^l=O(1). Sum of squares of sizes of hub components has expectation O(n), so largest hub component is o_P(n) by Markov. Actual decorated network no giant. This requires only strict r_k<1/2, which holds in explicit witness and at q* then some strictly larger q by continuity.

For source-matched iid comparator, effective hub graph is iid mixed site-bond retained sites s and retained edges u_SB, conditional base. Its giant threshold on uniform simple cubic ensemble is strict s u_SB>1/2. For completeness derive this with primary Janson, arXiv:0804.1656 Theorem3.9 printed p13 Eq3.12 (bond giant iff t>ED/ED(D−1), bounded degree permits transfer to uniform simple). Conditional on occupied hub vertex subset and degrees in its induced graph, the induced graph of uniform simple cubic graph is uniform simple with this degree sequence: every candidate retained internal graph having these degrees has the same number of completions to full cubic graph, since all deficits 3−d_i and external degrees fixed and completion edges are either cross or between unretained vertices, disjoint from retained internal edges. No symmetry-breaking condition on retained adjacency remains. The empirical conditional degree distribution on occupied hubs tends in probability to Bin(3,s), since for each base vertex activation independent of its three neighbor activations, and bounded per-vertex local statistics have variance O(1/n) by disjoint radius-one neighborhoods independent for graph distance>2, uniformly over any base cubic graph. Occupied size/n→s>0. Thus for independent bond thinning u_SB on the retained uniform simple graph, Janson's theorem with bounded degrees (random degree sequence via conditioning/subsequence principle) gives threshold
 u_SB > ED/ED(D−1)=3s/(6s²)=1/(2s),
 and positive limiting conditional giant fraction if strict. This yields actual finite comparator giant whp. No claim decorated graph is itself uniform simple conditional on its full degree distribution; only base and retained hub graph are used as described.

Consequently for M=2,k=16,q=.3, literal finite large graph counterpart has independent site-bond comparator giant whp while actual multilayer largest component o_P(N). For every fixed M≥2 and sufficiently large fixed k, choose q slightly above q*_k but still r_k(q)<.5, giving same strict finite contradiction. Thus not merely an infinite-tree interpretation of source's conjectured site-bond upper. We have not asserted exact finite-ensemble multilayer giant threshold equals the infinite tree Perron threshold for all q; strict subcritical proof suffices.

## 5. Priority/scope

Source §IV.A actual conditional mapping and heuristic verified from both v4 and accepted journal preprint. Their own Section III.A fully triangulated key-site mechanism gives implicit M=1 contradiction to earlier Remark5 pure-bond upper, explicitly credited in separate prior editorial; it does not refute refined §IV.A bound, which is equality at M=1. TrueTuring prior same-source determinant nonuniqueness distinct. Jiang–Nain–Towsley–Guha arXiv1807.03650 finite graph Poisson independence explicitly prior, does not give this finite-M conditional site-bond inequality. Live repo exact source ID only earlier determinant roots at current indexed main f692a228..., our separate draft and published source-prior results not duplicated. Targeted searches exact1402.7057, “multilayer percolation” “site-bond” “upper bound” “counterexample” Guha and accepted primary yield original, no competing explicit refined counterexample; direct official LeftToSolve repo issue exact IDs zero, incomplete WRS/aiXiv coverage. Classical GW and Janson giant theorem explicitly prior. Strong new candidate is exact strict rational witness and all-M≥2 exponential threshold comparison, not first discovery of generic positive-correlation pitfalls. No external priority certification or Lean claim. 