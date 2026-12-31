# The limiting zero-dimensional persistence law and its exact inverse

## Abstract

We establish an exact inverse theorem for the thermodynamic law of rescaled minimum-spanning-tree edge lengths: the limit determines the distribution of density values, equivalently the Lebesgue decreasing rearrangement of the density, and no further spatial geometry. We derive an explicit Poisson component expansion with a uniform truncation bound, and a self-contained local-score law of large numbers for arbitrary sampling probabilities on R^d in any fixed norm, without bounded-support assumptions. The limiting atom at zero is the singular mass and the positive part is the Poisson scale mixture. The compact Euclidean mixture and ordinary absolutely continuous component count have earlier proofs, credited below. Our new central scope is analytic log-deconvolution and the exact inverse classification.

## 1. Source, conventions and theorem

H. Adams, M. Aminian, E. Farnell, M. Kirby, C. Peterson, J. Mirth, R. Neville, P. Shipman and C. Shonkwiler, *A fractal dimension for measures via persistent homology*, arXiv:1808.01079v4, https://arxiv.org/pdf/1808.01079, §6, p.15 (PDF page 15), formulate Conjecture 6.1 for the pointwise limiting empirical CDF of n^(1/d)-rescaled persistence lengths from a compactly supported absolutely continuous probability. Conjecture 6.2 asks that for a uniform law on a positive-volume compact set the limit depend only on ambient dimension, homological degree and volume. Their Questions 1 and 2 request the limiting distribution for uniform balls, cubes and unit-volume compact sets. They compute the dimension-one uniform interval law and discuss higher ambient dimensions experimentally.

We address homological degree zero, with the source's convention that edges enter the filtration at interpoint distance, so the finite barcode lengths are the n−1 minimum-spanning-tree edge lengths. If using a convention where the Čech filtration parameter is the ball radius (half interpoint distance), divide the edge lengths and the limit variable by two.

Classical antecedents include Penrose's *Random Geometric Graphs* (Oxford University Press, 2003, DOI:10.1093/acprof:oso/9780198506263.001.0001), specifically the component count in the thermodynamic limit, Hiraoka–Shirai–Trinh (Ann. Appl. Probab. 2018) and Divol–Polonik (J. Appl. Comput. Topol. 2019; arXiv:1807.03678v5, Remark 4.5(a), equation (4.7), density-mixture formula in their compact L^p setting). Our own earlier general compact-measure theorem, *Adams–Aminian arbitrary-measure persistence diagram LLN*, December 28, 2026, §§1–3, https://github.com/blakestone-x/math/blob/66dd4253cc2dfc9aeda99be17048b8bce3bfb64c/Topology/Adams-Aminian-Arbitrary-Measure-Persistence-Diagram-LLN-20261228/README.md, already establishes the compact arbitrary-measure result across all degrees (labeled normalization away from the diagonal), and in particular the positive H0 mixture and compact power moments. We therefore do not claim a first compact-measure H0 law or first density-mixture formula. The distinct contributions here are the exact inverse density-rearrangement characterization, explicit universal Poisson series with uniform error, and a self-contained all-probability proof for any norm without bounded support, with the singular mass explicitly represented at zero. No higher-homological-degree claim is made.

Fix d≥1 and any norm ||·|| on R^d. Let μ be any Borel probability on R^d, with Lebesgue decomposition μ=f dx+μ_s, and set p=∫ f dx. Draw an iid sequence X_1,X_2,... of law μ. On the n labeled vertices, join every pair with edge weight ||X_i−X_j||, and let ℓ_{n,1},...,ℓ_{n,n−1} be the edge lengths of a minimum spanning tree. This multiset is independent of choices at ties by Kruskal's algorithm. Include zero edges when observations coincide: this is a labeled-sample convention in the presence of atoms. For nonatomic μ, observations are almost surely distinct and these are exactly the finite zero-dimensional persistence lengths of the ordinary point-cloud filtration (excluding the one infinite bar).

Write

L_n=(1/(n−1))Σ_{j=1}^{n−1} δ_{n^(1/d) ℓ_{n,j}},  n≥2.

There exists a probability law H on (0,∞), depending only on d and the norm, with the following properties:

(a) L_n converges weakly almost surely to the deterministic probability

