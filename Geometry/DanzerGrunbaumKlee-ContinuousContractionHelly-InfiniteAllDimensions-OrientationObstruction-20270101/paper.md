# Continuous contractions have no finite Helly number in dimension at least two

## The Danzer–Grünbaum–Klee problem (1963), Klee–Wagon Problem 3.4, and a quadratic-size counterexample

**Abstract.** Danzer, Grünbaum and Klee asked in their 1963 survey whether the existence of a continuous distance-nonincreasing contraction between two finite labeled Euclidean configurations is determined by a bounded number of labels, depending only on dimension. Cayford's previously reported examples give a finite lower bound; Klee and Wagon repeated the problem in 1991. We prove that the Helly number is infinite in every dimension \(d\ge2\), with counterexamples on \(O_d(k^2)\) labels for any proposed local test size \(k\). The endpoint configuration may be an arbitrarily small reflected similarity of the initial configuration, and all distinct-pair endpoint distances strictly decrease. Every \(k\)-point subset admits a contraction by a carefully chosen flattening through an injective hyperplane projection. On the other hand, a sufficiently fine triangulated boundary of a cube, together with its center, cannot move to its reflected similarity: the degree of its moving boundary around its moving center would have to change sign. An additional two-cluster construction shows that no finite Helly number exists even if a single global reflection of either endpoint is allowed. In dimension one the Helly number is exactly two, as already observed in the original source.

## 1. Precise formulation and result

For ordered finite Euclidean configurations \(P=(p_i)_{i\in I}\), \(Q=(q_i)_{i\in I}\) in \(\mathbb R^d\), a continuous contraction from \(P\) to \(Q\) means a finite family of continuous functions \(x_i:[0,1]\to\mathbb R^d\) satisfying
\[
 x_i(0)=p_i,\quad x_i(1)=q_i,\qquad
 |x_i(t)-x_j(t)|\ \text{is nonincreasing in }t
 \tag{1}
\]
for every \(i,j\in I\). The starting and ending labeled positions are prescribed; there is no implicit quotient by all congruences. The Helly number \(m_d\) is the smallest integer \(k\) such that a contraction exists whenever every restriction of the two configurations to at most \(k\) labels admits a contraction. If no finite integer works, \(m_d=\infty\).

This is the problem posed in L. Danzer, B. Grünbaum and V. Klee, *Helly's theorem and its relatives*, in *Convexity*, Proc. Sympos. Pure Math. VII, AMS (1963), pp. 101–180, §8, printed pp. 154–155, directly accessible at https://academicweb.nd.edu/~andyp/teaching/2013SpringMath366/DanzerGruenbaumKlee.pdf . The source uses reversed time, with \(\varphi_i(1)=x_i,\varphi_i(0)=y_i\), and monotonicity in the reverse direction, so it is precisely (1). The same source gives \(m_1=2\) and attributes the bound \(m_d\ge2d+1\) for \(d\ge2\) to A. H. Cayford. V. Klee and S. Wagon, *Old and New Unsolved Problems in Plane Geometry and Number Theory*, Dolciani Mathematical Expositions 11, MAA (1991), Chapter 3, pp. 86–88, explicitly distinguish merely contracted endpoints from continuous nonincreasing shrinking and repeat the Helly question as Problem 3.4, with Exercise 8 giving Cayford's bound. Their book is available at https://djvu.online/file/oV2vSMK3bRPf8 . The present work concerns the continuous-shrinking problem, not the separate Kneser–Poulsen volume question.

**Theorem 1.** For every integer dimension \(d\ge2\) and integer \(k\ge2\), there are distinct labeled points \(P=(p_i)\), \(Q=(q_i)\) in \(\mathbb R^d\), with
\[
 Q=\lambda SP,\qquad 0<\lambda<1,\quad
 S\in O(d),\quad \det S=-1,
 \tag{2}
\]
such that:

1. every restriction to at most \(k\) labels admits a continuous contraction;
2. the entire configurations do not admit a continuous contraction;
3. the number of labels can be taken at most \(C_d k^2\), where \(C_d\) depends only on \(d\).

