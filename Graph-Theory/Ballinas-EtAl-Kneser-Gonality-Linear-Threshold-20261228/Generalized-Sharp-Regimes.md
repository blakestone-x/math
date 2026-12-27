# Generalized Kneser graphs: exact high-t cutoff and eventual Wilson+1 cutoff for every fixed t≥3

Independently internally audited same-program companion; external priority provisional. Dependencies: ordinary and generalized Kneser gonality manuscripts, especially source's prior dense-graph lemma and corrected Wilson independence condition. No separate priority count.

Primary source: Ballinas–Caine–Hopkins–Rivera Laboy, arXiv:2609.00258v3 https://arxiv.org/pdf/2609.00258v3 , Definition4.5, Corollary4.6 and Question6.2. KG(n,k,t) vertices k-subsets, adjacency iff intersection has size <t; source domain n>2k. Classical dense-graph result sn(G)=gon(G)=|V|−α(G) if δ(G)>|V|/2 (source Lemma3.11, cited as prior). Classical complete-intersection theorem of Ahlswede–Khachatrian (Theorem AK and Wilson threshold reported pp122–123 of direct primary https://www.math.uni-bielefeld.de/ahlswede/homepage/public/114.pdf ). Both ingredients credited. New here is their direct complete synthesis throughout high t and exact sufficient cutoff for Question6.2 in that range, using the elementary hypergeometric symmetry and strict stochastic comparison. Generalized parent manuscript addresses uniform threshold order and literal Cor4.6 counterexample; this is a separate exact regime, not a new basic dense or intersection theorem.

## The theorem

Let integers n>2k≥2, 1≤t≤k.

(A) If t>k/2, then for every such n,

  sn(KG(n,k,t))=gon(KG(n,k,t))= binom(n,k)−α(n,k,t),

where α(n,k,t)=max_{r≥0} |F_r| is the classical complete-intersection value, with F_r={A∈binom([n],k): |A∩[t+2r]|≥t+r}, only indices t+2r≤n. In particular for t<k this equals binom(n,k)−binom(n−t,k−t) if and only if n≥(t+1)(k−t+1), within n>2k. At equality n=(t+1)(k−t+1), alternative extremizers may tie the t-star but the value is indeed the t-star size. If t=k the graph is complete and α=1, so exact equality for every n>2k.

(B) More generally put n₀=(t+1)(k−t+1), n_*=max(2k+1,n₀). For 2≤t<k, if t n_*≥2k², then star-value equality holds for every n≥n_*, and strict failure holds for every source-domain 2k<n<n_* (when this interval is nonempty). Thus the exact sufficient cutoff in the source's domain is n_* in this regime too. The t>k/2 conclusion (A) does not need this extra inequality.

(C) For every fixed integer t≥3, there exists k₀(t) such that for every k≥k₀(t), the star-value equality holds for every n≥n₀+1; it fails strictly for every source-domain 2k<n<n₀. Consequently the exact sufficient cutoff F(k,t)∈{n₀,n₀+1} for every sufficiently large k with fixed t. We make no claim at n=n₀ unless it is in one of the already proved ranges (A),(B). In particular this does not assert any exact finite cutoff for t=1,2 or a uniform k₀ over varying t.

This provides exact high-t and near-exact fixed-t answers; no claim outside the source domain n>2k.

## Proof

Write N=binom(n,k). Fixed k-set A and uniform k-set B from [n] give hypergeometric X_n=|A∩B|; degree d=N P(X_n<t), because adjacency includes precisely that event and excludes B=A automatically (t≤k). Distribution independent of A.

Couple uniform k-set B_n of [n] to B_{n+1} as follows: with probability 1−k/(n+1) keep B_n; otherwise choose an independent uniform element of B_n and replace it by new element n+1. Indeed each n-element-domain k-set occurs with probability [binom(n,k)]⁻¹(1−k/(n+1))=[binom(n+1,k)]⁻¹; every k-set containing n+1 occurs as one of n−k+1 possible replacements of an initial set, each with probability [binom(n,k)]⁻¹(k/(n+1))(1/k), so total also [binom(n+1,k)]⁻¹. Relabel A⊆[2k], which is kept fixed. Replacement by an outside element gives X_{n+1}≤X_n. Further, for n≥2k and 1≤t≤k, P(X_n=t)>0: the event consists in choosing t of the k A elements and k−t of the n−k outside elements, both binomials positive. Given that event, positive probability t/(n+1) of replacing a selected A-element yields X_{n+1}=t−1. Hence P(X_{n+1}<t)>P(X_n<t) for every n≥2k and such t.