L_μ=(1−p)δ_0 + ∫_{R^d} f(x) Law(f(x)^(−1/d) U) dx,         (1)

where U has law H, and integration is over 0<f(x)<∞ (the complement has f dx measure zero). In particular, for every real t>0 the empirical tail converges almost surely to

L_μ((t,∞)) = ∫ f(x) h(t f(x)^(1/d)) dx,                     (2)

with h(t)=P(U>t). If μ is absolutely continuous, the CDF convergence is uniform on the whole real line. For μ having a singular part, weak convergence is claimed, with pointwise convergence at positive arguments; the CDF need not converge to the limit value at its atom at zero.

(b) Let Π be a homogeneous unit-intensity Poisson process on R^d and form the infinite random geometric graph on Π∪{0}, connecting points at norm distance ≤t, with C_t(0) the component of 0. Interpret 1/∞=0. Then

h(t)=E[1/|C_t(0)|],  t>0.                                   (3)

This is a continuous strictly decreasing function from one to zero. For every t>0 it has the absolutely convergent expansion

h(t)= Σ_{k=1}^∞ (1/k!) ∫_{(R^d)^(k−1)}
  1{the graph on 0,x_2,...,x_k at radius t is connected}
  exp[−vol(∪_{i=1}^k B_t(x_i))] dx_2···dx_k,                (4)

with x_1=0 and closed norm balls B_t. Truncation after k=K has nonnegative error at most 1/(K+1), uniformly in t. Each integral is over a bounded domain, because connected vertices lie in B_{(k−1)t}(0).

(c) For two Borel probability measures μ=f dx+μ_s and ν=g dx+ν_s on R^d, their limiting labeled-sample laws are equal if and only if their singular masses agree and the finite measures

M_f(E)=∫ 1{f(x)∈E} f(x)dx,  E⊂(0,∞) Borel                 (5)

and M_g are identical. Equivalently, their densities have the same Lebesgue superlevel volumes |{f>s}|=|{g>s}| for every s>0. Thus zero-dimensional rescaled persistence identifies the density-value distribution exactly, rather than its placement in space. The singular component is seen only through its total mass at zero.

In particular, if μ is uniform on an arbitrary compact set of positive volume V, the limit is Law(V^(1/d)U). Formula (4) is an explicit convergent series for the answers to the source's uniform ball/cube/unit-volume questions in degree zero. Balls, cubes and even irregular measurable sets of the same volume have the same limit. No elementary closed form in dimensions d≥2 is asserted.

## 2. Kruskal's formula and concentration

Let G_n(r) be the threshold graph on the n labeled vertices with edges of weight ≤r. Let κ_n(r) be its number of connected components, counting isolated vertices. Kruskal's algorithm has selected exactly n−κ_n(r) edges when all edges of weight ≤r have been processed: it gives a spanning tree within each component and none between separate components. Therefore

L_n((t,∞))=[κ_n(t n^(−1/d))−1]/(n−1).                     (6)

This identity holds with ties, repeated observations and arbitrary selected minimum spanning tree: the usual cut/exchange property, or processing whole tie blocks in Kruskal, gives the same number of edge weights ≤r in every minimizing tree. One may alternatively choose the Kruskal tree throughout.

The component count has a deterministic bounded-difference property uniform in r>0 and n. Inserting one vertex either creates an isolated component or joins j existing components which have a neighbor at norm distance ≤r. Select one neighbor from each such old component. Any two selected neighbors have distance >r, otherwise the old components would coincide. These points lie in the radius-r ball about the new vertex. Their open radius-r/2 balls are disjoint and contained in a radius-3r/2 ball, hence their number is ≤3^d by volume comparison. Thus the count change 1−j has absolute value ≤3^d. Deletion is the reverse operation; replacing one observation changes the count by at most 2·3^d.

For each fixed t>0, McDiarmid's bounded difference inequality yields, for ε>0,

P(|κ_n(t n^(−1/d))−E κ_n(t n^(−1/d))|> ε n)
≤2 exp[−2 ε² n/(2·3^d)²].

The sum over n is finite. Borel–Cantelli, first for ε reciprocal integers, implies the normalized centered count tends to zero almost surely. We will use this simultaneously for countably many rational positive t.

## 3. Local component limit for arbitrary sampling laws

