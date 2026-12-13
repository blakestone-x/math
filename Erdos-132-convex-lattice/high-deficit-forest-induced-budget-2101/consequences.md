# When the second distance is rich

Keep the hypotheses and notation of [the budget theorem](theorem.md). Write $\rho_j$ for the induced matching number of component $j$, indexed only over nontrivial components. The count below uses the **original** site set and ranks. It does not strip leaves before applying a global rarity theorem.

## I. A population bound and its extreme profile

**Theorem.** In a diameter forest with $\delta\ge p$ and $N>n$,
\[
                       a+2i\le4\rho-2 .                       \tag{6}
\]
If $W=a+i=4\rho-2$, then necessarily $i=0$, $N=n+1$, and the active graph consists of a single isolated edge together with $\rho-1$ three-edge paths. This is a necessary profile, not a realization assertion.

**Proof.** For a component of stripped length $t$, let $k$ count its suppressed leaves; it has $a_j=t+1+k$ active sites. Write $R_j$ for the allowance
\[
 R_j=\begin{cases}
  3,&t=1,2,\\
  t+1+L,&t\ge3 ,
 \end{cases}
\]
where $L$ counts the interior selection paths without loose ends in §3 of the budget proof. We have
\[
                     N-b\le\sum_j R_j,\qquad R_j\le4\rho_j,
\]
including the two exceptional connected cases by §1. For $t\ge3$ and $L>0$ the $L+1$ distinct pendant centers used in §3 include at most two terminal pivots; the others require distinct suppressed leaves. Hence $L\le k+1$. Consequently $R_j-a_j\le1$ in every case.

Suppose $R_j-a_j=1$. We claim
\[
                              R_j\le3\rho_j .                    \tag{7}
\]
A one-edge component gives this directly; $t=2$ is impossible. Otherwise $L=k+1>0$. The paths without loose ends, in order, have index sets
\[
                 r_j,\ r_j+3,\ \ldots,\ s_j=r_j+3m_j
\]
where in this local display $j$ indexes these paths. Their spans are disjoint: the intervening two indices of any link are each adjacent to a selected pivot, hence cannot be selected. Consecutive spans are separated by at least two steps. Their bracketing pendant centers are the predecessors $r_j-1$ and successors $s_j+1$ from the budget proof. There are at most $k+2=L+1$ available centers, already exhausted by all the predecessors and the last successor. Therefore the first predecessor is $1$, the last successor $t-1$, and every earlier successor equals the next predecessor. Writing $m=\sum m_j$ gives
\[
                          t=2+2L+3m.
\]
In addition to the $L+1$ bracket pendants one can take $m_j$ induced edges between each pair of successive centers $z,z+2+3m_j$: take spine edges starting at indices $z+2,z+5,\dots,z+3m_j-1$, none when $m_j=0$. They have no shared endpoint or cross adjacency with the pendant edges or each other. Thus $\rho_j\ge L+1+m$ for the original component. Since $t+1+L=3(L+1+m)$, this proves (7).

Let $q$ be the number of components with $R_j-a_j=1$. Then
\[
 i+1\le N-b-a\le \sum_j(R_j-a_j)\le q,\qquad
 a+i+1\le N-b\le4\rho-q .
\]
This proves (6). If $W=4\rho-2$, all these bounds force $i=0$, $q=1$, $N=n+1$. The unique positive component has $\rho_j=1$ by (7), and must be an isolated edge: for $t\ge3$ a positive component required $L+1\ge2$ induced edges. Every other component has $R_j=a_j=4\rho_j$.

We check the latter equality carefully. Write $r=\rho_j$. We need $t\ge3$, $t=3r$, $L=r-1$ and $k=L$. If $r\ge2$, the induced matching of $L+1=r$ bracket pendants in the budget proof has no room for an additional edge. Every path without loose ends must therefore be a singleton: a link makes the distance from its path's first predecessor to the next chosen center at least five, allowing the additional spine edge starting two indices after that predecessor.

A pivot of index $3s$, $1\le s<r$, cannot have a pendant. Otherwise take the pendant and $r$ spine edges starting at
\[
             0,3,\ldots,3s-3;\qquad 3s+2,3s+5,\ldots,3r-1 .
\]
These form an induced matching of size $r+1$. Thus each singleton between two pendant centers must itself have index divisible by three. All $r-1$ such singleton indices are needed, namely $3,6,\ldots,3r-3$. Their $2(r-1)$ bracketing centers are all distinct and strictly between indices $1$ and $t-1$, so $k\ge2(r-1)>L$, impossible. Hence $r=1,t=3,k=0$ as asserted. $\square$

## II. Rare distances when the induced number is at most three

Assume $n\ge5$. A rare length means one occurring on at least one and at most $n$ unordered pairs. There are two distinct rare lengths under the hypotheses of [the budget theorem](theorem.md) with $\rho\le3$ whenever
\[
 \begin{cases}
  n\ge167,&\text{if there is a cut},\\
  n\ge59,&\text{if there is no cut}.
 \end{cases}                                                    \tag{8}
\]
Outside the single-edge plus two three-edge-paths active profile, the sufficient thresholds are respectively **134** and **53**.

Indeed the diameter is rare in a forest. If $N\le n$ there is nothing further to show. For $N>n$, part I gives $W=a+i\le10$, and $W\le9$ outside that profile. If there is a cut, [1957, Theorem B](https://github.com/blakestone-x/math/blob/d983c9bb587af1dc08e5764dd682ffa169f303f0/Erdos-132-convex-lattice/sharp-chain-angular-rigidity-1957/theorem.md) applies at
\[
                       n\ge W+32\lfloor W/2\rfloor-3 ;
\]
the right side is $167$ at $W=10$, $134$ at $W=9$, and increasing. This implication concerns two rare lengths, **not** a prescribed rank for the second one. With no cut and $a\ge3$, at the stated thresholds there are at least two sites outside $A$; [1937, Theorem (1)](https://github.com/blakestone-x/math/blob/ad817bc55a1d67725f98838fe5f8a73e52387911/Erdos-132-convex-lattice/no-unit-cut-third-rank-1937/theorem.md) gives
\[
                     \mu(d)\le6a-1+i\le6W-1 .
\]
These upper bounds are respectively $59$ and $53$. The $a=2$ no-cut branch cannot have $N>n$, as in §1 of the budget proof.

## III. Extension using the separate induced-matching theorem

For $\rho\ge4$ the distinct [induced-diameter-forest result](../high-deficit-induced-diameter-forests-2090/theorem.md) supplies two rare lengths under the same graph and gap assumptions at every order: if $N>n$ then $N+\mu(d)\le2n-\ell$ with $\ell\ge0$. Together with part II this proves (8), and the stated off-profile bounds, **for all high-deficit diameter forests**. The broad order-threshold conclusion in this paragraph depends on that separate theorem; parts I and II do not. There is no conclusion here for cycles, low deficit, or all smaller orders.
