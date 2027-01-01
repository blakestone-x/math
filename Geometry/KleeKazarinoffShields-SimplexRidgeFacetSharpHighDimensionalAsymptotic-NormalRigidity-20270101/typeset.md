# Sharp high-dimensional ridge-to-facet distance asymptotics for simplices

Blake Stone — 1 January 2027

## Abstract

Let \(\kappa_m\) be the optimal universal lower coefficient relating the sum of distances to the closed codimension-two faces of an \((m-1)\)-simplex to the sum of distances to its closed facets, for an observation point in the simplex. We determine its exact centered high-dimensional asymptotics and first correction:
\[
 \boxed{\displaystyle
  \kappa_m=\frac m2+\sqrt3-\frac32+
           \frac{2\,3^{-1/4}}{\sqrt m}+o(m^{-1/2}) .}
\]
The same asymptotics hold for the larger dimension-free problem of \(m\) enclosing unit normals with arbitrary nonnegative halfspace thresholds. Every asymptotically optimal configuration has, after normalization and permutation, \(m-2\) unit normals converging together with total squared angular dispersion tending to zero, and two exceptional normals converging to an antipodal pair perpendicular to the common direction. The bulk heights have total absolute deviation from their common mean tending to zero, and both exceptional heights tend to \(1/\sqrt3\) times the normalized mean. At the sharper optimal scale, every balancing measure has total bulk mass asymptotic to \(3^{-1/4}/\sqrt m\), and the norm of the exceptional pair's sum is asymptotic to \(2\,3^{-1/4}/\sqrt m\). The upper bound is realized by actual nondegenerate simplices with strictly interior observation points, including every nearest-point condition on the closed ridges. In particular the natural coefficient \((m+1)/2\), which is sharp for tetrahedra, fails in every dimension \(m-1\geq11\).

## 1. Earlier results and precise statement

Klee's 1960 Problem K18 asks for inequalities between the sums of distances from an observation point to faces of different dimensions of a simplex. The third proposed inequality in dimension three is the comparison between the six closed edges and the four closed triangular facets; see [Klee, printed page 50; PDF page 54](https://sites.math.washington.edu/~reu/papers/2010/mark/Unsolved_Problems_In_Intuitive_Geometry.pdf#page=54). The actual general higher-dimensional ridge/facet comparison
\[
 D_{n-2}>\frac{n+1}{2}D_{n-1},\qquad n\geq3,
\]
is already established in The-Anh Vu-Le's [Lean Shields–Kazarinoff project](https://github.com/vltanh/lean4-shields-kazarinoff), in particular its [results and proof map](https://github.com/vltanh/lean4-shields-kazarinoff/blob/main/docs/results.md), which also records refinements depending on the barycentric support. Its enclosing-normal halfspace method is developed in the [nine-quarters proof](https://github.com/vltanh/lean4-shields-kazarinoff/blob/main/docs/research/edge_face_nine_quarters.md) and the [five-halves angle certificates](https://github.com/vltanh/lean4-shields-kazarinoff/blob/main/docs/research/five_halves_angle_certificates.md). These are credited antecedents. Our companion paper, [*The sharp five-halves inequality between edges and facets of tetrahedra* (2027)](https://github.com/blakestone-x/math/blob/1d93e7b1db91da6d796d3c07f757672cc67c1718/Geometry/KleeKazarinoffShields-TetrahedralEdgeFacetExactSharpFiveHalves-20270101/paper.md), closes the exact unrestricted tetrahedral coefficient \(\kappa_4=5/2\) by a complete finite rational cover. The present large-\(m\) theorem is independent of that computer-assisted proof and is entirely analytic.

For a nondegenerate \((m-1)\)-simplex \(K\subset\mathbb R^{m-1}\) and \(P\in K\), let
\[
 D_F(K,P)=\sum_{i=1}^m\operatorname{dist}(P,F_i),\qquad
 D_R(K,P)=\sum_{i<j}\operatorname{dist}(P,F_i\cap F_j),
\]
where \(F_i\) are its closed facets, and \(F_i\cap F_j\) its closed ridges. Put
\[
 \kappa_m=\inf_{K,P}\frac{D_R(K,P)}{D_F(K,P)} .
\]
The denominator is positive for every nondegenerate simplex. By continuity in \(P\), the same infimum is obtained by restricting to strictly interior observation points.

