# The sharp square-root correction with unequal mode counts

Use [the rigidity theorem](rigidity.md) and the [single-mode correction](constant.md). Fix $p\ge4$ floating probes and arbitrary positive integer mode counts $n_i$ at **all** terminals, including both leads. Write $c_{ij}=\min(n_i,n_j)$, $N_l=\#\{i:n_i\ge l\}$, and
$$
 C=\sum_{l\ge1}\lfloor N_l^2/4\rfloor .
$$

**Proposed theorem.** For reciprocal and arbitrary directional scattering the same expansion holds.
$$
 \frac{P_{\max}(\delta)}{K_*\delta^2}
 = C-\Gamma\sqrt\delta+o(\sqrt\delta),\qquad
 \Gamma=2\sqrt{\frac{3v_*}{2h}}\min_{(R,S)}
 \left(\sqrt h\,D(R,S)+\sqrt{h+1}\,D(S,R)\right).
 \tag{1}
$$
The minimum is over maximum cuts with the hot lead in $R$ and the cold lead in $S$. The two group problems below are finite dimensional with strictly positive attained minima. They require no temperature inputs. The same law holds in the one-prescribed-pole class with unrestricted multiplicity. We make no assertion about the error at a specified finite efficiency.

## 1. Only one pair can avoid spacing

Throughout, a maximum cut is required to separate the leads. Every such optimizer has weight $C$ by the [directional power law](../2026-12-19-directional-law/law.md). On each level $l$ its restriction to the terminals with at least $l$ modes must be as evenly split as possible. Indeed the cut weight is the sum of the crossing counts at these levels, each bounded by $\lfloor N_l^2/4\rfloor$. In particular the two full groups differ in size by at most one, with at least three terminals each.

In a group $R$ call a pair $i,j$ exceptional if
$$
                       n_i+n_j\le \min_{o\in S} n_o .
$$
At level $l=\min_{o\in S}n_o$ all of $S$ is still present. By balance at most $|R|-|S|+1$ members of $R$ are gone. Both members of any exceptional pair must be gone. Thus there is at most one such pair across the entire cut. It requires $|R|=|S|+1$ and consists of the only two terminals below this level. Each other terminal then has at least $n_i+n_j$ modes.

We claim all **other** same-group pairs must have their productive centers separated at a common opposite endpoint. Set
$$
     t=\frac{3v\delta}{2h(1-\delta)},\qquad
     w_*=w(v_*),\qquad
     H(y)=\sqrt{w_*/w(v_*+y)} .
$$
Along any sequence with bounded normalized loss divided by $\sqrt\delta$, rigidity gives $v\to v_*$ and, after subsequence extraction, a fixed maximum cut and bounded coefficients
$$
 x_i=v+\eta z+t(A_i+\eta B_i z),\qquad
 \eta=h\ \text{on }R,\quad \eta=h+1\ \text{on }S,                \tag{2}
$$
where $A_0=B_0=0$ at each group's own lead, labeled 0. Pass to convergent coefficients. Our claim is that the limits satisfy
$$
                 |A_i-A_j|\ge1 \quad\text{on nonexceptional pairs}. \tag{3}
$$

Choose $o$ on the opposite side with $n_o<n_i+n_j$, so $c_{io}+c_{jo}>n_o$. In the [occupation-level representation](../2026-12-19-directional-law/law.md) the effective pair currents are formed by integrating nonnegative transfers between high and low occupations at each level. Each transfer is bounded by its pair capacity, and the total at $o$ at each level is at most $n_o$. When the two occupation differences against $o$ have the same sign, their occupation intervals are nested. Consequently the sum of the two deficits from full pair capacity is bounded below by
$$
 \begin{aligned}
 &c_{io}|f_i-f_o|+c_{jo}|f_j-f_o|-|j_{io}|-|j_{jo}|\\
 &\qquad\ge(c_{io}+c_{jo}-n_o)\min(|f_i-f_o|,|f_j-f_o|).
 \end{aligned}
