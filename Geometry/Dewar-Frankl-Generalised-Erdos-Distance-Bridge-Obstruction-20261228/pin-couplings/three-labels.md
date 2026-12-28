# Arbitrary residue patterns at bounded split exponents

**28 December 2026 · Proposed proof for independent review**

[Grid guide](README.md) · [Moving cosets](prime-square.md) · [Signed differences](drift.md) · [Checks](check_three_labels.py) · [Output](three-labels-results.txt)

## 1. Claim and strategy

Fix $0<\epsilon,\delta<1$ and an integer $K\ge1$. Take $1\le Q\le m^{1-\epsilon}$ with
$$
                       v_p(Q)\le K\quad(p\equiv1\bmod4).
$$
Let $S$ be **any** nonempty subset of $\mathbb Z[i]/Q\mathbb Z[i]$. Let $P$ have size $n\ge2$ and relative density at least $\delta$ among the Gaussian integers of $[0,m)^2$ reducing into $S$. For $D_x(P)$ counting distinct positive distances from $x$ to $P$, we propose
$$
                    \sum_{x\in P}D_x(P)
                        \gg_{\epsilon,\delta,K}n^2/\sqrt{\log(2n)}.          \tag{1}
$$
In particular no probability, fiber size or variation hypothesis is imposed, and the nonsplit exponents, including at 2, are unrestricted. The general planar [Erdős problem 604](https://www.erdosproblems.com/604) remains open here.

Use [Moving cosets](prime-square.md) (MC), [Drift](drift.md) (D) and their dependencies as internal proof candidates. MC reduces (1) to the fixed case with large variation. The two-label Euler estimate in [First-digit fibers §3](fibers.md) can lose a whole factor $p$ when an order changes by one inside a moving cell. We give an argument using only **one fixed label at a time**. All three choices of which label to fix matter.

In brief, we bound a sum of comparisons of two arms at the same pin and length. We need good estimates on a positive fraction of comparisons in each group. If the cheap comparisons have too little weight, there are arbitrarily large finite families in which **every** pair has to be expensive by our estimates. We show this is impossible. One case uses an inequality for the distribution of the orders in such a family. The other uses the cost of prescribing additional denominator primes visible on a sparse list.

## 2. Preparations in the fixed case

Follow MC §§1–5, revealing primes in decreasing order. In making the exceptional scale selection allow cuts at every depth on **either** side. This only increases the number of kinds by a constant factor. The shared cut argument in MC §5 uses a positive order of $1-u$ on the cut side and works on either side. The small variation proof still uses the first side.

In the fixed case $Y=H$ orient the arms from the common reference selection by MC (9), using parameter $\lambda>0$ small. Thus for a retained arm $x,y$ we have a common label $w$ and
$$
   R_*(x,w),R_*(y,w)\le9R_*(x,y),\qquad \lambda R_*(x,y)\ll D_y
$$
where $D_y$ without argument denotes the maximum of the two signed sums in MC §6. In particular for $A_0=\lambda^{-4}$, define at primes in $\mathcal P$ above $H$
$$
   v_y=\max(0,t_{y1}-t_{x1},t_{y2}-t_{x2}),\qquad
   e_y=\max(0,t_{x1}-t_{y1},t_{x2}-t_{y2}).
$$
These local quantities depend on $p$, suppressed here. Define $V_y,E_y$ as their respective sums counting values at least $A_0$, with
$$
                V_y,E_y\le(1+O(\lambda))D_y .                              \tag{2}
$$

Take $H$ fixed sufficiently large after $\lambda$, with $\log H\ge\lambda^{-10}$. Let $\ell_p=\log p$. For each $s=x,y,z$ write
$$
      j_s(p)=\psi(\|t_s(p)-t_w(p)\|_\infty),\qquad J_s=\sum_{p\in\mathcal P} j_s(p).
$$
Its list consists of $p\in\mathcal P$ above $H$ with $j_s(p)\ge\lambda^{-2}$. Thus $J_x+J_y\ll D_y/\lambda$ and the combined list length is $O(\lambda D_y)$. Use the same conditions for $x,z$. Each list depends only on its own label. We need no pruning from full-coordinate agreements.

### Sparse lists for detecting a change

For each dyadic $U\ge H$ use the predetermined ball around $w$ of $R_*$ radius $U^{0.04}$ intersected with $T_0$ as in MC §4. For $p\in[U,2U)$ call a residue at some depth $1,\ldots,k$ on either side rare if its mass inside this set, under $\mu$ without renormalizing, is below $U^{-0.04}$. Otherwise call it common. Exclude the exceptional primes for this ball, fewer than $U^{0.8}$. On any remaining prime the complement of a common residue in this set has mass below $U^{-0.04}$.

For a label $s$ form a second list including these exceptional primes in every interval. Also include a remaining prime if $s$ is in this set but outside a common residue at any side and depth. There is at most one common residue per side and depth at a nonexceptional prime, since two would each witness a cut. The expected size in the interval is $O_K(U^{0.96})$. Delete arms with an endpoint having more than $U^{0.98}$ entries in some interval. The row bounds on $\Lambda$ and dyadic summation make the loss arbitrarily small as $H$ grows.

In addition, prune an arm $x,y$ by requiring
$$
        \sum_p \ell_p\,1_{\mathcal A_p(x,y)}
                          \le\lambda^3(1+J_y).                            \tag{3}
$$
Here $\mathcal A_p$ requires $y$ to list $p$ on its **first** list and both labels to be in the indicated set and agree in some rare residue. To justify (3), weight each event by $\ell_p/(1+J_y)$ and integrate against $\Lambda$. Dominate $\mathcal K$ by a factor $(\log(2U))^{O(1)}$ times its product on primes above $U^{120}$, using $K_p\le (1-1/p)^{-1}$. This latter product differs from averaging in operator norm by $O_K(U^{-4})$ by the proof of MC (6), or is identically one. It uses the very same histories.

For one prime, side and depth, sum over the rare residue rectangles. The operator error including the weight costs $O_K(\ell_p U^{-4})$ by Cauchy–Schwarz since the two families of sets are each disjoint and the extra weight depends only on $y$. Under independent labels fix $y$. Agreement costs at most $U^{-0.04}$, and on the first list the weights sum to at most $\lambda^2\log(2U)$ in this interval. Summing the bounds over intervals, including the logarithmic factors, gives arbitrarily small expectation at fixed $\lambda$. This proves the claim by Markov. All these deletions occur after $w$ is fixed, costing arbitrarily little of the order of starting weight by the full-box upper sieve. Keep the reserve $\gg\Omega n^2$ and use the grouping and deletions in MC §4.

## 3. Three bounds

Take two distinct surviving arms $x,y$ and $x,z$ of an originally large group. As in MC put $z=x+u(y-x)$ with reduced Gaussian rotation $u=\alpha/\beta$, $q=N\beta$. Units are covered directly. Write $D=D_y+D_z$. In this section $U_*$ denotes the dyadic lower endpoint for the largest prime of $q$, with all ranges through $H$ combined using $U_*=H$. After MC §5 we need only
$$
             D\gg\lambda\log(2U_*)\qquad\text{or}\qquad U_*=H.
$$
For bounded $D,U_*$ use MC (7). As in D (11), we seek estimates in units of $\Omega n^2$ with a prefactor $O_\lambda((1+\log(2U_*))^{O_\lambda(1)})$ times an exponential. Implicit constants can also depend on $\epsilon,\delta,K$. We work toward decay at rate $\lambda D$ for some sufficiently small fixed $\lambda$. In testing simultaneous failure of the estimates take $\lambda\to0$ and $D$ arbitrarily large in terms of the parameters. Errors written $o(D)$ are in this convention. Section 4 specifies the bins used to test the estimates.

### Local exponents

All the following sums over changes are at $p^r\Vert q$ above $H$, so $r\le k\le K$. Put $R_p=r\ell_p$. Call a change active if at least one of $v_y,e_y,v_z,e_z$ is at least $A_0$. Use
$$
                    M_0=\sum_{\rm active}R_p.
$$
For a moment suppress $p$. Write $i,i'$ for the expanding and contracting sides. On an active change let
$$
            (a,b)= (t_{yi}-t_{xi},t_{yi'}-t_{xi'}),\qquad
            (c,d)= (t_{zi}-t_{xi},t_{zi'}-t_{xi'}).
$$
Define
$$
 \begin{aligned}
    Y_p&=\min(R_p,b,R_p+a),           & Z_p&=\min(R_p,c,R_p+d),\\
    X_{p,1}&=\min(R_p,c-a,2R_p+d-b), & X_{p,2}&=\min(R_p,b-d,2R_p+a-c),\\
    X_p&=(X_{p,1}+X_{p,2})/2 .
 \end{aligned}                                                             \tag{4}
$$
Let $G_y,G_z,G_x$ be the sums of $Y_p,Z_p,X_p$ respectively. Each is at most $M_0$. Also $G_y\le V_y+O(A_0 M_0/\log H)$ and $G_z$ satisfies the reverse bound. Even without a bound on $M_0$, each $|G_s|\ll D$. Indeed each absolute summand is bounded by a constant times the largest local change of score, charged by (2).

Let $E_{c,y}$ be the sum of thresholded $e_y$ at changes, and let
$$
     T_y=\sum_{p\ \mathrm{singular},\ e_y\ge A_0}\min(e_y,s_p\ell_p).
$$
As in [First-digit fibers §4](fibers.md), singular means an unchanged $p\in\mathcal P$ above $H$ with $s_p$, the common order of $1-u$ on both sides, positive. Define the analogous sums for $z$. We have
$$
  E_{c,s}+T_s\le E_s,\qquad
  \log q\ge P_0-\log4,\qquad P_0=\max(M_0,2T_y,2T_z)                         \tag{5}
$$
since $N(\beta-\alpha)\le4q$.

### Counting from a single label

Let $B_s$ be the sum of $R_p$ over active changes on the first list of label $s$. Let $F_s$ sum the larger of the two local contributions to $T_y,T_z$ on that list. Use the further cap $k\ell_p$ on each local contribution in $T_y,T_z,F_s$ throughout. This costs at most $O(1)$ per contributing prime by MC (3). The list specifications are signed powers through $K$ for denominator primes and congruences $u=1\bmod p^j$ for singular primes. For the latter round up local contributions to multiples of $\ell_p$. Then
$$
        F_x+F_y\ge T_y,\qquad F_x+F_z\ge T_z,\qquad
                             B_x+B_y+B_z\ge M_0.                           \tag{6}
$$
Indeed any difference in scores of size at least $A_0$ requires one of the labels on its first list by the triangle inequality.

We use the spacing bound D (19) with these lists. For each fixed label and specification, the sum over rotations of
$$
              C_\lambda^{\omega(q)+\omega(N(\beta-\alpha))}/q
$$
costs, apart from the logarithmic prefactor, at most $\exp(-\min(P_0,B_s+F_s)+o(D))$ when $M_0=O(D)$. The number of specifications is $\exp(O_K(\lambda D))$. This uses only (5), the prime range and the specified divisibilities, and applies also to additional specified signed powers below. If $M_0>100D$ choose a label with $B_s>30D$. Use just lower bounds $30D$ for $\log q,B_s$ in the same estimate. This suffices for decay since $|G_s|\le 4(1+O(\lambda))D$ by charging each active prime to its largest variation in (2), using (4).

We obtain three exponents, for $M_0\le100D$,
$$
 \begin{aligned}
        &G_x-\min(P_0,B_x+F_x),\\
        &G_z-D_z+E_{c,z}+T_z-\min(P_0,B_y+F_y),\\
        &G_y-D_y+E_{c,y}+T_y-\min(P_0,B_z+F_z),                           \tag{7}
 \end{aligned}
$$
each up to $o(D)$. To see this use the integral of MC §4 in both directions. At active changes apply MC §6 with precisely (4), accounting for $G_z$ with $y$ fixed and $G_y$ with $z$ fixed. With $x$ fixed take the geometric mean of the two final bounds from the two directions. Inactive changes cost $O_K(e^{2A_0})p^{-r}$ by the same local estimates since all score differences there are small. The decision to include a local exponent can depend on the current symbols, by bounding the two contributions separately. These costs are within the allowed weights, as are normalizations. At primes through $H$ use bounded exponent and the lift argument of MC, or just $p^{-r}$ outside $Q$.

With $y$ fixed use the signed estimate MC (11) on unchanged nonsingular primes with the parameter attaining $D_z$. On singular primes insert the ratio above the singularity as in MC §6, losing at most $T_z$ plus $O_K(A_0+1)$ per prime. The sum omitted at changes is bounded above by $E_{c,z}$ plus the same error per prime. This gives the second exponent by (5) and D (19) before averaging the fixed input, as in D §6. Reverse for the third. With $x$ fixed we need just the row bounds at unchanged primes. This proves (7) and justifies also the estimate for $M_0>100D$ above by omitting all signed estimates on unchanged primes.

### More primes than the first list sees

With $s=y$ or $z$ fixed take additional active powers outside its first list, at primes either on its second list or at most $(2+D)^{100}$. Let $L_s^*$ denote the total log weight of these powers, **using all that qualify**. We may replace $\min(P_0,B_s+F_s)$ in the corresponding exponent of (7) by
$$
        \min(P_0,B_s+F_s+L_s^*)-(1-\sigma)L_s^*,
                         \qquad \sigma=1/1000.                            \tag{8}
$$
Indeed for a unit interval of $D$ use its upper endpoint in the size cutoff. Sum the costs of specifying these extra signed powers at that label using
$$
    \prod_p\left(1+2\sum_{r=1}^K p^{-r(1-\sigma)}\right)=\exp(o(D))
$$
over the available primes. Through the size cutoff the log is $O_K((2+D)^{100\sigma})$ even by summing over integers. Above it use at most $U^{0.98}$ choices on each dyadic interval by §2. Restoring the weight in a unit bin of $L_s^*$ gives (8). The spacing estimate per specification remains unchanged.

## 4. What simultaneous failure means

Bin $D,D_y,D_z,M_0,G_s,B_s,F_s,V_s,E_s,E_{c,s},T_s,L_s^*$ as applicable in unit intervals, splitting by the two maximizing parameters in MC §6. For the geometric mean also bin the two sums making up $G_x$. Once $M_0\le100D$ all these totals are $O_K(D+1)$. The preliminary larger case needs only bins for $D$ and a choice of label, using the uniform upper bound on $G_s$ given above. Restrictions are indicators on the original paths, so binning does not condition the transition laws. We can use any of (7)–(8) on each bin. Thus if none of the bounds gives decay at rate $\lambda D$ along the limiting sequence, all the displayed exponents must be at least $-o(D)$. Call such comparisons slow, with the rate and bins understood.

For a sequence of slow comparisons, $M_0\gg D$. Indeed $G_y,G_z\le M_0$, while $E_{c,y}+E_{c,z}\ll_K M_0$ by the score bound MC (3). From (7) and (5) we get $D_y\le O_K(M_0)+T_y-\min(P_0,B_z+F_z)+o(D)$ and its reverse. If $M_0=o(D)$, (7) for $x$ and (6) first imply $F_x=o(D)$ when $P_0\gg D$. Thus $F_z\ge T_z-o(D)$ and $F_y\ge T_y-o(D)$. Adding the endpoint bounds contradicts $D_y+D_z=D$. If $P_0=o(D)$ the contradiction is immediate.

In the limits of slow comparisons we divide by $D$ and pass to subsequences, retaining the same names. We will also use limits with a common divisor for finitely many comparisons. Here are details of this convention.

* At active primes normalize local scores and differences by $\ell_p$. These lie in a fixed compact interval by MC (3). Record list indicators, the reference scores, and first-side orders between zero and $K$. The gap between the orders equals $r$ at changes. In (4) after this normalization $R_p$ is the positive integer $r$. Use mass $\ell_p/D$ per prime. Total mass is bounded. We may pass to weak limits of these finite measures, with discrete data kept as discrete coordinates.
* On the union of the active sets of any fixed number of comparisons, use the largest pair total $D$ for the common divisor. Record also which pairs are active. The union still has bounded normalized mass for a fixed family. Local score increases and decreases at these primes can be counted without thresholds, since the total error per arm after normalization is $O_{\rm family}(A_0/\log H)$. A nonzero limiting variation on a changed pair forces activity, and an unlisted label has limiting scores equal to the reference there.
* At a prime unchanged for a pair, if an endpoint with a nonzero score decrease differs from the reference, its decrease is charged to $E_s-E_{c,s}-T_s+F_s$ in the limit. Indeed outside singularities it contributes to $E_s-E_{c,s}$, and at a singularity its first list covers the subtracted summand in $T_s$. We will use the same assertion with the actual first-list indicator. All these inequalities can alternatively be passed to limits by recording the corresponding local charges as extra bounded coordinates.

At the endpoints the minima of (7) cannot be truncated at $P_0$ in the limit. For instance for $y$ this would give $G_z=M_0=P_0$ by (2), (5). Thus $Z_p=r$ almost everywhere on active changes, so $c\ge r$, $d\ge0$ and $E_{c,z}=0$. Then $M_0\le V_z\le D_z\le T_z\le M_0/2$, impossible.

We shall exclude arbitrarily large fixed families of arms with every distinct pair slow. We may assume one of the following alternatives holds for **every** pair, by the finite two-color Ramsey theorem applied before passing to limits.

1. The pin uses $B_x+F_x$ in (7).
2. The pin uses $P_0$ in (7).

Make the choice using the actual totals, breaking ties consistently. We use only families where every pair belongs to the large variation range and has arbitrarily large $D$ in terms of the parameters. For common normalization, inequalities for an individual pair remain valid with zero on both sides if its total is negligible, since all totals in (7) for this pair are bounded by a fixed multiple of its own $D$. In particular when the pin uses the first alternative, (7) uses untruncated sums even at the endpoints in that limit.

## 5. The case of untruncated sums

### A local inequality

Use units of $R_p$ on an active change, so in (4) replace $R_p$ by one. Write $X,Y,Z$ for the local values, with $X=(X_1+X_2)/2$. Put $v_y=\max(0,a,b)$, $e_y=\max(0,-a,-b)$ and similarly for $z$. We have
$$
       X+Y+Z+(e_y+e_z-v_y-v_z)/2\le
                          |\{(0,0),(a,b),(c,d)\}|-1.                      \tag{9}
$$
The right side is at most the number of labels listing the prime in our limits. Here are all equality cases with nonzero profiles, allowing reversal (interchange endpoints and sides).

* When all three profiles are distinct, $(a,b,c,d)=(-t,1-t,1-t,-t)$ with $0\le t\le1$.
* When both endpoints agree in profile and differ from the pin, $a=b=c=d=1$.
* When only $y$ differs from the pin, $(a,b)=(-t,h)$ with $0\le t,h\le1$, $t+h\ge1$.

Indeed let $m_y=a+b+e_y-v_y$ be the median of $0,a,b$, and define $m_z$ similarly. With $L$ the left side of (9),
$$
  4-2L=(c-a-X_1)+(b-d-X_2)
          +2(1+a-Y)-m_y+2(1+d-Z)-m_z .
$$
Use $m_y\le a_+\le1+a-Y$ and $m_z\le d_+\le1+d-Z$. Equality forces $a,d\le0$, both medians zero, $X_1=c-a,X_2=b-d$, $Y=1+a,Z=1+d$. Then $1+a\le b\le1+d$ and $1+d\le c\le1+a$, giving exactly the first segment.

For equal endpoints $X=0$, $Y,Z\le\min(v_y,1-e_y)$, proving (9). Equality requires $Y=Z=v_y=1-e_y$, forcing $a=b=1$. For $c=d=0$, use $Z=0$ and $2X\le b-a$, so $L\le Y-a+m_y/2\le1$. Equality requires $a\le0$, $m_y=0$, $Y=1+a$ and $X_1=-a,X_2=b$. This gives the third case. The all-zero case is immediate.

### Consequences for slow comparisons

Work in the limits of §4. Let $V_{c,s}$ be the sum of the increases on active changes. Add (7) and apply (9), charging each listed prime to $B_s$. With $E_c=E_{c,y}+E_{c,z}$, $V_c=V_{c,y}+V_{c,z}$ and $T=T_y+T_z$, we obtain
$$
            0\le (V_c+E_c)/2-D+T-(F_x+F_y+F_z)
                   \le (V_c+E_c+T)/2-D\le0 .                             \tag{10}
$$
Here use (6), $V_c\le D$ and $E_c+T\le D$. Hence all inequalities are equalities. In particular all positive increases counted in (2) occur on changes, and almost every active prime is in one of the nonzero cases of (9) with **exactly** the required number of listed labels. Indeed a zero limiting profile on an active prime would still require at least one listed label by (6), making the charge strict.

Take any fixed number $N$ of arms in such a family. At each prime in the limiting union of active sets, there is at most one arm with positive increase at each first-side order, since equal orders mean no change. Thus at most $K+1$ arms have positive increase. Summing the smaller increase over unordered pairs and integrating gives at most $K\sum_y V_y$ in the common normalization. But the sum of $D_y+D_z$ is $(N-1)\sum_y D_y$.

Consequently arbitrarily large such families would give a sequence of individual slow pairs with normalized sum of smaller increases on changes tending to zero. For instance pick a pair of positive limiting total with ratio at most $K/(N-1)$ and approximate from the original sequence, then let $N$ grow. Use the single-pair limits with $D=1$. The equal-endpoint case of (9) has disappeared, and on the triple segment only $t=1$ can remain. There $Y=Z=0$ and at least one endpoint lists the prime. In the third case $Y=1-t$, $Z=0$ and only $y$ lists. Thus $G_y+G_z\le B_y+B_z$, with strict loss for triple primes and for $t>0$ in the third case. The endpoint bounds of (7) force equality. We are left with just
$$
             (0,1,0,0),\qquad (0,0,1,0)                                   \tag{11}
$$
in units of $R_p$. The two kinds have the same total weight $1/2$ each since $V_c=1$ and the endpoint bounds compare each weight to the other. Also $F_y=F_z=0$ by (10), (6). In particular $M_0=1$, $B_y=B_z=1/2$ and $P_0\ge1$.

### The extra saving on (11)

In the first case of (11) the listed endpoint $y$ agrees with $x$ to greater depth on $i$ than $z$ does. We claim the smaller depth is below $k$ except for negligible weight. If $i$ is the first side this is automatic. If $i$ is the second side, the first-side order of $x,y$ is strictly smaller than that of $x,z$, hence below $k$. Test 2 on $x,y$ forces the second order at most $k$. Test 1 would put $x,y$ on the same first-side core cell, with first-side scores differing by $O_K(p^{-1/100})$ by MC §3. This is incompatible with $b/R_p\to1$. This reasoning holds already for $b/R_p>1/2$.

Consider the residue on $i$ at depth one greater than that smaller order. Thus $x,y$ agree there and $z$ misses. Before taking limits, if $p>(2+D)^{100}$, all three are in the predetermined set of §2 since $J_s\ll D/\lambda$, $D$ is sufficiently large and $U^{0.04}\gg D^4$. If the prime is exceptional it belongs to the second list of $z$. Otherwise either the agreeing residue is rare or $z$ is again on that list. The rare alternative costs total weight at most $K\lambda^3(1+J_y)=o(D)$ by (3). The smaller primes are already included by size in (8).

It follows that $L_z^*=1/2$ in the limit, since $z$ does not list the first kind and does list the second kind in (11). All the tests just used hold on a neighborhood of the relevant limiting data with discrete indicators fixed, so the conclusion also follows by discarding weight tending to zero before passing to the limit. Formula (8) now improves the third bound in (7) by $\sigma/2$ in the limit, a contradiction.

## 6. When the pin bound is truncated

For each pair with the pin using $P_0$, in the limit
$$
                        G_x=M_0=P_0 .
$$
Thus on each active change $X_1=X_2=r$ in units of $\ell_p$, or
$$
                    c=a+r,\qquad b=d+r .                                  \tag{12}
$$
In particular $Y_p=Z_p=g=r-\max(0,-a,-d)$ in these units. Also
$$
                  e_y+e_z\le 2(r-g),\qquad g\le\min(v_y,v_z).              \tag{13}
$$
At least one of $y,z$ lists each such prime. Let $J$ denote total weight $r$ on active primes where **both** list, and let $G=G_y=G_z$. Note that $J$ without subscript is unrelated to $J_s$ from §2.

We will use one additional exponent for the pin. Replace $G_x$ in (7) by
$$
    \max\left(\sum X_{p,1},\sum X_{p,2}\right)
       -\sum_{\substack{p\in\mathcal P,\ p>H\\p\nmid q}}\Psi(t_y-t_z),       \tag{14}
$$
using $\Psi$ from D (2). Indeed at every unchanged level, including singular ones, with $x$ fixed the map $y\mapsto z$ is a permutation on each side preserving the tree. Thus MC (5) applies to the exponential of $L_{1/2}(t_y-t_z)$ from MC §6. Split the bin in two according to which direction has the larger signed sum on these levels and use **only that direction** in the integral, with its own input kernel. The larger sum is at least the sum of $\Psi$. Bin this last sum too, which costs polynomially many bins since it is $O(R_*(x,y)+R_*(x,z))=O(D/\lambda)$. We retain the original bounds for each part of the split. Hence in the truncated case (14) forces identical limiting endpoint profiles on unchanged levels in the union of active sets. Indeed $\Psi$ controls the maximum absolute difference above one, and the error from one per prime is negligible.

### An inequality for the orders

At a prime in the limiting union of active sets, index the arms by the order on side one. This takes values $0,\ldots,K$. Each occupied order now has a unique relative score vector (endpoint minus pin) by (14). Across distinct orders the vectors differ by (12), with the higher order having lower first score by the gap, and higher second score by the same gap. To see that no inactive comparison interferes, such a pair at different orders would have to have both relative vectors zero. Comparing both to an arm with nonzero relative vector gives a contradiction by (12) and uniqueness at a single order. Such an arm exists by activity and (12).

The relative vectors therefore have the form
$$
                       (u-\xi,u+\xi)
$$
for fixed $u$ and variable $\xi$ with gaps equal to the order gaps. In this paragraph $u$ is a real number unrelated to the rotation. Call an order unlisted if its vector agrees with the reference minus pin in the limit. There is at most one such order. All arms at the other orders really list the prime. When computing $J$ and the charge on unchanged primes below, we can reduce to these required listings. Both $J$ and the repeated-state charge can only decrease under this replacement, so the bounds in (16) below still hold.

Consider any probability distribution on such states, with $v=(u+|\xi|)_+$ and $e=(|\xi|-u)_+$. For two independent states put $r=|\xi-\xi'|$ and let $j$ equal $r$ if both are listed, zero otherwise. For distinct states put
$$
           g=\min(r,u+\max(\xi,\xi'),u-\min(\xi,\xi')),
$$
and for equal ones put $g=0$. These give (12)–(13) when applied to the orders. We claim
$$
                            \mathbb E(2g-3j/2)\le\mathbb E v .              \tag{15}
$$

Here is a proof with the equality information needed later. If all states are listed, use $2g-3r/2\le\min(v,v')/2$ on distinct pairs, from $g\le\min(r,v,v')$. If only the unlisted state occurs, (15) is immediate. Otherwise let its probability be $q_0$ and $h=1-q_0$. Write $v_0,\xi_0$ for its values. Use the conditional distribution on listed states to define
$$
        H_1=\mathbb E_{\rm list} v,\quad U_1=\mathbb E_{\rm list} g_{0i},
        \quad J_1=\mathbb E_{\rm list,list}(2g-3j/2).
$$
Then $U_1\le\min(H_1,v_0)$ and
$$
                 J_1\le\min(H_1/2,H_1+v_0-2U_1).
$$
Indeed for each listed state $i$,
$$
                  v_i+v_0-2g_{0i}\ge|\xi_i+\xi_0|,
$$
since $2g_{0i}\le2u+|\xi_i-\xi_0|-|\xi_i+\xi_0|$. For two listed states use $2g-3j/2\le|\xi_i-\xi_{i'}|/2$ and the triangle inequality to get the second bound.

Thus the desired difference is
$$
       q_0 v_0+h H_1-4q_0 h U_1-h^2 J_1 .
$$
For $v_0=0$ this is positive unless $H_1=U_1=J_1=0$. Otherwise divide all four values by $v_0$ and take $v_0=1$. Divide also by $h^2$ and write $z=q_0/h$. It suffices to check
$$
                z^2+(1+H_1-4U_1)z+\max(H_1/2,2U_1-1)\ge0 .
$$

If $U_1\le1/3$ the expression is positive for $z>0$. Otherwise use $H_1\ge U_1$. For $1/3<U_1\le2/3$, $(3U_1-1)^2<2U_1$. For $2/3<U_1\le1$, $(3U_1-1)^2\le4(2U_1-1)$ with equality only at one. This proves (15). Equality with $v_0>0$ requires $z=1$ and $H_1=U_1=v_0$ before scaling back. Thus every listed state of positive mass has $v_i=g_{0i}=v_0$ and $\xi_i=-\xi_0$. With $v_0=0$ equality requires every occupied listed state to have $g_{0i}=v_i=0$, and two distinct occupied listed states are impossible since their contribution to $J_1$ would be strictly negative.

In particular, when at least two states have positive mass, equality requires exactly two, one listed and one unlisted, with equal $v$ and $g=v$ on the distinct pair. For $v=0$ all probabilities on these two are possible only if $g=0$, which forces $\xi_i=-\xi_0$ and $|\xi_i|=-u$ by the formula for $g$ and $v=0$. Thus in both cases the common decrease is $e=r-v$ on the two states, where $r$ is their gap.

### Averaging over a large family

Return to the common normalization of §4 for a fixed family of $N$ arms, now rescaling to make the **mean** of $D_y+D_z$ over independently chosen arms one. This is possible since the maximum was one. We will let $N$ grow after taking these limits. Write $M,G,J$ for averages of $M_0,G,J$ and $V,E$ for averages of $V_y+V_z,E_y+E_z$. Contributions from changed primes are zero for a diagonal draw. Thus $V,E\le1$.

For a nondiagonal draw the last two exponents of (7), with (2), (5), (13), give
$$
 \begin{aligned}
  M_0+J&\le 2G,\\
  D_y+D_z
      &\le 2G-M_0-J+E_{c,y}+E_{c,z}+T_y+T_z
                \le 2M_0-J .                                             \tag{16}
 \end{aligned}
$$
Here each line refers to the values for that pair. Also the sum at unchanged primes of the decreases of endpoints which list those primes is at most $2G-M_0-J$ by §4, since $D_s\ge E_s$ and the endpoint exponents pay $F_y+F_z$ as well. This bound applies in particular to unchanged primes in the union of active sets where both orders are the same listed state.

The diagonal has mean contribution $1/N$ to the pair total. Averaging (16) and applying (15) at each prime with the empirical distribution of the $N$ arms gives
$$
         (1-1/N)/2\le M-J/2\le 2G-3J/2\le V/2\le1/2 .                    \tag{17}
$$
Thus in arbitrarily large families the integrated gap in (15) tends to zero, as does $2G-M-J$. The integrated expectation of the sum of both decreases on repeated listed states tends to zero as well, allowing at most $1/N$ from diagonal draws. Also the integrated expectation of
$$
                        2(r-g)-e-e'
$$
on **distinct states** tends to zero. This is the nonnegative slack of (13) in the last inequality of (16).

To make the limiting argument precise put $m_1=\mathbb E r$ at one prime. Its integral is $M$ and $M\ge(1-1/N)/2$. Its integral is bounded above uniformly in $N$, since (12) gives $r\le v+e+v'+e'$ on distinct states. Weight the prime measures by $m_1$, omitting $m_1=0$. Under these new bounded measures
$$
           \int \frac{\mathbb E(v+e)}{m_1}\le1 .
$$
The three nonnegative errors just described, divided locally by $m_1$, have integrals tending to zero.

Fix a large constant $C_0$ and restrict to $\mathbb E(v+e)\le C_0m_1$, discarding new mass at most $1/C_0$. On this restricted set, when all three divided errors tend to zero,
$$
                 \frac{\mathbb E(2g-r-j)}{m_1}\longrightarrow 1 .          \tag{18}
$$
Indeed pass to limits of the at most $K+1$ probabilities and the bounded state vectors, keeping their discrete orders and list statuses fixed. If $m_1$ stays positive, equality holds in (15). The repeated listed state must have zero decrease since it has positive probability. Thus the equality description gives two states with $g=r$ on a distinct pair and $j=0$, proving (18).

If $m_1\to0$, all but probability $\eta\to0$ lies on a single state, whose vector tends to zero by the restriction. Here $m_1\asymp_K\eta$. Every other state differs from it by at least one in opposite directions on the two sides by (12), so $\mathbb E v\gg_K\eta$. On pairs involving the principal state, $g$ is at most the vanishing $v$ of that state, and pairs of two other states cost $O_K(\eta^2)$ in expectation. Thus $\mathbb E(2g-3j/2)\le o(\eta)$, contradicting vanishing divided gap in (15).

The sequential assertion (18) is uniform as the divided errors go to zero, by the same subsequence argument. Its left side is bounded in absolute value by a constant depending only on $K$, since distinct orders have gap at least one. Markov and then $C_0\to\infty$ now give $2G-M-J=M+o(1)$, contradicting (17). This excludes arbitrarily large families also in the truncated case.

## 7. Returning to the groups

For completeness, the family argument yields a fixed positive fraction with the required estimates. For some sufficiently small fixed $\lambda$ and fixed choices of thresholds, in the graph on the surviving arms in each group, join pairs in the remaining large variation range with $D$ above a sufficiently large fixed threshold for which no bin estimate gives rate $\lambda D$. The clique numbers are bounded uniformly in the group and input. Otherwise we could take $\lambda\to0$ and thresholds tending to infinity as fast as needed with arbitrarily large such cliques, giving for each fixed size the families of §4. Ramsey and §§5–6 contradict this. All constants in the exponents tending to zero with $\lambda$ can be chosen before testing this failure, and all fixed rounding costs are absorbed by the threshold.

If the clique bound is $b$, at least $1/b$ of each squared group weight is on nonedges including the diagonal. Indeed normalize weights to probabilities. Moving all the mass of one of two nonadjacent vertices onto the other, choosing the better direction, does not decrease edge mass, so the maximum is attained on a clique where the assertion follows by Cauchy–Schwarz. This avoids any partition cost on diagonals.

Sum the decaying bin estimates as in D §7. There are polynomially many bins in $1+D$ per unit of $D$ and the prefactor is at most a power of $1+\log(2U_*)$. In the remaining range $D\gg\lambda\log(2U_*)$ unless $U_*=H$. Thus the sums converge at fixed parameters. The bounded range and small variation, diagonal, units and originally small groups were covered by MC and the upper sieve. This bounds the full sum of squared group weights by $O(\Omega n^2)$. The reserve and boundedly many groups per pin and length now give (1) by Cauchy–Schwarz.

## 8. Scope and checks

This removes the bounded-variation hypothesis of MC and handles arbitrary transitions including deterministic, moving and partly filled cells at every fixed depth bound. As the claim applies to positive fractions with the same ambient grid, the usual almost-all-pins and fixed tree consequences follow as in [Graph assembly](../pin-scales/graphs.md).

The argument is uniform at fixed $K$. Its constants in the score estimates, the sparse lists and the compactness argument for the orders need not stay bounded as $K$ grows. An immediate question is whether one can replace the bound on $K$ by an average condition or eliminate it. The other hypotheses, notably positive density on the permitted sites with $Q\le m^{1-\epsilon}$, also remain. This result would not prove (1) for arbitrary planar sets.

Run [the finite checks](check_three_labels.py) and compare to [the saved output](three-labels-results.txt), along with the checks in MC. They examine the local piecewise linear inequalities and equality cases and the distributional bound on orders. They provide no formal certificate for the limiting argument, the rotation integral or the sieve inputs.