In a real inner-product space let \(u_1,\ldots,u_m\) be unit vectors with \(0\in\operatorname{conv}\{u_i\}\), and let nonnegative \(h_1,\ldots,h_m\) have positive sum \(H\). Define
\[
 q_{ij}=\inf\{\|x\|:\langle u_i,x\rangle\geq h_i,\
                         \langle u_j,x\rangle\geq h_j\},
 \qquad \inf\varnothing=+\infty .
\]
Let \(\gamma_m\) be the infimum of \(\sum_{i<j}q_{ij}/H\) over these data, with no dimension restriction. This is an auxiliary, possibly larger configuration class and is not identified with the simplex problem at each finite \(m\).

**Theorem A.** For \(m\to\infty\),
\[
\begin{aligned}
 \gamma_m&=\frac m2+\sqrt3-\frac32+
          \frac{2\,3^{-1/4}}{\sqrt m}+o(m^{-1/2}),\\
 \kappa_m&=\frac m2+\sqrt3-\frac32+
          \frac{2\,3^{-1/4}}{\sqrt m}+o(m^{-1/2}).
\end{aligned}                                            \tag{1}
\]
In particular both centered quantities first converge to \(\sqrt3-3/2\).

**Theorem B (rigidity).** Suppose a sequence of enclosing-normal data with \(m\to\infty\), normalized by \(H=m\), satisfies
\[
 \frac{\sum_{i<j}q_{ij}}{m}-\frac m2
       \longrightarrow\sqrt3-\frac32 .
\]
After permutation, there are unit vectors \(w_m\) such that
\[
\begin{gathered}
 h_1,h_2\longrightarrow 1/\sqrt3,\qquad
 \langle u_1,w_m\rangle,\langle u_2,w_m\rangle\longrightarrow0,\qquad
 \|u_1+u_2\|\longrightarrow0,                              \end{gathered}\tag{2}
\]
\[
\begin{gathered}
 \sum_{j=3}^m|h_j-\bar h_m|\longrightarrow0,\qquad
 \sum_{j=3}^m\|u_j-w_m\|^2\longrightarrow0,\qquad
 \bar h_m=\frac{\sum_{j=3}^m h_j}{m-2}\longrightarrow1 .
                                                               \end{gathered}
\tag{3}
\]
The same necessity holds for asymptotically optimal simplices, when their normals and heights are taken from actual nearest closed facets at interior observation points, and all heights are rescaled to sum \(m\).

If the sequence is optimal also at the correction scale in (1), then every choice of normalized balancing coefficients \(\alpha_i\) satisfies, with \(L_m=\sum_{j=3}^m\alpha_j\),
\[
 \sqrt m\,L_m\longrightarrow3^{-1/4},\qquad
 \sqrt m\,\|u_1+u_2\|\longrightarrow2\,3^{-1/4},\qquad
 \frac{u_1+u_2}{2 L_m}+w_m\longrightarrow0
 \text{ in norm}.                                      \tag{3a}
\]
The same conclusions hold for an asymptotically optimal simplex sequence at this correction scale.

**Theorem C.** The coefficient \((m+1)/2\) is not admissible for actual closed simplex face distances in any dimension \(m-1\geq11\). This is a statement about the failure of a natural extrapolation of the sharp tetrahedral answer, not a claim that the extrapolation was conjectured by Klee or Vu-Le.

## 2. A scalar two-halfspace lemma

For two unit vectors with inner product \(c\in[-1,1]\), write \(Q_c(s,t)\) for the distance to their two halfspaces with nonnegative thresholds \(s,t\). For \(-1<c<1\), elementary projection on their span gives
\[
 Q_c(s,t)=
 \begin{cases}
 \max(s,t),&c\max(s,t)\geq\min(s,t),\\[2mm]
 \displaystyle\sqrt{\frac{s^2+t^2-2cst}{1-c^2}},
       &c\max(s,t)<\min(s,t).
 \end{cases}                                             \tag{4}
\]
Indeed, in the first case the point attaining the larger single threshold also meets the other. In the second, both constraints are active and the point of least norm is the linear combination with nonnegative coefficients
\[
 \frac{s-ct}{1-c^2}u+\frac{t-cs}{1-c^2}v .
\]
For \(c=1\), both normals coincide and \(Q_1=\max(s,t)\); for \(c=-1\), the intersection is empty unless \(s=t=0\).

Subtract the elementary average-height bound and define
\[
 b_c(s,t)=Q_c(s,t)-(s+t)/2\geq0 .
\]
Its lower envelope when the first height is normalized to one is
\[
 f(c):=\inf_{a\geq0} b_c(1,a)=
 \begin{cases}
 (1-c^2)^{-1/2}-1/2,& -1<c\leq-1/\sqrt5,\\[1mm]
 \big(\sqrt{3+c^2}-c-1\big)/2,& -1/\sqrt5\leq c\leq1,\\
 +\infty,&c=-1.
 \end{cases}                                             \tag{5}
\]

