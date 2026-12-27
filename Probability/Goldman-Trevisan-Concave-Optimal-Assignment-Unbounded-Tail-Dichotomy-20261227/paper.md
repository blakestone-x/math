# Goldman–Trevisan unbounded-support concave assignment: exact tail dichotomy for the square-root scale

Mathematical manuscript, 27 December 2026; two independent internal cold mathematical and source audits passed. This is a separate question about the **optimal**, not greedy, assignment and the supercritical range p>1/2. No settled first-priority or external acceptance claim. For Young integration on a clamped law, choose a bounding interval strictly larger than the support, e.g. [−R−1,R+1] for clamping to [−R,R], to include endpoint atoms without ambiguity.

## 1. Source, exact question and relevant prior

Michael Goldman and Dario Trevisan, *On the concave one-dimensional random assignment problem and Young integration theory*, arXiv:2305.09234 (2023), https://arxiv.org/pdf/2305.09234#page=3 , §1.3(1), explicitly asks how to extend their bounded-support Theorem 1.1(1) to unbounded intervals, with an appropriate growth condition on the Kantorovich–Young functional and empirical convergence to the bridge. Published Ann. Sc. Norm. Super. Pisa 27(1) (2026), 589–612; publisher full text currently gated in the checked browser, so exact question numbering in this manuscript refers to the primary arXiv version. Their theorem proves the normalized optimal bipartite concave cost for any bounded-support law (including atoms/singular measures), p∈(1/2,1), converges in distribution and expectation to the Kantorovich–Young norm of the distribution-function-transformed Brownian bridge with factor sqrt(2).

We supply the exact sharp growth condition, and divergence in probability otherwise, not merely a sufficient finite moment. This is also an explicit dyadic characterization for the Hölder dual class. Generic bounded Hölder Donsker facts, blockwise Donsker tail criteria (van der Vaart and Wellner, Weak Convergence and Empirical Processes, Hölder classes and partition/envelope criteria), and dyadic measure-discrepancy transport estimates (Fournier–Guillin, PTRF 162 (2015), 707–738, arXiv:1312.2128) are prior. Their mechanisms underlie our elementary dyadic estimates; no claim to invent them. Bobkov–Ledoux, *Transport inequalities on Euclidean spaces for non-Euclidean metrics*, 2020, primary https://perso.math.univ-toulouse.fr/ledoux/files/2020/04/TransportnonEuclidean.pdf, pp9–10 discusses unbounded moment estimates of Fournier–Guillin and the separate p≥1 integral criterion. Their known W1 case is not claimed new. The source bounded-support theorem is credited, not reproved. General empirical OT Gaussian supremum limit literature is related and not claimed new. We did not find an exact prior statement of this full sharp unbounded p∈(1/2,1) assignment dichotomy with divergence in probability and the extended Young limit in conventional source/author and weighted Hölder Donsker searches; full archive and specialist priority remains provisional. Live repository commit search Goldman Trevisan returned zero (may be related source mentions in existing greedy program; no claim duplicate independent count).

## 2. Exact statement

For any Borel probability μ on R (finite real values, no absolute-continuity or moment assumption), let X_1,...,X_n and Y_1,...,Y_n be two independent iid μ samples. Define
M_p(n)=min_π Σ_i |X_i−Y_{π(i)}|^p,  1/2<p<1.

Set
T_p(μ)=Σ_{j≥0} 2^{pj} sqrt(μ{|x|≥2^j}).

Define the real snowflake Hölder class H_p={f:R→R:f(0)=0, |f(x)−f(y)|≤|x−y|^p}. Let G_μ(f) be the centered μ Brownian bridge Gaussian process on square-integrable f, with covariance μ(fg)−μ(f)μ(g). It can be realized on the Brownian bridge of F(t)=μ((−∞,t]) through the standard Brownian random measure. For boundedly supported test functions this is also defined without any μ moment. Let C_R(x)=max(−R,min(R,x)).

**Theorem.** The following are equivalent:

(a) T_p(μ)<∞;
(b) the sequence M_p(n)/sqrt(n) is tight in R;
(c) there is a finite distributional limit at this normalization.

