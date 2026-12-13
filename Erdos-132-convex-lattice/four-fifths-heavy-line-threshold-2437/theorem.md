# A four-fifths line bound for every fixed subunit distance budget

Let $S$ consist of $n$ distinct points in the Euclidean plane. Write $D$ for the number of distinct **positive distances**, not the diameter. Write $K$ for the number of those distances occurring on at most $n$ unordered pairs of the **full** set.

**Theorem.** For every fixed $0<\rho<1$, if $D\le(1-\rho)n$, every line contains $O_\rho(n^{4/5})$ points of $S$.

More precisely, if an actual line contains $m\ge n^{4/5}$ points, then
$$
 \begin{aligned}
 D&\ge n-O\left(n^{429/430}+\frac{n^3}{m^{5/2}}\right),\\
 K&\ge n/2-O\left(n^{429/430}+\frac{n^3}{m^{5/2}}\right).
 \end{aligned}                                                       \tag{1}
$$
In particular $m/n^{4/5}\to\infty$ suffices for $D\ge(1-o(1))n$ and $K\ge(1/2-o(1))n$. For $m\ge c n^{4/5+\epsilon}$ with fixed $c,\epsilon>0$, the error is $O_c(n^{1-\min(1/430,5\epsilon/2)})$. At a fixed multiple of $n^{4/5}$ the second error term need not be sublinear.

