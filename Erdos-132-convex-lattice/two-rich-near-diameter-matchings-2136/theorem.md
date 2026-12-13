# Two rich distances arbitrarily close to the diameter: sharp matching scales

Let $n\ge280$ distinct planar sites have diameter $D$. Choose two **rich** distances
$$
                 D/\sqrt2<a<b\le D,
$$
meaning each occurs on more than $n$ unordered pairs. In the graph consisting of the pairs at these two lengths let $m$ be the maximum matching size, $\tau$ the minimum vertex cover size, and $p$ the size of any inclusion-maximal matching. Put $L(n)=1+\sqrt{(n+6)/2}$.

**Theorem.** Every such graph satisfies
$$
                  \tau\ge m\ge L(n),\qquad p\ge L(n)/2.
$$
Conversely, for **every** integer $n\ge280$ and **every** $\eta>0$, there is an example with $D/(1+\eta)<a$, with at least $n/32$ distinct distances **strictly larger than $b$**, and with a set of $t$ pins covering the graph and a perfect matching on those pins, where
$$
                        t<\sqrt{n/2}+280.
$$
Thus $m\le\tau\le t$ and the example has a maximal matching of size $t/2$. The minimum possible maximum matching size and the minimum possible cover size are each $\sqrt{n/2}+O(1)$; the minimum possible size of a maximal matching is $\sqrt{n/8}+O(1)$. The respective additive errors are positive and less than $280,280,140$, uniformly even if $\eta$ tends to zero arbitrarily fast with $n$. The additive constants are not claimed optimal.

