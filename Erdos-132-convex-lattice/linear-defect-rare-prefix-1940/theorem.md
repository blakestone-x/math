# A linear boundary loss for the longest distances near the 9/8 benchmark

Let $S$ consist of $n$ distinct planar points. Denote the decreasing list of distinct positive distances by $d_1,d_2,\ldots$, their **unordered** multiplicities by $m_j$, and the minimum separation by $m$. Normalize $d_2=1$, write $D=d_1$, and let $N,M$ count the pairs at distances one and $m$, respectively. Set
$$
   p=D^2-1,\qquad \tau=p/m,\qquad
   \Delta=\sqrt n+\big(9n/8-\min(N,M)\big)_+ .
$$
Assume throughout that $n\to\infty,\ n\tau\to\infty$ and $\Delta=o(n)$.

**Theorem.** There are absolute $c,C>0$ such that eventually all ranks through $\lfloor cn/\Delta\rfloor$ exist, and simultaneously for $3\le j\le cn/\Delta$,
$$
       \operatorname{dist}\big(m_j,\{0,3n/8,3n/4\}\big)
                             \le Cj\Delta,\qquad m_j\le7n/8.             \tag{1}
$$
In particular only the second distance in that prefix occurs more than $n$ times. With $\min(N,M)\ge9n/8-O(\sqrt n)$ and the same gap hypothesis this gives a prefix of order at least $\sqrt n$, the constant then allowed to depend on the deficit constant.

**Limiting spectrum.** For every prescribed sequence of ranks $4\le j(n)=o(\sqrt n)$, the exact set of possible limits of $m_{j(n)}/n$ under these hypotheses with $\Delta=O(\sqrt n)$ is
$$
                              \{0,3/8,3/4\}.
