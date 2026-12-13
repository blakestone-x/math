# Profile bins for the strict regular even diameter layer

Let a finite set of $n$ distinct planar sites have largest and second-largest distinct lengths $D>1$ and one. Assume the exact set $A$ of diameter endpoints is a regular polygon with an even number $k=2h\ge6$ of vertices, radius $R=D/2$ and center zero. Write
\[
    \theta=\pi/k,\qquad c=\cos\theta,\qquad
    r=\sqrt{1-R^2\sin^2\theta}-R c .
\]
Assume $r>1/2$. Let $B$ consist of all nonactive sites (sites outside $A$) with a unit neighbor, and $q$ be their maximum occupancy of a gap between successive active rays, including the counterclockwise starting ray and excluding the terminal ray.

**Profile theorem.** If every realized positive length except $D$ occurs on more than $n$ unordered pairs, then
\[
 q\ge3,\qquad k\le4q+6,\qquad
                  n>(k-2)q+k+2.                                \tag{1}
\]

**Finite bounds.** In particular a counterexample to the two-rare-distances assertion in this class would have
\[
              6\le k\le102,\qquad q\le30,\qquad n\le2580 .
\]
See [the arithmetic deduction](bounds.md). We bound the **integer parameters**, not the number of realizable configurations. These are sufficient exclusions, not sharp thresholds or a claim about the unrestricted problem.

## 1. Contacts and profiles

Throughout the proof assume the stated counterexample condition. Put $b=|B|$, $i=n-k-b$, and let $L$ count the distinct positive distances. We use the elementary [contact accounting of 1938, §1](../regular-even-dense-gap-1938/theorem.md), not its large-size estimates. In particular
\[
 L<n/2,\qquad i\le h-1.
\]
Indeed $(L-1)(n+1)+h\le\binom n2$, and the number of unit pairs is at most $b+3h$.

Write $K$ for the intersection of the closed unit disks centered at $A$. Every nonactive site lies in $K$, whose maximal radius is $r$, attained just at the junctions on the gap midrays. Its boundary $\partial K$ corresponds to active unit contacts. A **cut** is a unit edge outside $A$. Its endpoints are strictly exposed on the full hull, hence exterior to the active polygon, in opposite open gaps. In particular any site of $B$ in the interior of $K$ is a cut endpoint. A site on an active ray in $B$ is necessarily on $\partial K$, at radius $1-R$.

Here are two useful consequences of the contact count. In an opposite gap pair with no cut, the unit edges there exceed the number of $B$ sites there by at most one, due to at most one junction. With $m>0$ cut sites in a pair of gaps there are at most $m-1$ cuts; the cut sites have at most four active unit contacts, at most two per side, where only the first site can have the starting contact and only the last the terminal one. A junction in these gaps must itself be a cut site. The remaining $B$ sites contribute just one unit edge apiece. No active-active edge is unit, since $2R c<1$.

There must be a pair whose excess over its $B$ population is **three**: the total excess is greater than $2h+i$. In that pair all four contacts occur and there are $m-1$ cuts. Each side needs two contacts, and opposite junctions cannot coexist since $2r>1$. Thus $m\ge3$. At least one cut site has radius greater than $1/2$, since otherwise every cut would join antipodal sites of radius $1/2$, giving degree one and at most $m/2<m-1$ cuts. Also at least one side contains two distinct boundary cut sites.

Rotate the plane to put the vertices at $R e^{2\mathrm i j\theta}$. By rotating a site in $B$ by an integer multiple of $2\theta$ into the half-open gap $[0,2\theta)$, obtain its **profile** $P=\rho e^{\mathrm i z}$. There is no reflection. Write $p$ for the number of different profiles and
\[
                          M=kq-b\ge0 .
\]
Each profile has at most $k$ actual occupants. A profile of radius greater than $1/2$ has at most $h$ occupants because sites at opposite rotations would be more than one apart. We have at least one such profile, and at least two different boundary profiles by the preceding paragraph.

## 2. A gap of arbitrary occupancy

Let $t=\max(R,r)$. Radii of $B$ sites are in $[1-t,t]$, by a unit neighbor. We have
\[
                         1-t>tc.                               \tag{2}
\]
Indeed $R^2+r^2+2Rr c=1$ and $\min(R,r)>1/2$ give $t^2+ct<3/4$. At $1/(1+c)$ the quadratic exceeds $3/4$ by $(1-c)^2/[4(1+c)^2]$.