For a vertex v in any finite graph, assign the score 1/|C(v)|. The sum of scores over vertices equals the number of components. Thus, by exchangeability,

E κ_n(t n^(−1/d))/n = E[1/|C_n(X_1)|],                    (7)

where C_n(X_1) is the component of the first labeled observation.

Fix a positive integer K. Truncate the score by setting it to zero if the component has more than K vertices. The error is at most 1/(K+1), uniformly for every graph. The truncated score is determined by the points of the rescaled graph in the closed ball B_{Kt}(0) around the root. Indeed, if the component has k≤K vertices, every vertex is accessible by a simple path of at most k−1 edges, and any adjacent vertex is within Kt of the root. If the component has >K vertices, a connected set of K+1 vertices containing the root can be chosen by growing one vertex at a time; its root distances are ≤Kt, so that the local graph already detects >K vertices. The argument also holds for a locally finite infinite graph: explore the component for at most K additions.

For Lebesgue-almost every x with 0<f(x)<∞, the scaled local intensity measures converge in total variation on each fixed bounded ball:

n μ(x+n^(−1/d)dy) → f(x)dy.                               (8)

More explicitly the absolutely continuous density is f(x+n^(−1/d)y), which tends to f(x) in L¹ on bounded balls by the Lebesgue differentiation theorem. The singular term has total mass n μ_s(x+n^(−1/d)B)=o(1), using the derivative zero of μ_s with respect to Lebesgue measure at Lebesgue-almost every x. Norm balls and Euclidean balls are comparable, so the statements hold for the chosen norm.

Condition on X_1=x at such a point. The remaining n−1 iid observations, rescaled about x, converge in total variation as finite point processes restricted to any fixed ball to a Poisson process of intensity f(x). To see this, the number of local observations is binomial with success probability b_n such that n b_n→f(x)|B|; it tends in total variation to Poisson with that mean by elementary binomial–Poisson approximation (or pointwise probabilities and normalization). Given the number, the marks are iid from the normalized restriction of the measure in (8), converging in total variation to uniform measure on B. For each fixed number the product mark laws converge in total variation, and the count distribution is tight; mixing gives the finite point-process assertion. This argument accommodates atoms in the original sampling law because the singular local intensity tends to zero at these x.

At these x, boundedness and locality imply convergence in conditional expectation of the K-truncated score to the analogous score for the unit root inserted into a Poisson process of intensity f(x), at threshold t. Let K→∞ using the deterministic error bound to obtain

lim_n E[1/|C_n(X_1)| | X_1=x]
 = E[1/|C^{f(x)}_t(0)|] = h(t f(x)^(1/d)),                 (9)

where the last equality is the scaling of a homogeneous Poisson process from intensity f(x) to intensity one.

At μ_s-almost every x, a different argument applies:

μ(B_r(x))/r^d → ∞ as r↓0.                                 (10)

This follows from the differentiation theorem for locally finite Borel measures in Euclidean space, with Lebesgue measure differentiated relative to μ. In the singular-support part of μ its derivative is zero: |B^{Eucl}_r(x)|/μ(B^{Eucl}_r(x))→0 at μ_s-almost every x. One can localize Lebesgue measure to bounded neighborhoods before applying the theorem. Norm equivalence and inclusion of a fixed-proportion Euclidean ball imply (10) for norm balls. For these x the conditional number N_n of other labeled observations within radius t n^(−1/d) is binomial with mean tending to infinity. For instance its variance is no greater than its mean, so N_n→∞ in probability by Chebyshev. All those neighbors belong to the root component, giving

0≤E[1/|C_n(X_1)| | X_1=x]≤E[1/(1+N_n)]→0.                 (11)

It is harmless that some neighbors coincide with the root, since they are labeled vertices connected by zero edges.

Now integrate (9) and (11) against the Lebesgue decomposition of μ. The score is bounded by one and the exceptional sets have zero mass in their respective parts. Dominated convergence in (7) gives

lim_n E κ_n(t n^(−1/d))/n = ∫ f(x)h(t f(x)^(1/d))dx.        (12)

This derivation uses no assumption of compact support, bounded density, positive lower density or rectifiable singular part.

## 4. Properties and series of the unit-intensity law

Write v=vol(B_1(0))>0. In (3) the root component contains at least the root and all its immediate neighbors, whose count N_t has Poisson mean v t^d. Also, if there is no neighbor the component is a singleton. Hence