If (a), the process sup in
Z_p = sqrt(2) sup_{f∈H_p} G_μ(f)
has a separable version and is finite and integrable (in fact square-integrable). The signed class makes this also a supremum of absolute values. More explicitly, under a common Gaussian process construction it is the almost sure and L1 limit of
Z_{p,R}=sqrt(2) sup_{f∈H_p} G_μ(f∘C_R)
as dyadic R→∞. Each Z_{p,R} is exactly the bounded-interval Goldman–Trevisan Kantorovich–Young limit on the clamped law (joint versions use the same original bridge). Thus Z_p is the canonical extended Kantorovich–Young norm, or equivalently uniform dyadic-truncation limit of the Brownian bridge integrals.

Under (a),
M_p(n)/sqrt(n) → Z_p in distribution and in expectation,
and the clamped cost approximation is uniform in n with L1 error tending to zero. If (a) fails, instead
M_p(n)/sqrt(n) → +∞ in probability.
This last conclusion requires no finite moment; each finite realization still has finite cost.

Equivalently the sharp condition is
∫_1^∞ t^{p−1} sqrt(P{|X|≥t}) dt <∞.
It follows, for example, from E|X|^{2p+δ}<∞ for any δ>0, and implies E|X|^{2p}<∞. A finite 2p moment alone is insufficient: a tail asymptotic t^{−2p}(log t)^{−a}, for 1<a≤2, has finite 2p moment but infinite T_p. At the logarithmic endpoint a>2 the square-root limit is finite. This example is an actual nonnegative probability law by choosing the displayed decreasing tail for all sufficiently large t and completing a distribution on a bounded interval.

## 3. Elementary dual and dyadic block bounds

Let S_n(g)=n^{−1/2} Σ_i(g(X_i)−g(Y_i)) for any finite-valued test. The Kantorovich–Rubinstein dual for metric d_p(x,y)=|x−y|^p, and the finite assignment linear program's integral optimum, give
M_p(n)/sqrt(n)=sup_{f∈H_p} S_n(f).
This is true for every finite sample, without any μ moment. One may equivalently restrict to a countable locally uniform dense subset of H_p, since only finitely many sampled coordinates occur. Such a subset exists by compact-open separability (boundedness and equicontinuity on each compact). The class is closed under negation.

For an interval I of length L (half-open conventions allowed), mass m=μ(I), consider all functions g on its closure with |g|≤A L^p and Hölder seminorm≤A. For signed empirical process S_n(g 1_I) the following uniform block bound holds:
E sup_g |S_n(g 1_I)| ≤ C_p A L^p sqrt(m).
The same bound holds for the square root of the second moment of that supremum, and for the bridge G_μ(g 1_I). Here and below C_p may change; only p-dependence matters.

Proof: approximate g by step functions on the 2^k dyadic subcells of I, taking left endpoints (the last cell may be closed at its endpoint). Let g_0 be the left-endpoint constant, and g_{k}−g_{k−1} the difference of the next approximation and parent approximation. On each child cell at generation k, the constant difference has magnitude at most A L^p 2^{−p(k−1)}. For any cell J, S_n(1_J) has mean zero and variance 2μ(J)(1−μ(J))≤2μ(J); Gaussian bridge indicator variance is μ(J)(1−μ(J))≤μ(J). The L2 norm also bounds L1. On level k, by Cauchy–Schwarz,
Σ_{J child at level k} ||S_n(1_J)||_2 ≤ sqrt(2·2^k m)
and analogously for bridge. Thus the sup over all g at that level has L2 norm at most C A L^p 2^{−k(p−1/2)} sqrt(m). The k=0 constant term has L2 norm at most C A L^p sqrt(m). Sum the geometric series since p>1/2. For empirical process, uniform convergence of the step approximation gives the exact integral in each finite sample. For bridge, the random series of level suprema has finite expectation (same bounds), hence converges almost surely and in L1 and L2 by Minkowski; it defines the continuous-in-this-approximation uniform Gaussian version. For each fixed g, step functions converge in L2(μ), so its Gaussian integral matches the standard isonormal centered bridge. This provides a measurable common version on any fixed interval, using only countably many Gaussian indicators and uniformly convergent approximations. The supremum may be taken over a countable dense subset of the compact Hölder class: finite step approximations are continuous in uniform norm and converge uniformly over that class almost surely. Atoms at boundaries are assigned consistently, and never split.

