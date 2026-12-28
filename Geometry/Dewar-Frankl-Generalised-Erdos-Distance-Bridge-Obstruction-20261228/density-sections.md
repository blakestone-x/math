# Conditional densities and the reciprocal third power

**Proposed direct proof for independent review · 27 December 2026**

## 1. Statement and main estimate

In the Gaussian square of [growing blocks](growing-blocks.md), abbreviated GB, let $Q\le m^{1-\epsilon}$. Partition its prime divisors into blocks and choose an arbitrary nonempty set of permitted residues modulo the product of the full powers in each block. Take any subset $P$ of $n\ge2$ sites, of relative density at least $\delta>0$ among all permitted sites of $[0,m)^2$. Here $0<\epsilon,\delta<1$ are fixed.

We propose that there exists an absolute $c_*>0$ such that for any fixed $K\ge2$, the condition
$$
               \sum_{\substack{p\in B,\ p>K\\p\equiv1\pmod4}}p^{-1/3}
                                  \le c_*                                   \tag{1}
$$
in each block suffices for
$$
                  \sum_{x\in P}D_x(P)\gg_{K,\epsilon,\delta}
                                 n^2/\sqrt{\log(2n)} .                       \tag{2}
$$
In particular it suffices to have at most $C R^\gamma$ split primes up to $R$ in each block for every $R\ge2$, for fixed $\gamma<1/3$. This follows by summing dyadic intervals above a large enough $K$. Exponents, the number of nonsplit primes and the number of blocks are arbitrary. We use the same inputs as GB, with no assumptions on the conditional laws of the permitted classes. The unrestricted pinned problem remains open in this work.

The local idea is to use three **densities** through successive integrations. At each split ideal, sort each conditional density by decreasing value. The negative logarithm of the rank of a point measures the volume available at its density level. Put these logarithms in bins of width $\log p$ with a common random offset. For matching bin indices there is a sharp three-function inequality. Near equality forces concentration near the allowed Haar volumes of compact open subgroups. This pays for crossings of a bin boundary when the three logarithms, after translation by their valuations, are close. For larger gaps we use the three separate pair projections. The proof also allows both input orders on the same list of rotations.

Use the convention that Haar volume of the integral ring is one in every local field. In one block the variables are $x,y,z$ of respective types $A,B,C$ with
$$
                              z=(1-u)x+uy .
$$
For local probability estimates use the unit replacements of [arbitrary powers](two-powers.md) §3, abbreviated TP. Thus $a_j,b_j$ are actual valuations of $u,1-u$ weighted by the log norm of the prime ideal in coordinate $j$. Both coefficients are nonzero. The integral weight is
$$
                    \exp\left(-\tfrac13\sum_j(a_j+b_j)\right).               \tag{3}
$$
It equals $t^{1/3}$ in GB on the initial rotation list, and is invariant under exchanging the two coefficients. We keep the form (3) even after just one ideal above a split prime has been removed.

We allow each type $I$ to have finitely many histories $h_I$. We now give each history an arbitrary nonnegative integrable density $f_{I,h_I}$ on the remaining product of local fields, supported on the integral rings. Choose Borel versions throughout. This leaves the edge integrals unchanged because each of the three point variables is a surjective linear form on the local fields and pulls back Haar-null sets to null sets. Its total mass summed over histories is $M_I$. All sums below allow zero terms. An edge specifies the three histories and local multipliers. Require that any two histories and their indicated vector **on the remaining split ideals** determine at most one edge:
$$
                     AB:\ a-b,\qquad AC:\ b,\qquad BC:\ a.                  \tag{4}
$$
At the initial stage take one history per type. All lists are finite. For each edge use the contribution
$$
 \exp\left(-\tfrac13\sum_j(a_j+b_j)\right)
         \int \big(f_A(x) f_B(y) f_C((1-u)x+uy)\big)^{2/3}\,dx\,dy ,         \tag{5}
