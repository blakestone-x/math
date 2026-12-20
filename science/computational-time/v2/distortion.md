# How much error can a nonlinear spacetime fit hide?

## Theorem. Finite data, arbitrary target dimension and a linear test

Let $C$ be a closed, pointed, full-dimensional convex cone in $V=\mathbb R^D$, $D\ge2$. Let $T$ be continuous on $C$, positive on its interior, zero on its boundary and homogeneous of degree one. Write $x\prec y$ for a difference in the interior. No triangle inequality is needed. Define $Q(t,z)=t^2-\|z\|^2$. A forward fit of factor $K\ge1$ for a subset $S$ assigns points $F(x)$ in a one-time-coordinate Minkowski space so that, for all $x\prec y$ in $S$, the differences are future timelike and
$$
T(y-x)\le\sqrt{Q(F(y)-F(x))}\le K T(y-x).\tag{1}
$$
A common change of units can always be absorbed in $F$. There is **no** constraint on pairs outside this strict relation, including null pairs. Each fit may choose a different finite spatial dimension.

These three conditions are equivalent.

1. Every finite subset of one fixed nonempty open set admits such a fit.
2. One linear map into Minkowski space with $D-1$ spatial coordinates gives a fit on all of $V$.
3. $C$ is a Lorentz cone up to a linear change of basis, and a positive scaling of the canonical Lorentz duration lies between $T$ and $KT$ everywhere on $C$.

Thus even the best worst-case factor over finite datasets equals the best linear factor, allowing infinity. No prior regularity of the fits is assumed. The statement is about a single factor for all resolutions. A different finite factor is always available for each individual finite set.

## Proof

**Fix two anchors.** By translation, contraction and homogeneity the finite-set premise holds for all of $V$. Take rational coordinates, a rational interior point $e$, and increasing finite sets exhausting $\mathbb Q^D$, each containing $0,e$. Translate and boost every fit so that $F(0)=0$ and $F(e)=(a,0)$, with $T(e)\le a\le K T(e)$. For any fixed rational $x$ choose integer $N>1$ so that $-Ne\prec x\prec Ne$. Eventually these points are all present. For $y=\pm Ne$ the two squared separations to the anchors bound its time component by the identity
$$
t_y=\frac{Q(F(y))-Q(F(y)-F(e))+a^2}{2a}.
$$
Its spatial norm is bounded by $|t_y|$. Since $F(x)$ is in the timelike interval between these bounds, its time and spatial norm are bounded independently of the target dimension for this fixed $x$.

**Pass to a Hilbert space.** Extract a common subsequence along which all rational-point time coordinates and pairwise spatial inner products converge. Every finite block of the limiting Gram matrix is positive semidefinite. Quotient the real vector space on countably many formal generators by its zero-norm subspace and complete. This realizes those inner products in a separable Hilbert space $H$. The limiting map on rational points still satisfies (1) as the lower bound is strictly positive on the required pairs. If the target spatial dimension was bounded above by $d$, all Gram minors of order $d+1$ vanish, so $\dim H\le d$.

**Fill the gaps.** For every real $x$, including rational $x$, choose a strictly increasing rational sequence $x_j\prec x$ tending to $x$. Such sequences exist by density, for example by approximating $x-2^{-j}e$ with sufficiently small errors. Any fixed rational $y\prec x$ precedes all sufficiently late terms. The image times increase and are bounded above by the time of a fixed future rational point. Spatial increments have norm bounded by the respective time increments, hence the images converge. Interleaving cofinal subsequences proves uniqueness. Write $G(x)$ for this limit. It may replace an original rational value at a discontinuity. For $x\prec y$, simultaneous limits preserve (1). If $y-x\in C$ is on the boundary, every rational predecessor of $x$ strictly precedes $y$, hence also precedes sufficiently late rational approximants to $y$. Taking the two limits successively gives $G(y)-G(x)$ in the closed Hilbert Lorentz cone.