e^(−v t^d) ≤ h(t) ≤ E[1/(1+N_t)]
                   = (1−e^(−v t^d))/(v t^d).              (13)

The equality on the right follows by integrating the exponential series, or from 1/(k+1)=∫_0^1 s^k ds. In particular

1−h(t)≤v t^d,    h(t)≤1/(v t^d).                           (14)

Increasing t can only enlarge the component. For 0<t_1<t_2, with positive probability Π has no point in B_{t_1}(0) and has at least one in B_{t_2}(0)\B_{t_1}(0); this makes the score decrease by at least 1/2, so h is strictly decreasing.

Continuity at t>0 follows using the truncated score from §3. Fix K and take nearby t' within a compact positive interval. The K-truncated score is determined by finitely many Poisson points in one larger fixed ball. Almost surely none of the finitely many distances (including root distances) equals the fixed t, since norm spheres have Lebesgue measure zero and Poisson positions are diffuse. The local graph therefore does not change as t'→t for that sample; the truncated scores converge almost surely. Bounded convergence and the uniform truncation error prove continuity of h. Inequalities (13) imply h(t)→1 at zero and h(t)→0 at infinity. Thus h is the survival function of a probability law H on (0,∞), with no atoms.

For (4), use the Poisson factorial moment (Mecke–Slivnyak) identity to evaluate the event that the root component has exactly k vertices. There must be an unordered (k−1)-tuple of Poisson points whose graph together with zero is connected and with no further Poisson point in the union of the k radius-t balls. Conversely those conditions imply that tuple constitutes precisely the other vertices of the component. For a fixed selected tuple, the avoidance probability for the remaining unit-intensity process is exp(−vol(union)). The factorial moment identity, with unordered-tuple factor 1/(k−1)!, gives

P(|C_t(0)|=k)=(1/(k−1)!)∫1_connected exp(−vol(union)) dx_2···dx_k.

For k=1 this is the no-neighbor probability. Multiply each term by 1/k and sum over k; infinite components contribute zero. This proves (4) including the uniform error ≤1/(K+1). All connected tuples lie in the indicated bounded region, so each integral is finite. Boundary overlaps cause no issue, since finite unions of norm sphere boundaries are null. The series is an exact distribution formula with an a priori bound on the contribution of arbitrarily large clusters, including in the supercritical regime.

For the usual absolute-value norm on R, the two directions from the root have independent successive unit-exponential Poisson gaps. Each direction continues until the first gap >t, with stopping probability e^(−t); the numbers of additional vertices left and right are independent geometric variables on {0,1,...}. Thus P(|C_t(0)|=k)=k e^(−2t)(1−e^(−t))^(k−1). Summing 1/k gives h(t)=e^(−t), recovering the source's classical exponential interval law.

## 5. Almost-sure convergence

For fixed t>0, (6), (12) and the concentration of §2 identify the almost-sure tail limit. Take the simultaneous probability-one event for all rational t>0. The right side of (12) is continuous in t>0 by dominated convergence, h's continuity and 0<f<∞ f dx-almost everywhere. Monotonicity sandwiches the tails between rational arguments and proves convergence for every t>0 on that same event.

The finite measure with tail given by (12) on positive arguments is exactly the mixture in (1); its mass on (0,∞) is p by h(0+)=1, and it has no atoms there. Adding the mass 1−p at zero makes a probability on [0,∞). Its CDF is thus continuous except possibly at zero. On the negative half-line empirical and limit CDFs vanish. Convergence at all continuity points proves weak convergence. For an entirely absolutely continuous μ the limit is continuous also at zero, and uniform convergence of empirical distribution functions follows from the standard monotonicity argument: choose a finite grid including two tail cutoffs with limit CDF increments arbitrarily small, and sandwich between grid points.

For atoms, retaining labels was part of the theorem. If instead one deduplicates points and discards their zero-length joins, the empirical denominator changes. We do not conflate that representation with the labeled-sample statement. For all nonatomic μ, singular or not, this distinction disappears.

## 6. Exact inverse result

From (14) and the standard tail integral formulas, U has positive and negative moments of every order strictly less than d: for 0<q<d,

E U^q=q∫_0^∞ t^(q−1)h(t) dt<∞,