$$
with histories from this edge. Our main estimate is that the sum over the edges is at most
$$
             (M_A M_B M_C)^{2/3}
                 \prod_{j\ {\rm split}}(1+C_0 p_j^{-1/3})                  \tag{6}
$$
for an absolute constant $C_0$. Both ideals above a split prime occur in the product when present. Only the initial stage needs the full congruence setting.

With no split ideal left, (4) means that any pair of histories determines at most one edge. On one edge the integrand with its weight is the geometric mean of the three pair densities
$$
                 f_A f_B,\qquad e^{-\sum a_j} f_A f_C,\qquad
                                      e^{-\sum b_j} f_B f_C
$$
on the $(x,y)$ variables. The change of variables to each pair gives the product of its two masses. Hölder over the points and over edges proves (6) in this case. The induction below removes one split ideal at a time.

## 2. An elementary stability estimate on one split side

In this section work only on $\mathbb Q_p$. Let $g_A,g_B,g_C$ be probability densities. At their positive values put
$$
    d(g)=\int_{\{\operatorname{dist}(\log g,(\log p)\mathbb Z)>1\}}g .
$$
For (5) in this one coordinate its value $J$ satisfies
$$
                J\le \exp\big(-c\,(d(g_A)+d(g_B)+d(g_C))\big)               \tag{7}
$$
with an absolute $c>0$. No lower bound on atom sizes is needed.

To prove this, make the substitutions $X=(1-u)x$, $Y=uy$, $Z=z=X+Y$ and use the pushed probability densities $F,G,H$. The Jacobian factors cancel the weight in (5). The quantities $d$ are unchanged because each density scales by a power of $p$. On $(X,Y)$ the three probability densities are
$$
                   P_1=F(X)G(Y),\quad P_2=F(X)H(Z),\quad
                   P_3=G(Y)H(Z).
$$
The integral of their geometric mean is $J$. Put $\eta=1-J$. Since the geometric mean is at most the square of the arithmetic mean of the square roots,
$$
                 \sum_{i<j}\int(\sqrt{P_i}-\sqrt{P_j})^2\le9\eta.
$$
Under each $P_i$, all three densities are positive with their logarithms pairwise within $10^{-5}$ except on a set of probability $O(\eta)$. Indeed for each $j$ a log ratio of $P_j$ to $P_i$ outside $[-5\cdot10^{-6},5\cdot10^{-6}]$, including zero numerator, costs a fixed positive multiple of $P_i$ in the square difference. Dividing the pair densities gives the same comparison for the three individual density values.

Consequently there is $\Lambda>0$ such that each of $F,G,H$ has mass $1-O(\eta)$ on its set of values between $e^{-0.001}\Lambda$ and $e^{0.001}\Lambda$. For detail, under $P_1$ the variables $X,Y$ are independent. Choose one $Y$ for which all but $O(\eta)$ of the $F$ mass is comparable within the above $10^{-5}$ log tolerance to $\Lambda=G(Y)$. The comparison under $P_1$ then transfers that conclusion to $G$ with twice the tolerance. Under $P_2$ it transfers to $H$. Denote the three sets by $U,V,W$. We may assume $\eta$ sufficiently small, since a fixed positive lower bound for $\eta$ proves (7) by decreasing $c$. Each set then has volume between $0.997/\Lambda$ and $1.003/\Lambda$, and under $P_1$ all but $O(\eta)$ of the mass in $U\times V$ has sum in $W$.

There exists a compact $V_0\subset V$ of volume at least $0.98/\Lambda$ on which each $Y$ satisfies
$$
                         |(U+Y)\cap W|\ge0.99/\Lambda .
