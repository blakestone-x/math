# Every smooth strongly convex three-dimensional norm is additively approximable by a uniform graph

Blake Stone — January 1, 2027

## Abstract

We extend the curved-kink discrepancy construction for Euclidean three-space to every symmetric norm on a real three-dimensional vector space whose dual unit ball has a \(C^6\) boundary of strictly positive curvature. A bounded-degree weighted graph with edge lengths bounded above and away from zero has finite Gromov–Hausdorff distance from the given normed space. The new ingredient is a positive mixture of lattice-slope polyhedral profiles matching an arbitrary local dual-boundary jet, including its nonsymmetric cubic and quintic terms. Asymmetric ridge-offset intervals cancel the otherwise unwanted linear term. A controlled negative sixth-degree jet and compact signed triangular-kernel correction produce the exact local dual graph while maintaining the global calibration inequality. This answers a larger class in Burago–Ivanov's Finsler question, but asserts nothing about nontranslation-invariant Finsler manifolds or nonsmooth norms.

## 1. Statement and antecedent

For a norm \(N\) on a real vector space \(X\) of dimension three, write
\[
 K=\{p\in X^*:p(x)\le N(x)\ \forall x\in X\}
\]
for its dual unit ball, a centrally symmetric compact convex body with nonempty interior. Assume its boundary is \(C^6\) and has positive definite second fundamental form with respect to an outward normal (equivalently all principal curvatures are strictly positive, under the convex sign convention).

**Theorem.** Under these assumptions there exist a connected undirected metric graph \(\Gamma\) with uniformly bounded degree and positive edge lengths uniformly bounded above and away from zero, a map \(\iota:V(\Gamma)\to X\) with coarsely dense image, and a finite constant \(C\) such that
\[
 |d_\Gamma(v,w)-N(\iota(v)-\iota(w))|\le C
 \quad\text{for every }v,w\in V(\Gamma).
 \tag{1}
\]
In particular \((X,N)\) is approximable by a uniform graph in the exact sense of Burago–Ivanov.

We build on the separate Euclidean three-space construction [2]. We use its curved triangular-kernel parameterization, bounded discrepancy and graph gluing apparatus, reviewing precisely the applicable lemmas below. The genuinely new step is the local positive mixture with arbitrary dual jets, rational directions, global upper calibration, and enough regularity for the discrepancy lemma. The original problem of Burago–Ivanov [1, Introduction, Problem immediately after Lemma 1.1] asks for a characterization of complete Riemannian or Finsler manifolds approximable by uniform graphs. The present theorem covers a class of reversible translation-invariant Finsler metrics; the general question remains open.

## 2. Coordinates adapted to one direction

Choose any \(u\in X\) with \(N(u)=1\). The unique maximizing dual point \(p_0\in K\) of \(p\mapsto p(u)\) has value 1. Uniqueness follows from the strict convexity implied by positive boundary curvature: if two distinct maximizers existed, the intervening boundary segment would contradict positive curvature at its interior points. Take any basis \(e_1,e_2\) of \(\ker p_0\), and use coordinates \(x_1e_1+x_2e_2+ju\) on \(X\). The corresponding dual coordinates are \((\xi_1,\xi_2,h)\), with pairing \(\xi\cdot x+hj\); the dual point \(p_0\) is \((0,0,1)\). We use the same notation \(K\) for the coordinate image of the dual body.

Write \(S\) for the orthogonal-coordinate projection of \(K\) to \(\xi\)-space, a compact convex subset of \(\mathbb R^2\) containing the origin in its interior. Define its upper boundary function
\[
 H(\xi)=\max\{h:(\xi,h)\in K\},\qquad E(\xi)=1-H(\xi),\quad \xi\in S .
 \tag{2}
\]
The function \(H\) is concave and upper semicontinuous by compactness and convexity. Thus \(E\) is convex and lower semicontinuous. Moreover \(E\ge0\), with equality only at \(\xi=0\) by uniqueness of \(p_0\).

Near \(p_0=(0,0,1)\) the tangent plane to the upper boundary is horizontal, since \(p_0\) maximizes the height coordinate. The implicit function theorem expresses the \(C^6\) boundary there as the graph of a \(C^6\) function, which coincides with \(H\) near zero. Indeed any upper boundary point with \(\xi\to0\) has height at least the height of this local graph tending to one, hence by compactness must converge to \(p_0\). The curvature assumption gives \(D^2E(0)>0\) in the chosen linear coordinates. We have
\[
 E(0)=0,\qquad \nabla E(0)=0,\qquad D^2E(0)>0.
 \tag{3}
\]

