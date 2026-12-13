# A necessary top-gap scale at the restricted optimum

This note uses notation and numbered formulas from the [upper bound](theorem.md). Assume $n\to\infty$, $n\tau\to\infty$ and $\min(N,M)\ge9n/8-o(n)$. Then
$$
      N,M=9n/8+o(n),\qquad a,b,v=3n/8+o(n),\qquad
      u=n/4+o(n),\qquad L,l,q=o(n).
$$
There is a matching by shortest edges between active sites and doubles covering all but $o(n)$ of each. For all sufficiently large $n$,
$$
         D-1<m=O(n^{-2}),\qquad
         \frac m{D-1}=1+O(n^{-2}),\qquad \tau=2+O(n^{-2}).
$$
These are necessary conditions. In particular no lower bound of order $n^{-2}$ on $m$, or complete classification of the point sets, is asserted.

## 1. Population

The low range in (1) cannot occur along any subsequence. Thus $\tau>9/5$ eventually, and the absolute top-gap estimate applied to $N$ gives $p=O(n^{-2})$, $D=1+O(n^{-2})$, $m<5p/9=O(n^{-2})$. In particular $a\ge N-n\ge3$. On the nonseparated part $m\ge D-1$ all tiling assumptions apply eventually, including (5) since $\delta$ is there bounded below by an absolute positive multiple of $n^{-1/2}$. On the separated part (4) suffices for (14) and (15).

Thus (15) gives $L,q=o(n)$ and $N,M=9n/8+o(n)$. Each inequality entering that weighted sum, namely both of (3) and the first of (14), is tight to $o(n)$ since all their weights are positive and $E=o(n)$. Comparing the two inequalities of (14) now gives $l=o(n)$. Hence $2a+b$ and $a+2b$ are both $9n/8+o(n)$, which fixes $a,b,u$ to the stated precision, and (2) gives $b-v=o(n)$.

## 2. Separating out the matching

We first note a local exclusion valid in **both** ranges. Two doubles at distance $m$ cannot have their four normals in an arc of width $0.03$. Indeed repeat the squeeze in §3 of the upper bound with $\rho=m$, using $0.03$ instead of $\delta$. It gives
$$
                  r\le 2.5m+1.275p<2.7p
$$
since $m<5p/9$. The two products that would be at least $p/2$ at a missing mate are at most $0.03\cdot2.7p$ and $0.06(2.7p+m)$, respectively. These are strictly smaller than $p/2$. The extreme-normal contradiction then applies unchanged.

On the nonseparated part use the same good tiles as for (14). The local exclusion shows that every retained shortest edge within $B$ has a nondouble endpoint and hence these edges number at most $6(b-v)=o(n)$. The outgoing edges from $U$ together with **all** edges $B\to U$ number at most $3u$ by §§4 and 6: each such incoming edge uses a separate spare slot. The retained active-active edges number at most $L$. All mixed edges involving nondoubles number at most $6(b-v)$. Thus, writing $t$ for the number of retained mixed edges to doubles, we obtain
$$
                       M\le3u+t+o(n).                                 \tag{S}
$$
By §6 these $t$ edges are a matching.

On the separated part there are no edges between $A$ and its complement, and at most $L$ within $A$. To get (S) with $t=0$, tile the complement alone using $W=m\sqrt n/200$, discarding $O(\sqrt n)$ cut edges by the same averaging argument. Use only the unit normals from $B$; wherever present in a tile they span less than $2\pi/5$ for large $n$, since any two differ by at most $D+\sqrt2 W=1+o(1)$ in norm. The integration proof of (6) still applies with this width, since $\tan(2\pi/5)$ is an absolute constant. Thus only $O(1)$ tiles have width above $0.03$. These contain only $O(\sqrt n)$ sites of $B$ by convex perimeter, so discard every shortest edge meeting one of these exceptional $B$ sites. In each remaining tile orient as in §4, using a generic tilt between $0.03$ and $0.09$ past all normals when present. No $U$ site can have an active neighbor at $m$, so the same slot accounting bounds the edges incident to $U$ by $3u$. Again the normal exclusion leaves at most $6(b-v)$ retained shortest edges in $B$. This proves (S) on this part as well.

Since $M-3u=3n/8+o(n)$, the separated part is eventually absent, and $t\ge3n/8-o(n)$ proves the matching assertion.

## 3. Matched angles

At any matched active site $i$ with double $X$, both unit neighbors of $X$ are mates of $i$ by the close-site rule. They are distinct. Equality in (9) at both gives the same positive angle $\omega$ between the two corresponding normals for each matched $i$, with
$$
                        \cos(\omega/2)=(\tau+m)/(2D).
$$
These $t$ intervals of active support directions have disjoint interiors by §2. Hence $t\omega\le2\pi$, so $\omega=O(1/n)$. It follows directly that $\tau=2+O(n^{-2})$. Furthermore
$$
        (m-D+1)(1+D-m)=1-(D-m)^2=2Dm(1-\cos(\omega/2)).
$$
The right side is strictly positive and $O(m/n^2)$, which proves the stated strict inequality and ratio.