$$
This follows by converting the exceptional mass in $U\times V$ to volume using the lower density bounds, averaging in $Y$ and using inner regularity. Hence for $d\in V_0-V_0$ we have $|U\cap(U+d)|\ge0.95/\Lambda$. Integration in $d$ gives $|V_0-V_0|\le1.1/\Lambda$. In particular $|V_0-V_0|<1.5|V_0|$. As in [CP](pin-scales/crt-pins.md) §2 this implies $V_0-V_0$ is an additive subgroup. Indeed for any $Y,Y'\in V_0$ intersect $V_0-Y$ and $V_0-Y'$ inside $V_0-V_0$. Each difference thus has more than $|V_0|/2$ representations in the sense of Haar volume of first entries, and also of second entries. Two differences can be added using a common middle point.

This compact positive-volume subgroup of $\mathbb Q_p$ is $p^a\mathbb Z_p$ for some integer $a$. Take a nonzero element of least valuation. All its integer multiples and their closure belong to the subgroup and exhaust the ball at that valuation. Thus $\Lambda$ is within a factor $1.1$ of a power of $p$. The three masses in the definition of $d$ are $O(\eta)$, proving (7).

## 3. Conditional ranks and their two basic estimates

Fix one split ideal to remove and write $L=\log p$. Each density on a history disintegrates as a tail density $F_I$ times a probability density $g_I$ in this coordinate, depending on its own tail. Ignore zero-mass tails. Use rank $r\in(0,1)$ in decreasing order of the values of $g_I$ on the integral ring, with ties broken uniformly in Haar measure. This means that under Haar measure the rank is uniform and $g_I$ is nonincreasing in $r$. For example use the map from $p$-adic digits to base-$p$ fractional digits in the same order as a tie breaker. Define rank as the measure of the points with larger value plus the measure of the points with equal value and earlier tie breaker. The usual quantile identity gives the asserted uniformity, since within each level of positive measure the second summand is uniform on the interval of that length. These ranks are measurable in the point and its tail by integration of the comparison indicators. All assertions about values of densities are understood almost everywhere. Put
$$
                  s=-\log r,\qquad D(s)=\operatorname{dist}(s,L\mathbb Z).
$$

**Unit intervals.** Put $q_m=\int_{m\le s<m+1}g$ for an individual conditional law, $m\ge0$. The volume of this interval is at most $e^{-m}$ and throughout it
$$
                             g\le e^{m+2} q_{m+1}.                           \tag{8}
$$
Indeed the next interval has volume $(1-e^{-1})e^{-m-1}$ and its values are at least as large. The shift by one is useful because the inflated masses still sum to at most one.

**Wide intervals.** Choose one common $\theta$ uniformly in $[0.49,0.51]$. The bins have index $k=\lfloor s/L-\theta\rfloor$. For each conditional density $g$ let $Q_k$ be its mass in bin $k$, and $h_k=g1_{\{k\}}/Q_k$ there, omitting zero bins. Define
$$
                   \Delta_\theta(g)=\sum_k Q_k d(h_k).
$$
For every $v\ge0$ and $L\ge1$,
$$
          \int_{\{D(s)\ge v\}}g
                    \ll \mathbb E_\theta\Delta_\theta(g)+ e^{-v}.           \tag{9}
$$
To see this, consider a bin with upper endpoint $u=L(k+1+\theta)$. Outside the exceptional mass $d(h_k)$ we have $|\log h_k-iL|\le1$ for some integer $i$. If $s\ge iL+v$, the $h_k$ mass of these points for this $i$ is at most $e^{iL+1-\max(0,L(k+\theta),iL+v)}$, using the rank volume. Summing in $i$ with $iL+v\le u$ gives $O(e^{-v})$. Indeed at most two indices have $iL+v$ in the bin, and earlier terms decrease geometrically. Multiply by $Q_k$ and sum the bins.

In the other case $s\le iL-v$, monotonicity within this bin implies
$$
               1\ge e^{iL-1}(e^{-s}-e^{-u})
                      \ge e^{v-1}(1-e^{-(u-s)}).
