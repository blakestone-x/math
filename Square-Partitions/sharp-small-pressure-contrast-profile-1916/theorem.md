# The sharp area-spread profile of planar clusters at small pressure contrast

**Abstract.** At exactly equal pressure a four-cell configuration and configurations of unbounded size can tie for the smallest area spread outside four basic types. Allow a small positive pressure contrast, and the tie breaks. The exact minimum is attained by a symmetric four-cell cluster with its two triangular cells at the maximum allowed pressure and its two quadrangular cells at the minimum. All other connected topologies incur a strictly smaller first-order drop. Neither stability nor perimeter minimization is assumed.

## 1. The profile

Consider a nonempty compact finite network in the plane consisting of positive-length circular arcs and segments meeting at trivalent $120^\circ$ junctions, with isolated circles allowed and no other intersections or contacts. Faces are connected components of the complement. The two sides of every edge are distinct faces. Use unit tensions, pressure zero on the unbounded face and positive pressure $p_i$ on every bounded face. Signed curvature of each directed edge equals left pressure minus right pressure. There are no walls or periodic identifications. Write
$$
 p_-=\min_i p_i,\quad p_+=\max_i p_i,\qquad
 W=p_-^2(\max_i A_i-\min_i A_i)
$$
for the pressure extremes and normalized area range of **all individual bounded faces**. The normalization is global, not by separate components. No hypothesis is imposed on nesting or repeated exterior contacts.

Call a network **standard in type** if there is no nesting and all its connected components have one and the same plane incidence type from this list:

* a disk;
* a double, with two cells sharing an edge;
* a triple, with three cells meeting at a junction;
* a six-petal flower, with one interior hexagon and six cyclically arranged exposed cells touching it.