Fix a rectangle \(D=[-L,L]^2\), with \(L>0\) sufficiently large that \(S\subset\operatorname{int}D\). The chart target is a probability mixture of bounded finite polyhedral profiles
\[
 F_j(\xi)=\max_{v\in V_j}(v\cdot\xi-\beta_{j,v}),\quad
 h_j(\xi)=c-F_j(\xi),\qquad V_j\subset a\mathbb Z^2
 \tag{4}
\]
for some fixed lattice spacing \(a>0\). We need a mean \(h=\mathbb E h_j\) and a sequence indexed by all integers satisfying
\[
 h\ge H\text{ on }S,\qquad h=H\text{ near }0,\qquad
 \sup_{\xi\in D,\ m<n}\left|\sum_{j=m}^{n-1}(h_j(\xi)-h(\xi))\right|<\infty .
 \tag{5}
\]
All component step sets are selected from a fixed finite list, with costs bounded above and away from zero.

## 3. A finite rational ridge set for arbitrary positive quadratic jets

Denote by \(\mathcal P_k\) the space of real homogeneous polynomials of degree \(k\) in two coordinates. Choose a finite set \(\mathcal L\subset\mathbb Z^2\setminus\{0\}\) of directions with the following two properties.

First, for every \(k=2,\ldots,6\), the powers \((\ell\cdot\xi)^k\), \(\ell\in\mathcal L\), span \(\mathcal P_k\). For this alone it suffices to include the seven directions \((1,j)\), \(j=0,\ldots,6\). For each \(k\), selecting \(k+1\) distinct \(j\) gives an invertible Vandermonde matrix of coefficients after dividing by the nonzero binomial factors.

Second, the quadratic Taylor polynomial \(E_2(\xi)=\frac12\xi^{\mathsf T}D^2E(0)\xi\) has positive coefficients in the squared ridge directions:
\[
 E_2(\xi)=\sum_{\ell\in\mathcal L} b_\ell(\ell\cdot\xi)^2,\quad b_\ell>0 ,
 \tag{6}
\]
and these coefficients can be chosen continuously positive for all sufficiently small perturbations of \(E_2\).

Here is a proof that both properties can be obtained simultaneously with integer directions. In the three-dimensional vector space of symmetric \(2\)-by-\(2\) matrices, the identity matrix is a strictly positive linear combination of the three rank-one matrices of unit vectors at angles \(0,\pi/3,2\pi/3\); their sum is \(3I/2\), and they are linearly independent. Applying the invertible congruence map \(A\mapsto M^{1/2}A M^{1/2}\) for the positive matrix \(M\) of \(E_2\), the same statement holds for \(M\) and three real directions. Approximate these three directions by rational directions (then multiply each by its own positive integer denominator). Linear independence and strict positivity of the inverse matrix coefficients are open conditions, so the resulting three rank-one matrices still express \(M\) with strictly positive coefficients. Include them together with the seven spanning directions, merging duplicates up to sign if necessary. Subtract a sufficiently small positive multiple of every additional squared direction from \(E_2\); the remainder is still in the positive cone of the three distinguished directions. Keep these additional coefficients fixed and use the inverse of the three-rank-one basis for the remainder. This gives (6) and continuous strict positivity on an open neighborhood of \(E_2\).

The set \(\mathcal L\) is henceforth fixed. All coefficient choices for higher jets may be made by fixed linear right inverses of their spanning maps.

## 4. Positive baseline under the entire dual cap

### 4.1. A reserved curved triangular component

Let \(P(x,y)=\max(0,x,y)\). In the notation of [2, §§3.1,4.1], use its fixed rotated square \(\mathcal R\), sufficiently small fixed \(\gamma>0\), and smooth diffeomorphism
\[
 T_0(x,y)=(x+\gamma y^2,\ y-\gamma x^2).
 \tag{7}
\]
Let \(\psi\) denote the pushforward probability density of uniform measure on the square through \(T_0\), on its bounded image. It is strictly positive and smooth on a fixed interior neighborhood of zero. The symmetrized triangular average is
\[
 T(\xi)=\frac18\sum_{O}\int aP(O\xi-\beta)\psi(\beta)\,d\beta,
 \tag{8}
\]
where \(O\) runs over the eight signed permutation matrices. By [2, §3.1], \(T\) is smooth near zero (the Laplacian ray integrals cross single smooth sides transversely), even under coordinate sign changes, and convex. In particular its linear jet is zero. Let \(T_k\) be the homogeneous degree \(k\) Taylor term at zero for \(k=2,\ldots,5\). Some \(T_k\) vanish, which is harmless.

