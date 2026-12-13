# A heavy direction forces perpendicular concentration when distances are scarce

For $n$ distinct points $S$ in the Euclidean plane let $D$ denote the number of distinct positive distances, not the diameter. Let $K$ count positive distances occurring on at least one and at most $n$ unordered pairs of the full set. A direction is unoriented; opposite orientations count as one.

Fix $0<c\le1$ and
$$
       7/10<a\le13/16,\qquad
       0<\delta\le 5a-7/2,\qquad b=5a-7/2-\delta .
$$
Suppose one line contains at least $c n^a$ points. Make this direction horizontal. For each occupied vertical line of abscissa $x$ let $h_x$ count its points and put
$$
               \tau=\lfloor n^b\rfloor,\quad
               T_*=\sum_x\min(h_x,\tau).
$$
Here $b=0$ is allowed, with $\tau=1$.

**Theorem (trimming).** Uniformly over the direction and the configuration,
$$
 \begin{aligned}
                    D&\ge T_*-O_{c,\delta}(n^{1-\delta/42}),\\
                    K&\ge T_*-n/2-O_{c,\delta}(n^{1-\delta/42}).
 \end{aligned}                                                    \tag{1}
$$
In particular
$$
      \sum_x(h_x-\tau)_+\ge n/2-K-O_{c,\delta}(n^{1-\delta/42}). \tag{2}
$$
Along any sequence with $K=o(n)$ the full-set pair budget gives $D\le n/2+o(n)$. For **each** direction supporting such a line, at least $(1/2-o(1))n$ sites must lie on perpendicular columns of size strictly greater than $\tau$, even after subtracting $\tau$ sites per such column.

Two consequences are proved in §4.

* If at least $\rho n$ points lie on at most $n^{1/4-\sigma}$ parallel lines, where $\rho>0$ and $0<\sigma\le1/16$ are fixed, then $D\ge\rho n-O_{\rho,\sigma}(n^{1-\sigma/7})$ and $K\ge(\rho-1/2)n-O_{\rho,\sigma}(n^{1-\sigma/7})$. This forces linearly many rare lengths when $\rho>1/2$, allowing arbitrary outside sites.
* If **three distinct directions** each support a line with at least $c n^{4/5+u}$ sites, $0<u\le1/80$ fixed, then $D\ge2n/3-O_{c,u}(n^{1-2u/21})$ and $K\ge n/6-O_{c,u}(n^{1-2u/21})$. Thus $K=o(n)$ eventually allows at most two such directions.