To verify the formula, for \(c\geq0\) the expression decreases in the one-active interval \(0\leq a\leq c\) and increases in the other one-active interval \(a\geq1/c\) (when \(c>0\)). In the both-active interval, and throughout \(a\geq0\) for negative \(c\), it is
\[
 \sqrt{1+(a-c)^2/(1-c^2)}-(1+a)/2.
\]
For \(-1<c<1\) this is strictly convex as a function of \(a\), with unconstrained stationary point
\[
 a_*(c)=c+\frac{1-c^2}{\sqrt{3+c^2}}.
\]
It lies in the both-active interval when \(c\geq0\), and is nonnegative for negative \(c\) exactly when \(c\geq-1/\sqrt5\). For the remaining negative \(c\) the minimum is attained at \(a=0\). The endpoint \(c=1\) follows directly from the maximum formula, and the antipodal endpoint from the infeasibility of a positive threshold. Substitution yields (5).

The two finite branches have positive second derivatives and negative first derivatives, with matching first derivative \(-5/8\) at \(-1/\sqrt5\). Thus \(f\) is strictly convex and decreasing on \((-1,1]\), with extended value \(+\infty\) at \(-1\). In particular
\[
 f(0)=\frac{\sqrt3-1}{2},\quad
 f(c)+f(d)\geq\sqrt3-1\quad(c+d\leq0),                   \tag{6}
\]
with equality only at \(c=d=0\). Introduce the capped function \(F(c)=\min(f(c),1)\) on \([-1,1]\), taking \(F(-1)=1\). It is bounded between zero and one and is 3-Lipschitz. In fact its constant portion ends at \(c=-\sqrt5/3\), where the magnitude of the right derivative is \(9\sqrt5/8<3\); the derivative magnitude then decreases. The bound in (6) also holds for \(F\), with the same equality characterization. If either \(f(c)\) or \(f(d)\) is at least one, the capped sum is at least one, strictly above \(\sqrt3-1\); otherwise it equals the original sum.

Homogeneity now gives the useful uniform estimate, including either zero height and both endpoint angles,
\[
 b_c(s,t)\geq sF(c)\qquad(s,t\geq0).                     \tag{7}
\]
It follows from (5) for \(s>0\) and is immediate from nonnegativity when \(s=0\).

## 3. Concentration from a bounded total excess

Normalize \(H=\sum h_i=m\), and abbreviate \(c_{ij}=\langle u_i,u_j\rangle\), \(b_{ij}=b_{c_{ij}}(h_i,h_j)\), \(B=\sum_{i<j}b_{ij}\). Then
\[
 \frac{\sum_{i<j}q_{ij}}m
        =\frac{m-1}{2}+\frac Bm .                        \tag{8}
\]
The elementary bounds
\[
 b_{ij}\geq \frac{|h_i-h_j|}{2},\qquad
 b_{ij}\geq\frac{h_i+h_j}{8}(1-c_{ij})                   \tag{9}
\]
hold for all pairs. The first follows from \(q_{ij}\geq\max(h_i,h_j)\). For the second, use
\[
 q_{ij}\geq\frac{h_i+h_j}{\|u_i+u_j\|}
\]
and the tangent inequality
\[
 (2+2c)^{-1/2}\geq 1/2+(1-c)/8 .
\]
The antipodal case is immediate, distinguishing both zero heights from an infeasible positive threshold.

We may assume \(B\leq m\), since the desired asymptotic lower bound is trivial otherwise. By averaging the first inequality in (9),
\[
 \sum_i|h_i-1|
 \leq\frac1m\sum_{i,j}|h_i-h_j|
 \leq \frac{4B}{m}\leq4 .                               \tag{10}
\]
In particular \(h_i\leq5\), and at most eight indices can have height below \(1/2\). Call the others good. For pairs of good indices the second estimate of (9) gives
\[
 \sum_{i<j,\ i,j\ {\rm good}}(1-c_{ij})\leq8m .
\]
Summing squared distances over ordered good pairs therefore gives at most \(32m\). For \(m\geq16\), at least half the indices are good. Averaging over those indices selects a good unit vector \(w\) with
\[
 \sum_{\text{good }j}\|u_j-w\|^2\leq64 .
\]
Each of the at most eight remaining squared distances is bounded by four. Thus
\[
 \sum_{j=1}^m\|u_j-w\|^2\leq96,\qquad
 \sum_jh_j\|u_j-w\|\leq\sqrt{480m}.                       \tag{11}
\]
The second assertion uses Cauchy–Schwarz and \(\sum h_j^2\leq5m\).

The estimates (10)–(11) already show strong concentration: a bounded excess above the leading coefficient forces heights to concentrate at one and the bulk of the normals at a common direction, uniformly in ambient dimension.

