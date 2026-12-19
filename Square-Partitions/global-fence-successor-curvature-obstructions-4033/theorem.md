# Global fence successor obstructions from curvature profiles and alternating turns

Let \(X\) be the normal-angle support-point parametrization of a strictly convex planar wall of positive Lipschitz curvature radius \(R\). Suppose a continuous degree-one circle successor lift \(f\) satisfies the global proper fixed-length chord equation
\[
 X(f(t))-X(t)=A(u)(n(f(t))-n(t)),\qquad
 u=f(t)-t\in(0,\pi),\qquad
 A(u)=L\,\frac{\tan((\pi-u)/2)}{\pi-u}.
\]
Use the regularity and equal-turn rigidity from [3686](https://github.com/blakestone-x/math/blob/509280cb419ef5afafcefd37900c4dd2e02887b0/Square-Partitions/continuous-fence-successor-rigidity-3686/theorem.md). Thus \(f\) is an increasing \(C^1\) diffeomorphism and, with \(p=f'(t)>0\),
\[
 R(t)=C(u)+D(u)p,\qquad R(f(t))=C(u)+D(u)/p,\qquad A=C+D.
\]
The coefficient \(D>0\), and \(C',D'<0\) on the proper interval. For example, with \(z=\pi-u\), \(C/L=(1-z\cot z)/z^2=2\sum_{n\ge1}((n\pi)^2-z^2)^{-1}\) and \(D/L=C(z)/L-C(z/2)/(2L)\) when written as functions of \(z\). Their convergent even power series have strictly positive nonconstant coefficients, proving the stated signs.

## 1. Dense circular germs preclude any nondisk successor

At proper \(u\) and \(p>0\), the endpoint map
\[
 (u,p)\longmapsto\left(C(u)+D(u)p,\ C(u)+D(u)/p\right)
\]
has Jacobian determinant
\[
 -D(u)\,[C'(u)(1+p^2)+2D'(u)p]/p^2>0.
\]
Let \(V\) be the union of open circular intervals, i.e. intervals where \(R\) is locally constant. If \(V\) is dense, then \(V\cap f^{-1}(V)\) is dense and open, since \(f\) is a homeomorphism. At every point of this intersection both endpoint radii are locally constant. The invertible endpoint map and continuity of \((u,p)\) therefore make \(u,p\) locally constant. Since \(p=1+u'\), there \(p=1\) and both endpoint radii are equal. Continuity of \(p\) gives \(p=1\) on the circle; hence \(u\) is constant and the endpoint formula makes \(R\) constant. In particular this rules out proper global successors on all nondisk positive Lipschitz radius profiles with dense circular germs, for arbitrary rotation and no near-round hypothesis.

The nonround class is nonempty under this regularity: on \([0,\pi]\) take a positive-measure compact fat Cantor set \(F\subset(0,\pi/4)\) and its disjoint translate \(F+\pi/2\), put \(g\) equal to the difference of their indicators, and use the positive Lipschitz \(\pi\)-periodic profile \(R(t)=R_0+\epsilon\int_0^t g(s)\,ds\) (periodically extend \(g\), and choose \(\epsilon\) small). It is nonconstant and locally constant off the two nowhere-dense closed sets if fat Cantor sets are used. The integral of \(R n'\) over the full circle is zero by \(\pi\)-periodicity, and integrating this positive-curvature tangent field gives a closed strictly convex wall. In detail, for \(0<s-t\le\pi\), \((X(s)-X(t))\cdot n(t)=-\int_t^s R(r)\sin(r-t)\,dr<0\). For \(\pi<s-t<2\pi\), integrate backwards from \(t+2\pi\), and the same strict support inequality follows. Thus each \(X(t)\) is the unique contact point of the convex hull with outward normal \(n(t)\), proving the claimed strictly convex realization. This argument is not an exclusion for all smooth or analytic walls; a nonconstant \(C^1\) radius cannot have dense circular germs.

## 2. A circular interval containing a matched pair propagates to the whole wall

Suppose \(R\equiv R_0\) on a closed nondegenerate normal-angle interval \(I\) containing \(t_0\) and \(f(t_0)\). Integrating \(X'=Rn'\) along the pair gives
\[
 X(f(t_0))-X(t_0)=R_0(n(f(t_0))-n(t_0)).
\]
The bracket is nonzero by properness, so \(A(u(t_0))=R_0\). On \(I\), the first endpoint equation gives the autonomous ODE
\[
 u'=(R_0-A(u))/D(u).
\]
The constant solution \(u=u_0=u(t_0)\) satisfies the same initial value. The right side is smooth locally at every proper turn, so uniqueness on the interval (one-sided if the initial point is an endpoint) implies \(u=u_0\) throughout \(I\). The second endpoint equation gives \(R=R_0\) on \(I+u_0\). Since \(I\) has length at least \(u_0\), these intervals overlap or touch. The next interval contains the matched pair at \(f(t_0)=t_0+u_0\) and \(f(t_0+u_0)=t_0+2u_0\): to avoid any circular step, use the ODE on the **union** first. That union is an interval on which \(R=R_0\) and contains the original initial point, so ODE uniqueness extends \(u=u_0\) across the union, and the endpoint equation extends \(R\) another translate. Induction covers a half-line, and periodicity gives \(R\equiv R_0\). A wall with constant radius is a disk. A sufficient condition is a circular interval of length at least \(\sup_t u(t)\), in particular one of length \(\pi\); the matched-pair test itself needs no global advance bound.

## 3. No weakly alternating turn word on any even periodic orbit of a nondisk wall

At an even \(q\)-periodic orbit let \(\theta_i=f^i(t)\), \(u_i=\theta_{i+1}-\theta_i\), \(p_i=f'(\theta_i)>0\), and use indices modulo \(q\). The shared endpoint identity at \(\theta_i\) is
\[
 C(u_i)+D(u_i)p_i=C(u_{i-1})+D(u_{i-1})/p_{i-1}.
\]
Since \(C,D\) strictly decrease, it implies
\[
 \operatorname{sgn}(p_ip_{i-1}-1)=\operatorname{sgn}(u_i-u_{i-1}).
\]
For instance, if \(u_i>u_{i-1}\), substituting any \(p_i\le1/p_{i-1}\) would make the left endpoint expression strictly smaller than the right. The opposite ordering is symmetric, and equality forces the derivative product to equal one. If, after cyclic relabeling, \(u_{2j}\ge u_{2j-1}\) and \(u_{2j+1}\le u_{2j}\) at all indices, the product of adjacent derivative pairs for even \(i\) is at least one, while the product for odd \(i\) is at most one. But both products equal \(\prod_i p_i\). Thus all comparisons are equalities and the orbit has equal turns. The equal-turn orbit theorem of 3686 then makes the wall a disk. In particular this excludes every genuinely alternating two-value orbit, without a near-round hypothesis or an exact iterate assumption.

These are structural obstructions or sufficient conditions, not existence of a global successor, not a classification of general far-from-round rotations, and not the unrestricted fixed-area fence conjecture. Rotation number and enclosed area share are different quantities. The original perimeter-bisection context is [Esposito–Ferone–Kawohl–Nitsch–Trombetti](https://arxiv.org/abs/1011.6248); no priority claim is made.


## Opposite-slope obstruction to global proper fence successors

In the global chord-law setting of [3686](https://github.com/blakestone-x/math/blob/509280cb419ef5afafcefd37900c4dd2e02887b0/Square-Partitions/continuous-fence-successor-rigidity-3686/theorem.md), suppose the positive wall radius \(R\) is \(C^1\). Put \(u=f-\mathrm{id}\in(0,\pi)\), \(p=f'>0\). The first contact equation \(p=(R-C(u))/D(u)\) shows \(p\in C^1\). Since \(u\) is periodic, it attains an extremum at \(t_0\). There \(u'=0\) and \(p=1\). The two contact equations imply \(R(t_0)=R(f(t_0))\); differentiating their sum
\[
R(t)+R(f(t))=2C(u)+D(u)(p+p^{-1})
\]
at \(t_0\) gives \(R'(t_0)+R'(f(t_0))=0\). Thus a proper global successor requires a pair of equal curvature radii with opposite angular derivatives and separation in \((0,\pi)\). This necessary condition does not assert existence when a pair is present.

Here is a positive real-analytic family having no such pair. Fix \(0<\epsilon<1\), \(0<a<R_0\), set \(g(s)=s+(\epsilon/2)(1-\cos 2s)\), and define \(R(g(s))=R_0+a\cos(2s)\). The analytic inverse exists everywhere since \(g'=1+\epsilon\sin2s>0\). Moreover \(g(s+\pi)=g(s)+\pi\), so \(R\) is \(\pi\)-periodic. If two arguments of \(R\) have equal value, their \(s\)-coordinates either agree modulo \(\pi\) (separation a multiple of \(\pi\) for the corresponding arguments), or have equal cosines and opposite sines. In the second case, when the sine \(v\ne0\), the two angular derivatives are
\[
-\frac{2av}{1+\epsilon v},\qquad
\frac{2av}{1-\epsilon v},
\]
whose sum is \(4a\epsilon v^2/(1-\epsilon^2v^2)>0\). At sine zero, any two points of equal value already agree modulo \(\pi\). Thus the necessary pair does not occur. The integral of \(R n'\) over a full period vanishes by \(\pi\)-periodicity, so integration produces a closed strictly convex analytic wall: strict support follows by integrating \(-R(r)\sin(r-t)\) from \(t\) forwards over a half-period or backwards from \(t+2\pi\) for the remainder. The possible radius ratio \((R_0+a)/(R_0-a)\) is unbounded, so this is not merely a perturbative obstruction. No claim is made about existence of a general successor or the unrestricted fence conjecture; no priority claim.


Independent cold reconstruction checked the Jacobian, curvature-profile realization, arc propagation, derivative-pair product, and the opposite-slope obstruction. Strict convexity alone does not guarantee a global proper successor. No unrestricted optimal-fence result is claimed.