## 4. Uniform clamping approximation and construction of the limit

Let R=2^J, J≥0. For each f∈H_p write h=f−f∘C_R, vanishing on [−R,R]. Partition the two tails into intervals I_j^+=[2^j,2^{j+1}) and reflected intervals I_j^−, j≥J; at ±R the difference is zero, so assign endpoints arbitrarily but consistently. On each such interval, clamp is constant, |h|≤(2^{j+1})^p, Hölder seminorm≤1. The block bound gives
E sup_f |S_n(f)−S_n(f∘C_R)| 
 ≤ C_p Σ_{j≥J} 2^{pj}(sqrt μ(I_j^+)+sqrt μ(I_j^−))
 ≤ C'_p Σ_{j≥J} 2^{pj} sqrt μ(|x|≥2^j).
The same holds in L2, since the block L2 estimates sum by Minkowski. Finite samples have only finitely many nonempty shells; using the nonnegative bounds and monotone convergence justifies infinite sum. Clamped class H_p restricted to [−R,R] is exactly the finite-interval Hölder unit seminorm class modulo constants: any such function extends by composing with clamp, and its value at 0 may be subtracted. Hence the clamped matching cost M_{p,R}(n)/sqrt(n) equals sup_f S_n(f∘C_R), and the absolute difference of unclamped/clamped costs is bounded by the displayed supremum.

Under T_p<∞ the tails tend zero uniformly in n. In particular the finite-moment-free empirical calculation becomes an L1/L2 approximation. It also shows each f∈H_p is μ-square-integrable: |f|≤|x|^p and E|X|^{2p} is finite because Σ 2^{2pj} μ(shell_j)≤T_p² up to the factor 2^{2p}.

Construct a common bridge using B(F(t)) on R or equivalently an isonormal Gaussian on L2(μ) centered by its constant coordinate. For clamped test functions, use the block approximation just proved on the compact interval plus the two tail indicator constants; the resulting process has a common separable version for all dyadic R. For the increment f∘C_{2R}−f∘C_R, it is zero inside [−R,R], has Hölder seminorm≤2 and sup≤R^p on the two intervals of length R between R and 2R in magnitude, and is constant beyond each outer endpoint with magnitude≤R^p. The block bound on those two intervals and the indicator variance on the two farther tails give
||sup_f |G_μ(f∘C_{2R})−G_μ(f∘C_R)|| ||_2 ≤ C_p R^p sqrt μ(|x|≥R).
These dyadic increment bounds are summable by condition (a). Thus the clamped processes converge almost surely uniformly over f, and in mean and L2 supremum norm, to a separable version of G_μ(f), because for each f the clamped functions tend to f in L2(μ) by the finite 2p moment just checked. Supremum therefore converges almost surely, in L1 and L2 to the claimed finite Z_p. The bounded-source theorem identifies each Z_{p,R} with the Young integral norm for the clamped law, since its Gaussian empirical limit is the bridge on that law; more directly on each compact interval the source Young functional matches the centered Gaussian bridge integral against each fixed Hölder test by step approximations, and the separable version removes measurability ambiguity. The same common bridge is used for every clamp, through the pushforward law. We use the uniform truncation limit as the definition of the extended Young norm; it does not assert absolute convergence of a pointwise Stieltjes density on R.

For each fixed R, Goldman–Trevisan Theorem 1.1(1) gives
M_{p,R}(n)/sqrt(n) ⇒ Z_{p,R}, with convergence of expectations.
The uniform empirical L1 clamp error tends zero as R→∞, as does Gaussian L1 clamp error, so the bounded-Lipschitz approximation theorem (or direct test-function triangle error) gives convergence in distribution to Z_p. The same triangle inequality for expectations proves the asserted mean convergence. Tightness follows. Degenerate μ concentrated at one point gives Z_p=0 and is duly included.

## 5. Necessity: separated tents and divergence in probability

