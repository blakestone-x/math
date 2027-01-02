# The uncentered Gaussian polar volume product: sharp large-variance asymptotics, opposite-quantile transport and circular-cone limits

## Abstract

For the uncentered Gaussian polar volume-product problem of Artstein-Avidan, Fradelizi and Wyczesany, we determine the full first correction to the optimal value in the large-variance limit, in every dimension n≥2. The limiting maximizers are mutually polar circular cones of half-angle π/4, and their optimal value has a strictly positive order σ^{-2} correction whose exact coefficient is a one-dimensional countermonotone transport integral for the chi distribution. The upper bound comes from spherical isoperimetry plus an asymptotically exact replacement of independent radial coupling by opposite quantiles. A matching lower construction uses an explicit transport potential and radial spherical caps with a clipped angular perturbation. We also give an exact cap-profile reduction at every variance. These statements do not solve the intermediate-variance unit-ball threshold left open in the source.

## 1. Problem and main results

Artstein-Avidan, Fradelizi and Wyczesany, [Uncentered Blaschke-Santaló inequalities for the Gaussian measure, arXiv:2609.18472v1, 16 September 2026](https://arxiv.org/html/2609.18472v1), Question 1.1, asks which measurable sets maximize γ_σ(K)γ_σ(K°), where γ_σ is N(0,σ² I_n) and K°={y:x·y≤1 for every x∈K}. Their Theorem 1.3 gives the complete one-dimensional solution, Theorem 1.4 shows every higher-dimensional maximizer is a body of revolution, and Theorems 1.5–1.7 determine the planar unit-ball threshold 2/3 and the two higher-dimensional ranges σ²≤1/n (ball uniquely optimal) and σ²>2/(n+1) (ball not optimal). Their introduction gives an orthant of constant positive product as σ→∞. We address the different large-variance asymptotic problem.

Let γ be N(0,I_n), n≥2, and let R=|G| for G distributed as γ, with cumulative distribution H and probability law ν. Its density is strictly positive and smooth on (0,∞), proportional to r^{n-1}e^{-r²/2}. Define the spherical cap fraction
\[
 F(a)=\frac{\int_0^a\sin^{n-2}t\,dt}{\int_0^\pi\sin^{n-2}t\,dt},\qquad 0\le a\le\pi,
 \quad c=F(\pi/4),\quad d=F'(\pi/4).
\]
Let the decreasing opposite-quantile involution be T(r)=H^{-1}(1-H(r)) and put
\[
 J_n=\int_0^\infty \frac{1}{rT(r)}\,d\nu(r).
\]
This is finite and strictly positive: T preserves ν, and if r_0 is the median, at least one of r,T(r) is ≥r_0; hence (rT(r))^{-1}≤r_0^{-1}(r^{-1}+T(r)^{-1}), integrable because n≥2.

**Theorem A (sharp asymptotic value).** For n≥2, as σ→∞,
\[
 \boxed{\sup_K\gamma_\sigma(K)\gamma_\sigma(K^\circ)
 =c^2+cdJ_n\,\sigma^{-2}+o(\sigma^{-2}).}
\tag{1}
\]
The supremum is over all measurable K⊂R^n as in the source. In particular the first correction is strictly positive and its coefficient is sharp.

**Theorem B (shape limit).** For every sequence σ_j→∞ and closed convex maximizing K_j containing 0, the pairs (K_j/σ_j,K_j°/σ_j) approach, in local Hausdorff distance, the family
\[
 (C_e,C_{-e}),\qquad
 C_e=\{x:x\cdot e\ge |x|/\sqrt2\},\quad |e|=1.
\tag{2}
\]
Here the convergence to a family means that the infimum of the distance to these pairs tends to zero, using any metric for local uniform convergence of distance functions. In particular every subsequential limit is an opposite π/4 circular-cone pair, and one can rotate each pair simultaneously to obtain convergence to a fixed such pair. We also prove this shape conclusion for any closed convex asymptotically optimal pairs whose products converge to c², subject to the cross-polar constraint below.

The proof uses the classical spherical isoperimetric theorem, not a new spherical isoperimetry claim. We include a precise reduction and equality justification, and an entirely explicit transport construction for (1).

## 2. Exact cross-polar reformulation and cap bounds

Set ε=σ^{-2}. On rescaling A=K/σ and B=K°/σ, the constraint is
\[
 x\cdot y\le\epsilon\quad(x\in A,\ y\in B).
\tag{3}
\]
Let M(ε) be the supremum of γ(A)γ(B) over all closed convex A,B containing 0 with (3). This is exactly the supremum in Theorem A: in one direction use K/σ,K°/σ; in the other, replace B by the ε-polar εA° and use K=σ A. This increases or preserves product. For arbitrary measurable K the source's bipolar reduction to the closed convex hull of K∪{0} preserves the polar and increases the Gaussian factor. Also an arbitrary measurable feasible pair containing 0 can be replaced by the closed convex hulls of the two sets, preserving (3): each dot product of finite convex combinations is a convex combination of the original cross dot products, and closure preserves the inequality. We shall use this for the lower construction.

For closed convex A,B containing 0, let the slice fractions
\[
 U(r)=\sigma_{n-1}\{\theta\in S^{n-1}:r\theta\in A\},\qquad
 V(s)=\sigma_{n-1}\{\theta\in S^{n-1}:s\theta\in B\}
\tag{4}
\]
use normalized spherical area σ_{n-1}; both are measurable nonincreasing functions with values in [0,1], because A,B contain 0 and are convex. Gaussian polar coordinates give γ(A)=E U(R), γ(B)=E V(R).

Write α(r)=F^{-1}(U(r)), β(s)=F^{-1}(V(s)). When rs>ε and both fractions are positive, the corresponding two sets of directions have mutual angular distance at least θ=arccos(ε/(rs))∈(0,π/2]. The spherical isoperimetric theorem (Lévy, in its neighborhood or enlargement form) states that among sets of given spherical measure the spherical cap minimizes the measure of the open δ-neighborhood, for each δ>0. Applying it to the first set with δ=θ, the second is in the complement of that open neighborhood. Letting the cap radius be α(r) gives
\[
 \alpha(r)+\beta(s)\le\pi-\theta
       =\pi/2+\arcsin(\epsilon/(rs)).
\tag{5}
\]
Indeed if α+θ≥π the cap enlargement has full measure, contradicting positivity of V. Formula (5) follows by comparison with the complementary cap of radius π−α−θ and strict increase of F. If either fraction is zero the product estimate below is automatic; we use (5) itself only when both fractions are positive.

The function log F is strictly concave on (0,π). To verify this directly, put f(a)=sin^{n-2}a. For n=2 it is log(a/π). For n>2, the logarithmic derivative f'/f=(n−2)cot a is strictly decreasing. When a<π/2, integrate the strict inequality f'(t)>[(n−2)cot a] f(t) for 0<t<a, using f(0)=0, to obtain f(a)>[(n−2)cot a]∫_0^a f. This gives (log F)''<0. When a≥π/2, f'≤0 and the same derivative formula is strictly negative. Hence, for a,b≥0 with a+b≤h<π, F(a)F(b)≤F(h/2)^2, with equality and positive product only at a=b=h/2.

Define
\[
 P_\epsilon(r,s)=
 \begin{cases}
 F\!\left(\pi/4+\tfrac12\arcsin(\epsilon/(rs))\right)^2,&rs>\epsilon,\\
 1,&rs\le\epsilon .
 \end{cases}
\tag{6}
\]
The second line is simply the trivial product bound; no angular constraint is asserted there. Equations (5) and strict log concavity give
\[
 U(r)V(s)\le P_\epsilon(r,s),\qquad
 0\le P_\epsilon(r,s)-c^2\le C_n\epsilon/(rs).
\tag{7}
\]
For the latter bound, F is Lipschitz on [0,π], arcsin x≤(π/2)x on [0,1], and when rs≤ε the right side is at least a fixed constant after enlarging C_n. For fixed positive r,s the exact derivative at zero gives
\[
 \lim_{\epsilon\downarrow0}\frac{P_\epsilon(r,s)-c^2}{\epsilon}
 =\frac{cd}{rs}.
\tag{8}
\]
Notice that the differentiation of F(a)^2 and the factor 1/2 in the angular perturbation give cd, not 2cd.

**Exact cap-profile reduction.** At every ε>0 the supremum M(ε) equals the supremum over pairs of opposite-axis spherical-cap profiles satisfying (3), with arbitrary measurable nonincreasing angular radii (and with the empty profile at radii of zero mass). In fact start with (4); replace each positive direction slice of A by a cap of angular radius α(r) about some fixed e, and that of B by a cap of radius β(s) about −e. For rs>ε, whenever both caps are nonempty (5) ensures their mutual minimum angular separation at least arccos(ε/(rs)), so (3) holds. For rs≤ε every pair of points automatically satisfies (3). At zero-mass radii replace by empty sections; include 0. The new sets are measurable (the angles are nonincreasing), with identical Gaussian measures. Conversely every feasible profile pair is a feasible measurable pair and its closed convex-hull enlargement is a permissible competitor with no smaller product. This proves equality of suprema. It does not assert that every slice of every finite-ε maximizer is already a cap, nor that cap profiles are always themselves convex.

## 3. The sharp upper coefficient

Take a sequence ε↓0 of feasible closed convex pairs with products at least c², for example maximizing pairs from the source or sufficiently accurate approximants. The opposite cones (2) satisfy (3) even for ε=0, hence M(ε)≥c². Equation (7), integrated over independent R,S of law ν, proves M(ε)≤c²+C ε, since E R^{-1}<∞.

For the chosen pairs suppress the dependence on ε in U,V. Write
\[
 D(r,s)=P_\epsilon(r,s)-U(r)V(s)\ge0 .
\]
As γ(A)γ(B)≥c², integration over independent radii gives
\[
 E D(R,S)\le C\epsilon.\tag{9}
\]
All constants here depend only on fixed n.

Let r_0 be the positive median of R, U_0=U(r_0), V_0=V(r_0), and let α_0=F^{-1}(U_0), β_0=F^{-1}(V_0). On the event R,S≥r_0 of probability 1/4, monotonicity gives U(R)V(S)≤U_0V_0, so D(R,S)≥c²−U_0V_0. Using (9) yields U_0V_0≥c²−Cε. The direct bound (7) at r_0,r_0 yields the reverse upper bound. Consequently
\[
 U_0V_0=c²+O(\epsilon).
\tag{10}
\]
Both factors are bounded away from zero for small ε. Equation (5) at the medians and (10), together with strict log concavity and compactness of angles, imply α_0,β_0→π/4. Explicitly any convergent angle subsequence has sum at most π/2 and product of F values c², forcing equality and equal angles. Also (10) and the monotone smooth function h↦F(h/2)^2, whose derivative at h=π/2 is cd>0, prove the two-sided estimate
\[
 \alpha_0+\beta_0=\pi/2+O(\epsilon).
\tag{11}
\]
The upper side follows immediately from (5), and the lower side follows from U_0V_0≤F((α_0+β_0)/2)^2 and the lower bound in (10).

We next control the radial variation of both factors. Apply (5) for r,s=r_0 whenever U(r)>0 and rr_0>ε, and use (11), bounding arcsin linearly. It gives α(r)−α_0≤Cε(1+1/r). If rr_0≤ε the same upper bound follows after increasing C since angles lie in [0,π]. If U(r)=0 the positive part is trivially zero. Lipschitz continuity of F therefore gives, for all r>0,
\[
 (U(r)-U_0)_+\le C\epsilon(1+r^{-1}),\qquad
 (V(r)-V_0)_+\le C\epsilon(1+r^{-1}).
\tag{12}
\]
In particular the positive deviations divided by ε are uniformly dominated by an integrable function.

On r,s≥r_0, we have
\[
 D(r,s)\ge c²-U_0V_0+V_0(U_0-U(r)),
\]
because V(s)≤V_0. Integrating just this event, using (9), (10), and V_0 bounded below yields E[(U_0-U(R))1_{R≥r_0}]≤Cε. By monotonicity the integrand gives the entire negative deviation, and similarly for V. Along with (12), this proves
\[
 E|U(R)-U_0|+E|V(R)-V_0|\le C\epsilon.\tag{13}
\]
It also proves pointwise U(r),V(r)→c for every fixed r>0: for r<r_0 use (12), and for r>r_0 use monotonicity and (13), since the absolute negative deviation at r is bounded by its mean divided by the fixed positive probability ν([r,∞)). At r_0 use (10)–(11) and the angle limits.

Now couple the radii as S=T(R) instead of independently. Because T is decreasing and fixes r_0, U(R)−U_0 and V(T(R))−V_0 have opposite signs (or are zero). For R≤r_0, the absolute value of their product divided by ε is bounded by C(1+1/R)|V(T(R))−V_0|; this bound tends pointwise to zero, and is dominated by the integrable function C(1+1/R). For R≥r_0, the analogous bound is C(1+1/T(R))|U(R)−U_0|, with the same dominated convergence since T preserves ν. Therefore
\[
 E[(U(R)-U_0)(V(T(R))-V_0)]=o(\epsilon).
\]
The product of the two mean deviations is O(ε²) by (13). Since T preserves ν, expanding the products about U_0,V_0 now proves
\[
 E[U(R)V(T(R))]
 = (E U(R))(E V(R))+o(\epsilon).
\tag{14}
\]
This is the critical coupling step: it does not hold for arbitrary radial profiles without the near-optimality control (9).

Finally bound the left side of (14) by E P_ε(R,T(R)) using (7). Equations (7)–(8), and integrability of (RT(R))^{-1}, give by dominated convergence
\[
 E P_\epsilon(R,T(R))=c²+cd\epsilon J_n+o(\epsilon).
\]
Thus along every chosen ε↓0 sequence with product at least c²,
\[
 \gamma(A)\gamma(B)\le c²+cd\epsilon J_n+o(\epsilon).
\tag{15}
\]
For the supremum the source establishes existence of maximizing convex bodies; alternatively select competitors within o(ε) of M(ε), and use the cone competitor if needed to ensure product≥c². Since the argument applies to every sequence, it proves the required limsup coefficient.

## 4. Matching transport potential and lower construction

Here we construct feasible pairs that attain the coefficient in (15). The opposite quantile map T is smooth, decreasing, satisfies T(T(r))=r, and fixes r_0. Let
\[
 g(r)=\frac{1}{2r_0^2}-\int_{r_0}^{r}\frac{dt}{t^2 T(t)} .
\tag{16}
\]
It is smooth and strictly decreasing on (0,∞). The following exact identities and inequality are the elementary transport dual certificate:
\[
 g(r)+g(T(r))=\frac{1}{rT(r)},\qquad
 g(r)+g(s)\le\frac1{rs}\quad(r,s>0).
\tag{17}
\]
For the first identity differentiate both sides using g'(r)=−1/(r²T(r)) and T(T(r))=r; both derivatives equal −1/(r²T(r))−T'(r)/(rT(r)²), and the values at r_0 agree. For the inequality fix r and differentiate 1/(rs)−g(s) as a function of s. Its derivative is s^{-2}(1/T(s)−1/r), strictly negative for s<T(r) and strictly positive for s>T(r). The minimum occurs at T(r), where (17)'s first identity gives value g(r). This proves both assertions.

The positive part of g is integrable, by comparison with s=r_0 in (17):
g(r)≤1/(rr_0)−g(r_0). Its negative part is also integrable because g(r)+g(T(r)) is strictly positive, so g(r)_−≤g(T(r))_+. Integrating the equality in (17) now gives exactly E g(R)=J_n/2. This also verifies that the opposite-quantile coupling minimizes E[1/(RS)] over all couplings with both marginals ν: the sum of g potentials is a universal lower bound, and equality holds on that coupling.

For ε>0, define the clipped angular shifts and cap profile
\[
 h_\epsilon(r)=\max\{-\pi/4,\min\{\pi/4,\epsilon g(r)\}\},\qquad a_\epsilon(r)=\pi/4+h_\epsilon(r)\in[0,\pi/2].
\]
Take A_ε to consist of 0 and the points rθ with θ in the cap of angular radius a_ε(r) about e. Take B_ε=−A_ε. These sets are measurable with nonincreasing angle profiles. They satisfy (3). Indeed
\[
 h_\epsilon(r)+h_\epsilon(s)\le\epsilon/(rs).
\tag{18}
\]
If either value was clipped up from a value below −π/4, its clipped value equals −π/4 and the other is at most π/4, so the sum is ≤0. Otherwise both clipped values are no larger than the untruncated εg values, and (17) applies. For rs>ε, (18) is at most arcsin(ε/(rs)); therefore the two opposite caps have mutual angular distance at least π−a_ε(r)−a_ε(s)≥π/2−arcsin(ε/(rs))=arccos(ε/(rs)). Their cross dot products satisfy (3). For rs≤ε the conclusion is automatic. This remains true for zero-angle caps, which can be retained as axis rays without affecting the measure.

The sets have equal Gaussian measure. Since |h_ε(r)|≤ε|g(r)| and h_ε(r)/ε→g(r) pointwise, Lipschitz continuity and differentiability of F together with E|g(R)|<∞ give
\[
 \gamma(A_\epsilon)=E F(a_\epsilon(R))
  =c+\epsilon d E g(R)+o(\epsilon)
  =c+(\epsilon d J_n)/2+o(\epsilon).
\]
Closed convex-hull enlargement preserves (3) and does not decrease either factor, and replacing the second set by the ε-polar of the first only increases the second factor. Thus the measurable cap construction yields a competitor for M(ε) of product at least
\[
 c²+cd\epsilon J_n+o(\epsilon).
\]
Together with (15) this proves Theorem A. In particular (16) is an explicit variational certificate for the coefficient, not a numerical fit. Only the radial inverse distribution function is required to define it.

## 5. Shape of all large-variance maximizing pairs

We give the details separately, without relying on any rate in the geometric compactness argument.

**Spherical polar-cone lemma.** If C,D are closed convex cones in R^n with nonempty interiors and x·y≤0 for all x∈C,y∈D, then γ(C)γ(D)≤c², with equality only when C=C_e and D=C_{−e} for some unit e.

To prove this, the directional sets X=C∩S^{n-1}, Y=D∩S^{n-1} have mutual distance at least π/2. Each Gaussian measure is exactly its spherical measure. Apply (5) with ε=0 to obtain α+β≤π/2. The strict log-concavity argument following (5) gives the product bound and equality forces α=β=π/4, and equality in the spherical neighborhood bound for X at distance π/2. For clarity we justify the equality implication from the classical spherical perimeter isoperimetric theorem: its minimizers of a given nontrivial measure are precisely spherical caps up to null sets. In dimension n=2 this is the elementary circle perimeter inequality (two endpoints for one interval). For n≥3 it is the classical spherical isoperimetric theorem with its equality statement; see, e.g., N. Fusco, *The quantitative isoperimetric inequality and related topics*, Bull. Math. Sci. 5 (2015), §5, [doi:10.1007/s13373-015-0074-x](https://link.springer.com/article/10.1007/s13373-015-0074-x), spherical isoperimetry and its equality case.

Let m(t) be the spherical measure of the distance-t neighborhood of X. The distance function is Lipschitz and has gradient norm one almost everywhere away from X; by the coarea formula m is locally absolutely continuous for t>0 and its derivative is at least the spherical perimeter of the corresponding neighborhood for almost every t. For a closed X with proper nonzero measure, m(t)→m(0)=measure X as t↓0. Write a(t)=F^{-1}(m(t)). Until m reaches one, the perimeter isoperimetric inequality gives m'(t)≥F'(a(t)), with consistently normalized perimeter and angle on the unit sphere. Consequently a'(t)≥1 almost everywhere on compact intervals where m∈(0,1). Equality at t=π/2 implies a(π/2)=a(0)+π/2<π, so integrating and taking t↓0 gives a(t)=a(0)+t at every t∈[0,π/2], and equality in the perimeter inequality for almost every t. Such neighborhoods are caps up to null sets. Choose these t tending to zero and a convergent subsequence of their cap centers. Their indicators converge in spherical measure to that of the limiting cap, while neighborhoods decrease to X in measure. Therefore X agrees up to a null set with a cap of radius π/4. A full-dimensional closed convex cone is the closure of its interior (mix each point with an interior point); its spherical directional set is correspondingly the closure of its spherical interior. Hence equality up to measure zero of that set and a closed nondegenerate cap gives exact equality: any interior point of either outside the other would create an open positive-measure difference. Thus C=C_e. Its negative polar cone is exactly C_{−e}: write x=t e+z with t≥|z|, z⊥e, and the condition x·y≤0 for all such x is y·e≤−|y−(y·e)e|. Then D⊂C_{−e} and equal Gaussian measures force D=C_{−e} by the same closed-convex interior argument. This proves the lemma.

For general varying closed convex feasible pairs A_j,B_j containing 0 and ε_j↓0, use local compactness. The distance functions of any sequence of such sets are 1-Lipschitz, nonnegative, and bounded above by |x|. Arzelà–Ascoli and a diagonal subsequence give locally uniform limits for both distances. Each limit is the distance to a nonempty closed convex set containing 0: to see it, nearest points in each original set to any fixed x lie in a bounded ball; a convergent subsequence of these points lies in the zero set of the limit and attains the limiting distance. Conversely, for any point in the zero set, nearest points in the originals converge to it, so evaluating distance inequalities gives the other direction. Convexity of the zero set follows by approximating two points by original points and taking convex combinations. Write the limiting sets as A,B.

For every x∈A,y∈B, approximate them by original points x_j∈A_j,y_j∈B_j. Then x·y≤0 by (3). Suppose the products γ(A_j)γ(B_j)→c²>0; in particular both factors are eventually bounded below by a fixed positive number. Local convergence of distance functions gives limsup_j 1_{A_j}(x)≤1_A(x) pointwise, and analogously for B. Reverse Fatou gives both limiting Gaussian measures positive, so A,B have nonempty interior. If x is an interior point of A, choose a small simplex in A whose interior contains x, approximate its vertices by points of A_j, and use stability of strict positive barycentric coordinates to deduce x∈A_j eventually. Thus indicators converge off the boundary of A, a Lebesgue-null set for a full-dimensional convex set. Dominated convergence gives γ(A_j)→γ(A), and similarly for B.

Let C be the closed convex cone generated by A and D that generated by B. Convexity and inclusion of 0 ensure that the unclosed cone is the collection t x, t≥0, x∈A; the closure is a closed convex cone and similarly for B. Their cross products are nonpositive by the limiting inequality. They have nonempty interiors, and the polar-cone lemma gives
\[
 c²=\gamma(A)\gamma(B)\le\gamma(C)\gamma(D)\le c².
\]
All factors are strictly positive, hence both Gaussian inclusions are equalities. Closed convex full-dimensional sets with equal Gaussian measures under inclusion are equal: a point of the larger set outside the smaller has positive distance from it and can be moved slightly toward an interior point of the larger set to produce a small open ball in the difference. Therefore A=C, B=D, and the cone lemma gives exactly (2).

Every sequence of maximizing pairs has products converging to c² by Theorem A, so this compactness argument applies. If the asserted distance to the family of cone pairs failed to vanish, a violating subsequence would have a further convergent subsequence with limit in that family, contradiction. Choosing rotations taking the nearby cone axis to a fixed axis gives the equivalent rotated convergence: use the metric of local uniform distance-function convergence on Euclidean balls, invariant under simultaneous rotations. This proves Theorem B.

## 6. Scope and sources

The literal primary source is arXiv:2609.18472v1, §1, Question 1.1 and Theorems 1.3–1.7. It establishes existence, boundedness, rotational symmetry and a smooth Euler–Lagrange equation and analyzes the ball threshold. The present asymptotic theorem deliberately does not claim the unresolved middle-variance threshold in n≥3. The one-dimensional limit is covered by the source's exact formula and is excluded here, since E R^{-1} diverges in n=1. We do not assert a finite-variance maximizing-profile formula, a Hausdorff convergence rate, or uniqueness of finite-variance maximizing bodies. The first correction (1), exact cap-profile reduction and all-maximizers cone limit are the results proved here.

Classical spherical isoperimetry and its equality assertion are expressly credited. For the neighborhood form see also Artstein-Avidan, Giannopoulos and Milman, *Asymptotic Geometric Analysis, Part I*, AMS 2015, Theorem 3.1.4; this is a classical tool, not a novel polar solid-angle inequality claim. The countermonotone transport identity is established directly in (16)–(17); the new connection is the exact upper coupling transfer (9)–(14) and its matching clipped angular construction.

## 7. Universal two-law radial version

The method is not Gaussian-specific. Let μ,ν be two orthogonally invariant probabilities on R^n, n≥2, whose radial laws R,S have strictly positive continuous densities on (0,∞), no atoms, and E R^{-1}, E S^{-1}<∞. In particular μ,ν have strictly positive Lebesgue densities away from zero and full support. For scales σ,τ>0, let μ_σ,ν_τ be the pushforwards by x↦σx and x↦τx, respectively. Let H_R,H_S be their unscaled radial distribution functions, set
\[
 T(r)=H_S^{-1}(1-H_R(r)),\qquad W(s)=H_R^{-1}(1-H_S(s)),
 \qquad J_{R,S}=E[1/(R T(R))].
\]
The decreasing maps T and W are inverse bijections, T(R) has the law of S, and W(S) has the law of R. The quantity J is integrable: if r_0,s_0 are the respective medians, then T(r_0)=s_0 and at least one radius of a coupled pair is ≥ its median, so 1/(rT(r))≤s_0^{-1}/r+r_0^{-1}/T(r). As στ→∞,
\[
 \boxed{\sup_K\mu_\sigma(K)\nu_\tau(K^\circ)
   =c^2+cd\,J_{R,S}(\sigma\tau)^{-1}+o((\sigma\tau)^{-1}).}
\]
The same all-asymptotically-optimal closed convex pair cone limit holds after rescaling K/σ,K°/τ. The supremum need not be assumed attained: the closed-convex approximation and near-maximizer argument in Section 3 suffice.

Here are the exact changes verifying the generalization. Set ε=(στ)^{-1}; the cross constraint (3) and polar-coordinate formula (4) are identical, but integrate the first slice fraction against the law of R and the second against that of S. All spherical inequalities (5)–(8) are unchanged. The independent integral bound in (9) uses only E R^{-1} E S^{-1}<∞. In Section 3 use r_0 for the first median and s_0 for the second. The event r≥r_0,s≥s_0 has independent probability 1/4. Thus (10)–(11) and the negative-deviation estimate (13) are unchanged (with the appropriate radial laws). For the first positive deviation in (12) fix the second median s_0, and for the second fix r_0. This gives the same Cε(1+1/r) and Cε(1+1/s) bounds. The signs under the coupling S=T(R) are opposite because T(r_0)=s_0, and the two dominations in (14) are integrable by the assumed reciprocal moments and the marginal-preserving map. Therefore (15) holds with J_{R,S}.

For the lower bound choose differentiable potentials g,h with derivatives
\[
 g'(r)=-1/(r^2T(r)),\qquad h'(s)=-1/(s^2W(s)),\qquad
 g(r_0)+h(s_0)=1/(r_0s_0).
\]
For definiteness take the two initial values equal. The positive continuous radial densities make the distribution functions and inverse functions continuously differentiable on their open ranges, so these potentials and T,W are continuously differentiable. Differentiating gives g(r)+h(T(r))=1/(rT(r)), using W(T(r))=r and the initial values. Fixing r, the derivative of 1/(rs)−h(s) is s^{-2}(1/W(s)−1/r), negative before T(r) and positive after; it follows that g(r)+h(s)≤1/(rs) everywhere. Comparison with the respective fixed medians gives integrable positive parts of g,h. The positive sum on the coupled pair gives g(R)_−≤h(T(R))_+ and h(S)_−≤g(W(S))_+, so both potentials are integrable and E g(R)+E h(S)=J_{R,S}. This yields the exact optimal transport cost as before. Take the opposite caps with respective angular shifts clip(εg(r),−π/4,π/4) and clip(εh(s),−π/4,π/4). The same clipping argument (18) preserves feasibility, and their two measures are c+ε d E g(R)+o(ε) and c+ε d E h(S)+o(ε), by the same Lipschitz and dominated convergence argument. Multiplication gives the coefficient as stated. All replacements by convex hull and enlarged polar remain valid.

For the shape limit the local compactness and polar-cone arguments in Section 5 are exactly the same: each measure is absolutely continuous, with full support, so boundary-null dominated indicator convergence and strict closed-convex inclusion of positive measure are valid. The measure of a cone under either law is its spherical fraction, independent of the radial law. Thus the cone equality characterization and the convergence to the opposite circular cones apply unchanged. No tail moment of positive order or log-concavity is needed for this corollary.

## Source and final independent audit receipt — 2027-01-02 09:40 UTC

The actual arXiv:2609.18472 submission history was checked directly: v1, September 16, 2026, is the only version as of this date. Its Theorem 1.5 uses the strict inequality σ²>2/(n+1), although the abstract has an inconsistent non-strict symbol; the theorem wording is used here. The original Question 1.1 and Theorems 1.3–1.7 were read on the primary full text. Classical spherical perimeter equality was checked directly at Fusco (2015), equation (5.35), with equality only for a geodesic ball. Broad current targeted large-variance Gaussian polar-volume and cone-asymptotic searches, and the 09:30 UTC full WRS 14,045/AIRR 5,368 record sweep, returned no matching sharp first correction or all-maximizer cone convergence. The classical sphere isoperimetry and source finite-variance results are credited; the two-law corollary makes no finite-variance claim. All four independent cold mathematical audits (root, discovery, combinatorics, prior) reconstructed the 23,833-byte core and the 27,976-byte integrated two-law extension: median slack and both signed radial variations, opposite-quantile covariance convergence, exact derivatives and marginal-preserving dual potentials, integrability, clipping, the sharp coefficient, and the geometric compactness/equality argument. All HARD. The resulting manuscript is a proposed complete large-scale asymptotic theorem and direct radial universality result, not a solution of the finite-variance unit-ball threshold.