Fix \(a>0\) small enough that every individual triangular profile and every ridge profile \(a|\ell\cdot\xi-z|\) with \(|z|\le1,\ell\in\mathcal L\) is at most \(1/8\) on \(D\). Also require all slopes paired with \(D\) and all offsets in the max convention to have absolute value at most \(1/8\). This is possible because both the offset region in (8) and the list of ridge directions are fixed bounded sets. All slopes will be in \(a\mathbb Z^2\). The unused mass in the probability mixture is assigned to the zero profile.

### 4.2. Match degrees two through five, and force one-sided contact

Write \(E_k\) for the homogeneous degree \(k\) Taylor term of \(E\) at zero. A common small positive weight \(\varepsilon\) is assigned to (8). For every sufficiently small \(\varepsilon\ge0\), choose ridge polynomials
\[
 P_{\ell,\varepsilon}(s)=\sum_{k=2}^6 b_{\ell,k}(\varepsilon)s^k
 \tag{9}
\]
so that their ridge sum is
\[
 \sum_{\ell\in\mathcal L}P_{\ell,\varepsilon}(\ell\cdot\xi)
  =\sum_{k=2}^5(E_k(\xi)-\varepsilon T_k(\xi))-M_6|\xi|^6.
 \tag{10}
\]
Use the continuous positive quadratic coefficients from (6), with perturbed target \(E_2-\varepsilon T_2\), and the fixed spanning right inverses for the remaining degrees. For small \(\varepsilon\) the coefficients are bounded and each \(b_{\ell,2}(\varepsilon)\) is bounded below by a positive constant.

Choose \(M_6>0\) large enough to dominate the Taylor remainders at zero through degree five. More precisely take a fixed closed disk about zero contained in \(S\) where \(E\) is \(C^6\) and \(T\) smooth. There exist constants \(C_E,C_T\) such that
\[
 \left|E(\xi)-\sum_{k=2}^5 E_k(\xi)\right|\le C_E|\xi|^6,\qquad
 \left|T(\xi)-T(0)-\sum_{k=2}^5 T_k(\xi)\right|\le C_T|\xi|^6
\]
on that disk. Choose \(M_6>C_E+C_T+1\), and restrict \(\varepsilon\le1\). Then
\[
 \varepsilon(T(\xi)-T(0))+
       \sum_\ell P_{\ell,\varepsilon}(\ell\cdot\xi)
 \le E(\xi)-|\xi|^6.
 \tag{11}
\]
This is why the negative sixth-degree term is needed: no sign condition is imposed on the arbitrary norm's sixth-order jet.

The uniform positivity of the quadratic coefficients and boundedness of all other coefficients imply there is \(b>0\) such that \(P_{\ell,\varepsilon}''(s)>0\) for all \(|s|\le b\), for every direction and all sufficiently small \(\varepsilon\). Fix a disk radius \(\delta>0\) sufficiently small that (11) holds for \(|\xi|\le\delta\) and \(|\ell\cdot\xi|\le b\) there for every \(\ell\). These choices of \(b,\delta\) can be made simultaneously for all \(\varepsilon\) in a fixed small interval \([0,\varepsilon_0]\); this avoids any circular dependence when choosing the mixture weight next.

Because \(E\) is lower semicontinuous on the compact \(S\), positive except at zero, its minimum \(m_\delta\) on \(S\cap\{|\xi|\ge\delta\}\) is strictly positive (if that set is empty there is no outside condition). The triangular average is bounded by \(1/8\) on \(D\), so choose a fixed \(0<\varepsilon<\min(\varepsilon_0,1/2)\) sufficiently small that \(\varepsilon/8<m_\delta/4\) when relevant. We now fix the ridge polynomials at this value.

### 4.3. Asymmetric ridge offset intervals remove the linear drift