$$
For $v\ge3$ this forces $u-s\le 2e^{1-v}$. For a fixed point the probability over $\theta$ of being that close to the upper endpoint is $O(e^{-v})$, uniformly for $L\ge1$. For smaller $v$ use the trivial estimate. Together these prove (9).

For each point type let $\Delta_I$ be the average of $\mathbb E_\theta\Delta_\theta(g_I)$ under the normalized tail law, with density $F_I/M_I$ including histories. Let $D_0=\Delta_A+\Delta_B+\Delta_C$. In particular the total tail mass with the factor $q_{m+1}$, summed over $m$ such that $[m,m+1)$ can meet $D(s)\ge v$, is at most
$$
                        C M_I(\Delta_I+e^{-v}).                             \tag{10}
$$
This follows from (9), since every point of the next unit interval has distance at least $v-2$ from the lattice. For $v<0$ use the trivial bound $M_I$.

## 4. Matching bins in the induction

Assume (6) on the remaining coordinates after removing this side, with remaining constant $B_0$. This constant is the product there, so it does not depend on the masks or number of histories. Suppose $M_I>0$ for all three types, and put $\mathcal M=(M_A M_B M_C)^{2/3}$.

For the moment allow only finitely many bins, dropping points in the others. All estimates below use full probabilities and also bound these restrictions. At the end let the truncation go to infinity by monotone convergence. For an edge write $a,b$ for the two valuations at this ideal in log units. They are integer multiples of $L$. Call a triple matched at $\theta$ if its three wide labels satisfy
$$
                         k_C-k_B=a/L,\qquad k_C-k_A=b/L.                    \tag{11}
$$
For fixed histories, tail points and labels, the integral in this coordinate with its factor of (3) is at most
$$
              \prod_I(F_I Q_{I,k_I})^{2/3}
                                      \exp(-c\sum_I d(h_{I,k_I}))
$$
by (7), in addition to retaining the rotation graph on the remaining coordinates. Here and below the tail density factors are included before integrating the remaining variables. Attach $k_I$ to each history and use child densities
$$
                 F_I Q_{I,k_I}\exp(-3c\,d(h_{I,k_I})/2).
$$
The child satisfies (4). For example, an $AB$ pair knows $(a-b)/L=k_A-k_B$, hence the parent edge from that entry and its remaining vector. Then the third label is forced. For $AC,BC$ use the respective equations in (11). This verifies the necessary injectivity without summing a separate constant for every set of bins.

Since $0\le d\le1$, the mass of a child type is at most $M_I$ times one minus a fixed positive multiple of the normalized tail average of $\Delta_\theta(g_I)$. Apply the child estimate, then average over $\theta$. The total matched integral is at most
$$
                         B_0\mathcal M(1-c_1D_0)                            \tag{12}
$$
for some absolute $c_1>0$. Indeed the product of the three normalized factors to the power $2/3$ is bounded using their arithmetic mean, which lies in $[0,1]$. The loss in (12) will absorb all but $O(p^{-1/3})$ of the mismatched integral.

## 5. The mismatched integral

Write
$$
                  S_A=s_A+b,\qquad S_B=s_B+a,\qquad S_C=s_C .
$$
By (11), mismatch means that these three numbers do not all lie in the same shifted bin of width $L$. Their range, denoted by $r_*$, therefore gives an upper bound $O(\min(1,r_*/L))$ for the probability of mismatch over $\theta$. This uses only that a shifted bin boundary must lie between the smallest and largest. In this upper bound drop any truncation on the wide labels before averaging. Now truncate the unit labels instead and pass to the limit after estimating. We use unit intervals $m_I=\lfloor s_I\rfloor$ in place of the wide bins. Write
$$
             e=m_C-m_B-\lfloor a\rfloor,\qquad
             g=m_C-m_A-\lfloor b\rfloor ,
