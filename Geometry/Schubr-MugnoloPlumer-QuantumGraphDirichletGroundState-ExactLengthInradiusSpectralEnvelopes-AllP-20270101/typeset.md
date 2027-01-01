# The exact upper Dirichlet ground-state envelope at fixed metric-graph length and inradius

Blake Stone — January 1, 2027

## Abstract

We determine the largest possible first Dirichlet \(p\)-Laplacian eigenvalue of any finite connected metric graph of total length \(L\) and Dirichlet inradius \(R\), for every \(1<p<\infty\). The maximum is attained by an explicit finite pumpkin chain whose integer layer multiplicities are uniquely prescribed by a scalar quadrature. A weighted Volterra operator controls the radial first eigenvalue. Its dual representation makes a convex relaxation of the integer multiplicities exact: pointwise optimization against the positive unique dual maximizer forces the relaxed optimizer to take reciprocal-integer values. We characterize all upper equality graphs. As \(L/R\to\infty\), the maximum satisfies
\[
\lambda_{\max}^{1/p}R=\frac1p\left(\log(L/R)+\log\log(L/R)\right)+O_p(1).
\]
For \(p=2\) this gives the exact finite-length/inradius upper envelope and the sharp second logarithmic term beyond the leading-order estimates of Schubr (2026). The complementary lower infimum, an endpoint-mass interval established by Kennedy in the linear case and by Schubr for all \(p\), is included as a fully attributed comparison, not a new result.

## 1. Setup, source context, and main statements

