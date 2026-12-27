# Expected vertex count of uniform random convex hulls strictly increases in every dimension

27 December 2026. Two independent internal cold mathematical audits passed; mathematical result and source scope checked; priority remains provisional. This generalizes the recently resolved dimension-three case by Dror Aiger, not a new proof of that case. No claim of full f-vector monotonicity in dimension four and above.

## Source and theorem

The precise expected-vertex monotonicity conjecture was posed by Van Hanh Vu, *Sharp concentration of random polytopes*, Geom. Funct. Anal. 15 (2005), 1284–1318, §8.1 p. 1311, DOI [10.1007/s00039-005-0541-8](https://doi.org/10.1007/s00039-005-0541-8) ([author-uploaded primary text](https://www.researchgate.net/publication/225714680_Sharp_concentration_of_random_polytopes)). The 2013 work below explicitly cites Vu's question and establishes the planar case; Aiger's 2026 proof treats dimension three. Bárány–Fradelizi–Goaoc–Hubard–Rote, Annales Henri Lebesgue 3 (2020), DOI [10.5802/ahl.44](https://doi.org/10.5802/ahl.44), §2.4 p. 706, again explicitly asks the uniform convex-body vertex question, distinguishing the known counterexample for nonuniform measures. The contribution here is all dimensions d≥4 for expected vertices, not the broader f-vector conjecture. The current [aiXiv problem page](https://aixiv.online/problems/monotonicity-of-expected-face-numbers-of-random-polytopes) lists only the 3D partial result at the time of this review.

O. Devillers, M. Glisse, X. Goaoc, G. Moroz and M. Reitzner, The monotonicity of f-vectors of random polytopes, Electron. Commun. Probab.18 (2013), DOI10.1214/ECP.v18-2469, arXiv:1211.7020, https://arxiv.org/abs/1211.7020, ask whether expected face numbers of convex hulls of iid uniform points increase with sample size for every convex body. They prove the planar vertex case and eventual facet monotonicity under a power asymptotic. The recent direct primary D. Aiger, Monotonicity of Expected Face Numbers of Random Polytopes in R3, arXiv:2612.05819v1 dated 3 Dec 2026, https://arxiv.org/pdf/2612.05819, Theorem1.1, proves strict monotonicity of all face counts in dimension three with explicit lower bound. Aiger reports discovery by an experimental Gemini 4 Carbon harness and Lean verification. His cap-centroid/empirical zonotope/cumulative-moment argument is the essential conceptual prior for the proof here, and is explicitly credited throughout. We extend that method to all dimensions by higher-codimension slice coupling, a dimension-dependent scalar comparison and a general binomial integral calculation. Independently indexed aiXiv source https://aixiv.online/problems/monotonicity-of-expected-face-numbers-of-random-polytopes labels the general problem unresolved, latest partial 3D solution; conventional all-d searches located no exact later theorem. Beermann–Reitzner (1706.08342), Bonnet et al beta/beta-prime facet-number results and earlier asymptotic work remain credited. Live repository commit queries 2612.05819, Devillers Glisse Goaoc, random polytope monotonicity, Aiger returned zero before work. WRS/Hexagon/EvidencePress indexed searches found no relevant exact result; specialist direct archive screening incomplete. Priority provisional.

**Theorem.** For every integer d≥2, every full-dimensional compact convex K⊂R^d, iid uniform X_i in K, P_n=conv(X_1,...,X_n), and n≥d+1,

    E f_0(P_{n+1}) > E f_0(P_n).

The assertion is classical for d=2 and proved by Aiger for d=3. Here the new range is every d≥4, including arbitrary nonsmooth K. In fact for d≥4 we prove a strict positive dimension-and-sample bound independent of K:
    E f_0(P_{n+1})−E f_0(P_n)
      > (d+1) binom(n,d+1) ∫_0^(1/2) w^(n−d−1) [(1−w)^d−w^d−d w^(d−1)(1−2w)] dw >0.
The all-face-count problem in d≥4 remains open under this argument. All volumes here are ordinary Lebesgue measures.

## 1. Normalize and recall the cap-centroid construction in dimension d

Affine invariance permits |K|=1 and centroid 0. Let C(u,w) be the cap {x∈K : u·x≥t(u,w)} of volume w∈(0,1), with unique threshold t. Let b(u,w)=w^−1∫_C x dx, B_w=conv{b(u,w): u∈S^(d−1)}, v(w)=|B_w|, q(w)=w^d v(w). This is Dupin's centroid body used in Aiger §4. The elementary facts of Aiger Lemma4.1 extend verbatim: t,b jointly continuous, h_w(u)=u·b(u,w)=w^−1∫_0^w t(u,s)ds>0, B_w lies strictly inside K, 0 in its interior, and q(w)=q(1−w).

For clarity, every intermediate slab in a full-dimensional convex body has positive measure, so each cap quantile is unique and continuity follows subsequence compactness and dominated convergence away from the null threshold plane. Distinct unit normals give different positive-volume caps: if caps coincide a.e., their two bounding planes must coincide on the open interior separating their two sides, forcing equal outward normals. The unique cap maximizing u·∫_C x among all sets of measure w is its upper cap, by subtracting the common threshold inside both integrals. Thus b(u,w) is uniquely exposed by u, and no other normal exposes the same b, because any other cap differs on positive measure. Every boundary point has a support normal and hence equals its unique exposed b. Each b lies inside K because any support plane of K has measure zero, and the compact hull of the b's lies inside K. h_w>0 follows from mean 0 and nonconstant upper-tail average. Opposite caps complementary give (1−w)B_(1−w)=−w B_w.

Write radial ρ_e(w)=ρ(B_w,e), and let u_w(e) be its unique outward normal at ρ_e e. Joint continuity of ρ and u follows compactness, positive uniform h_w on compact w intervals, and uniqueness of normal. Support derivative ∂_w h_w=(t−h_w)/w is jointly continuous; for fixed e, comparing support inequalities with normals at w and w+ε squeezes the radial difference quotient to
    ∂_w ρ_e = ρ_e (t−h_w)/(w h_w).
Indeed ρ_e(w+ε) e·u_w≤h_(w+ε)(u_w), and the reverse bound uses the normal at w+ε; e·u>0 locally uniformly. It follows by radial volume integration and uniform local bounds that v∈C¹(0,1) and
    Q(w):=v(w)−w v'(w)
      = (1/d)∫_(S^(d−1)) ρ_e(w)^d [d+1−d t(u_w(e),w)/h_w(u_w(e))] de.       (1)
We shall prove Q(w)<1 for w≤1/2, extending the pivotal Aiger inequality to every d≥4. We do not need to assert second derivatives or regularity of ∂K.

## 2. Reformulating the radial inequality

Fix e,u=u_w(e), b=ρ_e e, z*=λ b∈∂K, λ=ρ(K,e)/ρ_e>1, and H=u·z*=λ h_w(u)>0. Put x=1/λ, δ=1−x∈(0,1), τ=1−t/H. Reflect and translate Khat=z*−K, cap Chat=z*−C(u,w). There is a supporting unit normal ν of K at z*, with ν·z*>0. Define U(y)=u·y/H, V(y)=ν·y/(ν·z*). Then V≥0 on Khat, U,V each have mean 1 on Khat, and on Chat={U≤τ} each has mean δ. These statements follow from their values at the respective centroids z*, δz*. In particular τ>δ (nonzero cap thickness). The pointwise comparison desired in (1) is
    λ^d > d+1−d t/h_w.
Substitute λ=1/x, t/h_w=(1−τ)/x; multiply by x and rearrange to see this is equivalent to
    η:=τ−δ < (1−x^d)/(d x^(d−1)).                                  (2)
The following all-dimensional cap lemma proves (2).

## 3. Slice coupling with weighted first moments in any dimension

Use orthonormal coordinates in U-level planes; the ambient Jacobian for variable s=U(y) is H. Define A(s)=H times (d−1)-volume of the cross-section, f(s)=A(s)^(1/(d−1)), M(s)=H∫_slice V, m(s)=M(s)/A(s). The s range is [a,bmax] with a=min U, bmax=max U. On its interior, slices have positive relative volume (join a small interior ball with the supporting endpoints); f positive concave by Brunn–Minkowski. Weighted M≥0 and continuous on interior. The vital inequality for sλ=(1−λ)s0+λs1 is

    M(sλ) ≥ [(1−λ) f(s0)+λ f(s1)]^(d−1) [(1−λ)m(s0)+λ m(s1)].         (3)

Here we provide the generalization of Aiger's 2D slice proof in full, without a regularity assertion about transport maps in several dimensions. Rotate coordinates in each level plane so V is affine in s and its first coordinate r, V=c0 s+c1 r; if c1=0 use any r. At fixed s, r lies in an interval, and the fiber in the other d−2 coordinates has scaled volume ℓ_s(r)=H|fiber|_(d−2), positive continuous in the interior by convexity and Brunn–Minkowski (d≥4 suffices). The total A(s)=∫ℓ_s(r)dr. Define inverse distribution r_s(p), 0<p<1, for density ℓ_s/A(s); it is C¹ and r'_s=A(s)/ℓ_s(r_s). For sλ and rλ(p)=(1−λ)r_s0(p)+λr_s1(p), convexity of Khat and Brunn–Minkowski in d−2 dimensions give
    ℓ_(sλ)(rλ)^(1/(d−2)) ≥ (1−λ)ℓ_0^(1/(d−2))+λℓ_1^(1/(d−2)),
where ℓ_j=ℓ_sj(r_sj(p)). The scaling H cancels in this homogeneous inequality. Also rλ'= (1−λ) A0/ℓ0 + λ A1/ℓ1. The power form of Hölder,
    (∑ weight_j a_j)^(d−2)(∑ weight_j b_j) ≥ (∑ weight_j a_j^((d−2)/(d−1)) b_j^(1/(d−1)))^(d−1),
with a_j=ℓ_j^(1/(d−2)), b_j=A_j/ℓ_j, shows
    ℓ_(sλ)(rλ) rλ' ≥ [(1−λ)f0+λ f1]^(d−1).
Multiply by the nonnegative affine V at (sλ,rλ), integrate p∈(0,1), and change variable via the strictly increasing rλ (first on compact subintervals and then monotone convergence). Its image lies inside the actual slice interval; V is nonnegative there. The right side integrates affine V to (1−λ)m0+λm1. This proves (3). The same argument with V=1 recovers f concavity. Continuity M follows the weaker consequence M(sλ)≥(1−λ)^d M(s0), used in both directions with fixed nearby endpoints, squeezing as λ→0. No smoothness of slices needed.

Volume and moment conditions now read
    ∫_a^τ A=w, ∫_a^bmax A=1, ∫_a^τ sA=∫_a^τ M=wδ, ∫_a^bmax sA=∫_a^bmax M=1.

Set W(s)=∫_a^s A, L(s)=∫_a^s W, θ=L/W, η=θ(τ)=τ−δ, γ=(1−wδ)/(1−w), q=(1−w)^(1/d), Y=γ−s, and J=sup_(a<s≤τ)f(s)>0 (finite by compact Khat). We have γ>τ by the bulk mean, and γ>1.

## 4. Cone inequalities and general subsolution

The functions g=W^(1/d), h=(1−W)^(1/d) are concave by Brunn–Minkowski directly on nested cuts of Khat: convex combinations of cap points lie in the intermediate cap, likewise reversed caps. Both are C¹ on the interior in view of continuity A, and g'>0, h'<0. Their endpoint values are g(a)=0,g(bmax)=1,h(a)=1,h(bmax)=0.

First, monotonicity of −h' = f^(d−1)/(d h^(d−1)) gives f(s)≥J h(s) for s≥τ, by comparing with every earlier point and h≤1. Hence with A ds=−d h^(d−1) dh,
    (1−w)^−1∫_τ^bmax f(s) A(s) ds ≥ [d/(d+1)] q J.                  (4)
Second, the tangent upper bound for concave g up to s, extended backward to the point where the tangent reaches zero (which is ≤a), yields
    L(s)=∫_a^s g(t)^d dt ≤ g(s)^(d+1)/((d+1)g'(s))
       = d W(s)^2/((d+1) A(s)).
Therefore θ'(s)=1−L A/W²≥1/(d+1). At τ, η≤w^(1/d)/((d+1)g'(τ)). The same tangent on the forward interval until it reaches one, which occurs ≤bmax, gives
    (1−w)(γ−τ)=∫_τ^bmax (1−W) ds
       ≥ [1/g'(τ)] ∫_(w^(1/d))^1 (1−r^d)dr
       = [d−(d+1)w^(1/d)+w^((d+1)/d)]/((d+1)g'(τ)).
Using η bound and x=1−δ=(1−w)(γ−δ), obtain
    x/η ≥ d(1−w^(1/d))/w^(1/d).                                    (5)
All three are precisely Aiger Lemma6.1's higher-d analogues.

Let N(s)=∫_a^s M. For a<r<s≤τ<t<bmax, apply (3) to the slice at ξ∈[r,s] and the bulk slice t. The difference quotient as λ→0+ gives lower rate
    [(d−1) f(t)/f(ξ)−d] M(ξ)+ A(ξ)m(t).
This follows by expanding ((1−λ)f(ξ)+λf(t))^(d−1) and its affine m factor; remainder O(λ) after division uniformly on ξ∈[r,s], because f>0 continuous there and M,m bounded. Integrate; changing variable ξλ=(1−λ)ξ+λt on the left yields limiting expression
    ∫_r^s M + (t−s)M(s) − (t−r)M(r).
Move the nonpositive last term away, use f(ξ)≤J and M≥0, and let r↓a to get
    (t−s) M(s)+[d+1−(d−1) f(t)/J]N(s) ≥ m(t)W(s).
Average over the bulk with density A(t)/(1−w). Bulk means of t,m(t) are both γ, and (4) bounds mean f. Thus for s∈(a,τ],
    Y(s) N'(s)+αN(s)≥γW(s), α=d+1−d(d−1) q/(d+1).               (6)
Note Y≥γ−τ>0. Define c=(d+1)(1+α)/(d+2)=d+1−d(d−1)q/(d+2)>0. Then α−c=−d(d−1)q/((d+1)(d+2))<0, and 1+α−c=c/(d+1). With D=Y+cθ>0, Ntilde=γ L/D, directly differentiate using L'=W, Y'=−1, θ W=L. We get
    D²/γ [Y Ntilde'+α Ntilde−γ W]
      = L[(α−c)D + Y−cY θ']
      = L[(c/(d+1))(1−(d+1)θ')Y+c(α−c)θ] <0.
Indeed L,θ,Y>0 and θ'≥1/(d+1). From (6), derivative of Y^(−α)(N−Ntilde) is positive. Its limit at a is zero (L,N→0, D≥γ−τ, Y finite positive). Hence N(τ)>Ntilde(τ). Insert N(τ)=wδ, L(τ)=wη and rearrange:
    γ/δ−(γ−τ)/η < c.                                                (7)

## 5. Dimension-dependent scalar contradiction

Suppose (2) fails. Write z=1−x^d∈(0,1) and η≥z/(d x^(d−1)). Combining (5) gives
    z/[d(1−z)] ≤ η/x ≤ w^(1/d)/[d(1−w^(1/d))],
so z≤w^(1/d)≤2^(−1/d) and q^d=1−w≤1−z^d. Since γ=δ+x/(1−w) and γ−τ=x/(1−w)−η, the left in (7) is
    2+[x/(1−w)](1/δ−1/η)
       ≥ 2+ ψ_d(x)/(1−w),
where
    ψ_d(x)= x/(1−x) − d x^d/(1−x^d)
          = [∑_(k=0)^(d−1) k x^k]/[∑_(k=0)^(d−1) x^k].
Subtract 2 and multiply by q^d to get
    ψ_d(x) < (d−1) q^d−[d(d−1)/(d+2)]q^(d+1).
Convexity of t↦t^((d+1)/d), tangent at one, gives q^(d+1)≥((d+1)q^d−1)/d. Consequently
    ψ_d(x) < [(d−1)/(d+2)] (1+q^d)
             ≤ [(d−1)/(d+2)](2−z^d).                             (8)

We now show this impossible for every integer d≥4. The left ψ_d is strictly increasing in x>0 because its logarithmic derivative is the positive variance of k under weights x^k; it increases with d at fixed x by adding a strictly larger index. Define x_d=(1−2^(−1/d))^(1/d)≤x. It increases for d≥3, including real d, since derivative of log x_d equals d^−2[−log(1−e^(−u))−u/(e^u−1)] where u=(log2)/d<1/3; the first term >1 because 1−e^(−u)<1/3<e^−1, the second ≤1 by e^u≥1+u.

For d=5,6,7, respectively, use x_d>66/100,69/100,71/100. For d≥8 use x≥x_8>73/100 and ψ_d(x)≥ψ_8(x)>2. The exact elementary arithmetic bounds can be certified by the following integer inequalities: for rows d,A,B=(5,66,100),(6,69,100),(7,71,100),(8,73,100), 2(B^d−A^d)^d>B^(d²) is equivalent to x_d>A/B, and the exact ψ_d(A/B) fractions are respectively
    315267744/257284336 > 8/7,
    43164275145/28776833449 > 10/8,
    5479116619026/3134651029021 > 12/9,
    681663969057079/340501478077997 > 2.
Each follows direct integer multiplication. These exceed the right side of (8) even after discarding −z^d.

For d=4, if z≤4/5, then x≥(1/5)^(1/4)>2/3 and ψ_4(2/3)=66/65>1, again contradicting (8). If z>4/5, its right side <(2−(4/5)^4)/2=497/625<9/10, whereas x≥x_4>63/100 (same integer criterion) and ψ_4(63/100)=2173941/2276947>9/10. This exhausts dimensions. All arithmetic can be checked rationally, no numerics relied upon.

Therefore (2) holds on every ray, so radial integration (1) against ρ_K^d establishes Q(w)<1 for every 0<w≤1/2. This is the conceptual new all-dimensional geometric inequality, obtained by generalization of Aiger's dimension-three Cap-centroid inequality.

## 6. Empirical lift-zonotope identity, general d

We record and justify the general dimensional version of prior Aiger Proposition4.2. Let V_n=E|P_n|. For n≥d+1,
    V_n=(d+1) binom(n,d+1) ∫_0^1 (1−w)^(n−d−1) q(w) dw.            (9)

Here is a complete dimension-general argument. For N≥d+1 iid uniform points x_i almost surely any d are linearly independent and any d+1 affinely independent. Lift to vectors (1,x_i)/N in R^(d+1). Let Z_N be the zonotope sum of segments [0,(1,x_i)/N], and S_N(w) its slice at first coordinate w; let D_N be its projection on the remaining coordinates. For each point of D_N its vertical fiber is an interval with measurable endpoints w_−,w_+. Put G(w)=−(1−w)^(n−d). Fubini gives
    (n−d)∫_0^1 (1−w)^(n−d−1)|S_N(w)|dw = ∫_(D_N) [G(w_+)−G(w_−)] dz.
The zonotope facets are indexed by an unordered d-subset I of indices and each of two unit normals u to the affine hyperplane of x_i,i∈I, with t=u·x_i≠0. Its outward normal in R^(d+1) is proportional to (−t,u). Its parallelepiped consists of ∑_{u·x_j>t,j∉I}(1,x_j)/N plus ∑_{i∈I} s_i(1,x_i)/N, 0≤s_i≤1. This follows maximizing the linear functional on each segment separately. It has d free generators and is a facet; every facet arises this way because general position gives at most d free vectors for a nonzero support normal. Facet projects bijectively to a d-dimensional parallelepiped with Jacobian N^−d|det x_I|. It lies on top when t<0 and bottom when t>0. Apart from projections of lower-dimensional faces (measure zero) and ∂D_N, top and bottom partition into these respective projected facets: in the relative interior of a facet the sign of the vertical normal specifies upper or lower boundary, and a vertical-normal-zero facet would require a hyperplane through origin with d generator points, excluded. Distinct same-side facets intersect only in lower-dimensional faces. Thus equality becomes a sum over I and its two normals, with term
    sign(t)|det x_I| N^−d ∫_[0,1]^d (1−(B+∑s_i)/N)^(n−d) ds,
B=# j outside I with u·x_j>t. Signs match: top uses G(w_+) negative and t<0; bottom uses −G(w_−) positive. Conditional on I, B binomial(N−d,W), W=|{x∈K:u·x>t}|. As N→∞, B/N→W in L², with uniform sampling error O(N^−1/2) (n,d fixed). Determinants uniformly bounded. Since binom(N,d)/N^d→1/d!, expectation of the sum tends to
    (1/d!) E [∑_normals sign(t)|det X_I| (1−W)^(n−d)].
By signed pyramid formula, for a full-dimensional simplicial polytope the volume equals the sum over outward facets of their signed volume with apex origin, sign(t)|det X_I|/d!, even if origin outside (divergence theorem for vector x/d). For each I in the random n-point hull its oriented simplex is outward facet exactly when all other n−d points lie on the inner side; this has conditional probability (1−W)^(n−d). Consequently the last display is V_n/binom(n,d).

For completeness, fixed-w slices converge in volume to wB_w. Their support function maximizes N^−1∑ c_j u·x_j under 0≤c_j≤1, ∑c_j=Nw. Its upper bound is wt(u,w)+N^−1∑(u·x_j−t)_+; a feasible lower bound is choose all cap points with c=1 then scale down if cap count exceeds Nw, or spread necessary remainder over noncap points, giving error at most R times |empirical cap fraction−w| from empirical cap sum (K inside radius R). Law of large numbers and finite directional nets, uniform Lipschitz bounds in u, give support convergence uniformly in probability to cap integral w h_w(u), hence Hausdorff convergence. Volume is continuous for bounded convex compact sets, e.g. via support multiplicative comparison to wB_w containing a ball. |S_N(w)|≤w^d because each point lies in wK; dominated convergence over w proves (9) from Fubini identity since (n−d)binom(n,d)=(d+1)binom(n,d+1). For n=d, V_d=0.

## 7. Positive kernel and vertex monotonicity

Efron identity via conditioning on all but one sample says E f_0(P_{n+1})=(n+1)(1−V_n). Let ∆_n be its difference from E f_0(P_n), i.e.
    ∆_n=1−[(n+1)V_n−n V_(n−1)].
Put K_n=n−d−1≥0, C_n=(d+1)binom(n,d+1). Fold (9) using q(w)=q(1−w). Define for 0<w≤1/2
    κ(w)=w^d(1−w)^K_n + w^(n−1)−(K_n/n)w^(n−2),
    G_n(w)=w² κ(w).
For K_n≥1,
    κ=w^d(1−w)[(1−w)^(K_n−1)−w^(K_n−1)] +(d+1)/n w^(n−2)>0,
and when K_n=0 the two monomials of κ are both positive. A direct differentiation yields
    G_n'=w^(d+1){(n+1)[(1−w)^K_n+w^K_n]−K_n[(1−w)^(K_n−1)+w^(K_n−1)]},
where last term omitted if K_n=0. Thus using n binom(n−1,d+1)=K_n binom(n,d+1) (also holds zero) gives
    (n+1)V_n−nV_(n−1)=C_n ∫_0^(1/2) G_n'(w)v(w)/w dw.
Integration by parts on [ε,1/2] with (v/w)'=−Q/w² and G_n(ε)v(ε)/ε→0 (v≤1, G_n=O(w^(d+2)) near zero, d≥4) yields
    (n+1)V_n−nV_(n−1)=C_n [2/(n 2^n) Q(1/2)+ ∫_0^(1/2) κ(w) Q(w) dw].
At midpoint use q'=0 by symmetry, giving Q(1/2)=(d+1)v(1/2), and G_n(1/2)=(d+1)/(n 2^n). Integrals converge: 0<Q(w)<1 (v decreasing since h_w decreases; alternatively radial derivative sign). Therefore Q<1, κ>0 imply strictly
    ∆_n > 1−C_n[2/(n 2^n)+∫_0^(1/2) κ(w)dw].
For baseline, beta integral C_n^−1=∫_0^1 w^d(1−w)^K_n dw. Fold, subtract κ and the boundary contribution, simplifying:
    C_n^−1−∫κ−2/(n 2^n)
       = ∫_0^(1/2) w^K_n [(1−w)^d−w^d] dw − d/(n(n−1)2^(n−1))
       = ∫_0^(1/2) w^K_n [(1−w)^d−w^d−d w^(d−1)(1−2w)] dw.
Here ∫_0^(1/2) w^(n−2)(1−2w)dw=1/[n(n−1)2^(n−1)], and K_n+d−1=n−2. Strict positivity of the integrand on (0,1/2) follows convexity of t^d and d>1, comparing the upper endpoint 1−w to the tangent at w. This proves theorem and explicit bound.

## 8. Scope and credit

The direct three-dimensional Aiger paper reports actual Lean formalization of its theorem; ours is a distinct mathematical generalization, not Lean verified and not an external endorsement. The exact substantive advance is full all-dimensional expected vertex monotonicity for arbitrary convex bodies, including higher dimensions d≥4 not covered in Aiger. The proof adapts Aiger's cap centroid method, with higher-dimensional fiber coupling by Brunn–Minkowski and Hölder, general d coefficient in cumulative ODE and uniform scalar proof, and simple all-dimensional binomial integral sign. No new d2/d3 solution claimed, no unrestricted f-vector claim, no set-inclusion monotonicity, no general nonuniform/log-concave distribution claim. All use of existing mathematical literature credited, no human peer review or confirmed priority.