In fact \(S\) may be any prescribed orthogonal orientation-reversing map. The endpoint scaling \(\lambda\) can be made arbitrarily small, with a corresponding increase in the number of labels; the quadratic-size bound uses a particular choice of \(\lambda\) depending on \(d,k\).

Consequently
\[
 \boxed{m_1=2,\qquad m_d=\infty\quad(d\ge2).}
 \tag{3}
\]

**Theorem 2.** The conclusion \(m_d=\infty\) for \(d\ge2\) also holds in the weakened variant in which one is allowed to replace either endpoint configuration by an arbitrary Euclidean congruent copy before contracting. Counterexamples again use \(O_d(k^2)\) distinct labels, and all distinct-pair distances at the prescribed endpoints strictly decrease.

The second theorem is not needed to resolve the exact labeled-position problem, but rules out a possible orientation-convention ambiguity.

## 2. A uniform finite-set flattening lemma

Write \(S^{d-1}\) for the Euclidean unit sphere and let \(\sigma\) denote its rotationally invariant probability measure. For \(d\ge2\) there is a constant \(A_d\ge1\) such that for every unit vector \(e\) and \(0<c\le1/2\),
\[
 \sigma\{n\in S^{d-1}:|\operatorname{proj}_{n^\perp}e|<c\}
 \le A_d c^{d-1}.
 \tag{4}
\]
Indeed the event is the union of the two caps about \(e,-e\) of geodesic radius \(\arcsin c\le2c\). The total probability of these caps is
\[
 \frac{2\,|S^{d-2}|}{|S^{d-1}|}
 \int_0^{\arcsin c}\sin^{d-2}\theta\,d\theta
 \le
 \frac{2^{d}|S^{d-2}|}{(d-1)|S^{d-1}|}c^{d-1}.
\]
The formula also applies when \(d=2\), with \(|S^0|=2\). Taking \(A_d\) at least the indicated constant and one proves (4).

Let
\[
 M=\binom{k}{2},\qquad
 c=\frac12(2 A_d M)^{-1/(d-1)}.
 \tag{5}
\]
Then \(0<c<1/2\) and \(M A_d c^{d-1}\le1/2\). For any set \(F\subset\mathbb R^d\) of at most \(k\) distinct points, apply (4) to every normalized nonzero pair difference. Their bad caps have total probability at most \(1/2<1\). There is therefore a unit vector \(n\) satisfying
\[
 |v_\perp|\ge c\,|v|,\qquad
 v_\perp=v-(n\cdot v)n,\quad v_n=(n\cdot v)n,
 \tag{6}
\]
for every pair difference \(v=p_i-p_j\) in \(F\). This choice can depend on \(F\). If there is no pair, any normal works.

**Lemma 3 (finite-set reflection contraction).** If a unit \(n\) satisfies (6), then for every \(0<\lambda\le c\) the configuration \(F\) continuously contracts to \(\lambda R_nF\), where \(R_n(v)=v_\perp-v_n\) is reflection in \(n^\perp\). It continuously contracts to \(\lambda SF\) for every \(S\in O(d)\) of determinant \(-1\).

*Proof.* Use two linear-map stages, each parameterized by \(t\in[0,1]\). In the first, send
\[
 p\longmapsto p_\perp+(1-t)p_n.
 \tag{7}
\]
The squared distance for a difference \(v\) equals \(|v_\perp|^2+(1-t)^2|v_n|^2\), and is nonincreasing. This stage ends with the projection of \(F\) into \(n^\perp\). The projected points remain distinct by (6), notwithstanding singularity of the ambient linear map.

In the second stage send the same original point \(p\) to
\[
 T_t p=\sqrt{1-(1-\lambda^2)t}\,p_\perp
                -\lambda\sqrt t\,p_n.
 \tag{8}
\]
This begins precisely at the end of (7). The squared distance for a pair is
\[
 |T_t v|^2
 =|v_\perp|^2+t\big(\lambda^2|v|^2-|v_\perp|^2\big).
 \tag{9}
\]
Its slope is nonpositive by (6) and \(\lambda\le c\). The endpoint is \(\lambda R_n p\).