**Comparison.** At $D\le n/5$, [Raz, Roche-Newton and Sharir, Theorem 1](https://arxiv.org/pdf/1410.1654#page=2) give a line bound of $O(n^{43/52}\operatorname{polylog} n)$, and [Das, Pohoata and Sheffer, Corollary 1.17](https://arxiv.org/pdf/2410.20618v1#page=6) give $O_\eta(n^{13/16+\eta})$ for every $\eta>0$. The exponent here is smaller than those stated exponents and the fixed budget is more general. Our proof uses [2428](https://github.com/blakestone-x/math/blob/d982ec1aad079de1b9a2c81ebbd0de92be38a4bc/Erdos-132-convex-lattice/perpendicular-column-trimming-2428/theorem.md), which in turn uses the unequal-height incidence approach. The step below is a uniform bound on the **total** mass on any specified collection of perpendicular lines; controlling only the largest perpendicular line would lose too much.

The use of nearby ranks is related to the proximity method of [Solymosi and Zahl](https://arxiv.org/abs/2211.13294), also used in [Das and Sheffer, §§1, 3](https://arxiv.org/pdf/2504.04594v1#page=2). Here we compare ordered **pairs of distances from consecutive anchors**. We require no spacing, strip, or bound on the number of points on individual parallel or perpendicular lines. The comparison was checked on 2026-12-13 and does not assert priority or settle unrestricted [Erdős–Pach #132](https://www.erdosproblems.com/132).

## 1. Perpendicular concentration bound

Rotate the given line to the horizontal axis. Its anchor coordinates are $a_1<\cdots<a_m$, with $m\ge1$. A column is a line $x=\mathrm{constant}$.

**Proposition.** Suppose $D\le Cn$ for a fixed $C\ge1$. If $T\subseteq S$ has $t$ sites on $J$ occupied columns, then
$$
             t\ll_C \frac{n^2J}{m^2}+\frac{n^3}{m^{5/2}}.           \tag{2}
$$
The columns, the chosen sites on each, and all sites off the original line are arbitrary. The result is trivial when $m\le n^{4/5}$, since the last term is then at least $n$. We may suppose $m>n^{4/5}$, $n$ sufficiently large depending on $C$, and $t>0$.

We use the [Szemerédi–Trotter incidence theorem, Theorem 1](https://trotter.math.gatech.edu/papers/38.pdf#page=3) in its usual all-range form for $P$ distinct points and $N$ distinct lines:
$$
                 I\ll P^{2/3}N^{2/3}+P+N.                          \tag{3}
$$
Outside the central range the linear terms follow directly: $I\le P+\binom N2$ by counting intersections, and $I\le N+\binom P2$ by counting point pairs.

### A single column

Let $\Delta$ be the set of squared distances of $S$ with zero adjoined, so $|\Delta|=D+1$. For a column of $w$ sites at $x_0$, let $V$ be its set of squared heights and $A=\{a_i-x_0:1\le i\le m\}$. Then $|V|\ge w/2$ and $|A-A|\le2D+1$, the latter by the distances on the original line. On the grid $(A-A)\times\Delta$ take the curves
$$
            Y=(z-r)^2+c,\qquad r\in A,\ c\in V.
$$
Each contains the $m$ distinct grid points $(r-u,u^2+c)$ for $u\in A$. The shear $(z,Y)\mapsto(z,Y-z^2)$ takes the curves to distinct lines with slopes $-2r$ and intercepts $r^2+c$. By (3),
$$
             m^2w\ll_C n^{4/3}(mw)^{2/3}+n^2+mw.
$$
Absorb the last term for large $m$. Thus the maximum number $W$ of sites of $T$ on one column satisfies
$$
                 W\ll_C n^4/m^4+n^2/m^2\ll_C n^4/m^4.             \tag{4}
$$

### Consecutive profiles

For $p=(x,y)\in T$ and $1\le i<m$, form
$$
             F_i(p)=((x-a_i)^2+y^2,\ (x-a_{i+1})^2+y^2).
$$
Let $E$ count all ordered collisions $F_i(p)=F_j(q)$, including the diagonal. For fixed $p$, the ranks in the sorted set $\Delta$ of its squared distances to the anchors decrease and then increase, allowing a tie at the bottom. Thus the sum of absolute differences of successive ranks is at most $2D$. For at least half the indices the difference is at most $4D/(m-1)$. There are at most
$$
             (D+1)\big(1+8D/(m-1)\big)\ll_C n^2/m
$$
possible ordered profiles satisfying that rank condition, including both orders and ties. Cauchy–Schwarz applied to at least $(m-1)t/2$ such occurrences yields
$$
                     E\gg_C m^3 t^2/n^2.                           \tag{5}
$$

## 2. Controlling repeated affine maps

Let $d_i=a_{i+1}-a_i>0$ and $c_i=(a_i+a_{i+1})/2$. Write $q=(x',y')$. Subtracting the two coordinates of each profile gives the necessary identity
$$
                     d_i(x-c_i)=d_j(x'-c_j).
$$
For $d_i=d_j$, this says $x'=x+a_j-a_i$, and then $y'^2=y^2$. For fixed $i,p$ and the destination column, at most one $j$ is possible since the $a_j$ are distinct. At most two sites $q$ are possible. Hence this entire part contributes at most $2mtJ$ to $E$.

For the remaining collisions interchange the two profiles if necessary to arrange $d_i>d_j$, at a cost of a factor two. Write $\alpha=d_i/d_j>1$. Then
$$
 \begin{aligned}
 x' &= \alpha x+\beta,\qquad \beta=c_j-\alpha c_i,\\
 y'^2-y^2&=(1-\alpha^2)\left((x-c_i)^2-d_j^2/4\right).          \tag{6}
 \end{aligned}
$$
Indeed, in the first squared distance the horizontal terms are $(x-c_i+d_i/2)^2$ and $(\alpha(x-c_i)+d_j/2)^2$, whose linear terms cancel.

Group all index pairs $(i,j)$ with $d_i>d_j$ by their common line $L:x'=\alpha x+\beta$ in the **column-coordinate plane**. Call these pairs the owners of $L$ and denote their count by $r_L$, with $\sum_Lr_L\le m^2$.

**Two-owner bound.** Fix $L$, the source coordinate $x$ and a value of $y'^2-y^2$. At most two of its owners can satisfy (6).

Indeed, for a fixed $i$ the line fixes $c_j$ and hence $j$, since the midpoints increase strictly. The intervals
$$
       [c_i-d_j/2,c_i+d_j/2]\subset (a_i,a_{i+1})
$$
belonging to different owners of the same line are pairwise disjoint, even for adjacent $i$, by $d_j<d_i$. For an interval $[u,v]$ the bracket in (6) is $(x-u)(x-v)$. On intervals strictly to the left of $x$ this is positive and strictly decreasing in the interval order. On those strictly to the right it is positive and strictly increasing. At most one interval contains $x$, and then the value is nonpositive, including zero at an endpoint. Since $1-\alpha^2\ne0$ is fixed, this proves the bound.

## 3. Summing the unequal-edge collisions without logarithmic loss

Group columns of $T$ by dyadic upper sizes $A=1,2,4,\ldots$, with membership when the number of sites is in $(A/2,A]$. Write $t_A$ for their total population, $J_A$ for their count, and $\mathcal X_A$ for their abscissas. Then $J_A\le2t_A/A$ and the largest nonempty size is less than $2W$.

Consider two sizes $A\le B$, first with the source in $\mathcal X_A$ and destination in $\mathcal X_B$. The same argument applies to the reversed assignment of sizes, keeping $d_i>d_j$. For each incidence of a line $L$ with a column pair $(x,x')$ in the appropriate product grid, the number of possible collisions is at most
$$
                         2A\min(r_L,B).                           \tag{7}
$$
There are two separate caps. For each owner choose the site on the **smaller-size** side in at most $A$ ways. Equation (6) fixes the squared height on the other side, allowing at most two signs, for a bound $2Ar_L$. Alternatively there are at most $AB$ ordered pairs of actual sites, each with at most two owners by §2, giving $2AB$. Both bounds apply if the two columns coincide. At a point incident to several different lines we sum (7) over all of them; owner sets are disjoint between lines, and (3) counts every incidence, not just every occupied point.

Put $P=J_AJ_B$. On this grid let $I_L$ be the number of incident points of $L$. Using (3) on the distinct lines with $r_L\ge s$, their number at most $m^2/s$, gives
$$
 \begin{aligned}
 \sum_L\min(r_L,B)I_L
 &=\sum_{s=1}^B \sum_{L:r_L\ge s} I_L \\
 &\ll P^{2/3}m^{4/3} B^{1/3}+BP+m^2.                            \tag{8}
 \end{aligned}
$$
Here $\sum_{s\le B}s^{-2/3}\le3 B^{1/3}$. The last term uses the **actual** total number of lines over all levels, $\sum_L\min(r_L,B)\le m^2$, rather than summing $m^2/s$.

Multiply by $2A$ and substitute $P\le4t_A t_B/(AB)$. The contribution for these sizes, including either assignment and the possible profile swap, is at most an absolute constant times
$$
          (A/B)^{1/3}(t_A t_B)^{2/3}m^{4/3}+t_A t_B+A m^2.
$$
For the first term use $2(t_A t_B)^{2/3}\le t_A^{4/3}+t_B^{4/3}$ and sum the geometric kernel $2^{-|i-j|/3}$ on $A=2^i,B=2^j$. This costs $O(\sum_A t_A^{4/3})=O(t^{4/3})$ before the factor $m^{4/3}$. The middle terms sum to at most $t^2$. In the last, $\sum_{A\le B} A<2B$ for each $B$, and $\sum_B B<4W$ over nonempty sizes. Consequently
$$
                  E\ll mtJ+t^{4/3}m^{4/3}+t^2+Wm^2.              \tag{9}
$$

Combining (5) and (9), absorb $t^2$ since $m>n^{4/5}$. Taking the largest of the other three terms yields
$$
              t\ll_C \frac{n^2J}{m^2}+\frac{n^3}{m^{5/2}}
                         +n\sqrt{W/m}.
$$
The last term is $O_C(n^3/m^{5/2})$ by (4), proving (2).

## 4. Transferring the column estimate to all distances

If $D>n$ the first part of (1) is immediate. Otherwise use [2428, trimming theorem (1)](https://github.com/blakestone-x/math/blob/d982ec1aad079de1b9a2c81ebbd0de92be38a4bc/Erdos-132-convex-lattice/perpendicular-column-trimming-2428/theorem.md) with the fixed parameters
$$
              c=1,\quad a=4/5,\quad \delta=21/215,\quad
              b=5a-7/2-\delta=173/430.
$$
These are in its stated range and $\delta/42=1/430$. For the original column counts $h_x$ set $\tau=\lfloor n^b\rfloor$. That theorem gives
$$
              D\ge\sum_x\min(h_x,\tau)-O(n^{429/430}).
$$
Let $T$ consist of **all** sites in columns with $h_x>\tau$. Each such integer $h_x$ is strictly greater than $n^b$, so $J\le n^{1-b}$. Using (2) with $C=1$ gives
$$
 \begin{aligned}
 n-\sum_x\min(h_x,\tau)
   &=\sum_x(h_x-\tau)_+\le t\\
   &\ll n^{2+1-b-8/5}+n^3/m^{5/2}
    = n^{429/430}+n^3/m^{5/2}.
 \end{aligned}
$$
The constants are uniform over $m\ge n^{4/5}$; no dyadic sum is left in the first error term. This proves the first part of (1). At most $\binom n2/(n+1)<n/2$ distances are rich in the full set, proving the second part, including the case $D>n$.

Finally if $D\le(1-\rho)n$ and $m\ge n^{4/5}$, the first error in (1) is at most $\rho n/2$ for sufficiently large $n$ depending on $\rho$. Thus $\rho n/2\ll n^3/m^{5/2}$, or $m\ll_\rho n^{4/5}$. Smaller $m$ and bounded $n$ are automatic. This proves the theorem.

**Diagnostics.** Run `python3 -IB verify.py` and compare [replay.txt](replay.txt). The rational and finite checks exercise the geometric and counting steps; they are not an exhaustive reduction of the asymptotic proof.