$$
This uses level capacities only on the common portion. The crossing separation in $z$ is $t|A_i-A_j|+O(t^2)$ with the current coefficients. If the limiting difference were less than one, a common interior part of the two productive bands of length comparable to $t$ would have both gaps of the same sign and of order $t$. The displayed estimate contradicts the $o(t^2)$ missing current there from Section 2 of the rigidity proof. This proves (3).

## 2. A weighted finite problem

Define $D(R,S)$ on group $R$ with own lead 0. Use real $A,B$ anchored at zero and satisfying (3). Put
$$
 d_i=-\sum_{o\in S} c_{io}\quad(i\ne0),\qquad d_0=-\sum_{i\ne0}d_i .
$$
Use antisymmetric signed particle and moment variables $q_{ij},u_{ij}$ within $R$, subject to
$$
                       \sum_j q_{ij}=d_i,\qquad \sum_j u_{ij}=0.
 \tag{4}
$$
Minimize the sum of the following costs over unordered internal pairs.

* If $B_i\ne B_j$, let $Y_{ij}=-(A_j-A_i)/(B_j-B_i)$ and require $u_{ij}=Y_{ij}q_{ij}$. The cost is
$$
                 \sqrt{\frac{|B_j-B_i|}{c_{ij}}}\,H(Y_{ij})|q_{ij}|^{3/2}.
 \tag{5}
$$
* If $B_i=B_j$ and $A_i\ne A_j$, require $q_{ij}=u_{ij}=0$, at cost zero.
* If $A_i=A_j$ and $B_i=B_j$, allow arbitrary $q_{ij},u_{ij}$ at cost zero. This is possible only on the exceptional pair. These variables represent a relaxation at coincident limiting states. Section 4 proves that it does not lower the answer.

Each edge has $(A_j-A_i)q_{ij}+(B_j-B_i)u_{ij}=0$. Summation gives $A^\top d=0$.

For existence choose distinct separated offsets of weighted mean zero $A^\top d=0$. For instance give all but the last probe distinct positive offsets, then solve for the last negative offset, rescaling to give all gaps greater than one. Choose distinct slopes $B$ so that $X=(\mathbf1,A,B)$ has full column rank. As in [the group calculation](constant.md), take a symmetric matrix $L$ satisfying
$$
                  L\mathbf1=0,\qquad LA=0,\qquad LB=d.           \tag{6}
$$
It exists by symmetry of $X^\top(0,0,d)$. The off-diagonal formula $q_{ij}=L_{ij}(B_j-B_i)$ gives feasibility.

To see compactness on a bounded cost set, first consider pairs with compulsory spacing. Their cost factors multiplying $|q_{ij}|^{3/2}$ are bounded below by $H(Y_{ij})/\sqrt{c_{ij}|Y_{ij}|}$ when the crossing exists. This bounds both $q_{ij}$ and $u_{ij}$ by exponential growth of $H$, forcing both to zero if $|Y_{ij}|\to\infty$. The two variables on the possible exceptional pair are then bounded by (4) at one endpoint. Select edges with $|q_{ij}|\ge 1/|R|^2$. They connect the whole group, since every nonempty set of probes excluding the lead has total demand of magnitude at least one. On a selected edge with finite crossing, bounded cost bounds $|B_j-B_i|$ and $|A_j-A_i|$ by fixed multiples of $H(Y_{ij})^{-2}$ and $|Y_{ij}|H(Y_{ij})^{-2}$ respectively. On a selected coincident edge the gaps are zero. Anchoring and connectivity bound all coefficients.

Take a convergent subsequence. If a slope gap tends to zero with a nonzero limiting offset gap, both incident variables on that pair must vanish by the preceding argument using that positive gap in place of unit spacing. At a coincident pair the relaxation is closed under limits and its zero cost gives lower semicontinuity. Thus the minimum is attained. It is positive because some probe is outside the exceptional pair, and (4) forces a nonzero flow on one of its compulsory edges.

## 3. Necessity of the cost