The matrix \(S R_n^{-1}=S R_n\) has determinant \(+1\). Since \(SO(d)\) is path connected, apply a continuous proper-rotation path from the identity to \(S R_n\) to the entire ending configuration. No pair distance changes during this last stage. It ends at \(\lambda S p\) for each original label. Concatenating the stages, with an affine change of the overall time parameter, proves the lemma. \(\square\)

The essential point is that the ambient linear homotopy crosses the rank-deficient hyperplane map, but no finite-set pair is identified because its direction makes a uniformly positive angle with the normal line. Thus a sufficiently small reflected similarity of any finite set of at most \(k\) points is always reachable.

For later use, we give a quantitative regularity observation. If the original points have norms at most \(R\), the three stages can be parameterized on \([0,3]\) with an integrable common speed bound \(R\,m(t)\) independent of the points and of the chosen normal. On the first unit interval take \(m=1\). On the second, with local parameter \(s\in(0,1)\), take
\[
 m=\frac{1-\lambda^2}{2\sqrt{1-(1-\lambda^2)s}}
       +\frac{\lambda}{2\sqrt s}.
 \tag{10}
\]
On the last interval take \(m=\pi\). Indeed a proper orthogonal matrix decomposes into rotations on orthogonal two-planes, along with fixed directions, with signed rotation angles of absolute value at most \(\pi\). The path obtained by multiplying those angles by \(s\) has operator-norm speed at most \(\pi\). This is also valid for negative eigenvalues because the determinant \(+1\) forces their multiplicity to be even, so they can be paired into rotations by \(\pi\). All internal trajectory norms stay at most \(R\) in the first two stages because the coefficients in (7)–(8) have absolute value at most one, and they stay at most \(R\) in the third by orthogonality. The trajectories are absolutely continuous and
\[
 \int_0^3 m(t)\,dt
 =1+(1-\lambda)+\lambda+\pi=2+\pi.
 \tag{11}
\]
If the desired orthogonal endpoint is orientation preserving, use instead the first stage \(p\mapsto(1-(1-\lambda)t)p\), stay fixed in the second stage, then rotate to the desired orientation in the third. The same bounds and norms apply. No smoothness of the contraction at the junctions is needed.

## 3. A finite degree obstruction on a triangulated cube boundary

Let \(C=[-1,1]^d\) and \(o=0\). For a positive integer \(N\), divide each edge of the cube into \(N\) equal intervals and triangulate the grid on its boundary into simplices of dimension \(d-1\). One can do this consistently by first subdividing the boundary into the usual axis-parallel grid cells and then taking the barycentric subdivision of this cell complex; all simplices lie within one of the original grid cells. Their Euclidean diameters are at most
\[
 \delta=\frac{2\sqrt{d-1}}{N}.
 \tag{12}
\]
For example, use all barycenters of the boundary grid cells of every dimension and simplices corresponding to chains of incident cells. The number of vertices is at most \(C'_d(N+1)^{d-1}\) for a dimension-dependent constant \(C'_d\): there are \(2d\) original facets, and for each of the \(d-1\) coordinates of a facet a grid cell is either one of \(N\) intervals or one of \(N+1\) gridpoints, giving at most \(2d(2N+1)^{d-1}\) cells across all facets before duplicate cells are removed. The barycentric subdivision has one vertex per distinct cell. Thus the count is finite and explicit.

Let \(V\) be the set of all vertices of that triangulation. Choose
\[
 N=\left\lceil\frac{4\sqrt{d-1}}{\lambda}\right\rceil,
 \tag{13}
\]
so \(\delta\le\lambda/2<\lambda\).

**Lemma 4 (orientation protected by a finite mesh).** Suppose that \(V\cup\{o\}\) follows continuous trajectories \(x_p(t)\) with the initial positions \(x_p(0)=p\) and such that throughout the motion
\[
 |x_v(t)-x_w(t)|\le |v-w|\quad(v,w\in V),\qquad
 |x_v(t)-x_o(t)|\ge\lambda |v|\quad(v\in V).
 \tag{14}
\]
The resulting endpoint cannot be \(x_p(1)=a+\lambda S p\) for every \(p\) when \(\det S=-1\). More generally, if the starting configuration is an arbitrary isometric image of \(V\cup\{o\}\), and the endpoint is an arbitrary translated orthogonal similarity of the same mesh with scale \(\lambda\), the starting and ending orthogonal parts must have the same determinant sign.

