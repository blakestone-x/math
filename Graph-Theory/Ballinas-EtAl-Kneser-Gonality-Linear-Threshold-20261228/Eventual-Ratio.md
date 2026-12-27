# Eventual Kneser gonality above an explicit ratio 2.377503…

**Status:** independently internally audited; external priority provisional. Same program, not a new named problem count. Companion to the connected-scramble n≥4k theorem. No generalization to intersecting Kneser graphs or claim of optimal threshold.

## Statement and primary source

Ballinas, Caine, Hopkins and Rivera Laboy, *On the gonality of Kneser graphs*, arXiv:2609.00258v3, §6 Question 6.1 asks, for each k, the minimal threshold f(k) beyond which the gonality of KG(n,k) equals C(n−1,k). See https://arxiv.org/abs/2609.00258v3 and https://arxiv.org/pdf/2609.00258v3. The source proves the equality above a quadratic bound. The separately audited companion “Linear Threshold/Hilton–Milner/Doubled Bollobás/Connected Scramble” obtains n≥4k. Here the improvement is asymptotic, using a different spectral stability mechanism.

Let c_* be the unique real c>2 satisfying

F(c)=3(c−1)log(c−1)−2(c−2)log(c−2)−c log c=0.

Then c_*=2.37750313675… . For every ε>0 there is K(ε) such that for all integers k≥K(ε), n≥(c_*+ε)k,

sn(KG(n,k))=gon(KG(n,k))=C(n−1,k).

In particular limsup_{k→∞} f(k)/k≤c_* (under the source threshold convention, immaterial integer rounding). The ratio c_* comes from this proof's d²/N criterion; it is not asserted sharp.

## 1. Notation, spectral cut estimates and choice of egg

Write N=C(n,k), d=C(n−k,k), α=C(n−1,k−1), p=k/n=α/N, h=C(n−k−1,k−1)=pd/(1−p). It suffices to prove the theorem on a compact ratio interval c=n/k∈[c0,4], where c0=c_*+ε>2; for c0>4 this interval is empty and the n≥4k companion suffices, as it does for all n≥4k. All constants below may depend on c0 but not k,n. Assume k≥3.

Stirling's formula, uniformly for c in this interval, gives log(d²/N)=kF(c)+O(log k). The log k error follows from applying log m!=(m+1/2)log m−m+O(1) to n,k,n−k,n−2k, each comparable to k. Furthermore F(2+)=-2log2<0, F(3)=6log2−3log3>0, and F'(c)=log((c−1)^3/[c(c−2)^2])>0 since (c−1)^3−c(c−2)^2=c²−c−1>0. Thus d²/N→∞ uniformly, exponentially, and d→∞ uniformly. Numerical root obtained by bisection, not needed in proof.

The ordinary Kneser spectrum is λ_j=(-1)^j C(n−k−j,k−j), j=0,…,k. Magnitudes decrease; λ_0=d, λ_1=−h, λ_2=d[k(k−1)/( (n−k)(n−k−1))]. In particular λ_2/d≤(k/(n−k))²≤(c0−1)^−2. Let γ=1−(c0−1)^−2>0 and r=ceil(2N/(γd)). Then r≥2, r/N→0, r/h→0 uniformly. For large k, r≤N/2. For any subset U of size u with r≤u≤N−r, its cut satisfies

e(U,Uᶜ) ≥ (d−λ_2)u(1−u/N) ≥ γ d r/2 ≥ N.

The inequality follows by splitting the indicator into its mean and orthogonal component in the Laplacian Rayleigh quotient, using counting inner product. Therefore the connected r-vertex scramble (all connected vertex sets of size exactly r) has egg-cut number at least N (if there is no eligible cut, interpret as infinity). Its hitting number will be at least N−α if every (α+1)-vertex induced subgraph has a connected component of size at least r. Indeed otherwise removing an arbitrary <N−α vertices leaves ≥α+1 and an egg disjoint from the removed set. Every connected finite graph of order at least r has a connected induced vertex set of size r, by successively deleting leaves of a spanning tree.

## 2. Any almost independent family of size α+1 has a large component

