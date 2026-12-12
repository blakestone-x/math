# The modified frame inequality and exponent balance

Use (3)–(5) in [the prefix proof](theorem.md); in particular $q=n/m$, $X=Bq^4=o(n^{13/48})$ and $s=\lceil n^{1/48}\rceil$. The changes from the [frame calculation of batch 1640](../rare-distance-quarter-power-growth-1640/conics.md) are the two different intersection caps and the **different** roles of $Bs$ and $B$. We give the resulting argument to make those changes explicit.

## 1. Selecting an oriented shape

Assign every record to a most frequent ordered shape among its owners and erase it from other shapes. For a record with $a$ owners and a maximizing class of $b$ owners, at least $a(a-b)$ ordered pairs among them are of different shapes. By [the radius-order lemma](radii.md), summed over records there are $O(m^2n^{2/3})$ such cross-shape pairs. By Cauchy–Schwarz the erased mass is at most
$$
\sqrt{Tm\cdot O(m^2 n^{2/3})}=o(m^2),
$$
because $Tq\ll Xs=o(n^{14/48})$ and $14/48<1/3$.

The surviving supports are pairwise disjoint between shapes. Discard shapes whose support exceeds $64T$ times their numbers of owners: their combined owner count is at most $m/64$, costing at most $m^2/64$ more records with multiplicity. By (5), some remaining shape with $r_0$ owners retains $\gg r_0m$ records with multiplicity. Take the direct isometries $h_i(x)=A_i(x-i)$ used in [the quota construction](selection.md#3-adaptive-quotas-on-the-normalized-center). These place the first partner on the positive horizontal axis. The second partner has at most two normalized possibilities by congruence. Keep one choice carrying at least half the retained mass. It has $r\asymp r_0$ owners in a set $I$, since each owner contributes at most $m$ records.

For $i\in I$ let $D_i\subseteq h_i(P)$ consist of the normalized vectors of retained tests. With $\lambda=r/m$, put
$$
K_0=Bs q^3\min\left(1,\frac{1}{\lambda q\sqrt{Bs}}\right).
$$
We have
$$
\sum_{i\in I}|D_i|\gg rm,\qquad
\left|\bigcup_{i\in I}D_i\right|\ll K_0r .
\tag{F1}
$$
Indeed each record gives at most two images in this now common frame, so the support is $O(Tr_0)=O(Bs q^3 r)$. The first two distances alone now suffice up to two choices, giving the second estimate $O(nq\sqrt{Bs})=O(r q^2\sqrt{Bs}/\lambda)$.

## 2. A rectangular estimate with a class cap rather than a circle cap

The only cap on inverse-frame classes needed below is
$$
R=O(n^{17/24})
$$
from [selection (S2)](selection.md#3-adaptive-quotas-on-the-normalized-center). The test set is **not** assumed to satisfy this circle cap. The displacement bound uses the **original** gap $g=2B+2$, not $2Bs+2$.

For $z\in P,\ k\in I$ let $N_{zk}$ count $i\in I$ with $h_i z\in D_i\cap D_k$. Then $\sum_{z,k} N_{zk}=\sum_{i,k}|D_i\cap D_k|$, so two applications of Cauchy–Schwarz give
$$
S:=\sum_{z,k} N_{zk}^2\gg rm^3/K_0^2.
$$
Each term from indices $i,j,z,k$ gives an input $h_k^{-1}h_jz\in P$ mapped into $P$ by $h_k^{-1}h_i h_j^{-1}h_k$, injectively indexed by $z$ for fixed $i,j,k$.

For $U\subseteq P$ write $r_U(v)$ for the number of ordered pairs with displacement $v$. Then $\|r_U\|_2\ll\sqrt B\,|U|$ since pairs of gap at least $g$ have multiplicity $O(B)$, and the other $O(B|U|)$ pairs have multiplicity at most $|U|$. For $I_A=\{i:A_i=A\}$ and $i,j\in I_A$ the mapping is translation by $A_k^{-1}A(j-i)$. Cauchy–Schwarz on the displacement counts for $I_A$ and $P$ bounds these terms for fixed $A,k$ by $O(B|I_A|m)$. Thus translations including the identity cost $O(Br^2m)$ in total.

For $A_i\ne A_j$, $h_i h_j^{-1}$ is a nonidentity rotation of center $w$, so $h_i^{-1}w=h_j^{-1}w$. At each $w$ group indices by equal values $v_k=h_k^{-1}w$. Distinct pairs in a class correspond exactly to the rotations about $w$ in this count. Two different classes of size at least two share at most one index even across different $w$, since distinct direct isometries cannot agree at two inputs. Write $W_w$ for the total size of classes above $2\sqrt r$ at $w$, called large, and $E_w^s$ for the number of ordered distinct pairs in common small classes at $w$ (the superscript means small). We use
$$
\sum_w W_w\le2r,\quad \sum_w E_w^s\le r^2,\quad
\sum_w(E_w^s)^{3/2}\ll r^{5/2}.
\tag{F2}
$$
The first follows by counting class intersections as in [1640 (C6)](../rare-distance-quarter-power-growth-1640/conics.md); the second counts index pairs. The last is [1640 (I3)](../rare-distance-quarter-power-growth-1640/incidences.md), an incidence estimate for direct isometries with distinct preimages of zero, as these $h_i$ have. It does not require a bound on circles in $P$.

For fixed $i,j$ with center $w$, let $F_k$ be the set of inputs in $P$ mapped into $P$ by the corresponding conjugate, a rotation about $v_k$ of the same angle. First suppose $i,j$ are in a common small class and put $Z=\sum_{k\ {\rm small}}|F_k|$ over indices in small classes at $w$. The sum of $|F_k\cap F_l|$ over such ordered $k,l$ is at least $Z^2/m$. Common inputs whose two outputs are at gap at least $g$ cost $O(Br^2)$: for each $k,l$ the output displacement is fixed and the first output is injective. For the other gaps fix an input and weight each output by the number of these $k$ producing it. Different centers give different outputs for a fixed nonzero angle, so the sum of squared weights is at most $r+E_w^s$. Each output has $O(B)$ sites at short gap including itself. By twice the product being at most the sum of squares, these terms cost $O(Bm(r+E_w^s))$. Thus
$$
Z\ll m\sqrt B\sqrt{r+E_w^s}.
$$
Summing over these pairs $i,j$ and $w$ costs $O(m\sqrt B\, r^{5/2})$ by (F2). Allowing the remaining $k$ in large classes at $w$ costs $O(mr^{5/2})$ since $E_w^s\le2r^{3/2}$ and $\sum W_w\le2r$.

Finally let $i,j$ belong to one large class at $w$ and allow all $k$. Write $E_w$ for the number of these ordered distinct pairs, so $E_w\le RW_w$ **by the class quota**. Put $Z_{ij}=\sum_k |F_k|$. Cauchy–Schwarz over inputs and a split into equal and unequal centers gives
$$
Z_{ij}^2/m\le RZ_{ij}+
\sum_{\substack{k,l\\v_k\ne v_l}}r_P\big((1-A_i A_j^{-1})(v_k-v_l)\big).
\tag{F3}
$$
Here $1$ is the identity matrix. At equal centers at most $R$ indices $l$ accompany a fixed $k$, the second use of the class quota. At unequal centers the displayed displacement is the difference of the two outputs. For fixed $a=v_k-v_l\ne0$ the vectors $(1-A)a$ as the rotation $A$ varies are distinct and lie on the circle centered at $a$ of radius $|a|$. The sum of $r_P$ there is $O(m^{4/3})$ by [1640 (I1)](../rare-distance-quarter-power-growth-1640/incidences.md) on the $m$ equal-radius circles centered at $x+a$ for $x\in P$. No circle occupancy assumption on $P$ enters. For fixed $w$, each rotation occurs at most $W_w$ times among these pairs, since it and $i$ determine $j$.

Let $Z_w=\sum_{i,j}Z_{ij}$ for the indicated large-class pairs. Sum (F3) and apply Cauchy–Schwarz to get for $E_w>0$
$$
Z_w^2/(mE_w)\le R Z_w+O(r^2W_wm^{4/3}),\qquad
Z_w\ll mR^2W_w+m^{7/6}r\sqrt R\,W_w.
$$
Sum with (F2), combine all estimates for $S$ and divide by $rm^3$. This yields
$$
K_0^{-2}\ll
B\lambda/m+\sqrt B\,\lambda^{3/2}/\sqrt m+
R^2/m^2+\sqrt R\,\lambda/m^{5/6}.
\tag{F4}
$$

## 3. Exponents

For $0\le t\le2$, the two supports in (F1) give
$$
K_0^2\lambda^t\le (Bs)^2q^6(q\sqrt{Bs})^{-t}.
$$
Multiply (F4) by $K_0^2$ and use $m=n/q,\ R\ll n^{17/24}$. The four resulting terms are at most constant multiples of
$$
\frac{B^{5/2}s^{3/2}q^6}{n},\qquad
\frac{B^{7/4}s^{5/4}q^5}{n^{1/2}},\qquad
\frac{B^2s^2q^8}{n^{7/12}},\qquad
\frac{B^{3/2}s^{3/2}q^{35/6}}{n^{23/48}}.
$$
In each term $B^u q^v\le X^u$ since $v\le4u$. Substitute $X=o(n^{13/48})$ and $s\asymp n^{1/48}$. The net powers of $n$ in order are
$$
-7/24,\qquad 0,\qquad 0,\qquad -1/24 .
$$
Both zero-power terms are $o(1)$ as they contain positive powers of $X/n^{13/48}$. Hence the right side tends to zero, a contradiction.

## 4. A barrier for these particular estimates

There is an exact reason for the chosen power of $s$. Keep the shell contribution $O(n^{3/4}/s^2)$ to the class cap separate from the noncentral $O(n^{2/3})$. The second term of (F4) and the heavy-shell part of the third, after multiplication and the same substitution $B^u q^v\le X^u$, have respective majorants up to constants
$$
U=X^{7/4}s^{5/4}n^{-1/2},\qquad V=X^2s^{-2}n^{-1/2}.
$$
They obey the identity $U^8 V^5=X^{24} n^{-13/2}$. Forcing *both majorants* to be $o(1)$ requires $X=o(n^{13/48})$ regardless of the choice of $s$. This is only a barrier to optimizing this particular pair of estimates. It is not a lower bound on actual coincidences, a counterexample to a larger exponent, or a claim that the frame method itself cannot improve.