Integrate all currents and entropies in $dz$. Write $J$ for the hot particle current and $\Sigma_{\rm int}$ for the sum of the internal entropies in the common effective representation. By (2) and the same price $1-(x_j-x_i)/t$ on hot-to-cold pairs as in [the single-mode estimate](constant.md), we obtain
$$
       J/3\le Cw(v)t^2/6+O(t^3)-\Sigma_{\rm int}/t .
 \tag{7}
$$
Indeed the efficiency constraint is $\Sigma\le (2/3)tJ$ on total entropy, and the integral of the positive price times current on each productive pair is bounded by $c_{ij}w(v)t^2/6+O(t^3)$. Hence $\Sigma_{\rm int}=O(t^{7/2})$ in the regime of Section 1, by stationarity of $v^3w(v)$ at $v_*$ and the comparison in the single-mode proof.

In group $R$, normalize integrated pair currents by $w_* t^2/2$ and multiply normalized $z$ moments by $\eta$ to define $q,u$. In group $S$ reverse both signs as well. The limiting divergences are (4) by the productive current and moment estimates, and the lead follows by summing. For an internal pair with nonzero limiting slope gap set $b=\eta(B_j-B_i)$ and $Z=Y_{ij}/\eta$. Its logit difference is $tb(z-Z)$. The argument of (8) in the single-mode proof applies also if $Z\to0$. It gives bounded normalized currents and $u_{ij}-Y_{ij}q_{ij}\to0$. Its positive-part estimate acquires just a factor $c_{ij}$ on the right. Optimization therefore gives, with limiting data on the right,
$$
 \liminf\frac{\Sigma_{ij}}{t^{7/2}}\ge
        \frac{w_*}3\sqrt{\eta}\,
        \sqrt{\frac{|B_j-B_i|}{c_{ij}}}\ H(Y_{ij})|q_{ij}|^{3/2}.
$$

For a vanishing slope gap and a nonzero limiting offset gap the same escape estimate there gives both normalized quantities tending to zero. Fixed mode counts change its constants only. In the remaining case, with both limiting gaps zero, the two signed quantities on this sole exceptional pair stay bounded by the probe balances at a nonlead endpoint, because all other incident quantities and productive loads are bounded. No bound on the absolute current integral on that edge is needed. Its entropy is nonnegative. Passing to a common subsequence now yields feasible data and
$$
 \liminf\frac{\Sigma_{\rm int}}{t^{7/2}}\ge
    \frac{w_*}{3}\left(\sqrt h\,D(R,S)+\sqrt{h+1}\,D(S,R)\right).
$$
Insert this into (7), use $t/\delta\to3v_*/(2h)$ and
$$
 \frac{V w(v)t^2}{2g K_*\delta^2}
    =\frac{v^3w(v)}{v_*^3w_*(1-\delta)^2}\le1+O(\delta).
$$
This proves the lower bound on loss in (1).

## 4. Recovering ordinary separated data

Call data regular if all offsets are distinct with strict inequalities in (3), all slopes are distinct, all internal roots within the group are distinct and all flows are nonzero. We show that regular data can approach the minimum cost.

### Without coincident states

First suppose no two signatures $(A_i,B_i)$ coincide. Multiply both anchored vectors by a common factor slightly above one. Flows and roots are unchanged, all compulsory spacings become strict, and costs change continuously. Form $L$ as in (6) with off-diagonals $q_{ij}/(B_j-B_i)$ on nonparallel pairs and zero on parallel pairs. Set the diagonal to make row sums zero. Its properties follow from (4). In particular $\mathbf1,A,B$ are independent, since $A$ is nonconstant and $LB=d\ne0$.

