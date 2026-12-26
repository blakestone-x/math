# Third independent investigation of global convex approximation

26 December 2026. I first examined the statement for \(g\le f=\|x^+\|_2\), finding the same coordinate obstruction independently. After receiving the strengthened proposal I checked the pointwise Taylor argument and developed two extensions. One is a finite-cotype reduction. The other is a positive answer for all subspaces of \(c_0(\Gamma)\). Both have consequences for approximation of unbounded convex sets. I distinguish known structural inputs from the application to global approximation below.

## The obstruction and exact quantifiers

On \(\ell_p\), \(1<p<\infty\), a global convex minorant of \(f(x)+C\), \(f(x)=\|x^+\|_p\), is coordinatewise nondecreasing. Indeed \(t\mapsto g(x-tv)\) is bounded above on the positive half-line for each \(v\ge0\), so it is nonincreasing. In fact \(g(x+h)-g(x)\le f(h)\) by applying convexity to \(x+h=(1-t)x+t(x+h/t)\) and taking \(t\downarrow0\).

In my initial \(C^2\) proof, \(D_i g(x)\ge0\) and \(D_i g(x)\to0\). Taylor for \(D_i g(x-he_i)\ge0\) at \(x\) with uniform remainder in direction gives \(D^2_{ii}g(x)\to0\), using nonnegativity from convexity. One can consequently walk out to the positive sphere by arbitrarily late small positive coordinate steps costing \(\eta h^2\) per step. The stronger proposed argument below avoids continuity of the derivatives altogether.

Assume \(g\) continuous and convex, nondecreasing in the positive cone, and admitting an order-\(p\) Taylor expansion at each positive point of norm below \(R\). The expansion uses a continuous polynomial of degree at most \(\lfloor p\rfloor\) and remainder \(o(\|h\|^p)\) at the point, uniformly over directions. The convention agrees with \(T^p\)-smoothness in Gonzalo, Jaramillo and Troyanski, J. Convex Analysis 14 (2007), pp. 249–250. For any \(\eta>0\) order the closed positive radius-\(R\) ball by
\[
  x\preceq y\quad\Longleftrightarrow\quad x\le y,\qquad
        g(y)-g(x)\le \eta(\|y\|^p-\|x\|^p).
\]
This is a closed transitive order. Starting at zero, choose \(x_{n+1}\succeq x_n\) with \(p\)-th norm power within \(1/(n+1)\) of the supremum above \(x_n\). The inequality \(\|y-x\|^p\le \|y\|^p-\|x\|^p\) gives Cauchy convergence. The limit \(x\) is above each \(x_n\) and is maximal since any successor would have no larger norm.

If \(\|x\|<R\), then \(0\le g(x)-g(x-he_i)\le hDg(x)[e_i]\to0\) for each \(h>0\), by convexity and duality. The coefficient vectors of the Taylor polynomial at \(e_i\) lie in a bounded finite-dimensional set, so pass to a convergent subsequence. Evaluating the expansion at \(-he_i\) shows the limiting polynomial with constant removed is \(o(h^p)\) at zero. All its coefficients vanish, including degree \(p\) when \(p\) is integral. It follows for any sufficiently small fixed positive \(h\), chosen before \(i\), that a sufficiently late \(i\) gives
\[
    g(x+he_i)-g(x)\le \eta h^p\le
               \eta(\|x+he_i\|^p-\|x\|^p).
\]
Here also take \(h<R-\|x\|\). The step need not use a zero coordinate. This contradicts maximality. Thus \(\inf_{x\ge0,\ \|x\|=R}g(x)=g(0)\). There is no assertion that the infimum is attained. For a global minorant of \(f\) the supremal deficit on the ball is at least \(R-g(0)\ge R\), and the zero minorant attains the lower bound \(R\). For an open ball take smaller radii. A finite two-sided uniform error on all of \(X\) is impossible by letting \(R\to\infty\). This validates the stronger pointwise Taylor proof for all \(p>1\).

For an isomorphic copy \(J:\ell_p\longrightarrow X\), no projection onto the copy is needed. Extend \(f\circ J^{-1}\) by the infimum of \(f(z)+L\|x-Jz\|\) over \(z\in\ell_p\), where \(L\ge\|J^{-1}\|\). This convex \(L\)-Lipschitz function agrees on the copy. Any sufficiently good global smooth minorant on \(J(B_{\ell_p})\), or a two-sided global approximant, restricts to the forbidden function.

## Structural reduction in finite cotype

