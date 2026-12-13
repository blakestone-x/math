# A growing prefix of rare ranks near the relative-gap optimum

Use the setting and notation of the [third-rank theorem 1935](../near-nine-eighths-third-rank-1935/theorem.md): $n$ distinct planar sites, second-largest distinct distance one, diameter $D$, shortest distance $m$, multiplicities $N,M$ of one and $m$, and
$$
             p=D^2-1,\quad \tau=p/m,\qquad
             \Delta=\sqrt n+(9n/8-\min(N,M))_+ .
$$
Let $d_j$ be the $j$th largest distinct distance, with unordered-pair count $m_j$. Assume $n\to\infty$, $n\tau\to\infty$ and $\Delta=o(n)$.

**Theorem.** All ranks through $J=\lfloor\sqrt{n/\Delta}\rfloor$ exist eventually. Uniformly for $3\le j\le J$,
$$
        \operatorname{dist}\big(m_j,\{0,3n/8,3n/4\}\big)
                            \le C j^2\Delta                           \tag{1}
$$
with an absolute $C$. In particular, for some absolute $c>0$ all ranks $3\le j\le c\sqrt{n/\Delta}$ have multiplicity at most $7n/8$ for large $n$. The diameter is rare as well. When $\min(N,M)\ge9n/8-O(\sqrt n)$ this gives a prefix of order at least $n^{1/4}$ with only the second distance nonrare, the prefix constant then allowed to depend on the deficit constant. This last conclusion still assumes $n\tau\to\infty$.

This is not a statement about arbitrary configurations, the sharp power of $n$ in the prefix, or the total number of rare distances in general.

## 1. Local walks at increasing depth

We use the proof of 1935, §§1–4, including its absolute constants. There $A$ is the set of diameter endpoints, $B$ the remaining unit endpoints, and $U$ the other sites. The active size $a=|A|$ is $3n/8+O(\Delta)$, and each regular active site $i$ has a distinct matched double $X_i$ at distance $m$ from it. Its two mates are exactly the two unit neighbors of $X_i$. The common angle $\omega$ between the two mate rays satisfies
$$
          \omega=O(1/n),\quad D(2\cos\omega-1)=1,\quad
          R=\frac1{2\cos(3\omega/2)},\quad r=R-m .
$$
These radii are those in the local walks, not global concentricity assumptions.

For a given $j$ take the active sites $A_j$ all of whose diameter-graph neighbors through graph distance $2j+2$ are regular. Put $B_j=\{X_i:i\in A_j\}$. The walk count in 1935 §1 gives
$$
          |A\setminus A_j|+|B\setminus B_j|=O(j\Delta).                \tag{2}
$$
Indeed the exceptional sites have total diameter degree $O(\Delta)$, and all other sites have degree two, so each initial edge leaving the exception set yields at most one extension without immediate reversal at each subsequent step until another exception. This is uniform for growing $j$. Since $J\Delta\le\sqrt{n\Delta}=o(n)$, $A_j$ is nonempty throughout.

At such a pin the two arms of (3) of 1935 apply through $2j+2$ steps. For $0\le h\le j-1$ they give two opposite-side active targets at step $2h+1$, each with a matched point on its own ray of the local circle at radius $r$. There is an additional step available on both arms for the bisector conclusion. These positions are distinct: $j\le J\le n^{1/4}$, $a\asymp n$ and $j\omega=o(1)$, so the successive labels on either side cannot meet or wrap back; the two parity classes of angular positions lie near opposite ends of the diameter. The inward displacement $m$ of each matched site is fixed by the two consecutive path neighbors, independent of any other local description.

The resulting three lists of lengths are
$$
 \begin{aligned}
       A(h)&=2R\cos((2h+1)\omega/2),\\
       B(h)&=2r\cos((2h+1)\omega/2),\\
       T(h)^2&=R^2+r^2+2Rr\cos((2h+1)\omega),
 \end{aligned}                                                       \tag{3}
$$
for active-active, matched-matched, and mixed pairs, respectively. Here $A(0)=D$ and $A(1)=T(0)=1$. Since the $j$ active lengths are distinct and decreasing, $d_j$ exists and $d_j\ge A(j-1)=1-o(1)$ uniformly in this range.

Every $d_j$-pair within $A_j\cup B_j$ comes from (3). In fact replacing each matched endpoint by its active partner strictly increases a length at least $d_j$ by (8) of 1935, applied successively when necessary. Two endpoints corresponding to the same active site are at distance $m$, not in this range. Thus the active pair has distance at least $A(j-1)$. The visible-site ordering used in 1935 §2 puts its second endpoint among the two listed targets at some step $2h+1$: after the mate pair the active distances decrease strictly in each direction. The matched partners are fixed by that same walk. This proves the assertion also for an ordinary active-active pair without replacements.

## 2. Distinguishing the three lists

Write $c_0=\cos\omega$, $\lambda=r/R$, $q_h=h(h+1)/2$ and set
$$
        Z_h=\frac{c_0-\cos((2h+1)\omega)}{c_0-\cos3\omega}.