Use an actual gap rotated as a whole into the base gap. Adjoin its two comparison endpoints $E_0=1-R$, $E_1=(1-R)e^{2\mathrm i\theta}$, omitting duplicates. For each $B$ site $X$, a unit partner $W$ gives a strictly exposing unit normal $X-W$ on this list. The unit disk at $W$ covers both comparison endpoints: for an active $W$ use membership in $K$; for any nonactive $W$ use the segments from zero to the active vertices, whose endpoints are within one of $W$. Each comparison endpoint has as its own disk center the opposite active vertex. Every normal is in the closed angular cone $[0,2\theta]$: both $X$ and $-W$ have directions in it, by the opposite-gap rule for cuts and the farthest-active test for active unit neighbors. All these disks contain zero in their interiors. The same arguments apply to **any** list taken just from the boundary arc of $K$ across the gap, whether or not its sites were simultaneously occupied.

Distinct sites in one such list have distinct rays by strict exposure and inclusion of zero. Given two of them in increasing angular order, $X,Y$, we have
\[
       Y-X=|Y-X|\,v_u,\qquad v_u=(-\sin u,\cos u),
                           \qquad 0<u<2\theta .                  \tag{3}
\]
Indeed the exposing normals have strictly negative and strictly positive dot products, respectively, with $Y-X$. Thus some intermediate direction in the cone is perpendicular to $Y-X$. The positive choice of tangent follows from $\det(X,Y)>0$ and the positive dot product of $X$ with that intermediate direction.

Define
\[
 f_P(j)=|P-R e^{-2\mathrm i j\theta}|,\quad
 v(j)=f_{E_0}(j),\quad u(j)=2R\sin(j\theta).
\]
Only $u(j)$ with $1\le j\le h$ are used as active positive lengths. For any actual profile $P$ all the $f_P(j)$ are realized, by undoing its rotation. For $0\le j\le h-2$, the pin $R e^{-2\mathrm i j\theta}$ has tangential projection $-R\sin(2j\theta+u)$. This is strictly below the projection of $X$, because
\[
 X\cdot v_u\ge -(1-R)\sin u>-R\sin(2j\theta+u).
\]
Here $X$ has nonnegative second coordinate and first coordinate at most $1-R$ by the active disk centered at $-R$; $u<2\theta\le\pi/3$; and $u\le2j\theta+u\le\pi-u$. Thus the distance to the pin strictly increases along the list, by (3). It follows that in these bins
\[
                 v(j)\le f_P(j)<v(j+1) .                        \tag{4}
\]
Moreover all profiles in an actual gap supply distinct lengths per bin, as do any number of distinct boundary profiles together.

The $v(j)$ strictly increase through $j=h$, and
\[
        v(j)^2=\sin^2(j\theta)+(2R-1)^2\cos^2(j\theta).
\]
For $1\le j\le h$ we have $v(j)<u(j)$ by radial increase from $1-R$ to $R$ at the fixed angle $2j\theta$, using (2). Also $u(j-1)<v(j)$ by $\sin((j-1)\theta)\le c\sin(j\theta)$ and (2). Thus (4) can meet an active chord only at $u(j)$; all its entries are below one since $v(h)=1$.

## 3. Recovering every active collision

If a profile is exterior to the active polygon, then $f_P(j)>u(j)$ throughout (4). For $j=0$ this is immediate. At $1\le j\le h-2$, project radially onto the active side $A_0 A_1$ of the base gap. Distance strictly increases from the side to the profile since the side radius is at least $R c$ and $\cos(2j\theta+z)\le\cos(2\theta)<c$. Along the side the distance is least at $A_0=R$, since
\[
 (A_0-R e^{-2\mathrm i j\theta})\cdot(A_1-A_0)
       =2R^2\sin\theta\big(\sin((2j+1)\theta)-\sin\theta\big)\ge0 .
\]
The gap junction is exterior because $r>1/2>R c$. By the boundary ordering in §2, every boundary profile with offset $z\ge\theta$ also avoids active collisions in (4).

Hence a collision is possible only for a boundary profile with $0<z<\theta$ (at $z=0$ use $v(j)<u(j)$ for $j\ge1$). Each profile has at most one collision even when $j=h-1$ is included: the difference
\[
                 |R-e^{\mathrm i\phi}P|^2-|R-e^{\mathrm i\phi}R|^2
\]
is a constant plus a first harmonic, positive at $0$ and negative at $\pi$ since $P\in K$. It has at most two roots per period, and one lies in each open half.

