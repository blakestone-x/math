# A bounded-doubling factor and arbitrary levels

Proposed proof for independent review · 27 December 2026

Let $A,Y\subset\mathbb R$ be finite and $v,w$ independent vectors in the plane. Suppose
$$
 P\subset Av+Yw,\qquad n=|P|\ge\delta |A||Y|,\qquad
 |A+A|\le K_0 |A|.
$$
For fixed $\delta>0$ and fixed $K_0$ we obtain, for $n\ge2$,
$$
                \sum_{x\in P}D_x(P)\gg_{\delta,K_0}
                     n^2/\sqrt{\log(2n)}.                           \tag{1}
$$
Here $D_x(P)$ counts distinct positive distances from $x$ to $P$. There is no size restriction on $A$ or on the shortest generator interval of a progression covering it. No doubling hypothesis is made on $Y$ or on $P$. Neither the angle nor any coordinate has to be fixed. For each fixed $\epsilon>0$ all but $\epsilon n$ of the points see $\gg_{\delta,K_0,\epsilon}n/\sqrt{\log(2n)}$ distances, by applying (1) to a proposed set of bad pins.

We build on [the progression and levels proof](../pin-fibers/progression-fibres.md), called PL, and [the short sides argument](../pin-fibers/short-sides.md), called SS. They in turn use [algebraic sampling, heights and uniform prime sums](../pinned-604-additive-sets/specialization.md) and [the multiband sieve](../pinned-604-additive-sets/sieve.md). The prime sum uses the argument of [Price v1, §23](https://hexagonmath.org/2612.03581v1). We use no unrestricted distinct-distance theorem.

The difficulty in SS is a prime at which a short horizontal coefficient is essential to reach the minimum valuation. Charging every such prime separately loses uniformity when an interval grows very slowly. Here we choose the highest scale at which the total of these valuation gaps is large. At this scale, three rotations agreeing on the short input and output coordinates force an unlikely divisibility condition. A second selection then puts all surviving rotations at the much smaller height of the short intervals. The equalities for those rotations have an exact realization on fewer horizontal coordinates. This permits induction even though the number of levels may be arbitrarily large relative to the short intervals.

## 1. Reduction to a common field

It suffices to prove a lower bound on a subsequence of any putative sequence of failures with normalized aggregate tending to zero. We first dispose of $m=|A|\le n^{2/9}$ by the parallel-line case of [the companion carrier theorem](../hinge-transfer/star/algebraic-carriers.md). The $m$ lines are parallel to $w$. We give the short direct argument here for completeness.

Take coordinates perpendicular and parallel to these lines. Write $z$ for a pin's parallel coordinate and $x,y$ for the corresponding coordinates of two equidistant targets. For fixed lines the equation is
$$
             (x-z)^2-(y-z)^2=D,
$$
where $D$ is constant. If $D=0$ then for the pin and first target there are at most two possible lines for the second target and at most two positions on each. The total is $O(n^2)$. For $D\ne0$ the polynomial is irreducible over $\mathbb C$, since it is a product of two independent linear forms minus a nonzero constant. It uses all variables. Solving for $z$ gives $z=(x+y)/2-D/(2(x-y))$. With $t=x-y$ we have
$$
 \frac{z_x}{z_y}=\frac{t^2+D}{t^2-D},\qquad
 \partial_x\partial_y\log(z_x/z_y)
       =-\frac{4D(3t^4+D^2)}{(t^4-D^2)^2}.
$$
This is not identically zero. A generic local additive relation $f(x)+g(y)+h(z)=0$ with analytic changes of coordinates would force the ratio to be $f'(x)/g'(y)$, which is impossible. Thus [Solymosi–Zahl, Theorem 1.4](https://arxiv.org/pdf/2211.13294#page=2) applies. Split each line's points into parts of size at most $\lceil n/m\rceil$, at most $2m$ parts in all. Nonzero-$D$ collisions contribute at most
$$
        O\big(m^3(n/m)^{12/7}\big)=O(n^2).
$$
Cauchy–Schwarz on the $n(n-1)$ positive-distance arms now gives $\sum D_x(P)\gg n^2$.

We can hence assume $|A|\ge n^\alpha$ with $\alpha=2/9$. Use [Green–Ruzsa, Theorem 1.1](https://arxiv.org/pdf/math/0505198#page=2) in the torsion-free group $\mathbb R$ as in the [bounded doubling argument](../pinned-604-additive-sets/bounded-doubling.md). This gives a proper progression of bounded rank and size $O_{K_0}(|A|)$ covering $A$. After translation, subdivision, recentering and deletion of thin rows as in PL, fix bounded sides to single values by pigeonholing and pass to a subsequence. More explicitly, first pass to a subsequence on which each original side length is bounded or tends to infinity. Fix all bounded coordinates in a densest slice. Subdivide each remaining interval into a large fixed number of equal or nearly equal subintervals and use a densest subbox. Center the intervals at integers and symmetrize by enlarging by at most two places per coordinate. The box and retained point count are still comparable to their initial sizes. A sufficiently fine fixed subdivision ensures injectivity on its eightfold enlargement because all differences there fit in the original difference box. Keep rows with at least half the retained density.

Thus, with the notation of PL, take
$$
 B=\prod_{\nu=1}^r[-N_\nu,N_\nu]\cap\mathbb Z^r,\qquad
 M=|B|\gg n^\alpha,\qquad h(a)=\sum a_\nu g_\nu .
$$
All $N_\nu$ tend to infinity, and $\max N_\nu\ge n^{\kappa_0}$ for some fixed $\kappa_0>0$. The retained rows have $\asymp M$ points, in the form $h(a)+(c+i)b_j$. If the number of rows is bounded, circle-line intersection suffices. Otherwise PL §1 applies without changes. Its conic count, specialization and graph peeling use only polynomial bounds on the coefficients and $M\gg n^\alpha$. The $g_\nu$ may now be taken integral in a real number field of bounded degree and of polynomial height. The levels have bounded degree and polynomial height individually.

We explain the one required change to PL §2 **before** obtaining its common field. In its field for a fixed row pair put $z=h(a)+(c+i)\beta$ where $a$ now denotes a horizontal difference vector and $\beta$ the level difference. For a prime ideal with valuation $w$ over $p$, ramification index $e$ and norm $Nw$, write
$$
 b_w=\min_\nu w(g_\nu),\quad
 t_w=\min_{\nu:N_\nu\ge n^{\kappa_0}} w(g_\nu)-b_w,\quad
 \lambda_w=w(z)-b_w .
$$
For $c=0$ the shift $i\beta$ belongs to the indicated field, which suffices. Since $g_\nu$ are integral, $\sum t_w\log Nw=O(\log n)$ by any one long generator. For a fixed pin and target row, $\lambda_w\ge k>0$ occurs for a fraction
$$
                 O_r(p^{-\lceil k/e\rceil}+1/\min N_\nu)
$$
of the full box, by varying a minimizing entry. The mean of $\sum_w\min(t_w,\lambda_w^+)\log Nw$ is therefore $o(\log n)$, where $x^+=\max(0,x)$. Indeed contributions from $p^{\lceil k/e\rceil}\le B_0$ are $O_{B_0}(1)$ by bounded degree. For the rest use the displayed fraction and take $B_0$ arbitrarily large. The excess over $t_w$ is handled by the long entry attaining $b_w+t_w$. For $X=n^\theta$, $3\theta<\kappa_0$, remove any hits of order $t_w+e\lceil 2\log X/\log p\rceil$ over $p\le X$, costing $O(M/X)$ per pin and row pair. At remaining orders $t_w+k$ the fraction is $O_r(p^{-\lceil k/e\rceil})$, with total mean log weight $O(\log X)$ as in PL. Markov gives the desired small-prime budget for every fixed small coefficient of $\log n$ by decreasing $\theta$. No survival factor from a sieve is needed in this reduction.

Now the grouping, small-height list and two projections in PL §2 give a linear average or the common field there. Its single-possibility deletions cost $n^{O(\eta)}$ per pin and target row, negligible for small fixed $\eta$ since $M\gg n^\alpha$. We arrive at a common conjugation-stable number field $K$ containing $i,c$, all horizontal generators and all remaining levels, of bounded degree. Heights of individual entries are polynomial in $\max N_\nu$. This is the only use of the polynomial lower bound on $|A|$ apart from the graph peeling and choice of the initial progression.

## 2. A coefficient selection assertion

We state the induction precisely because projections can lose injectivity. Let $B,h$ be as above but do **not** assume injectivity, with all $g_\nu\ne0$ and $\min N_\nu\to\infty$. Put $N=\max N_\nu$. Work in any conjugation-stable $K$ of bounded degree $d$ containing $i$, the real coefficients $g_\nu,c$, and a finite set of real shifts $\mathcal B$. These parameters may all vary with the instance, with individual absolute multiplicative heights $\le N^C$ for fixed $C$. There is no bound on $|\mathcal B|$. Zero shifts are permitted. Scale by a common positive rational integer of polynomial size clearing the $r$ generators, multiplying every shift as well. This preserves ratios. Write
$$
                     z(a,\beta)=h(a)+(c+i)\beta .
$$

For every fixed $\delta_1>0$, on some subsequence there exist sets $W_\beta\subset 2B$ and numbers $1\ge\omega_\beta\gg 1/\sqrt{\log(2N)}$, uniform over $\beta\in\mathcal B$, with these properties.

1. For any $A_1,A_2\subset B$ with $|A_j|\ge\delta_1 M$, at least $c_0\omega_\beta M^2$ ordered pairs have difference in $W_\beta$, for some fixed $c_0>0$.
2. For $S$ in any fixed enlargement of $B$, $|S-S|\le C_* |S|$, one has
$$
         |S\cap W_\beta|\ll \omega_\beta M (|S|/M)^{1/2}.           \tag{2}
$$
The constant may depend on $C_*$ and the enlargement. For the counting estimates, indicators can be set to zero outside $2B$.
3. For each positive radius the **distinct complex values** $z(a,\beta)$ of that radius, $a\in W_\beta$ and $\beta\in\mathcal B$, number at most a constant. We retain only nonzero values.

All constants on the subsequence are independent of the instance, shift and tested sets. For the original proper progression these conclusions prove (1). Use the labels of the endpoints on each ordered pair of retained rows, at a fixed density. For a fixed pin every distinct target has a distinct displacement, so the multiplicity bound applies directly. There are $\gg n^2/\sqrt{\log(2n)}$ retained ordered pairs. This contradicts the assumed failure sequence.

We prove the assertion by induction on $r$. The rank-one case is included in the argument with no rank reduction.


## 3. Marks and a gap in the valuations

For every nonempty index set $I\subseteq\{1,\ldots,r\}$ put
$$
 b_w(I)=\min_{\nu\in I}w(g_\nu),\qquad
 t_w(I)=b_w(I)-b_w,\qquad
 G(I)=\exp\left(\sum_w t_w(I)\log Nw\right).
$$
These numbers are at most a fixed power of $N$, again by any one generator in $I$. Mark $2,N$, every $N_\nu$, every subfield discriminant of $K$, every $G(I)$, and all jumps in the fields of PL §3 defined for each subgroup $\Lambda_I=\sum_{\nu\in I}\mathbb Z g_\nu$. Keep only marks in $[2,N]$. Recall that the field at $t$ is generated over $\mathbb Q$ by the real $s\in K$ of height at most $t$ with $ms\Lambda_I\subseteq\Lambda_I$ for some integer $1\le m\le t$. The number of jumps is bounded by degree and the number of subfields is bounded using a normal closure. As in PL, group adjacent marks whose log ratios stay bounded, along a subsequence where each other adjacent ratio tends to infinity. Denote group endpoints by $U_j,T_j$ for $j=0,\ldots,q$. Thus $T_0=O(1)$, $T_q=N$, $\log T_j=O(\log U_j)$ and $\log T_{j-1}=o(\log U_j)$ for $1\le j\le q$. Put
$$
                      I_j=\{\nu:N_\nu\ge U_j\}.
$$
The other entries are short at stage $j$ and have side lengths at most $T_{j-1}$. Every group with $j\ge1$ grows to infinity.

Choose the **largest** $i\ge1$ with $G(I_i)\ge U_i$, putting $i=0$ if none exists. For $j>i$,
$$
                   \log G(I_j)=O(\log T_{j-1}) .                    \tag{3}
$$
Indeed the gap value below $U_j$ was marked if at least two. When $i>0$ we moreover have
$$
            D_0:=\log G(I_i)\asymp \log U_i .                        \tag{4}
$$
The lower bound is the definition. For $i<q$ use monotonicity and (3) at $i+1$, while for $i=q$ use the polynomial bound on $G$. At least one coordinate is short at $i$.

We give the construction at $i>0$ first. For each coordinate define
$$
 d_\nu=\sum_w (b_w(I_i)-w(g_\nu))^+\log Nw.
$$
They are at most $D_0$ and sum to at least $D_0$. Pass to a subsequence where every $d_\nu/D_0$ has a limit. Take the largest group $l$ of side lengths containing a coordinate with positive limit. Then $1\le l<i$. Set
$$
       S_0=\max\{N_\nu:N_\nu\le T_l\},\quad J=\{\nu:N_\nu>S_0\},
       \qquad t_w^*=b_w(J)-b_w .
$$
Here $S_0$ is the largest of the effective short lengths, with $\log S_0=o(\log U_i)$. All lengths in $J$ exceed every fixed power of $S_0$. Since
$$
       0\le \sum_w (b_w(I_i)-b_w(J))\log Nw
                       \le\sum_{\nu\in J}d_\nu=o(D_0),
$$
we have $\sum t_w^*\log Nw=(1-o(1))D_0$. Choose $\nu_*$ in group $l$ with positive limit. Then $\log N_{\nu_*}\asymp\log S_0$ and
$$
             \sum_w (b_w(J)-w(g_{\nu_*}))^+\log Nw\gg D_0 .         \tag{5}
$$
Write $a_s$ for the subtuple outside $J$ and $h_s$ for its contribution to $h$. These may differ from the entire short tuple at stage $i$.

## 4. Sparse exceptions and three rotations

We record facts about the sparsity estimates used below. A homogeneous condition $s h(a)\in h(2B)$ on $a\in2B$ gives a set of bounded doubling even without injectivity. Represent its members by pairs $(a,b)$ with $s h(a)=h(b)$. Differences of pairs belong to $4B\times4B$ and are still homogeneous. Cover that domain by $O_r(1)$ boxes with differences in $2B\times2B$, and subtract a representative solution in each occupied box. Projecting to the first vector bounds the size of the difference set by a constant times the original projected size. The same cover and subtraction show that the affine condition $s h(a)+t\in h(2B)$ is covered by $O_r(1)$ translates of the original homogeneous set in a fixed enlargement. For preimages of subgroup cosets, including congruences, this argument works with just the one domain box. Thus (2) bounds the loss of a fraction $\zeta$ of the full differences in such a homogeneous set, or its indicated translates, by $O(\sqrt{\zeta}\,\omega_\beta M)$ differences. Each supports at most $M$ ordered input pairs.

As in PL, write $u=x_u+i y_u$ for a rotation in $K$ and $s_u=x_u-c y_u$, $A=1+c^2$. A match $z(b,\gamma)=u z(a,\beta)$ satisfies
$$
       h(b)=s_u h(a)-A y_u\beta,\qquad
       \gamma=y_u h(a)+s_{\bar u}\beta.                              \tag{6}
$$
For stage $j$ say $s$ is useful at threshold $W$ if at least $M/W$ input labels $a\in2B$ satisfy $s h(a)\in h(2B)$. If $s\in K$ is useful with $W=U_j^\tau$, $\tau>0$ small, then
$$
 H(s)\le U_j^{O_{r,d}(\tau)+o(1)},\qquad
                m s\Lambda_{I_j}\subseteq\Lambda_{I_j}
          \quad\text{for some }m\le U_j^{O_r(\tau)+o(1)}.           \tag{7}
$$
Here $H$ is absolute multiplicative height. Indeed choose one output for each input. Fix all input coordinates except one long coordinate and all short output entries by pigeonholing. A fiber has $\gg_r N_\nu/(WT_{j-1}^r)$ input values. Two with small difference give the claimed multiplier on $g_\nu$ by subtraction, and one takes the product over long coordinates. At each embedding use the long coordinate maximizing $N_\nu|\sigma g_\nu|$ and subtract endpoints of such a fiber. Short output terms cancel and the input difference is at least a constant times the fiber size, giving $|\sigma s|\ll_r WT_{j-1}^r$. Integrality of $ms$ by its lattice action gives the height estimate.

For the next argument suppose $i>0$. Write $U=U_i$. Choose a fixed small $\tau$ then a sufficiently small $\xi>0$. Consider only nonreal rotations $H(u)\le U^\xi$ with both $s_u,s_{\bar u}$ useful at $W=U^\tau$. The remaining ones can be handled by deleting the affine solutions for each non-useful scalar at its own endpoint. Their cost is $o(\omega_\beta M^2)$ per ordered pair of rows, as soon as (2) is available, since at most $O_d(U^{O_d(\xi)})$ rotations occur by the bounded-degree minimal polynomial count. We always choose $\xi$ small compared to $\tau$.

Exclude inputs with
$$
         \sum_w\min\big(t_w^*, w(h(a))-b_w\big)\log Nw>D_0/2 .      \tag{8}
$$
By (2) this costs $o(\omega_\beta M^2)$. In fact the condition $w(h(a))\ge b_w+k$ occupies a fraction $O_r(p^{-\lceil k/e\rceil}+1/\min N_\nu)$ by a minimizing entry. Use the square root of this fraction as in the first paragraph of §4. The weighted sum for $p^{\lceil k/e\rceil}\le B_0$ costs $O_{B_0}(\omega_\beta M^2)$. All other orders up to $t_w^*$ cost $O((B_0^{-1/2}+(\min N_\nu)^{-1/2})D_0\omega_\beta M^2)$. Let $B_0$ grow after taking the limit. Markov proves the assertion.

**Claim.** For fixed $\beta,a_s,b_s$ at most two rotations in the indicated list occur in (6) on inputs failing to trigger (8), even allowing all other coordinates to vary.

Suppose three distinct rotations $u_1,u_2,u_3$ do occur. The matrix $M_0$ with rows $(x_u,-y_u,-1)$ has nonzero determinant, since a line meets the unit circle in at most two points. Multiply it by the column
$$
                (h_s(a_s),\ c h_s(a_s)+A\beta,\ h_s(b_s))^t .
$$
At each $w$, each resulting entry has order at least $b_w(J)-w(s_u)^-$, with $w(s_u)^-=\max(0,-w(s_u))$, by (6) and the omitted coordinates in $J$. Use $w(0)^-=0$. Applying the inverse matrix gives
$$
             w(h_s(a_s))\ \ge\ b_w(J)-E_w,\qquad
 E_w=\max_k w(s_{u_k})^-+\max_{k,m}w((M_0^{-1})_{km})^- .
$$
The same lower bound holds for the full label on every input with this short tuple. By (7), the bounded-size determinant formula and height inequalities,
$$
              \sum_w E_w\log Nw\le (O_{r,d}(\tau+\xi)+o(1))\log U .
$$
Choose $\tau,\xi$ to make this less than $D_0/4$, using (4). Since the total weight of $t_w^*$ is $(1-o(1))D_0$, (8) must hold. This proves the claim. It does not require a height bound on the unknown combination $c h_s(a_s)+A\beta$.

It follows that for **each fixed shift**, among inputs not excluded by (8), only $O_r(S_0^{2r})$ nonreal rotations in the list can occur. For these rotations repeat the usefulness deletion with threshold $W=S_0^{4r+6}$, at cost $O(S_0^{-3}\omega_\beta M^2)$ by (2). Apply the same deletion to the inverse using its own shift. The fiber proof of (7) with long set $J$ now gives $H(s_u),H(s_{\bar u})\le S_0^{O_{r,d}(1)}$, since the short volume is $O_r(S_0^r)$ and every remaining length exceeds all fixed powers of $S_0$. Thus for some fixed $E$,
$$
                         H(u),H(c)\le S_0^E .                       \tag{9}
$$
Indeed $x_u=(s_u+s_{\bar u})/2$, $y_u^2=1-x_u^2$ and $2cy_u=s_{\bar u}-s_u$. All the deletions in this section are specified before choosing any final masks. Their cost calculations use only (2).


## 5. An exact realization with fewer coefficients

Assume $i>0$. If $H(c)>S_0^E$, no nonreal comparisons of the kind left in §4 are possible, and we use a trivial lower mask. Otherwise we produce a system on the coordinates outside $J$ carrying **all** the nonreal comparisons of height at most $S_0^E$. The construction uses no passing tests. The point is to bound the heights in terms of $S_0$ despite a potentially much larger ambient parameter $N$.

Let $\mathcal R$ be all instances of (6) with $a,b\in2B$, shifts in $\mathcal B$, $y_u\ne0$ and $H(u)\le S_0^E$. It is finite. If empty, again use a trivial lower mask. For real variables $g'_\nu$ on the short indices outside $J$ write $h'(a_s)=\sum_{\nu\notin J}g'_\nu a_\nu$. For each shift $\beta$ occurring, select one comparison with $\beta$ on the input side (inverses are included), and define
$$
                  B_\beta(g')=\frac{s_u h'(a_s)-h'(b_s)}{A y_u}
$$
from that comparison. Set $B_\beta=0$ for unused shifts. These are linear forms over the real subfield of $K$ with coefficients of height $S_0^{O_{r,d,E}(1)}$. Impose both linear equations
$$
       h'(b_s)-s_u h'(a_s)+A y_u B_\beta(g')=0,\qquad
             B_\gamma(g')-y_u h'(a_s)-s_{\bar u} B_\beta(g')=0       \tag{10}
$$
for every comparison in $\mathcal R$.

Each row $f$ of (10), evaluated at the original short generators $g_s$, satisfies
$$
        w(f(g_s))\ge b_w(J)-E_w(f),\qquad
                   \sum_w E_w(f)\log Nw=O(\log S_0).              \tag{11}
$$
Indeed in the selected representation $B_\beta(g_s)-\beta$ is a combination of omitted long generators with coefficients of height $S_0^{O(1)}$ **apart from their integer label factors**. Those factors have nonnegative orders everywhere and are irrelevant in (11). The same holds for $\gamma$, and substituting in (10) gives the same representation for $f(g_s)$. Take the maximum of the negative orders of the bounded-height multipliers. This proof uses a bounded number of terms in each row, uniformly in the number of shifts.

The coordinate functional at $\nu_*$ of (5) is not in the row span. Otherwise it is a combination of at most $r$ independent rows with coefficients of height $S_0^{O(1)}$ by Cramer's rule on a nonzero minor. Then (11) gives
$$
            \sum_w (b_w(J)-w(g_{\nu_*}))^+\log Nw=O(\log S_0),
$$
contrary to (5) since $\log S_0=o(D_0)$. Hence choose a solution $g'$ with $g'_{\nu_*}=1$. A basis of the constraints and the extra equation suffice. Solve a maximal nonsingular minor with the free entries set to zero, giving real field elements of height $S_0^{O(1)}$. Consequently $\beta'=B_\beta(g')$ also has height $S_0^{O(1)}$ for every shift. Every comparison in $\mathcal R$ now satisfies
$$
           h'(b_s)+(c+i)\gamma'=u\big(h'(a_s)+(c+i)\beta'\big).     \tag{12}
$$
In particular the same rotation occurs whenever the projected input is nonzero. No injectivity of $\beta\mapsto\beta'$ is needed.

Drop zero coefficients of $g'$. The number of remaining coordinates is strictly smaller than $r$, their minimum length tends to infinity, and their maximum $N'$ satisfies $\log N'\asymp\log S_0$ because $\nu_*$ remains. Thus all the induction hypotheses hold at this smaller rank, with an enlarged fixed height exponent. Pull the masks supplied by induction back to the original differences by forgetting the other coordinates. This is the lower mask, used at shift $\beta'$ for the original shift $\beta$. Its survival number $\omega_\beta^-$ is $\gg1/\sqrt{\log(2S_0)}$. In all trivial cases take all differences and survival number one. For $i=0$ do the same without any projection.

## 6. Upper masks and products of masks

We use the bands $j>i$ with rational primes
$$
           X_{j-1}<p\le X_j,\qquad X_j=U_j^\theta\ (j\ge1),
                   \qquad X_0=H_0
$$
for a fixed large $H_0$ and sufficiently small $\theta>0$. In each such band omit from testing any rational prime at which some $t_w(I_j)>0$. By (3) there are boundedly many omitted primes per band and all these $t_w$ are bounded, since $\log X_{j-1}\gg_\theta\log T_{j-1}$ when $j>1$ and $T_0$ is bounded. This omission costs only boundedly many allocations as checked in §7.

At other primes use PL §§3–4 with the long-coordinate changes of SS §3. We detail the required versions. In band $j$ let $F$ be the field for $\Lambda_{I_j}$ at $T_{j-1}$. It contains every scalar admitted for this lattice below $U_j$, and a full order of discriminant $\le T_{j-1}^{O_d(1)}$ acts on the lattice by the argument of PL §3. Use the candidate list of PL with $H(u)\le U_j^\xi$, both $s_u,s_{\bar u}$ useful at $U_j^\tau$ and $A y_u\beta\in s_u h(2B)-h(2B)$. The usefulness bound (7) ensures $x_u,cy_u\in F$. Assign $L_j(\beta)=F(i y_v)$ for any one listed candidate $v$ at $\beta$, or no field if none. As in PL, $L_j(\beta)$ is quadratic over $F$ and of absolute discriminant at most $T_{j-1}$, by the height of $v$ and the discriminant marks.

For every nonreal comparison of height $\le U_j^\xi$ outside deletions of cost $o(\omega_\beta M^2)$ per shift,
$$
                   L_j(\beta)=F(i y_u)=L_j(\gamma) .               \tag{13}
$$
Here and below $\omega_\beta$ will be the product of the lower and upper survival numbers. To recall why (13) holds, delete non-useful affine solutions as in §4. For each possible rotation $v$ at the other endpoint, the relation
$$
                A y_v(y_u h(a)+s_{\bar u}\beta)
                       \in s_v h(2B)-h(2B)
$$
restricts the left side to $U_j^{o(1)}$ translates of $m_v^{-1}\Lambda_{I_j}$ after fixing short entries on the right, where $m_v$ is as in (7). If the homogeneous condition $m_v A y_v y_u h(a)\in\Lambda_{I_j}$ has fewer than $M/U_j^\tau$ solutions, delete all those affine preimages using (2) and the translate cover. Otherwise vary each long coordinate to get an integer $m\le U_j^{O_r(\tau)+o(1)}$ with $m A y_v y_u\Lambda_{I_j}\subseteq\Lambda_{I_j}$. Since $A y_v y_u=y_v y_u+(c y_v)(c y_u)$ has height at most $U_j^{O_{r,d}(\tau+\xi)+o(1)}$, it belongs to $F$, and so does $y_v y_u$. This proves (13) by reversing the comparison too. The number of exceptional sets is $U_j^{O_d(\xi)+o(1)}$ and (2) suffices by decreasing $\xi$. This argument does not distinguish different labels for the same horizontal value.

**Local choice of projection.** Fix one assigned $L$ in the band and one pair of ideals of $L$ exchanged by conjugation over a tested prime $p$. The prime $\mathfrak p$ underneath in $F$ splits in $L/F$. Use a pure imaginary generator $i\ell$ from a rotation assigning this field so that $(c+i)/\ell\in L$. In the real subfield of $K$ take the module generated by all $g_\nu$ over the discrete valuation ring $\mathcal O_{F,\mathfrak p}$. It is finite free. Some long coefficient is outside $\mathfrak p$ times this module, because otherwise every long coefficient at an extension of $\mathfrak p$ to $K$ would have higher order than the global minimum $b_w$, contrary to the prime being tested. Choose an $F$-linear functional $\phi$ integral on this module and sending such a coefficient to a unit. This is possible by a module basis and extension to the vector space. By perturbing by multiples of $p$ of other integral functionals, avoid zero on every nonzero $\ell\beta$ and nonzero $h(a)$ in the finite lists. Indeed the integral functionals include an $F$-basis of the dual, and an integer grid of perturbations avoids a finite union of proper hyperplanes. Extend the map $L$-linearly to $K$ as in PL. Use this same map for all shifts assigned $L$ at this prime pair. It can change at a different prime pair.

For $Z=\phi(h(a))+((c+i)/\ell)\phi(\ell\beta)$ the projected ratios are the same whenever (13) holds and $Z\ne0$. Apply the two-side selection of PL §4. At each side the minimum coefficient order is zero and attained by a long entry. A side is active when the shift term is integral there. Forbid positive order on a predetermined side if both are active, on its only active side if exactly one is, and impose nothing if neither is. At equal projected norm this fixes both orders by comparability of negative parts as in PL (3). For zero shift both are active and the same statement holds. For a prime fixed by conjugation the order of the ratio is already zero.

For fixed short differences, each forbidden order costs at most $1/p$ in long residues, and off the order discriminant at most $p^{-f}$ for residue degree $f$ in $L$. Indeed the span of the long residues is nonzero and stable under the acting order, which surjects onto the residue field of $F$ there. This is also the residue field in $L$, so the span is full. Pad the union of the exclusions at each $p$ to the sum of their upper densities independently of the short differences, also on enlargements, as in SS §4. The multiband sieve applies with these tests. Write $\omega_\beta^+$ for the product of their local survival factors. The calculation of PL (9) with the uniform prime sum gives
$$
                 \omega_\beta^+\gg
                    \sqrt{\frac{\log X_i}{\log X_q}}.              \tag{14}
$$
For $i=q$ there are no upper tests and this is one. As $\log S_0=o(\log U_i)$ when there is a projection, $\omega_\beta=\omega_\beta^+\omega_\beta^-\gg1/\sqrt{\log(2N)}$. The relative constants for the upper sieve pair bounds are uniform for decreases in $\theta$.

**Combining the masks.** First restrict endpoints as in PL (8) at each shift. For any two test sets of density $\delta_1$, this keeps subsets of density $\gg_{r,d,\delta_1}1$ on which
$$
 |\sigma z|\asymp\max\{\max_\nu N_\nu|\sigma g_\nu|,
                           |\sigma((c+i)\beta)|\}                  \tag{15}
$$
at every embedding. For clarity, impose (15) as a restriction on the difference with fixed constants, requiring also its conjugate version. The cell choice and coordinate deletion in PL §4 show that it contains the entire product of the indicated subsets. Real horizontal coefficients give the same scale for the conjugate version. This argument needs only that the maximizing coordinate length tends to infinity. Within an equal-radius class it bounds all archimedean absolute values of the ratios above and below as in PL, by monotonicity in $|\sigma\beta|$.

Write $B=B_1\times B_2$ where $B_1$ comprises the coordinates shorter than $U_i$ when $i>0$, and is a singleton factor for $i=0$. The lower mask depends only on this factor. Any other coordinates in $B_1$ forgotten by projection are unrestricted. With the short difference fixed, the upper sieve on $B_2$ still has the same pair, auxiliary and small-set bounds. Indeed every frozen entry is short in all upper bands. For a null collection of tests use the constant one. A forgotten free factor has the trivial pair and small-set bounds as well. Hence the product of the masks preserves a fixed fraction relative to $\omega_\beta$ on both endpoint sets above. To see this, keep the short entries on each side having a fiber of at least half the indicated density. These entries themselves have at least half that density. Apply the lower estimate on them, then the upper-band lower bound on each pair of fibers. The same slicing argument first extends the lower mask over forgotten entries. Thus the required density thresholds in the lower induction and the upper sieve may be taken as fixed positive constants depending only on $r,d,\delta_1$.

We detail the small-set bound for this product, which is important when some sides grow very slowly. The same argument applies first to extend the lower mask trivially. Suppose $S$ is nonempty with $|S-S|\le C_*|S|$ inside a fixed enlargement. Its projection $S_1$ to the first box has bounded doubling. Indeed if $m$ is the largest fiber size then adding one largest fiber to $S-S$ gives
$$
          |S_1-S_1|\, m\le |2S-S|\ll_{C_*}|S|,
          \qquad m\ge |S|/|S_1|.
$$
Also $D=(S-S)\cap\ker\pi$, with $\pi$ the projection, has size at least $m$ and
$$
          |D-D|\, |S_1|\le |3S-2S|\ll_{C_*}|S| .
$$
The fixed sumset bounds follow, for example, by the minimizing-subset argument in [the sparse structure proof, §5](../pin-fibers/sparse-structure.md) with base set $S$ and summand $-S$. Thus $D$ has bounded doubling and size $O_{C_*}(|S|/|S_1|)$. Each fiber is contained in a translate of $D$ in a fixed enlargement. Apply the two small-set bounds to $S_1$ and the translates, using their uniformity in the short difference. Their square-root savings multiply to (2). This also bounds the total number of passing differences on the original box by $O(\omega_\beta M)$. Further deletions only preserve the upper bounds.

For each shift delete inputs with $h(a)=0$ using (2), since these form a homogeneous set of bounded doubling of size $O(M/N)$. In the projected case delete $h'(a_s)=0$ as well, of size $O(M/N_{\nu_*})$. The losses are $o(\omega_\beta M^2)$. This ensures all required projections are nonzero. Carry out the sparse deletions of §§4 and 6, all at the same negligible relative cost. The remaining pair count still has a fixed positive lower constant relative to $\omega_\beta M^2$, independent of any further decrease of $\theta$.

## 7. Order budgets, descent and conclusion

Consider $\lambda_w=w(z)-b_w$ as in §1. We establish all budgets relative to $\omega_\beta M^2$. Auxiliary tests of density at most $b$ on long differences at a prime in an upper band cost $O(b)$ in these units, with the small-modulus restriction of the sieve and dropping a test at the same prime if needed. Indeed freeze the lower entries as in §6, apply the conditional auxiliary bound, and sum over the lower passing differences using the small-set bound on the full lower box. We can include an empty band $i$ for $i>0$ with long set $I_i$, cutoff $X_i$ and no ordinary tests. The same auxiliary bound applies there after freezing entries outside $I_i$. When $i=0$ include the finitely many primes below $H_0$ as auxiliary possibilities in the first band. The number of bands is bounded and $\theta$ can be decreased sufficiently for all uses below.

In each band $j>i$ consider $k\ge1$ and the test
$$
                     \lambda_w\ge t_w(I_j)+k .
$$
After freezing short differences this has density at most $p^{-\lceil k/e\rceil}$ modulo $p^k$ in the long entries. Indeed either the short and level contributions together have order below $b_w(I_j)$, making it impossible, or we may normalize at $b_w(I_j)$ and use a minimizing long entry. Cap at $k=e\lceil2\log X_j/\log p\rceil$, deleting hits and using the auxiliary estimate at all smaller orders. The cap losses are $O(1/X_j)$ in relative units and the lower order mean log weights are $O(\log X_j)$, by $\sum_{p\le X}(\log p)/(p-1)\ll\log X$. The moduli are $\le X_j^{3d}$ as required. Hence Markov allows the simultaneous bounds
$$
           \sum_{w\ \mathrm{in\ band}\ j}\lambda_w^+\log Nw
                       \le C_0\log X_j+O(\log T_{j-1}),             \tag{16}
$$
where (3) controls the gap contribution. Take $C_0$ sufficiently large independently of decreases of $\theta$. At the boundedly many omitted primes of §6 also cap $k$ at a fixed high integer $k_0$. This is allowed for large instances since $t_w(I_j)>0$ somewhere above such a prime implies $\log p=O(\log T_{j-1})=o(\log U_j)$. The number of omitted primes may depend on the final fixed $\theta$. Take $k_0$ large after that choice. Likewise impose fixed caps at $p\le H_0$ when $i=0$.

When $i>0$, at $p\le X_i$ the same auxiliary estimate bounds the mean excess above $t_w(I_i)$ after capping. For the part up to $t_w(I_i)$ use the homogeneous or affine residue bounds of §4 for $\lambda_w\ge k$. They have the same minimizing-coordinate estimate for $k>0$ with an arbitrary fixed level shift, and affine preimages have the same translate covers. The argument of (8) gives mean $o(D_0)$ relative to $\omega_\beta M^2$. Thus we may impose
$$
                  \sum_{p\le X_i}\sum_{w\mid p}\lambda_w^+\log Nw
                               \le C_0\log X_i+o(D_0).             \tag{17}
$$
In particular the lower-order error here can be taken as a vanishing fraction of $D_0$ by Markov with a threshold larger than its mean by a slowly growing factor. All caps and Markov losses together can be kept below half the available relative pair count. The conjugate budgets automatically hold by relabeling the ideals.

Group equal-radius displacements by all orders over $p>X_q$. There are boundedly many groups by PL §2 since $\log X_q\gg_\theta\log N$. That argument uses the fixed value of $z\bar z$ and the divisor of $(c+i)/(c-i)$, independent of the number of shifts. Now descend through $j=q,\ldots,i+1$. At entry to step $j$, valuations agree above $X_j$ within each current part. By (16), (17), (4) and the fixed number of bands, the total positive weight at $p\le X_j$ is at most $q C_0\log X_j+o(\log U_j)$ per arm. PL (4) on differences of valuations bounds the log norm of the denominator of any displacement ratio by four times this quantity. By (15) all archimedean absolute values are bounded. Take $4q C_0\theta<\xi/2$, with all other earlier smallness requirements. Every such ratio has height at most $U_j^\xi$.

For a nonreal ratio (13) now forces the same projected field at both shifts. The projected tests fix both orders at all tested prime pairs, so its orders vanish in this band except possibly at omitted primes. A real ratio is $\pm1$. At each omitted prime the normalized positive parts are bounded by $t_w(I_j)+k_0=O_\theta(1)$. The sum on conjugate sides is fixed, and if both orders are nonpositive their allocation is unique by PL (3). Otherwise there are boundedly many choices by specifying a positive side and order. Subdivide by these allocations at bounded cost. This gives the input for the next step.

For $i=0$ only the fixed small primes remain, and the caps give bounded ratio height by PL (4) and (15). Bounded degree then gives boundedly many ratios to a representative. This finishes the no-reduction case.

For $i>0$ instead use (17) and (4) to give height $\le U_i^\xi$ for every remaining ratio. The argument of §4 gives (9) for each nonreal one. In a part with only real ratios there are at most two distinct values. Otherwise take a representative and compare to every displacement with nonreal ratio to it. Each of these comparisons is in $\mathcal R$ of §5 and carries over by (12) to nonzero projected values in the lower masks. Their projected radii coincide, and distinct ratios to the representative give distinct projected values. The lower-rank multiplicity conclusion bounds their number uniformly. There are at most two further real ratios. This proves property 3 of the selection assertion and completes the induction.

In particular the order of choices is noncircular. The gap, sparse thresholds and hypothetical low-height comparison system are determined before constructing the lower masks. The lower induction uses only the fixed input density requirement and its own polynomial height bounds. The upper sieve lower constant relative to its product is uniform on reducing its exponent. The remaining exponent $\theta$ is fixed after selecting the Markov constant, and the fixed caps at omitted primes are chosen last. All uses of negligible relative losses are along the final subsequence.

Applying §2 to the algebraic reduction gives (1). As the product hypothesis persists at every fixed relative density, recursion gives the tree exponent, and [the graph assembly argument, §4](../pinned-604-additive-sets/extensions.md) gives the conjectured bridge exponent using its separate bridgeless input. Nothing here shows that arbitrary planar sets have the required product structure.

