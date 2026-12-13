# A diameter eleven-cycle with at least one attached leaf

**Theorem.** Let the whole diameter graph of $n$ distinct planar points consist of one cycle of length eleven, at least one pendant edge at a cycle vertex, any further pendant edges at cycle vertices, and arbitrary isolates. Normalize the largest three distinct distances to $D>1>d$. If both $1,d$ occur on more than $n$ unordered pairs, the minimum distance $m$ occurs on at most $n$ unordered pairs.

Consequently this class has two rare distances, the diameter and one of $1,d,m$. The no-leaf case is treated separately in [2152](../odd-diameter-cycles-seven-nine-eleven-2152/theorem.md), with potentially different witnesses. No smaller cycle is addressed here.

This proof requires the split-angle and minimum ledgers in [2176](../large-odd-diameter-cycles-with-pendants-2176/theorem.md); we transfer the arguments, not the statement for $h\ge13$. Use its notation and assume both richness inequalities. The [rational guards](guards.py) reproduce the changed arithmetic with Python 3.

## 1. Twelve terms for an eleven-cycle

The core alone gives $D<5/4$, nonmate distances at most one, core sides at most $d$, angles summing to $\pi$ in $(0,\pi/3)$, and existence of at least three lengths by [2095 §1](../simple-odd-diameter-cycle-structure-2095/theorem.md). The diameter crossing and list arguments of [2176 §2](../large-odd-diameter-cycles-with-pendants-2176/active.md) apply without its sharper scale bound. In particular consecutive full angles give $F(\theta_i,\theta_{i+1})\ge p$, and at the first pair on each interface $F(g_i^+,g_{i+1}^-)\ge p$.

Let $\theta_*$ solve $F(\theta_*,\theta_*)=p$, equivalently $2\cos\theta_*-1=1/D$ on $(0,\pi/3)$. Any pair $u,v$ with $F(u,v)\ge p$ in this angle range has sum at least $2\theta_*$: at fixed sum the product of the half-angle sines is maximized at equality and $F$ is increasing.

Choose **one** loaded index, numbered $0$. Pair the following twelve terms:
$$
 (g_0^+,\theta_1),\quad
 (\theta_2,\theta_3),\quad
 (\theta_4,\theta_5),\quad
 (\theta_6,\theta_7),\quad
 (\theta_8,\theta_9),\quad
 (\theta_{10},g_0^-).
$$
The first and last pairs dominate their first-gap tests by monotonicity, even if their other index is loaded. The four middle pairs use full angles; other loaded indices are not split. Thus every full angle except $\theta_0$ is used once and only the two end gaps from list $0$ replace $\theta_0$. With one leaf the gaps meet but have disjoint interiors, and with several their sum can only decrease. Hence
$$
 12\theta_*\le\pi,\qquad
 D\le(2\cos(\pi/12)-1)^{-1}<1.0732,\qquad
              0<\sigma<.0732,\qquad p<.152.                \tag{1}
$$

## 2. Angular and active ledgers

Here are the changes for [2176 §§2–4](../large-odd-diameter-cycles-with-pendants-2176/active.md).

* The active-array enumeration uses index offsets through four and their reflections, distinct modulo eleven. The corner comparison of 2107 used there needs $D<5/4$, not $D<1.062$. All full and first spacings still satisfy 2176 (1). The selected incidence proof of $d>2-D$ and the 2095 contraction use $D<5/4$ throughout. Thus $d>.9268$ and $D^2<1+d^2$. In the reflected extra-contact test $2\cos(\Theta/2)/D>1$ still holds. The list, contact and unused-place counts through 2176 (5) are unchanged.
* For each loaded $\Theta=2x$ there are still at least three distinct ordinary indices with angle $\lambda$ by the odd two-step shift argument. There are now **seven** spare angles after those three and $\Theta$. Each exceeds $\sigma$ by the first-spacing bound and $D<2/\sqrt3$. Thus $3\lambda/2<\pi/2-x-3.5\sigma$. The same estimate $\psi_\lambda-\lambda<\sigma/\sqrt3$ yields
$$
 \cos(\lambda/2+\psi_\lambda)>\sin(x+2.9\sigma)
   =\sin x+\int_x^{x+2.9\sigma}\cos t\,dt>\sin x+2\sigma .