For each profile that lost a length in (4) use $f_P(h-1)$ instead. These replacement lengths are distinct, strictly between $v(h-1)$ and one. Indeed on the first half of the boundary arc the points lie on the unit circle centered at $-A_0$, and we measure from $-A_1$. Writing $P+A_0=(\cos\alpha,\sin\alpha)$, the squared distance is
\[
             1+|A_1-A_0|^2+2(\cos\alpha,\sin\alpha)\cdot(A_1-A_0).
\]
The angle $\alpha$ strictly increases from zero to $\arcsin(r\sin\theta)$ as the ray moves to the junction: the derivative of the argument of $(\cos\alpha-R,\sin\alpha)$ has sign $1-R\cos\alpha>0$. The dot product increases strictly, its derivative being $2R\sin\theta\cos(\alpha-\theta)>0$. The two endpoint distances are $v(h-1)$ and one. No replacement coincides with an active length: only $u(h-1)$ could, and that would be a second collision.

Consequently from **one actual gap with $q$ sites** we have, counting all active chords and the unit separately,
\[
            L\ge h+(h-1)q+1=(q+1)h-q+1 .                         \tag{5}
\]
The same argument yields this bound with $q$ replaced by the number of distinct boundary profiles, using the compatible boundary list.

This already gives $n>(k-2)q+k+2$. It also excludes $q\le2$. Indeed the opposite pair in §1 has at least three cut sites, so $q\ne1$. If $q=2$, every cut site in this pair has a boundary contact, by the two contacts per side and the extreme-position rule. There are at least three distinct boundary profiles: if one side has a junction it has just that cut site, and the other has two distinct singles. Otherwise the two sides each have two singles; if only two profiles occurred, both would be repeated at opposite rotations, impossible since some cut site has radius greater than $1/2$. Thus $L\ge4h-2$ by (5) for boundary profiles. But $n\le7h-1$ and $4h-2\ge(7h-1)/2$ at $h\ge3$, a contradiction.

We will use this more general observation from the same four contacts. If the total number of boundary profiles is just two, some profile of radius greater than $1/2$ is **not** a boundary profile. Indeed a junction plus the two opposite singles would already give three distinct profiles. With two singles on each side, their two profiles must occur on both sides, hence both have radius at most $1/2$. The larger radius required by §1 has to come from another site.

## 4. One or two extra profiles