*Proof.* On each simplex of the fixed triangulation of \(\partial C\), interpolate the moving positions of its vertices by barycentric coordinates. This defines a continuous map
\[
 F_t:\partial C\to\mathbb R^d
\]
that is jointly continuous in \((x,t)\), because the piecewise-affine definitions agree on common faces and there are finitely many simplices. If \(x\) belongs to a simplex with vertices \(v_0,\ldots,v_\ell\), let its barycentric coefficients be \(\alpha_i\ge0\), \(\sum_i\alpha_i=1\). Then by (12), (14), and the triangle inequality,
\[
 \begin{split}
 |F_t(x)-x_{v_0}(t)|
 &=\left|\sum_i\alpha_i(x_{v_i}(t)-x_{v_0}(t))\right|\\
 &\le\sum_i\alpha_i|v_i-v_0|\le\delta.
 \end{split}
 \tag{15}
\]
Every \(v_0\in\partial C\) has norm at least one. Consequently
\[
 |F_t(x)-x_o(t)|
 \ge |x_{v_0}(t)-x_o(t)|-\delta
 \ge\lambda-\delta>0.
 \tag{16}
\]
No injectivity of \(F_t\) is assumed or needed.

The normalized map
\[
 G_t(x)=\frac{F_t(x)-x_o(t)}{|F_t(x)-x_o(t)|}
 \quad(x\in\partial C)
 \tag{17}
\]
is therefore a continuous homotopy of maps \(\partial C\to S^{d-1}\). The radial map \(r(x)=x/|x|\) is a homeomorphism, with inverse \(u\mapsto u/\max_j|u_j|\). At initial time \(G_0=r\); at the proposed endpoint \(F_1(x)=a+\lambda Sx\) by affine interpolation, \(x_o(1)=a\), and hence \(G_1=S\circ r\). Under the identification by \(r\), the homotopy would be a homotopy between the identity of \(S^{d-1}\) and its orientation-reversing isometry \(S\). Their Brouwer degrees are \(+1\) and \(-1\), respectively. For \(d\ge2\) these degrees are defined as the integer multiplier on top integral homology \(H_{d-1}(S^{d-1};\mathbb Z)\cong\mathbb Z\), and are invariant under homotopy. This is impossible.

If the initial positions are \(b+U p\) for \(U\in O(d)\), its normalized map is \(U\circ r\) and its degree is \(\det U\). The distance bounds used in (15)–(16) are unaffected by the translation and orthogonal action, and the ending degree is the determinant sign of the ending orthogonal part. The same argument proves their equality. \(\square\)

The argument only used two static distance bounds at each time, not monotonicity between intermediate times. It thus also rules out any continuous motion of this mesh through configurations simultaneously satisfying all initial upper and final lower distance bounds for the displayed boundary and center pairs.

## 4. Proof of Theorem 1 and the exact Helly-number table

Fix \(d\ge2\), \(k\ge2\), and use \(c\) from (5), \(\lambda=c\), and the mesh \(V\cup\{o\}\) from (13). Let \(P\) be its points, with distinct labels, and \(Q=\lambda SP\). Every subset of at most \(k\) labels has a continuous contraction by Lemma 3, using a normal selected separately for that subset. In contrast, any global continuous contraction would satisfy (14), since each intermediate distance is at most its initial distance and at least its final distance. Lemma 4 excludes it. The endpoints are distinct and every distinct-pair distance is multiplied by \(0<\lambda<1\).