[2416](https://github.com/blakestone-x/math/blob/f629e06fb2709f178e971a53e4b5d58e2498d61d/Erdos-132-convex-lattice/heavy-line-almost-n-distances-2416/theorem.md) used a general perpendicular-column bound to force nearly $n$ distances from one line above the $13/16$ exponent. Here the column sizes are retained as data. We apply the same energy estimate to a capped set of targets and keep the original heavy row for the first incidence comparison, even if none of its points remains among the targets. This gives a conditional statement below that exponent, not an unconditional improvement of it or a solution of [Erdős–Pach #132](https://www.erdosproblems.com/132).

## 1. Unequal-height coincidences after trimming

If $D>n$, (1) follows at once from $T_*\le n$ and $D-K\le\binom n2/(n+1)<n/2$. Hence assume $D\le n$. Let $m$ be the largest horizontal row size in **the original set**, so $m\ge c n^a$. Translate that row to height zero and call its horizontal coordinate set $X$.

Retain an arbitrary set $P\subseteq S$ with exactly $\min(h_x,\tau)$ sites in each column. Thus $|P|=T_*$. For any $A\subseteq\mathbb R$ of size at most $2m$ and any $B\subseteq\mathbb R^2$ of size at most $2n$ with at most $2\tau$ points per vertical line, let $Q_2(A,B)$ count ordered quadruples $(r,s,p,q)\in A^2\times B^2$ satisfying
$$
       (r-p_x)^2+p_y^2=(s-q_x)^2+q_y^2,\qquad p_y^2\ne q_y^2 .
$$
Then
$$
                        Q_2(A,B)\ll_{c,\delta}m^2n^{1-\delta/6}.  \tag{3}
$$

For clarity, this uses the **pre-substitution** bound in [2416 §1](https://github.com/blakestone-x/math/blob/f629e06fb2709f178e971a53e4b5d58e2498d61d/Erdos-132-convex-lattice/heavy-line-almost-n-distances-2416/theorem.md#1-an-unequal-height-estimate-uniform-over-pairs-of-shifted-copies), not its final bound under a larger exponent hypothesis. The grid $A^2$ is tested against the irreducible hyperbolas $(x-p_x)^2-(y-q_x)^2=q_y^2-p_y^2\ne0$, a three-dimensional family. Each curve fixes both horizontal coordinates and the difference of squared heights, so has multiplicity at most $4\tau$. Apply [Sharir–Zahl, Theorem 1.3](https://arxiv.org/pdf/1604.07877#page=5) to distinct curves in dyadic multiplicity classes. In the class $[j,2j)$ there are $O(n^2/j)$ different curves, with no shared irreducible component. Multiplying by $2j$, summing the positive powers of $j$ geometrically, and using $O(n^2)$ total multiplicity for the linear curve term gives
$$
 Q_2(A,B)\ll_\eta
 \tau^{2/11}m^{12/11}n^{18/11+2\eta}
 +\tau^{1/3}m^{4/3}n^{4/3}+\tau m^2+n^2 .
$$
With $\eta=\delta/132$ we have $0<\eta<2/11$. After division by $m^2n$ the four powers of $n$ are at most
$$
 \frac{2b-10a+7}{11}+2\eta=-\delta/6,\quad
 \frac{b-2a+1}{3}\le-1/48-\delta/3,\quad
 b-1\le-7/16-\delta,\quad 1-2a<-2/5 .
$$
All are at most $-\delta/6$ since $\delta\le9/16$. This proves (3). No distance restriction is used on a union of shifted copies.

## 2. The untrimmed anchor row and the trimmed targets

Set $L=\lceil n^{\delta/42}\rceil$. Among **rows of $P$**, call those with at least $m/L$ points heavy. Write $B$ for the union of all remaining rows of $P$ and $r=|B|$. Compare $X$ to $B$. These are subsets of the original configuration at their true relative positions. Thus their $mr$ ordered pairs determine at most $D+1\le n+1$ squared distances, including zero even if anchor and target overlap. At a fixed absolute height there are fewer than $2m/L$ sites of $B$; for chosen $p,q$ and first anchor there are at most two second anchors giving a match. Cauchy–Schwarz, splitting by equality of absolute target heights and using (3) for the other pairs, gives
$$
          \frac{m^2r^2}{n+1}\le 4m^2r/L+O_{c,\delta}(m^2n^{1-\delta/6}).
$$
Consequently $r=O_{c,\delta}(n/L+n^{1-\delta/12})=O_{c,\delta}(n/L)$. If no heavy row of $P$ survives, the first part of (1) already follows since $T_*=r$. Otherwise all remaining anchors below are chosen **inside $P$**, not from $X$ unless their points really survived.

## 3. Recovering the number of retained sites

We detail the level argument of [2416 §§3–4](https://github.com/blakestone-x/math/blob/f629e06fb2709f178e971a53e4b5d58e2498d61d/Erdos-132-convex-lattice/heavy-line-almost-n-distances-2416/theorem.md) to keep the two row sizes separate. Let $k$ be the number of heavy rows of $P$, and $m'\le m$ the largest row size in $P$. Use the levels
$$
             u_j=(m/L)(1+1/L)^j,\quad j\ge0,\quad u_j\le m'.
$$
For each level let $a_j$ be the lowest height of a row of $P$ of size at least $u_j$. Its nonnegative gaps to all such rows, including itself, are distinct. Assign each gap to the highest level producing it, and keep the $k$ gaps of largest assigned level, breaking ties arbitrarily. For the $i$-th largest heavy population $b_i$, the largest level not exceeding $b_i$ produces at least $i$ gaps. Thus the $i$-th largest retained value is at least $b_i/(1+1/L)$, including at the final level below $m'$. The retained values sum to at least $(T_*-r)/(1+1/L)$.

For a chosen gap $g$ assigned to $j$, let $U,V$ be the horizontal coordinate sets in its two rows of $P$ at $a_j,a_j+g$. Write $M_g(d)$ for the number of ordered pairs $(x,y)\in U\times V$ with $(x-y)^2+g^2=d$, allowing zero. Put $s_j=\lfloor u_j/L\rfloor$, so $u_j/(2L)\le s_j\le\min(|U|,|V|)$ and $s_j\ge1$ eventually, since $m/L^2\to\infty$ by $a-\delta/21>0$.

Order $U$ and $-V$ increasingly. In their sum matrix use $s_j$ paths: for $i=1,\ldots,s_j$, travel along row $i$ from the first column to column $|V|-i+1$, then down that column to the last row. The paths are disjoint and strictly increasing along each path, so they witness at least $s_j(|U|+|V|-s_j)$ signed differences counted with each value capped at $s_j$. At most two signs yield the same squared distance at gap $g$. Hence, with $z_g(d)=M_g(d)/(2s_j)$,
$$
        \sum_d\min(z_g(d),1)\ge (|U|+|V|-s_j)/2
                             \ge (1-1/(2L))u_j .
$$
Summing gives at least $T_*-O_{c,\delta}(n/L)$.

Different gaps need not give different lengths. For a fixed ordered pair of levels $j,j'$, the sum of $M_g(d)M_{g'}(d)$ over $d$ and retained $g<g'$ assigned respectively to those levels is bounded by (3). Take $A$ to be the union of the two anchor-row coordinate sets in $P$ and $B$ to be the union of the copies of **$P$** translated vertically by $-a_j,-a_{j'}$. In particular its column cap is $2\tau$, regardless of the original column sizes. A matched pair of ordered pairs maps to $(x,x',(y,g),(y',g'))$ in (3), injectively because the fixed levels and the two distinct nonnegative gaps recover the two ordered row pairs. Each invocation uses at most two translated copies.

For $x,y\ge0$, $\min(x,1)+\min(y,1)-\min(x+y,1)\le xy$. Iterating this inequality, and using that all counted distances come from $S$, gives
$$
 \begin{aligned}
 D+1&\ge \sum_{d,g}\min(z_g(d),1)-\sum_{d,g<g'} z_g(d)z_{g'}(d)\\
 &\ge T_*-O_{c,\delta}\left(n/L+
            m^2n^{1-\delta/6}(\sum_j1/s_j)^2\right).
 \end{aligned}
$$
Since $\sum_j1/s_j\le (2L^2/m)\sum_{j\ge0}(1+1/L)^{-j}\le4L^3/m$, the total loss is $O_{c,\delta}(n/L+L^6n^{1-\delta/6})=O_{c,\delta}(n^{1-\delta/42})$. This proves the bound on $D$. At most $\binom n2/(n+1)<n/2$ positive distances are rich, proving the bound on $K$ and then (2) by $n-T_*=\sum_x(h_x-\tau)_+$.

## 4. Parallel covers and multiple directions

**Parallel covers.** If at least $\rho n$ sites, $0<\rho\le1$, lie on at most $n^{1/4-\sigma}$ parallel lines, turn them horizontal. Some one of these lines has at least $\rho n^{3/4+\sigma}$ sites. In (1) take $c=\rho$, $a=3/4+\sigma$, $\delta=6\sigma$, giving $b=1/4-\sigma\ge0$. Each perpendicular column meets those covering lines in at most $\lfloor n^b\rfloor$ sites. Therefore $T_*\ge\rho n$, even if the original columns also carry arbitrarily many outside points. We conclude
$$
           D\ge\rho n-O_{\rho,\sigma}(n^{1-\sigma/7}),\qquad
           K\ge(\rho-1/2)n-O_{\rho,\sigma}(n^{1-\sigma/7}).
$$
In particular $K=o(n)$ contradicts such a cover with fixed $\rho>1/2$ by the linear excess $(\rho-1/2)n$ over the sublinear error.

**Three directions.** For $a=4/5+u$ and $\delta=4u$ the cap exponent is $b=1/2+u$. In each of three distinct directions satisfying the hypothesis, let $H_i$ be the set of sites on perpendicular columns larger than $\tau$. The first bound of (1) gives
$$
              |H_i|\ge n-T_*^{(i)}
                  \ge n-D-O_{c,u}(n^{1-2u/21}).
$$
There are fewer than $n^{1-b}$ tall columns per direction since each contains at least $\lfloor n^b\rfloor+1>n^b$ sites. Two different families of columns have distinct directions, so meet in fewer than $n^{2-2b}=n^{1-2u}$ points. Consequently
$$
   3(n-D)-O_{c,u}(n^{1-2u/21})\le\sum_i|H_i|
                         \le n+\sum_{i<j}|H_i\cap H_j|
                         \le n+3n^{1-2u}.
$$
This gives the claimed $D\ge2n/3-O_{c,u}(n^{1-2u/21})$ and $K\ge n/6-O_{c,u}(n^{1-2u/21})$. Equivalently, if $K=o(n)$, these three sets would need total size at least $(3/2-o(1))n$ while their pairwise intersections are $o(n)$.

## 5. Separating the hypotheses

For integers $t\to\infty$ take the integer rectangle with $t^2$ rows of $t^7$ points each. Then $n=t^9$, the number of rows is $n^{1/4-1/36}$, and $D\le n-1$ from the possible pairs of absolute coordinate differences. No line has more than $t^7=n^{7/9}$ points, below the hypothesis of 2416. Nor can a positive fraction meet the dispersed fixed-width annulus condition of [2412](https://github.com/blakestone-x/math/blob/841cb2c6d0a00efb4479892dd974e4d87ca1e25a/Erdos-132-convex-lattice/dispersed-annular-fraction-global-rarity-2412/theorem.md). Indeed, one row would have to supply $\Omega(t^7)$ sites in the annulus. An annulus of fixed width $W$ and outer radius $R$ meets a line in at most two intervals each of length $O_W(1+\sqrt R)$, by the disk chord formula. Thus $\sqrt R=\Omega(t^7)$, and the whole rectangle could be covered by boundedly many disks of radius $\sqrt R$, contradicting the required $o(n)$ occupancy for the selected sites in every such disk.

**Diagnostics.** Run `python3 -IB verify.py` and compare [replay.txt](replay.txt). The finite checks illustrate the proof, not an exhaustive reduction of the asymptotic theorem.