Let \(G\) be a finite compact connected metric graph with positive finite edge lengths and at least one edge. Let \(D\ne\varnothing\) be a set of Dirichlet vertices. At other vertices impose the natural continuity and nonlinear Kirchhoff flux conditions, counting both ends of a loop. Arbitrary designated \(D\) are allowed; the extremal constructions below can be realized with every Dirichlet vertex of degree one. Write
\[
L=|G|,\qquad \rho(x)=d_G(x,D),\qquad
R=\max_{x\in G}\rho(x)>0.
\]
Thus \(R\le L\). Fix \(1<p<\infty\) and \(q=p/(p-1)\). The first eigenvalue is the variational number
\[
\lambda_1^{(p)}(G;D)
=\inf_{0\ne u\in W_D^{1,p}(G)}
\frac{\int_G|u'|^p\,ds}{\int_G|u|^p\,ds}.
\tag{1}
\]
Here \(W_D^{1,p}(G)\) consists of continuous edgewise \(W^{1,p}\) functions vanishing on \(D\). The direct method and compactness on the finite collection of edges give a nonnegative minimizer; testing its Euler equation yields the usual \(p\)-Laplacian eigenproblem. The first eigenvalue is positive: for each point integrate its value along a shortest path to \(D\) and apply Hölder. We will use these elementary facts also for weighted intervals.

The literature on metric-graph eigenvalues is substantial. J. B. Kennedy, P. Kurasov, G. Malenová and D. Mugnolo, *On the spectral gap of a quantum graph*, Annales Henri Poincaré 17 (2016), 2439–2473, and subsequent work of Berkolaiko and collaborators study sharp spectral-gap and geometric bounds, and pumpkin-chain model graphs. For the first Dirichlet eigenvalue, D. Mugnolo and M. Plümer, *On torsional rigidity and ground-state energy of compact quantum graphs*, Calc. Var. PDE 62, 27 (2023), DOI [10.1007/s00526-022-02363-9](https://link.springer.com/article/10.1007/s00526-022-02363-9), give geometric bounds involving torsion and inradius. See also L. M. Del Pezzo and J. D. Rossi, *The first eigenvalue of the p-Laplacian on quantum graphs*, Anal. Math. Phys. 6 (2016), 365–391, for the nonlinear eigenproblem. Our argument uses the same classical variational setup and the preexisting pumpkin graph class as models. There is also an exact classical antecedent on the lower side: J. B. Kennedy, *A family of diameter-based eigenvalue bounds for quantum graphs*, arXiv:1807.08185v2 (2019), [actual PDF](https://arxiv.org/pdf/1807.08185), Theorem 1.1 and Proposition 1.4, Eqs. (1.4), (1.9), already imply our linear lower envelope by doubling across the Dirichlet set, and identify the same limiting star family. We give the direct all-p proof, while the principal new two-parameter spectral optimization is the exact upper envelope and its equality characterization.

**Direct prior on the lower side, all \(p\).** S. Schubr, *Sharp length–inradius bounds and heat-content stability on compact metric graphs*, Luminary Research Archive LO-2026-0163, edition 27 (25 December 2026), DOI [10.5281/zenodo.25646396](https://research.luminaryoddities.org/LO-2026-0163/v/27), [actual PDF](https://research.luminaryoddities.org/LO-2026-0163/v/27/files/sharp_length_inradius_bounds_heat_content_stability_compact_metric_graphs_ed27.pdf), Theorem 11.1 and Section 12, Eq. (65), gives exactly the full lower infimum, strictness for finite graphs when \(R<L\), same endpoint-mass model and limiting broom family, and the equivalent scalar equation for every \(1<p<\infty\). We located this exact prior during the final source comparison and checked its full statement and proof. There is no claim of novelty for the lower envelope or its proof here; Section 2 is retained for a self-contained comparison with the upper optimization. The new result is the complementary all-\(p\) exact upper maximum, its equality and asymptotics.

An especially close recent antecedent is S. Schubr, *Logarithmic eigenvalue bounds on metric graphs: sharp constants for diameter and inradius, and the order for mean distance*, edition 6, 25 December 2026, LO-2026-0215, DOI 10.5281/zenodo.25645541, [actual PDF](https://research.luminaryoddities.org/LO-2026-0215/v/6/files/logarithmic_eigenvalue_bounds_metric_graphs_ed6.pdf). Theorem 1.3, Eq. (6) gives for the linear Dirichlet problem
\[
\sqrt{\lambda_1}\,R\le \frac12(\Lambda+\log\Lambda),
\qquad \Lambda=\log(2e^3L/R),
\tag{2}
\]
and Theorem 1.4 gives asymptotic sharpness of the leading \(1/4\) coefficient for \(\lambda_1R^2\). Its exact and asymptotic bounds at a fixed number of graph edges and on the Kirchhoff spectral gap are distinct problems; we make no claim about those extrema. Our result below gives the exact finite \(L,R\) Dirichlet first-eigenvalue upper envelope and the second logarithmic term, for all \(p\).

Define
\[
I_p(a)=\int_0^a (1-x^p)^{-1/p}\,dx,\quad 0<a\le1.
\tag{3}
\]
For \(R<L\), choose the unique \(a\in(0,1)\) solving
\[
\frac{(1-a^p)^{(p-1)/p}}{a^{p-1}}
=(p-1)(L/R-1) I_p(a).
\tag{4}
\]
When \(R=L\), put \(a=1\). Define
\[
\lambda_-(L,R,p)=(p-1)\left(\frac{I_p(a)}R\right)^p.
\tag{5}
\]

For the upper envelope, define the strictly increasing thresholds
\[
b_0=0,\qquad b_k=
\left(\frac{k^{-q}-(k+1)^{-q}}{k^{-1}-(k+1)^{-1}}\right)^{-1/q},
\qquad k=1,2,\ldots
\tag{6}
\]
and write \(k(B)=k\) for \(b_{k-1}<B<b_k\). At the finitely or countably many endpoints its value is irrelevant. For \(b>0\) and \(0\le B<b\), set
\[
J_b(B)=\int_B^b k(y)^{-q}y^{q-1}\,dy,\quad
\mathcal A(b)=\int_0^b J_b(B)^{-1/q}\,dB,\quad
\mathcal C(b)=\int_0^b k(B)^{-1}J_b(B)^{-1/q}\,dB.
\tag{7}
\]
The integrals are finite, since at a finite positive \(b\) the integrand defining \(J_b\) is bounded above and below by positive constants on a neighborhood of \(b\) within \((0,b)\), and \(q>1\). For \(0<R<L\), choose the unique \(b>b_1\) satisfying
\[
\frac{\mathcal C(b)}{\mathcal A(b)}=\frac RL.
\tag{8}
\]
Existence and uniqueness are part of the proof below, not assumptions. Set
\[
\lambda_+(L,R,p)=p^{1-p}\left(\frac{\mathcal A(b)}{L}\right)^p
\tag{9}
\]
when \(R<L\); when \(R=L\), set \(\lambda_+=\lambda_-\).

**Theorem A (exact upper first-eigenvalue envelope, with the Kennedy–Schubr lower envelope for comparison).** Every graph above satisfies
\[
\boxed{\quad
\lambda_-(L,R,p)\le\lambda_1^{(p)}(G;D)\le\lambda_+(L,R,p).
\quad}
\tag{10}
\]
For \(L>R\), the lower bound is an infimum, not attained by a finite graph, and the upper bound is an attained maximum. Both remain sharp with Dirichlet conditions only at degree-one vertices. The upper-optimal distance multiplicity is unique up to null distance levels; all equality graphs are described in Section 6 by a normalized flux condition. For \(L=R\) the graph must be a Dirichlet–Neumann interval and both bounds coincide.

The lower model is the interval \([0,R]\) with a terminal point mass \(L-R\), meaning the variational denominator is
\(\int_0^R |u|^p+(L-R)|u(R)|^p\). The upper model is a finite chain of equal-length parallel bundles. Its layer multiplicities can be constructed from (7)–(8): run the remaining-length variable \(m\) from 0 to \(L\), with \(B\) defined by
\[
m=\frac{L}{\mathcal A(b)}\int_0^B J_b(y)^{-1/q}\,dy,\qquad
s(m)=k(B)^{-1}.
\tag{11}
\]
Convert \(m\) to distance from \(D\) by \(t=\int_m^L s(y)\,dy\). In that distance coordinate there are exactly \(1/s(m)\) parallel equal-length edges in each non-constant-endpoint layer interval.

**Theorem B (sharp logarithmic expansion).** For each fixed \(p\) as \(K=L/R\to\infty\),
\[
\lambda_-(L,R,p)\sim \frac{1}{L R^{p-1}},\qquad
\lambda_+(L,R,p)^{1/p}R
=\frac1p(\log K+\log\log K)+O_p(1).
\tag{12}
\]
For \(p=2\), the second term in the logarithmic upper bound is therefore sharp as well as the leading term of Schubr's Eq. (6).

## 2. Known lower bound: the Kennedy–Schubr endpoint-mass interval

Consider on \([0,R]\) the variational problem
\[
\Lambda=
\inf_{\substack{f\in W^{1,p}(0,R),\, f(0)=0\\ f\ne0}}
\frac{\int_0^R |f'|^p\,dt}
{\int_0^R |f|^p\,dt+(L-R)|f(R)|^p}.
\tag{13}
\]
Compactness of the one-dimensional Sobolev embedding into continuous functions and coercivity from the Dirichlet condition give a nonnegative minimizer. Its Euler equation and terminal flux condition are
\[
-(|f'|^{p-2}f')'=\Lambda f^{p-1},\qquad
 |f'(R)|^{p-2} f'(R)=\Lambda(L-R) f(R)^{p-1}.
\tag{14}
\]
The endpoint flux is nonnegative, and the equation makes the flux nonincreasing from left to right. Hence \(f\) is nondecreasing. Nontriviality yields \(f(R)>0\); integrating the equation back from the endpoint shows that the flux is positive on \([0,R)\), so \(f(t)>0\) for \(t>0\) and is strictly increasing before the endpoint.

The first integral of the equation is
\[
(p-1)|f'|^p+\Lambda f^p = \Lambda C^p
\tag{15}
\]
for some \(C>0\), obtained by multiplying by \(f'\) in the interior or via the absolutely continuous flux. Write \(a=f(R)/C\). Since the derivative is positive on the interior, separation of variables gives
\[
\Lambda^{1/p} R=(p-1)^{1/p} I_p(a).
\]
Inserting the endpoint flux in (14) yields exactly (4). Its left side decreases strictly from \(+\infty\) to 0 on \((0,1)\), and its right side increases strictly when \(L>R\). Thus it has exactly one solution then. If \(L=R\), the endpoint flux vanishes, so \(a=1\). This proves \(\Lambda=\lambda_-\) in (5).

Now take a nonnegative graph first eigenfunction \(u\) from (1), and a point where it attains its positive maximum \(M\). Choose a shortest path from a closest Dirichlet vertex to that point, of length \(r\le R\). It is a simple path, so its edge length measure is the ordinary interval measure. Restrict \(u\) to this path, denoting the resulting function by \(f\), with \(f(0)=0\), \(f(r)=M\). Extend it constantly by \(M\) to \([r,R]\). Then
\[
\int_G|u'|^p\ge\int_0^R|f'|^p,\qquad
\int_G |u|^p\le\int_0^r |f|^p+(L-r)M^p
=\int_0^R |f|^p+(L-R)|f(R)|^p.
\]
Taking the ratio proves \(\lambda_1^{(p)}\ge\Lambda\).

If \(L>R\), equality is impossible. For \(r<R\), the constant extension on a nonempty terminal interval cannot minimize (13), by (14) and strict monotonicity before the endpoint. For \(r=R\), equality of the denominator bounds requires \(u=M\) almost everywhere on the complement of the path, and there is positive edge length off the path because \(L>R\). Continuity and the finite graph subdivision yield an open off-path edge portion on which \(u\) is constant positive. This contradicts the edge eigen-equation \(-(|u'|^{p-2}u')'=\lambda_1^{(p)}u^{p-1}\) with \(\lambda_1^{(p)}>0\). This argument does not require that the graph first eigenfunction be positive on every component of \(G\setminus D\).

To see sharpness, take for increasing integers \(n\) a tree with stem length \(R-\varepsilon\) from its sole Dirichlet leaf to a branching vertex and \(n\) terminal Neumann edges of length \(\varepsilon=(L-R)/(n-1)\). For \(n\) sufficiently large this stem is positive; \(R\) and \(L\) are exactly the prescribed numbers. Take the minimizing function of (13), restrict it to the stem, and extend its value at the branching vertex constantly on each terminal edge. Its Rayleigh quotient converges to (13) because the stem grows to length \(R\), and the total terminal edge length \(n\varepsilon\to L-R\). This proves the lower infimum. For explicit attribution, in the linear case one can instead first identify all Dirichlet vertices to a common root (unchanged Dirichlet Rayleigh quotient), then glue two copies at that root. The doubled Kirchhoff graph has length \(2L\) and diameter exactly \(2R\): points in different copies at distance \(R\) from the root have mutual distance \(2R\), while all other distances are at most \(2R\) by a path through the root. Odd extension of a first Dirichlet eigenfunction is a mean-zero Kirchhoff Rayleigh test of the same quotient. Kennedy’s Theorem 1.1 and Proposition 1.4 then give the strict lower bound with secular equation \(\cos(\omega R)=\omega(L-R)\sin(\omega R)\), exactly (4) at \(p=2\), and his limiting star construction already gives sharpness. We do not claim a new linear lower constant. Finally, if \(L=R\), any shortest path from a point of distance \(R\) to \(D\) exhausts the whole graph length; by connectivity and positivity of edge lengths the graph must be an interval up to subdivision, with one Dirichlet endpoint only. Both extrema then equal (5).

## 3. Upper bound: exact weighted Volterra reduction

On each edge the distance to \(D\) is the minimum of two affine functions of slopes \(+1\) and \(-1\), one from each endpoint. Split each edge at its possible interior equality point. The resulting open subedges have distance derivative \(\pm1\). Orient them in the increasing-distance direction. For almost every \(t\in(0,R)\), let \(N(t)\) count the points in the distance level \(\{\rho=t\}\); it is a piecewise constant positive integer function with finitely many steps. Positivity follows from a shortest path of length \(R\) to \(D\). By change of variables on the oriented subedges,
\[
\int_G j(\rho(x))\,ds=\int_0^R N(t)j(t)\,dt,\quad
\int_0^R N=L,\quad
M(t)=\int_t^R N(a)\,da.
\tag{16}
\]
For trial functions \(u=F\circ\rho\), \(F(0)=0\), the quotient (1) is
\[
\frac{\int_0^R N(t)|F'(t)|^p\,dt}{\int_0^R N(t)|F(t)|^p\,dt}.
\]
Let \(\lambda(N)\) denote the minimum of this weighted interval quotient. The positive bounded integer weight ensures existence of its minimizer by the direct method. We have
\[
\lambda_1^{(p)}(G;D)\le\lambda(N).
\tag{17}
\]
For any positive integer finite step function \(N\) with \(\int_0^RN=L\), a chain of \(N\) parallel equal edges in each interval of constancy (a pumpkin chain) has exactly this distance multiplicity. At the initial end one may split the root into separate Dirichlet leaves, one for each first-bundle edge. Its distance coordinate is exactly \(t\), by the existence of a downhill path of length \(t\) and the global 1-Lipschitz property of the coordinate. We will show below that the graph eigenvalue equals \(\lambda(N)\); thus no relaxation is lost in this reduction.

Introduce the remaining-length coordinate \(m=M(t)\), which decreases from \(L\) to 0 and satisfies \(M'=-N\) almost everywhere. Put \(s(m)=1/N(t(m))\); then
\[
s(m)\in\{1,1/2,1/3,\ldots\},\qquad
\int_0^L s(m)\,dm=R.
\tag{18}
\]
The function \(g(m)=F(t(m))\) vanishes at \(m=L\). Its quotient becomes
\[
\frac{\int_0^L |g'(m)/s(m)|^p\,dm}{\int_0^L |g(m)|^p\,dm}.
\tag{19}
\]
Define the weighted Volterra operator on \(L^p(0,L)\)
\[
(V_s h)(m)=\int_m^L s(y)h(y)\,dy.
\]
Because \(s\) and \(1/s\) are bounded for every finite graph step function, \(g=V_s h\) parameterizes exactly the Sobolev functions in (19), with \(h=-g'/s\). Therefore \(\lambda(N)=\|V_s\|_{p\to p}^{-p}\). Its dual operator on \(L^q\) is
\[
(V_s^* f)(m)=s(m)\int_0^m f(y)\,dy.
\]
For a bounded nonnegative function \(z\) on \([0,L]\), define
\[
H(z)=\sup_{\substack{f\ge0\\\|f\|_{L^q}\le1}}
\int_0^L z(m)A_f(m)^q\,dm,\qquad
A_f(m)=\int_0^m f(y)\,dy.
\tag{20}
\]
Taking nonnegative \(f\) loses nothing for the operator norm, since the kernels are nonnegative. Hence
\[
\lambda(N)=H(s^q)^{-p/q}.
\tag{21}
\]

We must minimize a convex operator-norm functional \(H(z)\) under the discrete constraints \(z=s^q\), (18). Relaxing those constraints in their joint convex hull will prove to be exact.

## 4. Exactness of the reciprocal-integer convex relaxation

Let \(\phi\) be the continuous convex piecewise-linear function on \([0,1]\) interpolating the points \((1/k,k^{-q})\) for \(k\ge1\) and \((0,0)\). Its slopes are the consecutive secant slopes of \(x^q\); convexity and continuity at 0 follow. The closed convex hull of these points is
\[
\{(x,z):0\le x\le1,\ \phi(x)\le z\le x\};
\tag{22}
\]
the lower boundary consists of adjacent-point segments, the upper boundary of the chord from \((0,0)\) to \((1,1)\). Consider the relaxed problem
\[
\min H(z)\quad\text{subject to}\quad
(x(m),z(m))\in\text{the set (22) a.e.},\quad
\int_0^L x(m)\,dm=R.
\tag{23}
\]
Assume \(0<R<L\). This problem is feasible, for instance by a constant \(x=R/L,z=\phi(x)\). Both coordinates lie in the unit ball of \(L^\infty\). The constraints are weak-star closed: express the convex function \(\phi\) as the supremum of countably many affine supporting functions, and test each of the resulting linear pointwise inequalities against arbitrary nonnegative integrable functions. The integral constraint is weak-star continuous. By compactness there exists a minimizer. Indeed \(H\) is the supremum of weak-star continuous linear functions of \(z\), so it is weak-star lower semicontinuous. At every feasible pair \(H(z)>0\): since \(\int x=R>0\) and \(\phi(x)>0\) when \(x>0\), \(z>0\) on a set of positive measure, and a positive constant test \(f\) in (20) makes the objective positive. In particular the minimum is strictly positive.

We need two properties of the dual maximizing function in (20). We prove them also for a general bounded nonnegative \(z\not\equiv0\), allowing \(z\) to vanish on intervals.

**Lemma 1 (dual maximizer).** For such \(z\) the supremum (20) is attained by a unique nonnegative \(f_z\) of \(L^q\)-norm 1. If \(b\) denotes the essential supremum of the set where \(z>0\), then \(f_z>0\) almost everywhere on \((0,b)\) and \(f_z=0\) almost everywhere on \((b,L)\). Writing \(A=A_{f_z}\) and \(H=H(z)>0\) one has
\[
f_z(m)^{q-1}=\frac1H\int_m^L z(y)A(y)^{q-1}\,dy.
\tag{24}
\]

*Proof.* The nonnegative \(L^q\) unit ball is weakly compact. Its indefinite integrals \(A_f\) are uniformly bounded and Hölder equicontinuous with exponent \(1-1/q\), and weak convergence of \(f\) implies uniform convergence of \(A_f\) by these bounds and pointwise weak convergence against interval indicators. The objective in (20) is therefore weakly continuous, so a maximizer exists. It has unit norm because the maximum is positive and the objective is homogeneous of order \(q\). Taking absolute values of arbitrary signed \(f\) shows that a nonnegative maximizer is also a maximizer of the unrestricted differentiable functional \(\int z|\int_0^m f|^q\) over the \(L^q\) unit sphere. The Lagrange multiplier at \(f_z\) equals \(H\) by homogeneity. Differentiating and using Fubini gives (24) almost everywhere. All integrals in this differentiation are finite since \(z\) is bounded and the indefinite integral maps \(L^q\) boundedly to continuous functions.

The right side of (24) is continuous and nonincreasing. Its essential positivity endpoint is \(b\): the set \(zA^{q-1}>0\) is nonempty in positive measure because \(H>0\), and if its essential supremum were less than \(b\), then \(A\), which is nondecreasing and already strictly positive somewhere before that supremum, would be positive wherever \(z>0\) beyond it. This is a contradiction. Thus the integral tail in (24) is positive for every \(m<b\), zero for \(m\ge b\). This proves the claimed support and positivity.

For uniqueness, let \(f_0\) be any nonnegative maximizer. For every other nonnegative \(f\) of \(L^q\)-norm at most 1, on every interval \([0,m]\) with \(m<b\), weighted Hölder gives
\[
A_f(m)^q\le A_{f_0}(m)^{q-1}
 \int_0^m f(y)^q f_0(y)^{1-q}\,dy.
\tag{25}
\]
The factors \(f_0\) are positive almost everywhere on these intervals, which justifies the weighted inequality (also when an intermediate integral is infinite). Integrate (25) against \(z(m)\) and use Tonelli and (24); this gives
\[
\int z A_f^q\le H\int_0^b f^q\le H.
\]
If \(f\) is another maximizer, equality holds, \(\int_0^b f^q=1\), and Hölder equality forces \(f/f_0\) to be constant almost everywhere on \((0,m)\) for almost every \(m\) where \(z(m)>0\). Taking a sequence of such \(m\) increasing to \(b\) (which exists by the definition of essential supremum) and using the overlap of these intervals shows global proportionality on \((0,b)\). Unit norm forces the ratio 1, and both vanish beyond \(b\). This proves uniqueness. \(\square\)

**Lemma 2 (supporting objective at a relaxed minimizer).** If \((x_0,z_0)\) minimizes (23) and \(A=A_{f_{z_0}}\), then this pair minimizes the linear functional \(\int_0^L A(m)^q z(m)\,dm\) under the same feasible constraints.

*Proof.* For any other feasible \(z\), consider \(z_\theta=(1-\theta)z_0+\theta z\). Its unique maximizing function may be chosen nonnegative. For \(\theta\downarrow0\), take any sequence; a subsequence of the corresponding maximizing functions has a weak limit in the nonnegative \(L^q\) unit ball, and their indefinite integrals converge uniformly. Since \(z_\theta\to z_0\) in \(L^\infty\), the limit maximizes (20) for \(z_0\), hence equals its unique maximizer. Thus the indefinite integrals converge uniformly along the full limit. Evaluating \(H(z_\theta)\) using the maximizers at \(z_0\) and \(z_\theta\) gives the two bounds
\[
\int (z-z_0)A^q\le
\frac{H(z_\theta)-H(z_0)}{\theta}
\le\int (z-z_0)A_{f_{z_\theta}}^q.
\]
The right side converges to the left, proving the one-sided derivative. The minimizer of (23) makes this derivative nonnegative. This holds for every feasible pair and is the claimed linear minimization. \(\square\)

We now solve the linear supporting problem of Lemma 2. Write \(A=A_{f_{z_0}}\); Lemma 1 implies \(A(m)>0\) for every \(m>0\), even if currently \(z_0\) might vanish on a terminal interval. Let \(W(r)\) be the minimum of \(\int_0^L A^q z\) over the pointwise set (22) with \(\int x=r\). The same compactness argument shows it is attained, it is finite for all \(0\le r\le L\), and it is convex in \(r\) by taking convex combinations of competitors. Moreover \(W(0)=0\), and \(W(R)>0\) because \(A>0\) almost everywhere and any competitor with positive integral of \(x\) has \(z\ge\phi(x)>0\) on a set of positive measure. Choose a subgradient \(\ell\) of \(W\) at the interior point \(R\). Then
\[
\ell\ge W(R)/R>0.
\tag{26}
\]
The supporting inequality for \(W\), together with Lemma 2, says that \((x_0,z_0)\) minimizes
\[
\int_0^L(A(m)^q z(m)-\ell x(m))\,dm
\tag{27}
\]
among all measurable pairs in (22), with no integral constraint. Since each pointwise integrand has a measurable minimizing choice, this means that \((x_0,z_0)\) is a pointwise minimizer almost everywhere. Explicitly, if \(A(m)>0\) we must have \(z=\phi(x)\), and the minimum of the resulting piecewise-linear function is attained at a reciprocal-integer vertex or along an adjacent segment in case of a tie. At \(A(m)=0\) it is attained at \(x=1\). A measurable choice is supplied by selecting the larger reciprocal vertex in a tie, with the following threshold description.

The pairwise comparison of consecutive reciprocal vertices in (27) is exactly
\[
A(m)^q\left(k^{-q}-(k+1)^{-q}\right)
=\ell\left(k^{-1}-(k+1)^{-1}\right)
\ \Longleftrightarrow\
A(m)=\ell^{1/q}b_k .
\tag{28}
\]
As in (6), the thresholds strictly increase to infinity by the strict monotonicity of the secant slopes. The minimizing reciprocal is \(1/k\) when \(\ell^{1/q}b_{k-1}< A<\ell^{1/q}b_k\). The value \(x=0\) cannot minimize at any finite \(A\) because \(\ell>0\) makes \(A^q x^q-\ell x<0\) at sufficiently small positive reciprocal \(x\). In fact all minimizing \(x\) have a common positive lower bound, since \(A\) is bounded, \(\ell>0\), and the thresholds diverge.

Consequently \(x_0>0\) almost everywhere and \(z_0\ge\phi(x_0)>0\) almost everywhere. The essential positivity endpoint in Lemma 1 is now \(L\). Its maximizer satisfies \(f_{z_0}>0\) almost everywhere on \((0,L)\), and \(A\) is strictly increasing. Each threshold in (28) is crossed at most once. Hence ties occupy only a finite set (the thresholds diverge and \(A\) is bounded), and
\[
x_0(m)=s(m)=1/k\big(A(m)/\ell^{1/q}\big),
\qquad z_0=s^q
\quad\text{a.e.}
\tag{29}
\]
The relaxed minimizer is thus an actual reciprocal-integer finite step function, and it obeys the original integral constraint. This proves exactness.

The pair \((x_0,z_0)\) is unique up to null sets. If there are two minimizing feasible pairs, their average is a minimizer by convexity of \(H\). By Lemma 2 this average minimizes a linear functional with the dual \(A\) obtained from its unique dual maximizer; each of the original pairs is also a minimizer of that linear functional because their values average to its minimum. Apply the same subgradient of \(W\) and the pointwise optimizer just established for the average. Its \(A\) is strictly increasing and ties occur only on null sets. Therefore pointwise minimization determines both original pairs uniquely and they coincide. In particular the optimal reciprocal profile \(s\) is unique.

## 5. Scalar quadrature and exact maximum

Let \(s,z=s^q,\ell,A,f\) be the optimal quantities of Section 4. Equation (24) is an absolutely continuous flux identity with terminal value \(f(L)=0\); its continuous representative has \(f>0\) on \([0,L)\). Define \(B=A/\ell^{1/q}\), \(b=B(L)>0\). Then \(B(0)=0\), \(B'>0\) before \(L\), \(B'(L)=0\), and (24), (29) yield
\[
-\big((B')^{q-1}\big)'=H^{-1} k(B)^{-q}B^{q-1},
\qquad H=H(s^q).
\tag{30}
\]
Multiplying by \(B'\) and integrating from \(m\) to \(L\) gives
\[
(B')^q=\frac{q}{(q-1)H}J_b(B)
=\frac{p}{H}J_b(B).
\tag{31}
\]
This calculation is valid on each continuity interval of \(k\); across thresholds \(B\) and its flux are continuous by (24), so the first integral is valid globally. Equivalently it follows by multiplying the absolutely continuous flux and using the derivative formula on compact subintervals away from \(L\), then continuity at \(L\). Separating variables shows
\[
L=(H/p)^{1/q}\mathcal A(b),\qquad
R=\int_0^L s(m)\,dm=(H/p)^{1/q}\mathcal C(b).
\tag{32}
\]
Thus (8) holds for the constructed optimizer, proving existence. Because \(R<L\), \(s\) cannot be identically 1, so \(b>b_1\). The highest possible weighted radial eigenvalue is \(H^{-p/q}\) by (21), and (32) proves the formula (9).

To complete the scalar characterization we show that every \(b>b_1\) satisfying (8) is obtained from this unique optimum. This also proves uniqueness in the scalar search. Given such \(b\), define \(B(m)\) by (11), a strictly increasing continuous function from 0 to \(b\) with derivative
\[
B'=(\mathcal A(b)/L) J_b(B)^{1/q},
\]
positive before \(L\) and vanishing at \(L\). Set \(s=1/k(B)\), \(z=s^q\); these are finite step functions and \(\int s=R\) by (8). Differentiating the derivative identity gives (30) with \(H=p(L/\mathcal A(b))^q\). Let \(c=\|B'\|_q>0\), \(f=B'/c\), \(A=B/c\). Then \(f\) has norm 1, and (30) and the terminal condition give the integral identity (24) with this \(H\). Integrating (24) against \(f\) and using Fubini gives \(\int zA^q=H\). Moreover the weighted Hölder argument (25) now proves that \(f\) is a global maximizer for this \(z\), so indeed \(H=H(z)\).

Put \(\ell=c^{-q}\); then \(A/\ell^{1/q}=B\). By the thresholds (28) the pair \((s,s^q)\) minimizes (27) pointwise over (22). For any relaxed competitor with \(\int x=R\), integration yields \(\int A^q z'\ge\int A^q z=H\). Since \(H(z')\) is the supremum over all dual functions and in particular over this \(f\), we have \(H(z')\ge H\). Thus the pair realizes the global relaxed minimum. Its uniqueness follows from Section 4. Two distinct scalar solutions would therefore yield the same \(s,z\), and the same normalized maximizing \(f\) by Lemma 1. The unique first transition away from \(s=1\) occurs at a point \(m_1\in(0,L)\), since \(b>b_1\), and identifies \(\ell=(A(m_1)/b_1)^q\). The coordinate \(B=A/\ell^{1/q}\) and its terminal value are consequently unique. This proves that exactly one \(b>b_1\) satisfies (8).

Finally construct a pumpkin chain with the finite profile \(s\) as in (11): transform to the distance \(t=\int_m^L s\), and at each successive interval of its constant multiplicity \(N=1/s\) use \(N\) parallel equal-length edges. Split the initial endpoint into Dirichlet leaves if needed. Section 3 verifies the exact length and inradius. Its eigenvalue equals the weighted interval eigenvalue, as is shown by the flux argument in the next section. Therefore the upper envelope in (10) is attained in the original graph class, not just in the relaxed profile space.

## 6. Upper equality and graph realization

On any finite positive integer step weight \(N(t)\), the positive first weighted interval eigenfunction \(F\) with \(F(0)=0\) satisfies
\[
-\big(N|F'|^{p-2}F'\big)'=\lambda(N) N F^{p-1},\qquad
N|F'|^{p-2}F'(R)=0.
\tag{33}
\]
The flux is absolutely continuous, as follows from the weak equation; the displayed terminal condition is the natural endpoint condition. A nonnegative minimizer is strictly positive on \((0,R]\) and has \(F'>0\) before \(R\) on its intervals of differentiability. Indeed the nonnegative \(F\) makes its flux nonincreasing and the flux vanishes at \(R\). Thus \(F\) is nondecreasing, is positive near \(R\), and the integral of the positive right side of (33) from any \(t<R\) to \(R\) makes the flux strictly positive. Write the total uphill flux
\[
P(t)=N(t)F'(t)^{p-1}
=\lambda(N)\int_t^R N(a)F(a)^{p-1}\,da .
\tag{34}
\]
It is continuous and strictly positive before \(R\). On an individual monotone subedge of distance \(t\), the radial function \(F(\rho(x))\) therefore has uphill flux \(P(t)/N(t)\).

Subdivide an arbitrary graph at the distance maximum on each edge as in Section 3, and further subdivide each edge at every distance level where some vertex of that subdivision occurs. At any vertex \(v\) at distance \(0<t<R\), define \(d_-(v),d_+(v)\) to count the incident ends leading to smaller and larger distances, respectively. Let \(N_-(t),N_+(t)\) be the adjacent multiplicities. Then the radial eigenfunction satisfies Kirchhoff precisely when
\[
\frac{d_-(v)}{N_-(t)}=\frac{d_+(v)}{N_+(t)}.
\tag{35}
\]
This follows from continuity and strict positivity of \(P(t)\) in (34). At distance \(R\) the flux vanishes, hence Kirchhoff is automatic. At \(t=0\) the vertex belongs to \(D\), so the Dirichlet condition is already imposed. The equation on every open subdivided edge follows from (33) because \(N\) is constant there. Thus (35) is necessary and sufficient for the radial function to be a weak graph eigenfunction.

Such a positive radial eigenfunction is a ground state on the graph. One can see this without any irreducibility assumption at interior Dirichlet vertices by the following Picone-type argument. For any nonnegative Sobolev test \(v\) vanishing on \(D\), take \(v^p/(u+\delta)^{p-1}\) in the weak eigen-equation for the positive radial function \(u\), with \(\delta>0\). This test belongs to the energy space by boundedness on the compact graph. Pointwise Young's inequality gives
\[
|u'|^{p-2}u'\left(\frac{v^p}{(u+\delta)^{p-1}}\right)'
\le |v'|^p.
\]
Indeed the derivative expands into \(p(v/(u+\delta))^{p-1}v'\) minus \((p-1)(v/(u+\delta))^p u'\); Young applied to their product with the signed flux gives the assertion. Integrating the eigen-equation and letting \(\delta\downarrow0\) proves
\(\lambda(N)\int |v|^p\le\int |v'|^p\), since \(u>0\) off \(D\), a finite length-null set. Taking \(|v|\) in place of a signed test gives the general lower bound for the quotient. Hence the eigenvalue is indeed \(\lambda(N)\). For a pumpkin chain each join has all neighboring ends incident and plainly satisfies (35); splitting the initial bundle into Dirichlet leaves imposes no flux condition there. This proves the attainment promised above.

More generally, for \(R<L\), a graph attains \(\lambda_+\) if and only if:

1. its reciprocal-integer distance multiplicity in the \(m=M(t)\) coordinate equals the unique optimum (11);
2. its subdivided vertices satisfy (35).

In fact the two inequalities in
\(\lambda_1^{(p)}(G;D)\le\lambda(N)\le\lambda_+\)
must both be equalities. The second is precisely the unique profile condition of Section 4. For the first, if equality holds then the radial weighted minimizer is a graph Rayleigh minimizer, hence satisfies the weak vertex equation and (35). Conversely (35) and the profile condition yield the positive graph ground state just constructed. This proves the full characterization. At an optimal multiplicity jump in increasing distance, \(N\) drops from \(k\) to \(k-1\), as \(B\) decreases and crosses a successive threshold. Since consecutive integers are coprime, (35) forces all the \(k\) incoming ends and \(k-1\) outgoing ends to meet at one joining vertex. Between these prescribed levels the multiplicity is constant, and (35) permits exactly equal numbers of incoming and outgoing ends at each intervening vertex. This gives a geometric description of all maximizers beyond the simple chain construction.

## 7. Asymptotic evaluation

The lower limit in (12) follows immediately from (4): as \(K=L/R\to\infty\), the solution \(a\downarrow0\), \(I_p(a)\sim a\), and
\[
a^p\sim \frac1{(p-1)(K-1)}.
\]
Substitution into (5) gives \(\lambda_-\sim 1/(L R^{p-1})\).

For the upper asymptotic, we evaluate the scalar integrals (7). First, since \(R/L\to0\), the unique scalar solution \(b\to\infty\). Otherwise \(b\) would remain in some bounded interval, where \(k(B)\) is uniformly bounded above for \(0<B<b\), making \(\mathcal C/\mathcal A\) bounded below by a positive constant.

By the mean-value theorem between successive reciprocal vertices,
\[
q^{-1/q} k^{1/p}\le b_k\le q^{-1/q}(k+1)^{1/p}.
\]
Thus as \(B\to\infty\),
\[
k(B)=q^{1/(q-1)}B^p+O_q(1),\qquad
k(B)^{-1}=c_q B^{-p}(1+O_q(B^{-p})),\qquad
c_q=q^{-1/(q-1)}.
\tag{36}
\]
This estimate holds for every \(B\) away from immaterial threshold endpoints. Since \(pq-q=p\),
\[
k(B)^{-q}B^{q-1}
=c_q^q B^{-p-1}(1+O_p(B^{-p})).
\]
Choose any sufficiently large fixed \(B_0\). Integration gives, uniformly for \(b>B\ge B_0\),
\[
J_b(B)=\frac{c_q^q}{p}\,(B^{-p}-b^{-p})(1+O_p(B^{-p})).
\tag{37}
\]
The error is uniform even as \(B\uparrow b\), because the integrand relative error is bounded by \(O_p(B^{-p})\) throughout the interval of integration. Hence
\[
\begin{aligned}
J_b(B)^{-1/q}
&=\frac{p^{1/q}}{c_q}B^{p-1}
 (1-(B/b)^p)^{-1/q}(1+O_p(B^{-p})),\\
k(B)^{-1}J_b(B)^{-1/q}
&=p^{1/q}B^{-1}
 (1-(B/b)^p)^{-1/q}(1+O_p(B^{-p})).
\end{aligned}
\tag{38}
\]
On every fixed interval \(0\le B\le B_0\), the integrals of both original expressions are uniformly bounded for large \(b\): \(J_b(B)\) there is bounded below by a positive integral over a fixed nonempty interval strictly beyond \(B_0\).

For the first line of (38), change variables \(B=bx\). The main integral over \(0<x<1\) is finite, and
\[
\int_0^1 x^{p-1}(1-x^p)^{-1/q}\,dx=1,
\]
by \(y=x^p\) and \(1-1/q=1/p\). Fix \(B_0\), integrate (38) above it, and then let \(B_0\to\infty\) to make the uniform relative error as small as desired. Thus
\[
\mathcal A(b)\sim (p^{1/q}/c_q)b^p.
\tag{39}
\]
For the second line of (38), its relative-error integral is uniformly bounded: on \(B\le b/2\) the factor \((1-(B/b)^p)^{-1/q}\) is bounded, and on \(B\ge b/2\) the substitution \(x=B/b\) gives a bound \(O_p(b^{-p})\) times an integrable factor on \([1/2,1]\). The difference
\(( (1-x^p)^{-1/q}-1)/x\) is integrable on \((0,1)\). Therefore
\[
\mathcal C(b)=p^{1/q}\log b+O_p(1).
\tag{40}
\]
Combining (8), (39), (40) gives
\[
K=L/R\sim \frac{b^p}{c_q\log b},
\qquad
p\log b=\log K+\log\log K+O_p(1).
\tag{41}
\]
Finally, by (9) and (8),
\[
\lambda_+^{1/p}R
=p^{-1/q}\mathcal C(b)
=\log b+O_p(1),
\]
which proves (12).

For \(p=2\), this recovers Schubr's leading logarithmic constant \(1/2\) for \(\sqrt{\lambda_1}R\) and proves that the next \((1/2)\log\log(L/R)\) term in the known upper expression is also sharp, up to bounded additive error. More importantly, (7)–(11) determine the exact finite-parameter maximum, rather than an asymptotic estimate, and identify all its graph equality cases. The corresponding previously known lower formula (4)–(5) is exact for all finite parameters and has a different extremizing mechanism.

## 8. Scope and companion result

The theorem concerns Dirichlet ground states with natural Kirchhoff conditions. It does not assert a sharp fixed-edge-count formula, nor an exact envelope for the first nonzero Kirchhoff eigenvalue of a graph without Dirichlet vertices. The scalar quadrature is one-dimensional and uses only finitely many threshold intervals for each finite \((L,R)\). It can thus be evaluated without searching graph topologies.

The same distance-coordinate technique gives the exact complementary lower torsion envelope at prescribed length and inradius; the sharp upper torsion envelope and Makai failure are already due to Xu–Schubr. See the companion manuscript [*The exact lower torsion envelope of finite metric graphs at fixed length and inradius*](https://github.com/blakestone-x/math/blob/966979f58f12da35eff93bc8905f63f44a0963a0/Geometry/MugnoloPlumer-MakaiQuantumGraphTorsion-Counterexample-ExactLengthInradiusEnvelopes-AllP-20270101/paper.md). The spectral maximum requires the additional dual Volterra argument and convex relaxation exactness above, not just the torsion minimization. The recent nonlinear spectral and torsional framework, and the existing Schubr logarithmic estimates, are credited as the direct antecedents.


**Source and proof checks.** The exact lower-envelope antecedents were checked directly and are credited above. The upper finite-parameter quadrature, exact reciprocal-integer relaxation and maximum equality classification were independently reconstructed in three mathematical reviews. The current targeted literature check found the logarithmic bounds of Schubr LO-2026-0215 (not the exact upper profile) and the separate exact lower envelope of Schubr LO-2026-0163, neither of which supplies the upper optimization proved here.
