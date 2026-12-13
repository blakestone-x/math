# A heavy line forces five eighths of $n$ globally rare lengths

Let $S$ be a set of $n$ distinct planar points. Write $D$ for the number of distinct **positive distances**, $\mu(d)$ for the number of **unordered pairs in the full set** at distance $d$, and
$$
            K=\#\{d:1\le\mu(d)\le n\}.
$$
Call the lengths counted by $K$ rare and every other realized length rich.

Fix $0<\epsilon\le1/16$. Suppose a single real line contains at least $n^{13/16+\epsilon}$ sites. Then:

1. **Distinct lengths, with no distance budget:**
$$
                  K\ge\frac58 n-O_\epsilon(n^{1-2\epsilon/7}).
$$
2. **Pairs, assuming $D\le Cn$ for fixed $C\ge1$:** at least
$$
                \frac18 n^2-O_{\epsilon,C}(n^{2-\epsilon/3})
$$
unordered pairs have globally rare length.
3. **Pins, under the same budget:** eventually at least $n/8$ sites each see at least $n/32$ **distinct** globally rare lengths.

The last two statements fail without the budget in the sense of §5. The first improves the rare-length coefficient in [2416](https://github.com/blakestone-x/math/blob/f629e06fb2709f178e971a53e4b5d58e2498d61d/Erdos-132-convex-lattice/heavy-line-almost-n-distances-2416/theorem.md), whose distinct-distance bound and unequal-height estimate we use. No optimality, priority, or unrestricted [Erdős–Pach #132](https://www.erdosproblems.com/132) conclusion is asserted.

## 1. One dominant vertical gap per distance

Work first under $D\le Cn$. Make the given line horizontal, let $m$ be the largest size of a horizontal row, and let $\nu$ be the largest vertical column size. A row of size $m$ is a real row in $S$. The unequal-height estimate [2416 §1, (2)](https://github.com/blakestone-x/math/blob/f629e06fb2709f178e971a53e4b5d58e2498d61d/Erdos-132-convex-lattice/heavy-line-almost-n-distances-2416/theorem.md#1-an-unequal-height-estimate-uniform-over-pairs-of-shifted-copies) says that if $|A|\le2m$ for $A\subset\mathbb R$, $|T|\le2n$ for $T\subset\mathbb R^2$ and no vertical line has more than $2\nu$ sites of $T$, then
$$
 \#\{(a,b,p,q)\in A^2\times T^2:
  (a-p_x)^2+p_y^2=(b-q_x)^2+q_y^2,\quad p_y^2\ne q_y^2\}
 \ll_{\epsilon,C} m^2 n^{1-2\epsilon}.                            \tag{1}
$$
The cited proof works unchanged for a fixed linear budget: in its original-row and original-column comparison replace $n+1$ by $Cn+1$, still at most $m^{5/4}$ eventually. This changes only the column-bound constant. The incidence step has no distance hypothesis on $T$.

Put $L=\lceil n^{2\epsilon/3}\rceil$. A row is heavy if it contains at least $m/L$ points. There are $k\le nL/m$ heavy rows. If $r$ sites are on other rows, repeating [2416 §2](https://github.com/blakestone-x/math/blob/f629e06fb2709f178e971a53e4b5d58e2498d61d/Erdos-132-convex-lattice/heavy-line-almost-n-distances-2416/theorem.md#2-most-points-belong-to-sizable-parallel-rows) gives
$$
  \frac{m^2r^2}{Cn+1}\le4m^2r/L+O_{\epsilon,C}(m^2n^{1-2\epsilon}),
  \qquad r\ll_{\epsilon,C} n/L+n^{1-\epsilon}\ll n^{1-2\epsilon/3}.
$$
Indeed compare the heaviest row, translated to height zero, with those $r$ points. Equal absolute target heights allow fewer than $2m/L$ choices for the second target after the first, then at most two choices for the second anchor after the first. Unequal absolute heights use (1); the lower bound is Cauchy–Schwarz on the $mr$ pairs.

For every positive length $d$ let $M_g(d)$ count pairs of heavy-row sites at length $d$ whose **absolute vertical gap** is $g\ge0$. Put
$$
 H_d=\sum_g M_g(d),\qquad P_d=\max_g M_g(d),\qquad B_d=H_d-P_d,\qquad
 F_d=\mu(d)-H_d .
$$
Choose one maximizing gap for each $d$; use zero if $H_d=0$. Its heavy-row pairs are called primary. The $F_d$ count pairs touching a light row. We have
$$
                 \sum_d F_d\le rn\ll_{\epsilon,C}n^{2-2\epsilon/3}.
\tag{2}
$$

Define $E_d=\sum_{g\ne h} M_g(d)M_h(d)$ with the two gaps **ordered**. Then
$$
       \sum_d E_d\ll_{\epsilon,C} k^2m^2 n^{1-2\epsilon}
                           \ll_{\epsilon,C} n^{3-2\epsilon/3}.      \tag{3}
$$
To prove this, orient every pair from its lower endpoint to its upper; for a tie use increasing horizontal coordinate. Fix the ordered pair of starting rows at heights $a,b$, possibly equal. Use for $A$ the union of their horizontal coordinate sets and for $T$ the union of the two copies of $S$ shifted vertically by $-a,-b$. These meet (1), since only two copies enter. A coincidence at gaps $g\ne h$ between pairs with coordinates
$$
       (x,a),(y,a+g)\qquad\text{and}\qquad (x',b),(y',b+h)
$$
gives $(x,x',(y,g),(y',h))$ in (1). The gaps are nonnegative and unequal, so their squares differ. For the fixed ordered starting rows this map is injective, even if a projected coordinate or translated target occurs in both copies. Sum over at most $k^2$ choices of starting rows. The estimate includes comparisons involving gap zero.

Since $E_d=H_d^2-\sum_g M_g(d)^2\ge H_d B_d\ge B_d^2$, we have two useful bounds:
$$
 \begin{aligned}
  \sum_d B_d&\le\sqrt{D\sum_d E_d}\ll_{\epsilon,C} n^{2-\epsilon/3},\\
  \sum_{d\ {\rm rich}}B_d
            &\le\sum_d F_d+\frac2n\sum_d E_d
                    \ll_{\epsilon,C} n^{2-2\epsilon/3}.
 \end{aligned}                                                     \tag{4}
$$
For the second, either $H_d\ge n/2$ and $B_d\le2E_d/n$, or $\mu(d)>n$ and $H_d<n/2$, giving $B_d\le H_d<F_d$. Thus the estimate on rich lengths includes contamination from arbitrarily small gap groups, even if many such groups occur at one length.

## 2. An elementary supply of low-capacity pairs

This step uses the **full set**, with no line-density assumption. For $0<\kappa<1$ call an unordered pair safe if the total number of pairs with **both** its length and its absolute vertical gap is at most $(1-\kappa)n$. Safety does not yet mean global rarity.

Order all rows by increasing height and write $b_i$ for their sizes. Set $R_0=0$ and $R_i=b_1+\cdots+b_i$. In increasing lexicographic order of (height, horizontal coordinate), row $i$ occupies exactly the integer ranks in $(R_{i-1},R_i]$.

Take a pair from rows $i<j$ and let $g>0$ be its vertical gap. Every pair of the same gap has either lower endpoint in row $i$ or below, or upper endpoint strictly above row $j$. Indeed a lower endpoint higher than row $i$ forces a strictly higher upper endpoint by the fixed gap. At its fixed length each lower endpoint allows at most two upper targets, and each upper endpoint at most two lower targets. Thus the full length-gap count is at most
$$
                         2(R_i+n-R_j).
$$
Equivalently, the directed row edges at gap $g$ are disjoint upward paths, with the edge between rows of sizes $b,b'$ contributing at most $2\min(b,b')$; splitting those edges by the indicated starting-row cut gives the displayed bound. In particular the pair is safe if
$$
                         R_j-R_i\ge (1+\kappa)n/2 .              \tag{5}