## 4. Two compulsory exceptional rows and the sharp lower bound

Choose balancing coefficients \(\alpha_i\geq0\), with sum one and \(\sum_i\alpha_i u_i=0\). Each \(\alpha_i\leq1/2\), since
\[
 \alpha_i=\|\alpha_i u_i\|
       \leq\sum_{j\ne i}\alpha_j=1-\alpha_i.
\]
Let \(c_i=\langle u_i,w\rangle\) for the direction in (11), and relabel so \(c_1,c_2\) are the two smallest values. As a probability vector with all atoms at most \(1/2\) assigns to the smallest two real values a minimum possible weighted average,
\[
 0=\sum_i\alpha_i c_i\geq(c_1+c_2)/2.
\]
For completeness, \(\sum_i\alpha_i c_i\geq \alpha_1 c_1+(1-\alpha_1)c_2\geq(c_1+c_2)/2\).

For either exceptional index \(i=1,2\), the edges from \(i\) to \(j\geq3\) satisfy by (7)
\[
 b_{ij}\geq h_j F(c_{ij}) .
\]
The two families of pairs are disjoint, and the 3-Lipschitz bound and (11) imply
\[
\begin{aligned}
 \sum_{j=3}^m b_{ij}
 &\geq F(c_i)\sum_{j=3}^m h_j
       -3\sum_{j=3}^m h_j\|u_j-w\|\\
 &\geq mF(c_i)-10-3\sqrt{480m}.
\end{aligned}
\]
Here \(|c_{ij}-c_i|\leq\|u_j-w\|\), \(h_1+h_2\leq10\), and \(0\leq F\leq1\).
By (6) for \(F\) and \(c_1+c_2\leq0\), summing these disjoint rows proves
\[
 B\geq m(\sqrt3-1)-20-6\sqrt{480m}.                       \tag{12}
\]
If \(B>m\), (12) holds as well. Together with (8), this is a dimension-free quantitative lower bound, valid for \(m\geq16\):
\[
 \gamma_m\geq \frac m2+\sqrt3-\frac32
                      -6\sqrt{480}\,m^{-1/2}-20m^{-1}.   \tag{13}
\]

The lower bound transfers to actual closed simplex faces. At an interior observation point translated to zero, write \(p_i\) for the nearest point on closed facet \(F_i\), \(h_i=\|p_i\|>0\), and \(u_i=p_i/h_i\). Its projection inequality gives \(\langle u_i,x\rangle\geq h_i\) throughout \(F_i\). Thus the actual distance to \(F_i\cap F_j\) is at least \(q_{ij}\).

These unit normals enclose zero in every dimension. If \(v_j\) are simplex vertices and \(\beta_j>0\) the barycentric coordinates of zero, the matrix \(M_{ij}=\langle u_i,v_j\rangle\) has strictly positive off-diagonal entries and \(M\beta=0\). The matrix \(G=M\operatorname{diag}(\beta)\) has zero row sums and strictly positive off-diagonal entries, so \(I+\eta G\) is strictly positive and stochastic for sufficiently small \(\eta>0\). A positive stationary left vector \(\alpha\) has \(\alpha^TG=0\), hence \(\alpha^TM=0\). The vertices span the entire space; hence \(\sum_i\alpha_i u_i=0\). Normalizing \(\alpha\) proves enclosure. This is the same elementary argument as in our tetrahedral companion, and it works also when actual nearest facet points lie in lower-dimensional faces. Boundary observation points follow by continuity. We conclude that
\[
 \kappa_m\geq\gamma_m .                                 \tag{14}
\]

## 5. Sharp upper bound by nondegenerate simplices

Let \(k=m-2\geq2\), and use mutually orthogonal Euclidean subspaces \(\mathbb R e_0\), \(\mathbb R e_1\), and a space \(W\) of dimension \(k-1\). Let \(w_1,\ldots,w_k\) be the unit vertices of a centered regular \((k-1)\)-simplex in \(W\):
\[
 \sum_{\ell=1}^k w_\ell=0,\qquad
 \langle w_i,w_j\rangle=-1/(k-1)\quad(i\ne j).
\]
For \(0<\delta<1/2\), \(0<\varepsilon<1\), and \(a>0\), choose the \(m=k+2\) outward unit normals
\[
 v_i=\sqrt{1-\delta^2}\,e_0+\delta w_i \quad(1\leq i\leq k),
 \qquad
 v_{\pm}=-\varepsilon e_0\pm\sqrt{1-\varepsilon^2}\,e_1 .
\]
Give the \(k\) bulk normals height one and the other two height \(a\). Their unique linear dependence is strictly positive: the same positive coefficient on all \(k\) bulk vectors and another positive coefficient on both exceptional vectors can be chosen to balance the \(e_0\) components. They span the ambient \((k+1)\)-space. Explicitly, differences among the bulk vectors span \(W\), the exceptional difference spans \(e_1\), and the sum of bulk vectors spans \(e_0\). The space of dependences is one-dimensional, and every coefficient in the positive dependence is nonzero.