Fix one of the polynomials \(P_\ell=P_{\ell,\varepsilon}\), which has \(P_\ell(0)=P_\ell'(0)=0\) and positive second derivative on \([-b,b]\). For a sufficiently small \(q>0\), choose \(B_{\ell,+}, B_{\ell,-}>0\) via
\[
 P_\ell'(B_{\ell,+})=q,\qquad P_\ell'(-B_{\ell,-})=-q .
 \tag{12}
\]
These endpoints exist uniquely and tend to zero by strict monotonicity of \(P_\ell'\); take them below \(\min(b,1)\). The finite positive measure
\[
 d\nu_\ell(z)=\frac{P_\ell''(z)}{2a}
          \mathbf 1_{[-B_{\ell,-},B_{\ell,+}]}(z)\,dz
 \tag{13}
\]
has mass \(q/a\). Define \(R_\ell(s)=\int a|s-z|\,d\nu_\ell(z)\). On the interior of the offset interval, \(R_\ell''(s)=P_\ell''(s)\). At zero its derivative is
\[
 R_\ell'(0)=\frac12\{P_\ell'(0)-P_\ell'(-B_{\ell,-})
                     -P_\ell'(B_{\ell,+})+P_\ell'(0)\}=0 .
\]
Thus \(R_\ell(s)-R_\ell(0)=P_\ell(s)\) on the offset interval, and outside it this difference is the corresponding endpoint affine tangent extension. On the whole \([-b,b]\) that extension is at most \(P_\ell(s)\) by convexity. The individual offset intervals need not be centered: using symmetric endpoints would generally fail to cancel the linear term in the presence of cubic and quintic ridge jets.

Take \(q\) sufficiently small that all intervals lie as above, that their total mass \(|\mathcal L| q/a<1-\varepsilon\), and also that \((|\mathcal L|q/a)/8<m_\delta/4\) if the outside constraint is relevant. The baseline average of a probability mixture is
\[
 F_0(\xi)=\varepsilon T(\xi)+\sum_{\ell}R_\ell(\ell\cdot\xi).
 \tag{14}
\]
Its mixture consists of the eight triangular types of total weight \(\varepsilon\), the \(|\mathcal L|\) ridge types with their respective finite positive masses, and the zero-profile type of remaining mass. Each component is nonnegative and at most \(1/8\) on \(D\).

For \(|\xi|\le\delta\), (11) and the ridge tangent bound show
\[
 F_0(\xi)-F_0(0)\le E(\xi)-|\xi|^6 .
 \tag{15}
\]
For \(\xi\in S\), \(|\xi|\ge\delta\), the uniform component bounds and our choices of the two positive masses give \(F_0(\xi)-F_0(0)\le F_0(\xi)<m_\delta/2\le E(\xi)\). Therefore the baseline is under the desired cap on ALL \(S\). In a sufficiently small open ball about zero, each \(\ell\cdot\xi\) lies in its own offset interval. There, the Taylor jets of \(F_0-F_0(0)\) and \(E\) agree through order five by (10) and the exact ridge-polynomial identity. This includes the linear, cubic and quintic terms without any symmetry assumption on \(E\).

## 5. Exact compact correction and bounded discrepancy

Let \(\chi\) be a smooth compactly supported function on \(\mathbb R^2\), zero off the unit disk, one on the half disk, with \(0\le\chi\le1\). For small \(r_0>0\), supported wholly where the exact local ridge identity holds, set
\[
 \Delta(\xi)=\chi(\xi/r_0)\big(E(\xi)-F_0(\xi)+F_0(0)\big)
 \tag{16}
\]
on that disk and zero elsewhere. This is \(C^6_c\). The preceding one-sided calibration gives \(0\le\Delta\le E-F_0+F_0(0)\) on its support; its value at zero is zero. The jet match gives, by Taylor's theorem and the product rule,
\[
 \|\nabla^j\Delta\|_\infty=O(r_0^{6-j}),\quad 0\le j\le5.
 \tag{17}
\]

As proved by distributional differentiation in [2, §3.1],
\[
 \mathcal D P=-\delta_0,\qquad
 \mathcal D=\partial_{\xi_1}\partial_{\xi_2}
                       (\partial_{\xi_1}+\partial_{\xi_2}) .
\]
Thus \(w=-\mathcal D\Delta/a\) is a compactly supported \(C^3\) signed density, of integral zero, with \(\|w\|_{C^2}=O(r_0)\). Convolution of the distribution identity with \(\Delta\) gives
\[
 \int aP(\xi-\beta)w(\beta)\,d\beta=\Delta(\xi).
 \tag{18}
\]
The formula established for smooth compactly supported corrections also holds for \(C^6_c\): convolution with usual smooth compactly supported approximate identities gives convergence in \(C^3\) with supports in a common compact set, hence passes both sides by local boundedness of \(P\). Choose \(r_0\) small so the correction is inside the interior positive-density neighborhood in (8) and \((\varepsilon/8)\psi+w\ge0\). Change the identity-matrix component of the triangular mixture to this density, leaving all other components unchanged. It retains mass \(\varepsilon/8\), and the resulting mean of the probability mixture is \(F=F_0+\Delta\).

Set \(c=1+F(0)\). From (15)–(18) we obtain
\[
 h=c-F\ge H\text{ on }S,\qquad h=H\text{ for }|\xi|<r_0/2 .
 \tag{19}
\]
The mean \(h\) is concave on all of \(\mathbb R^2\). Every individual component retains the same slope and offset bounds; \(1\le c\le9/8\), \(h_j\ge7/8\) on \(D\), and \(c+\beta_{j,v}\in[7/8,5/4]\).

We apply precisely the discrepancy construction of [2, §4], whose hypotheses we verify here, including finite differentiability and the nonsymmetric ridge offset intervals.

* The unmodified triangular component distribution is parameterized by the affine unit-square map to \(\mathcal R\), followed by \(T_0\). The modified distribution pulls back to a strictly positive \(C^3\) density on the square of the form \(1+\eta\), with \(\|\eta\|_{C^2}=O(r_0)\). It is normalized and the perturbation is supported in the interior. The successive marginal and conditional CDF inversions give a \(C^3\) triangular transport, tending to the identity in \(C^2\). Implicit differentiation uses only positive densities and the asserted derivatives. After composing with the affine square map and \(T_0\), its level preimages of \(\beta_1,\beta_2,\beta_1-\beta_2\) have uniformly nonzero signed curvature as in [2, §4.1], because the original strict tangent Hessian properties persist under \(C^2\) perturbation. Their arc counts and lengths are bounded by the same fixed monotone-graph and edge-stationarity arguments. This applies to all thresholds \(\zeta=O\xi\) with \(\xi\in D\), not just to the original smaller rectangle. Compose both types of offset maps with the coordinatewise tent folds to obtain continuous functions of a two-torus parameter.
* Only derivatives up to three inside each smooth branch are used by the Fourier proof [2, §4.2]: the interior Laplacian is BV, curved-interface jump amplitudes are BV, and straight fold amplitudes are BV. Finite \(C^3\) regularity therefore suffices. Uniformly over \(\xi\in D\), each triangular component has a common Fourier envelope
\[
 |\widehat G_\xi(k)|\le C|k|^{-2}\left(|k|^{-1/2}
         +(1+|k_1|)^{-1}+(1+|k_2|)^{-1}\right),\quad k\ne0 .
 \tag{20}
\]
Here the curved terms follow from the nonzero-curvature oscillatory estimate; the two straight-fold costs follow from one-dimensional BV on those folds. The finite constants depend on the chosen chart and its density, which is allowed.
* For each ridge, the conditional density is strictly positive smooth on the closed interval in (13), whether or not its endpoints are symmetric. Inverse-CDF parametrization followed by the one-dimensional tent fold gives the \(C/k^2\) Fourier envelope exactly as in [2, §4.2]; there are finitely many branch changes and the branch derivatives are uniformly bounded. No symmetry of this density enters the argument.

The right side of (20), and the ridge envelopes, satisfy \(\sum_{k\ne0} M_k(1+\log_+(1/M_k))<\infty\). For the two-torus this follows by dyadic shells, with sums \(O(R^{-1/2})\) and \(O((\log R)/R)\). Choosing a Haar-uniform frequency \(\alpha\), every \(k\cdot\alpha\bmod1\) is uniform. Borel–Cantelli for \(M_k/\operatorname{dist}(k\cdot\alpha,\mathbb Z)>1\) and summability of the truncated expectations \(O(M_k\log(1/M_k))\) imply the almost sure finiteness of the sum of small-divisor ratios. Uniform geometric-series summation of the absolutely convergent Fourier series along the orbit \(j\alpha\) proves bounded interval discrepancy for each component family. The finite type sequence interleaves occurrences with counts \(p_\tau(n-m)+O(1)\) on every integer interval; merging the clocks \(j/p_\tau\) on each half of the integers is one explicit construction. Use the consecutive sample orbit within the occurrence indices of each type. Each type error is bounded uniformly for every integer interval, and so is their sum because the profile functions are uniformly bounded. This gives exactly the third assertion of (5).

No profile shifts of arbitrary real slopes have been introduced: the extra ridge directions are fixed integer vectors, the triangular types use signed coordinate vectors and the zero type uses slope zero. One lattice suffices within this chart.

## 6. Metric chart: global lower bound and exact local cones

Let chart vertices be \((x,j)\in a\mathbb Z^2\times\mathbb Z\) mapped into \(X\) by the chosen basis. On each level connect horizontal neighbors of step \(a\) in either coordinate by an edge of length \(La\). Between levels \(j,j+1\) use the undirected edges
\[
 (x,j)\longleftrightarrow(x+v,j+1),\quad v\in V_j,\qquad
 \text{edge length }c+\beta_{j,v}.
 \tag{21}
\]
All costs satisfy fixed strictly positive bounds and vertex degrees are uniformly bounded. Every layer has at least one upward edge at each vertex, and horizontal edges connect each level, so the graph is connected.

For \(\xi\in D\) the function \(P_\xi(x,j)=\xi\cdot x+H_j(\xi)\), where \(H_0=0\) and \(H_{j+1}-H_j=h_j\) for all integers, is 1-Lipschitz on this chart. The horizontal edge assertion is \(|\xi_i|a\le La\). The vertical increment is \(\xi\cdot v+h_j(\xi)\le c+\beta_{j,v}\) by the minimum representation; it is at least \(7/8-1/8>0\), so it controls backward edges as well. For displacement \((w,N)\) between vertices ordered in increasing height \(N\ge0\), discrepancy and (19) give
\[
 d_{\rm chart}\ge \xi\cdot w+NH(\xi)-C_0\quad(\xi\in S).
\]
For \(N\ge0\), the maximum of this right side over \(S\) before subtracting \(C_0\) is exactly the target norm of \((w,N)\), by duality and (2); when \(N=0\), the top height does not matter. If the ordering is reversed, swap endpoints and use symmetry of the norm. This proves the global additive lower bound including arbitrary nonmonotone paths.

Now consider an open cone of displacements \((w,N)\) with \(N>0\) and \(|w|/N\) sufficiently small. By \(D^2 E(0)>0\), the inverse function theorem gives a point \(\xi_*\) in the ball of local equality in (19) with \(\nabla E(\xi_*)=w/N\), so
\[
 \nabla_\xi(\xi\cdot w+NH(\xi))_{\xi=\xi_*}=0 .
\]
Because \(H\) is concave on \(S\), this point realizes the dual maximum, hence the target norm. Since \(h=H\) near \(\xi_*\) and \(h\) is concave on all \(D\), it also realizes the global maximum of \(\xi\cdot w+Nh(\xi)\) on \(D\), with the same value.

Use the fractional upward-edge path problem of [2, §5.2], with the horizontal correction cost \(L\|r\|_1\):
\[
 \min\left\{\sum_{j=m}^{n-1}\sum_{v\in V_j}s_{j,v}(c+\beta_{j,v})
       +L\|r\|_1:\ s_{j,v}\ge0,\ \sum_v s_{j,v}=1,\
           \sum_{j,v}s_{j,v}v+r=w\right\}.
 \tag{22}
\]
It is feasible and has finite attained minimum. Its dual objective is \(\max_{\xi\in D}(\xi\cdot w+\sum_{j=m}^{n-1}h_j(\xi))\), since the positive and negative horizontal slacks impose \(|\xi_i|\le L\). The bounded discrepancy in (5) makes this dual value at most the target norm plus \(C_0\) in the chosen cone. In a basic optimum, the \(N+2\) equality constraints of the slack-linearized program allow at most \(N+2\) positive variables. Every one of the \(N\) layers has at least one; thus at most two layers have multiple positive vertical choices. Round those layers to one positive choice each, changing total cost and horizontal displacement by at most fixed constants. The remaining horizontal displacement is in \(a\mathbb Z^2\) and its cost increases the objective by at most another fixed constant. Traversing the selected vertical edges consecutively and then moving horizontally gives the exact additive upper bound in the cone. Reversing endpoints gives the opposite cone. The two cones contain \(\pm u\) as interior directions because \((w,N)=(0,N)\) lies inside the defining condition.

## 7. A finite cover of direction charts and final theorem

For every unit direction \(u\) of the target norm construct a chart as above. Its two open cones give an open neighborhood on the norm unit sphere containing \(\pm u\). By compactness select finitely many charts whose smaller cones cover the sphere; explicitly one may first shrink each open cone to a strictly smaller one still containing its axis and then take a finite subcover of the smaller cones. The closures of the selected smaller spherical cones are contained in the original cones, leaving a positive angular margin for this finite list. No rotational symmetry of the norm or of its dual body is assumed. The chart changes of basis are individually fixed invertible linear maps.

The mapped vertices in each chart form a separated coarsely dense lattice in the target norm, since all norms in finite dimension are equivalent. The finite list of lattices has a common covering radius \(R\) and common lower separation bound within each lattice. Let \(C_*\) be the maximum of the chart lower error constants. Join each pair of vertices in distinct charts with target norm separation at most \(R\) by a cross edge of length \(M\ge R+C_*+1\). Each vertex has only uniformly many such neighbors, so degrees and positive edge length bounds are preserved. The union is connected.

A path with \(l\) cross edges has at most \(l+1\) chart portions. The lower chart inequalities lose at most \(C_*\) per portion and each cross edge contributes at least its target norm separation plus \(C_*\). Applying the target norm triangle inequality to all portions gives the lower bound by endpoint target norm separation minus \(C_*\), independent of the number of switches. For the upper bound of a large-separation pair, choose a chart whose smaller cone contains its direction, transfer both endpoints within that chart's covering radius \(R\), and use the local cone upper bound. The transferred displacement differs by at most \(2R\) in target norm, so beyond a fixed separation it lies inside the chart's original cone, by the finite angular margin. The two cross edges and the displacement change add only a fixed cost. Bounded-separation pairs admit uniform cost by transferring to one fixed chart, traversing the bounded number of vertical steps and correcting the bounded horizontal displacement. This proves (1) and coarsely dense image.

Every point of an open graph edge is within a uniformly bounded distance of a vertex if the geometric realization of the graph is considered; hence either graph metric convention gives finite Gromov–Hausdorff distance.

## 8. Scope and references

The theorem includes nonquadratic smooth strongly convex reversible Minkowski norms, not merely ellipsoid norms or their linear transforms. It explicitly permits nonsymmetric local top-graph jets of a globally centrally symmetric dual body. We do not claim approximation for arbitrary nonsmooth norms, asymmetric Finsler distances (the graph metric is symmetric), nontranslation-invariant Finsler manifolds, or normed spaces of dimension four and higher. The established Fourier envelope is specifically two-dimensional in the layer parameter.

[1] Dmitri Burago and Sergei Ivanov, *Uniform approximation of metrics by graphs*, Proc. Amer. Math. Soc. 143 (2015), 1241–1256, DOI 10.1090/S0002-9939-2014-12299-4, arXiv:1210.2435v2, https://arxiv.org/html/1210.2435v2. Introduction's Problem explicitly includes Finsler manifolds. The layer mechanism, one-dimensional tent sampling, and original plane theorem are antecedents.

[2] Blake Stone, *A uniform graph at finite Gromov–Hausdorff distance from Euclidean three-space*, January 1, 2027, immutable parent https://github.com/blakestone-x/math/blob/ba9a0b67f8dd5fd707006b0a29520f1e0d56bde1/Geometry/BuragoIvanov-UniformGraphApproximation-EuclideanThreeSpace-CurvedKinkDiscrepancy-20270101/paper.md . Sections 3.1 and 4 establish the triangular max kernel and curved-kink discrepancy estimates; Sections 5–6 provide the calibrated layer graph, finite rounding and chart gluing. The present paper uses those results with the stated explicit checks and extends the analytic jet construction beyond the Euclidean radial cap.

[3] Dmitri Burago, Dong Chen, Jinpeng Lu and Hongda Qiu, *Some open problems of geometric origin*, Groups Geom. Dyn. **20** (2026), 1245–1270, DOI 10.4171/GGD/1020, Section 3, https://ems.press/content/serial-article-files/54803. Their question (1) repeats the exact Euclidean three-space uniform graph question; they also discuss fixed constants over bounded-geometry classes. We do not address uniform constants over arbitrary norm families here.