At n=2k, X_{2k} is symmetric about k/2, since P(X=j)=binom(k,j)binom(k,k−j)/binom(2k,k) and j↔k−j preserves the mass. For integer t>k/2, P(X<t)≥1/2 (exact half when k odd and t=(k+1)/2; otherwise at least half). For n>2k strict stochastic comparison therefore yields d>N/2. The dense graph prior result gives sn=gon=N−α. If desired the prior dense result is immediate from the uniform edge scramble: hitting size N−α; whenever an egg-cut exists each side has ≥2 vertices, and for smaller side size s∈[2,floor(N/2)] its boundary ≥s(dmin−s+1)≥N−1 by concavity and the endpoint inequalities with dmin≥floor(N/2)+1. So every egg-cut has size≥N−α, while rank-one divisor on complement of maximum independent set yields gon≤N−α. If N<4 then no two disjoint edge eggs exist and the conclusion remains true directly for the small complete graphs. This proves first equality in (A); use AK to identify α. In particular Wilson gives α=binom(n−t,k−t) when n≥n₀; if t<k and 2k<n<n₀ then explicit F₁ with ≥t+1 elements from a fixed (t+2)-set has size

  |F₁|−binom(n−t,k−t)
   = [ (t+1)(k−t)/(n−t−1)−1 ] binom(n−t−1,k−t)>0.

Thus even without full AK its strict larger independent family implies the star formula fails below n₀. If n₀≤2k+1 the claimed strict-failure interval is empty; no claim below the source domain. The k=t complete graph independently has sn=gon=N−1, all n>2k.

For (B), E X_n=k²/n. For t≥2, n>2k and k≥t, P(X_n=1)>0. Consequently Markov's bound P(X_n≥t)≤E X_n/t is strict (mass at 1 is positive). When n≥n_* and t n_*≥2k², P(X_n≥t)< k²/(nt)≤1/2. Thus degree>N/2, dense result again gives N−α, and n≥n₀ ensures star α. All n in (2k,n_*) lie below n₀ if that interval is nonempty, so the explicit F₁ strict counterexample applies. No assumption of monotonic equality in other regimes is needed.



## Fixed t≥3: proof of (C)

Fix t≥3 throughout and take k sufficiently large depending on t (in particular k>2t, m=k−t≥2, n₀+1>2k). Put n_L=n₀+1 and consider all n≥n_L. By n>n₀ Wilson gives independence α=binom(n−t,m). Use the same component argument and definitions as in the generalized parent: d₀=binom(n−k,k), h_t=binom(n−k−t,m), N=binom(n,k), M=½ binom(2k,k). Doubled disjoint pairs bound the number of non-singleton components of any induced generalized Kneser subgraph by M (parent proof uses A_i\B_i, B_i and both orientations).

The only changed step is the isolated-family deficit, now closer to Wilson threshold. If a family F has more than α vertices, it has an edge; its isolated vertices I constitute a t-intersecting family cross-intersecting with both endpoints. If they have a common t-subset, the parent argument gives |I|≤α−h_t. Otherwise, the exact Ahlswede–Khachatrian nontrivial-family theorem (1996 direct primary printed p124 cases (b),(c), applies for n>n₀) gives

  |I| ≤ max(H₁,H₂),
  α−H₁ = [(n−n₀)/(n−t−1)] binom(n−t−1,m) ≥ h_t/n,
  α−H₂ = binom(n−k−1,m)−t ≥ h_t−t ≥ h_t/n−t.

Here n−n₀≥1, n−t−1<n, the top n−t−1≥n−k−t, and n−k−1≥n−k−t; all binomials within the positive range for k large. Empty I satisfies the same bound. Thus |I|≤α−h_t/n+t, and the number of nonisolated vertices of F is strictly greater than h_t/n−t. In particular, if h_t/n≥2t, the number is strictly greater than h_t/(2n).

