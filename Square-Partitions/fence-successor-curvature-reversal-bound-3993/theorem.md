# Curvature reversals bound the number of proper fence successors

**Theorem.** Let a fixed smooth strictly convex planar wall have positive \(C^1\) curvature radius \(R\) in outward-normal angle. Suppose \(R'\) alternates weak sign on the arcs between exactly \(2m\) monotonicity reversals and is not identically zero on any subinterval of an intervening arc. The number \(N\) of [proper global fixed-length chord successors](../finitely-many-global-fence-successors-3986/theorem.md) is at most \(m-1\). If the wall is centrally symmetric, \(N\le m-2\). In particular a centrally symmetric wall with exactly four reversals admits no such successor. Here the wall is fixed and the lengths of different branches may differ. No shortest-fence minimization assumption is used.

## Scalar contact equation

Let \(n(\theta)\) and \(T(\theta)\) be the unit outward normal and the positively directed tangent, with \(X'=RT\). At fixed base angle \(\theta\) set
\[
 G(u)=[X(\theta+u)-X(\theta)]\cdot n(\theta+u/2),\qquad
 H(u)=[X(\theta+u)-X(\theta)]\cdot T(\theta+u/2).
\]
Differentiation gives \(G'=-R(\theta+u)\sin(u/2)+H/2\) and \(H'=R(\theta+u)\cos(u/2)-G/2\), so
\[
 G''+G/4=-R'(\theta+u)\sin(u/2),\qquad G(0)=G'(0)=0.
\]
The reversed argument \(g(u)=G(-u)\), \(0\le u\le\pi\), has the same zero initial data and forcing \(+R'(\theta-u)\sin(u/2)\). Both formulas are valid at the antipodal endpoint. The chord law forces a root, since the difference of the two normals is orthogonal to the midpoint normal for advances of either sign.

## Counting roots on each half-circle

For either scalar test \(g\) choose the positive homogeneous solution \(\eta=\cos((u-\pi/2)/2)\) on \([0,\pi]\). With \(Y=\eta^2(g/\eta)'\) one has \(Y(0)=0\) and \(Y'=\eta(g''+g/4)\). On each sign interval of the forcing, \(Y\) is strictly monotone: weak sign together with absence of a flat subinterval suffices. If there are \(k\) sign reversals in \((0,\pi)\), the first interval contributes no positive zero of \(Y\), including its right endpoint. Each of the remaining intervals contributes at most one, taking the intervals open on the left and closed on the right. Thus there are at most \(k\) positive zeros of \(Y\) through \(\pi\). Rolle's theorem between zero and each consecutive positive zero of \(g/\eta\) gives at most \(k\) positive zeros of \(g\), also through \(\pi\). If the bound is saturated, every positive root is simple: a root with zero derivative itself gives a zero of \(Y\) distinct from the \(k\) intervening Rolle zeros.

By [3986](../finitely-many-global-fence-successors-3986/theorem.md), forward endpoints of distinct successors never coincide at a fixed basepoint. Each successor \(f\) has positive derivative: the second differentiated contact identity \((R(f)-C)f'=D>0\) excludes zeros, and degree one fixes the sign. Thus the inverse gives a proper backward endpoint, and distinct branches cannot share a backward endpoint either (otherwise their forward values coincide at that shared basepoint). For every \(\theta\), \(N\) is bounded by each of the two open half-circle counts of reversals. In particular, at a reversal the two counts sum to at most \(2m-1\), giving \(N\le m-1\).

## Central symmetry rules out simultaneous saturation

For a centrally symmetric wall \(R\) has period \(\pi\); each half-circle from a reversal has \(m-1\) interior reversals. The nonconstant periodic sign pattern implies \(m\) is even and at least two. If \(N=m-1\), both scalar tests exhaust their budgets in \((0,\pi)\), with simple roots and no root at \(\pi\). At a local radius maximum both forcings start positive, and at a minimum both start negative; the factorization and zero initial data show that both tests start with that same sign. Their equal simple root counts then give the same nonzero final sign. But \(X(\theta+\pi)=X(\theta-\pi)\) and \(n(\theta+\pi/2)=-n(\theta-\pi/2)\), so \(G(\pi)=-G(-\pi)\). Contradiction. Thus \(N\le m-2\).

## Consequences and scope

A nonconstant analytic radius satisfies the assumptions with its sign-changing derivative zeros. A trigonometric-polynomial radius of degree \(n\) has at most \(2n\) reversals, hence at most \(n-1\) successors (at most \(n-2\) with central symmetry). A positive nonconstant radius with just the second harmonic and a constant term is one excluded central-symmetry example. This does not rule out proper successors on all centrally symmetric walls, exclude the formal fourfold mode, or settle the general shortest-fence conjecture. The standard second-order positive-solution factorization is used directly; [Gutkin's fixed-angle billiard problem](https://arxiv.org/abs/1012.2448) is a distinct contact law. No priority claim is made.


The forward and backward root counts, endpoint tangency, and the central-symmetry improvement were independently cold-audited.
