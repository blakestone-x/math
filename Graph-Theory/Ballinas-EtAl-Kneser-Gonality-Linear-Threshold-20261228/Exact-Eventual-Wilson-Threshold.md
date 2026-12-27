# Generalized Kneser gonality: exact eventual Wilson cutoff for every fixed t≥3

Status: independently internally audited; external priority provisional. Same program as the generalized Kneser consolidated companion; not a new named question count. Source: Ballinas–Caine–Hopkins–RiveraLaboy, arXiv:2609.00258v3, Definition 4.5 and Question 6.2, https://arxiv.org/abs/2609.00258. Primary imported stability theorem: D. Ellis, N. Keller, N. Lifshitz, Stability for the Complete Intersection Theorem, and the Forbidden Intersection Problem of Erdős and Sós, JEMS 26 (2024), 1611–1654, DOI https://doi.org/10.4171/jems/1441, Theorem 1.6 (accepted manuscript dated August 23, 2023, direct https://research-information.bris.ac.uk/ws/files/375800240/Stable_ES_final.pdf, manuscript pages 3 and 27). This sharp stability theorem itself, and the AK/Wilson extremal classification, are prior and are indispensable here.

## Theorem

For any fixed integer t≥3 there exists k₀(t) such that, for every k≥k₀(t) and every n>2k, the graph KG(n,k,t), with vertices the k-subsets of [n] and edges joining intersections of size less than t, satisfies
    sn(G)=gon(G)=binom(n,k)−binom(n−t,k−t)
if and only if n≥W=(t+1)(k−t+1). Consequently its least sufficient n in Question 6.2 is exactly the Wilson threshold W for all sufficiently large k at every fixed t≥3. The prior consolidated companion proves the assertion for n>W and strict failure n<W; this addendum establishes the previously unresolved equality n=W. It does not establish fixed t=2, the exact general two-parameter threshold, or the exact finite k₀.

Dependencies:
- the corresponding frozen proof
- the corresponding frozen proof

## Isolated-family deficit at the tie

Put n=W, N=binom(n,k), alpha=binom(n−t,k−t), h=binom(n−k−t,k−t), d₀=binom(n−k,k). For sufficiently large k, n/k→t+1≥4, so n>2k and k/n is bounded strictly between zero and one half. Wilson/AK give alpha=maximum size of a t-intersecting family even at the tie. Claim: if F is any family with |F|>alpha and I is the family of isolated vertices of G[F], then
    |I| < alpha−h/n.

Proof. Suppose contrary that |I|≥alpha−h/n. Since I is t-intersecting, apply EKL Theorem 1.6 with a suitable integer D. The theorem states there is C=C(t,ζ) such that, for ζn<k<(1/2−ζ)n, if a t-intersecting family I has cardinality > f(n,k,t)−C⁻¹ binom(n−D,k) (which is implied by the stronger premise using binom(n−D,k−D) in our domain n≥2k), then there is a Frankl family G_R, on a core S of size t+2R and with required core intersection ≥t+R, where 0≤R≤C, and |I\G_R|<C binom(n−D,k−D). The family G_R need not be precisely extremal in this theorem's literal statement, and we do not assume it is.

Set B_D=binom(n−D,k−D) for 0≤D≤k. Select largest D such that B_D≥h/√n. This is well-defined: B_0=N≥h, B_k=1<h/√n for large k. The last inequality holds exponentially strongly since for fixed t, n/k→x=t+1 and
    lim k⁻¹ log h=(x−1)H(1/(x−1))>0,
with H(p)=−p log p−(1−p)log(1−p). There exists η>0 depending only on t such that D≤(1−η)k for large k: indeed B_D≤binom(n,k−D)≤exp[n H((k−D)/n)] when k−D≤ηk, and the exponent divided by k is uniformly as small as desired by making η small. This contradicts B_D≥h/√n if k−D<ηk. Thus B_D/B_{D+1}=(n−D)/(k−D)≤n/(ηk)=O_t(1). By maximality of D, B_{D+1}<h/√n, hence
    h/√n ≤ B_D ≤ C₀ h/√n.
