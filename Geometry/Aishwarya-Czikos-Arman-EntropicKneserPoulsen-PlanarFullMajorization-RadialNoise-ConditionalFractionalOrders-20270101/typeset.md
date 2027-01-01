# Entropic Kneser–Poulsen beyond Gaussian noise: full planar majorization, weighted wall reduction, and a conditional all-dimensional fractional theorem

Blake Stone — January 1, 2027

## Abstract

We answer the entropic Kneser–Poulsen question of Aishwarya, Alam, Li, Myroshnychenko and Zatarain-Vera for every radial nonincreasing noise density, every source measure and every contraction in dimensions one and two, in the stronger form of majorization. The same holds in every dimension for piecewise smooth contracting motions and for contractions admitting such a motion in at most two extra dimensions, including all affine and coordinatewise strong contractions. The mechanism is an exact mixed-difference refinement of the Csikós intersection first variation: arbitrary supermodular functions of coverage have positive coefficients on every individual signed power-wall region. The Bezdek–Connelly dimension reduction works for these regions one at a time. Using the more recent wall-convexity lemmas of Arman–Bondarenko–Prymak–Radchenko, we obtain the corresponding majorization for weighted finite ball families with at most \(d+5\) labels in \(d\ge3\), and for their common-boundary intermediate-configuration class, with no cardinality restriction.

A separate implication takes the recent full Euclidean volume Kneser–Poulsen theorem claimed in Hexagon preprint 2612.04790v1 as an explicit input. Randomizing ball radii by a Poisson construction gives a Laplace-transform order for arbitrary radial profiles and arbitrary source measures under every contraction in every dimension. This proves the entropy inequalities for every order \(0\le\alpha\le2\), for all integer orders and for \(\alpha=\infty\). Finally we establish a sharp logical limitation: the collection of individual subset union and intersection volume comparisons alone cannot imply the noninteger orders \(\alpha>2\); abstract finite set systems exhibit obstructions for each such order. They are not geometric counterexamples.

## 1. Statements and attribution