Suppose ℑ has α+1 vertices and no component of size ≥r. Its maximum induced degree Δ≤r−2. Let f=1_ℑ under uniform probability on the k-slice, a=E f=p+1/N. Decompose f=a+f_1+f_{>1} in the constant, degree-one centered affine, and remaining orthogonal subspaces. Here the degree-one Kneser eigenspace is precisely the span of centered membership indicators, and the higher eigenvalues are bounded below by −C(n−k−3,k−3). This follows from the standard spectrum with eigenvectors from the inclusion filtration; a direct justification below.

Since ||f−a||²=a(1−a),

E[fAf] ≥ da²−h a(1−a)+[h−C(n−k−3,k−3)]||f_{>1}||².

The first two terms combine to (d+h)a(a−p)≥0, because h/(d+h)=p. The gap in brackets is at least hγ, since the ratio of the smaller magnitude to h is (k−1)(k−2)/[(n−k−1)(n−k−2)]≤(c0−1)^−2. Also h/d≥1/3 for c≤4. On the other hand E[fAf]≤aΔ≤r. Hence

||f_{>1}||²≤ 3r/(γd)= O(N/d²)→0.

Use Yuval Filmus, *Friedgut–Kalai–Naor theorem for slices of the Boolean cube*, CJTCS 2016 article 14, Theorem 3.1 (primary PDF https://www.cs.toronto.edu/~yuvalf/FKN-Slice.pdf, printed p.4; publisher https://cjtcs.cs.uchicago.edu/articles/2016/14/contents.html). In its notation ε is squared L² error. For p=k/n≤1/2, the theorem approximates either f or 1−f by the maximum of at most max(1,O(sqrt(error/p))) coordinate indicators, with absolute constants. In particular for p∈[1/4,1/c0] and sufficiently small uniform error, f is within O(error) squared L² of a constant, dictator or complement dictator. The theorem's requirement 2≤k≤n−2 holds. Since the mean a tends uniformly to p, bounded away from 0,1,1/2, neither constants nor a complement dictator (mean 1−p) are possible; the first-moment difference is bounded by the L² norm error. Thus f differs from a star I={X:i∈X} on o(N) vertices uniformly. Put S=I\ℑ, B=ℑ\I, t=|S|. Then |I|=α, |B|=t+1, and t/α=o(1).

## 3. Exact star/nonstar bipartite expansion

Consider disjointness incidence M with rows nonstar k-sets and columns the (k−1)-sets obtained by deleting i from star members. Each row has h neighbors among star columns; each column has d neighbors among nonstar rows. Its largest singular value is sqrt(hd); all other singular values are at most

σ = h sqrt((k−1)/(n−k−1)).

In particular σ/h≤(c0−1)^−1/2<1 uniformly. Here is a direct proof, including the spectrum identities used above.

On an m-element ground set let V_l be real functions on l-subsets with counting inner product. U_l:V_l→V_{l+1} sums over the l-subsets of its argument; D_{l+1}=U_l^*. Direct counting gives D_{l+1}U_l−U_{l−1}D_l=(m−2l)I, with absent operators zero at level zero. Let H_j=ker D_j. For b≥j define L_{j,b}v(X)=Σ_{J⊂X, |J|=j}v(J), equal to U^{b−j}v/(b−j)!. Repeated commutation yields DU^t v=t(m−2j−t+1)U^{t−1}v, so

||L_{j,b}v||²=C(m−2j,b−j)||v||², j≤b≤m−j.

For l≤m/2 the subspaces L_{j,l}(H_j), j=0,…,l, span orthogonally: use V_l=im U_{l−1}⊕ker D_l inductively, injectivity of U below half from the positive commutator, and the displayed recurrence for orthogonality. The same orthogonality for their lifted images at b>m/2, when j≤m−b, follows by moving powers of U across the inner product and applying D to the larger-degree harmonic vector.

For the Kneser adjacency at level k with ground size n, A L_{j,k}v(X)=C(n−k−j,k−j)Σ_{J⊂[n]\X}v(J)=(-1)^j C(n−k−j,k−j)L_{j,k}v(X). The second equality follows by expanding each 1_{J∩X=∅}=Σ_{T⊂J∩X}(-1)^|T| and summing v(J): the terms with |T|<j vanish because iterated D kills v. This independently yields all eigenvalues and the first-degree eigenspace assertion.

Now set m=n−1, a'=k−1, b'=n−k−1. Complement the nonstar rows; M becomes the rectangular inclusion matrix W from a'-subsets to b'-subsets. By counting pairs J⊂A⊂X, W L_{j,a'}v=C(b'−j,a'−j)L_{j,b'}v. Since j≤a' and b'≤m−j, the norm formulas above show W has squared singular values

s_j²=C(b'−j,a'−j) C(m−a'−j,b'−a'), 0≤j≤a'.

Their ratios to s_0²=hd are

s_j²/(hd)=(a')_j (m−b')_j /[(b')_j(m−a')_j],

with falling factorials. Consecutive ratios decrease because a'<b' and m−b'<m−a'. Therefore s_1²/(hd)=(k−1)k/[(n−k−1)(n−k)]. Using d/h=(n−k)/k gives the claimed σ/h.

Decompose indicators of B and S into constant and centered parts. The rectangular mixing bound from the singular value σ gives

e(B,S) ≤ h|B||S|/α + σ sqrt(|B||S|).

(Indeed the constant term follows from the row degree h; the centered norms are at most sqrt of the respective sizes.) Since |B|=t+1≥1,

e(B,S)/(h|B|) ≤ t/α+σ/h ≤ o(1)+(c0−1)^−1/2.

Hence for all sufficiently large k some vertex of B has at least c_1 h neighbors in I\S, where c_1=(1−(c0−1)^−1/2)/2>0. These neighbors are in ℑ, contradicting Δ≤r−2 since r/h→0. No assumption of small absolute number of missing star vertices is needed. This completes the large component proof.

## 4. Gonality equality and limits of the result

The scramble constructed in §1 has hitting number ≥N−α and egg-cut number ≥N. Consequently sn≥N−α. The standard scramble bound sn≤gon holds for finite connected graphs. For every independent set of size α the divisor assigning one chip to each complementary vertex has rank at least one: for an independent vertex x, fire the complement of {x}; every other vertex sends at most one chip to x because the graph is simple, and x receives d>0 chips. Complement vertices already have a chip. Thus gon≤N−α. The graph is connected for n>2k: distance-two connections include adjacent k-sets differing in one element since their union has size k+1 and n≥2k+1, leaving a disjoint k-set. This proves equality on [c0,4]. Combining with the earlier n≥4k companion proves the statement for all larger n (dependent on that independently audited result). No uniform quantitative threshold at ε=0 is claimed; no statement for fixed small k below 4k follows from this proof.

## 5. Prior scope

Core prior: source above; standard spectrum and scramble bound; Filmus Theorem 3.1; Yu–Xu–Wu–Zheng (2023 online) exact second restricted edge connectivity; Chau–Ellis–Friedgut–Lifshitz, arXiv:2312.06370v4, Corollary 1.2 (https://arxiv.org/abs/2312.06370), induced maximum degree Ω(h) for n>10000k in the s=1 specialization; indeed that large-constant regime combined with cut expansion also leads to eventual gonality equality, not new here. Exact new candidate scope is the near-2.3775 ratio range via balanced-slice stability and star/nonstar expander mixing, distinct from sparse-slice n≫k. The connected scramble n≥4k base is a separate internal result and is explicitly credited. Primary Filmus PDF Theorem 3.1 verified directly; its universal O constants imply the uniform convergence used here. Direct live repo code search for “Kneser gonality Filmus” yielded zero, direct LeftToSolve Github issues for source exact ID 2609.00258 yielded zero, conventional searches for exact gonality + FKN or source ID + WRS/AIProofWatch/Hexagon found source mirrors but no matching improvement. This is a limited negative gate, not a first-priority guarantee; complete direct specialist archive index unavailable in this pass. Generalized Kneser lane separate; no overlap or claim on that case.