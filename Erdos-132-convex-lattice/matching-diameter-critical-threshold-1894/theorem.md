# At the critical matching gap, every shortest mixed pair uses its own unit contact

In a finite planar set of distinct points write $D>1$ for the diameter, normalize the second-largest distance to one, and suppose the minimum $m$ satisfies $0<m<1/2$. Assume the **entire** diameter graph consists of at least three edges with pairwise disjoint ends and isolated vertices. Let $A$ be the diameter endpoints, $B$ the remaining sites with a unit neighbor, and $I$ all other sites. Put $H=A\cup B$, $a=|A|$, $b=|B|$, $h=a+b$ and $n=h+|I|$. Write $N$ for the number of unit pairs and $M_H$ for the number of unordered $m$-pairs inside $H$.

Consider the exact threshold from [the independent-diameter dichotomy](../matching-diameter-angular-minimum-dichotomy-1871/theorem.md):
$$
  D=\ell+\sqrt3\,m/2,\qquad \ell=\sqrt{1-m^2/4}.
$$

**Theorem.** For every shortest pair $ax$ with $a\in A$, $x\in B$, the *only* unit neighbor of $x$ is the unique diameter mate $t$ of $a$. In particular $\angle tax=\pi/6$. Distinct such pairs use distinct sites of $B$. Moreover
$$
                     M_H+N\ \le\ h+2b .                        \tag{1}
$$

Consequently, when $I=\varnothing$, the minimum or the second-largest distance is rare if $b\le a+1$. Together with the diameter this gives two distinct rare lengths. For $n\ge13$ and $I=\varnothing$, $m<1/2$ is automatic, and off the threshold the minimum itself is rare by the dichotomy. No assertion of rarity for arbitrary $I$ or for all critical matchings is made. Here rare means occurring on at most $n$ unordered pairs.

## The support of a shortest mixed pair

Put $\phi=\arccos(m/2)$ and $\omega=\arccos(D/2)=\phi-\pi/6$, the last identity following from the threshold. One has $0<\omega<\pi/3$. For the mixed pair, $xt\le1$ and
$$
  \cos\angle tax\ge\frac{D^2+m^2-1}{2Dm}=\sqrt3/2.          \tag{2}
$$
The equality case is precisely $xt=1$.

Suppose $w\ne t$ is a unit neighbor of $x$. Since $a$ and $t$ are already paired at the diameter, $w$ belongs to the intersection of the closed unit disks about $a,t$. On the boundary arc centered at $a$, every point lies at angle at most $\omega$ from $at$. Its angular separation from $ax$ is at most $\omega+\pi/6=\phi$, so its distance from $x$ is at most one. Equality requires the endpoint of the arc on the other side from $x$.

On the boundary arc centered at $t$, the angle from $ta$ is at most $\omega$. The angle between $tx$ and $ta$ is at most $\arcsin(m/D)<\pi/6$, by tangency from $t$ to the $m$-disk at $a$. Angular separation from $tx$ is therefore less than $\pi$ and is maximized only at an endpoint of this arc. Thus the greatest distance from $x$ on the second arc occurs only at a corner already tested. No interior point can maximize distance. Consequently $w$ is a corner, $\angle tax=\pi/6$ and $xt=1$. In particular $t,w,x$ form an equilateral triangle of side one.

The intersection of the three unit disks centered at this triangle has diameter at most one. Indeed at any corner $T$ the two unit vectors to the other corners generate a sector of angle $\pi/3$. The three such sectors of directions, together with their negatives, cover the direction circle. For a unit vector $u$ in the sector at $T$, every point $z$ of the intersection has $0\le u\cdot(z-T)\le1$: the lower sign follows by expanding the disk constraints at the two other corners and combining the resulting nonnegative scalar products. The upper bound comes from the disk at $T$ itself. Hence every projection has width at most one.

The diameter edges meeting the triangle are just $at$ and possibly the unique edge at $w$; $x\in B$ cannot be a diameter endpoint. A third diameter edge exists and its two ends lie inside all three disks, as neither end is a diameter mate of $t,w$ or $x$. Their separation $D>1$ is impossible. Thus $x$ has no unit neighbor other than $t$. As $x\in B$ it has a unit neighbor, proving the first assertion. A second mixed pair using $x$ would force the same mate $t$ and hence the same $a$, by the matching.

## Counting two ranks

Let $c$ count shortest mixed pairs, and let $S$ count sites of $B$ with just one unit neighbor, that neighbor in $A$. The argument gives $c\le S$. The [critical part of the dichotomy](../matching-diameter-angular-minimum-dichotomy-1871/theorem.md) shows that no shortest pair lies inside $A$ and at most $b$ lie inside $B$. Thus
$$
                          M_H\le b+c\le b+S.
$$
We have $D\le2/\sqrt3<\sqrt2$ from the three diameter lines as in that same proof. Apply the [unit-contact count](../joint-shortest-second-longest-multiplicities-1872/leaf-charge.md) on $H$, where both longest ranks and all their pairs are unchanged. In the notation there, $L=0$ by the matching, $l=S$, and its final count gives $N\le h+q+v$ with $v+2q\le b-S$. In particular $N\le h+b-S$. Adding proves (1).

If $I=\varnothing$ and both ranks were rich, then $2h+2\le M_H+N\le h+2b$, hence $b\ge a+2$. This proves the stated corollary; the diameter itself has exactly $a/2$ pairs. For nonempty $I$, the number of shortest edges meeting $I$ is at most $6|I|-e_m(I)$ by angular separation, where $e_m(I)$ counts the internal shortest edges of $I$. This is an extra term, not covered by (1).

## Reproduction and scope

Run `python3 -B verify.py` and compare with [replay.txt](replay.txt). The script uses exact quadratic-field identities for the critical corner and finite checks of the charge. These are diagnostics, not the geometric proof. No priority, external peer review or formalization claim.