In the remainder suppose
\[
                           h\ge2q+4.                             \tag{6}
\]
In particular $k\ge20$. Any two distinct profiles $P,Q$, not necessarily occupied in the same gap, give at most **one** collision in the bins $1\le j\le h-2$. Distinct bins cannot collide. At identical offsets the strict radial comparison follows by (2), so write $P=\rho e^{\mathrm i z}, Q=\sigma e^{\mathrm i z'}$ with $z<z'$. Set
\[
 \gamma=(z'-z)/2,\quad m=(\rho+\sigma)/2,\quad
                       w=2j\theta+(z+z')/2.
\]
Equality of squared distances reduces to
\[
         (\rho-\sigma)\frac{m-R\cos\gamma\cos w}{\sin w}
                       =2Rm\sin\gamma.
\]
The quotient strictly increases with $w$ in the tested range $2\theta\le w<\pi-2\theta$, because its derivative has the sign of
$R\cos\gamma-m\cos w>0$: use $R\cos\gamma>(1-t)c>tc^2>t\cos(2\theta)$. Thus there is at most one solution, also when the radii agree since the right side is positive.

Call the profiles of the chosen size-$q$ gap the base profiles. For one additional profile use its $h-2$ central entries. They avoid the replacements, and can meet at most $q$ entries from base profiles and at most one active chord. Thus one extra profile adds at least $h-q-3$ lengths to (5); a second adds at least $h-q-4$ more. As
\[
                         n/2=(q+1)h+(i-M)/2,                   \tag{7}
\]
two extras would give
\[
 L-n/2\ge 2h-3q-6-(h-1)/2
           =3h/2-3q-11/2>0
\]
by (6). Hence $p=q$ or $q+1$.

## 5. A frequent boundary profile and its chords

For $p=q$ we have $M\ge h$, since a profile of radius greater than $1/2$ has at least $h$ missing rotations. For $p=q+1$ we must have $M<h$, or the extra profile in §4 would give
\[
           L-n/2\ge h-2q-2+(M-i)/2>0 .
\]
In the first case $M<2h$ as well: otherwise (5) and (7) give $L-n/2\ge1-q+(h+1)/2>0$. Thus the **total** number of missing rotations $kp-b$ is less than $2h$ when $p=q$, and less than $3h$ when $p=q+1$.

Some boundary profile has more than $h$ actual occupants. For $p=q$ this follows from the two different boundary profiles in §1. For $p=q+1$ it follows if there are at least three; in the case of just two, §3 gives a third, nonboundary profile already missing at least $h$ rotations. Let $\rho$ be the radius of the frequent boundary profile. Necessarily $1-R\le\rho\le1/2$, since $K$ contains the centered disk of radius $1-R$ and the profile has an opposite pair.

Each rotation step $j$ is realized by two occupants, because any two subsets of more than half the $k$ positions intersect, applied to the occupancy set and its translate. In particular all chords
\[
                   g(j)=2\rho\sin(j\theta),\qquad 1\le j<h
\]
are realized. They obey
\[
                 u(j-1)<g(j)<v(j).
\]
Use (2) and $\sin((j-1)\theta)\le c\sin(j\theta)$ on the left and the expression for $v(j)^2$ on the right, where $j<h$. They are distinct and avoid all active and replacement lengths and the unit. They can overlap the earlier mixed entries of a given profile $P$ only at $g(j)=f_P(j-1)$.

**At most one exceptional base profile.** Each such comparison is an equation in $\phi=2j\theta$ of the form
\[
 G_P(\phi)=|R-e^{\mathrm i(\phi-2\theta)}P|^2
                              -2\rho^2(1-\cos\phi)=0 .
\]
This constant plus first harmonic is positive at zero since $P\ne R e^{2\mathrm i\theta}$. Thus it has at most two roots per period. If $f_P(0)<g(1)$ there is already a root strictly between zero and $2\theta$, leaving at most one collision in our list.

If $f_P(0)\ge g(1)$, we claim
\[
                            |P-E_1|<D-1 .                       \tag{8}
\]
Use (3) for $X=P,\ Y=E_1$. Taking the difference of squared distances to $A_0$, with $e=D-1$, gives
\[
 \begin{aligned}
 |P-E_1|(1-R)\sin(2\theta)
 &\le v(1)^2-f_P(0)^2\\
 &\le v(1)^2-4(1-R)^2\sin^2\theta
     =e^2+4(1-R)e\sin^2\theta.
 \end{aligned}
\]
For the first line, the projection of $E_1+P-2A_0$ on $v_u$ is at least $(1-R)\sin(2\theta-u)+(3R-1)\sin u\ge(1-R)\sin(2\theta)$. For (8) it is enough that
\[
             \frac{e}{(1-R)\sin(2\theta)}+2\tan\theta<1 .
\]
Indeed $\theta<1/6$ by $k\ge20$. We have $e<1-c\le\theta^2/2$ by (2), so $1-R> 49/100$; also $\sin(2\theta)>(19/10)\theta$ and $\tan\theta<(11/10)\theta$ by the elementary sine and cosine bounds. These estimates prove the strict inequality.

The [separated minimum theorem (1925)](../regular-even-separated-minimum-1925/theorem.md) applies under our assumptions and forces the global minimum distance to be at least $D-1$, since otherwise it would be rare. Two base profiles satisfying (8) are impossible: they are actual points moved by the **same** rotation, and in increasing angular order their first coordinates strictly decrease and second coordinates strictly increase all the way to $E_1$ by (3). Thus their separation is at most the distance from the earlier one to $E_1$. This proves the exceptional-profile claim. We have not applied the minimum separation to sites from different rotated gaps.

## 6. Closing both possibilities

The $h-1$ chords in §5 overlap the $q$ base profiles in at most $q+1$ entries in all.

* If $p=q$, they add at least $h-q-2$ lengths. By (5), (7) and $M\ge h$, we get $L-n/2\ge h-2q-1+(M-i)/2>0$.
* If $p=q+1$, the extra profile can cost at most two more overlaps with these chords. Add $h-q-3$ from the extra profile and $h-q-4$ from the chords to (5). This gives $L-n/2\ge3h/2-3q-11/2>0$ exactly as in §4.

Both contradict $L<n/2$, so (6) is impossible. This gives $h\le2q+3$, hence (1).

The proof refines the one-gap chart of [1941](../regular-even-uniform-threshold-1941/theorem.md) by locating all but one of its bins without a small-angle hypothesis, replacing active collisions and charging exceptional chord comparisons to an actual separation. No novelty priority claim is made.
