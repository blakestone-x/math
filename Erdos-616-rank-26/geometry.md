# A forced quartet and a lower bound on the number of vertices

*Blake Stone math project · 12 December 2026 · Proposed argument for independent review*

This note concerns arbitrary uniform set families in [Erdős problem #616](https://www.erdosproblems.com/616). It gives a reduction at rank 26 and a quantitative obstruction for a range of ranks. The arguments are independent of the computer search.

## Statement

Let $x\ge1$ and $\delta\ge0$ be integers with $2\delta<x$. Write

$$
r=5x+1+\delta,\qquad m=x+1.
$$

Suppose an $r$-uniform family $\mathcal F$ has transversal number $\tau\ge m$ and satisfies the following local condition.

> Every nonempty subfamily of at most seven edges with union of size at most $3r-3$ has a common vertex.

Write $N$ for the size of the union of $\mathcal F$. Then an empty-intersection quartet exists. The minimum pair intersection has size $m+p$ for some $0\le p\le\lfloor\delta/3\rfloor$, and

$$
N\ \ge\ 9x+1+2\delta-p+\frac{9x^2}{3+\delta}.
$$

In particular, for $x\ge9$ this covers all five ranks $5x+1$ through $5x+5$. At $\delta=0$ the bound is $N\ge3x^2+12x+1$. Moreover, the family then contains an empty-intersection quartet with two specified singleton triple intersections and **exactly** $3r-2$ vertices in its union. Section 3 gives all its cell sizes. At $r=26$ this gives $N\ge136$ and reduces the starting quartets to nine parameter pairs.

These are necessary conditions on a putative counterexample. No existence or sharpness of the vertex bound is claimed.

## 1. An empty-intersection quartet is necessary

Any set of at most $x$ vertices can be avoided by an edge. Cover one edge by at most six sets of at most $x$ vertices each, possible since $r\le6x$. Choose one avoiding edge per set. Together with the starting edge this gives an empty-intersection subfamily of at most seven edges.

Let $k$ be the smallest number of edges with empty intersection. Any two meet since $2r\le3r-3$. If three had empty intersection, their three pair intersections would be disjoint and nonempty, leaving at most $3r-3$ vertices in their union. Thus $4\le k\le7$. Every pair intersection hits the entire family, so has size at least $m$.

For $s$ edges write $\rho$ for $rs$ minus their union size, the number of repetitions. Whenever $s\le7$ and the intersection is empty, the local condition gives

$$
\rho\le (s-3)r+2.
$$

Any two edges meeting in $u$ points can be extended to a list with empty intersection by covering those $u$ points by $\lceil u/x\rceil$ sets and avoiding each. Hence $k\le2+\lceil u/x\rceil$ and $u\ge x(k-3)+1$. In a smallest empty-intersection family every vertex of the union occurs with multiplicity $d$ between 1 and $k-1$. Since $\binom d2\le(k-1)(d-1)/2$, summing pair sizes gives

$$
\binom k2\big(x(k-3)+1\big)\le\frac{k-1}{2}\rho.
$$

The difference between this lower bound on $\rho$ and the local upper bound is

$$
x(k-3)(k-5)+1-(k-3)\delta.
$$

It is positive for $k=6,7$. When $\delta=0$ it also excludes $k=5$.

**Excluding $k=5$ for $\delta>0$.** If $k=5$, every triple intersection is a transversal. Let $m+h$ be the smallest triple size. Avoiding $x$ vertices in any pair intersection shows that every pair has size at least $2x+1+h$. In an empty-intersection five-tuple the same multiplicity count gives

$$
10(2x+1+h)\le2\rho\le 2(2r+2),
\qquad 10h\le4\delta-2.
$$

In particular $h<\delta$. In a minimum triple intersection $T=A\cap B\cap C$, choose two disjoint $(h+1)$-subsets. This is possible since $2(h+1)\le2\delta<x$. Avoid each of their complements in $T$, obtaining edges $D,E$ whose traces on $T$ are disjoint. Thus the five edges have empty intersection.

The starting triple contributes at least $3(2x+1+h)-(m+h)=5x+2+2h$ repetitions. Each of $D,E$ meets the starting union in at least

$$
\frac{3(2x+1+h)-(h+1)}2=3x+1+h
$$

points, since at most $h+1$ vertices of either edge are counted three times in its three pair overlaps. The five edges therefore contribute at least $11x+4+4h>2r+2$ repetitions, impossible. This proves $k=4$.

The seven-edge hypothesis starts this argument. Once the quartet is forced, the remaining applications of the local hypothesis need at most four edges. At $\delta=0$ the initial seven cannot generally be replaced by six. The family of all $r$-subsets of $r+x=6x+1$ points has transversal number $x+1$, and any six edges meet since their complements cover at most $6x$ points.

## 2. Many edges forced by one minimum pair

Take $A,B$ with minimum intersection $P=A\cap B$ of size $m+p$. The preceding multiplicity bound in an empty-intersection quartet gives $4(m+p)\le r+2$, so $4p\le x-1+\delta$ and $p\le x-1$.

Set $L=\lfloor |P|/(p+1)\rfloor\ge2$. Choose disjoint $(p+1)$-subsets $J_1,\ldots,J_L$ of $P$. Since each $P\setminus J_i$ has size $x$, choose an edge $C_i$ missing that complement. Its trace on $P$ is nonempty by triple intersection and is contained in $J_i$. Define

$$
d_i=|A\cap C_i|+|B\cap C_i|-2m-|P\cap C_i|+1,\qquad
R_i=C_i\setminus(A\cup B).
$$

Minimality of $P$ gives $d_i\ge2p-(p+1)+1=p$. The overlap of $C_i$ with $A\cup B$ is $2m-1+d_i$, so $|R_i|=3x+\delta-d_i$. For $i\ne j$ the four edges $A,B,C_i,C_j$ have empty intersection. Adding their overlaps in order gives

$$
(m+p)+2(2m-1)+d_i+d_j+|R_i\cap R_j|\le r+2.
$$

Consequently

$$
|R_i\cap R_j|\le\delta-p-d_i-d_j\le\delta-3p.
$$

This proves $3p\le\delta$, and $d_i\le\delta-2p$ since there is another index $j$. In particular $|R_i|\ge3x$.

Let $S=\sum_i|R_i|$. By Cauchy–Schwarz applied to the vertex multiplicities in these sets,

$$
\left|\bigcup_iR_i\right|
\ge \frac{S^2}{S+L(L-1)(\delta-3p)}
\ge \frac{9x^2}{3x/L+(1-1/L)(\delta-3p)}
\ge \frac{9x^2}{3+\delta}.
$$

The middle inequality uses $S\ge3xL$ and monotonicity of $s^2/(s+c)$ for $s>0,c\ge0$. The last uses $L=1+\lfloor x/(p+1)\rfloor\ge x/(p+1)$. Adding the $2r-m-p$ vertices of $A\cup B$ proves the stated bound.

## 3. Exact structure when $r=5x+1$

Here $p=0$, $L=x+1$, all $d_i=0$, and the $R_i$ are pairwise disjoint sets of size $3x$. Label the edges $C_v$ by $v\in P$. We have

$$
P\cap C_v=\{v\},\qquad |A\cap C_v|=|B\cap C_v|=m.
$$

Thus the minimum triple intersection is exactly one. The argument applies to **every** minimum pair $A,B$ and to any choices of the $C_v$ with the indicated singleton traces.

Fix distinct $v,w\in P$. The edges $C_v,C_w$ have no common point outside $A\cup B$ and no common point in $P$. Write

$$
a=|A\cap C_v\cap C_w|,\qquad b=|B\cap C_v\cap C_w|.
$$

Then $a+b=|C_v\cap C_w|\ge x+1$. Interchanging $A,B$ if necessary gives $1\le a\le b\le x$, since $C_v$ has just $x$ points in each of $A\setminus P,B\setminus P$. The repetition count of this quartet is exactly $r+2$ by Section 2, so its union has size $3r-2$.

For the four labels $A,B,C_v,C_w$ use the bits $1,2,4,8$ in that order. The cell with mask $s$ consists of vertices belonging to precisely the indicated labels. Subtracting triple cells from pair intersections and then from the edges gives

| Masks | Size per cell |
|---|---:|
| 1 | $2x+a$ |
| 2 | $2x+b$ |
| 4, 8 | $3x$ |
| 3 | $x-1$ |
| 5, 9 | $x-a$ |
| 6, 10 | $x-b$ |
| 7, 11 | $1$ |
| 12, 15 | $0$ |
| 13 | $a$ |
| 14 | $b$ |

For $x=5$, the possible pairs $(a,b)$ are $(1,5)$, $(2,4)$, $(2,5)$, $(3,3)$, $(3,4)$, $(3,5)$, $(4,4)$, $(4,5)$ and $(5,5)$.

### A further consequence for larger pair intersections

Let two edges now have intersection $P$ of size $x+t$ with $1\le t\le x$. Every $t$-subset $J$ of $P$ must occur as $P\cap C$ for an edge $C$ meeting each of the two edges in exactly $m$ points.

To see this, first consider any triple with common size $u\le x$ and pair sizes $m+e_1,m+e_2,m+e_3$. For any chosen pair, say the first, avoid $x$ points of its intersection including all $u$ common points. The new edge meets the union of that pair in at least $2m-(1+e_1)$ points. The resulting quartet has empty intersection. Counting repetitions gives

$$
3m+e_1+e_2+e_3-u+2m-1-e_1\le r+2,\qquad e_2+e_3\le u-1.
$$

This holds for any two excesses. Now avoid $P\setminus J$ and call the resulting edge $C$. Its common trace has size $u\le t$, while one of the three excesses is $t-1$. The inequalities force $u=t$ and both other excesses zero, proving the assertion.

In particular a single pair of size $x+t$ requires at least $\binom{x+t}{t}$ distinct further edges. This additional restriction is independent of how the nine rank-26 starting cases are searched.