E U^(−q)=q∫_0^∞ t^(−q−1) P(U<t)dt<∞.

For the positive moment use h≤1 near zero and h=O(t^(−d)) at infinity; for the negative moment use P(U<t)=O(t^d) near zero and ≤1 at infinity. In particular Y=log U has exponential absolute moments Ee^(q|Y|)<∞ for every q<d.

If p>0, the law L_μ conditioned on positivity is the law of

U F^(−1/d),

where F is independent of U and distributed by M_f/p on (0,∞). Thus the logarithm of this conditional law has characteristic function

φ_Y(s) · ψ_f(−s/d),                                        (15)

where ψ_f is the characteristic function of log F.

The characteristic function φ_Y extends holomorphically to the open complex strip |Im s|<d. On a compact substrip, e^(isY) is dominated by e^(q|Y|) for some q<d, and derivatives by a slightly larger exponential bound, proving holomorphy by differentiation under expectation. Since φ_Y(0)=1, this function is not identically zero, and the identity theorem says it cannot vanish on any nontrivial real interval. Its nonzero real set is therefore dense.

Suppose L_μ=L_ν. Their atoms at zero coincide, so the singular masses agree and both have the same p. If p=0 the densities are zero almost everywhere and (5) agrees trivially. Otherwise divide (15) at each real s with φ_Y(s)≠0, obtaining equality of ψ_f(−s/d) and ψ_g(−s/d) on a dense set. Characteristic functions are continuous, so equality holds on all real s. Uniqueness of characteristic functions gives equality of the log F laws and hence of M_f/p and M_g/p. Conversely equality of these measures and singular mass makes (1) identical.

Lastly, for any s>0,

|{x:f(x)>s}| = ∫_{(s,∞)} v^(−1) M_f(dv).                   (16)

This is finite (≤p/s). Thus (5) determines the full positive-level distribution of f under Lebesgue measure, and its decreasing rearrangement. Conversely those superlevel volumes determine the pushforward of Lebesgue measure by f on (0,∞): they determine its tails, all finite above positive lower cutoffs, and thus its locally finite measure on (0,∞). Multiplying by v recovers M_f. The classification is exact, and in general the spatial arrangement of density values and all geometry of the singular part are invisible to this first-order empirical persistence law.

## 7. Moment corollary for bounded support

For comparison with the classical power-weighted Euclidean MST law, if μ has bounded support of norm diameter D, select one representative from each component at scale r=t n^(−1/d). Different representatives have mutual distances >r. Pack disjoint radius-r/2 open balls about them into a ball of radius D+r/2 about any fixed support point. Hence κ_n(r)≤(1+2D/r)^d. If t≤D n^(1/d) and n≥2 this and (6) bound the empirical tail by C_d D^d t^(−d), and if t>D n^(1/d) the tail is zero. The case D=0 is trivial. Thus for every 0<q<d the empirical q-powers are uniformly integrable at infinity, by integrating the tail bound, and their moments converge almost surely to the limit's q-moment. From (1),

lim_n n^(q/d)/(n−1) Σ_j ℓ_{n,j}^q
 = E[U^q]∫ f(x)^(1−q/d)dx.

The integral is finite for bounded support by Hölder, with the zero density contribution defined as zero. This recovers the conventional weighted MST limit (Steele and later authors) in this range; we do not claim that moment law as new. For unbounded support our main inverse and weak convergence statements need no moment hypothesis, and this separate moment corollary is not asserted.

## References

- Adams et al., arXiv:1808.01079v4, §6, Conjectures 6.1–6.2, Questions 1–2 and §6.1. https://arxiv.org/abs/1808.01079.
- M. Penrose, *Random Geometric Graphs*, Oxford University Press, 2003, DOI:10.1093/acprof:oso/9780198506263.001.0001 (thermodynamic component count).
- Y. Hiraoka, T. Shirai, K. D. Trinh, Limit theorems for persistence diagrams, Annals of Applied Probability 28 (2018), 2740–2780.
- V. Divol, W. Polonik, On the choice of weight functions for linear representations of persistence diagrams, Journal of Applied and Computational Topology 3 (2019), 249–283.
- J. M. Steele, Growth rates of Euclidean minimal spanning trees with power weighted edges, Annals of Probability 16 (1988), 1767–1787.