For any infinite-dimensional real Banach space \(X\) of cotype \(q<\infty\), the global Lipschitz-convex approximation property fails at order \(\lceil q\rceil\) and higher. Indeed, if even the norm has a convex \(C^{\lceil q\rceil}\) global minorant within \(1/4\) on the closed unit ball, a bump of that smoothness exists. The minorant is nonpositive at zero and at least \(3/4\) on the sphere. Convexity ensures the latter lower bound outside the ball. Compose with a scalar smooth cutoff to get \(F(0)=1\), with \(F=0\) at norm at least one. A two-sided approximation to the norm within \(1/8\) globally yields such a minorant by shifting. Alternatively an equivalent norm of class \(C^{\lceil q\rceil}\) off zero gives this bump immediately. The next reduction gives a copy of \(\ell_k\) for some even \(2\le k\le q\), which suffices by the preceding argument.

The geometric mechanism is classical, particularly Deville's theorem for \(C^\infty\) bumps and the sequence arguments of Gonzalo, Jaramillo and Troyanski. Here are details giving the precise finite-order form without an appeal to unseen hypotheses in the older literature.

For some constant \(K\) and every finite family of vectors, cotype gives
\[
   \sum_i\|v_i\|^q\le K^q\sup_{\epsilon_i=\pm1}
                                    \left\|\sum_i\epsilon_i v_i\right\|^q .
\]
This weaker inequality alone suffices. I claim a finite family of continuous homogeneous polynomials \(P_s\) of positive degrees at most \(\lfloor q\rfloor\) satisfies \(\max_s |P_s(u)|\ge c>0\) on the unit sphere.

Otherwise every finite such family can be made simultaneously arbitrarily small at a common unit vector. Fix \(\eta>0\) with \(\eta(1+K^q)<1\). Given \(v_i=h_i u_i\), \(i<j\), let \(V\) be the set of their finitely many signed sums. Seek a scalar \(0<h\le1\) and unit vector \(u\) such that
\[
     |F(x\pm hu)-F(x)|\le\eta h^q\qquad(x\in V).
\]
For every sufficiently small \(h\) this is possible by Taylor at those vertices and simultaneous smallness of their homogeneous Taylor terms of degrees \(1,\ldots,\lfloor q\rfloor\). Choose \(h_j\) at least half the supremum of admissible values and set \(v_j=h_j u_j\). Inductively all partial signed sums stay in the unit ball. Indeed the previous sums being there gives \(\sum_{i<j}h_i^q\le K^q\), so \(F\) at each new vertex is at least \(1-\eta(K^q+1)>0\). Hence \(h_j\to0\).

On the other hand the set of all partial signed sums is relatively compact. Otherwise there would be disjoint finite successive signed blocks \(z_j\) of the \(v_i\) with norms bounded below by a positive constant. In detail, uniform smallness of all signed tails would give total boundedness by truncation to finite initial segments. Its failure gives such blocks inductively. Every finite signed sum of the \(z_j\) has norm at most one by convexity, averaging signs at unused indices. This contradicts the cotype inequality. On the compact closure of the vertices, the Taylor remainders through degree \(\lfloor q\rfloor\) are \(o(h^q)\) uniformly. For integer \(q\) use uniform small oscillation of \(D^qF\) near the compact set by a finite cover, and otherwise use local boundedness of \(D^{\lceil q\rceil}F\) there. Thus a common positive step threshold works throughout, contradicting \(h_j\to0\). This proves the claim. This proof uses continuity through order \(\lceil q\rceil\) on the bump.

Take \(k\) minimal as an upper degree in such a family. It is at least two by infinite dimensionality. Choose unit \(x_i\) recursively so that all coefficients of \(t^j\), \(1\le j<k\), in \(P_s(y+t x_i)\) have absolute value below \(\varepsilon_i\) for all \(s\) and all \(y\) in the unit ball of the previously chosen span. Indeed for each fixed \(y\) these coefficients as functions of \(x_i\) are continuous homogeneous polynomials of degrees \(j\), so minimality applies to finite nets in that compact ball. Uniform continuity in \(y\) on bounded sets uniformly for unit \(x_i\) follows by multilinearity. Also make \(|x_\ell^*(x_i)|<\varepsilon_i\) for a chosen norming functional of each earlier \(x_\ell\), using additional linear polynomials. Let all \(\varepsilon_i\) be positive with sufficiently small sum depending on the fixed family and \(c\).

Normalize arbitrary nonzero finite coefficient lists \(a_i\) so that the maximum norm of partial sums is one, giving \(|a_i|\le2\). At each step all lower-degree changes cost at most \(C\varepsilon_i\) and the degree-\(k\) term at most \(C|a_i|^k\). Telescoping to a maximizing partial sum yields
\[
   c\le C\sum_i\varepsilon_i+C\sum_i|a_i|^k.
\]
By homogeneity, all partial sums have norm \(\le C'\|a\|_k\) with fixed \(C'\) once \(\sum\varepsilon_i\) is small enough. This estimate holds also on subsequences by filling in zero coefficients.