Here the incidences are those of [the four models of 1888](https://github.com/blakestone-x/math/blob/c9187dae67ee8b1abda4025e6380990226d58c10/Square-Partitions/equal-area-equal-pressure-classification-1888/theorem.md), without requiring their symmetry. All other networks are called exceptions, including a mixture of a double and a triple. We exclude all networks standard in type when minimizing $W$.

**Theorem.** There exists an absolute $\tau_0>0$ such that for every $0<\tau<\tau_0$ the following sharp profile holds:
$$
  \boxed{\quad \min_{\rm exceptions,\ p_+/p_-\le1+\tau} W=\Phi(\tau).\quad}
$$
Normalize lengths by multiplying by $p_-$ so the minimum pressure becomes one. The minimizing connected network is unique up to rigid motions and relabelling. It is the **deformed rhombus** specified in §2: two quadrangular faces sharing the central seam have pressure one, and two triangular faces each adjacent to both have pressure $1+\tau$. The terms triangular and quadrangular count sides, which may be curved. Without connectedness, every minimizer consists of disjoint congruent copies of this same cluster, and conversely. In particular the pressure-ratio cap is attained.

$\Phi$ is analytic near zero, with
$$
 \Phi(\tau)=\underbrace{\frac\pi6-\frac1{4\sqrt3}}_{W_*}
      -\left(\pi+\frac{58}{9\sqrt3}\right)\tau+O(\tau^2).
$$
The value at zero is the [sharp common-pressure threshold of 1904](https://github.com/blakestone-x/math/blob/bd74ea507336db40a5743bdae5e2de905aab68f1/Square-Partitions/sharp-common-pressure-area-spread-1904/theorem.md), but the uniqueness conclusion does **not** extend to $\tau=0$. At zero, connected examples with $16+9k$ faces also attain $W_*$ for every integer $k\ge0$. The present theorem gives no numerical lower bound on $\tau_0$ and does not assert how far the profile continues.

## 2. An elementary formula and attaining example

For the two spine faces use radius one, with sites $(0,0),(1,0)$. For the two ears use
$$
 r=\frac1{1+\tau},\quad
 O_{\rm top,bottom}=(1/2,\pm a),\quad a=\sqrt{r^2-r+3/4}.
$$
The sites here are the centers of exterior arcs. Put
$$
 T=r^2-r+1,\quad
 u=\frac{2-r-2\sqrt3\,ar}{4T},\quad
 v=\frac{2(2-r)a+\sqrt3 r}{4T},\qquad
 w=\frac{3-r}{4a+2\sqrt3 r}.
$$
The upper left exterior junction is $(u,v)$ and the upper internal junction $(1/2,w)$; the rest are their reflections about the two axes $X=1/2,Y=0$. These follow by intersecting the corresponding exterior circles and solving
$$
            (w-a)^2-r^2=r(w^2-3/4)
$$
on the branch with $w=1/(2\sqrt3)$ when $r=1$. The spine seam is straight. Join the upper left junctions by the short arc of curvature $\tau$ with the upper face on the left, and use the reflections for the other three contacts. Complete by the outward circle arcs. The resulting network is embedded and satisfies the equilibrium and pressure conditions for small $\tau$ by the [local construction](slopes.md#1-area-coordinates-for-the-calculation), since it is the continuous continuation of the common-pressure rhombus.

The adjacent inner arc has turn $\theta=2\arcsin(\tau d/2)$ where $d=\sqrt{(1/2-u)^2+(v-w)^2}$. The outer turns are $\alpha=\pi-2\theta$ on an ear and $\beta=2\pi/3+2\theta$ on a spine face by the $60^\circ$ corner turns. The range is ear area minus spine area for all sufficiently small $\tau$. Thus
$$
 \boxed{\displaystyle
 \Phi(\tau)= -2w(1/2-u)
       +\tfrac12 r^2(\alpha-\sin\alpha)
       -\tfrac12(\beta-\sin\beta)
       +\frac{2(\theta-\sin\theta)}{\tau^2}.}                      \tag{1}
$$
Indeed the chordal ear triangle has area $(1/2-u)(v-w)$ and the spine trapezoid has area $(1/2-u)(v+w)$. Each of the two short-arc segments is added to the ear and subtracted from the spine. This gives the last term, with removable singularity as $\theta=O(\tau)$. This calculation is local near $\tau=0$: no choice of a distant angular branch is needed.

## 3. Proof of optimality and of the equality cases

The proof has two independent gates.

* [Boundary structure](structure.md) uses the [geometric lemmas of 1901](https://github.com/blakestone-x/math/blob/3542cfbaf7c5e540d86e9066afb7172575cb3bfd/Square-Partitions/near-equal-pressure-topology-gap-1901/geometry.md) with a new six-side bound and an Euler charge argument. Its compactness hypothesis only requires $p_+/p_-\to1,\ W\le W_*+o(1)$; it permits unbounded numbers of faces and vanishing lengths. It does not invoke the slope comparisons.
* [Area derivatives and slope separation](slopes.md) analyzes three finite patches. It applies to the outputs of the structural argument. In the nonstandard large-component case only a specified pair of adjacent faces is expanded; the rate at which other faces or offsets may degenerate does not enter.

Suppose the conclusion fails along a sequence $\tau\downarrow0$. We can choose exceptions with $p_+/p_-\le1+\tau$ and $W\le\Phi(\tau)$ that are not disjoint copies of the prescribed rhombus: copies do attain this value by §2. Work throughout in the above normalized lengths, with areas denoted by $B_i$ and radii $R_i=1/p_i$ after rescaling the pressures into $[1,1+\tau]$. Write
$$
                K=\pi+\frac{58}{9\sqrt3}.
$$
By [the rhombus optimization](slopes.md#2-optimizing-the-rhombus), $\Phi(\tau)=W_*-K\tau+O(\tau^2)$.

By the structural conclusion, nesting is eventually absent. No component outside the standard four and the rhombus topology can occur infinitely often: select such components and take a subsequence. They must yield a pair $F,J$ of case 3 there. By [the contact comparison](slopes.md#3-differentiating-a-three-to-four-boundary-step), for a constant $L<K$,
$$
    W\ge B_F-B_J\ge W_*-(L+o(1))\tau>\Phi(\tau),
$$
a contradiction. For any selection of components of rhombus topology the structural conclusion gives a common-pressure rhombus limit (case 3 is impossible because neither spine face has four bounded neighbors). Consequently every such component is eventually in the local neighborhood of the rhombus optimization, uniformly by selection. Within each such component its area range is at least $\Phi(\tau)$, with equality only for the stated radii and geometry. Thus every rhombus present must be the prescribed one in the global normalization, and the whole network's area interval then coincides with its area interval.

It remains to rule out mixing. The limiting mean areas of components of the four standard types are
$$
                    \pi,\qquad B_2=\frac{2\pi}3+\frac{\sqrt3}4,
 \qquad B_3=\frac\pi2+\frac1{\sqrt3},\qquad
 B_7=\frac{3\sqrt3+2\pi}7 ,
$$
respectively, by [1888](https://github.com/blakestone-x/math/blob/c9187dae67ee8b1abda4025e6380990226d58c10/Square-Partitions/equal-area-equal-pressure-classification-1888/theorem.md); the flower mean does not depend on the central parameter. Selecting one component of each relevant type and taking subsequences is enough.

* If there is no rhombus, at least two distinct standard types must occur because the network is an exception. Only $B_2-B_3=W_*$ can be as small as $W_*$ among differences of distinct means. The [mean comparison](slopes.md#4-comparing-the-double-and-the-triple) gives $W\ge W_*-2B_2\tau-O(\tau^2)>\Phi(\tau)$ since $2B_2<K$.
* If there is a rhombus, its limiting interval is $[B_3-W_*, B_3]$. The disk and double means exceed that interval, and $B_7<B_3-W_*$. Thus the only possible other standard type is a triple. Its mean is at least $B_3-2B_3\tau-O(\tau^2)$, whereas the rhombus upper endpoint is $B_3-H\tau+O(\tau^2)$, where $H=\pi+38/(9\sqrt3)>2B_3$ by [the ear derivative](slopes.md#2-optimizing-the-rhombus). This is impossible for small positive $\tau$.

All alternatives contradict the chosen sequence. This proves the theorem, with a single threshold independent of network size or number of components. The same argument for connected exceptions other than the rhombus gives $\limsup (W_*-W)/\tau\le L<K$ along any sequence with $p_+/p_-\le1+\tau$, $\tau\downarrow0$: a violating selection would itself have $W\le W_*+o(1)$.

## 4. A qualitative consequence

For each fixed $0<\eta<W_*$ there is an $\epsilon_\eta>0$ such that $p_+/p_-\le1+\epsilon_\eta$ and $W\le W_*-\eta$ force a standard type. In sequences with this fixed area bound and pressure ratio tending to one, any selected component has a subsequence converging at the normalized scale, after rigid motions and relabelling, to its nondegenerate common-pressure model, by [Gate I](structure.md). The flower limit satisfies $(7\sqrt3/12)|D^2-D_*^2|\le W_*-\eta$ in the notation there. Sharpness of the limiting constant already follows from the four-face example at zero contrast. This improvement of the smaller cutoff in 1901 does not require an explicit bound on $\epsilon_\eta$.

[Sources and reproduction](sources.md) · [Exact local checks](check.py) · [Expected output](replay.txt)