$$
and let $n_0$ be the range of $0,-e,-g$ and $u_0$ the middle value minus the minimum. The range $r_*$ differs from $n_0$ by at most four. Neither rank nor these errors depends on $\theta$.

Here is the cost of integrating at fixed errors. In addition suppose certain ranks must satisfy $D(s_I)\ge v_I$ on designated types. Take the corresponding unit intervals that can meet those requirements. By (8) and the three pair Jacobians the local integral is at most the product of
$$
 C\exp(-(a+b)/3)\prod_I(F_I e^{m_I} q_{I,m_I+1})^{2/3}
$$
and the minimum of
$$
                      e^{-m_A-m_B},\quad e^{a-m_A-m_C},\quad
                      e^{b-m_B-m_C}.
$$
Indeed each unit rank interval has volume at most $e^{-m_I}$, and any two point variables can be used as inputs. Compared with their geometric mean, the minimum of these three exponentials saves a factor at most $C\exp(-(n_0+u_0)/3)$, since their log differences from the first are $0,-e,-g$ up to one. Multiplying cancels both the valuation factor and the $m_I$ factors. Use child densities $F_I q_{I,m_I+1}$ on histories with the indicated unit labels.

The child again satisfies (4). For $AC,BC$ the labels and errors recover $\lfloor b\rfloor,\lfloor a\rfloor$ respectively, which recover the exact values for large $L$. For $AB$ they recover $\lfloor a\rfloor-\lfloor b\rfloor$, within one of $a-b$, so this too determines the exact multiple of $L$ for $L>2$. The remaining vector and these data determine the parent edge. Then the third label is forced. As before this costs one child constant over all unit labels at fixed errors. Apply (10) on any restricted types. For fixed $n_0=n$, summing in the errors hence costs at most
$$
            C B_0\mathcal M e^{-n/3}
                         \prod_{I\ {\rm restricted}}(\Delta_I+e^{-v_I})^{2/3}.       \tag{13}
$$
Here at fixed $n,u_0$ there are at most six possibilities, by ordering three values and translating to fix the first at zero, and the $u_0$ sum converges. A uniform upper bound on the probability of mismatch over $\theta$ for these triples can multiply (13). This is legitimate because all unit labels, ranks, errors and masks are independent of $\theta$.

**Small range.** If $0\le n<0.34L$, mismatch requires a boundary within distance $n+4$ of each $S_I$. Its distance from $L\mathbb Z$ is at least $0.49L$. The numbers $S_I$ differ from $s_I$ by multiples of $L$, so each $D(s_I)\ge 0.49L-n-4$. Apply (13) on all three types and use the probability bound $O((n+4)/L)$. In units of $B_0\mathcal M$ this gives a total at most
$$
 \begin{split}
       C\sum_{0\le n<0.34L}\frac{n+4}{L}
                e^{-n/3}(D_0+ e^{-0.49L+n+4})^2
               &\ll D_0^2/L+O(e^{-L/3}).
 \end{split}                                                               \tag{14}
$$
For the second term use $-0.98+(5/3)\,0.34<-1/3$.

**Intermediate range.** If $0.34L\le n<L$, choose the types $I,J$ realizing the minimum and maximum of $S_A,S_B,S_C$. For a mismatch their nearest lattice points in $L\mathbb Z$ may coincide. In that case the range reaches at least $0.49L$ away from this common lattice point, so one of $D(s_I),D(s_J)$ is at least $0.49L$. If the nearest lattice points differ, the triangle inequality gives
$$
                    D(s_I)+D(s_J)\ge L-n-4.
$$
Ties for a nearest point can be resolved arbitrarily. In the common-point case (13) with one restricted type gives a total, in the same units, at most
$$
              C e^{-0.34L/3}\left(D_0^{2/3}+e^{-0.98L/3}\right).
$$

In the different-point case set $t=\max(0,\lfloor L-n-5\rfloor)$. Split into at most $t+1$ cases
$$
               D(s_I)\ge j,\quad D(s_J)\ge t-j,\qquad 0\le j\le t