$$
Indeed $x+2.9\sigma<.74$ and $\cos(.74)>.73$. The deduction of $\rho>\sin x$ and the prohibition of loaded junctions therefore remain valid.
* In the far-target test 2176 (7) keep $y=.312$ as cutoff. For $y\le.312$ we retain $4\sin y<1.23$ and $x+y<.836$. The competing lower bound becomes
$$
 \cos(x+y)+\sqrt{D^{-2}-\sin^2(x+y)}
       >.669+\sqrt{.868-.743^2}>1.23 .
$$
This holds even at $D=1.0732$. Thus only one end of a loaded list can have a far substitution. The ratio bound $1.374(.867-.161)<1$ excluding a same-end second is unchanged, as are the charges to $W_i$.

In [2176 §§5–7](../large-odd-diameter-cycles-with-pendants-2176/level.md), $3\lambda+2\tau\le\pi$ for the strict alternative is unchanged. When both boundaries use the same loaded exterior index the remaining ordinary path has ten alternating entries rather than at least twelve. It still gives $5\lambda+5\tau\le\pi$, more than needed. All other checks use the same charge bounds and the local thresholds $h\ge9,D<1.14$ for 2117 and 2151. This proves the same symmetric level with $\theta=\theta_*\le\pi/12$.

## 3. Scale and payments at equality

With $x=\theta/2$, $G=\cos x$, $A_0=\sqrt{1-D^2\sin^2 x}$, $M=w(\theta)$ we have
$$
 G>.991,\qquad A_0>.990,\qquad
          \sigma<M<\sigma/.990<.074,\quad m\le M.
$$
Here $D^2\sin^2 x=D\sigma/4$. The identities of [2167 §2](../large-simple-odd-diameter-cycles-2167/theorem.md) and 2176 (11) remain
$$
     \delta=2M\cos(3x)-M^2=p(1-2MG/D).
$$
Since $x^2\le\tan^2 x=\sigma/(4D-\sigma)<\sigma/4$, the same increasing quadratic on $[0,.074]$ gives
$$
 s:=\delta/m>2-13m/4\ge1.7595,\qquad
 D-d=\sigma+\delta/(1+d)>1.86m.                          \tag{2}
$$
The second inequality uses $\sigma>.990m$. Also $D+p<1.226$, so $M^2<\sigma/(D+p)$. As before $\rho=(1-M^2)/D^2>1/(D+p)$ gives $\rho>d^2/D$, excluding all far substitutions and making $W_i=E_i$.

The missing-interface count 2176 (12) has no further scale bounds. In the one-leaf, both-seconds case of [2176 §8](../large-odd-diameter-cycles-with-pendants-2176/minimum.md), if $A\le\theta$ the cosine in the denominator is at least $\cos(5\pi/24)>.79$. Hence $1-\rho<1.81\sigma$ as before, whereas $2MG/D>1.84\sigma$. This gives $A>\theta>B$ and the same strict midpoint obstruction, so 2176 (13) holds. All other counts in that section are integer inequalities.

## 4. Minimum estimates with the new constants

We check [2167 §§2–4](../large-simple-odd-diameter-cycles-2167/theorem.md) as used in 2176 (14). As in 2176 the estimates here are on core vertices and isolates with minimum **separation** at least $m$, without renumbering ranks when leaves are omitted.