In particular C⁻¹B_D>h/n for sufficiently large k. EKL applies and gives I\G_R of size O_t(h/√n). Also |G_R|≤alpha since the Frankl family is t-intersecting. Therefore
    |G_R\I|=|G_R|−|I|+|I\G_R|≤h/n+O_t(h/√n)=o(h).

Because |F|>alpha, F contains an adjacent pair A,B. They cannot both lie in the t-intersecting family G_R; call an endpoint outside G_R A. We have |A∩S|≤t+R−1. Choose Q⊂S of size t+R with |Q∩A|≤t−1: the minimum possible is max(0, |A∩S|−R)≤t−1, attained by taking as many of S\A as possible. Each set of the form Q∪U, with U a (k−t−R)-subset of [n]\(S∪A), belongs to G_R but meets A in fewer than t elements. No such set can belong to I, since A∈F and I consists of isolated vertices of G[F]. The number of choices is at least
    binom(n−k−t−2R,k−t−R).
This is Ω_t(h), uniformly in all integer R≤C. Indeed, writing M₀=n−k−t, m=k−t, the exact ratio to h is
    [binom(M₀−2R,m−R)]/[binom(M₀,m)]
      = (m)_R (M₀−m)_R /(M₀)_{2R},
where falling factorials are used. It tends to [p(1−p)]^R with p=1/(t), and R is bounded. This contradicts |G_R\I|=o(h), proving the claim.

## Scramble completion at equality

For completeness, the same elementary framework as the consolidated companion applies. Since |F|>alpha, its nonisolated vertices count exceeds h/n. Its number of nontrivial components is at most M=½ binom(2k,k): choose adjacent vertices A_i,B_i in each component, use both pairs (A_i\B_i,B_i) and (B_i\A_i,A_i). They are disjoint internally and intersect in each directed cross pair because distinct components have pairwise intersection of size ≥t and at most t−1 elements were deleted. Within the same component but opposite orientation the directed cross pair intersects in the nonempty exclusive part. Bollo­bás's set-pair inequality gives twice the component count ≤binom(2k,k) (each first size ≤k and second size k). Thus if M(r−1)<h/n, every F of size >alpha contains a connected induced subset of size at least r, and therefore a connected r-set. The scramble of all connected r-sets has hitting number exactly N−alpha.

Use ordinary Kneser graph as spanning subgraph. Its degree d₀ and Laplacian spectral gap g=d₀−binom(n−k−2,k−2)≥d₀/2 for sufficiently large k at n=W. Take r=ceil(2N/g). Then r≤N/2 for large k and both sides of any cut separating two scramble eggs have size at least r. Spectral cut bound gives |δ|≥g r(1−r/N)≥N. Furthermore r−1<2N/g≤4N/d₀. Hence M(r−1)<h/n if h d₀/(NM n)>4. This last ratio tends exponentially to infinity. Indeed its logarithm divided by k tends to
    J(x)=2(x−1)H(1/(x−1))−xH(1/x)−log 4
at x=t+1≥4, and
    J(4)=log(19683/16384)>0,
    J'(x)=log((x−1)^3/[x(x−2)^2])>0 for x>2.
The component bound and hitting/cut properties prove sn≥N−alpha. Always sn≤gon≤N−alpha, with upper from complement of an independent set. This establishes equality at n=W, and the prior consolidated theorem supplies all larger n and strict failure below W.

## Novelty and exact scope

The graph source explicitly asks threshold improvement, not a stability theorem. Our theorem applies prior sharp intersecting-family stability and the separate graph connected-scramble construction to settle the exact eventual threshold for every fixed t≥3. No claim of new AK stability, a full two-parameter threshold, fixed t=2, or any first theorem beyond available prior screening. Source version 3 current at previous direct check; reconfirm live repository and external prior before release. Same-program addendum to the already-frozen generalized Kneser result; not an independent named-conjecture count.