$$
by rounding down the first distance and capping at $t$. Summing the two restricted factors in (13) is bounded by
$$
 \begin{split}
   \sum_{j=0}^t (D_0+e^{-j})^{2/3}(D_0+e^{-(t-j)})^{2/3}
       &\ll (1+t)D_0^{4/3}+D_0^{2/3}+(1+t)e^{-2t/3}.
 \end{split}
$$
This is the expansion using subadditivity of the $2/3$ power and two geometric series. We may sum over all pairs of extreme types at absolute cost. After multiplying by $e^{-n/3}$ and summing $n$, the total in the intermediate range is
$$
                O\big(e^{-0.34L/3}((1+L)D_0^{4/3}+D_0^{2/3})
                                    +e^{-L/3}\big).                          \tag{15}
$$
The term with no $D_0$ uses $\sum_{n<L} (1+t)e^{-n/3-2t/3}\ll e^{-L/3}$. In particular no logarithm is lost at the endpoint.

**Large range.** For $n\ge L$ the sum of (13) without restrictions is $O(B_0\mathcal M e^{-L/3})$.

Since $D_0\le3$, the terms in (14)–(15) involving $D_0^2,D_0^{4/3}$ cost $o(1)D_0$. For any fixed $\xi>0$ the other term satisfies
$$
                  C e^{-0.34L/3}D_0^{2/3}
                    \le \xi D_0+C_\xi e^{-0.34L}
$$
by Young's inequality. Choose $\xi<c_1/2$ and take $L$ sufficiently large. Combining with (12) proves the induction step with factor $1+O(e^{-L/3})$.

For bounded split primes, (13) without restrictions can be used for the entire integral, simply summing over $n\ge0$. If $L\le2$, the $AB$ recovery from the difference of floors denotes at most a bounded number of possible multiples of $L\ge\log 5$. Partition the terms by the displacement of that multiple from the nearest multiple to the observed difference. This takes a bounded number of lists and restores the required injectivity. Equivalently one may record the exact rounding offset as an additional error. This gives an absolute constant per bounded split ideal, absorbed by increasing the absolute $C_0$ in (6). The infinite rank-bin sums follow by monotone convergence, with all the upper estimates independent of truncation. This proves (6).

## 6. Reversal and the product of local costs

Use the sieve and comparison normalization of GB §2, including its weight $t^{1/3}$. We spell out the changes to the last part of that proof.

Choose one representative for each nonzero signed vector, as in GB, and optionally one unchanged generic action. Enlarge this list by adding the reversed action $1-u$ for each changed representative $u$. This list satisfies (4) at the initial stage with one history per type. To check this, consider a split prime with a change of size $i\ge1$, and write $J=i\log p$. In the order contracted, expanded for the original representative the vectors on the two sides are
$$
\begin{array}{c|ccc}
                &a-b&b&a\\ \hline
 u              &(J,0)&(0,-J)&(J,-J)\\
 1-u            &(-J,0)&(J,-J)&(0,-J).
\end{array}
$$
Both sides may be exchanged together. On unchanged primes $a=0$, $b$ has equal nonnegative entries for the original action, and reversal exchanges $a,b$. Every one of the three columns thus distinguishes changed from unchanged primes. At a changed prime it also recovers the input order, the original signed magnitude and the side. The entire column fixes the representative and whether it was reversed. With no changes only the optional generic action is present.

Use the full mask on all points, with its indicator as density. Each contribution (5), divided by the squared volume of the mask, is the weighted probability in GB. Reversal preserves it by interchanging $x,y$. For a nonexceptional block let the total weighted changed probability be $Z$ without a near outlier condition and let $G$ be the generic unchanged probability if included, zero otherwise. Then (6) gives
$$
                 2Z+G\le\prod_{p\in B,\ p\ {\rm split}}
                                     (1+C_0p^{-1/3})^2
                         \le \exp(2C_0c_*).                                \tag{16}