The odd-degree exclusion proposed in follow-up is valid. Pass to a subsequence on which every \(P_s(x_i)\) converges. Polynomials of degrees less than \(k\) have limits zero by using \(y=0\) in the construction. For \(i<j\) tending to infinity,
\[
 P_s(x_i-x_j)=P_s(x_i)+(-1)^k\mathbf1_{\{\deg P_s=k\}}P_s(x_j)
                                  +O(\varepsilon_j).
\]
If \(k\) were odd all these expressions would tend to zero. Yet \(\|x_i-x_j\|\ge1-\varepsilon_j\) by the norming functionals. Normalizing to the sphere contradicts the finite-family lower bound. Thus \(k\) is even. Some fixed degree-\(k\) member \(Q\), changing its sign if needed, has \(Q(x_i)\ge c\) on a further subsequence by finiteness. For \(\|a\|_k=1\) every intermediate norm is at most \(C'\), so the same coefficient estimates by homogeneity in \(y\) give
\[
    Q\Big(\sum_i a_i x_i\Big)\ge
       \sum_i |a_i|^k Q(x_i)-C''\sum_i\varepsilon_i\ge c/2.
\]
Discard an initial segment if necessary to achieve the last inequality. Continuity of \(Q\) supplies the lower \(\ell_k\) estimate. Completeness now gives an isomorphic copy. The argument needs only simultaneous smallness on finite sets of vertices and finite-dimensional nets, and no shrinking or basis premise.

For the \(C^\infty\) property the classical stronger input of Deville also gives a necessary condition even outside finite cotype. A Banach space on which every Lipschitz convex function can be so approximated must be \(c_0\)-saturated. Indeed the property passes to closed subspaces by the same infimum extension. An infinite-dimensional closed subspace containing no \(c_0\) would admit a smooth bump by applying the property to its norm, hence contain \(\ell_{2k}\) by Deville. This is impossible. For finite smoothness the preceding finite-cotype statement is the one proved here.

## Positive result for subspaces of \(c_0(\Gamma)\)

Let \(\Gamma\) be any set. On \(X=c_0(\Gamma)\), every convex \(L\)-Lipschitz \(f:X\to\mathbb R\) is approximable uniformly from below, to arbitrary precision on the whole space, by globally convex \(C^\infty\) functions \(g\) with Lipschitz constant at most \(L\). Locally each \(g\) is a smooth function of finitely many continuous linear functionals. The corresponding suprema before smoothing are locally finite maxima of affine supports, with a small downshift depending on the slope. No density assumption on \(X\) is necessary. This also proves the property for isomorphic subspaces, with a possible norm-equivalence loss on the approximant's Lipschitz constant. Indeed extend the original Lipschitz convex function by infimal convolution as above and restrict the result. In the isometric case there is no Lipschitz loss.

Here is the proof with the simplification proposed in response. Write
\[
   K=\{(u,b):u\in\ell_1(\Gamma),\ \|u\|_1\le L,\quad
                       u(x)+b\le f(x)\text{ for every }x\in X\}.
\]
At each \(x\), support by a continuous linear functional gives \(f(x)=\max_{(u,b)\in K}(u(x)+b)\). This follows also by Hahn–Banach applied to the directional derivative. The set is closed in the product weak-star and ordinary topologies, with \(b\le f(0)\). We need no lower bound on \(b\).

**Countable projections.** For every finite \(D\subseteq\Gamma\) there is a countable \(C_D\supseteq D\) such that
\[
             (u,b)\in K\quad\Longrightarrow\quad
             (\mathbf1_{C_D}u,b)\in K .
\]
Indeed start at \(D\). At each stage choose countably many members of \(K\) whose projections onto the current countable coordinates and the intercept are dense in the indicated projected set in the product topology. This is possible by second countability. Enlarge the coordinate set by all their supports. Take the union over these countably many stages. For a given \((u,b)\), by approximating successively more coordinates and the intercept, a sequence of the chosen members converges pointwise on the union to the prescribed coordinates, vanishes off it, and has intercepts converging to \(b\). Bounded \(\ell_1\)-norm makes pointwise convergence weak-star convergence on \(c_0(\Gamma)\) by finite-coordinate approximation of each \(x\). This proves the claim. Fix an enumeration of each \(C_D\), allowing finite and empty lists.

**Selected affine forms.** Let \(\delta_n=2^{-n}\), \(n\ge1\). For every \(n,D\) consider pairs of \(K\) supported on \(C_D\) with \(|u_\gamma|\ge\delta_n\) for all \(\gamma\in D\). No converse restriction on the large coordinates is needed. Partition them into countably many cells of diameter at most \(\delta_n^2\) separately in the intercept, the scalar norm \(\|u\|_1\), and the first \(n\) listed coordinates in \(\ell_1\)-distance. Use a regular finite-dimensional mesh so any bounded intercept interval meets only finitely many cells for fixed \(n,D\). In each nonempty cell take a maximal family separated by at least \(\delta_n\) in slope norm. This family is countable by separability of \(\ell_1(C_D)\). Every pair in the cell has a representative within \(\delta_n\) in slope norm. Labels include \(n,D\), even if the same pair is selected more than once.

Given \(\eta>0\), define at the selected label \(i=(n,D,u,b)\)
\[
 h_i(x)=u(x)+b-\eta(\|u\|_1+1-\delta_n/4),
 \qquad e_i=\eta\delta_n/16,\qquad
 H(x)=\sup_i\big(h_i(x)-e_i\big).
\]
For every \(x\) and every \((u,b)\in K\),
\[
               H(x)>u(x)+b-\eta(\|u\|_1+1).                  \tag{1}
\]
Choose the fixed finite \(D\) consisting of the coordinates with \(u_\gamma\ne0\) and \(|x_\gamma|\ge \eta/2\). Project to \(v=\mathbf1_{C_D}u\). The loss in evaluation is at most \((\eta/2)\|u-v\|_1\), while the drop in the norm penalty is \(\eta\|u-v\|_1\). For every large \(n\) the projected pair belongs to the required group for \(n,D\). At a selected representative in its cell, the evaluation error is at most
\[
 \delta_n^2(1+\|x\|_\infty)+
            \delta_n\sup_{\gamma\in C_D\ \text{after the first }n}|x_\gamma|
                =o(\delta_n).
\]
Here the first summand includes the intercept and the supremum of the empty tail is taken as zero. The norm penalty error is at most \(\eta\delta_n^2\), and the gain in \(h_i-e_i\) against the full penalty is \(3\eta\delta_n/16\). This proves (1), including \(D=\varnothing\).

**Strict exclusion of escaping labels.** At each fixed \(x\), there are \(\sigma>0\) and a finite set of labels \(I_x\) such that \(h_i(x)\le H(x)-\sigma\) for \(i\notin I_x\). Otherwise choose distinct labels with \(h_i(x)\ge H(x)-o(1)\). Their intercepts stay bounded from below. Pass to a subsequence with \(b_i\to b\), \(\|u_i\|_1\to m\) and \(u_i\to u\) coordinatewise, by the countable union of the supports. Again \((u,b)\in K\), and \(m\ge\|u\|_1\). If \(n_i\to\infty\), (1) already contradicts the limiting inequality.

Otherwise keep \(n\) fixed, and write \(\delta=\delta_n\). If the finite sets \(D_i\) run through infinitely many choices, pass to a sequence with a new coordinate \(\gamma_i\in D_i\) at each step. This is possible because a finite union of previous sets has only finitely many subsets. Each new coordinate carries mass at least \(\delta\). Comparing with any fixed finite set of coordinates gives \(m\ge\|u\|_1+\delta\). If \(D\) is fixed, pass to one of the finitely many cells meeting the bounded intercept range. Then \(\|u_i-u_j\|_1\ge\delta\) for distinct labels there. Pointwise convergence and boundedness give
\[
          \|u_i-u\|_1-\|u_i\|_1\longrightarrow -\|u\|_1
\]
by dominated convergence with dominator \(|u_\gamma|\). Thus \(m\ge\|u\|_1+\delta/2\) by the triangle inequality. In both cases the mass loss strictly exceeds \(\delta/4\), so \(\lim h_i(x)<u(x)+b-\eta(\|u\|_1+1)<H(x)\), impossible. This proves the exclusion.

**Smooth convex selection.** Choose a smooth convex \(\phi\) zero for \(s\le0\), strictly increasing with positive derivative for \(s>0\), and \(\phi(1)=1\). One choice is a normalized double primitive of \(e^{-1/s}\) on the positive half-line. Define
\[
     g(x)=\min\left\{t\in\mathbb R:
               \sum_i\phi((h_i(x)-t)/e_i)\le1\right\},
\]
using the supremum of finite subsums. This gives a closed convex epigraph by ordinary finite sums and intersection. The upper bound \(\sup_i h_i(x)\le f(x)\) is feasible. Each single constraint gives the lower bound \(g(x)\ge H(x)\). The minimum exists by closedness and monotonicity, so the resulting function is finite and convex. The same slopes bounded by \(L\) also give the Lipschitz bound by shifting any feasible height by \(L\|x-y\|\). At \((x,g(x))\), the strict exclusion and uniform Lipschitz bounds ensure all but finitely many summands vanish throughout a neighborhood. Thus the constraint is an equality there at the solution, and its derivative in \(t\) is strictly negative. The implicit function theorem gives the promised local \(C^\infty\) representation. Finally
\[
        f(x)-\eta(L+1)<H(x)\le g(x)\le f(x)
\]
by (1) at an attaining support. The choice \(\eta<\varepsilon/(L+1)\) completes the proof.

This proves both approximation properties for globally Lipschitz convex functions on these spaces. Theorem 1.2 of Azagra–Mudarra then gives global uniform convex \(C^\infty\) approximation of arbitrary continuous convex functions on any open convex subset. The passage to subspaces uses extension of Lipschitz data before that last theorem. No smooth approximation of the extension map itself is needed.

## Hausdorff approximation of unbounded convex sets

**The negative orthant.** Put \(C=-\ell_p^+\), \(f(x)=\operatorname{dist}(x,C)=\|x^+\|_p\). There is no closed convex set \(D\) with nonempty interior and \(C^{\lceil p\rceil}\) boundary at finite Hausdorff distance from \(C\), even if the sets are not nested. Here smooth boundary means a regular Fréchet hypersurface, so there is a local defining function with nonzero derivative. The same obstruction applies if the target is \(C\) enlarged by any fixed positive-radius closed ball, giving a target with nonempty interior.

Indeed \(D+C\subseteq D\). For \(c\in C\), choose \(d_n\in D\) at uniformly bounded distances from \(nc\). For each \(d\in D\), the convex combinations \((1-1/n)d+d_n/n\in D\) converge to \(d+c\). Choose \(x_0\in\operatorname{int}D\). Then \(V=D-x_0\) contains a ball of radius \(r>0\) about zero and hence \(C+rB\) (take the closed ball inside \(V\)). The finite Hausdorff distance also gives \(V\subseteq\{x:f(x)\le M\}\) for a finite \(M>0\). Its possibly degenerate Minkowski gauge \(P(x)=\inf\{t>0:x\in tV\}\) is finite continuous sublinear and satisfies
\[
           \frac{f(x)}M\le P(x)\le\frac{f(x)}r .
\]
For the upper bound one may explicitly decompose \(x\) into its nonpositive and positive parts. For \(P(x)>0\), \(y=x/P(x)\) lies on \(\partial V\), by closedness and the definition of infimum. A supporting functional \(\ell\ne0\) at \(y\) satisfies \(\ell(y)\ge r\|\ell\|>0\), and annihilates the tangent hyperplane by differentiation along boundary curves. Thus the derivative of a regular defining function there is a nonzero multiple of \(\ell\). The equation for membership of \(z/t\) in that local boundary has nonzero \(t\)-derivative at \((x,P(x))\). The implicit function theorem and continuity of the gauge give \(P\in C^{\lceil p\rceil}\) on \(\{P>0\}\).

Finally \(P(x+c)\le P(x)\) for \(c\in C\) by sublinearity and \(P(c)=0\). On the tail coordinates \(g(z)=P(e_1+z)\) is a globally \(C^{\lceil p\rceil}\) convex coordinatewise nondecreasing function because \(f(e_1+z)\ge1\). On the positive radius-\(R\) sphere it is at least \(R/M\), contradicting the proven infimum \(g(0)\) as \(R\) grows. This gauge proof needs only monotonicity and Taylor smoothness of the slice.

**Epigraph version.** For the cone \(C_f=\{(x,t):t\ge f(x)\}\subset\ell_p\times\mathbb R\), the same recession argument forces any closed convex \(D\) at finite Hausdorff distance to contain \(D+C_f\). Each vertical fiber is a nonempty upper ray with finite lower endpoint by the Hausdorff bound and the Lipschitz property. Its lower graph \(g\) is a finite convex function satisfying \(g(x+h)-g(x)\le f(h)\) by recession, hence Lipschitz. For product maximum distance at most \(d\), approximation in either direction and the Lipschitz estimates give \(|g-f|\le2d\). A regular smooth boundary is transverse to the vertical since the positive vertical direction is interior to the recession cone and any nonzero supporting functional must be strictly negative on it. The implicit function theorem would make \(g\) smooth, impossible. This version starts with a solid closed convex cone.

**Positive result.** For every nonempty proper closed convex set \(A\) in a subspace of \(c_0(\Gamma)\), including an unbounded set with empty interior, take a smooth convex global minorant \(g\) of the 1-Lipschitz distance to \(A\) of uniform error below \(\varepsilon\). Then
\[
       A\subseteq\{g<\varepsilon\},\qquad
       D=\{g\le\varepsilon\}\subseteq\{x:\operatorname{dist}(x,A)<2\varepsilon\}.
\]
The distance is unbounded since a point outside the closed convex set can be strictly separated from it. Therefore \(D\) is proper. At every point of \(g=\varepsilon\) the derivative is nonzero since a critical point of a differentiable convex function would minimize it and \(g\le0\) on \(A\). This gives a \(C^\infty\) boundary and Hausdorff error at most \(2\varepsilon\).

### Further observation on unbounded sets

The positive assertion can be made from the inside whenever the target has an interior ball and admits a uniformly bounded inward displacement of its boundary. In particular a closed solid convex cone \(A\) contains \(A+\lambda e+\lambda r B\) if \(e+rB\subset A\). Take an outer approximant \(D\) as above with \(2\varepsilon<\lambda r\) and translate it by \(\lambda e\). Then \(D+\lambda e\subset\operatorname{int} A\), while \(\operatorname{dist}(a,D+\lambda e)\le\lambda\|e\|\) for \(a\in A\), since \(A\subset D\). Thus solid cones in subspaces of \(c_0(\Gamma)\) can be approximated arbitrarily closely from either side by globally smooth convex bodies. In Hilbert space the epigraph cone above cannot be so approximated from either side even with arbitrarily large finite error.

## Real-analytic upgrade and exact separability threshold

There is a further consequence of the gap in the positive proof. On every **separable** subspace of \(c_0(\Gamma)\), continuous convex functions on arbitrary open convex domains admit global uniform **real-analytic convex** approximants from below. For nonseparable closed subspaces even the norm on the whole space cannot be so approximated. Thus separability is necessary and sufficient for the analytic version on closed subspaces of \(c_0(\Gamma)\).

For the Lipschitz case on the whole space, enumerate the labels in the preceding proof when \(\Gamma\) is countable. In the general formulation use the functions \(h_i\), the parameter \(\eta=\varepsilon/2\), the supremum \(G\), and the gap of positive.tex lines 89–179. When \(X\) is separable, one may assume \(\Gamma\) countable by taking the union of the supports of a countable dense subset. The selection in positive.tex has only countably many labels in this case. There are countably many cells, and a separable slope space is covered by countably many balls of radius \(\delta/3\) at each fixed level. Only finitely many selected slopes per cell lie in each ball by the packing assertion. One can also simply retain the labels winning somewhere on a countable dense set, since the gap gives local finiteness of all possible winners. The same supremum results.

For these labels replace the implicit smooth maximum by
\[
             \sum_{i\ge1}\exp\{\lambda_i(h_i(x)-t)\}=1,\qquad
                         \lambda_i=4i/\eta .                       \tag{2}
\]
A finite set uses the corresponding finite sum. At \(G(x)\) the series converges by the gap, with value at least one by attainment. At \(G(x)+\eta/2\) it is less than one by \(\sum_{i\ge1}e^{-2i}<1\). The unique root \(g(x)\) satisfies \(f(x)-\varepsilon\le g(x)\le f(x)\) by the bracket in positive.tex. The epigraph is the convex sublevel set at one of the sum, interpreted as a supremum over finite partial sums on all real arguments. The gap provides a neighborhood \(V\) of \(x\) and a number \(\sigma>0\) for which \(h_i(y)\le G(x)-\sigma\) for all sufficiently large \(i\) and all \(y\in V\). Complexify the real affine forms. Since \(\Re h_i(z)=h_i(\Re z)\), in the region \(\Re z\in V,\ \Re t>G(x)-\sigma/2\) all large terms are bounded by \(\exp(-\lambda_i\sigma/2)\). Thus the series is holomorphic near \((x,g(x))\) even with unbounded slopes. Its derivative in \(t\) is strictly negative at the root. The implicit function theorem and uniqueness give real analyticity. A common Lipschitz bound is preserved by shifting every feasible height by the bound times distance between arguments. In general the formula uses infinite averages, so the finite convex combinations of the original slope constraint and local finite-variable property should only be claimed for the smooth selection.

Conversely every nonseparable closed \(X\subseteq c_0(\Gamma)\) contains an uncountable family of disjointly supported unit vectors. For any countable \(D\), apply the countable projection argument above to the weak-star closed bounded set \(X^\perp\cap B_{\ell_1(\Gamma)}\), starting with \(D\). It gives a countable \(C\supseteq D\) such that \(\mathbf1_C X\subseteq X\), by taking annihilators. Since \(X\) is nonseparable, some \(x\in X\) has nonzero tail outside \(C\), and its normalized tail belongs to \(X\). Recursion through the countable ordinals gives the desired family \(x_\alpha\).

Every continuous homogeneous polynomial \(Q\) of positive degree \(k\) on \(X\) has \(Q(x_\alpha)\ne0\) at most countably often. Indeed on any finite index set choose phases whose \(k\)-th powers align those scalar values, multiply each phase independently by a uniform \(k\)-th root of unity, and evaluate the complexified polynomial on the corresponding linear combination of the \(x_\alpha\). The expectation equals the sum of the absolute values, all mixed monomials averaging to zero. The inputs are uniformly bounded by disjoint support, for instance by two in the complexification norm given by the sum of the real and imaginary norms. Thus the sum over any finite set is bounded independently of its size. For a real-analytic \(g\) on \(X\), choose one \(\alpha\) outside the countable exceptional sets for the positive-degree Taylor polynomials at zero. Then \(t\mapsto g(tx_\alpha)\) is constant near zero and hence constant on the entire real line. This precludes finite uniform error for the norm and also any globally dominated minorant within \(1/2\) on the unit ball. The same conclusions hold for spaces isomorphic to closed subspaces by pullback.

On separable subspaces the positive Hausdorff approximation above can consequently require real-analytic boundaries. The analytic construction gives no claim of strict convexity or approximation of derivatives.

## Literature and priority checks, 26 December 2026

**The open questions.** I read the published text of D. Azagra and C. Mudarra, [Global approximation of convex functions by differentiable convex functions on Banach spaces](https://journalofconvexanalysis.com/articles/jca22062/jca22062.pdf), J. Convex Anal. 22 (2015), 1197–1205, doi 10.68381/jca22062. Open Problems 1.4 and 1.5 on pp. 1199–1200 ask for global smooth approximation on Hilbert space and on a space admitting an equivalent smooth norm, first with global uniform error, then with prescribed error on a bounded convex subset and a global lower approximation. The function is Lipschitz convex. Both already appear in [arXiv:1411.0471v1](https://arxiv.org/abs/1411.0471v1), p. 3, November 2014. Theorem 1.1 gives a positive result with one continuous derivative for spaces with LUR-renormable dual, and Theorem 1.2 passes from the Lipschitz problem to continuous convex functions on open convex sets. Page 1198 distinguishes the old bounded-set approximation from the globally dominated problem. A direct antecedent is D. Azagra, [Global and fine approximation of convex functions](https://arxiv.org/abs/1201.4760v6), p. 4 after Corollary 3, asking explicitly about two continuous derivatives on Hilbert space with the hypothesis of boundedness on bounded sets. Journal version Proc. London Math. Soc. 107 (2013), 799–824, doi 10.1112/plms/pds099. The orthant example meets the stronger Lipschitz assumption.

**Structural results and separating polynomials.** The relevant geometric implications of high smoothness are established literature. I checked the following.

* R. Deville, Geometrical implications of the existence of very smooth bump functions in Banach spaces, Israel J. Math. **67** (1989), 1–22, doi 10.1007/BF02764895. The volume is 67. I verified the statement on infinite-dimensional spaces without a copy of \(c_0\), even-power sequence subspaces and cotype via [H. König's review, Zbl 0691.46009](https://zbmath.org/0691.46009) and the explicit secondary citation on p. 2 of Dantas, Hájek and Russo, [Smooth and polyhedral norms via fundamental biorthogonal systems](https://arxiv.org/abs/2201.03379v2). I did not obtain the primary Springer text.
* M. González and R. Gonzalo, Banach spaces admitting a separating polynomial and \(L_P\) spaces, Monatsh. Math. 135 (2002), 97–113, doi 10.1007/s006050200009. [C. G. Lascarides's review, Zbl 1012.46053](https://zbmath.org/1012.46053) reports the stronger sequential conclusion that each seminormalized weakly null sequence in a space admitting a separating polynomial has a subsequence equivalent to the basis of an even-power sequence space. Finitely many jointly separating polynomials give a single separating polynomial by taking a sum of squares, at some expense in degree. This is a particularly relevant precedent for the elementary sequence extraction.
* R. Gonzalo, J. A. Jaramillo and S. L. Troyanski, [High order smoothness and asymptotic structure in Banach spaces](https://journalofconvexanalysis.com/articles/jca14018/jca14018.pdf), J. Convex Anal. 14 (2007), 249–269. Pages 249–250 distinguish pointwise \(T^p\) and uniform \(U^p\). Proposition 3.8, pp. 257–258, uses minimal degrees and sequence estimates to deduce weak sequential continuity of polynomials of degree below \(p\) under uniform \(U^p\) smoothness and exclusion of copies of \(\ell_k\) for even \(k<p\). Corollary 4.13, p. 263, obtains a separating polynomial of degree at most \(p\) under \(T^p\), the RNP and power type \(p\) of the modulus of asymptotic pointwise convexity. See also Deville, Gonzalo and Jaramillo, [Renormings of \(L_p(L_q)\)](https://arxiv.org/abs/math/9804002), Theorem 1.1 on \(T^p\) with a uniformly convex norm of power type \(p\). Keep priority claims about the obstruction to approximation separate from the geometric inputs.

**Smooth norms and bounded approximation.** P. Hájek and J. Talponen, [Smooth approximations of norms in separable Banach spaces](https://arxiv.org/abs/1105.6046v2), Q. J. Math. 65 (2014), 957–969, Theorem 2.8 and Corollary 2.9, give smooth renorming and approximation on bounded sets. Their equations (6)–(9) are precedents for an implicit sum of smooth cutoff functions. R. Deville, V. P. Fonf and P. Hájek, Analytic and polyhedral approximation of convex bodies in separable polyhedral Banach spaces, Israel J. Math. 105 (1998), 139–154, doi 10.1007/BF02780326, treat bounded convex bodies according to [Zbl 0920.46011](https://zbmath.org/0920.46011). See V. Bible and R. J. Smith, [Smooth and polyhedral approximation in Banach spaces](https://arxiv.org/abs/1509.00369v3), Theorems 1.7 and 2.5 on approximating norms including \(c_0(\Gamma)\), and Smith and Troyanski [arXiv:1804.05660](https://arxiv.org/abs/1804.05660) for weak-star boundaries. Uniform approximation of norms on the unit ball gives scale-dependent error by homogeneity. R. Fry, Analytic approximation on \(c_0\), J. Funct. Anal. 158 (1998), 509–520, and Wang [arXiv:2611.12181](https://arxiv.org/abs/2611.12181) concern approximation without a convexity requirement. I would avoid claiming the nonseparable analytic obstruction as new.

**Unbounded bodies and cones.** D. Azagra and J. Ferrera, Every closed convex set is the set of minimizers of some \(C^\infty\)-smooth convex function, Proc. Amer. Math. Soc. 130 (2002), 3687–3692, doi 10.1090/S0002-9939-02-06695-9, give such a function on separable Banach spaces and obtain Mosco approximation by smooth convex bodies. I checked the abstract metadata and [Zbl 1028.49003](https://zbmath.org/1028.49003). Their convergence is much weaker than finite Hausdorff error for unbounded sets. In fact if \(F\) is convex continuous and nonnegative with zero set the negative orthant, the recession argument gives \(F(x-v)\le F(x)\) whenever \(v\ge0\), by combining \(x\) with arbitrarily large negative multiples of \(v\). Thus for their smooth \(F\) every strictly positive sublevel contains positive vectors on spheres of arbitrarily large radii, giving infinite Hausdorff distance. The treatment of regular Minkowski functions where positive in Azagra and Mudarra, [Prescribing tangent hyperplanes to \(C^{1,1}\) and \(C^{1,\omega}\) convex hypersurfaces in Hilbert and superreflexive Banach spaces](https://arxiv.org/abs/1904.03641), §2, Definition 2.1, includes unbounded bodies. Geometric precedents in Euclidean space include Azagra and Stolyarov [arXiv:2204.07498](https://arxiv.org/abs/2204.07498), Theorems 1–2, and Dörfler and Löhne [arXiv:2401.09026](https://arxiv.org/abs/2401.09026) on polyhedral approximation. Samakhoana and Grimmer [arXiv:2508.06681v2](https://arxiv.org/abs/2508.06681v2), §§2–3, discuss quantitative Hausdorff trade-offs for convex sets including cones in finite-dimensional space with Lipschitz gradients or normals. That meaning of smoothness allows the critical \(C^{1,1}\) regularity.

**Scope of search.** I followed citation lists and related records for the above works, including Semantic Scholar, zbMATH, Crossref, publisher pages and targeted arXiv searches for variants of smooth convex approximation, positive cones, unbounded convex bodies, separating polynomials and renorming. Among additional leads, Shang (2019, doi 10.1016/j.jmaa.2019.05.041 and 2021, doi 10.1007/s10474-021-01146-6, Zbl 1488.46034) concerns Gâteaux differentiability, Cheng and Chen (doi 10.1016/j.jmaa.2005.04.030, Zbl 1109.49018) generic local affinity on dense open sets. I did not obtain the full text of Shang's 2025 paper doi 10.1007/s11401-025-0015-2. No earlier resolution of these precise global problems emerged from the sources checked. This is a bounded priority search, with some reliance on reviews and metadata, and does not certify worldwide originality.