The number of mesh labels is at most \(1+C'_d(N+1)^{d-1}\). From (5), (13),
\[
 \lambda^{-(d-1)}=2^{d-1}\,2 A_d \binom{k}{2}
 =O_d(k^2),\qquad N+1=O_d(\lambda^{-1}).
\]
The required \(O_d(k^2)\) bound follows. If a smaller positive \(\lambda\le c\) is wanted, enlarge \(N\) according to (13); the argument is unchanged, while the specific quadratic-size estimate refers to \(\lambda=c\).

A finite Helly number in dimension \(d\ge2\) would provide some integer \(k\) for which no such example exists. Since every \(k\ge2\) has one, \(m_d=\infty\).

For completeness, in one dimension a continuously distance-nonincreasing motion of two labels cannot reverse the sign of a nonzero coordinate difference if the final difference is nonzero: it would have to reach zero, after which monotonicity prevents it from becoming nonzero again. Conversely, if every two-label restriction admits a contraction, all initial differences \(p_i-p_j\) and final differences \(q_i-q_j\) have compatible weak signs, and \(|q_i-q_j|\le|p_i-p_j|\). The ordinary linear interpolation
\[
 x_i(t)=(1-t)p_i+tq_i
\]
then has pair distance \((1-t)|p_i-p_j|+t|q_i-q_j|\), a nonincreasing function. Thus \(m_1\le2\), and one label imposes no restrictions at all, so \(m_1\ge2\). This recovers the classical one-dimensional conclusion recorded in the primary source.

## 5. Strengthening: no finite local test even up to global congruence

Theorem 1 uses an overall reflected endpoint, so if one were allowed to reflect the endpoint first it would become a simple dilation. We now give an example for which even this relaxation does not help.

Retain \(d,k,\lambda=c\) and the mesh \(W=V\cup\{o\}\). Every member \(p\in W\) has norm at most \(R=\sqrt d\). Define the integrable function \(m(t)\) from (10)–(11), with the first and third pieces specified immediately before (10), on the interval \([0,3]\). Choose
\[
 D_1=6R,\qquad
 D(t)=D_1+4R\int_t^3m(u)\,du,\qquad
 D_0=D(0)=D_1+4R(2+\pi).
 \tag{18}
\]
Thus \(D\) is absolutely continuous, \(D(t)\ge6R\), and \(D'=-4R m\) almost everywhere. Denote the fixed first coordinate vector by \(e_1\).

Take two labeled copies of \(W\), denoted \(A_p,B_p\) for \(p\in W\), and prescribe the endpoints
\[
 \begin{array}{c|cc}
 &\text{initial}&\text{final}\\ \hline
 A_p&p&\lambda p\\
 B_p&D_0 e_1+p&D_1 e_1+\lambda S p ,
 \end{array}
 \tag{19}
\]
with the same orientation-reversing \(S\) as above. Both endpoint point sets consist of distinct points: each cluster has distinct members, and the between-cluster separations are at least \(D_j-2R>0\).

For any selected subset of at most \(k\) labels, apply Lemma 3 in each cluster separately, to the offsets from its listed center. In cluster \(A\) use the orientation-preserving shrink to \(\lambda p\), and in cluster \(B\) use the reflection contraction to \(\lambda S p\). Their respective offset trajectories, written \(a_p(t),b_p(t)\), follow the uniform three-stage schedule of §2, with norms at most \(R\) and speeds bounded almost everywhere by \(R m(t)\). Place the moving centers at \(0\) and \(D(t)e_1\), respectively. Within a cluster its common translation changes no distances, so its distances are nonincreasing.

For a cross pair its difference is
\[
 z(t)=D(t)e_1+b_q(t)-a_p(t).
\]
Write \(w=b_q-a_p\), so \(|w|\le2R\) and \(|w'|\le2R m\) almost everywhere. Using \(D'\le0\),
\[
 \begin{split}
 \frac12\frac d{dt}|z|^2
 &=D'(D+e_1\cdot w)+z\cdot w'\\
 &\le -4R m(D-2R)+2R m(D+2R)\\
 &=2R m(6R-D)\le0.
 \end{split}
 \tag{20}
\]
Absolute continuity gives monotonicity on the entire interval, and a linear reparameterization to \([0,1]\) proves a continuous contraction of the selected labels from their exact initial positions to their exact final positions. Empty cluster selections cause no difficulty: use just the relevant trajectory family and observe that there are no cross pairs.

All cross-pair endpoint distances strictly decrease. Indeed
\[
 |D_0 e_1+q-p|\ge D_0-2R
 >D_1+2R\ge|D_1e_1+\lambda Sq-\lambda p|,
 \tag{21}
\]
where the strict middle inequality follows from \(D_0-D_1=4R(2+\pi)>4R\).

However, any global continuous contraction between the configurations in (19) would restrict to a contraction of each full labeled cluster, including its center and meshed boundary. The distance bounds (14) hold for each cluster because its endpoint is a similarity of scale \(\lambda\). Lemma 4 would force the sign of its orientation relative to the initial configuration to be preserved. In cluster \(A\) the final degree is \(+1\); in cluster \(B\) it is \(-1\), whereas both initial degrees are \(+1\). This is impossible.

More generally suppose the initial or final configuration, or both, are first replaced by arbitrary rigid congruent copies. Let their common orthogonal parts be \(U_{\rm initial},U_{\rm final}\in O(d)\). Then both initial cluster degrees are \(\det U_{\rm initial}\); the final degrees of the two clusters are \(\det U_{\rm final}\) and \(-\det U_{\rm final}\), respectively. They cannot both equal the same initial degree. Thus no such global congruences can produce a contraction. The full configuration has twice the mesh size, still \(O_d(k^2)\). This proves Theorem 2.

## 6. Scope, ingredients and relation to earlier work

The construction is Euclidean in the original ambient dimension throughout; it does not use an additional dimension in which reflected motions could be performed by rotations. The obstruction is genuinely global in the labels. Every one of the bounded-size restrictions crosses a flattening map that retains injectivity on that finite restriction; the chosen flattenings need not and generally cannot be made compatible. A fine enough triangulated boundary detects a degree that a continuous motion cannot change while keeping the pairwise distance window enforced by its endpoint configurations.

The double-cluster construction further makes the two orientation signs incompatible with any single global congruence. No inequality for volumes of unions or intersections of balls is inferred from the absence of such motions, and no claim is made about the original Kneser–Poulsen conjecture. The elementary flattening, spherical cap estimate, path connectedness of \(SO(d)\), and homotopy invariance of sphere degree are the classical ingredients. The claimed contribution is their combination establishing (3), the quadratic-size finite counterexamples, and the global-congruence strengthening, for the precise DGK problem.

**Corollary (rational endpoint fixtures).** For both theorems all endpoint coordinates may be taken rational, while retaining the quadratic-size estimate. Choose a dyadic rational \(\lambda\) with \(c/2\le\lambda\le c\), and choose \(S=\operatorname{diag}(-1,1,\ldots,1)\). The grid and its barycentric subdivision have rational vertices, and in Theorem 1 the endpoint map is rational. In Theorem 2 replace (18) by \(D_1=6d\), \(D_0=38d\), and \(D(t)=D_1+(D_0-D_1)(2+\pi)^{-1}\int_t^3 m(u)\,du\). Then \(D\ge6R\) and \(D'\le-4R m\), since \(R=\sqrt d\le d\) and \(2+\pi<6\), so (20) remains valid and (21) remains strict. The two prescribed cluster center positions are rational, and the internal endpoints are rational. Replacing \(c\) by a factor at most two smaller affects only the dimension-dependent constant in the mesh-size bound. Thus these are exact finite rational counterexamples, not limiting configurations.

## Source and audit receipt (1 January 2027)

The exact mathematical body, including the two-cluster strengthening, was independently reconstructed and approved by the root, combinatorics, prior-art and discovery reviewers. The final rational-endpoint paragraph was also checked by the discovery reviewer. The degree argument, exact squared-distance slopes, spherical-cap count, and common-speed cross-cluster monotonicity were all checked directly. Both original printed source formulations (DGK §8, pp. 154–155 and Klee–Wagon §3.4, pp. 86–88) were read directly, and their one-dimensional result and Cayford lower bound are credited. Fresh exact literature searches, the full WRS 14,045-entry and live AIRR 5,249-entry records, and the own-repository alias screen found no competing resolution of the continuous-contraction Helly-number problem. These checks concern the exact result (3), not the separate Kneser–Poulsen volume problem or earlier work on continuous contractions in other dimensions. No other result or priority is claimed.