The tail sum criterion is equivalent to summability of shell masses:
Σ_j 2^{pj} sqrt(μ{|x|≥2^j}) <∞
iff Σ_j 2^{pj} sqrt m_j <∞,
where m_j=μ{2^j≤|x|<2^{j+1}}.
One direction uses m_j≤tail_j; the other uses sqrt(Σ_{k≥j} m_k)≤Σ_{k≥j} sqrt m_k and swaps the nonnegative sums, since Σ_{j≤k}2^{pj}≤C_p2^{pk}. The equivalent integral follows by monotonicity on dyadic intervals. Also sqrt(m_j)≤sqrt(m_j^+)+sqrt(m_j^−)≤sqrt(2m_j), so if the series diverges there is at least one tail sign for which the signed shell series diverges. Reflect if needed and take positive sign. Among j in four residue classes modulo 4, at least one subseries diverges. Restrict to that class, discarding finitely many initial j so that μ([2^{j−1},2^{j+2}])≤1/2. All these support intervals are disjoint with strict gaps.

Choose fixed continuous piecewise linear ψ with 0≤ψ≤1, support in [1/2,4], ψ=1 on [1,2], linear on [1/2,1] and [2,4]. It has finite p-Hölder seminorm H independent of j (Lipschitz plus boundedness). Define tent f_j(x)=2^{pj} ψ(x/2^j). It is zero at the origin, supported in [2^{j−1},2^{j+2}], bounded and with seminorm H. On shell I_j^+ it equals 2^{pj}. For any finite selection J of these indices and signs ε_j∈{−1,1}, the finite signed sum Σ_{j∈J} ε_j f_j has p-Hölder seminorm at most C_p H uniformly in J and all signs. Proof: if two points lie in the same support, apply the individual bound; if in different supports, take each intervening boundary on the segment between them, where its tent vanishes. Their two distances to those boundaries sum≤|x−y|, so the sum of p-th powers is≤2^{1−p}|x−y|^p. If one is outside all supports, only one boundary distance is needed. Thus after division by a fixed C it is in H_p. Taking signs after observing the sample gives
M_p(n)/sqrt(n) ≥ C^{−1} Σ_{j∈J} |S_n(f_j)|.

By the ordinary multivariate iid CLT for each finite tuple of bounded tents, the latter sum converges in law to Σ_{j∈J}|G_j|, where G_j=√2 G_μ(f_j), centered jointly Gaussian, with marginal variances
σ_j²=2[μ(f_j²)−μ(f_j)²]
≥2(1−μ(support f_j)) μ(f_j²)
≥2^{2pj} m_j^+.
We used Cauchy–Schwarz for μ(f_j)², and μ(support)≤1/2. Hence Σ σ_j diverges along the chosen indices. Ignore zero σ's.

We now give a joint-dependence-independent small-ball bound, so no independence assumption on tent Gaussian integrals is needed. For finite J let S=Σ σ_j and w_j=σ_j/S. Every G_j/σ_j is marginal standard normal. If Σ |G_j|≤ε S for 0<ε<1, the total weight of coordinates with |G_j|/σ_j>√ε is ≤√ε. Hence the weight of coordinates with |G_j|/σ_j≤√ε is at least 1−√ε. Its expected weight is exactly P(|N(0,1)|≤√ε)≤C√ε. Markov gives
P(Σ |G_j|≤ε S) ≤ C√ε/(1−√ε).
This tends to zero with ε, uniformly over every joint Gaussian dependence structure. Because Σ σ_j diverges, for any fixed K>0 and η>0 choose a finite J with S so large that P(Σ|G_j|≤CK)<η. By the finite multivariate CLT and Portmanteau for the closed set {sum abs≤CK},
limsup_n P(M_p(n)/sqrt(n)≤K) ≤ P(Σ |G_j|≤CK)<η.
Since η arbitrary, divergence in probability follows. This establishes necessity of T_p<∞ for tightness as well as any finite limit, even if no moments exist. It also establishes nonexistence of a finite Gaussian supremum in the divergent case: the same finite tent lower bounds and small-ball estimate force the countable-class supremum to be infinite almost surely. The precise divergence rate outside the condition is not asserted.

## 6. Scope

This resolves the arXiv source §1.3(1) square-root-normalization growth-condition question for every real probability law, not simply a moment sufficient condition. Neither the p=1/2 critical cost nor the p<1/2 local geometric regime is addressed. No claim for non-bipartite matching, growing dimension or convex powers p>1. The proof attributes the bounded-source limit and the classical dyadic/empirical-process mechanisms, and claims no general empirical-process invention. Priority of the sharp combined assignment dichotomy remains subject to specialist review.
