# Exponentially long increasing-chord curves in Euclidean spaces

## Abstract

Dumitrescu and Lángi (2025), building on the classical increasing-chord problem of Binmore, Larman and McMullen, ask whether curves with increasing chords in R^d have a polynomial-in-d upper bound on length divided by endpoint distance. We answer this question negatively. For every m≥1 there is an explicit analytic embedded curve in R^{2m+1} with endpoint distance one, strictly increasing chord lengths when the parameter intervals increase, and length 2^m. Indeed one may obtain length (1+c)^{m/2} for every fixed c below the reciprocal of the absolute minimum of the sinc function. The construction is a linearly drifting family of orthogonal circular motions with geometrically separated frequencies. The squared distance between two points depends only on their parameter difference; a strict uniform derivative bound proves the full increasing-chord property, not merely one of the two oriented self-approaching properties. The construction is stable under sufficiently fine polygonal approximation, including rational-coordinate polygonal paths. In particular exponential growth is unavoidable even in this restricted class.

## 1. The question and results

A curve γ:[0,1]→R^d has the increasing-chord property if

$$|\gamma(t_3)-\gamma(t_2)|\le|\gamma(t_4)-\gamma(t_1)|
\quad(0\le t_1\le t_2\le t_3\le t_4\le1). \tag{1}$$

This is the exact definition in A. Dumitrescu and Zs. Lángi, *Arcs with increasing chords in R^d*, arXiv:2509.01580v1, §1. Their Theorem 1 supplies a dimension-dependent upper bound \(2((e/2)(d+4))^{d-1}\) for the length when the endpoint distance is one. Their §5, Question 1 asks whether the upper bound can be polynomial in d. The historical planar problem dates to Binmore and Larman–McMullen; the exact planar bound 2π/3 was proved by Rote. The exponential result below concerns the higher-dimensional question from §5, not the already resolved planar problem or the already disproved Reuleaux-simplex extremal conjecture.

Let

$$M_d=\sup_\gamma\frac{\operatorname{length}(\gamma)}
 {|\gamma(1)-\gamma(0)|},$$

over increasing-chord continuous curves with distinct endpoints in R^d.

**Theorem 1.** For every integer d≥3,

$$\boxed{M_d\ge 2^{\lfloor(d-1)/2\rfloor}.} \tag{2}$$

An analytic embedding of a closed interval attains this displayed lower value. Hence \(M_d\) is not bounded by a polynomial in d.

The following statement strengthens (2). Define

$$s(x)=\begin{cases}\sin x/x,&x\ne0,\\1,&x=0,\end{cases}\qquad
\beta=-\min_{x\in\mathbb R}s(x)>0.$$

The minimum exists because s is continuous, tends to zero at infinity and is negative, for example at 3π/2.

**Theorem 2.** For every \(0<c<1/\beta\), there is an integer R≥2, independent of dimension, such that for every m≥1 one obtains an analytic increasing-chord curve of endpoint distance one, length

$$\boxed{(1+c)^{m/2}} \tag{3}$$

and ambient dimension \(2m+1\). Consequently

$$\liminf_{d\to\infty} M_d^{1/d}\ge (1+1/\beta)^{1/4}>1. \tag{4}$$

The bound in (2) has an especially simple fixed integer choice \(c=3,R=200\) proved below. All these curves have strictly larger chord length whenever the parameter difference is strictly larger. They also admit increasing-chord rational polygonal approximations with endpoint distance one and lengths tending to the displayed value.

## 2. Orthogonal circular construction

Fix m≥1, c>0 and an integer R≥2 to be chosen. For j=1,…,m set

$$W_j=c(1+c)^{j-1},\qquad
\omega_j=2\pi R^j,\qquad
b_j=\frac{\sqrt{W_j}}{\omega_j}.$$

Define the real-analytic curve in \(1+2m\) coordinates,

$$
\gamma(t)=\left(
t,\,
b_1(\cos\omega_1t-1),\,b_1\sin\omega_1t,\,
\dots,\,
b_m(\cos\omega_mt-1),\,b_m\sin\omega_mt
\right),\quad 0\le t\le1. \tag{5}
$$

The first coordinate is t, so the curve is an embedding. The frequencies are integral multiples of 2π; all circular components return exactly to their starting points at t=1. Thus \(\gamma(0)=0,\gamma(1)=e_1\), and the endpoint distance is precisely one. Its speed is constant:

$$
|\gamma'(t)|^2
=1+\sum_{j=1}^m b_j^2\omega_j^2
=1+\sum_{j=1}^m W_j=(1+c)^m. \tag{6}
$$

The last identity is just the telescoping geometric series. The length is therefore \((1+c)^{m/2}\).

For the chord condition, the circular blocks are orthogonal and each chord in a block has squared length \(2b_j^2(1-\cos(\omega_j h))\), where \(h=|t-s|\). The entire squared chord length is thus exactly

$$D(h)=h^2+2\sum_{j=1}^m b_j^2(1-\cos(\omega_jh)). \tag{7}$$