$$
Using $p=2R^2(c_0-\cos3\omega)$ and $T(0)=1$, the normalized squared deficits $(1-\text{length}^2)/p$ in (3) are exactly
$$
        Z_h-1,\qquad \lambda^2(Z_h-1)+(1-\lambda^2)/p,\qquad
        \lambda Z_h                                                   \tag{4}
$$
in that order. Their respective integer approximations are
$$
                 q_h-1,\qquad q_h+1,\qquad q_h .
$$
Indeed Taylor expansion with the fourth-order cosine remainder gives $Z_h=q_h+O((h+1)^4\omega^2)$ since the denominator is $4\omega^2+O(\omega^4)$. Also $p=2\omega^2+O(\omega^4)$, $m=p/\tau$, $\tau=2+O(n^{-2})$ and $R=1/2+O(\omega^2)$, so
$$
    1-\lambda=O(\omega^2),\qquad
    (1-\lambda^2)/p=(1+\lambda)/(R\tau)=2+O(n^{-2}).
$$
All three approximation errors are $O((h+1)^4/n^2)=O(1/n)$ uniformly. In particular different approximate integers cannot correspond to equal lengths.

Distinct triangular numbers differing by one give only $q_1-q_0=1$, while difference two gives only $q_2-q_1=2$, since the consecutive gaps are $1,2,3,\ldots$. Hence the only possible overlaps are the common unit value, $T(1)$ versus $B(0)$, and $A(2)$ versus $B(1)$. The second pair is separated by (7) of 1935: $T(1)^2> B(0)^2$. For the third pair one may allow a coincidence without harming (1), since each of its two lists has unit weight in the count below. In fact $B(1)>A(2)$ eventually. To see this use
$$
      \tau=R(1+\lambda+2c_0),\qquad
      \frac{1-B(1)^2}{p}=\frac{1+\lambda}{R^2(1+\lambda+2c_0)} .
$$
From the first identity and $m=O(\omega^2)$ we get $\tau=2+O(\omega^2)$, then $m=\omega^2+O(\omega^4)$. Substituting
$$
       R=\tfrac12+\tfrac9{16}\omega^2+O(\omega^4),\qquad
       \lambda=1-2\omega^2+O(\omega^4)
$$
gives $2-5\omega^2+O(\omega^4)$ for the latter ratio, whereas $(1-A(2)^2)/p=2\cos(2\omega)=2-4\omega^2+O(\omega^4)$. Thus for $d_j<1$ no two of the three lists overlap.

## 3. Exceptional endpoints

By (5) in 1935, the $m$-graph within $U$ has $O(\Delta)$ vertices with degree less than six, called defects. For clarity, if $Y\in U$ at distance $d_j$ from $Z$ has degree six, choose among the six equally spaced shortest steps $w$ in $U$ one with $(Y-Z)\cdot w>0$. At each subsequent degree-six site the incoming step forces its antipodal continuation. At step $t$ the increase in squared distance to $Z$ is exactly
$$
                   2(Y-Z)\cdot w+(2t+1)m^2>0 .
$$
These are actual realized distances, so a defect must be reached within $j-1$ steps. Each defect, last incoming edge and step count determine the start by reversing the straight path. Thus at most $O(j\Delta)$ sites of $U$ are incident with $d_j$.

Combine these sites with the exceptions in (2) into a set $F_j$ of size $O(j\Delta)$. At a pin in $F_j$ the [pinned theorem 1912](../sharp-pinned-rank-degree-1912/theorem.md) with $g=j-1$ gives at most $3(j-1)+1$ targets incident with any longer distance. If a pair meeting $F_j$ has just one endpoint of that high eccentricity, the low endpoint is in $U$ and hence in $F_j$ as well, so count at that pin. The low-low pairs form diameter pairs of their endpoint set and hence number at most $|F_j|$. In total $O(j^2\Delta)$ pairs have exceptional endpoints.

## 4. Multiplicity

If $d_j$ misses all three lists, only exceptional pairs occur. If $d_j$ equals one of $A(h),B(h)$, each active pin in $A_j$ or each matched pin in $B_j$, respectively, gives two targets in its walk. Thus there are at least $|A_j|$ distinct pairs (the walk targets need not themselves have a full regular neighborhood). Within $A_j\cup B_j$ the same angular ordering allows at most $|A_j|$ such pairs, counting twice and then dividing by two. If $d_j=T(h)$, there are at least $2|A_j|$ mixed pairs, by counting at the active end only, and at most that many within the two good lists. There are no other good-good types by §2. Combining these bounds with (2) and the exceptional pairs proves (1), since $a=3n/8+O(\Delta)$.

All constants in the loss, walk, Taylor and incidence estimates are absolute, with $n$ sufficiently large along the given sequence. Choosing $c\le1$ with $Cc^2\le1/8$ gives the stated rare prefix. The proof uses the specified deficit and gap assumptions; it does not prove the full [Erdős–Pach rare-distance conjecture](https://www.erdosproblems.com/132).
