# Two rare distances for every planar set of size at least $10^{36}$

**Theorem.** Every set $S$ of $n\ge10^{36}$ distinct points in the Euclidean plane determines at least two distinct positive distances each attained on at most $n$ unordered pairs.

This is an evaluated sufficient cutoff for [Erdős–Pach #132](https://www.erdosproblems.com/132), not the assertion at every finite order. It strengthens the cutoff $2^{96}25600^6$ in [1990](../effective-convex-frames-two-rare-cutoff-1990/theorem.md), using the preliminary circle conclusion (4) of that proof **before** its final numerical transfer. The new calculation keeps the different target-shell populations in the [two-ring angular grid of 1596, §§1–2](https://github.com/blakestone-x/math/blob/d235ba14999d8d237ab00e4b58a2056317dc7e02/Erdos-132-convex-lattice/effective-normalized-frames-and-ring-energy-1596/theorem.md), and changes the one- versus two-shell split. All terminating decimals denote exact rationals.

## 1. Target choice and energy

Suppose at most one distance is rare, where rare means realized on at least one and at most $n$ unordered pairs. Then the number $D$ of distinct positive distances is at most $n/2$ by counting pairs, and [1990 §§1–2, (4)](../effective-convex-frames-two-rare-cutoff-1990/theorem.md) yields a positive-radius circle with more than $n/25600$ sites. Those two sections require only $n\ge10^{36}$.

Translate the center to zero and let $m=m_1\ge m_2\ge\cdots$ be the positive-radius shell populations, sorted in nonincreasing order. The [1596 circle estimate, §2](https://github.com/blakestone-x/math/blob/d235ba14999d8d237ab00e4b58a2056317dc7e02/Erdos-132-convex-lattice/effective-normalized-frames-and-ring-energy-1596/theorem.md) applies to the whole set with $K=1,\ Q=15$, because $2^{96}15^6<10^{36}$. Consequently
$$
                         n/25600<m<n/15.                            \tag{1}
$$
There is a second shell, of size $r=m_2$. Use just shell 1 as target if $r\le0.65m$ and both shells 1 and 2 otherwise. Write $J$ for these indices and $M=\sum_{i\in J}m_i$. Every target shell has $m_i\ge0.65m>n/40000$.

For pins use all $n'\ge n-1$ nonzero sites of $S$. Count ordered equal-distance comparisons
$$
                    |X-p|=|Y-q|,\qquad
        X,Y\text{ targets},\quad p,q\text{ pins}.
$$
Include coincidences, with distance zero allowed. By Cauchy–Schwarz the count is at least
$$
              \frac{M^2(n')^2}{D+1}\ \ge\ 1.99\, nM^2.             \tag{2}
$$
Call a comparison matched if the multisets $\{|X|,|p|\}$ and $\{|Y|,|q|\}$ are equal.

When $X,Y$ lie on the same shell, matching requires equal pin radii. For each given $X,p,q$ there are at most two choices of $Y$ on this shell, by circle intersection since $q\ne0$. Thus such matches cost at most $2M\sum_i m_i^2$, summing over all occupied shells in the last factor.

* With one target shell the resulting matched count divided by $nM^2$ is at most
$$
             \frac{2(m^2+r(n-m))}{nm}
                    \le 2(0.65+0.35/15)<1.347 .                   \tag{3}
$$
* With two target shells, matches with different target radii require the pin radii in reversed order. In each order there are $mr$ choices of pins and at most $2r$ choices of targets, by fixing the smaller-shell target first. The total matched count divided by $nM^2$ is at most
$$
       \frac{2Mmn+4mr^2}{nM^2}
                 \le \frac{2}{1.65}+\frac1{15}<1.279 ,             \tag{4}
$$
using $M\ge1.65m$ and $4r^2\le M^2$.

## 2. An unequal-target angular grid

Fix an ordered pair of target shells $i,j\in J$, possibly equal, with positive radii $a,b$. We show that the number of unmatched comparisons using these targets is at most
$$
                        0.17\,nm^2+0.425\,n m_i m_j.              \tag{5}
$$
We recall the geometric details to make all coefficients explicit.

Writing $X=aU$, $Y=bV$ with $|U|=|V|=1$, the constraint is the hyperplane equation
$$
          2a p\cdot U-2b q\cdot V
                    =a^2-b^2+|p|^2-|q|^2.                         \tag{6}
$$
The hyperplane fixes $(p,q)$ up to common nonzero scale. If another pair is $(\lambda p,\lambda q)$, comparison of constants requires
$$
        (\lambda-1)\big(\lambda (|p|^2-|q|^2)-(a^2-b^2)\big)=0 .
$$
The two parenthesized differences cannot both vanish for an unmatched pair. Thus the hyperplane arises from at most two ordered pin pairs.

In an unmatched hyperplane any affine plane of dimension two contains at most four points of the product of unit circles. If neither projection has rank two, both have rank one by injectivity of the pair of projections, and each line meets its unit circle at most twice. Otherwise, interchanging coordinates if needed, write the plane as $V=TU+c$. On the first circle the equation $|TU+c|^2=1$ has at most four solutions unless it holds identically, by the degree-two trigonometric polynomial bound. In the identity case $T^{\mathsf T}T=\lambda I$ and $T^{\mathsf T}c=0$ by the second and first harmonics. The zero matrix is impossible by (6) and $p\ne0$. Thus $T$ is invertible, $c=0$ and $T$ is orthogonal. Equation (6) then forces $a|p|=b|q|$ and $a^2+|p|^2=b^2+|q|^2$, a match, again impossible.

Take
$$
                        t=\lceil16 n^{2/3}\rceil .
$$
Divide each circular order into $t$ contiguous blocks of sizes differing by at most one. We have $t\le16.01 n^{2/3}$ and $t/m_i,t/m_j<0.001$ by $m_i,m_j>n/40000$ and $n^{1/3}\ge10^{12}$. Thus each block size on shell $i$ is at most $1.001 m_i/t$, and similarly on shell $j$.

For each unmatched pin pair, split each circular order into two arcs at the turning directions of the corresponding projected cosine in (6), assigning endpoints once. On each arc the projection is strictly monotone. The total number of block pieces across the two arcs on each side is at most $t+2$, by cutting at the two extra directions. For each pair of arcs, reverse one order as needed; the solutions are monotone and visit at most the sum of the two numbers of pieces in cells. Summing over the four arc pairs gives at most $4t+8$ visited cells, even when a block is split between arcs.

For a cell $\ell$ let $V_\ell$ be its number of possible ordered target pairs and $N_\ell$ the number of ordered unmatched pin pairs with a solution there. In that cell a pin pair having $s$ solutions admits at least $(s-4)_+^4$ ordered affinely independent quadruples of solutions: three different points cannot be collinear since they lie on one sphere, and their plane contains at most four solutions in all. A quadruple determines the hyperplane in $\mathbb R^4$, so is counted at most twice. By Hölder the number of comparisons in this cell is at most
$$
                       4N_\ell+2^{1/4} V_\ell N_\ell^{3/4}.
$$
Now
$$
       \sum_\ell N_\ell\le(4t+8)n^2\le4.001\,t n^2,\qquad
       V_\ell\le 1.001^2 m_i m_j/t^2 .
$$
There are $t^2$ cells. Hölder gives $\sum_\ell N_\ell^{3/4}\le t^{1/2}(\sum N_\ell)^{3/4}$. Consequently the total for $i,j$ is at most
$$
 \begin{aligned}
      &16.01\,t n^2
           +3.4\,m_i m_j n^{3/2} t^{-3/4} \\
      &\hspace{4mm}\le 0.17\,nm^2+0.425\,n m_i m_j .
 \end{aligned}
$$
Here $2^{1/4}(1.001)^2(4.001)^{3/4}<3.4$ and the first term divided by $nm^2$ is bounded by $(16.01)^2(25600)^2/n^{1/3}<0.17$. The second uses $t^{3/4}\ge8\sqrt n$. This proves (5).

## 3. Summing over the ordered target pairs

With one target shell, (3) and (5) bound the total divided by $nM^2$ by
$$
                        1.347+0.17+0.425<1.99 .
$$
With two target shells, sum (5) over four ordered pairs. The first term is charged four times, while the second sums using $\sum_{i,j\in J}m_i m_j=M^2$. Hence (4) and (5) give a bound
$$
                  1.279+\frac{4(0.17)}{1.65^2}+0.425<1.99 .
$$
Either case contradicts (2). This completes the proof.

Run **python3 -IB verify.py** and compare **replay.txt** for the rational margins and finite angular-grid diagnostics. These are not a substitute for the geometric argument. No optimality, formal verification, or external peer review is asserted.
