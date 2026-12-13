# A rare third rank near the unrestricted 9/7 optimum

Let $S$ consist of $n$ distinct planar points with distinct positive distances $d_1>d_2>d_3>\cdots$ and corresponding unordered multiplicities $m_j$. A distance is rare if its multiplicity is at most $n$. Normalize $d_2=1$, write $D=d_1$, $m=\min\{d_j\}$, and let $N,M$ count the pairs at one and $m$, respectively. Set
$$
         \Delta=\sqrt n+\big(9n/7-\min(N,M)\big)_+ .
$$

**Theorem.** Suppose $n\to\infty$ and $\Delta=o(n)$. Then eventually
$$
       D^2-1=4m^2-m^4,\qquad d_3\ge 1-m^2,\qquad
       m_3=\begin{cases}
          3n/14+O(\Delta),&d_3=1-m^2,\\
          O(\Delta),&d_3>1-m^2 .
       \end{cases}                                                     \tag{1}
$$
The constants are absolute. Both limiting multiplicities $m_3/n=3/14+o(1)$ and $m_3/n=o(1)$ occur, even with $\Delta=O(\sqrt n)$. In particular the diameter and the third-largest distance are both rare eventually. For example there exist absolute $\epsilon>0$ and $n_0$ such that for $n\ge n_0$,
$$
              \min(N,M)\ge(9/7-\epsilon)n
                       \quad\Longrightarrow\quad m_3\le n/4 .
$$
Otherwise use counterexamples with $n\ge k$ and $\epsilon=1/k$ to contradict (1).