For h>0,

$$\frac{D'(h)}{2h}
=1+\sum_{j=1}^m W_j\,s(\omega_jh). \tag{8}$$

In particular it suffices to show that (8) is strictly positive for every h>0. This condition directly implies (1), since the outer parameter interval is at least as long as the inner one, with strict inequality on lengths when the parameter intervals have different lengths. Both directions of the chord condition are automatic; there is no rearrangement of the curve or restriction to discrete sample points.

## 3. A simple explicit exponential lower bound

We first prove Theorem 1 using c=3 and R=200. The elementary inequalities needed for sinc are

$$s(x)\ge 1-\frac{x^2}{6}\ge\frac56\quad(0\le x\le1),\qquad
s(x)\ge-\frac14\quad(x\ge0),\qquad |s(x)|\le\frac1x\quad(x>0). \tag{9}$$

For the first, integrate \(\cos y\ge1-y^2/2\) from 0 to x. For the middle inequality, s is nonnegative for x∈[0,π]; for π≤x≤4 use \(\sin x=-\sin(x-\pi)\ge-(x-\pi)\), and \(x-\pi\le x/4\) since \(x\le4\) and \(\pi>3\). For x≥4 use \(\sin x\ge-1\). The last assertion is immediate.

For any given h>0, let k∈{0,1,…,m} be the largest index with \(\omega_k h\le1\), taking k=0 if no such positive index exists. Because the ω_j are increasing, exactly j≤k are the low frequencies in this sense. Their contributions including the drift term are at least

$$
1+\sum_{j=1}^kW_js(\omega_jh)\ge \frac56\left(1+\sum_{j=1}^kW_j\right)=\frac56\,4^k. \tag{10}
$$

If k=m this proves positivity already. Otherwise, the first high-frequency term obeys

$$W_{k+1}s(\omega_{k+1}h)\ge-\tfrac14 W_{k+1}=-\frac34\,4^k.$$

For the remaining high-frequency terms j=k+1+r, r≥1, we have \(\omega_jh=R^r\omega_{k+1}h>R^r\) and \(W_j=3\cdot4^k 4^r\). Their sum in absolute value is at most

$$\sum_{r=1}^\infty\frac{3\cdot4^k4^r}{200^r}
=3\cdot4^k\frac{1/50}{1-1/50}
=\frac{3}{49}\,4^k. \tag{11}$$

Combining (10)–(11) proves uniformly in m,h, including k=0,

$$
\frac{D'(h)}{2h}\ \ge\
4^k\left(\frac56-\frac34-\frac3{49}\right)
= \frac{13}{588}\,4^k\ \ge\frac{13}{588}>0. \tag{12}
$$

If k=m the lower bound is even stronger. Formula (6) is now \(|\gamma'|=2^m\). By zero-padding the coordinates, for every d≥3 take m=\(\lfloor(d-1)/2\rfloor\). This proves (2) exactly and disproves the requested polynomial bound. No asymptotic estimates, numerical root-finding, or limiting construction are necessary for the disproof.

## 4. A sharper universal exponential base for the lower bound

Fix \(c<1/\beta\). Choose δ∈(0,1] sufficiently small that

$$A=1-\delta^2/6-\beta c>0.$$

Choose an integer R>1+c so large that

$$\frac{c}{\delta}\,\frac{(1+c)/R}{1-(1+c)/R}<A. \tag{13}$$

For each h>0, split the frequencies by the largest k with \(\omega_k h\le\delta\), again allowing k=0 or k=m. The contribution of 1 and the low-frequency terms is at least

$$\left(1-\frac{\delta^2}{6}\right)(1+c)^k.$$

If k<m, the first high-frequency term is bounded below by \(-\beta c(1+c)^k\), by the definition of β. For j=k+1+r, r≥1, we have \(\omega_jh>\delta R^r\), and hence the entire remaining tail in absolute value is at most

$$
\frac{c}{\delta}(1+c)^k\sum_{r\ge1}((1+c)/R)^r.
$$

Condition (13) makes the sum of these three bounds strictly positive, and in fact yields a positive dimension-independent lower bound \(\kappa(c,R,\delta)\) on (8) for all h>0, since \((1+c)^k\ge1\). If k=m the low contribution alone is positive. This proves (3) for all m. Taking the \(d\)-th root along the zero-padded construction, for each fixed c we get the lower bound \((1+c)^{1/4}\) for the liminf. Let c increase to \(1/\beta\) to obtain (4). This is a lower bound, not a claim that the exponential rate of the unrestricted optimum \(M_d\) equals the displayed base.

## 5. Rational polygonal curves also exhibit the exponential obstruction

We supply a stability observation useful for comparing with higher-dimensional polygonal-chain questions. For each fixed curve (5) the preceding estimates give a number \(\kappa>0\) such that \(D'(h)/(2h)\ge\kappa\) for every h>0. Differentiate the identity for squared chord lengths with respect to each endpoint. For s<t this gives

$$
\begin{aligned}
\gamma'(s)\cdot(\gamma(t)-\gamma(s))&=D'(t-s)/2\ge\kappa(t-s),\\
\gamma'(t)\cdot(\gamma(t)-\gamma(s))&=D'(t-s)/2\ge\kappa(t-s).
\end{aligned} \tag{14}
$$

These are the two endpoint conditions, with the same signs.

Let η be any absolutely continuous, piecewise C¹ curve on [0,1] whose derivative is uniformly within ε of γ' where it is defined, with essential uniform bound \(\|\eta'-\gamma'\|_\infty\le\varepsilon\). Then for all s<t,

$$
|(\eta(t)-\eta(s))-(\gamma(t)-\gamma(s))|\le\varepsilon(t-s).
$$

Write \(V=\|\gamma'\|_\infty\). For either differentiability endpoint q∈{s,t}, the difference between the corresponding dot products in (14) for η and γ is bounded by

$$
\varepsilon V(t-s)+(V+\varepsilon)\varepsilon(t-s)
=(2V\varepsilon+\varepsilon^2)(t-s).
$$

Choose ε so small that \(2V\varepsilon+\varepsilon^2<\kappa\). Then for either endpoint in the region of differentiability,

$$
\eta'(q)\cdot(\eta(t)-\eta(s))\ge
(\kappa-2V\varepsilon-\varepsilon^2)(t-s)>0.
$$

Fixing s and varying t shows that the squared chord length is strictly increasing as t moves forward away from s: the derivative has the stated positive sign almost everywhere, and absolute continuity allows integration across corners. Fixing t and varying s gives the analogous strict decreasing property as s moves toward t. Thus, extending the left endpoint backward or the right endpoint forward can only increase chord length, giving (1) for the perturbed curve. Strict increase holds for any strict extension when the interval has positive length; when the inner length is zero, a nonzero outer interval is also positive by integrating the same derivative inequality.

Now interpolate γ on uniform meshes of spacing \(1/N\) by straight segments. Uniform continuity of γ' on [0,1] makes the derivative of the interpolating polygonal path converge to γ' in essential sup norm (on each segment it is the average of γ' there). Consequently these polygonal paths satisfy (1) for all sufficiently fine meshes. Their lengths converge to \(\operatorname{length}(\gamma)\) by the uniform derivative approximation.

We may additionally round every interior mesh vertex to a rational vector within \(o(1/N)\) in Euclidean norm, retaining the two exact rational endpoints 0,e₁. This makes the additional change of each edge velocity at most \(2N\,o(1/N)=o(1)\), preserving the same derivative-margin argument. For sufficiently fine meshes the first-coordinate velocity also remains positive (since \(\gamma'_1=1\)), so the polygonal approximants are embedded. Thus the exponential lower bound is a supremum lower bound even when restricted to rational-coordinate polygonal curves. We do not claim that every polygonal approximation without a fine-mesh derivative margin necessarily preserves increasing chords.

## 6. Historical and current scope

- K. G. Binmore, *On Turan's lemma*, Bull. London Math. Soc. 3 (1971), 313–317; and D. G. Larman and P. McMullen, *Arcs with increasing chords*, Math. Proc. Cambridge Philos. Soc. 72 (1972), 205–207, are early sources on the length problem.
- G. Rote, *Curves with increasing chords*, Math. Proc. Cambridge Philos. Soc. 115 (1994), 1–12, proves the exact planar length bound 2π/3 and gives higher-dimensional bounds/examples. The present work does not change the planar optimality theorem.
- H. T. Croft, K. J. Falconer and R. K. Guy, *Unsolved Problems in Geometry*, Springer, 1991, Problem G3, discusses the classical problem.
- A. Dumitrescu and Zs. Lángi, *Arcs with increasing chords in R^d*, arXiv:2509.01580v1 (September 1, 2025). Actual full text, Theorem 1 and concluding Question 1:
https://arxiv.org/html/2509.01580v1#S5

We answer the concluding Question 1 from this last paper: the dimension-normalized worst possible length cannot have polynomial growth. The prior dimensional upper bound remains valid and much larger than our lower bound; the exact asymptotic growth of \(M_d\) and the exact extremizer in three dimensions are not determined. The explicit construction uses only elementary properties of the sinc function and standard orthogonal block geometry.


## Verification and source scope

The direct primary version 2509.01580v1 was read in full at the arXiv HTML link above, including its actual concluding Question 1 (the polynomial-in-d question). Rote's original paper and the nearby work on normed planar curves were checked and are distinguished. Three independent reconstructions of this proof checked the exact derivative identity, every frequency cutoff regime, the rational margin \(13/588\), the sharper parameter limit, and polygonal perturbation with both endpoint inequalities. No numerical computation is needed for the result. The current targeted literature screening and the World Research State and AI research registry screenings found no matching lacunary-helix exponential lower theorem; this is a scoped prior-art check, not a claim of refereed novelty.

