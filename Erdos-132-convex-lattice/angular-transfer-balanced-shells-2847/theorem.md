# Angular transfer for distinct radius pairs and a finite many-circle bound

**2847.** We give a bound on the overlap of two **distance distributions**, with all multiplicities retained. It uses ordered angular increments. When the two distance intervals have their ends ordered alike, a prescribed pair of steps has at most one starting point. When one interval lies strictly inside the other, a contraction instead saves a factor of two if the targets have matching gap data. This second case covers shared radii in the application.

## 1. The two bounds

**Angular estimate.** Consider two experiments about a common center $O$. In experiment 1 independently choose a uniform target in $A$ and a uniform pin in $B$, finite nonempty sets on circles of positive radii $R,S$ about $O$. In experiment 2 do this for $C,D$ on radii $R',S'$. The sets may overlap. Let $P,Q$ be the distributions of the two distances, including zero. Normalize their sizes by any $n>0$:
$$
       (|A|,|B|,|C|,|D|)=n(a,b,c,d).
$$
Suppose the radius tags $\{R,S\}$ and $\{R',S'\}$ are different as unordered pairs with repetitions. Put
$$
   [u,v]=[(R-S)^2,(R+S)^2],\qquad
   [w,z]=[(R'-S')^2,(R'+S')^2].
$$
Call these intervals comparable if $(u-w)(v-z)\ge0$. This includes a shared endpoint of the same kind.

The **gap data** of a target set consist of its size and the following multiset over unordered pairs of distinct targets:
* their minor angular separation in $(0,\pi]$;
* paired with it, the shorter cyclic rank gap (the smaller number of unit steps in the two directions around the target set).

In particular the data agree for the same target set, or when the two sets of unit directions are carried to each other by rotation or reflection. Equal cardinality alone is not the gap hypothesis.

Set $\omega=1$ if the intervals are comparable **or** the target sets $A,C$ have the same gap data. Otherwise set $\omega=2$. Write $[x]_+=\max(0,x)$ and $X=(72\omega/(n abcd))^{1/3}$. Then
$$
 \boxed{\quad n\sum_\ell P(\ell)Q(\ell)
     \le \frac4{nac}
       +\frac{X}{3}\left(2+\left[1-\frac{(a+c)X}{12}\right]_+^3\right).\quad} \tag{1}
$$
Targets and pins may be interchanged within either experiment before applying the estimate; use the corresponding fractions and gap test. The distinct-tag condition may not be dropped.

**Many-circle corollary.** Let $k\ge2$ be an integer. Let $P_0$ be a set of $n$ distinct planar points with
$$
                  n\ge16k^2(3k^2+4k+8).                          \tag{2}
$$
Suppose there are $k$ distinct concentric circles of positive radii each containing at least $4n/(5k)$ sites. Then **more than $n/75$** distinct positive distances in $P_0$ each occur on at most $n$ unordered pairs of the **whole** set. The remaining sites are arbitrary, including a possible center. For example $k=4$ requires $n\ge18{,}432$ and at least $n/5$ sites on each of the four circles. We do not assume the angles lie on a grid.