A radial nonincreasing profile is a measurable nonnegative function \(g(x)=\widetilde g(|x|)\) on \(\mathbb R^d\), with \(\widetilde g\) nonincreasing. We permit different such profiles at different centers. More generally, let \((S,\mu)\) be a finite measure space, \(p,q:S\to\mathbb R^d\) measurable maps with
\[
              |q(s)-q(s')|\le |p(s)-p(s')|\quad(s,s'\in S),
\tag{1}
\]
and let \(g_s\) be a jointly measurable family of radial nonincreasing integrable profiles with \(0<M:=\int_S\|g_s\|_1\,d\mu(s)<\infty\). Define the translate mixtures
\[
       f_P(x)=\int_S g_s(x-p(s))\,d\mu(s),\qquad
       f_Q(x)=\int_S g_s(x-q(s))\,d\mu(s).
\tag{2}
\]
They both have mass \(M\). In the probabilistic case take a law \(\mu\) of \(X\), \(p(s)=s,\ q(s)=T(s)\), and \(g_s=f_W\) the density of independent noise \(W\). Normalize by \(M\) when speaking of probability entropies.

We use the usual majorization order of equal-mass nonnegative \(L^1\) functions:
\[
              f_P\preceq f_Q\quad\Longleftrightarrow\quad
       \int(f_P-c)_+\le\int(f_Q-c)_+\quad(c\ge0).
\tag{3}
\]
This is equivalent to the integral comparison for all convex tests with \(\Phi(0)=0\) whenever the integrals are defined, and to the usual rearrangement-majorization order. In particular it implies every Rényi entropy comparison \(h_\alpha(f_Q/M)\le h_\alpha(f_P/M)\), \(0\le\alpha\le\infty\) (for Shannon entropy, when defined). This standard equivalence is also the one used in the entropic Kneser–Poulsen literature.

**Theorem A (unconditional majorization in low-dimensional and continuously realizable cases).** Equation (3) holds for (2) in \(d=1,2\). More generally it holds in any \(d\) if for every finite list of source and target centers the contraction in (1) admits a piecewise smooth monotonically contracting motion in \(\mathbb R^{d+2}\) between isometrically embedded endpoint configurations. Consequently it holds, in all dimensions, in particular for all affine contractions and for firmly nonexpansive maps \(T\) (i.e., \(\|T(x)-T(y)\|^2\le (T(x)-T(y))\cdot(x-y)\)). By chaining separate lifted coordinate replacements it also holds for strong coordinatewise contractions \(|T_i(x)-T_i(y)|\le |x_i-y_i|\). It also holds directly for piecewise smooth contracting motions in the original space. No log-concavity or even unimodality of the source law is assumed, and the radial profiles need not be log-concave.

**Theorem B (supermodular finite-ball transfer through the latest wall lemmas).** For a finite family of \(N\) balls with individually fixed radii and weights, write \(I_P(x)=\{i:x\in B(p_i,r_i)\}\); likewise \(I_Q\). Let \(F:2^{[N]}\to\mathbb R\) be supermodular, \(F(\varnothing)=0\), meaning
\[
 D_{ij}F(J):=F(J\cup\{i,j\})-F(J\cup\{i\})-F(J\cup\{j\})+F(J)\ge0
 \quad (i,j\notin J,\ i\ne j).
\tag{4}
\]
Then
\[
                \int F(I_P(x))\,dx\le \int F(I_Q(x))\,dx
\tag{5}
\]
under every contraction admitting a piecewise smooth lift in \(d+2\) as in Theorem A. In addition, taking as input the analytic wall lemmas in Arman–Bondarenko–Prymak–Radchenko [arXiv:2611.41086v1](https://arxiv.org/html/2611.41086v1), (5) holds for \(d\ge3,\ N\le d+5\), and for arbitrary \(N,d\) whenever there exist vectors \(w_i\) in a Euclidean space (not necessarily of dimension \(d\)) with
\[
    |w_i|=r_i,\qquad |q_i-q_j|\le|w_i-w_j|\le|p_i-p_j|.
\tag{6}
\]
For equal radii \(r\), a uniform contraction with separating value \(a\) satisfies (6) whenever
\(r^2\ge (N-1)a^2/(2N)\), in particular whenever the source intersection is nonempty. For \(F(J)=\Phi(\sum_{j\in J}\beta_j)\), \(\beta_j\ge0\), every convex \(\Phi\) with \(\Phi(0)=0\) is supermodular. Thus (5) gives full majorization of weighted mixtures of ball indicators in these finite-family regimes. The recent-lemmas part of Theorem B is explicitly a transfer of their analytic input, not an assertion that those lemmas have been independently reproved here. The classical d+2 lift part is independent of that input.

**Theorem C (conditional all-dimensional fractional entropy theorem).** Assume the full Euclidean Kneser–Poulsen volume comparisons for arbitrary finite families of balls with individually fixed radii, as stated in Theorem A of ChatGPT, directed by Heng Ma, [Hexagon 2612.04790v1](https://hexagonmath.org/pdf/2612.04790v1). Then (2) satisfies
\[
       \int (1-e^{-t f_Q})\,dx\le\int (1-e^{-t f_P})\,dx
                       \qquad(t>0).
\tag{7}
\]
In addition,
\[
                         \int f_Q^m\ge\int f_P^m
                          \qquad(m\ge2\ \text{integer}).
\tag{8}
\]
Consequently for every source measure as above and every dimension,
\[
 h_\alpha(f_Q/M)\le h_\alpha(f_P/M),\qquad
 \alpha\in[0,2]\ \cup\ \{3,4,5,\ldots\}\ \cup\ \{\infty\}.
\tag{9}
\]
The conclusions for order 1 require only that the Shannon integrals be defined in the usual extended sense; in particular finite absolute entropy suffices. Equation (7) alone implies the interval \([0,2]\), using the union comparison only. Equation (8) uses the intersection comparison. All of Theorem C is expressly conditional on that stated geometric input; we do not independently prove or referee the recent Hexagon proof, which reports a Lean formalization and no human check.

**Theorem D (scope of a direct subset-volume implication).** For each noninteger \(\alpha>2\) there exist two finite abstract set systems with identical individual set measures, whose every labelled subset intersection measure increases and whose every labelled subset union measure decreases, yet the integral of the \(\alpha\)-th power of the coverage multiplicity decreases. Thus the subset-volume comparisons for a fixed family alone are insufficient to establish the missing noninteger orders in (9). These set systems are abstract measured sets, not balls; this is not a counterexample to the geometric or entropic conjecture.

**Exact literature.** The entropy question is Question 1 in Aishwarya–Alam–Li–Myroshnychenko–Zatarain-Vera, *Entropic exercises around the Kneser–Poulsen conjecture*, Mathematika 69 (2023), 841–866, DOI 10.1112/mtk.12210, [arXiv:2210.12842v2](https://arxiv.org/html/2210.12842v2), Section 1.1.2. Their Proposition 1.1 already derives integer Rényi orders from the intersection conjecture for uniform-ball noise, and Corollary 1.2 applies the classical \(d+3\) cardinality bound to these orders. Their Theorem 2.3 concerns log-concave summands, and Theorem 2.4 radially symmetric unimodal source and noise; other contraction classes in Section 2 have further hypotheses. Aishwarya–Li, [arXiv:2409.03664](https://arxiv.org/abs/2409.03664), IMRN 2025 rnaf140, resolve all Rényi orders for Gaussian noise. Their more recent *Gaussian convolution, internal energies, and the Kneser–Poulsen conjecture*, [arXiv:2609.07041v1](https://arxiv.org/html/2609.07041v1), Theorems 1.2 and 1.3, proves all convex Gaussian internal energies in dimensions one and two and stronger Gaussian comparisons for continuous contractions; their Section 1.2 already uses dimension lifting and marginalization for Gaussian pressure classes. The new claims in Theorem A are for arbitrary radial nonincreasing noise, including bounded-support uniform-ball noise and step profiles, and are not first Gaussian entropy results. Our geometric wall transfer uses Csikós's intersection variation formula and Bezdek–Connelly's dimension reduction, *Pushing disks apart — the Kneser–Poulsen conjecture in the plane*, J. Reine Angew. Math. 553 (2002), 221–236, [author PDF](https://pi.math.cornell.edu/~connelly/kneser.pdf). Bezdek–Connelly, *On the weighted Kneser–Poulsen conjecture*, DOI 10.1007/s10998-008-8121-4, [author PDF](https://pi.math.cornell.edu/~connelly/Slepian-2.pdf), consider weighted flower formulas built from minima and maxima, with consistent pair signs; these are distinct from the supermodular coverage-function condition here. Arman et al. explicitly leave unrestricted intermediate intrinsic volumes outside their Theorem 1.2 and prove volume comparisons, not the coverage majorization (5). We use their analytic lemmas without claiming priority for those volume comparisons. The probabilistic layer-cake argument giving integer orders is directly analogous to the prior Proposition 1.1; the new conditional content is the all-profile Laplace comparison and fractional interval.

## 2. Exact mixed-difference wall identity

Let \(D\) denote an ambient Euclidean dimension, \(z_i(t)\) a piecewise \(C^1\) motion of distinct centers, \(r_i>0\) fixed. For a real parameter \(s\), write
\[
 B_i(t,s)=\{x:|x-z_i(t)|^2\le r_i^2+s\},\qquad
 I(t,x,s)=\{i:x\in B_i(t,s)\}.
\]
A ball with \(r_i^2+s<0\) is empty. Let \(\pi_i(t,x)=|x-z_i(t)|^2-r_i^2\); then the shifted ball condition is \(\pi_i\le s\). Expand a finite set function \(F\), \(F(\varnothing)=0\), in its Boolean Möbius coefficients:
\[
 F(I)=\sum_{\varnothing\ne A\subseteq I} c_A,\qquad
 c_A=\sum_{B\subseteq A}(-1)^{|A|-|B|}F(B).
\tag{10}
\]
Thus
\[
 H(t,s):=\int F(I(t,x,s))\,dx
          =\sum_{\varnothing\ne A\subseteq[N]}c_A\,
              \operatorname{vol}_D\Big(\bigcap_{i\in A}B_i(t,s)\Big).
\tag{11}
\]
No positivity of \(c_A\) is assumed. Every term has compact support in \(x\) for fixed \(s\), and its volume is absolutely continuous along a smooth bounded motion (the symmetric difference of a ball and a translated copy is bounded by a constant times the center displacement). Generically the equal-power hyperplane of two distinct centers has dimension \(D-1\), and other equality hyperplanes meet it in sets of \((D-1)\)-measure zero. The nongeneric triple-tie issue can be eliminated for almost every \(t\) by arbitrarily small generic perturbations of squared radii: for each fixed \(t\) with distinct centers the coincidences impose nontrivial affine conditions on the radii, and Fubini then avoids them almost everywhere in time. We return to repeated centers below.

Write \(\ell_{ij}(t)=|z_i(t)-z_j(t)|\). The standard Csikós formula for the intersection over \(A\) is
\[
 \frac{d}{dt}\operatorname{vol}_D(\bigcap_{i\in A} B_i(t,s))
       =-\sum_{i<j,\ i,j\in A} \ell'_{ij}(t)\,
                         \operatorname{vol}_{D-1}(W^{A}_{ij}(t,s)),
\tag{12}
\]
where the truncated farthest-power wall is
\[
 W^{A}_{ij}(t,s)=\{x:\pi_i=\pi_j\le s,\ \pi_l\le\pi_i\ (l\in A\setminus\{i,j\})\}.
\tag{13}
\]
It is important that the others' powers in (13) are **at most** the common power, since it is the farthest cell (not nearest cell) decomposition of the common intersection. For the full index set, partition the pair hyperplane by all sign patterns
\[
 \Pi_{ij,J}(t)=\{x:\pi_i=\pi_j,\ \pi_l\le\pi_i\ (l\in J),\
                   \pi_l>\pi_i\ (l\notin J\cup\{i,j\})\},
       \quad J\subseteq[N]\setminus\{i,j\}.
\tag{14}
\]
These regions have disjoint interiors and may have zero measure. Their truncated wall measures are
\(W_{ij,J}(t,s)=\operatorname{vol}_{D-1}\big(\Pi_{ij,J}(t)\cap\{\pi_i\le s\}\big)\).
On such a region, the wall from a subset \(A\) with pair \(i,j\) contributes exactly if \(A\setminus\{i,j\}\subseteq J\), by (13). The summed coefficient is therefore
\[
 \sum_{U\subseteq J}c_{U\cup\{i,j\}}=D_{ij}F(J).
\tag{15}
\]
This identity is immediate from (10) applied to the four terms of the mixed difference. Combining (11)–(15) gives the exact formula, for almost every generic time,
\[
 \boxed{\displaystyle
 \partial_t H(t,s)=-\sum_{i<j}\ell'_{ij}(t)
                  \sum_{J\subseteq[N]\setminus\{i,j\}}
                         D_{ij}F(J)\,W_{ij,J}(t,s).}
\tag{16}
\]
The total mass of the \(D-1\) regions for a given pair is bounded by the cross-sectional area of its radius-\(\sqrt{r_i^2+s}\) ball, hence finite for fixed \(s\).

For supermodular \(F\) all coefficients (4) are nonnegative. Along a contraction \(\ell'_{ij}\le0\); hence (16) is nonnegative and proves (5) for smooth contractions in dimension \(D=d\). Integrating in time also proves the same statement for a piecewise smooth contraction.

Two points about repetitions: for a finite list of center paths with nonincreasing pair distances, a pair that coincides remains coincident thereafter. There are finitely many first-collision times. Off them the membership in each group of coincident center trajectories is fixed. If the balls have distinct radii within each such group, in every intersection on the right of (11) only its smallest-radius selected label need be retained from that group. Apply (12) to that effective list of distinct centers. For a pair of effective labels \(i,j\) from different groups, condition (13) allows other same-center labels precisely when they have at least as large a radius, exactly the condition that they are redundant; therefore the same mixed-difference summation (15) gives (16) for pairs in distinct groups. There are no walls for pairs in the same group. Arbitrarily small generic fixed perturbations of radii first remove equal-radius ties and generic hyperplane coincidences, as noted above. Pass back by volume continuity of each finite subset intersection. This handles repeated centers, including repeated labels for different concentric profile levels, directly for smooth contracting motions. Alternatively, for comparisons of endpoints of arbitrary contractions, all repeated-label degeneracies can be removed by strict endpoint approximations: slightly expand \(P\), shrink \(Q\), and then make small distinct perturbations of labels, with the \(P\)-perturbation larger than the \(Q\)-perturbation within each source-coincident class. Contraction is preserved and endpoints converge. This standard approximation is detailed in Arman et al. Section 2.4 and does not require any continuity of \(F\) beyond its finite table of values.

For positive weights \(\beta_i\) and \(F(J)=\Phi(\sum_{l\in J}\beta_l)\) with \(\Phi\) convex and \(\Phi(0)=0\), the mixed coefficient is
\[
  D_{ij}F(J)=
 \Phi(b+\beta_i+\beta_j)-\Phi(b+\beta_i)-\Phi(b+\beta_j)+\Phi(b)\ge0,
 \quad b=\sum_{l\in J}\beta_l ,
\tag{17}
\]
by monotonicity of secant increments of a convex function. Thus the variation directly proves the convex integral comparison, not merely comparison of integer moments. Formula (16) also explains the role of pairwise supermodularity, rather than any sign assumption on higher mixed differences.

## 3. One-step dimension reduction and all planar contractions

Suppose an endpoint contraction of centers in \(\mathbb R^d\) is realized by a piecewise smooth contracting motion in \(\mathbb R^{d+2m}\), with each endpoint isometrically embedded in a \(d\)-plane (the planes may differ). Let \(h_d(s)\) denote the difference between the target and source integrals in dimension \(d\), with common squared-radius increment \(s\); let \(G_{d+2m}(s)\) be the difference between the embedded endpoint integrals. At either endpoint, slice along the extra \(2m\) coordinates \(y\): on that slice the original \(d\)-dimensional radii have squared increment \(s-|y|^2\), and exactly the same set-function table \(F\) is evaluated. Fubini and polar integration in the auxiliary coordinates yield the exact identity
\[
 G_{d+2m}(s)=\frac{\pi^m}{(m-1)!}
              \int_{-\infty}^{s}(s-u)^{m-1}h_d(u)\,du,
       \qquad G_{d+2m}^{(m)}(s)=\pi^m h_d(s).
\tag{18}
\]
The integrand vanishes for \(u<-\max_i r_i^2\) since \(F(\varnothing)=0\). Continuity of \(h_d(u)\) follows from (11) and continuity of each intersection volume in the radii, including zero radii (the corresponding ball eventually has vanishing volume). Thus the indicated differentiability follows from ordinary iterated integration; it does not require differentiability of \(F\) or of the intersection at critical radius values.

For \(m=1\), use (16) integrated in time for the full lifted motion:
\[
 G_{d+2}(s)=\int_0^1 \sum_{i<j}(-\ell'_{ij}(t))
                           \sum_J D_{ij}F(J)W_{ij,J}(t,s)\,dt .
\tag{19}
\]
For each \(t,i,j,J\), the underlying power region \(\Pi_{ij,J}(t)\) is independent of the common increment \(s\); only its truncation by \(\pi_i\le s\) varies, and that measure is nondecreasing in \(s\). All coefficients in (19) are nonnegative. The integral is finite on bounded \(s\)-intervals by the wall-area bound and bounded total pair-distance variation. Thus \(G_{d+2}(s)\) is nondecreasing for positive shifts \(s\), and (18) implies \(h_d(s)\ge0\) there. By continuity, \(h_d(0)\ge0\). This proves the lifted-contraction part of Theorems A and B, including every mixed supermodular coverage test. It is precisely the classical dimension-reduction trick, now applied to each signed power-wall region.

Every contraction between finite endpoint configurations in \(\mathbb R^d\) has the analytic leapfrog lift
\[
               z_i(\theta)=(p_i\cos\theta,q_i\sin\theta)
                \in\mathbb R^{2d},\qquad 0\le\theta\le\pi/2,
\tag{20}
\]
because each squared distance is the convex combination \(\cos^2\theta\,|p_i-p_j|^2+\sin^2\theta\,|q_i-q_j|^2\), nonincreasing in \(\theta\). If \(d=1,2\), this fits in \(d+2\) dimensions, adding an unused coordinate for \(d=1\). Thus (5) holds for all finite ball families in those dimensions, including arbitrary weights and arbitrary radii, under every contraction. This is stronger than ordinary volume Kneser–Poulsen and uses only the established Csikós–Bezdek–Connelly machinery, not Ma or Arman.

Several further lifts in every dimension deserve explicit mention. Two endpoint configurations of affine ranks \(a,b\) with \(a+b\le d+2\) can be embedded in orthogonal spaces of dimensions \(a,b\), then use the same leapfrog. A firmly nonexpansive map gives a contraction along \(z_t=(1-t)p+tq\), since for any pair with difference \(v\) and target difference \(w\), the derivative of \(|(1-t)v+tw|^2\) is affine in \(t\), nondecreasing, and at \(t=1\) equals \(2(|w|^2-v\cdot w)\le0\). An affine contraction reduces by a target Euclidean isometry to a positive semidefinite linear contraction, which is firmly nonexpansive. Finally, for a strong contraction in coordinates, each \(T_i\) depends only on \(x_i\) and is scalar 1-Lipschitz because if \(x_i=y_i\) the target coordinates coincide. Replace the coordinates one at a time. For the single coordinate being changed, use the two-coordinate leapfrog while keeping every other coordinate unchanged; its pair distances decrease, and the motion lies in \(d+1\), hence in \(d+2\) after adding a dummy coordinate. This proves (5) separately for each coordinate replacement, and chaining the comparisons proves it for the full map. No assertion is needed about a single simultaneous lift of the full multi-coordinate map.

## 4. Higher-cardinality and common-boundary transfer

We now use the actual analytic wall lemmas of Arman–Bondarenko–Prymak–Radchenko, arXiv:2611.41086v1, Sections 3–6. Their original theorems are volume comparisons for unions and intersections. We show that their proof controls each region (14), not just a wall with all the same inequalities.

### 4.1 Common boundary intermediate

Assume (6). For either endpoint \(X=P,Q\), their motion from the spherical configuration \(w=(w_i)\) to \(X\) is
\[
                 z_i(t)=(\sqrt{1-t}\,w_i,\sqrt t\,x_i).
\]
Use an even auxiliary dimension \(k=2m\ge2\) large enough to realize \(w\). This motion has all squared distances affine in \(t\), hence a constant sign of each distance derivative and is an expansion from \(w\) to \(P\), a contraction from \(w\) to \(Q\). Reverse the first motion so both integrated gains from \(P\) to \(Q\) are positive wall contributions. More exactly \(-\ell'_{ij}\,W_{ij,J}\,dt\) in the orientation of the contraction equals \(\frac12|\Delta\ell_{ij}^2| W_{ij,J}/\ell_{ij}\,dt\) after parametrizing either motion as above. Sum the two gains; the common intermediate value cancels. Formula (16) shows each integrated region is multiplied by the nonnegative constant \(D_{ij}F(J)|\Delta\ell_{ij}^2|/2\).

We verify their Section 3 proof applies to each sign pattern \(J\). First assume \(w_i\) affinely independent, as in the source. In lifted coordinates \(u=(u_W,u_X)\) put \(y=(\sqrt{1-t}\,u_W,\sqrt t\,u_X)=t\xi\). Because \(|w_i|^2=r_i^2\), all power differences divided by \(t>0\) are affine functions of \(\xi\) independent of \(t\). Hence every choice of weak power inequalities in (14), with either sign on each of the remaining labels, corresponds to one fixed polyhedron on the pair hyperplane in the \(\xi\) coordinates. Their change of variables for \(W_{ij}/\ell_{ij}\) (Eq. 2.9) is independent of the signs chosen. It gives the positive density factor \(t^\gamma(1-t)^{-m}\), \(\gamma=2m+d/2-1\). For a fixed \(\xi\) the truncation condition is
\[
  At^2/(1-t)+Bt<s,\quad A=|\xi_W|^2,\quad
  B=|\xi_X|^2-2\langle(w_i,x_i),\xi\rangle+|x_i|^2-r_i^2.
\]
Thus the time-integrated contribution for our region is a positive integral over that fixed polyhedron of the function in their Lemma 3.1, with \(v=s\). The lemma states that its \(m\)-th derivative is nonnegative on \(s>0\), provided \(\gamma\ge2m-1\), as holds here. Equivalently its \(m\)-th forward differences are nonnegative on \(s>0\), a property preserved by positive integration. Where \(A=0\), replace \(A\) by \(A+\epsilon\) and use monotone convergence as in their proof. The polyhedron being different from the original nearest or farthest wall has no effect at all: one never invokes its sign pattern in this analytic lemma. Finiteness follows from the wall-area bound and the integrability of distance derivatives exactly as in their Section 2.1.

Summing all the nonnegative weighted forward differences and using cancellation of the intermediate value shows
\(\Delta_h^m G_{d+2m}(s)\ge0\) for \(s,h>0\), with the same notation as (18). By (18), divide by \(h^m\) and let \(h\downarrow0\) to get \(h_d(s)\ge0\) on \(s>0\), then continuity at 0. The same approximation of the \(w_i\)'s by \((w_i,\epsilon e_i)\) and radii by \(\sqrt{r_i^2+\epsilon^2}\), with source slightly expanded and target slightly contracted, preserves (6) and gives the affinely independent case. The details are in their Section 3 proof (lines following Eq. 3.1); all our functionals are finite linear combinations (11), so the identical volume-continuity limit applies.

For an equal-radius uniform contraction with separating value \(a\), take the regular \((N-1)\)-simplex of side \(a\), whose circumradius is \(a\sqrt{(N-1)/(2N)}\), then shift it by an orthogonal displacement to put all vertices on the sphere of radius \(r\). This constructs (6) whenever the stated radius threshold holds. If the source intersection is nonempty, a point \(x\) in it gives
\[
 Nr^2\ge\sum_i|p_i-x|^2\ge N^{-1}\sum_{i<j}|p_i-p_j|^2
                            \ge (N-1)a^2/2,
\]
so the threshold indeed holds. For majorization we cannot dismiss the case of an empty source intersection as trivial; the theorem here retains the radius hypothesis.

### 4.2 The \(d+5\) cardinality bound

For \(d\ge3\) use the motions in \(\mathbb R^{d+4}\) from their Sections 4, 5 and 6. Their proof of nonnegative second differences of the integrated truncated-wall volume divided by \(\ell_{ij}\) applies with independent choices of signs in (14), as follows.

*Up to \(d+4\) labels.* In Proposition 4.2, with \(d+4\) generic labels the affine span of the interior configurations has dimension \(d+3\) and a unique common radical point in that span. Every choice of affine power differences relative to \(\pi_i=\pi_j\), with individually chosen signs, defines a polyhedral cone in the pair hyperplane about the same radical point. The proof uses only polar coordinates on that cone and the one free perpendicular direction. Each ray and free direction give a disk slice with a nonnegative convex weight \((c+x)_+^{d+1}\). Lemma 4.1 gives convexity of that contribution in the common squared-radius increment \(s\), then integrate ray and time. This is independent of which signs define the cone. For smaller cardinalities, zero-weight duplicate labels and the approximation below suffice, or the same argument with extra free perpendicular directions.

*For \(d\ge4,\ N=d+5\).* In Section 5 they simultaneously reduce the paired endpoint Gram matrices to \(M_P=E^{\mathsf T}\operatorname{diag}(\theta_i)E,\ M_Q=E^{\mathsf T}\operatorname{diag}(1-\theta_i)E\). Four \(\theta\)'s are 1, four are 0, and the remaining \(k=d-4\) lie in \((0,1)\). On a pair hyperplane the remaining \(d+3\) independent affine power differences \(f_l(y,t)\) (Eq. 5.3) are coordinates, with affine offsets in \(t\). Replace them by \(h_l=\epsilon_l f_l\), choosing separately \(\epsilon_l=\pm1\) for every sign in (14). This is merely a change of signs of independent coordinates, so all Jacobian magnitudes are unchanged. The region becomes the same nonnegative orthant. Set \(h_l=\rho\alpha_l\) with \(\alpha\) in the simplex, \(\rho\ge0\). The remaining spatial coordinates are affine in \((t,\rho)\). The exact measure factor is \(\rho^{d+2} [t(1-t)]^{-2}\prod_{j=1}^{k} l_j(t)^{-1/2}\) times a positive constant; \(l_j\) are positive affine functions of \(t\). The truncation has the form \(F(t,\rho)\le r_i^2+s\) of their Lemma 5.1, a sum of squares of affine functions divided by positive affine functions in \(t\). That lemma assumes \(d+2\ge4+k/2\), which holds, and has no hypothesis on the choices of signs or on the resulting affine functions. It gives convexity after time integration and then integration over \(\alpha\) for each of our signed regions.

*For \(d=3,\ N=8\).* In Section 6 there are six nonnegative slack coordinates on the pair hyperplane in the first six realization coordinates, with one affine relation; the seventh coordinate is free. For a mixed sign pattern use \(h_l=|\lambda_l|\epsilon_l f_l\) rather than the common sign \(\epsilon\) in their displayed proof. In the affine relation divide by \(|\lambda_l|\epsilon_l\): each resulting coefficient is either \(+1\) or \(-1\), so it has exactly the same form
\(\sum_{l\in L}h_l-\sum_{l\in R}h_l=C(t)\)
for possibly different groups \(L,R\), with \(C\) affine. Reverse all signs of the relation if necessary to make \(|L|\ge|R|\). Their proof uses only this size split, not how the two groups arose. If \(|L|\ge4\), fix the other slacks, set the sum of the \(L\) coordinates to \(H(t)\), and use simplex coordinates with Jacobian \(H(t)_+^{|L|-1}\). The power \(|L|-1\ge3\), and the spatial position for fixed angular coordinates is affine in \(t\). The remaining integral has exactly the form of their Lemma 6.1 after polynomial division (Eq. 6.8), with the same positive prefactor and arbitrary affine \(H\). It is convex in \(s\). If the two groups have size \(3,3\), their fixed-time decomposition into \(L\) and \(R\) simplices with sums \(|C|+\rho,\rho\) gives weight \((|C|+\rho)^2\rho^2\) for \(\rho\ge0\), a nonnegative convex function when extended by zero to the negative half-line. Together with the free coordinate this gives the disk lemma 4.1, again with convexity. Degenerate zero coefficients are excluded by exactly the same generic approximation as in their argument. Thus every independent sign choice works.

It follows in all these cases that for each pair and sign pattern the time-integrated \(W_{ij,J}/\ell_{ij}\) has nonnegative second differences in \(s\). Multiply by the nonnegative coefficients \(D_{ij}F(J)|\Delta\ell_{ij}^2|/2\) in (16), sum, and apply (18) with \(m=2\). This proves (5) for generic endpoint configurations. To handle fewer labels, add dummy labels carrying no dependence in \(F\), initially duplicates of an existing pair. The function table stays supermodular since the mixed differences involving a dummy vanish. Use exactly the source's strict-contraction generic approximation (Section 2.4) with the resulting \(d+5\) labels, then pass back by continuity of the finite sum (11). This proves the entire stated higher-cardinality part of Theorem B.

Only the analytic lemmas of the recent Arman et al. preprint are used in this subsection and the preceding one; we have independently verified why their hypotheses hold for arbitrary sign patterns. We do not infer (5) merely from the statement of their ordinary volume theorem.

## 5. Passage to arbitrary radial mixtures for majorization

The full mixture result in Theorem A uses (5) for arbitrary finite numbers of ball labels in the d+2 lift case, not only the finite cardinality theorem above.

First consider a finite list of profiles. Approximate every \(g_s(x)=\widetilde g_s(|x|)\) in \(L^1\) by finite nonnegative nonincreasing radial step functions, obtained by discretizing the height and truncating the support. Each such function is a finite positive linear combination of indicators of concentric balls. Repeated centers are permitted: for the d+2 lift, repeated endpoint labels ride on the same trajectories, and formula (16) already handles this as explained after it; in dimensions one and two one may also use the strict endpoint approximation. Apply (5) with \(F(J)=(\sum_{j\in J}\beta_j-c)_+\) for \(c\ge0\). The integrals then satisfy (3). Passing to the original finite profile mixture uses
\[
      \left|\int(f-c)_+-\int(\widetilde f-c)_+\right|
                           \le\|f-\widetilde f\|_1
\tag{21}
\]
and translation invariance of \(L^1\) errors.

For general (2), the map 
\(s\mapsto (g_s(\cdot-p(s)),g_s(\cdot-q(s)))\)
is a strongly measurable, Bochner integrable map into the separable Banach space \(L^1\times L^1\). Indeed joint measurability and integrability give strong measurability there, and its norm is \(2\|g_s\|_1\). Approximate its integral by finite positive-weight sums of its actual values: truncate a set of small total norm and partition the remaining image into sets of small diameter, choosing one representative \(s\) from each nonnull cell; a finite simple approximation suffices by separability and integrability. This gives simultaneous \(L^1\) approximation of the two mixtures by the translates at the chosen actual centers, with identical weights and profiles on both sides. Condition (1), and any finite-list lift assumption of Theorem A, hold for the representatives. Apply the finite-step comparison and take the limit using (21). No convergence of unbounded entropy integrands is necessary: the call-function comparisons at every \(c\) are the conclusion, and their usual majorization consequences follow directly for the limiting densities. This proves Theorem A.

In particular \(X\) can have any source distribution, even discrete or singular, and the noise density can be any radial nonincreasing density, not only Gaussian or log-concave noise. This fully answers the stated radial-noise subclass of Aishwarya et al.'s Question 1 for \(d=1,2\), as well as all dimensions for the stated liftable contractions. The finite \(d+5\) and intermediate-configuration classes do not by themselves give arbitrary-profile mixtures in dimensions \(d\ge3\): replacing each profile by many concentric levels changes the number of labels and may violate the prescribed intermediate norms. Accordingly the stronger finite-family part of Theorem B is stated just for finite weighted ball indicators.

## 6. Conditional all-dimensional Laplace and entropy inequalities

For this section only, assume that both volume inequalities for arbitrary finite individually fixed radii are true in every dimension, in the precise form of the stated Theorem A of Hexagon 2612.04790v1. Denote the union inequality by (KP-U), and the intersection inequality by (KP-I). Their statements are all we use.

### 6.1 Poissonized layer-cake union

For a finite \(L>0\), consider a Poisson point process on \(S\times(0,L)\) with intensity \(t\,d\mu(s)\,dv\). Since \(\mu\) is finite, its total number of points is finite almost surely. For each sampled pair \((s,v)\), assign the ball whose profile superlevel is
\[
              \{x:g_s(x)>v\}.
\]
A radial nonincreasing profile has ball superlevel sets, up to a spherical boundary of measure zero; the radius can be chosen measurably, e.g. as the supremum of positive rational radii where the radial profile exceeds \(v\). Integrability gives finite radii for every positive level, except on an ignored null set of \(s\); empty levels and radius-zero sets have zero volume. Place these same randomly chosen balls about centers \(p(s)\) and \(q(s)\). Conditional on each finite sampled list, (1) makes the latter centers a contraction of the former and (KP-U) gives the union-volume comparison, sample by sample.

At a fixed spatial point \(x\), the Poisson intensity of marks whose source ball contains \(x\) is
\[
 t\int_S\int_0^L\mathbf1_{\{g_s(x-p(s))>v\}}\,dv\,d\mu(s)
        =t \int_S\min(g_s(x-p(s)),L)\,d\mu(s)=t f_{P,L}(x).
\]
The probability that \(x\) is covered is \(1-e^{-t f_{P,L}(x)}\); the same holds for \(Q\). The substitution of a ball for its superlevel differs only on null spheres and so is harmless for the integrated formulas by Fubini. Taking expectations of the union comparison and using Tonelli yields
\[
                  \int(1-e^{-t f_{Q,L}})\le
                  \int(1-e^{-t f_{P,L}}).
\]
All these integrals are finite, bounded by \(tM\). Monotone convergence as \(L\to\infty\) proves (7). In the finite case one can equivalently use independent random radii \(R_i\) with survival probabilities \(1-\exp[-t\,g_i(s)]\) (including weights in \(g_i\)), but the Poisson version treats arbitrary source laws and kernels directly without entropy-continuity issues.

### 6.2 Fractional orders and Shannon

Write \(U_f(t)=\int(1-e^{-tf})\). For \(0<\alpha<1\) the elementary Bernstein integral is
\[
 x^\alpha=\frac{\alpha}{\Gamma(1-\alpha)}
                  \int_0^\infty (1-e^{-t x})t^{-1-\alpha}\,dt,\qquad x\ge0 .
\tag{22}
\]
For \(1<\alpha<2\), the related identity is
\[
 x^\alpha=\frac{\alpha(\alpha-1)}{\Gamma(2-\alpha)}
           \int_0^\infty(e^{-t x}-1+t x)t^{-1-\alpha}\,dt.
\tag{23}
\]
Both follow by substitution \(u=tx\) and integration by parts, once or twice; all kernels are nonnegative and their indicated integrals converge for each \(x\). Consequently Tonelli is applicable, also when \(\int f^\alpha=\infty\). Equation (7) gives \(\int f_Q^\alpha\le\int f_P^\alpha\) using (22). Because the two masses coincide, \(tM-U_f(t)\) is ordered oppositely, and (23) gives \(\int f_Q^\alpha\ge\int f_P^\alpha\). Both directions give the desired Rényi entropy order after the sign of \(1-\alpha\) is accounted for. At \(\alpha=0\), let \(t\to\infty\) in (7) by monotone convergence to compare the measures of the essential positive sets. At \(\alpha=2\), divide \(tM-U_f(t)\) by \(t^2\) and let \(t\downarrow0\). The pointwise integrand
\[
        \frac{e^{-tx}-1+t x}{t^2}
             =x^2\int_0^1(1-u)e^{-tux}\,du
\]
increases to \(x^2/2\), proving the endpoint. (The intersection proof below also yields it.)

For the Shannon order, use the identity for \(x\ge0\)
\[
 x\log x+C x=
     \int_0^1(e^{-tx}-1+tx)\frac{dt}{t^2}
                 +\int_1^\infty(e^{-tx}-1)\frac{dt}{t^2},
\tag{24}
\]
with a finite universal constant \(C\). It follows for \(x>0\) by differentiating twice (the resulting second derivative is \(1/x\)), and comparing the limit at zero, or by a scalar substitution; the exact linear constant is immaterial. The first term on the right is nonnegative and the second nonpositive. For small \(x\le1\), the first is at most \(x^2/2\), while the absolute second is bounded by \(x(1+|\log x|)\) by splitting the integral at \(t=1/x\). For \(x\ge1\), the absolute second is at most 1 and the first is bounded by a constant times \(x+x\log x\), by (24) (or splitting at \(1/x\)). Thus absolute finite entropy and finite mass imply that the two integrals of the terms of (24) are separately finite. More generally the Shannon integral is defined in the extended sense exactly when the two terms do not give an indeterminate infinity difference: the preceding bounds and (24) identify the two tails giving its divergences.

By (7) the integrated first term in (24) is nondecreasing from \(P\) to \(Q\), and the absolute value of the integrated second term is nonincreasing. Tonelli on each signed term yields \(\int f_Q\log f_Q\ge\int f_P\log f_P\) when defined, with the same mass cancelling \(CM\). This is the Shannon entropy comparison, including the finite-entropy case requested in the source.

### 6.3 Integer orders and the supremum

For \(m\ge2\) integer, expand the product of \(m\) copies of (2) and apply the layer-cake formula at each variable. For every \(x\), Tonelli gives
\[
 f_P(x)^m=
 \int_{S^m}\int_{(0,\infty)^m}
       \prod_{j=1}^m
            \mathbf1_{\{g_{s_j}(x-p(s_j))>v_j\}}\,
                      d\mathbf v\,d\mu^m.
\tag{25}
\]
The integral over \(x\) of the product is an intersection volume of \(m\) individually fixed level-set balls. For each list of sampled centers and levels, (KP-I) increases that volume from \(P\) to \(Q\), since (1) holds. Integrating gives (8), with no integrability assumption on the powers beyond their being nonnegative. This extends the prior multinomial method of Aishwarya et al. Proposition 1.1 from uniform-ball noise to arbitrary radial nonincreasing profiles, including heterogeneous kernels and general source laws. It also proves the \(m\)-th order comparison if (KP-I) is known only up to \(m\) balls, without any condition on the number of centers in the source law. For \(\alpha=\infty\), normalized equal-mass \(L^1\) densities obey \(\lim_{m\to\infty}\|f\|_m=\|f\|_\infty\) in the extended sense. Thus (8) for all integers gives the direction of the min-entropy comparison. This completes the conditional theorem. No inference about noninteger \(\alpha>2\) follows from interpolation between integer comparisons.

## 7. Exact obstruction to a proof from the subset comparisons alone

We give a finite-dimensional cone argument establishing Theorem D. It is independent of the geometry and clarifies exactly why the preceding fractional argument does not automatically extend.

For an abstract measured set system of \(N\) labels, decompose its ambient finite measure space into membership pattern regions of masses \(m_J\ge0\) for \(J\subseteq[N]\). We consider exchangeable patterns: \(m_J=m_j/\binom Nj\) whenever \(|J|=j\). Write \(\delta_j=m_j(Q)-m_j(P)\). Equal total ambient measure and equal individual set measures are precisely
\(\sum_j\delta_j=\sum_j j\delta_j=0\).
For a fixed subset of \(s\) labels, the difference of its intersection volumes is
\(\sum_j\delta_j\binom js/\binom Ns\).
The difference of its union volumes is
\(-\sum_j\delta_j\binom{N-j}s/\binom Ns\), because the complementary event is that none of those labels occur. Thus all subset comparisons, with these equalities, say exactly
\[
  \sum_j\delta_j\binom js\ge0,\qquad
  \sum_j\delta_j\binom{N-j}s\ge0,\qquad 2\le s\le N.
\tag{26}
\]
Every real vector \(\delta\) satisfying these constraints is realizable as the difference of two exchangeable pattern-mass tables: take sufficiently large nonnegative baseline masses \(m_j(P)\) so that \(m_j(P)+\delta_j\ge0\), then realize each membership region by a disjoint atom or interval of the indicated mass. In particular no further hidden positivity condition on \(\delta\) is needed.

For a test sequence \(\phi(j)\), \(0\le j\le N\), the inequalities (26) imply \(\sum_j\delta_j\phi(j)\ge0\) for all such \(\delta\) if and only if \(\phi\) belongs to the closed cone spanned by the indicated binomial sequences plus arbitrary affine sequences. This is the elementary dual-cone/Farkas lemma in a finite-dimensional real vector space. Take forward second differences, \(b(j)=\Delta^2\phi(j)\), \(0\le j\le n=N-2\). The affine kernel is eliminated, and the binomial identities
\[
 \Delta^2\binom js=\binom j{s-2},\qquad
 \Delta^2\binom{N-j}s=\binom{n-j}{s-2}
\]
show that the exact necessary and sufficient criterion is
\[
 b(j)=\sum_{m=0}^{n}a_m\binom jm+\sum_{m=0}^{n}c_m\binom{n-j}m,
                    \qquad a_m,c_m\ge0 .
\tag{27}
\]
The finite cone is closed. This criterion is sharp for arbitrary abstract exchangeable membership patterns, and hence failure of (27) produces genuine abstract set systems as above.

Take \(\phi(j)=j^\alpha\), with \(\alpha>2\) noninteger, and write \(\gamma=\alpha-2>0\) and \(k=\lfloor\gamma\rfloor+2\). For \(j>0\), repeated use of the fundamental theorem of calculus gives
\[
 \Delta^k b(j)=\Delta^{k+2}j^\alpha
      =\int_{[0,1]^{k+2}}\alpha(\alpha-1)\cdots(\alpha-k-1)
                         (j+u_1+\cdots+u_{k+2})^{\gamma-k}\,d\mathbf u<0 .
\tag{28}
\]
The sign is negative because precisely the last of these factors is negative. For \(j\) comparable to \(n\), the negative magnitude is bounded below by \(c_\alpha n^{\gamma-k}\) with \(c_\alpha>0\). If \(k\) is even, (27) is impossible as all its \(k\)-th forward differences are nonnegative. If \(k\) is odd, the increasing-binomial terms still have nonnegative differences, and the decreasing-binomial terms have
\[
      -\Delta^k\binom{n-j}m=\binom{n-j-k}{m-k}
\]
when \(m\ge k\) (zero otherwise). Take \(j=\lfloor n/2\rfloor\) and sufficiently large \(n\) so \(j+k\le n\). For \(m\ge k\),
\[
 \frac{\binom{n-j-k}{m-k}}{\binom nm}
   =\frac{(m)_k}{(n)_k}
           \frac{\binom{n-j-k}{m-k}}{\binom{n-k}{m-k}}
   \le \frac{m^k}{(n-k+1)^k}(2/3)^{m-k}
   \le C_k n^{-k}.
\tag{29}
\]
Here \((m)_k=m(m-1)\cdots(m-k+1)\); the binomial ratio is a product of factors at most \(1-j/(n-k)\le2/3\) for \(n\) large (and is zero if its numerator vanishes). The final supremum in \(m\) is finite because of exponential decay. If (27) held, its nonnegative coefficients and \(b(0)\ge\sum_m c_m\binom nm\) would imply
\[
                         -\Delta^k b(j)\le C_k b(0)n^{-k}.
\tag{30}
\]
But \(b(0)=2^\alpha-2\) is independent of \(n\), and (28) contradicts (30) for \(n\to\infty\) because \(\gamma>0\). Thus (27) fails for large enough finite \(N\). The cone separation furnishes \(\delta\) satisfying every subset comparison (26) but with \(\sum_j\delta_j j^\alpha<0\). This proves Theorem D.

For a particularly small explicit example when \(2<\alpha<3\), take \(N=4\) and \(\delta=(1,-4,6,-4,1)\). Its zeroth and first moments vanish; all lower binomial comparisons in (26) vanish for \(s<4\), and both \(s=4\) comparisons equal 1. The power comparison is the fourth forward difference of \(j^\alpha\) at zero and is strictly negative, from the fourth-derivative sign or (28) followed by continuity and integration (the singularity at zero is integrable over the four-dimensional unit cube). A large baseline realizes the corresponding exchangeable masses. This explicit obstruction, and the general argument above, involve no claim that such set systems can be realized as contracted balls, nor that the full geometric Kneser–Poulsen theorem cannot imply the remaining entropy inequalities by another mechanism.

## 8. Summary of scope

The central unconditional result is full majorization of radial-noise mixtures under every one- and two-dimensional contraction, and under the broadly described contracting-lift motions in every dimension. The positive mixed-difference wall identity also gives a general finite supermodular coverage comparison, with the recent Arman analytic lemmas providing the \(d+5\) and common-boundary extensions. The separate conditional result for completely arbitrary contractions uses only the stated full volume inequality and gives the whole fractional interval \([0,2]\), every integer order and the endpoint \(\infty\), beyond the prior integer uniform-ball implication. The remaining noninteger orders above 2 for arbitrary contractions in high dimension are not settled here; Section 7 explains a rigorous obstruction to a direct deduction from fixed-family subset volume comparisons, without making a geometric counterexample claim.