**Aligned exclusion.** For a selected junction at angle $\theta_i\le\theta$ write $A_i'=\sqrt{1-D^2\sin^2(\theta_i/2)}\ge A_0$. The heights at radii one and $d$ have the same sign if the two positions occur, since $A_i'>.99$ and $\sqrt{(A_i')^2-\delta}>.9$ by $d>.9268$; opposite signs violate the diameter bound. We have
$$
 \delta<\sigma(2+\sigma)(1-1.8\sigma)
       <\sigma(2-2.6\sigma)<\sigma(2A_i'-\sigma)
$$
by $2MG/D>1.84\sigma$ and $A_i'\ge1-D\sigma/4$. Hence the height difference is strictly less than $\sigma$. Two intersections at radius $d$ are farther apart than $D$ since $4d^2>2D^2$. This gives the same reserved-index exclusion and disjointness at $m\ge\sigma$. A core vertex's minimum neighbor among the isolates is necessarily the corresponding junction by $D-d>m$.

**Spare diameter and approximate cap.** Removing two core centers and their core neighbors leaves at least five vertices of the eleven-cycle. The removed set is a union of at most two cyclic intervals, so the remainder has at most two runs. One contains two consecutive vertices, giving the required spare diameter.

For the approximate cap of 2167 §3 with two centers at separation $H\ge1$ and a pin within $[1-m,d]$ of both, write the pin coordinates $(u,v)$ with $v\ge0$ about the midpoint of the centers and the intersection above them as $(0,G')$. As there,
$$
 |u|<9m^2/8<.084m,\quad
 .75<\sqrt{(1-m)^2-H^2/4}\le v\le G',\qquad
 G'=\sqrt{1-H^2/4}>.84 .
$$
Thus $G'-v\le2m/(.75+.84)$ and the intersection-pin separation is below $1.27m<D-d$. The same contraction into the three unit disks gives the cap contradiction; the local cap uses only $D<5/4$.

**Inheritance.** The cone at a unit-supported site still has half-angle below $30^\circ$ by $s+m>\sqrt3$. In the reverse comparison of 2167 (9) the lower bound on the projection along the selected support direction becomes
$$
 \frac{s-m}{2d}>
 \frac{2-17m/4}{2\sqrt{1-2m+13m^2/4}}>.9 .
$$
Indeed subtracting $1.8^2(1-2m+13m^2/4)$ from $(2-17m/4)^2$ gives $.76-10.52m+7.5325m^2$, decreasing and positive through $m=.074$. For a candidate noninherited center the projection is at most $5m/(8(1-m))<.05$. Their direction cosine would be less than
$$
                   .05+\sqrt{1-.9^2}<.486 .
$$
Consequently the squared distance between the two centers is greater than $1.028(1-m)^2>d^2$, using $.028(1-m)^2>9m^2/4$ through $.074$ and (2). This forces separation at least one, excluded by the approximate cap. Thus matching and support inheritance remain valid, including for pins without $d$-partners. For two unit-supported sites the incomparable-support test uses $s>D$ and strict inclusion uses $s+m>\sqrt3$ and $s>\sqrt3/2$, all strict by (1)–(2).

**Hull turns.** The two-sided minimum-base contradiction uses $\sqrt3d-m>D$. At a deep pin the distance $R$ to each witnessing center is at least $d-m>.852$. Witness directions still fit in an open interval of width $80^\circ$, since $2(.852)\sin40^\circ>D$ (use $\cos80^\circ<.175$). The bound on the projection for a $Y$ neighbor becomes $-m/(2R)>-.044>\cos94^\circ$; a $B$ neighbor retains projection above $.9>\sqrt3/2$. Thus the unwrap intervals $(-134^\circ,134^\circ)$ and $(-70^\circ,70^\circ)$ are unchanged. The three-neighbor and six-exception hull-turn charges of 2167 §4 follow from these same strict angular bounds.

This verifies the estimates of 2176 (14). The remaining active and sibling comparisons use $D<5/4$, $m\le w_*$, the first spacing exceeding $2\sigma/\sqrt3>M$ and the absence of diameter triangles and four-cycles. Hence the count of all minimum edges involving leaves remains at most $\ell+R_s$. The unchanged summation in [2176 §10](../large-odd-diameter-cycles-with-pendants-2176/minimum.md) gives $\mu(m)\le n$ in both cases $m<\sigma$ and $m\ge\sigma$. Since $m<d$ and the diameter occurs on $11+\ell\le n$ pairs, the claim follows. $\square$
