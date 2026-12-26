# A uniform linear-in-dimension-and-colors bound for alternating Tverberg partitions

26 December 2026. The mathematical arguments have passed independent internal audits. Publication priority and external peer review remain provisional.

## Abstract

Roldán-Pensado asks in Question 3 of *Alternating Tverberg partitions with tolerance* whether the number c_0(d,r) of points needed for the alternating partition of any order-type homogeneous sequence into r intersecting convex hulls satisfies c_0(d,r)≤Cdr with an absolute constant C. The previous bounds in that paper are linear in either parameter only when the other is fixed. We give an affirmative answer using random Cauchy projections of normalized separating affine functions. The key dimension-free lemma lower-bounds the probability of opposite signs of Cauchy projections of any two real ℓ¹-unit vectors by their ℓ¹ distance times 2 log(2)/π². A sign-change budget for every affine function on an order-type homogeneous sequence then controls the total ℓ¹ variation of the separating vectors. Every r consecutive alternating points expend at least half a unit of this variation when the hulls are disjoint. The argument gives the explicit bound
    c_t(d,r) ≤ rt + (r−1)(floor(π² d/log 2)+1)+1
for all d≥1, r≥2, t≥0. This solves Question 3 in full, without solving the exact threshold questions.

## 1. Source and statements

E. Roldán-Pensado, *Alternating Tverberg partitions with tolerance*, arXiv:2612.40327v1 (24 December 2026), https://arxiv.org/pdf/2612.40327, printed pp. 2–3 and 9. An ordered point sequence X=(x_1,...,x_n) in R^d is order-type homogeneous if every increasing (d+1)-tuple has the same nonzero orientation. The alternating partition has A_j={x_i : i≡j mod r}, where residue 0 denotes r. It has tolerance at least t if for every deletion Y⊂X with |Y|≤t the convex hulls conv(A_j\Y) have nonempty common intersection. The least n for which every such sequence has this property is c_t(d,r). Question 3 asks if an absolute constant C gives c_0(d,r)≤Cdr for all d,r. Question 1 separately asks exact additive dependence on t and Question 2 asks equality of moment-curve and arbitrary homogeneous thresholds; neither of those exact questions is claimed solved here.

The source Theorem 2 gives
    c_t(d,r) ≤ rt+(r−1)(floor(rd/2)+1)+1;
and its Helly corollary provides alternate bounds in larger r. The source §2 sign-change argument and inequality (1) concerning tolerance are credited. Our result removes the additional growing factor in the simultaneous d,r regime. We use the exact source model, allowing arbitrary order-type homogeneous configurations, not only the moment curve.

**Theorem 1.** For every d≥1, r≥2 and t≥0,
    c_t(d,r) ≤ rt+(r−1)(floor(π² d/log 2)+1)+1.             (1)
In particular an absolute constant C=π²/log 2+2 suffices for c_0(d,r)≤Cdr, and more generally c_t(d,r)≤rt+Cdr.

The proof is based on the following standalone probabilistic bound.

**Lemma 2.** Let a,b∈R^r satisfy ||a||_1=||b||_1=1, and let W=(W_1,...,W_r) have independent standard symmetric Cauchy coordinates, each with characteristic function e^{−|s|}. Then
    P(sign(W·a) ≠ sign(W·b)) ≥ (2 log 2/π²)||a−b||_1.    (2)
The vectors may have arbitrary signs and zero entries.

## 2. A dimension-independent Cauchy sign metric lower bound

Proof of Lemma 2. Set U=W·a, V=W·b, δ=||a−b||_1∈[0,2]. By stable characteristic functions,
    E exp(i(sU+tV)) = exp(−||sa+tb||_1),   s,t∈R.
Both U and V are individually standard symmetric Cauchy, hence have continuous distributions and never equal zero with positive probability.

For positive s,t put
    D(s,t) = e^{−|s−t|} − e^{−||sa−tb||_1}
           + e^{−||sa+tb||_1} − e^{−(s+t)}.
The two differences on the right are separately nonnegative: reverse triangle inequality gives ||sa−tb||_1≥|s−t|, and triangle inequality gives ||sa+tb||_1≤s+t. The product-of-sines identity gives
    E[sin(sU)sin(tU)−sin(sU)sin(tV)] = D(s,t)/2.
We derive the exact nonnegative integral representation
    P(sign U≠sign V) = (1/π²)∫_0^∞∫_0^∞ D(s,t) ds dt/(st).    (3)