**Context.** The distinction from [fixed ranks](../fixed-rank-rich-distance-matchings-2132/theorem.md) is essential: a metric neighborhood of the diameter need not be a bounded prefix of the ranked distances. Compare the unrestricted scales in [2125](../two-rich-distance-union-matching-2125/theorem.md), [2127](../two-rich-distances-sharp-maximal-matching-2127/theorem.md) and the rigid blocks of [2129](../two-rich-distance-additive-matching-cover-2129/theorem.md). For related abstract extremal problems see [Luo, Zhao and Lu, §4](https://arxiv.org/pdf/2408.13994), on forbidding a complete bipartite graph and a matching. The graph argument below is included explicitly; an abstract extremal graph would not by itself supply the geometric realization. No priority assertion is made.

## 1. Four common neighbors, not eight

Fix sites $P,Q$ at distance $d>0$. At most eight candidate common neighbors arise by intersecting circles with the four assignments of $a,b$ to the two centers. The half-turn $Y\mapsto P+Q-Y$ about the midpoint of $PQ$ permutes the **candidates** by reversing the assignments. If $|YP|=u$, $|YQ|=v$, then
$$
          |Y-(P+Q-Y)|^2=2(u^2+v^2)-d^2>D^2,
$$
since $u,v>D/\sqrt2$ and $d\le D$. Thus the candidates occur in disjoint pairs, at most one of each pair selected, including for the mixed assignments. Every codegree is at most four.

## 2. Lower bounds

Write $E\ge2n+2$ for the total edge count. For any set $X$ of $x$ vertices let $R$ count the edges entirely outside $X$, and write $d_X(v)$ for the number of neighbors of $v$ in $X$. Counting common neighbors of pairs in $X$ gives
$$
  4\binom x2\ge\sum_v\binom{d_X(v)}2
       \ge 2(E-R)-3(n-x)-x\ge n+4+2x-2R.
$$
Indeed, use $\binom d2\ge2d-3$ outside $X$ and $\binom d2\ge d-1$ inside $X$, both valid for every integer $d\ge0$. Consequently
$$
                       n\le 2x^2-4x-4+2R.                    \tag{1}
$$
For a cover $R=0$, giving $x\ge L(n)$ by completing the square. The endpoints of a maximal matching cover, so $2p\ge L(n)$.

For the maximum matching use the [Tutte–Berge formula](https://homepages.cwi.nl/~lex/files/tutteb.pdf): choose $X$ so that for the components $C$ of the graph outside $X$,
$$
                  m=x+\sum_C r_C,\qquad r_C=\lfloor |C|/2\rfloor .
$$
Put $M=\max(m,14)$. We claim $2R\le(2M-4)(m-x)$. A singleton contributes nothing. In any component of order $s\ge2$, its mean internal degree $w$ satisfies $w(w-1)\le4(s-1)$ by the codegree count and convexity. Thus for $r=\lfloor s/2\rfloor$,
$$
   2e(C)=sw\le r H(r),\qquad
   H(r)=\left(1+\frac1{2r}\right)(1+\sqrt{1+32r}).
$$
For real $r\ge1$ the derivative multiplied by $2r^2\sqrt{1+32r}$ is $32r^2-16r-1-\sqrt{1+32r}>0$, using $\sqrt{1+32r}\le6r$. For $M\ge14$,
$$
 H(M)\le\tfrac{29}{28}(1+\sqrt{1+32M})\le 2M-4:
$$
the last comparison holds at $14$ since $\sqrt{449}<22$, and the derivative of the middle expression is less than one thereafter. Summing proves the claim.

If $m\ge14$, substitution in (1) gives
$$
                n\le 2m^2-4m-4+2x(x-m)\le 2m^2-4m-4.
$$
If $m\le13$ and $x=m$, (1) already suffices. Otherwise $x\le12$ and $2R\le24(m-x)$. For $2\le x\le12$ this gives $n\le308+2x(x-14)\le260$, impossible. For $x\le1$ there are at most $n-1$ edges meeting $X$, so $2n+2\le n-1+12\cdot13$, also impossible. This completes the lower bound; $\tau\ge m$ since a cover meets each matching edge.

## 3. A matched block with a surplus at each length

We use lengths $a=1$ and $b=1+\epsilon$ with $\epsilon>0$ small. Write $e=(1,0)$. A block will have 70 left pins arbitrarily near $0$ and 70 right pins arbitrarily near $e$, with a perfect matching and at least 147 internal edges of **each** length.

Initially take $\epsilon=0$. Choose eight unit vectors arbitrarily near $e$ with all subset sums distinct: at each step only finitely many previous differences must be avoided. Color four vectors red and four blue. The 56 sums of three vectors give left pins and the 70 sums of four give right pins, in both cases subtracting $3e$. Join each triple to its one-vector extensions, a bipartite graph of left degree five and right degree four. Every subset of left pins has at least as many neighbors as its size by counting its outgoing edges, so Hall's theorem gives a matching covering the left side.

For each of the 14 unmatched right pins add a new left pin by subtracting a unit vector arbitrarily near $e$ from that right pin, avoiding finitely many coincidences. Mark seven of these added vectors red and seven blue. These 14 edges complete the matching. Now scale all blue vectors by $1+\epsilon$ in the formulas, keeping the subtracted $3e$ fixed. Distinctness persists for sufficiently small $\epsilon>0$. Each color supplies $4\binom73+7=147$ distinct edges at its prescribed length. All pins can be confined to the specified arbitrarily small neighborhoods by first choosing the directions sufficiently close to $e$ and then taking $\epsilon$ sufficiently small.

## 4. Placing the blocks on two tracks

Set $t=140k$, the smallest positive multiple of 140 with
$$
                          2t^2-279t\ge n.                     \tag{2}
$$
Then $k\ge2$ and $t\le n$: for $k=2$ this follows from $n\ge280$; otherwise the previous multiple $q=t-140\ge280$ satisfies $n>2q^2-279q\ge q+140$. Also $t<\sqrt{n/2}+280$, since rounding $\sqrt{n/2}+140$ up to a multiple of 140 already suffices in (2).

Write $F=(1/2,\sqrt3/2)$. Choose a radius $\rho>0$ so small that $1+2\rho<\min(\sqrt2,1+\eta)$ and $\rho<1/10$. All sites will lie in the three open disks of radius $\rho$ centered at $0,e,F$. This controls the diameter and makes all sites in the third disk mutually closer than one.

For each unordered pair of pins in **different** blocks, take one satellite near $F$ for each of the four assigned pairs of radii $a,b$. Here is why all these intersections exist simultaneously. First consider idealized blocks with the two pin groups collapsed, and both radii one. For block $i=1,\ldots,k$ let $u_i=ih$ and use the two locations
$$
 A_i=(\sqrt3 u_i,-u_i),\qquad B_i=A_i+(\cos 2u_i,\sin 2u_i).
$$
They are unit distance apart. Keep $k$ fixed and take positive $h$ tending to zero. For $i<j$ the direction from $A_i$ to $A_j$ is $(\sqrt3/2,-1/2)$, while that from $B_i$ to $B_j$ tends to $(\sqrt3/2,1/2)$ by differentiating the second track at zero. The upper intersection of the two unit circles in each case tends to $F$: add the upward unit normal times $\sqrt{1-d^2/4}$ to the midpoint, where $d$ is the separation of the centers. For a mixed pair $A_i,B_j$ with $i\ne j$ the same limit follows from the limiting centers $0,e$. All these intersections are transverse for sufficiently small fixed $h>0$, since all relevant separations are then strictly between zero and two.

In addition, for $i<j$,
$$
                |B_j-A_i|=1+\sqrt3(j-i)h+O_k(h^2)>1.
$$
Thus choose $h$ so the locations and the designated intersections are in their respective open disks and all these strict inequalities hold. Replace the collapsed groups by the blocks of §3, rotating block $i$ through $2u_i$ and translating by $A_i$. Choose directions sufficiently close to $e$, then $\epsilon>0$ sufficiently small. By continuity for these finitely many pairs the pins are distinct, all four assigned intersection branches persist in the third disk, and **every left pin of block $i$ is farther than $b$ from every right pin of block $j$ for $i<j$**. No claim about all inter-block pairs being long is needed. These strict conditions persist on a product of small open neighborhoods of independent rigid motions of the blocks.

## 5. Avoiding coincidences and preserving many larger lengths

All satellites differ from all pins by the disjoint disks. On a given pin pair the four satellites differ by their distance assignments. For two different defining pairs, fix a satellite $Y$ of the first pair and choose a pin $P$ of the second not in the first. At most one first-pair pin belongs to the block of $P$. If none does, translate this block slightly; otherwise rotate it about that first-pair pin $A$. The first satellite stays fixed and $P$ can vary in an open disk or on an open arc of positive radius. Coincidence would require $P$ at a prescribed distance from $Y$, which cannot hold on such a disk or arc since $Y\ne A$. Thus each coincidence can be avoided by arbitrarily small motions.

We may also require the $70^2\binom k2$ long pin-pair distances singled out in §4 to be mutually distinct. For two different block pairs, a translation of a block involved in only one breaks any equality. For the same ordered block pair $i<j$, consider the two displacement vectors from left to right. If they coincide, both the left pins and the right pins must differ, so slightly rotating block $j$ makes the vectors unequal. Translating block $j$ by a common vector now makes their squared lengths unequal outside a single affine line of translations, by subtraction of squares. Hence these equalities too can be avoided by arbitrarily small motions. Each avoidance condition is open and dense within the allowed neighborhood; finitely many can be imposed together.

As $n\le2t^2$ and $k\ge2$, the number of distinct lengths above $b$ is at least
$$
                  70^2\binom k2\ge 1225k^2=t^2/16\ge n/32.
$$

## 6. Exact size and maximality

The satellite count is $4\cdot140^2\binom k2=2t(t-140)$, so (2) ensures at least $n$ sites in total. Keep all pins. Delete full packets of four satellites belonging to a pin pair, then at most three more satellites, until exactly $n$ sites remain. A full packet supplies four defining edges of each length. Each final partial deletion costs at most two such edges per removed site at either length. Thus at least $n-t-3$ defining edges of each length survive. The internal blocks add $147k$ edges per length, giving at least $n+7k-3>n$ for each. The longer pin distances survive untouched.

All edges meet the pins, since the remaining satellites are mutually closer than one. The perfect matchings of the blocks therefore constitute a maximal matching of size $t/2$ in the full graph, whether or not there are additional edges meeting pins. Finally $D\le1+2\rho<\min(\sqrt2,1+\eta)$, as required. $\square$
