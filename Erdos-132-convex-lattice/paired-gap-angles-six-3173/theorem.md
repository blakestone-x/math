# Pairing the missing sides and their angular cost (3173)

Use the unsaturated bare six-path two-pin failure setting of [3172](sources.md), with $T$ the actives and cut endpoints, $B$ the supported isolates, $K$ the intersection of unit disks centered on $T$, and $K^\ast$ the dual intersection. Write $m,d$ for the shortest and third-largest lengths after normalizing the second-largest length to one, and $b,z$ for the number of selected pivots and their common span, as in [3160, §1](sources.md). Let $h=1,1,2$ be the number of unclaimed consecutive intervals on each of the two polygons in [3172](sources.md). A polygon side is called claimed when its endpoints have a common unit partner on the other polygon.

**Theorem.** The missing sides of the two polygons are paired bijectively. If an unclaimed $B$-side $YZ$ has virtual corner $Q$ in its open boundary interval in $K$, and the incident positive arcs at $Q$ are centered at $U,V\in T$, its partner is the unclaimed $T$-side $UV$. The virtual corner of the latter in $K^\ast$ is determined by the disks centered at $Y,Z$. The lengths $\ell=|Y-Z|$ and $s=|U-V|$ satisfy
$$
s\ell\ge1-d^2.
$$
The total turn of the outward normal across the open $B$-interval, excluding the corners at $Y,Z$, is at least
$$
2\arcsin\!\left(\frac{s^2+1-d^2}{2s}\right)\ge2\arccos d .
$$
The sum of these turns, the arc turns of the claimed $B$-intervals, and the angles of the claimed $T$-sides is exactly $2\pi$. In particular a putative failure requires
$$
2\pi\ \ge\
  2b\arcsin(z/2)+
  2\bigl(|T|+|B|-2h-b\bigr)\arcsin(m/2)
  +2h\arccos d .
$$
This is a necessary condition, not a proof of rarity for the unsaturated rosters.

## 1. The paired sides

Order the boundaries counterclockwise. By 3172 the open $B$-interval from $Y$ to $Z$ has one virtual corner $Q$. Its incoming $U$-arc contains $Y$ and its outgoing $V$-arc contains $Z$. No third disk is tight at $Q$: a disk with a positive boundary trace there would be one of these two, and a singleton trace at $Q$ would lack an actual $B$ contact. Neither $Y$ lies on the $V$ circle nor $Z$ on the $U$ circle, because otherwise the interval would be claimed. In particular $|Y-V|,|Z-U|\le d$.

All of $T$ lies in the unit disk centered at $Q$. The minor arc of that circle between $U$ and $V$ is inside every unit disk centered on $B$, and its open arc is strictly inside each one. This follows by clipping the $Q$ circle to the short arc within each of those disks: both endpoints lie in every disk and no disk center is $Q$. The cap between this arc and the chord $UV$, except at the two endpoints, therefore lies in the interior of $K^\ast$. No member of $T$ is in that interior, because each is tight at a unit partner in $B$. Consequently there is no member of $T$ on the cap side of $UV$, nor in the open chord, and $U,V$ are consecutive in the polygon of $T$.

There is no common unit partner $R\in B$ of $U,V$. If there were, $Q,R$ would be their two distinct intersection points, both in $K$. Every other $T$-disk would contain the two short arcs bounding the intersection of the $U,V$ disks, by the same short-arc clipping. Thus $K$ would be this lens. Every other $T$-disk is strict on the open lens arcs and therefore could have an actual $B$ contact only at $R$, since $Q$ is virtual. But the $b\ge3$ distinct seam sites have distinct active support pairs. At most one such pair consists solely of $U,V$, and at most one seam site equals $R$. Pick a remaining seam: it gives a $T$ center other than $U,V$ an actual contact other than $R$, a contradiction. Thus $UV$ is unclaimed.

The virtual-corner map is injective: if two virtual corners $Q,Q'$ used the same $U,V$, the same clipping would make $K$ the full lens, and every other $T$ center could have a tight point only at those endpoints. Neither endpoint is in $B$, a contradiction. As there are $h$ missing sides on either side, the map is a bijection.

The positive turn from $Q-U$ to $Q-V$ puts $Q$ on the left side of $U\to V$. The minor cap just discussed is on the right, so $U\to V$ is in the counterclockwise order of $T$. The actual contacts on the $U$ arc are ordered counterclockwise around $U$, and $Y$ is the last before $Q$. The dual outward normals at $U$ are the negated rays to those contacts, with the same short angular order; their extremes correspond to the actual incoming and outgoing arcs at $U$ in $K^\ast$. Thus $Y$ is the center on the outgoing arc from $U$; likewise $Z$ is the center on the incoming arc to $V$. The single virtual junction on that unclaimed interval in $K^\ast$ is the intersection of these two circles.

Now subtract squared cross distances:
$$
2(Y-Z)\cdot(V-U)=|Y-U|^2+|Z-V|^2-|Y-V|^2-|Z-U|^2
\ \ge\ 2(1-d^2).
$$
Cauchy–Schwarz gives the asserted bound for $s\ell$.

## 2. Angular cost and the complete budget

Put $\beta=\arccos(s/2)$ and $\gamma=\arccos((s^2+1-d^2)/(2s))$. The actual opposite contacts of distance at most $d$ ensure that $\gamma$ is defined and bound $\angle VUY$ and $\angle UVZ$ by $\gamma$. The corresponding angles at $Q$ are exactly $\beta$. Thus each of the two flank arcs contributes normal turn at least $\beta-\gamma$ by the angular triangle inequality, including if it crosses the forward ray. The normal turn at $Q$ itself is $2\arcsin(s/2)$. Their sum is at least $\pi-2\gamma$. Since $(s^2+1-d^2)/(2s)\ge\sqrt{1-d^2}$, this gives the stated $2\arccos d$ bound. Equality in the uniform bound would require $s=\sqrt{1-d^2}$ and both opposite contacts of length exactly $d$; it is not asserted to be attainable in an original roster.

Each claimed $B$-interval runs along one disk and contributes $2\arcsin(\ell/2)$, where $\ell$ is its side length. At an actual site $Y\in B$, the true extreme outward normals of $K$ are those of the incoming and outgoing arcs. The tight normals between them, including any singleton contacts, lie in their short normal cone. Their angular order is the angular order of the negated incident center rays; the consecutive center pairs are precisely the sides claimed by $Y$ in the dual. Therefore the entire turn at the actual sites is exactly the sum of the claimed $T$-sides' angles $2\arcsin(s/2)$. Open intervals exclude these actual corners, so the contributions exhaust the $2\pi$ boundary turn without double counting.

There are $|T|-h$ claimed $T$ sides and $|B|-h$ claimed $B$ sides. The $b$ seams give distinct claimed $T$ sides of common length $z$ by the occupied-jump order, with their actual selection sites as witnesses. Every other claimed side has length at least $m$. Substitution gives the inequality stated above. No virtual vertex has been treated as an original site for distance multiplicity.