For rigor, fix R>1 and use H_R(x)=∫_{1/R}^R sin(sx) ds/s. The family H_R is uniformly bounded for all R,x: substituting y=s|x|, integrate over the part y≤1 by |sin y|/y≤1 and the part y≥1 by integration by parts, which has a uniform endpoint and integral bound. The classical Dirichlet integral gives H_R(x)→(π/2)sign x as R→∞ for x≠0, and the same with sign 0=0 at x=0. Fubini on the compact integration rectangle gives
    E[H_R(U)^2−H_R(U)H_R(V)]
       = (1/2)∫_{1/R}^R∫_{1/R}^R D(s,t) ds dt/(st).
Bounded convergence on the left and nonnegative monotone convergence on the right justify the limit without any Cauchy moment assumption. The left limit is (π²/4)(1−E sign U sign V)=(π²/2)P(sign U≠sign V), proving (3).

We now discard the second nonnegative difference in D. In the first term substitute t=us, u>0. The measure ds dt/(st) becomes ds du/(su). Tonelli applies because the integrand remains nonnegative. For fixed u≠1, both A=|1−u|>0 and B=||a−ub||_1≥A. Directly by the identity e^{−As}−e^{−Bs}=∫_A^B s e^{−ys}dy and Tonelli,
    ∫_0^∞ (e^{−As}−e^{−Bs}) ds/s = ∫_A^B dy/y = log(B/A).
Thus (3) implies
    P(sign U≠sign V) ≥ (1/π²)∫_0^∞
           log(||a−ub||_1/|1−u|) du/u.                       (4)
The value at u=1 is irrelevant to Lebesgue integration. If δ=0 the lemma is trivial. Suppose δ>0. For u=1±v with 0<v<δ/2≤1, the reverse triangle inequality gives
    ||a−ub||_1 ≥ ||a−b||_1 − |u−1| ||b||_1 = δ−v > v.
In (4) restrict to these two intervals adjacent to 1. Pairing them yields
    ∫_0^∞ log(||a−ub||_1/|1−u|) du/u
       ≥ ∫_0^{δ/2} log((δ−v)/v) [1/(1−v)+1/(1+v)] dv
       ≥ 2∫_0^{δ/2} log((δ−v)/v) dv
       = 2δ log 2.
Here 1/(1−v)+1/(1+v)=2/(1−v²)≥2, and the logarithm is positive on the interval. At δ=2 the lower endpoint of u is 0, excluded; the inequality and improper integral remain justified by nonnegative integration on open intervals. For the final equality substitute v=δz and compute
    ∫_0^{1/2}[log(1−z)−log z]dz = log 2,
using elementary antiderivatives with z log z→0 at 0. Dividing by π² proves (2). This proof requires only the exact stable characteristic function and Dirichlet integral, no approximation to a sign-collision kernel. ∎

## 3. Separation of convex hulls with zero-sum affine functions

Suppose n≥r, so all r color classes are nonempty. If their compact convex hulls K_j=conv(A_j) have empty common intersection, we claim there exist affine functions f_j:R^d→R such that
    ∑_{j=1}^r f_j(x)=0 for every x,
    f_j(x)>0 for x∈K_j.                                     (5)
For completeness, let K=K_1×...×K_r in (R^d)^r and let Δ={(x,...,x):x∈R^d} be the diagonal subspace. Its orthogonal projection to Δ^⊥ is denoted P. Since K is compact convex and disjoint from Δ, P(K) is compact convex and does not contain zero. Let v∈P(K) minimize Euclidean norm. Then v≠0, v∈Δ^⊥ and v·P(y)≥||v||²>0 for every y∈K by differentiation along segments in the convex set. Write v=(v_1,...,v_r), ∑v_j=0. Since v is orthogonal to Δ, v·P(y)=v·y. Put m_j=min_{x∈K_j}v_j·x and M=Σ_j m_j. The minimization of v·y over product K separates into these coordinate minima, so M≥||v||²>0. Define f_j(x)=v_j·x−m_j+M/r. Then ∑f_j identically zero and f_j≥M/r>0 on K_j, proving (5).

## 4. The affine sign-change budget

For an order-type homogeneous sequence X in R^d, any real affine function g which is nonzero at every x_i has at most d sign changes in the ordered list g(x_1),...,g(x_n). This is the elementary crossing property used in source §2; here is a direct proof. If it has more than d changes, choose a subsequence of d+2 points on which its signs strictly alternate. Their (d+1)×(d+2) augmented coordinate matrix with columns (1,x_i) has one-dimensional nullspace since every d+1 selected points are affinely independent. The alternating cofactor vector is a nonzero null vector; all its coefficients are nonzero and their signs strictly alternate, since all d+1 minors in their inherited order have the same orientation. Orient the vector so its signs agree with the alternating signs of g on this subsequence. Affinity and the augmented null relation imply Σ coefficient_i·g(x_i)=0, whereas every summand is strictly positive, contradiction. If fewer than d+2 points exist the bound is automatic.

