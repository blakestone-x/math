# A period-touching obstruction for global shortest-fence successors

Write a closed positively curved planar wall in normal angle, so \(X'(t)=R(t)T(t)\) for curvature radius \(R>0\). A proper global successor takes each endpoint to the next endpoint of an orthogonal circular cap of the same fixed cut length \(L>0\), with lift \(f(t)=t+u(t)\), \(0<u<\pi\). See [3986](../finitely-many-global-fence-successors-3986/theorem.md) for the full chord and endpoint laws. We consider \(C^1\) curvature radii.

**Theorem.** Suppose \(R\) is nonconstant and every pair satisfying
\[
0<v\le\pi,\qquad R(t)=R(t+v),\qquad R'(t)+R'(t+v)=0
\]
has separation \(v\) equal to a period of \(R\). Then this wall and all sufficiently \(C^1\)-nearby admissible curvature radii have no proper global successor. Nearby walls need not preserve any symmetry. This includes examples with arbitrarily large ratios of maximal to minimal curvature radius. For nearby positive real-analytic walls, the no-successor conclusion rules out local maximization of the normalized shortest-fence profile at every unequal share by [3691](../quasianalytic-fence-successor-3691/theorem.md). This is not a global comparison with the disk.

**Period touching.** Set \(p=f'\). The endpoint laws of [3986](../finitely-many-global-fence-successors-3986/theorem.md) are
\[
R(t)=C(u,L)+D(u,L)p,\qquad R(f(t))=C(u,L)+D(u,L)/p.
\]
All coefficients extend smoothly through \(u=\pi\), with \(D>0\) and \(D(\pi,L)=L/6\). The same argument applies to a weak solution with \(0<u\le\pi\) and \(p>0\). If \(u(t_0)=v\) for a period \(v\) of \(R\), then
\[
 |u'(t)|=|p-1|\le |p-1/p|
 \le \operatorname{Lip}(R)|u(t)-v|/\min D.
\]
The minimum is positive on the compact advance range. Here the last inequality uses \(R(t+v)=R(t)\). Grönwall forward and backward gives \(u\equiv v\); the first endpoint law makes \(R\) constant. At any maximum or minimum of \(u\), \(p=1\) and the endpoints have the same radius. Differentiate the sum of the two endpoint formulas there: \(u'=0\) and the derivative of \(p+1/p\) is zero at \(p=1\), so the endpoint derivatives sum to zero. This extends the earlier opposite-slope test of [4033](../global-fence-successor-curvature-obstructions-4033/theorem.md) through antipodal weak limits. The hypothesis of the theorem then contradicts nonconstancy.

**Open exclusion.** If there were successors on radii \(R_j\to R\) in \(C^1\), normalize translation and integrate \(X'_j=R_jT\) to obtain uniform wall convergence. The chord length is \(L_j\sin x_j/x_j\) with \(x_j=(\pi-u_j)/2\); it lies in \([2L_j/\pi,L_j]\). Thus \(L_j\) is bounded above. If a subsequence went to zero then \(u_j\to0\) uniformly: the limiting wall is embedded and its chords are bounded away from zero on any compact separated advance interval in \((0,\pi]\). Choose a fixed neighborhood where \(R'\) has strict sign, which it has somewhere because \(R\) is nonconstant. The midpoint-normal component of a small advancing chord there is
\[
 -\int_{-u_j/2}^{u_j/2} R_j(t+u_j/2+w)\sin w\,dw.
\]
Pairing \(w\) and \(-w\) gives a strict sign by monotonicity on that neighborhood, but the chord law requires zero. Hence \(L_j\) is bounded below. The chord lower bound and \(\|R_j\|_\infty u_j\) upper bound then bound \(u_j\) away from zero.

Pass to a subsequential \(L_j\to L>0\). The first endpoint law, written \(1+u_j'=(R_j-C)/D\), gives uniform derivative bounds on the compact coefficient range. Arzelà–Ascoli and this law give \(C^1\) convergence of the advances. Passing to \((R_j(f_j)-C_j)p_j=D_j\) shows the nonnegative limiting \(p\) cannot vanish; the two endpoint identities and \(0<u\le\pi\) persist. The limit is sufficiently differentiable for the preceding extremum argument, since the right side of the scalar ODE is \(C^1\). This is the forbidden weak solution.

**Examples.** Let \(P=2\pi/m,\ m\ge2,\ R_0>a>0,\ 0<\epsilon<1\). Define \(g(s)=s+(\epsilon/m)(1-\cos ms)\) and \(R(g(s))=R_0+a\cos ms\). These analytic functions define a positive \(P\)-periodic radius; rotational averaging yields \(\int_0^{2\pi}R(t)T(t)\,dt=0\), so the wall closes. At equal radii the two \(s\)-angles are congruent modulo \(P\), or have opposite nonzero sines \(z,-z\). Congruence gives period separation; otherwise the derivatives sum to \(2ma\epsilon z^2/(1-\epsilon^2z^2)>0\). This also handles critical-angle pairs, which are congruent when their values are equal. The radius ratio \((R_0+a)/(R_0-a)\) is unbounded. For \(m\ge3\), there are equal/opposite pairs at strict interior period advances, so the earlier condition of simply having no such pairs does not apply. The open theorem includes nonsymmetric analytic perturbations satisfying the same closure constraint.

The one-half area theorem is the established [Esposito–Ferone–Kawohl–Nitsch–Trombetti result](https://arxiv.org/abs/1011.6248). For unequal shares, the passage from a genuine real-analytic local maximizer to a global successor is prior [3691](../quasianalytic-fence-successor-3691/theorem.md). The period-touching and variable-wall open exclusion are the contributions here. They do not establish that every nondisk wall lacks a successor or that arbitrary nearby smooth walls cannot maximize. A separate cold audit checked both endpoint identities in the weak-limit argument, Grönwall, the compactness at finite and vanishing cut length, and the explicit examples. No priority or external review claim.