Consequently
\[
 K=\{x:\langle v_i,x\rangle\leq1\ (1\leq i\leq k),\
               \langle v_\pm,x\rangle\leq a\}            \tag{15}
\]
is a full-dimensional bounded simplex with zero strictly interior. One direct verification: its \(m\) normals positively span, hence its recession cone is trivial; no set of \(m-1\) of these normals is dependent; solving all constraints except one at equality gives a point satisfying the omitted constraint strictly by the positive relation and the positive sum of heights against that relation. Thus all \(m\) simplex vertices and all facets are present.

The relevant inner products are
\[
 c_0=1-\delta^2\frac{k}{k-1}\quad(\text{bulk--bulk}),\qquad
 c_\times=-\varepsilon\sqrt{1-\delta^2},\qquad
 c_1=-1+2\varepsilon^2\quad(\text{exceptional pair}).
\]
The closest point on each facet plane is its normal times its height. These points satisfy all other inequalities of (15), because the cross inner products are negative and each same-type comparison involves equal heights. Thus they are actual nearest closed-facet points.

For every pair, the two-plane closest point also satisfies all the other simplex inequalities. For a bulk pair this point is \((v_i+v_j)/(1+c_0)\). Every other bulk scalar product is \(2c_0/(1+c_0)\leq1\), and both exceptional scalar products are negative. For a cross pair the closest point is a linear combination \(A v_i+B v_+\) with \(A,B>0\), since both thresholds are positive and \(c_\times<0\). The other bulk scalar products are below the active bulk one (replace \(1\) by \(c_0<1\) in the coefficient of \(A\)), and the other exceptional scalar product is below the active exceptional one (replace \(1\) by \(c_1<1\) in the coefficient of \(B\)). The other cross orientation is identical. For the exceptional pair the closest point is \(-a e_0/\varepsilon\), satisfying every bulk inequality strictly. These verifications show that every pair distance is the actual distance to the closed ridge and not merely a supporting-plane distance.

Using (4), the three pair-distance types are therefore exactly
\[
 q_0=\sqrt{\frac2{1+c_0}},\qquad
 q_\times=\sqrt{\frac{1+a^2-2a c_\times}{1-c_\times^2}},
 \qquad q_1=a/\varepsilon .
\]
The actual simplex ratio is
\[
 R_m(\delta,\varepsilon,a)=
 \frac{\binom{k}{2}q_0+2k q_\times+a/\varepsilon}{k+2a}.    \tag{16}
\]
Take \(\delta=1/m\), \(\varepsilon=m^{-1/2}\), and \(a>0\) fixed. Then \(q_0=1+O(m^{-2})\), \(q_\times=\sqrt{1+a^2}+O(m^{-1/2})\), and \(a/\varepsilon=O(\sqrt m)\). Expanding (16),
\[
 R_m=\frac m2-\frac32-a+2\sqrt{1+a^2}+O(m^{-1/2}).
\]
The fixed scalar \(a=1/\sqrt3\) minimizes \(-a+2\sqrt{1+a^2}\), with minimum \(\sqrt3\). This proves the matching upper bound by actual simplices. In view of (13)–(14), the centered limit and the preliminary (O(m^{-1/2})) estimate in Theorem A follow. The sharp coefficient of this error scale is established in Section 7.

The enclosing-normal constant of this construction is also exactly the same ratio: the normals and thresholds of (15) are the actual nearest-facet data, and their two-halfspace distances are the actual ridge distances, as just shown. No finite-\(m\) equality between the two infima beyond what is proved here is assumed.

## 6. All asymptotically optimal normal configurations

Under the assumptions of Theorem B, write \(B\) as in (8), so that \(B/m\to\sqrt3-1\). For large \(m\), \(B\leq m\), and the concentration and two-exceptional-row analysis above apply.