This uses the unrestricted simultaneous benchmark of [1872](../joint-shortest-second-longest-multiplicities-1872/theorem.md), answering [Clemen–Dumitrescu–Liu, Problem 1.6](https://arxiv.org/pdf/2505.04283v5#page=3). **No condition** on $(D^2-1)/m$ is imposed. In fact [the locking theorem](locking.md) also gives the sharp upper limits $7\pi/6$ for $nm$ and $14\pi/3$ for $n(D^2-1)/m$. This differs from the [9/8 regime of 1935](../near-nine-eighths-third-rank-1935/theorem.md), which requires the latter quantity to diverge. This does not settle [Erdős–Pach #132](https://www.erdosproblems.com/132) for arbitrary planar configurations.

## 1. The local structure

The structural proof is in two parts: a [packing lemma](packing.md) for all almost-diametral sites and [local locking](locking.md) using active order, unit-disk transitions and the resulting shortest edges. Use their notation:
$A_i$ are the $a$ diameter endpoints in clockwise order, $B$ the remaining unit endpoints, $H=A\cup B$, $U=S\setminus H$, and $a,|B|=3n/7+O(\Delta)$. In particular $m=O(1/n)$. By locking, $p=D^2-1=4m^2-m^4$ and all but $O(\Delta)$ active gaps are locked in opposite pairs. Use
$$
        \theta=\arctan\sqrt p,\quad R=D/2,\quad
        r=(1-m^2)/2,\qquad s=2r .
$$
A locked gap $i,i+1$ has opposite gap $i^*,i^*+1$ of its respective unique mates. Its double $X_i$ has unit contacts exactly $A_{i^*},A_{i^*+1}$ and is at distance $m$ from $A_i,A_{i+1}$. Relative to the common center of their rectangle, $X_i$ lies at radius $r$ midway in angle between the rays of $A_i,A_{i+1}$ at radius $R$; the other double $X_{i^*}$ is antipodal at radius $r$. In particular $s$ occurs and $s<1$, so $d_3\ge s$.

Take the good indices $i$ with every gap $i-4,\ldots,i+4$ locked, and use $A_i,X_i$ as the good sites. Each of the two good populations has size $a-O(\Delta)$. At such an index the local successive outer rays have angular step $2\theta$; the opposite arc has the same order by the mate correspondence. Adjacent locked gaps share their center. All uses of these circles are local.

Two comparisons used below are
$$
         2R\cos(2\theta)<s,\qquad
         T_1=\sqrt{R^2+r^2+2Rr\cos(3\theta)}<s .                      \tag{2}
$$
Indeed $s=1-p/4+O(p^2)$, $2R\cos(2\theta)=(1-p)/\sqrt{1+p}=1-3p/2+O(p^2)$ and the mixed unit contact gives $T_1^2=1-4r\sin^2\theta=1-2p+O(p^2)$.

## 2. Counting within the good sites

At a good active pin the mate is unique, followed in the two directions by the active unit neighbors and then by the two active sites at $2R\cos(2\theta)$. All subsequent active sites are closer, by the [visible-site order theorem 1899](../exposed-targets-pinned-distance-degree-1899/theorem.md). Thus no good active-active pair contributes to $d_3$.

For a good double set $e_i$ equal to its unit radial direction. Because $R\cos\theta=1/2$,
$$
       \tfrac12(A_i+A_{i+1})-X_i=(m^2/2)e_i .
$$
For any $Z\in S$ with $|X_i-Z|<1$, it follows that
$$
 \frac{|A_i-Z|^2+|A_{i+1}-Z|^2}{2}-|X_i-Z|^2
                      =m^2\big(1+e_i\cdot(X_i-Z)\big)>0,             \tag{3}
$$
using the two shortest lengths from $X_i$. Thus at least one of those active replacements strictly increases the distance.

* For $|X_i-A_j|=d_3$, a replacement gives either $D$ or one. In the former case $A_j$ is one of the two contacts of $X_i$, impossible. In the latter case $A_j$ is an active unit neighbor of the chosen replacement, hence adjacent to its mate. Excluding the two contacts leaves just $A_{i^*-1}$ or $A_{i^*+2}$. In either case $|X_i-A_j|=T_1<s$ by the local arc, also impossible.
* For $|X_i-X_j|=d_3$ with both good, a replacement must give one because $X_j$ has no diameter. Thus $A_i$ or $A_{i+1}$ is one of the two contacts of $X_j$. The gap opposite $j$ is therefore one of $i-1,i,i+1$. The last description of the local arcs gives $|X_i-X_j|=2r$ for the opposite of $i$, and $2r\cos\theta<2r$ for the two other choices. Hence the only possibility is $j=i^*$ and $d_3=s$.

There are at most $a/2$ such good-good pairs. If $d_3=s$, at least $(a-O(\Delta))/2$ pairs of that length occur by the antipodal doubles at the good indices; their partners need not themselves be good for this lower bound.

## 3. All exceptional incidences

Every endpoint of a $d_3$-pair is in the set $T$ of the packing lemma, because
$$
                D^2-d_3^2\le D^2-s^2=6m^2-2m^4<m/100
$$
eventually. Thus the set $F$ of sites in $T$ that are not good has size $O(\Delta)$ by (4) of the locking proof. In particular this pays for every involved site of $U$, regardless of its shortest contacts.

Call a site high if it meets some length above $d_3$. At a pin in $F$ the [pinned degree theorem 1912](../sharp-pinned-rank-degree-1912/theorem.md) bounds the number of high targets at distance $d_3$ by seven. A low target at that distance is necessarily in $U\cap T\subset F$, so if only the pin is high count the pair at its low end instead. Pairs with both ends low form diameter pairs in their endpoint set, so number at most $|F|$ by the planar diameter bound. Hence all pairs meeting $F$ contribute $O(\Delta)$. With §2 and $a=3n/7+O(\Delta)$ this proves (1).

## 4. Both alternatives

For the first alternative take the [even rings and patch of 1863](https://github.com/blakestone-x/math/blob/c74b291a60b9cd3e90e020938a0fe57f2635b8a3/Erdos-132-convex-lattice/simultaneous-shortest-second-longest-nine-sevenths-1863/theorem.md) with $k=3n/7+O(\sqrt n)$ even, $\theta=\pi/k$. Then $d_3=2r=s$ on the $k/2$ inner antipodes. The patch has radius $o(1)$, all outer and inner vertices have bounded degree at each of the top two levels and the shortest level, and $\Delta=O(\sqrt n)$.

For the second alternative start on $n+2$ sites with the same construction. Keep the outer site $(R,0)$ and remove its antipodal outer site and the two inner sites with directions $\pi\pm\theta$. Insert one point
$$
                      Z=(-(d'-R),0),\qquad s<d'<1 .
$$
Its unique farthest ring site is $(R,0)$ at distance $d'$; the shorter radius of every inner site gives strict inequality there. Its distances to the patch tend uniformly to $1/2$ and hence are less than $d'$. After the removals the angular offset of every ring site from the ray of $Z$ is at least $2\theta$. Thus every new ring distance is at least $2\sqrt{r(d'-R)}\sin\theta\sim\theta>m\sim\theta/2$, and patch distances are also above $m$. No new diameter, unit or shortest edge is introduced; only $O(1)$ of each kind were removed. Each of the top two lengths and the minimum separation survives. We have $n$ sites, $\Delta=O(\sqrt n)$ and a unique pair at $d_3=d'>s$. These examples show sharpness of the limiting alternatives but do not classify all finite counts.

No priority or external review is asserted. Run **python3 -IB verify.py** and compare **replay.txt** for finite diagnostics; the asymptotic proof is analytic.