The corollary is for a specified distribution of sites in [Erdős–Pach #132](https://www.erdosproblems.com/132), not an unrestricted cutoff. We use [2744][torsion] and [2790][energy] only for that corollary. The estimate (1) is proved directly. See [sources and replay](sources.md) for prior angular methods, including Mehta and Davis, and for the relation to [2759, (8)][lag].

## 2. Transferring angles

For a minor angle $x\in[0,\pi]$ in the first experiment the squared distance is
$$
 \lambda(x)=R^2+S^2-2RS\cos x=u+(v-u)\sin^2(x/2).
$$
It increases strictly from $u$ to $v$, with derivative $\sqrt{(\lambda-u)(v-\lambda)}$ on the interior. The analogous expression for the second experiment increases strictly from $w$ to $z$. The two intervals cannot agree in both endpoints, since the sum and absolute difference recover the positive unordered pair of radii.

On the common range of squared distances let $y=F(x)$ be the increasing transfer to the second minor angle. If that range is empty or a point, there is no pair of different increasing matches. Otherwise $F$ is continuous on a closed interval and in its interior
$$
 F'(x)^2=\frac{(\lambda-u)(v-\lambda)}{(\lambda-w)(z-\lambda)}.
$$
The logarithmic derivative of the right side with respect to $\lambda$ is
$$
 \frac{u-w}{(\lambda-u)(\lambda-w)}
  +\frac{v-z}{(v-\lambda)(z-\lambda)}.                            \tag{3}
$$

Fix positive angular steps $\delta,\epsilon$. We count starts with
$$
                   F(x+\delta)-F(x)=\epsilon .                   \tag{4}
$$

* For comparable intervals, (3) has a strict constant sign; at least one numerator is nonzero. Thus $F'$ is strictly monotone, so the left side of (4) is strictly monotone on its domain. There is at most one start.
* Otherwise the intervals are strictly nested. Interchange experiments and steps if necessary so $w<u<v<z$. Then $0<F'(x)<1$ throughout the interior, and (3) decreases strictly from positive infinity to negative infinity. Thus $F'$ increases strictly up to one maximum and then decreases strictly. The derivative of the left side of (4) is positive while both arguments lie to the left of the maximum and negative while both lie to the right. On the intervening interval it decreases strictly, since $F'(x+\delta)$ decreases and $F'(x)$ increases. Hence there are at most two starts. Moreover $\epsilon<\delta$ by the mean value theorem.

These arguments include closed endpoints by continuity and the mean value theorem; a singleton domain of (4) is immediate. The step on the narrower range is always the larger one in the nested case.

**Two-start control.** For tags $\{(\sqrt3+1)/2,(\sqrt3-1)/2\}$ and $\{1,1\}$ the intervals are $[1,3]$ and $[0,4]$, and $F(x)=\arccos(\cos x/2)$. With $\delta=\pi/3$, both $\pi/6$ and $\pi/2$ give $\epsilon=\arcsin(\sqrt3/4)$. Thus a general one-start assertion would fail. This tests the root count, not sharpness of (1).

## 3. Successive matches

Write $m=an,\ p=bn,\ h=cn,\ q=dn$. For fixed pins take the targets on each side in two lists of increasing minor angle from the pin direction. For example use signed angles in $[0,\pi]$ in one list, those in $(-\pi,0)$ in the other, sorting by absolute value. Each list is a contiguous part of the cyclic target order in one direction. Its lengths increase strictly, even when zero occurs. Empty and singleton lists cause no problem.

For each of the four list pairs the equal lengths give an ordered partial matching. Join each match to its successor. For positive real lags $s,t$, charge a transition of directed rank gaps $i,j$ the tent
$$
                         [1-i/s-j/t]_+.
$$
The number of matches for these pins is at most
$$
              4+2m/s+2h/t+\text{sum of the charges}.              \tag{5}
$$
Indeed the last match costs at most one per list pair, and the gap costs telescope over spans at most $m,h$ on the respective sides, each repeated twice. For an upper bound on the charges one may replace the two gaps by the shorter cyclic rank gaps.

Fix one unordered target pair in $A$ and one in $C$, with their minor angular separations $\delta,\epsilon$. For a transition, each separation is precisely the corresponding increase of the angle from the pin direction: both targets lie on the same angular half. On each side there are at most two choices of the first target. With that choice and the starting minor angle fixed, the pin is unique if it exists. In fact a step less than $\pi$ determines the sign of the angular traversal by its directed short arc, hence the pin direction, and the pin radius is prescribed. A step equal to $\pi$ must start at angle zero and end at $\pi$, again fixing the pin direction. We used a single convention for the boundary angles, so no occurrence is counted on two lists.

Consequently, as the pins vary, the fixed target pairs give at most four transitions in the comparable case by (4), and at most eight otherwise. Each starting solution fixes both pins and hence a given transition at most once. There is no collinearity exclusion.

When the intervals are nested and $A,C$ have identical gap data, take $s=t$. The tent on the shorter ranks is symmetric in the two target pairs. In summing over the two identical multisets of gap data, at most half the total weight remains under the strict ordering of angular steps required by §2. Indeed interchanging the two records has the same weight and reverses the inequality; equal angular steps give no match. We therefore get factor four in this case as well. This argument uses paired angular and rank data, not only a count of angles.

For each positive integer shorter rank gap there are at most $m$ unordered pairs in $A$ and at most $h$ in $C$, including the half-cycle case. Thus in all cases the total charge over the pin pairs is bounded by
$$
                   4\omega m h\sum_{i,j\ge1}[1-i/s-j/t]_+ .
$$
For nested intervals with $\omega=1$ the equality $s=t$ is required in this statement. We also have the midpoint bound
$$
 \sum_{i,j\ge1}[1-i/s-j/t]_+
   \le \int_{1/2}^{\infty}\int_{1/2}^{\infty}[1-x/s-y/t]_+\,dx\,dy
   =\frac{st}6\left[1-\frac1{2s}-\frac1{2t}\right]_+^3.           \tag{6}
$$
Each summand is bounded by the integral on its unit square by convexity.

The total match count over all pin pairs is $mphq\sum_\ell P(\ell)Q(\ell)$. Summing (5), applying (6) and normalizing gives the more general inequality
$$
 n\sum_\ell P(\ell)Q(\ell)
 \le \frac4{nac}+\frac2{cs}+\frac2{at}
    +\frac{4\omega st}{6nbd}
          \left[1-\frac1{2s}-\frac1{2t}\right]_+^3 .
$$
Set $s=6/(cX)$ and $t=6/(aX)$. These are equal when the gap data agree. The last three prefactors are all $X/3$, giving (1).

The distinct-tag hypothesis is essential. If all four sets are the same regular $n$-gon, the common distribution has at most $\lfloor n/2\rfloor+1$ labels, so the left side of (1) is at least $n/(\lfloor n/2\rfloor+1)$, while the proposed right side would tend to zero.

## 4. The balanced-shell application

Assume (2) and put $\lambda=4/(5k)$. Choose the same number $m=\lceil\lambda n\rceil$ of sites on each of the $k$ circles, using one fixed subset per circle for all comparisons. Let $L$ be the number of positive distances in the full set and $K$ the number that occur on at most $n$ unordered pairs there.

Suppose $K\le n/75$. By [2744, Theorem (1)][torsion], on any one of our circles every set of sites with pairwise angular differences rational in turns has size $M$ satisfying $M^2<48n$. Indeed taking a common denominator places the set in a regular polygon, and the cited result uses global multiplicities in the original set.

For each of the $J=k(k+1)/2$ tags, including repetitions, let $P_i$ denote the distance distribution of two independent uniform sites on its selected circles. Put $\langle P_i,P_j\rangle_n=n\sum_\ell P_i(\ell)P_j(\ell)$. For a single tag apply [2790, (1)][energy] to angular differences of the two sets of size $m$, with fiber bound $M$ the actual maximum size in either set. The order is on the quotient by torsion of the group generated by the angles in turns, so the fibers are exactly the rational-difference classes. The sum of squares of signed angular multiplicities is at most $(2m^3+mM^2)/3$. Distances identify at most two differences, related by sign. Hence
$$
     \langle P_i,P_i\rangle_n
         \le \frac{2n}{m}\left(\frac23+\frac{M^2}{3m^2}\right)
         \le \frac2\lambda\left(\frac23+\frac{16}{n\lambda^2}\right). \tag{7}
$$

At least
$$
                   G=(k+1)\binom k2+\binom k3
$$
unordered pairs of distinct tags admit $\omega=1$. For each radius the $k$ tags containing it give $\binom k2$ pairs with a common target: use this very same selected set on both sides. Such tag pairs share exactly one radius. Two different repeated tags give another $\binom k2$ comparable pairs since both lower ends are zero. Finally for each three radii in increasing order, the first radius repeated and the other two paired give comparable intervals: the first interval begins at zero and ends below the second upper end. The three counts are disjoint.

Define
$$
  \rho=\frac{2G}{J^2}=\frac{4(k-1)(4k+1)}{3k(k+1)^2},
  \qquad
  f(x)=\frac{x}{3}\big(2+[1-\lambda x/6]_+^3\big),
  \qquad x_j=\left(\frac{72j}{n\lambda^4}\right)^{1/3}.
$$
The function $f$ is increasing for $x\ge0$: for $0\le y=\lambda x/6\le1$ its derivative is $(2+(1-y)^2(1-4y))/3$, where $(1-y)^2(1-4y)\ge-1/4$. For larger arguments the derivative is $2/3$. Since all four size fractions in (1) are $m/n\ge\lambda$, the correction there is at most $f(x_\omega)$.

For the uniform mixture $P_*=(\sum_i P_i)/J$, (1) and (7) now give
$$
 \langle P_*,P_*\rangle_n
 \le \frac2{J\lambda}\left(\frac23+\frac{16}{n\lambda^2}\right)
   +\left(1-\frac1J\right)\frac4{n\lambda^2}
   +\rho f(x_1)+(1-1/J-\rho)f(x_2).                              \tag{8}
$$

### One rational comparison for all $k$

The right side of (8) is nonincreasing in $n$, so take $n=16k^2 B$ where $B=3k^2+4k+8$. Put
$$
 W=k^2+4k/9+2/5,\qquad
 y_1=\frac{771k^2}{500W},\qquad y_2=\frac{1943k^2}{1000W}.
$$
We have $Bk^4>3W^3$ for $k\ge2$ by the polynomial check below. Since $(771/500)^3>1875/512$ and $(1943/1000)^3>1875/256$,
$$
            x_j^3=\frac{5625j k^2}{512B}<y_j^3 \quad (j=1,2).
$$
Also $0<\lambda y_j/6<1$. A rational upper bound for (8) is therefore
$$
 H(k)=\frac5{k+1}\left(\frac23+\frac{25}{16B}\right)
     +\left(1-\frac1J\right)\frac{25}{64B}
     +\rho f(y_1)+(1-1/J-\rho) f(y_2).
$$
We claim $H(k)<1943/1000$. Here is an exact finite certificate for both polynomial signs. Use
$$
 A(k)=Bk^4-3W^3,\qquad
 C(k)=\left(\frac{1943}{1000}-H(k)\right)k(k+1)^2 B W^4 .
$$
They are polynomials of degree at most 6 and 13 respectively. In the second expression use the untruncated cubic in $f(y_j)$: its argument in the cube is $1-2y_j/(15k)$, so $W^4$ clears that term including the prefactor. The remaining denominators divide the displayed factor up to constants. The signs of $\Delta^i A(2)$ for $0\le i\le6$ and $\Delta^i C(2)$ for $0\le i\le13$, where $\Delta P(k)=P(k+1)-P(k)$, are respectively
$$
            +++++00,\qquad +++++++++++++0 .
$$
The [checker](verify.py) obtains these signs by exact substitution and iterated subtraction. Newton's formula $P(k)=\sum_i\binom{k-2}i\Delta^iP(2)$ gives strict positivity at every integer $k\ge2$. This verifies (8) is less than $1943/1000$.

There are at most $L+1$ labels in the mixture, including zero. By Cauchy–Schwarz, $n/(L+1)\le\langle P_*,P_*\rangle_n$, so $L>1000n/1943-1$. Each positive distance not counted by $K$ uses at least $n+1$ unordered pairs. Therefore
$$
    \frac Kn\ge\frac Ln-\frac{n-1}{2(n+1)}
       >\frac{1000}{1943}-\frac12-\frac1{n(n+1)}
       >\frac1{75}
$$
since $n\ge1792$ by (2). This contradicts the supposition and proves the corollary. $\square$

[torsion]: https://github.com/blakestone-x/math/blob/3f5ed43185bdc0731704c327f2021167f50d0557/Erdos-132-convex-lattice/torsion-path-projection-2744/theorem.md
[energy]: https://github.com/blakestone-x/math/blob/26b762606e5462cfc5bf2e42218831f236ac7585/Erdos-132-convex-lattice/ordered-fiber-angular-energy-2790/theorem.md
[lag]: https://github.com/blakestone-x/math/blob/ebd9041cd8ee87ba21b8c12493fcd2f0b5e3ad28/Erdos-132-convex-lattice/adjacent-mixed-profiles-terminal-2759/theorem.md