## 5. Total variation and the bound

Assume for contradiction a homogeneous sequence has empty common intersection of its r alternating convex hulls. Choose (5), and let
    z_i=(f_1(x_i),...,f_r(x_i)),   a_i=z_i/||z_i||_1.
Each z_i is nonzero since its own color coordinate is positive. Every a_i sums to zero and has ℓ¹ norm 1. Hence its positive mass and absolute negative mass are both 1/2.

Draw the single common independent Cauchy vector W across the whole sequence. The function g_W(x)=Σ_j W_j f_j(x) is affine. For each fixed i, W·a_i is standard Cauchy, so with probability one none of the finitely many points has zero projection. The signs of g_W(x_i) and W·a_i agree because normalization is positive. Therefore the sign-change count along the ordered sequence is at most d almost surely. By linearity of expectation and Lemma 2,
    d ≥ Σ_{i=1}^{n-1} P(sign(W·a_i)≠sign(W·a_{i+1}))
      ≥ (2 log 2/π²) Σ_{i=1}^{n-1} ||a_{i+1}−a_i||_1.      (6)
No independence of successive changes is claimed or necessary.

Every block of r consecutive vertices contains one from each color. If it begins at p, then for each coordinate j with (a_p)_j<0 there is an index q in that block with (a_q)_j>0 (the point of color j). Thus its coordinatewise accumulated variation is at least |(a_p)_j|. Summing over coordinates and using zero sum and norm one, we obtain
    Σ_{i=p}^{p+r−2} ||a_{i+1}−a_i||_1 ≥ 1/2.             (7)
Partition consecutive edges of the sequence into floor((n−1)/(r−1)) blocks of r−1 edges, each giving r vertices, sharing endpoints only. Using (6) and (7) gives
    floor((n−1)/(r−1)) ≤ π² d/log 2.                       (8)
At
    n=(r−1)(floor(π² d/log 2)+1)+1
this is impossible, so every such homogeneous sequence has intersecting alternating convex hulls. This proves (1) for t=0. Its RHS is at most Cdr with C=π²/log 2+2, explicitly c_0(d,r)≤(π²/log 2+2)dr: use d≥1, r≥2 and floor≤identity.

For t≥0, take c_0(d,r)+rt points, partition them into consecutive full blocks of r points plus a possibly incomplete final block. For any deletion of at most t points, discard entire blocks containing a deleted point, including incomplete final block if needed. At most rt points disappear; at least c_0(d,r) remain. The surviving subsequence still has the alternating color order: removing complete blocks removes multiples of r, and removing the final incomplete block changes no earlier color. Its points are order-type homogeneous by inheritance. Hence their alternating convex hulls intersect, and including back any points not deleted only enlarges the hulls. This is source inequality (1); combining proves the claimed tolerance bound. ∎

## 6. Scope and prior audit

This is a full positive answer to Question 3 in the current source, and applies to arbitrary homogeneous sequences. It also establishes uniform O(dr+rt) point count for that exact tolerant alternating model. It does not give exact c_t, establish equality c_t=c_0+rt, or prove equality between moment-curve and all homogeneous configurations. The new argument combines the source's affine crossing property with a dimension-independent Cauchy sign metric bound; no claim of sharp constant.

The general idea of sign stable projections is known: P. Li, G. Samorodnitsky and J. Hopcroft, *Sign Cauchy Projections and Chi-Square Kernel*, NeurIPS 2013, https://proceedings.neurips.cc/paper/2013/hash/3210ddbeaa16948a702b6049b8d9a202-Abstract.html, and extended manuscript arXiv:1308.1009, §3–4, https://arxiv.org/pdf/1308.1009. Their Theorem 1 focuses on nonnegative vectors and an upper bound/approximations to sign collision. We do not claim sign Cauchy projection itself or the stable law as new. Our explicit signed ℓ¹ separation lower bound is proved self-containedly and used to solve the Tverberg question regardless of its standalone priority. Classical Dirichlet integration and the alternating-cofactor crossing criterion are not novel.

Conventional literature searches on 26 December 2026 for the source ID, title, Question 3, linear dimension-color dependence, Cauchy signs and alternating Tverberg did not reveal an exact solution. This is not a comprehensive priority determination. The mathematical proof has passed independent internal audits; no proof-assistant verification or external peer review is claimed.
