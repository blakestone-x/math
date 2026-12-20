# An obstruction to universally fewer dependencies

**Main result.** A monotone comparison for a random tagged site need not extend to a whole network. For each non-Lorentz homogeneous cone in dimension $D\ge3$ we construct an increasing property of the directed comparison graph that is overwhelmingly more likely in the Lorentz cone. Thus the graph of Lorentz dependencies cannot always be obtained by deleting dependencies from a competing geometry. This remains true even though the Lorentz cone minimizes the expected total number of comparisons.

## 1. Statement

Draw $n$ independent uniform sites in a bounded full order interval of a proper homogeneous cone $K$. Here proper means closed, convex, pointed, full-dimensional, and $x<y$ means $y-x$ is interior. Homogeneity means the linear automorphism group acts transitively on the interior. Keep a directed edge for every strict comparison, including those implied by transitivity. Write $G_n(K)$ for the resulting graph. Its law is independent of the interval.

**Theorem.** Fix $D\ge3$ and let $K$ be inequivalent by linear coordinates to the Lorentz cone $L_D$ in the same dimension. There are permutation-invariant properties $\mathcal A_n$ increasing under addition of directed edges with
$$
 \Pr\{G_n(L_D)\in\mathcal A_n\}\to1,\qquad
 \Pr\{G_n(K)\in\mathcal A_n\}\to0 .
$$
Consequently in any coupling of the two orders the probability that the first is a subgraph of the second under any relabelling tends to zero. In the opposite direction the edge fractions alone prevent inclusion with high probability by the strict comparison gap of height.md and the law of large numbers. This result addresses the directed graph, not an undirected graph with its orientation forgotten.

The property expresses the existence of many sites admitting simultaneous evidence of both long past and long future, close to a set of markers on a single central path. The markers are recognized by comparison counts. There is no need to supply coordinates to perform the test. Treating the indicator of this property as a cost reverses the comparison of mean pair costs. It is an intentionally constructed cost and is not the number of rounds of a full computation.

## 2. A volume bound for central regions

Write $W=(0,e)$ with $e$ interior, $V(y)=|(0,y)|$ and $T(y)=(V(y)/V(e))^{1/D}$, extending by zero to cone boundary points. These volumes are continuous by dominated convergence, since the boundary of a convex body is null and intervals in bounded endpoint neighborhoods are uniformly bounded by pointedness. A boundary interval lies in a supporting plane. Superadditivity of $T$ follows by applying Brunn–Minkowski [1] to the Minkowski sum of the two closed intervals, which is contained in the interval of their sum. Positive homogeneity implies concavity. For $0<y<e$,
$$
 T(y)+T(e-y)\le 1
$$
with equality only for $y=te$ on the central segment. Indeed equality requires homothetic intervals by the equality case of Brunn–Minkowski. Their unique least and greatest points under the closed cone order are the endpoints, forcing zero translation and proportional displacements.

The homogeneous cone representation used in height.md makes $T$ smooth in the interior, by its formula in terms of positive triangular coordinates. Put $\ell=dT_e$. Then $T(y)\le \ell(y)$ on $K$ by concavity and $\ell(e)=1$ by homogeneity. Also $\ell(u)>0$ for every $u\in K\setminus\{0\}$, since the interval for $e+u$ strictly contains the interval for $e$ with positive extra volume. Indeed points $(1-\delta)e+u$ for small $\delta>0$ are in the former and outside the closure of the latter by pointedness.

Write $y=t e+z$ with $t=\ell(y)$ and $z\in\ker\ell$. Define $h(z)=\min\{a:ae+z\in K\}$. This continuous sublinear function is positive away from zero, because $e$ is interior and $\ell$ is strictly positive on nonzero cone directions. Use the two bodies in dimension $d=D-1$
$$
 B=\{z:\max(h(z),h(-z))\le1\},\qquad
 C=\{z:h(z)+h(-z)\le1\}.
$$
In these coordinates $W$ has fibers $h(z)<t<1-h(-z)$. Its volume in the product measure $dt\,dz$ is $|C|/D$, by integrating the positive part of $1-h(z)-h(-z)$ in homothetic layers. The coordinate Jacobian cancels from volume fractions. A tube $t\in I$, $z\in rB$ well inside the window therefore has probability
$$
 c_K |I|r^d,\qquad c_K=D|B|/|C|\le D\,2^d .
$$
The bound follows from $B\subseteq2C$, with equality precisely when $h$ is even. Equality of volume gives equality of the closed bodies. Homogeneity in each direction then gives $\max(h(z),h(-z))=(h(z)+h(-z))/2$.