$$
The upper inclusion follows from (1); the [construction](examples.md) gives the three examples even for $4\le j(n)=o(n)$, a wider range on the example side only. At rank three the middle alternative is impossible by [1935](https://github.com/blakestone-x/math/blob/bc3c3157c6e3f633b10b73aa6409732b3813977b/Erdos-132-convex-lattice/near-nine-eighths-third-rank-1935/theorem.md).

[1936](https://github.com/blakestone-x/math/blob/d3ddfba3ad8a26aaeb73418c92ed0429aaf0fccc/Erdos-132-convex-lattice/near-nine-eighths-rare-prefix-1936/theorem.md) gives $O(j^2\Delta)$ with a rare prefix of order $\sqrt{n/\Delta}$. Here the key improvement is to avoid paying a rank-dependent pin bound at *every* site of a growing exceptional layer. We use two different mechanisms: a pin with three regular targets would force a pair of their supports too close, and a pair in the shortest-edge bulk can be charged along a straight path using progressively larger distances only once per angular sector.

This is a near-extremal result for the [relative-gap benchmark](https://github.com/blakestone-x/math/blob/41e6ab73883147e93622fff7005c5d31d6ded1ed/Erdos-132-convex-lattice/sharp-relative-gap-nine-eighths-1920/theorem.md), related to [Clemen, Dumitrescu and Liu, Problem 1.6](https://arxiv.org/pdf/2505.04283v5#page=3). It does not address arbitrary planar sets in [Erdős–Pach #132](https://www.erdosproblems.com/132), the unrestricted $9/7$ regime or the sharp length of the rare prefix. No historical priority claim is made.

## 1. Long walks still separate the three lists

We specify the growing-depth transfer rather than invoke the conclusion of 1936 outside its range. Use 1935 §§1–4: $A$ is the set of diameter endpoints, $B$ the other unit endpoints and $U$ the remaining sites. We have
$$
 |A|,|B|=3n/8+O(\Delta),\qquad
 \tau=2+O(n^{-2}),\quad D(2\cos\omega-1)=1,\quad 0<\omega=O(1/n),
 \qquad m\sim\omega^2 .
$$
With 1935's definition of regularity, each regular $i\in A$ has exactly two diameter mates, their rays separated at $i$ by angle $\omega$, and has two active unit neighbors. It is matched at distance $m$ to a distinct $X_i\in B$ whose two unit neighbors are precisely the mates. Write $A^0$ for these regular sites, $B^0$ for their matches. The set
$$
                   F=(A\setminus A^0)\cup(B\setminus B^0)
$$
has size $O(\Delta)$; also the total diameter degree of its active sites is $O(\Delta)$. Within $U$ the graph of shortest pairs has $H=O(\Delta)$ sites of degree below six by 1935 (5).

Throughout we may decrease the absolute constant $c$ finitely many times. Let $3\le j\le cn/\Delta$, so $j\le c\sqrt n$. Use $A_j$ for the active pins whose entire closed diameter-graph neighborhood of radius $2j+2$ is regular, $B_j$ for their matches. As in 1936 §1,
$$
                |A\setminus A_j|+|B\setminus B_j|=O(j\Delta),          \tag{2}
$$
since walks leaving the exceptional set have at most one nonreversing continuation at each subsequent regular vertex. Taking $c$ small ensures $|A_j|\ge n/4$ eventually. In particular a walk exists; the loss in (2) need not be $o(n)$ at the upper end.

At each such pin the local diameter walk in 1935 (3) has constant signed turn of magnitude $\pi-\omega$. Its two arms give two active targets at each odd step $2h+1$, $0\le h<j$, with their matches on the same radial lines of the local circle. There is a spare step for the inward bisector even at the last targets. The arm coordinates do not repeat or wrap: the two parities lie in opposite small arcs, with angular spacing $2\omega$ on each and $j\omega=o(1)$. Equivalently the labels on the opposite side are consecutive going outward from the two mates. No global circle is assumed.

Set $R=1/(2\cos(3\omega/2)),\ r=R-m,\ \lambda=r/R$. The active, matched and mixed lengths are respectively
$$
 A(h)=2R\cos((2h+1)\omega/2),\qquad
 B(h)=2r\cos((2h+1)\omega/2),\qquad
 T(h)^2=R^2+r^2+2Rr\cos((2h+1)\omega).
$$
The $j$ distinct active lengths give existence of $d=d_j$, with $d\ge A(j-1)=1-o(1)$. In particular
$$
                 D^2-d^2=O(j^2\omega^2).                              \tag{3}
$$
For a $d$-pair in $A_j\cup B_j$, replacing each matched endpoint by its active partner only increases the length, by 1935 (8), applied successively as needed. The active length is thus at least $A(j-1)$. By the strict active target order beyond the mates in 1935 §2 the other active endpoint is among the listed targets. This accounts for every such pair, including an originally active pair, without asserting a global order on $B$.

For clarity the three lists are disjoint below one throughout this enlarged range. Put
$$
 Z_h=\frac{\cos\omega-\cos((2h+1)\omega)}{\cos\omega-\cos3\omega}.
$$
Their squared deficits relative to one, divided by $p$, are exactly
$$
 u_h=Z_h-1,\qquad v_h=\lambda^2(Z_h-1)+(1-\lambda^2)/p,\qquad
 w_h=\lambda Z_h .                                                     \tag{4}
$$
These follow by the mixed unit contact $T(0)=1$ and $A(1)=1$. We give the separation in a form valid whenever $j\omega=o(1)$. Indeed $Z_h=O((h+1)^2)$, $1-\lambda=O(\omega^2)$, and $(1-\lambda^2)/p=(1+\lambda)/(R\tau)=2+o(1)$. Hence uniformly
$$
       w_h-u_h=1+o(1),\qquad v_h-u_h=2+o(1).
$$
Moreover
$$
       Z_{h+1}-Z_h=\frac{\sin((2h+2)\omega)}{\sin(2\omega)}
                                  =(h+1)(1+o(1)).
$$
For $h\ge2$ this gives $u_h<w_h<v_h<u_{h+1}$. At the start $u_0=-1,\ u_1=w_0=0$, and $0<w_1<v_0<v_1<u_2$: the strict comparisons $w_1<v_0,\ v_1<u_2$ are the fixed-index inequalities from 1936 §2. This proves the claimed separation.

## 2. A pin aimed at regular targets

Regardless of where $Z\in S$ lies, at distance $d$ from $Z$ there are at most two sites of $A^0$, and separately at most two sites of $B^0$.

To prove this choose one class, with $L=D$ for the first and $L=1$ for the second. Suppose there are three targets. Since $D/d<\sqrt2$ eventually, their three directions at $Z$ fit in an interval of width strictly less than $\pi/2$: every pair makes an acute angle, and after lifting relative to one direction the extreme difference is less than $\pi$ and therefore acute as well. Let $Y$ be the middle target, with $P,Q$ its two supports at length $L$, namely its mates or those of its active partner. They are separated by
$$
                       |P-Q|=2D\sin(\omega/2).
$$
Each support is within $L$ of all three targets, also for $L=1$ since sites in $B$ meet no diameter. Neither support equals $Z$ as $d<1$.

On the circle centered at $Z$ of radius $d$, $Y$ is thus a farthest target from $P$ among the three. Its direction is closest among them to $-(P-Z)$. The angular nearest-direction cell of the middle direction runs between its two adjacent angular bisectors, so this closest angle is less than $\pi/4$, including ties. Explicitly, after rotating the middle direction to zero, let the other angles be $-a,b$ with $a+b<\pi/2$. The two cosine inequalities force the argument of $-(P-Z)$ into $[-a/2,b/2]$ modulo $2\pi$. Consequently
$$
       L^2=|P-Y|^2\ge d^2+\sqrt2\,d|P-Z|,
       \qquad |P-Q|\le\sqrt2\,(D^2-d^2)/d
$$
using the same calculation for $Q$. This would give $\omega=O(j^2\omega^2)$ by (3). But $j^2\omega\le C_0 c^2$ for an absolute $C_0$ since $\Delta\ge\sqrt n$. Taking $c$ sufficiently small excludes the triple.

## 3. Charging the exceptions

By the [boundary incidence lemma](incidence.md) with $V=U$, $g=j-1$, all $U,U$ pairs at length $d$ number $O(j\Delta)$: in its notation $E=O(j^2\omega^2)$ by (3) and $m=O(\omega^2)$, so $g^2E=O(1)$. Also only $O(j\Delta)$ sites in $U$ are involved in **any** $d$-pair. Indeed the outward walk from 1935 §3, with the other site anywhere in $S$, determines each full start by defect, last edge and step count at most $j-1$.

For pairs meeting $F$, count at each such pin the targets with longer incident edges by [1912](../sharp-pinned-rank-degree-1912/theorem.md), at most $3(j-1)+1$. The remaining targets lie in $U$, since all active or unit endpoints meet a longer edge. They belong to the $O(j\Delta)$ involved sites of $U$, and by the low-target part of (III) of the [lemma](incidence.md) contribute at most their number plus $2|F|$ pairs in total. Thus $O(j\Delta)$ pairs meet $F$.

Every remaining pair outside the induced good set $A_j\cup B_j$ has a regular or matched-regular endpoint and an opposite endpoint in
$$
    (A^0\setminus A_j)\ \cup\ (B^0\setminus B_j)\
         \cup\ \{\text{sites in }U\text{ involved in a }d\text{-pair}\}.
$$
There are $O(j\Delta)$ possibilities for this opposite pin. Section 2 charges at most **four**, not order $j$, targets per pin. This proves that the entire exceptional pair count is $O(j\Delta)$.

## 4. Counting

If $d$ is absent from (4)'s length lists there are only exceptional pairs. At an active-active or matched-matched level each corresponding good pin gives two actual targets; dividing the resulting incidences by at most two gives at least $|A_j|$ unordered pairs. Restricting both ends to good pins gives at most $|A_j|$ pairs by the same list and its strict separation. At a mixed level use only active pins for both bounds, giving $2|A_j|$ instead. Targets of good pins need not themselves be good for the lower bounds. Since $|A_j|=3n/8+O(j\Delta)$, this proves the first part of (1). All constants can be held fixed while reducing $c$ once more to ensure $Cc\le1/8$. The diameter is rare by the planar diameter bound, and $N>n$ eventually. This finishes the proof.