**Differentiate once.** We now have an everywhere-defined cone-monotone map from finite-dimensional $V$ to $\mathbb R\oplus H$. The target Hilbert space has the Radon–Nikodym property. Its positive cone has a bounded base at $t=1$, and the domain cone has nonempty interior. By [Jakub Duda, Corollary 5.4](https://arxiv.org/pdf/math/0510678#page=10), $G$ has a linear Gâteaux derivative $L$ at some point. Equivalently apply Corollary 5.3 with the auxiliary convex function zero, since $\sqrt 2$ times the time component dominates forward changes in the Hilbert norm. Apply (1) to positive multiples of every interior direction and take the derivative there. The quadratic form $q(v)=Q(Lv)$ satisfies
$$
T(v)^2\le q(v)\le K^2T(v)^2\quad(v\in C)
$$
by continuity, and the interior maps into the future timelike component.

**Identify the cone.** Let $B$ polarize $q$. On $W=\ker B(e,\cdot)$, the image is Lorentz-orthogonal to the timelike vector $Le$, so $q\le0$. If $q(w)=0$ for nonzero $w\in W$, then $q(e+tw)$ is constant positive. At least one half-line must meet the boundary in finite distance, or closedness would put both $w$ and $-w$ in $C$. This contradicts the boundary condition. Thus $q$ is negative definite on $W$. The open positive component of $q$ containing $e$ is precisely $\operatorname{int}C$, since it cannot cross a zero boundary and conversely the interior is connected and positive. Completing the square gives a linear realization in $D$ spacetime coordinates.

A Lorentz form is unique up to a positive multiplier on a fixed cone. In coordinates where the cone is $t\ge\|z\|$, write any competing quadratic as $a t^2+2t b\cdot z+z^\top Mz$. Its values on $(1,\pm v)$ vanish for all unit $v$, forcing $b=0$ and $M=-aI$. This proves all claimed equivalences. The argument also shows that a bound of fewer than $D-1$ spatial coordinates is impossible. The case of equality of the optimal factors follows by using the finite-subset premise at every factor above its infimum.

## Consequences for random computational networks

The cone clock of [the shape theorem](depthshape.md) satisfies all the hypotheses. On a Lorentz cone, the determinant-one automorphisms preserve the sampling law and act transitively on each fixed proper-duration shell. Thus its clock is exactly the canonical duration after one calibration. On every other cone **arbitrarily large distortion is unavoidable**.

Here is the finite-sample version. Sample $n$ independent uniform events in a bounded order interval with nonempty interior. Let $H_n$ be the longest chain in links and $D$ the ambient dimension. For every non-Lorentz cone and every fixed $K$, there exist $a,b>0$ for which, with probability tending to one, every flat fit at any common scale and any spatial dimension fails on at least $bn^2$ forward pairs satisfying $H_n\ge a n^{1/D}$.

Indeed, take a finite witness to failure at a larger factor $K'>K$ inside the sampling interval. Keep only its strict comparable pairs. Around each witness point select disjoint open neighborhoods so small that all the required comparisons persist. Uniform convergence of normalized heights in the shape theorem ensures that all representative choices have heights within factors $1\pm\delta$ of the prescribed witness durations after one normalization, with high probability. Take $K(1+\delta)/(1-\delta)<K'$. A fit passing every required pair for some tuple would fit the witness at $K'$ after rescaling. Every required height is macroscopic since their limiting values have a positive minimum. With high probability each neighborhood has at least $\rho n$ events for some $\rho>0$. Select one representative uniformly and independently per neighborhood. Every tuple fails at least one of the $J$ required comparisons, so one neighborhood pair has a failure fraction at least $1/J$. There are at least $\rho^2n^2/J$ failures. The high-probability sample conditions are independent of the fitted map, dimension and units.

The constants can be extremely small and this proof is nonconstructive. Even a Lorentz limit need not fit every microscopic pair in a finite sample. The implication in the other direction is uniform on sets with normalized duration bounded away from zero. This is a flat-target theorem. A changing family of curved target spaces is outside it.

## A local curved-target consequence

For a single map from an open set into a fixed smooth strongly causal, second-countable Lorentzian manifold, assume (1) with the target time separation, including forward chronology. The same necessity holds. Here is a localization argument so that curvature and discontinuities are explicit.

Cover the manifold by countably many causally convex neighborhoods with closures inside convex normal charts, in which causal displacements lie in a fixed closed wider coordinate Lorentz cone. Such neighborhoods follow from strong causality and continuity of the metric. See [Minguzzi, Lorentzian causality theory](https://doi.org/10.1007/s41114-019-0019-x). Two points on an increasing uncountable source segment must map to the same chart neighborhood. All points of the open order interval between them also map there, by causal convexity. On this interval the coordinate map is cone-monotone for strict pairs into the wider cone.

Pass to past limits as above on a smaller interval. Its image remains in the compact chart closure. For each strict pair the squared time separation of its approximants is the smooth signed squared geodesic interval in the normal chart, since all connecting causal curves stay there. This local smooth comparison survives the limit. To apply the global differentiation theorem, choose a still smaller closed order interval $[a,b]$ there. Outside it, assign the top image to every point in $a+C$ and the bottom image to every point outside $a+C$. Keep the past-limit map on $[a,b]$. This is monotone into the wider cone. Indeed a point above $a$ but outside the interval cannot precede an interval point. Apply Duda's almost-everywhere conclusion inside its open interior. At a differentiability point the signed squared interval has leading term $g_{G(x)}(L v,L v)$ along $x+t v$ after division by $t^2$, by the differential of the inverse exponential map. The same quadratic argument gives necessity. This conclusion does not provide compactness for independently changing curved targets.

The argument uses a previous differentiability theorem. The finite-set reduction, the varying-dimension conclusion and their application to sampled depth are proposed here for review, without a priority claim.