For k sufficiently large (fixed t), n_L/k→x=t+1≥4, hence n≥3k throughout. The ordinary Kneser spectral gap g=d₀−binom(n−k−2,k−2)≥d₀/2, since λ₂/d₀=k(k−1)/[(n−k)(n−k−1)]≤1/4 when n≥3k. Set r=ceil(2N/g). It is ≥2 because g≤d₀<N. Also r/N≤2/g+1/N≤5/d₀≤1/2 for k large uniformly n≥n_L (d₀≥2^k). As the generalized graph contains the ordinary one, any egg-cut for the uniform connected r-vertex scramble with both sides containing eggs has smaller side size s≥r, s≤N/2, and boundary ≥g s(1−s/N)≥g r/2≥N≥N−α. Therefore the cut requirement is satisfied.

For the hitting condition, it suffices to show uniformly n≥n_L that

  h_t/n≥2t and h_t d₀/(NM n)>8.                              (4)

Indeed r−1 <2N/g≤4N/d₀, so M(r−1)<4MN/d₀<h_t/(2n) by (4). If every induced component of F had <r vertices, the at most M non-singleton components would contain at most M(r−1)<h_t/(2n) vertices, contrary to the isolated deficit. Thus hitting number exactly N−α (independent complement as before). The scramble lower bound and upper gonality imply star-value equality.

To verify (4), both h_t/n and d₀/N are increasing with n for fixed k,t. For h_t/n: writing a=n−k−t, ratio h_t(n+1)/h_t(n)=(a+1)/(a+1−m)> (n+1)/n, since cross multiplication is equivalent to m(n+1)>a+1 and m≥1, a+1=n−k−t+1<n+1. The second monotonicity follows from d₀/N=∏_{j=0}^{k−1}(1−k/(n−j)). Thus it suffices to test (4) at n=n_L.

Define H(u)=−u log u−(1−u)log(1−u), 0<u<1. At n_L=(t+1)(k−t+1)+1 with fixed t and k→∞, n_L/k→x=t+1. Stirling's formula yields

  (1/k) log h_t → (x−1)H(1/(x−1)),
  (1/k) log d₀ → (x−1)H(1/(x−1)),
  (1/k) log N  → x H(1/x),
  (1/k) log M  → log 4,
  (1/k) log n_L → 0.

The h_t formula uses upper binomial index n_L−k−t and lower k−t, whose ratios to k converge to x−1 and 1; fixed t is essential here. Consequently the logarithmic rate of h_t d₀/(NMn_L) is

  J(x)=2(x−1)H(1/(x−1))−xH(1/x)−log 4.

At x=4 this equals 9 log 3−14 log 2=log(19683/16384)>0. Expand uH(1/u)=u log u−(u−1)log(u−1); differentiating gives J'(x)=2 log[(x−1)/(x−2)]−log[x/(x−1)] = log((x−1)^3/[x(x−2)^2])>0 for x≥4, since (x−1)^3−x(x−2)^2=x²−x−1>0. Hence J(x)>0 for every fixed t≥3. The other logarithmic rate of h_t/n_L is (x−1)H(1/(x−1))>0. Both quantities in (4) therefore diverge exponentially, proving (4) at n_L for all k≥k₀(t) and by monotonicity thereafter.

Finally for 2k<n<n₀ the F₁ t-intersecting family from (A) gives strict gonality and hence scramble smaller than the star expression. For large k the interval includes n₀−1. The least sufficient threshold is thus either n₀ or n₀+1. We do not rely on strict AK deficit at the boundary (where H₁ may tie α), and do not assert which of the two possibilities occurs.

## Scope and priority

Source current arXiv revision and generalized parent prior screening; classical intersection, dense-graph, spectral, and set-pair tools all credited. The exact high-threshold specialization and eventual fixed-t≥3 Wilson-bound-plus-one threshold are independent prior-informed answers of the source's threshold question; exact equality at n₀ is not claimed beyond (A),(B). No separate named solve count.