The estimate in Section 4 shows that
\[
 F(c_1)+F(c_2)\leq B/m+O(m^{-1/2})\longrightarrow\sqrt3-1.
\]
Since the reverse inequality always holds, compactness of \([-1,1]^2\) and the equality characterization in (6) for \(F\) give \(c_1,c_2\to0\). Each exceptional row contributes at least \(m f(0)-o(m)\), and their total approaches all of \(B\) at scale \(m\). All terms \(b_{ij}\) are nonnegative; hence
\[
 \sum_{3\leq i<j\leq m} b_{ij}=o(m),
 \qquad b_{12}=o(m).                                    \tag{17}
\]
A second use of the first estimate of (9), now on the bulk, yields
\[
 \sum_{j=3}^m|h_j-\bar h_m|
 \leq \frac4{m-2}\sum_{3\leq i<j\leq m} b_{ij}=o(1),
 \qquad
 \bar h_m=\frac{m-h_1-h_2}{m-2}\longrightarrow1 .
\]
In particular every bulk height converges uniformly to one. By the second estimate of (9) and (17),
\[
 \sum_{3\leq i<j\leq m}(1-\langle u_i,u_j\rangle)=o(m).
\]
Average the ordered squared distances among the bulk normals to choose a bulk vector \(w_m\) with
\[
 \sum_{j=3}^m\|u_j-w_m\|^2=o(1).
\]
This new direction differs by \(o(1)\) from the earlier \(w\) in (11): average \(\|w-w_m\|\leq\|w-u_j\|+\|u_j-w_m\|\) over bulk \(j\) and use Cauchy–Schwarz. Consequently the two exceptional projections on \(w_m\) tend to zero.

The exceptional heights are bounded by five. On any subsequence on which \(h_1,h_2\) converge, say to \(a_1,a_2\), their cross inner products with all the bulk normals tend uniformly to zero, and the bulk heights tend uniformly to one. The continuous two-halfspace formula (4) near \(c=0\) shows
\[
 \frac1m\sum_{j=3}^m b_{ij}\longrightarrow
 \sqrt{1+a_i^2}-(1+a_i)/2\quad(i=1,2).
\]
Each expression is at least \(f(0)\), with equality only at \(a_i=1/\sqrt3\) by strict convexity. Their sum must equal \(\sqrt3-1=2f(0)\) by (17) and the assumed total excess. Hence both heights converge to \(1/\sqrt3\) on every such subsequence and therefore on the whole sequence.

Finally take any balancing weights \(\alpha_i\). Dot the balancing identity with \(w_m\). All bulk projections converge uniformly to one, while the two exceptional projections tend to zero. This forces bulk balancing mass \(\sum_{j\geq3}\alpha_j\to0\). Since each \(\alpha_i\leq1/2\), both exceptional weights tend to \(1/2\). The vector balancing relation then yields \(\|u_1+u_2\|\to0\), proving (2)–(3).

For asymptotically optimal simplices at interior observation points, the auxiliary ratio for the associated nearest-facet data is bounded above by the actual ratio and below by (13); after subtracting \(m/2\), it must approach the same sharp constant. The same rigidity follows, and additionally the difference between the actual ridge-distance sum and the halfspace-distance sum, divided by the sum of facet distances, tends to zero. This proves the leading-order simplex statement in Theorem B. The sharper balancing-mass statement follows in Section 7.

## 7. The exact \(m^{-1/2}\) correction

The preceding sections determine the leading excess over \(m/2\). Their rigidity is sufficient to obtain the next coefficient, without a quantitative strengthening of the earlier concentration estimates.

Set
\[
 a_*=\frac1{\sqrt3},\qquad b_*=\sqrt3-1.
\]
Consider any sequence of finite enclosing-normal ratios with \(B/m\to b_*\), normalized by \(H=m\). Permute the indices and choose \(w_m\) according to Theorem B at the leading scale, already proved in Section 6. Choose any balancing vector \(\alpha\), and write \(L=\sum_{j=3}^m\alpha_j\). We know \(L\to0\). For all sufficiently large \(m\), \(L>0\): otherwise the first two weights would both equal \(1/2\), which forces antipodal normals, whereas \(h_1,h_2\to a_*>0\) and the two-halfspace distance is finite.

Put
\[
 z=\frac1L\sum_{j=3}^m\alpha_j u_j,\quad
 p=\frac{u_1+u_2}{2},\quad r=\frac{u_1-u_2}{2},
 \quad \Delta=\alpha_1-\alpha_2 .
\]
Here \(p\perp r\), \(\|r\|\to1\), and \(z=w_m+o(1)\) in norm, because every bulk normal is uniformly close to \(w_m\). Also \(\langle z,r\rangle=o(1)\). The exact balancing identity
\[
 (1-L)p+\Delta r=-Lz
\]
gives on taking the inner product with \(r\) that \(\Delta=o(L)\). Hence
\[
 p=-L(w_m+o(1)),\qquad
 \|u_1+u_2\|=2L(1+o(1)).                                \tag{18}
\]
All assertions here hold for any sequence of balancing vectors, including when some of their entries vanish.