$$
Equality is included. For each row $i$ all sites with rank strictly greater than $R_i+(1+\kappa)n/2$ work as upper endpoints, a subset of the allowable rows. Their count is at least $f(R_i)$ for $f(x)=((1-\kappa)n/2-x)_+$. As $f$ is decreasing and 1-Lipschitz,
$$
 \sum_i b_i f(R_i)
 \ \ge\ \int_0^n f(x)\,dx-\frac12\sum_i b_i^2
 \ =\ \frac{(1-\kappa)^2n^2}{8}-\frac12\sum_i b_i^2.            \tag{6}
$$
Indeed on $[R_{i-1},R_i]$ the integrand excess over the right endpoint is at most $R_i-x$. Every pair counted here is nonhorizontal and counted once.

For a horizontal pair of length $d>0$ and ranks $u<v$, orient it toward increasing horizontal coordinate. All such pairs are occurrences of one translation $(d,0)$, an order-preserving partial injection on the lexicographic list. At most $u$ occurrences can start at ranks $\le u$; those starting later have end rank $>v$, so there are at most $n-v$ of them. Consequently the pair is safe whenever $v-u\ge\kappa n$. At most $\kappa n^2$ pairs have a positive integer jump $<\kappa n$. Hence the safe horizontal pairs number at least
$$
                   \sum_i\binom{b_i}2-\kappa n^2
                   =\frac12\sum_i b_i^2-\frac n2-\kappa n^2 .