$$
This uses $l=\min B>H_0\ge K$. Exceptional blocks have a bounded cost by keeping the finitely many primes $\le K$ also. We can take $c_*\le1$ so small that the right side in (16) is at most two.

For triples with at least two outliers use just the original changed list in (6) with each choice of two masks restricted to outliers. Their total weighted cost is at most $6d^{4/3}$ in GB notation. With at most one outlier the estimate of GB §5 before its last summation is unchanged. The sum over signed vectors of $q_B^{-2/3}$ for nonzero changes is $O(l^{-1/3})$ by (1) and the elementary geometric product. Consequently the changed cost, including the outlier requirement on near blocks but before normalization, is at most
$$
                            6d^{4/3}+O(b_*l^{-1/3}),                        \tag{17}
$$
where $b_*=d$ on near blocks and $1$ otherwise. Constants here are absolute.

Keep GB's near threshold $d\le l^{-1/100}$. The sum $r_B$ of reciprocal split primes in a nonexceptional block is at most $l^{-2/3}$. For every $\beta>0$,
$$
                \sum_{B:\ l>H_0} l^{-\beta}r_B=o_{H_0\to\infty}(1).
$$
Indeed primes $p\le l^2$ cost at most $p^{-1-\beta/2}$ each and are distinct across the blocks. Larger primes contribute at most $l^{-4/3}$ per block by (1), summable over distinct minima. This covers $r_B^2+d r_B$ on the near blocks as needed for the passing sieve.

For a generic unchanged action the raw cost is at most $1-cd$ by CP §2, and for singular unchanged actions the weight alone gives $l^{-2/3}$ or less. On far blocks with $d<d_0$ use (17), choosing $d_0$ small enough in terms of the absolute $c$, since $l^{-1/3}=o(d)$ here. For $d\ge d_0$ choose a maximizing generic action in (16) when using the generic alternative. The total cost is at most
$$
                  (\exp(2C_0c_*)+1-cd_0)/2 .
$$
For the singular alternative omit the generic action and use $\exp(2C_0c_*)/2+l^{-2/3}$. Fix $c_*$ sufficiently small after $d_0$, then take $H_0$ sufficiently large. Each far block costs at most one.

On near blocks use (17) with normalization $1+O(r_B)$. For $d$ greater than a sufficiently large absolute multiple of $r_B$ the unchanged saving absorbs the normalization and changed cost as in GB §6. Otherwise the unchanged test-only error is $O(r_B^2+d r_B)$ and the changed cost is $O(r_B^{4/3}+r_B l^{-1/3})$. These are summable by the preceding weighted estimate, since $r_B^{1/3}\le l^{-2/9}$. Hence the product is bounded.

GB §§2, 6 now prove (2) by counting the moderate comparisons and discarding the large-denominator arms as there. The same hereditary pin, hinge and tree statements follow, and the general graph consequence has the additional rooted dependency of GB §7. Condition (1) does not follow for a general dense list of split primes in a single block.

## 7. Scope of finite checks

[Independent finite calculations](check_density_sections.py) · [Recorded output](density-sections-results.txt).

The script enumerates free digits for local multipliers and tests cubed, rational forms of the weighted integral on several finite laws. It includes a finite linear defect check with a chosen constant $10^{-5}$ and a stricter amplitude cutoff $\log 2$. This is a diagnostic only, with no assertion about that numerical constant in (7). Rank tests integrate finite decreasing rearrangements including their geometric tails, sampling offsets and keeping the boundary term before averaging. The unit-rank and history tests use a base-two version where indicated. The history checks include removal of a single ideal, the two input orders and simultaneous recovery from each pair. Synthetic rational logarithms test the mismatch cases. These computations do not certify the asymptotic proof, the finite-to-Haar arguments, or the geometric inputs.
