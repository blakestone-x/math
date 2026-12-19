# A semicircle bound for rational switches

How much is lost by reusing a pole? A rational probability must be nearly flat on **both** sides of a sharp switch. Differentiation makes both constraints visible simultaneously and charges a pole of multiplicity $m$ exactly $m+1$ times.

## 1. Local theorem

Let $\varepsilon\downarrow0$, $L=\log(1/\varepsilon)$. At finitely many real cuts $p_i$ tending to distinct finite limits, take rational functions $0\le w_i\le1$ on the line. Use a common list of distinct upper poles $\zeta_j$ with multiplicity bounds $m_j\ge1$ for every $w_i$. The lower poles are conjugate. Set $d=\sum m_j$ and let $k$ be the length of the list. Everything may vary with $\varepsilon$ except the number of cuts and exponents $\beta_i\ge0$. In a fixed neighborhood of each cut assume
$$
 \int |x-p_i|^{\beta_i}|w_i(x)-\mathbf1_{x>p_i}|\,dx=O(\varepsilon).
                                                               \tag{1}
$$
Complement a decreasing switch first.

**Proposed theorem.** Under these hypotheses
$$
 \boxed{\displaystyle d+k\ge
   \left(\sum_i\frac1{\pi^2(1+\beta_i)}-o(1)\right)L^2.}          \tag{2}
$$
Equality to leading order requires $k/L\to\infty$. When $d=O(L^2)$ the poles in any small fixed disk about each limiting cut must pay its own term of (2).

For a rational inner scattering matrix use the extension $S_{jl}(z)\overline{S_{jl}(\bar z)}$ of an entry probability. The determinant zeros above the axis give a valid common list with multiplicities by $S^{-1}(z)=S(\bar z)^\dagger$ and the cofactor formula. Thus $d,k$ can count lower determinant poles with and without multiplicity. The [directional optimum](../2026-12-19-directional-maximum/cost.md), equation (5), has twelve separated switches with $\beta_i=1$ after subsequences and relabeling. Hence
$$
 d+k\ge(6/\pi^2-o(1))L^2 .
$$
The free coefficient $3/\pi^2$ requires $k/d\to1$, even with fully variable states and phases. Equivalently the total degree at repeated locations is $o(d)$ since $m\le2(m-1)$ for $m\ge2$.

## 2. Small derivatives after clearing poles

Assume $d=O(L^2)$ by subsequences. Translate one moving cut to zero, suppress its subscript and put $\nu=1+\beta$, $A=\sqrt L$. Take
$$
 r=e^{-s},\qquad 2A\le s\le L/\nu-2A .
$$
For upper poles in translated coordinates put $B_j(z)=(z-\zeta_j)/(z-\bar\zeta_j)$. Both $w\prod B_j^{m_j}$ and $G(z)=r w'(z)\prod B_j(z)^{m_j+1}$ are bounded analytic above the line. There is no pole at infinity since $w$ is bounded on the real line. The first function has modulus at most one by the maximum principle.

Uniformly on $z=r e^{i\theta}$ with $\sin\theta\ge L^{-14}$ we claim
$$
              \log|G(z)|\le -L+\nu s+o(L).                       \tag{3}
$$
Write $W(u)=w(ru)$. Poisson measure at $e^{i\theta}$ has density bounded by $C L^{14}$ and mass $O(e^{-A})$ outside $e^{-A}<|u|<e^A$ by direct integration. In this band the ordinary integral of $|W-\mathbf1_{u>0}|$ is at most $C\exp(-L+\nu s+\beta A)$ by (1). The band points with error greater than $\tau=\exp(-L+\nu s+\nu A)$ have length $O(e^{-A})$. The good set left over has Poisson mass $b=1-O(L^{14}e^{-A})$.