$$
This compensates for the row-size loss in (6). We have at least
$$
           \frac{(1-\kappa)^2 n^2}{8}-\frac n2-\kappa n^2         \tag{7}
$$
safe unordered pairs in all.

## 3. Cleaning the full multiplicities

Return to the heavy-line setting with $D\le Cn$ and put $\kappa=n^{-\epsilon/3}$. By (2) and (4), deleting all pairs not primary removes at most $O_{\epsilon,C}(n^{2-\epsilon/3})$ pairs from (7). If a rich length $d$ has even one surviving safe primary pair, then $P_d\le(1-\kappa)n$, since the **full** length-gap count has that upper bound. Thus
$$
                    F_d+B_d=\mu(d)-P_d>\kappa n .
$$
At this length we lose at most $P_d\le n$ primary pairs when deleting rich lengths. The total additional loss is bounded by
$$
     \kappa^{-1}\sum_{d\ {\rm rich}}(F_d+B_d)
                        \ll_{\epsilon,C}n^{2-\epsilon/3}
$$
using the stronger estimate of (4). At least $n^2/8-O_{\epsilon,C}(n^{2-\epsilon/3})$ safe primary pairs of **globally rare length** remain. This proves statement 2.

A given pin and a fixed primary length determine the absolute vertical gap and then the absolute horizontal difference. There are at most four sign choices, fewer if either difference vanishes. Thus each pin has at most four remaining partners per length. If fewer than $n/8$ pins saw at least $n/32$ distinct globally rare lengths, every other pin would have remaining degree $<n/8$. The degree sum would be at most
$$
                   (n/8)n+(7n/8)(n/8)=15n^2/64.
$$
But twice the remaining pair count is at least $n^2/4-o(n^2)$, a contradiction for large $n$. This proves statement 3.

## 4. The unconditional length count under the line hypothesis

If $D>9n/8$, the pair budget gives $D-K\le\binom n2/(n+1)<n/2$, so $K>5n/8$. Otherwise apply statement 2 with $C=9/8$. At most $3n^2/8+O_\epsilon(n^{2-\epsilon/3})$ pairs have rich length; each rich length costs at least $n+1$ such pairs. Hence
$$
                  D-K\le 3n/8+O_\epsilon(n^{1-\epsilon/3}).
$$
The distinct-distance bound $D\ge n-O_\epsilon(n^{1-2\epsilon/7})$ from [2416, Theorem (1)](https://github.com/blakestone-x/math/blob/f629e06fb2709f178e971a53e4b5d58e2498d61d/Erdos-132-convex-lattice/heavy-line-almost-n-distances-2416/theorem.md) now gives statement 1.

## 5. Why the other two conclusions need a restriction

Take a square integer grid of $N=t^2$ sites and adjoin $\lceil 2N^{13/16+\epsilon}\rceil$ distinct points on a line outside the grid. Since $13/16+\epsilon<1$, the total is $n=N+o(N)$ and the added line meets the required size eventually. The grid determines $O(N/\sqrt{\log N})=o(n)$ positive distances by the square-grid construction in [Erdős, 1946, Theorem 1](https://www.renyi.hu/~p_erdos/1946-03.pdf#page=1). The grid-internal pairs whose length remains globally rare therefore number at most $n\cdot o(n)=o(n^2)$. All pairs having an added endpoint together number $o(n^2)$. This rules out both a positive fraction of globally rare pairs and a positive fraction of pins seeing a positive fraction of $n$ distinct globally rare lengths. It does not contradict statement 1.

**Diagnostics.** Run `python3 -IB verify.py` and compare [replay.txt](replay.txt). The finite tests illustrate counting and boundary cases; the asymptotic input is (1), not the diagnostics.