Replace $B$ by $B+\epsilon A$ for a small generic scalar. This preserves (6) and makes all slopes distinct, because a pair with equal slopes had distinct offsets. Formerly parallel edges still have zero flow. Next perturb $A$ if needed to make all offsets distinct, keeping the anchor and $A^\top d=0$. The only possible equal offsets belong to the exceptional pair. Move a nonlead member and compensate at a probe outside the pair. Such a probe exists since this group has at least four terminals. Then perturb $B$ generically to separate all internal roots. At each step with distinct slopes the symmetric extension formula of [the single-mode proof](constant.md) makes an arbitrarily small correction of $L$ to restore (6). Explicitly for $X'=(\mathbf1,A',B')$ and $R'=(0,0,d)-LX'$ the matrix $(X')^\top R'$ is symmetric. Add
$$
              R' U+U^\top(R')^\top-U^\top((X')^\top R')U,\qquad
              U=((X')^\top X')^{-1}(X')^\top .
$$
This remains continuous near full column rank. All steps are taken after fixing the preceding perturbations, so no uniformity near the previously parallel edges is required.

When the group has at least four vertices, one may ensure all flows are nonzero by adding an arbitrarily small generic multiple of $ll^\top$ to $L$, where $X^\top l=0$ and every entry of $l$ is nonzero. Indeed deleting any one row leaves at least three rows and every triple is independent by root separation. The nullspace therefore lies in none of the coordinate hyperplanes. With three vertices each needs at least two edges, since its nonzero particle load and zero moment cannot be supplied by a single edge at a nonzero root.

### A coincident exceptional pair

Suppose the exceptional pair $i,j$ has coincident signatures. Merge the vertices, adding their $d$ entries and mode counts. If one is the lead, take it as the merged lead. For every other vertex $k$ the capacities add,
$$
                   c_{ij\ {\rm merged},k}=c_{ik}+c_{jk},
$$
since $n_k\ge n_i+n_j$. The same holds for all opposite vertices. Add the flows and moments to each $k$, dropping the exceptional pair's internal transfers. This is a feasible ordinary problem with compulsory spacing on every pair. Its cost is no higher, by
$$
 \frac{|q_1+q_2|^{3/2}}{\sqrt{c_1+c_2}}
 \le \frac{|q_1|^{3/2}}{\sqrt{c_1}}+\frac{|q_2|^{3/2}}{\sqrt{c_2}} .
$$
There remain at least three vertices. Apply the preceding regularization to this merged problem.

Now split the merged vertex back into $i,j$, at first keeping the merged signatures. Divide each incident flow and moment proportionally to $n_i,n_j$. This keeps each split moment sum zero and reproduces exactly the merged cost on those edges. Set the flow on $ij$ to supply the remaining particle imbalance at $i$ and choose its formal root zero. This works even when the split includes the lead, in which case the imbalance need not be zero.

To justify the limit, let the slope difference of the split pair be $\epsilon>0$ and its offset difference $\epsilon^2$ by moving the nonlead member, compensating the weighted offset sum at another probe outside the pair. The root tends to zero. On all other pairs the roots vary continuously near their merged values. We claim the linear map
$$
            q\longmapsto\left(\sum_j q_{ij},\sum_j Y_{ij}q_{ij}\right)_i
$$
has rank $2|R|-3$ already at the split limit with the formal root. On merging output coordinates again its image has dimension $2(|R|-1)-3$, since all merged flows can be supplied and the merged problem has full rank modulo the three compatibility constraints. Indeed these are the zero sums of the two output vectors and the single relation obtained by pairing them with $A,B$. The symmetric extension formula above proves sufficiency by replacing the two target columns in (6) with minus the moment divergence and the particle divergence.

Two additional independent output directions disappear on merging. For each of two outside vertices $k$, increase the flow from $i$ to $k$ and decrease that from $j$ to $k$ by the same amount. This changes only the split vertices' outputs, with opposite vectors proportional to $(1,Y_{ik})$. The two roots are distinct by merged regularity. This proves the rank claim. The same three compatibility constraints hold throughout the perturbation and the rank persists by a fixed minor. The required output $(d,0)$ satisfies them, so a correction of the currents tending to zero restores it exactly. The exceptional edge now costs $O(\sqrt\epsilon)$ since its current stays bounded. On all other edges the costs converge by continuity. There are no longer any coincident signatures. Applying the first part of Section 4 completes the regularization.

## 5. Realization and the upper bound on loss

Take regular data for both groups of a minimizing cut with costs arbitrarily close to their minima. Let $D'$ be the corresponding $\sqrt h$ and $\sqrt{h+1}$ weighted sum of costs. Use (2) at $v=v_*$. On every productive pair exchange $c_{ij}$ modes on the interval of width $t(1-\alpha\sqrt t)$ to the right of the crossing, with $\alpha>D'/C$.

At a common endpoint $o$ the bands are disjoint by strict spacing unless they correspond to the one exceptional pair $i,j$ in the opposite group. Those two bands may overlap, but then $c_{io}+c_{jo}=n_i+n_j\le n_o$. At each endpoint assign disjoint sets of available modes to all active edges and pair the two ends of each edge by transpositions. This can be done separately on each of finitely many energy intervals.

On an internal pair put $b=\eta(B_j-B_i)$, $Z=Y_{ij}/\eta$, and set $I_{ij}=(w_*/2)q_{ij}$ in $R$ and $I_{ij}=-(w_*/2)q_{ij}$ in $S$. Exchange $c_{ij}$ modes on a band of width $l_{ij}\sqrt t$ adjacent to $Z$, on the side with $b(z-Z)$ of the sign of $I_{ij}$. Start at
$$
                l_{ij}=\sqrt{\frac{2|I_{ij}|}
                      {c_{ij}|b|w(v_*+\eta Z)}} .
$$
These bands avoid zero and one another inside each group for sufficiently small $t$.

Apply the exact-balance argument of [the single-mode proof](constant.md), using $\sqrt t$ as parameter. At zero the internal currents realize (4) in the displayed units. The leading productive currents are $c_{ij} w_*/2$ in units of $t^2$ and their first moments vanish in those units. Internal widths have nonzero derivatives in their respective currents. With the two lead equations dropped, the internal width columns have rank $2|R|-3$ on side $R$ by the compatibility argument in Section 4. Varying one probe offset $A_i$ gives an additional independent column by differentiating the compatibility relation. Its pairing with $(A,B)$ is $-d_i\ne0$. The same applies on side $S$. The two groups decouple at zero. The implicit function theorem restores all balances with changes $O(\sqrt t)$ in the width factors and offsets. The possible overlap of two productive bands affects only mode assignments. Integrated currents are smooth sums over individual edges even when their endpoints pass each other.

The same interval integrals now give
$$
 \begin{aligned}
 J&=\tfrac12 w_* t^2(C-2\alpha C\sqrt t+O(t)),\\
 \Sigma&=\tfrac13 w_* t^3(C+(D'-3\alpha C)\sqrt t+O(t)).
 \end{aligned}
$$
In particular the entropy on an internal band has leading term $c_{ij}b^2 w(v_*+\eta Z)l_{ij}^3 t^{7/2}/3$, yielding precisely (5) after substitution and normalization. The strict choice of $\alpha$ gives $\Sigma\le(2/3)tJ$. Take $\delta\downarrow0$ first, then $\alpha\downarrow D'/C$ and the two regular costs to their minima. This proves (1). The [prescribed-location theorem](../2026-12-19-prescribed/one.md) transfers the bound with a common fractional current reduction $o(\sqrt\delta)$ without changing the mode counts or efficiency.

When all counts equal $m$, every spacing is compulsory, $d$ is multiplied from the unit-load convention by $m|S|$, and every capacity is $m$. Therefore $D(R,S)=m|S|^{3/2}D_{|R|-1}$ in the notation of the single-mode theorem. Both the leading term and the correction scale linearly with $m$.

## 6. Four probes and a change of the optimizing cut

The temperature dependence in (1) is particularly simple. Apart from the common factor $2\sqrt{3v_*/2}$, the correction is the lower envelope of finitely many lines
$$
                    D(R,S)+\rho D(S,R),\qquad \rho=\sqrt{T_H/T_C}.
$$
This follows since $(h+1)/h=T_H/T_C$. The envelope is increasing, concave and piecewise linear in $\rho$. We now prove that it can have a corner at a physical temperature ratio.

With four probes the two groups both have size three and all spacings are compulsory. Within one group label the lead 0 and the probes 1,2. Write $d=(l+m,-l,-m)$ and $D_0=\max(l,m)$. By $A^\top d=0$ the offsets can be taken to be $(0,D_0/l,-D_0/m)$. Indeed reverse both $A,B$ in sign if needed to put $A_1>0$. The common numerator must be at least $D_0$ by spacing. Scaling both vectors down to equality preserves all roots and reduces cost. The balances force the three oriented edges $01,02,12$ to have particle and moment vectors
$$
                  q=(l+x,m-x,x),\qquad u=(s y,-s y,s y)
$$
for $s=\pm1$ and $y>0$. All three edges are necessary, since every vertex has a nonzero load and no single nonzero flow at a nonzero root can give zero moment. Thus $x\notin\{-l,0,m\}$. Conversely every such choice with $y>0$ is feasible by taking
$$
       B_1=-D_0(l+x)/(l s y),\qquad B_2=-D_0(m-x)/(m s y).
$$
Indeed $u_e/q_e$ then agrees with the root on every edge. It follows that $D(R,S)$ is the least value over the eight strips (four intervals in $x$ and two signs) of
$$
     \frac1{\sqrt y}\sum_e k_e q_e^2 H(s a_e y/q_e),
     \qquad a=(1,-1,1),
$$
where
$$
    k=\left(\sqrt{\frac{D_0}{l c_{01}}},\quad
             \sqrt{\frac{D_0}{m c_{02}}},\
             \sqrt{\frac{D_0(1/l+1/m)}{c_{12}}}\right).
$$

Each summand is strictly convex on each strip by the perspective calculation for (10) in [the single-mode proof](constant.md), taking its first argument there to be $-s a_e q_e$. A minimum is attained on each strip. In fact $H(\pm r)/\sqrt r$ has positive infimum for $r>0$, so bounded cost bounds all $q_e$ and hence $x$. At least one $q_e$ stays bounded away from zero because their first two entries sum to $l+m$. This keeps $y$ away from zero and infinity. No $q_e$ can then approach zero by exponential growth of $H$. The minimizer on each strip is therefore unique.

Take lead counts 5 and 6 (hot and cold respectively) and four probe counts $3,4,9,12$. The maximum cut value is 42. Each maximizing hot side contains the hot lead, one of $3,4$, and one of $9,12$. The choice between $9,12$ leaves both group problems unchanged. Denote the hot and cold costs by $H_b,C_b$ when the hot side uses $b\in\{3,4\}$. The values rounded to ten decimal places are

| $b$ | $H_b$ | $C_b$ |
|---:|---:|---:|
| 3 | 60.1313149033 | 50.9059688840 |
| 4 | 57.5083023824 | 53.0623058841 |

The [exact checker](switch.py) certifies both pairs by outward interval arithmetic, using three supporting planes per strip as in the [unit checker](four.py). Its [input](switch-data.txt) supplies only trial centers. The checker tests strip membership, recomputes values and gradients, verifies that the gradients surround zero, and covers all strips and all maximizing cuts. Run it with Python 3.11 or later and assertions enabled, from the directory containing both scripts. The unit checker also runs on import. See the [replay output](switch.txt).

~~~sh
python3 switch.py
~~~

Consequently the critical temperature ratio is certified by
$$
 1.479678820495040699 <
 \left(\frac{H_3-H_4}{C_4-C_3}\right)^2 <
 1.479678820495040700 .
$$
Below the switch the hot side must take the four-mode probe to minimize the correction. Above it the hot side must take the three-mode probe. At equality the two choices tie to this order. This is a statement about the asymptotically optimal partition. It does not locate a transition at any specified nonzero efficiency gap.

This is an AI-assisted research proposal for independent review.