For $L_D$ choose $e=(1,0)$ and $T(t,z)=\sqrt{t^2-\|z\|^2}$ by boosts and scaling. Then $h$ is the Euclidean norm, so $c_L=D2^d$. Every other homogeneous cone has $c_K<c_L$. To verify strictness, use the triangular model [2] as in height.md with the identity for $e$. Rank two gives exactly a Lorentz cone. In rank at least three the diagonal subspace has the coordinatewise order, and on positive diagonal entries $y_i$ the volume ratio is $\prod_i y_i^{d_i}$ with all $d_i>0$, $\sum_i d_i=D$. Thus $\ell$ on the diagonal has weights $w_i=d_i/D$. Choose $i$ with $w_i<1/2$, and take a diagonal $z$ with entry $1$ there and entries $-w_i/(1-w_i)$ elsewhere. Then $\ell(z)=0$ but $h(z)=w_i/(1-w_i)<1=h(-z)$. This proves strictness.

## 3. A test with increasing edge requirements

Put $I=[1/4,3/4]$. Choose a small fixed $r>0$ and set $\delta=r^2$. Use a finite grid $t_j$ in $I$ whose $\delta$-neighborhoods cover $I$. Require $r<1/8$. For a sampled site $v$ let $p(v),f(v)$ be the $D$th roots of the fractions of all $n$ sites strictly preceding and succeeding $v$, respectively. A marker at level $s$ is any site satisfying
$$
 p(v)\ge s-\eta,\qquad f(v)\ge1-s-\eta
$$
for a small constant $\eta>0$ chosen below. A site $v$ is a witness if for at least one grid index $j$ it satisfies both of the following.

1. There is a marker at $t_j-r$ strictly preceding $v$ and a marker at $t_j+r$ strictly succeeding $v$.
2. Its own counts satisfy $p(v)\ge t_j-6\delta$ and $f(v)\ge1-t_j-6\delta$.

Count each witness once. The event $\mathcal A_n$ requires that the fraction of witnesses exceed a fixed threshold $\theta$. All requirements are preserved under adding directed edges, and none refers to the site labels.

**Uniform control of the counts.** Conditional on each sampled position $y$, the two counts separately have binomial laws with $n-1$ trials and probabilities $T(y)^D,T(e-y)^D$. A binomial exponential tail bound and a union bound over sites imply that for every fixed tolerance the empirical roots are simultaneously within tolerance of $T(y),T(e-y)$ with probability tending to one. The factor $(n-1)/n$ and the continuous root do not affect this conclusion.

**Lorentz lower bound.** Every site with $t\in I$ and $\|z\|\le r-2\delta$ has a $t_j$ within $\delta$. Its true past and future roots are at least $t_j-5\delta$ and $1-t_j-5\delta$ since $t-\sqrt{t^2-\|z\|^2}\le\|z\|^2/t$ and likewise for $1-t$. The site is strictly between the corresponding central markers $(t_j\pm r)e$ with a margin at least $\delta$ in coordinate time minus spatial distance. For any fixed positive $\eta$ the finitely many markers can be realized simultaneously in small open neighborhoods of the central positions. Indeed each neighborhood can preserve both the comparison margins and the two count thresholds with strict slack, by continuity. Independent sampling supplies sites in all the neighborhoods with probability tending to one. Uniform count control gives the witness requirements throughout this tube. By the law of large numbers the fraction of witnesses is at least
$$
 c_L |I| (r-2\delta)^d-o_{\mathbb P}(1).
$$

**Competing upper bound.** In $K$, for each of the finitely many required levels $s$, the only point on the closed window with $T(y)\ge s,T(e-y)\ge1-s$ is $se$ by Section 2. Hence by compactness we can choose $\eta>0$ so small that points satisfying these two inequalities with slack $2\eta$ lie between $(s-\delta)e$ and $(s+\delta)e$ in the strict order. Take the smallest such $\eta$ over the finite grid. On the uniform count event, a witness must therefore satisfy
$$
 (t_j-r-\delta)e<y<(t_j+r+\delta)e
$$
for some $j$. Its own thresholds and $T\le\ell$ give $|t-t_j|\le7\delta$ for count error below $\delta$. Thus $\max(h(z),h(-z))\le r+8\delta$. The fraction of witnesses is at most
$$
 c_K (|I|+14\delta)(r+8\delta)^d+o_{\mathbb P}(1)
$$
by the law of large numbers for this deterministic enlarged tube.

Take $r$ sufficiently small that the displayed lower constant exceeds the upper one. This is possible since $\delta=r^2$ and $c_L>c_K$. Then choose $\theta$ strictly between the constants. This completes the proof.

## 4. Interpretation and sources

The separation shows why simultaneous stochastic domination of all directed dependency patterns is too strong a goal. It leaves open the narrower conjecture about the longest chain. In particular this argument cannot reverse or prove the finite height inequalities outside the ranges of height.md.

[1] R. J. Gardner, [The Brunn–Minkowski inequality](https://doi.org/10.1090/S0273-0979-02-00941-2), Bulletin of the American Mathematical Society 39 (2002), pp. 355–405. The only input here is the convex-body inequality with its homothety equality case.

[2] G. Garrigós and C. Nana, [Hilbert-type inequalities in homogeneous cones](https://webs.um.es/gustavo.garrigos/papers/GarrigosNana_HilbertIntegrals_revised_october2020.pdf), §§2.1–2.2, for Vinberg's triangular representation and its determinant formula. The tube test is offered for independent review.
