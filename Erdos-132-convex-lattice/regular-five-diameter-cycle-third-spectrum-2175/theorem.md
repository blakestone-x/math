# The third-distance spectrum for a regular pentagonal diameter cycle

Let $S$ be $n=5+f$ distinct points in the Euclidean plane. Suppose the **whole diameter graph** consists of the five diagonals of a regular pentagon $A$ and $f$ isolated sites. Multiplicities count unordered pairs; ranks are among distinct positive lengths in decreasing order. Suppose the second length has multiplicity $\mu_2>n$.

**Theorem.** Necessarily $f\ge1$. The third length exists. Its exact maximum multiplicity for each fixed $f$ under these hypotheses is
$$
 M(f)=
 \begin{cases}
  2f,&1\le f\le5,\\
  2\lfloor(f+4)/2\rfloor,&6\le f\le14,\\
  \min(f-1,18),&f\ge15 .
 \end{cases}
$$
In particular $\mu_3\le n$, with equality only for the pentagon and all five double contacts described below ($n=10$). The bound $18$ is absolute and sharp. Thus for this diameter graph the diameter and either rank two or rank three are rare, meaning realized at most $n$ times each. We also determine all the possible third lengths and counts at given contact populations.

This sharpens the existence conclusion in [2168](../regular-five-diameter-cycle-rarity-2168/theorem.md), using the farthest-site geometry of [1443](../regular-odd-diameter-cycle-exact-maximum-1443/theorem.md). The regular-polygon double-contact construction is classical; see the attribution there to [Vesztergombi (1987), pp. 197–198](https://doi.org/10.1016/0012-365X(87)90027-6). The proof here needs no small-order classifications. No priority claim is made.

## 1. Geometry and populations

Normalize the circumradius of $A$ to one. Set $\alpha=\pi/5$, $C=\cos\alpha$, $c=\cos(2\alpha)$, and write $s=2\sin\alpha$ for the side. For $1<L\le s$ and $0\le t\le\alpha$ let $r_L(t)$ be the unique positive solution of
$$
                  1+r^2+2r\cos t=L^2 .
$$
The left side increases strictly in $r\ge0$, and $r_L(t)$ increases strictly in both $L$ and $t$ separately. A noncentral site of radius $r$ has a nearest outer direction to its **antipodal** ray at angle $t\in[0,\alpha]$. The two nearest directions to that ray, counting ties, have errors $t$ and $2\alpha-t$: take the two ends of the sector containing the ray, choosing either adjacent sector at a vertex. Their distances squared to the site are $1+r^2+2r\cos t$ and $1+r^2+2r\cos(2\alpha-t)$. In particular both distances exceed one, since $2\alpha<\pi/2$. These are the largest two distances to $A$, counted with multiplicity. The largest has a tie only at $t=\alpha$, when precisely two vertices tie and the site is on a ray through a pentagon vertex. At $t=0$ the largest is unique and the runner-up occurs twice. At $0<t<\alpha$ the runner-up is unique: the next error is $2\alpha+t>2\alpha-t$. There are no triple ties at a noncentral point, since a circle with that center intersects the outer circle in at most two points.

Let $q\ge s$ be the second length and $F=S\setminus A$. There is no $q$-pair within $F$: all five outer vertices would then lie in the lens of the two closed $q$-disks at its ends. Each closed half of this lens, split along the line of the pair, has diameter at most $q$. Indeed after scaling $q$ to one and putting the centers at $(\pm1/2,0)$, two points $(x,y),(u,v)$ with $y\ge v\ge0$ have squared distance at most $(|x|+1/2)^2+y^2\le1$, and reflection gives the other half. Thus each diameter switches strictly between sides, impossible on an odd cycle. If $q>s$, all $q$-pairs are cross pairs between $A$ and $F$. Only the five positive vertex rays can give a double contact, at most once per ray by strict radial increase, and the center has none. Hence $\mu_2\le f+5$, impossible. Thus $q=s$.

Set $R=r_s(\alpha)$. Every isolate has radius at most $R<.22$: $C>.8$ and $s^2=(5-\sqrt5)/2<1.39<1+.22^2+2(.8)(.22)$. Thus isolate-isolate lengths are below $.44$, whereas cross lengths exceed $.78$. Conversely, any finite selection of distinct sites with all outer distances at most $s$ is compatible with this diameter graph, by the same radial bound. This separation will ensure that no unintended isolate-isolate length enters rank three.

Call the isolates with two, one or zero outer contacts at $s$ **doubles**, **singles** and **unsupported sites**, of respective counts $j,b,i$. The center is unsupported. Then
$$
 f=j+b+i,\qquad \mu_2=5+2j+b=n+j-i,\qquad 0\le i<j\le5 .
$$
At a double the two largest cross lengths are $s,s$; the remaining three are $P,P,1-R$ where
$$
                P^2=1+R^2-2cR,\qquad 1-R<P<1 .
$$
Here $2c>.6>R$. There is at least one double, so the third length $d$ exists. It is precisely the largest cross length below $s$; in particular $d\ge P>.78$. For every such $d$ its only occurrences are cross pairs.

## 2. All third lengths and counts

Define the runner-up function for singles by
$$
 G(t)=\sqrt{1+r_s(t)^2+2r_s(t)\cos(2\alpha-t)},\quad 0\le t<\alpha,
 \qquad N=G(0).
$$
Both $r_s(t)$ and the positive cosine increase strictly with $t$. Thus $G$ is continuous, strictly increasing from $N>1$ to the excluded limit $s$. The five singles at $t=0$ are at radius $s-1$ on negative vertex rays and give **two** hits each at $N$. At each fixed $0<t<\alpha$ there are exactly ten possible singles, two choices of sign at each of five vertices relative to the antipodal ray. Each gives exactly one hit at $G(t)$.

For fixed nonnegative integers $j,b,i$ with $i<j\le5$, the full list is below. Each interval of counts means **all integers** between its endpoints. Empty intervals are excluded.

| Third length $d$ | Further requirements | Attainable $\mu_3$ |
|---|---|---:|
| $P$ | $b=i=0$ | $2j$ |
| $1$ | $b=0,\ i=1$ and the unsupported site is the center | $5$ |
| $1<d<N$ | $b=0$ | $1$ to $2i$ |
| $N$ | $b\le5$ | $\max(1,2b)$ to $2b+2i$ |
| $N<d<s$ | none | $1$ to $\min(10,b)+2i$ |

Indeed for $d\le1$ all noncentral isolates have to be doubles by the two distances above one in §1. With no center the third length is $P$; with the center the five center-vertex pairs give $d=1$. For $d>1$ the doubles give no hits. If $d<N$ there are no singles; if $d=N$ each single has $t=0$ and contributes two. For $d>N$ a contributing single must have $G(t)=d$, so there are at most ten and each contributes once. In any case an unsupported site has at most two hits at $d>1$.

For attainability, first choose any $j$ of the double positions. The cases $d\le1$ are then immediate. For $d=N$ choose any $b$ of the five negative-ray singles. For $d>N$ choose any desired number $0\le l\le\min(10,b)$ of the ten singles with $G(t)=d$, and take the remaining $b-l$ at distinct smaller positive angles with $G(t)<d$. In the case $1<d<N$ take no singles.

For any prescribed $1<d<s$, the $i\le4$ unsupported sites can supply any integer $a$ from zero to $2i$ hits with no outer distance above $d$. Choose $\lfloor a/2\rfloor$ distinct radius-$r_d(\alpha)$ sites on positive vertex rays. If $a$ is odd, add one site of radius $r_d(t)$ at some $0<t<\alpha$, giving one hit. Fill any remaining places by distinct sites at sufficiently small positive radii, with all cross lengths below $d$. These sites are disjoint from the selected $s$-contacts by their smaller farthest distances. The independent counts add to every integer in the stated ranges, requiring at least one hit at $d$. By §1 every isolate-isolate length is below this level; the only longer lengths in the whole set are the diameter and $s$. In every construction the prescribed $\mu_2$ remains rich.

## 3. Maximizing with $f$ fixed

For $d\le1$ the count is at most $2f$ (a center requires $j\ge2$), and $f\le6$. For $d>1$ the count is at most $2(b+i)\le2f-2$. Consequently $M(f)=2f$ for $1\le f\le5$, attained with just $f$ doubles.

For $1<d\le N$ we have $b\le5$ and $\mu_3\le2(b+i)$. This even upper bound is at most $f+4$ because $b+i-j\le4$, and $f\le5+5+4=14$. For $d>N$ the bound is at most both $10+2i\le18$ and $b+2i\le f-1$. Thus for $6\le f\le14$ the overall bound is $2\lfloor(f+4)/2\rfloor$ (at $f=6$ the center case contributes just five). For $f\ge15$ only $d>N$ is possible.

For $6\le f\le14$ take
$$
       j=\lceil(f-4)/2\rceil,\qquad i=j-1,\qquad
       b=f-2j+1\in\{4,5\}.
$$
Use $d=N$ and all $2i$ available unsupported hits. This gives $2(f-j)=2\lfloor(f+4)/2\rfloor$. At $f=6$ the populations are $(1,5,0)$, and at $f=14$ they are $(5,5,4)$, giving $10$ and $18$ pairs respectively.

For $f\ge15$ use $(j,b,i)=(5,f-9,4)$ and $d=G(\alpha/2)$. Take the maximum number $\min(10,b)$ of contributing singles and all eight unsupported hits. This gives $\min(f-1,18)$, including $14$ at $f=15$ and $18$ for every $f\ge19$. The drop from $f=14$ to $15$ arises because the five negative rays cannot hold a sixth single and every other single has a strictly larger runner-up. All examples are instances of §2, so no extra rank or diameter assumption is required. The comparison with $n=f+5$ gives the asserted equality case. $\square$

[The integer diagnostic](verify.py) checks the count intervals, the maxima and the transition constructions for $1\le f\le100$. It checks the population arithmetic, not the geometry or the infinite range. Run `python3 -B verify.py` and compare to [the replay](replay.txt).