Now define the height-weighted bulk mean
\[
 \bar u_h=\frac{\sum_{j=3}^m h_j u_j}{H_b},\quad
 H_b=\sum_{j=3}^m h_j=m-h_1-h_2=m-O(1),
 \quad d_i=\langle u_i,\bar u_h\rangle\ (i=1,2).
\]
Again \(\bar u_h=w_m+o(1)\) uniformly from (3), so
\[
 d_1+d_2=-2L(1+o(1)).                                   \tag{19}
\]

The capped Lipschitz minorant was useful for obtaining a preliminary lower bound, but we can now use the full convex function \(f\). Its defining inequality (5), homogeneity and Jensen's inequality give each exceptional row the exact lower bound
\[
 \sum_{j=3}^m b_{ij}
       \geq \sum_{j=3}^m h_j f(c_{ij})
       \geq H_b f(d_i),\qquad i=1,2 .
\]
For large \(m\), all bulk heights are positive by (3), and none of the cross pairs can be antipodal because the distances are finite. Thus all terms used in Jensen are finite. The derivative \(f'(0)=-1/2\) from (5) yields the tangent bound \(f(d)\geq f(0)-d/2\). Therefore (19) proves
\[
 \sum_{i=1}^2\sum_{j=3}^m b_{ij}
 \geq H_b\left(b_*-\frac{d_1+d_2}{2}\right)
 =m b_*+m L(1+o(1))-O(1).                              \tag{20}
\]
No error of order \(\sqrt m\) is lost in this step; the weighted Jensen estimate is exact.

In addition, the exceptional mutual pair is distinct from both rows. The elementary bound used in (9) and (18) imply
\[
 b_{12}\geq\frac{h_1+h_2}{\|u_1+u_2\|}
                    -\frac{h_1+h_2}{2}
     =\frac{a_*+o(1)}{L}-O(1).                            \tag{21}
\]
Combining (20), (21) and nonnegativity of all other terms,
\[
 B-m b_*
 \geq m L(1+o(1))+\frac{a_*+o(1)}{L}-O(1)
 \geq 2\sqrt{a_*m}\,(1+o(1))-O(1),                     \tag{22}
\]
by the arithmetic–geometric mean inequality (both coefficients are positive for all sufficiently large \(m\)).

To turn this sequential estimate into a bound for \(\gamma_m\), for each \(m\) choose a finite halfspace configuration with ratio within \(m^{-1}\) of the infimum. Such choices exist from the explicit upper examples. The leading asymptotics proved in Sections 4–5 ensure that this sequence satisfies the assumption \(B/m\to b_*\). Therefore (22), (8), and the error \(m^{-1}=o(m^{-1/2})\) imply
\[
 \liminf_{m\to\infty}\sqrt m
  \left(\gamma_m-\frac m2-\sqrt3+\frac32\right)
 \geq 2\sqrt{a_*}=2\,3^{-1/4}.                           \tag{23}
\]
The same lower bound for \(\kappa_m\) follows from (14).

For the matching explicit upper bound, use the actual simplex family (15) with
\[
 \delta=1/m,\qquad \varepsilon=\sqrt{a_*/m},\qquad a=a_* .
\]
Writing \(Q_*=\sqrt{1+a_*^2}=2/\sqrt3\), its cross distance in (16) has expansion
\[
 q_\times=Q_*+\frac{a_*}{Q_*}\varepsilon
                    +O(\varepsilon^2+\varepsilon\delta^2).
\]
Since \(2a_*/Q_*=1\), expanding (16) one order further, and using \(k=m-2\), gives
\[
\begin{aligned}
 R_m
 &=\frac m2-\frac32-a_*+2Q_*
        +\varepsilon+\frac{a_*}{m\varepsilon}+O(m^{-1})\\
 &=\frac m2+\sqrt3-\frac32+
          \frac{2\sqrt{a_*}}{\sqrt m}+O(m^{-1}).
\end{aligned}                                           \tag{24}
\]
The bulk pair distance differs from one by \(O(m^{-2})\), contributing only \(O(m^{-1})\) to the ratio; replacing \(k+2a_*\) by \(m\) in the exceptional pair denominator incurs \(O(m^{-3/2})\). Thus (24) has the stated remainder. This is an actual closed simplex construction, so it bounds both infima above. Equations (23)–(24) complete the sharper statement (1) of Theorem A.

Finally, suppose a configuration sequence is optimal at the correction scale. Write \(\ell=\sqrt m L\). Dividing (22) before its last inequality by \(\sqrt m\) gives
\[
 2\sqrt{a_*}+o(1)
 \geq (1+o(1))\,\ell+\frac{a_*+o(1)}{\ell}-o(1).
\]
Hence \(\ell\) is bounded above and away from zero, and every subsequential limit minimizes \(s+a_*/s\) on \(s>0\). The unique minimizer is \(\sqrt{a_*}=3^{-1/4}\). Combining with (18) proves (3a). For a simplex sequence optimal at this finer scale, the associated halfspace ratio lies between the sharp lower bound (1) and the actual ratio, hence is itself optimal at the correction scale. Thus the same conclusions apply to its nearest-closed-facet normal data, completing Theorem B.

## 8. An explicit finite-dimensional obstruction to five-halves extrapolation

The upper family (15) gives an explicit failure of the extrapolated coefficient \((m+1)/2\) for every \(k=m-2\geq10\). Take
\[
 \varepsilon=1/6,\qquad a=1/5,\qquad \delta=1/(10k).
\]
Then
\[
 q_0=\left(1-\frac{k\delta^2}{2(k-1)}\right)^{-1/2}
       \leq1+\delta^2 ,
\]
because \(k/[2(k-1)]\leq1\) and \((1+\delta^2)^2(1-\delta^2)\geq1\) for \(0\leq\delta^2\leq1/2\). The cross distance increases as the magnitude \(x=-c_\times\) increases from zero toward one, as is apparent from \((1+a^2+2ax)/(1-x^2)\). Hence
\[
 q_\times\leq
 \sqrt{\frac{1+1/25+1/15}{1-1/36}}
 <\frac{1067}{1000},
\]
where the last comparison follows on squaring, by integer arithmetic. The exceptional pair distance is \(a/\varepsilon=6/5\). Subtracting \((k+3)(k+2/5)/2\) from the numerator of (16), we obtain a strict upper bound
\[
\begin{aligned}
 &\binom{k}{2}(1+\delta^2)
       +2k(1067/1000)+6/5
       -\frac{(k+3)(k+2/5)}2\\
 &\hspace{15mm}\leq -\frac{66}{1000}k+\frac{605}{1000}<0
       \qquad(k\geq10).
\end{aligned}
\]
Here \(\binom{k}{2}\delta^2\leq1/200\). Thus these actual nondegenerate simplices with the interior observation point zero satisfy \(D_R/D_F<(m+1)/2\) for every \(m\geq12\), as claimed in Theorem C.

## 9. Scope, sources, and verification

The exact finite sharp coefficients in other dimensions are not determined by (1). The statement here is an exact centered asymptotic constant and its exact first correction with dimension-free rate, explicit actual-simplex witnesses and normal/height rigidity for every asymptotically optimal sequence. It uses no numerical optimization, computer enumeration, or assumptions beyond the stated Euclidean geometry. The explicit counterexample in Section 8 is analytic and the inequalities reduce to rational arithmetic. No general equality of the auxiliary normal optimization and simplex optimization is asserted at finite \(m\).

References:

- V. Klee, *Unsolved Problems in Intuitive Geometry*, October 1960, K18, printed p. 50, [primary problem PDF](https://sites.math.washington.edu/~reu/papers/2010/mark/Unsolved_Problems_In_Intuitive_Geometry.pdf#page=54).
- The-Anh Vu-Le (maintainer), [Lean Shields–Kazarinoff project](https://github.com/vltanh/lean4-shields-kazarinoff), [results map](https://github.com/vltanh/lean4-shields-kazarinoff/blob/main/docs/results.md), [nine-quarters proof](https://github.com/vltanh/lean4-shields-kazarinoff/blob/main/docs/research/edge_face_nine_quarters.md), and [five-halves angle certificates](https://github.com/vltanh/lean4-shields-kazarinoff/blob/main/docs/research/five_halves_angle_certificates.md), directly consulted 1 January 2027. Their general strict ridge-to-facet coefficient and halfspace method are credited.
- Blake Stone, [*The sharp five-halves inequality between edges and facets of tetrahedra*](https://github.com/blakestone-x/math/blob/1d93e7b1db91da6d796d3c07f757672cc67c1718/Geometry/KleeKazarinoffShields-TetrahedralEdgeFacetExactSharpFiveHalves-20270101/paper.md), 1 January 2027, companion result closing the precise unrestricted tetrahedral optimum. Its finite exact proof is not used in the analytic argument here.

Independent cold mathematical reviews reconstructed the scalar envelope, dimension-free concentration and row lower bounds, every actual closed-simplex ridge nearest point, the leading and correction-scale rigidity, the exact Jensen/balance correction, and the explicit finite obstruction. Direct primary source and current bibliographic/catalogue checks found the credited general strict coefficient and special tetrahedral results, but no matching centered high-dimensional asymptotics, first correction or normal rigidity theorem. No external review or formal proof is claimed.