The real function $W$ has $O(d+1)$ intervals of monotonicity by the degree of its derivative numerator. On each, the integral of $|W'|$ where $W\in[0,\tau]\cup[1-\tau,1]$ is at most $2\tau$ and its whole integral is at most one. Since $|G(ru)|=|W'(u)|$ for real $u$, its integral in Poisson measure on the good set is at most $C L^{14}(d+1)\tau$ and on the complement at most $C L^{14}(d+1)$. Subharmonicity of the logarithm and Jensen on the two sets give
$$
 \log|G(z)|\le b\log\tau +\log(C L^{14}(d+1))
                   -b\log b-(1-b)\log(1-b),
$$
proving (3). The Poisson inequality follows by factoring out upper zeros or the mean inequality on the disk. Real zeros give integrable logarithmic singularities.

## 3. The derivative must be large somewhere on the arc

Discard values of $s$ where $w(r)<7/8$ or $w(-r)>1/8$. Their total length is $O(e^{-2\nu A})$, by (1) and $|x|^\beta |dx|=r^\nu |ds|$ on each ray. Also discard $s$ with $|s+\log|\zeta_j||\le L^{-8}$ for any pole. This costs $O(kL^{-8})=o(1)$ of length. Each remaining endpoint $\pm r$ is at distance at least $rL^{-8}/2$ from every pole and conjugate pole. On the disk of radius $rL^{-11}$ about either endpoint all $|B_j|$ are within $O(L^{-3})$ of one by the triangle inequality. The maximum bound in Section 2 gives $|w|\le \exp(O(dL^{-3}))$ on its upper half, and real reflection gives the same below. The Cauchy derivative estimate in the half-radius disk is $O(L^{11}/r)$.

On the upper semicircle the short arcs with $\sin\theta<L^{-14}$ therefore change $w$ by $O(L^{-3})$ from its endpoint values. The two ends of the remaining arc differ by at least $1/2$. Integrating $w'$ along that arc of length at most $\pi r$ gives a point at which $r|w'|\ge1/(2\pi)$.

## 4. Integration and strictness

At this point (3) forces
$$
 \sum_j(m_j+1)\log\frac{|z-\bar\zeta_j|}{|z-\zeta_j|}
                  \ge L-\nu s-o(L).
$$
Each logarithm is at most
$$
 f(s+\log|\zeta_j|),\qquad
 f(y)=\log\frac{1+e^{-|y|}}{1-e^{-|y|}},
$$
by the triangle and reverse triangle inequalities. Thus it is the **distance** to the cut that enters the estimate. For poles outside an assigned small fixed disk around the limiting cut, the bound is $O(r)$ uniformly. They contribute only $O((d+k)e^{-2A})$. Let $H_i(s)$ be the sum of the majorants with weights $m_j+1$ assigned to this cut, using distances from the moving cut.

Then $H_i(s)\ge L-\nu s-o(L)$ on the retained set. Integration gives at least $L^2/(2\nu)-o(L^2)$ because the exceptional lengths are $o(1)$ and the margins cost only $o(L^2)$. The entire real integral of $f$ is $4\sum_{j\ge0}(2j+1)^{-2}=\pi^2/2$ by its positive exponential series. Thus each disk pays $(1/(\nu\pi^2)-o(1))L^2$ in the weighted count. Take disjoint disks and sum.

For strictness suppose $k\le C L$ along a subsequence. In $[L/(4\nu),L/(2\nu)]$ take successive intervals of length $4b_0$ for a sufficiently small fixed $b_0>0$. Discard intervals containing any kernel center $-\log|\zeta_j|$, including endpoints. There remain at least $cL$ intervals for some $c>0$, since at most $2CL$ were discarded. In the central half of each remaining interval choose a retained point $s_0$. For $0<u\le b_0$ the positive odd exponential series gives
$$
           H_i(s_0-u)+H_i(s_0+u)\ge 2H_i(s_0)\cosh u .
$$
Integrating over $u$ improves the affine lower bound on this subinterval by at least $2(L-\nu s_0)(\sinh b_0-b_0)-o(L)$. On the complement keep the old integral estimate. This yields a strictly positive multiple of $L^2$ in excess even for a single cut, proving the assertion.

The proof uses rationality, bounded probabilities and integrated step error. A fragmented binary selector would require a separate argument in place of (1).
