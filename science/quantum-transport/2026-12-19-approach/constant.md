# The sharp square-root loss for four or more probes

Use the notation and [necessary compactness](rigidity.md) of the rigidity theorem. All terminals have one mode. Fix $p\ge4$ probes. Put $N+M=p+2$, $2\le N-1\le M-1\le N$, and $C=NM$. Let $w_*=w(v_*)$ and set
$$
 H(y)=\sqrt{w_*/w(v_*+y)}
       =\cosh((v_*+y)/2)/\cosh(v_*/2).
$$

**Proposed theorem.** For either reciprocal or directional power suprema,
$$
 \frac{P(\delta)}{K_*\delta^2}
       = C-\Gamma\sqrt\delta+o(\sqrt\delta),                         \tag{1}
$$
where
$$
 \boxed{\displaystyle
 \Gamma=2\sqrt{\frac{3v_*}{2h}}\min_{(r,s)=(N,M),(M,N)}
 \left[ s^{3/2}\sqrt h\, D_{r-1}
       +r^{3/2}\sqrt{h+1}\, D_{s-1}\right].}                      \tag{2}
$$
The constants $D_n$ below are positive attained minima of finite-dimensional problems independent of temperatures. In particular $D_2=2.02125150543675611278\ldots$. At temperatures 2 and 1 with four probes, $C=9$ and $111.85868134498023<\Gamma<111.85868134498024$. The expansion alone does not give an error bound at a specified nonzero gap.

## The group problem

Take a lead 0 and $n\ge2$ probes. Choose real vectors $A,B$ with $A_0=B_0=0$ and $|A_i-A_j|\ge1$ for $i\ne j$. For $B_i\ne B_j$ set
$$
 Y_{ij}=-(A_j-A_i)/(B_j-B_i).
$$
Assign antisymmetric real flows $q_{ij}=-q_{ji}$ on these pairs. Pairs with equal $B$ are omitted, with zero flow and moment. Impose
$$
 \sum_j q_{ij}=d_i,\qquad \sum_j Y_{ij}q_{ij}=0,\qquad
                     d=(n,-1,\ldots,-1).                           \tag{3}
$$
Define
$$
 D_n=\min\sum_{i<j}\sqrt{|B_j-B_i|}\ H(Y_{ij}) |q_{ij}|^{3/2}.       \tag{4}
$$
The constraints imply $\sum A_i=0$ by multiplying the moment equations by $B_i$ and using the particle equations. The at-least-unit spacing is imposed separately in each group. Different productive bands sharing no endpoint can coincide.

Here is a useful matrix interpretation. For each included pair put $L_{ij}=q_{ij}/(B_j-B_i)$, set other off-diagonals to zero and choose the diagonal to give zero row sums. Then $L$ is real symmetric and
$$
             L\mathbf1=0,\qquad LB=d,\qquad LA=0.                  \tag{5}
$$
In particular $\mathbf1,A,B$ are independent. Conversely, for distinct $B_i$, given independent columns and $\sum A_i=0$, (5) is solvable. To see this, for a full column rank matrix $X$ a symmetric matrix sending $X$ to $R$ exists whenever $X^T R$ is symmetric. With $U=(X^T X)^{-1} X^T$ take
$$
            R U+U^T R^T-U^T(X^T R)U.
$$
Apply this to $X=(\mathbf1,A,B)$ and $R=(0,0,d)$. Such $A$ exist for all $n\ge2$, for example the lead value zero followed by $1,\ldots,n-1$ and $-n(n-1)/2$. Generic $B$ work.

Each cost weight $\sqrt{|B_j-B_i|}H(Y_{ij})$ is at least $H(Y_{ij})/\sqrt{|Y_{ij}|}$, uniformly positive. Some lead edge has $|q|\ge1$, proving positivity. For bounded cost all flows are bounded. Across every nonempty probe subset the net demand is its size, so edges with $|q|\ge1/(n+1)^2$ connect the full group. On these edges both $|B_j-B_i|$ and $|Y_{ij}|$ are bounded by the cost, using the preceding lower bound and exponential growth. This bounds the anchored vectors $A,B$. Whenever a slope gap tends to zero, $|Y|\to\infty$ and bounded cost forces $q,Yq\to0$. Thus limits are feasible with cost no larger than the lower limit, proving attainment.

## Necessary internal entropy

All currents and moments from now on are integrated in $dz$, including $J=\int j_H\,dz$. Write $S$ for the integral of the entropy density in this measure. Put
$$
      t=\frac{3v\delta}{2h(1-\delta)},\qquad S\le\tfrac23 tJ .
$$
For a sequence of devices with bounded loss divided by $\sqrt\delta$, take a subsequence with fixed partition into $r$ hot-side terminals and $s$ cold-side terminals. Necessarily $\{r,s\}=\{N,M\}$. By rigidity $v\to v_*$ and the lines in each group are
$$
       x_i=v+\eta z+t(A_i+\eta B_i z),\qquad
              \eta=h\ \text{or}\ h+1.                             \tag{6}
$$
The anchored vectors $A,B$ converge after further extraction. We use the same letters for their limits when unambiguous. The limiting offsets are separated by at least one. Each hot-to-cold pair carries $(w_*/2)t^2+o(t^2)$ current and $o(t^2)$ signed $z$-moment. Indeed the full productive intervals have width $t(1+o(1))$, with centers $O(t)$, and the cross slope gaps tend to one. Moment errors can also be bounded by $O(t)\int |j_{ij}|+O(1)\int |x_j-x_i||j_{ij}|=O(t^3)$, using the entropy bound and splitting at $|x_j-x_i|=t$.

For directional scattering use the [current-preserving projection](../2026-12-19-directional-law/law.md) throughout the necessity argument. Write $j_{ij}$ for the oriented pair density. By conservation, $J$ is the sum of currents across the cut. Denote by $S_{\rm int}$ the entropy on the two sets of internal edges. On every cross edge with $u=x_j-x_i$ the price $1-u/t$ yields positive reward only for $0<u<t$. The slope is $1+O(t)$ and both arguments there equal $v+O(t)$. Therefore
$$
  J/3\le J-S/t\le Cw(v)t^2/6 + O(t^3)-S_{\rm int}/t.             \tag{7}
$$
Since $P=VJ/g$, $Vw(v)t^2/(2gK_*\delta^2)=v^3 w(v)/[v_*^3 w_*(1-\delta)^2]\le1+O(\delta)$. Hence $S_{\rm int}=O(t^{7/2})$.

On an internal edge write $u=t(a+bz)$ with $a=A_j-A_i$ and $b=\eta(B_j-B_i)$. If the limit of $b$ is nonzero then $Z=-a/b$ stays finite. Splitting at $|u|=t^{3/2}$ gives $\int|j_{ij}|=O(t^2)$, and the signed moment differs from $Z\int j_{ij}$ by at most $S_{\rm int}/(t|b|)=O(t^{5/2})$. For any fixed real $R$, the positive part bound and a change of variable to $u$ give
$$
 \int (R t^{3/2}-u)j_{ij}\,dz
       \le t^{7/2}\left(\frac{w(v_*+\eta Z)|R|^3}{6|b|}+o(1)\right).
$$
If $\int j_{ij}/t^2\to I_{ij}$, optimization over $R$ gives
$$
 \liminf \frac{\int u j_{ij}\,dz}{t^{7/2}}
 \ \ge\ \frac{2\sqrt2}{3}
       \sqrt{\frac{|b|}{w(v_*+\eta Z)}}\,|I_{ij}|^{3/2}.            \tag{8}
$$

If $b\to0$ both current and moment vanish at this scale. Here are details for this escape. The absolute gap $|a|$ stays bounded below by spacing. For fixed $R>0$, where $|a+bz|>R\sqrt t(1+|z|)$ the integral of $(1+|z|)|j_{ij}|$ is at most $S_{\rm int}/(Rt^{3/2})$. On the complementary set the density is bounded by $C_R t^{3/2}(1+|z|)^2 e^{-c|z|}$, with $c>0$ by (6). If $|b|\le t^{1/4}$ this set has $|z|\gtrsim t^{-1/4}$, so the integral is $o(t^2)$. Otherwise the set has $|z|\asymp1/|b|$ and length $O_R(\sqrt t/|b|^2)$ by the defining inequality. Its integral is again $o(t^2)$ by exponential decay. Letting $R\to\infty$ proves the claim.

At each probe the cross loads are now known. In a group with $k$ terminals opposite, normalize $I_{ij}$ by $(w_*/2)k$ and reverse its sign for the cold group, obtaining $q_{ij}$. The two balances give (3), since $Y_{ij}=\eta Z$. The lead follows by summing. Adding (8) therefore yields
$$
 \liminf \frac{S_{\rm int}}{t^{7/2}}\ge
   \frac{w_*}3\left(s^{3/2}\sqrt h D_{r-1}
                   +r^{3/2}\sqrt{h+1} D_{s-1}\right).              \tag{9}
$$
Insert this into (7), then use $t/\delta\to3v_*/(2h)$ and the comparison following (7). This proves the necessary loss in (1)–(2). A sequence with unbounded positive loss on this scale cannot improve it.

## Resolving simultaneous internal crossings

A recovery construction must address coincident roots and vanishing currents in (4). In particular simply perturbing all slopes can incur an exponentially large cost on previously parallel edges. The following ordered perturbations avoid this.

1. Multiply both $A,B$ by a common number slightly greater than one. This leaves $q,Y$ unchanged and gives strict spacing. Keep a matrix $L$ as in (5), rescaled inversely.
2. Replace $B$ by $B+\epsilon A$. This preserves (5). For small generic $\epsilon$ all slopes are distinct since the $A_i$ are distinct. Every former parallel edge still has $L_{ij}=0$ and carries exactly zero current. The costs of the original finite crossings are continuous.
3. Now perturb the anchored $B$ generically to separate all the internal crossings. For distinct pairs, equality of their two roots imposes a nontrivial linear condition on $B$, since all offset gaps are nonzero. Keep $A$ fixed. With $X'=(\mathbf1,A,B')$, correct $L$ by the displayed symmetric extension formula applied to $X'$ and $R-LX'$. The correction tends to zero. Here all the previous slope gaps are fixed and nonzero. Costs are continuous on this step, even if some weights are very large.
4. Ensure every flow is nonzero. With $n=2$, each vertex needs degree two because its particle load is nonzero while its moment load is zero and no crossing is at zero. With $n\ge3$, choose a vector $u$ orthogonal to $\mathbf1,A,B$ with every entry nonzero. For each index this is possible individually since the other rows contain three independent rows by the distinct-root property. A finite union of proper subspaces cannot cover a real vector space. A small generic multiple of $uu^T$ added to $L$ works.

At each step take the perturbation after the previous one is fixed. This produces strictly separated data with all flows nonzero arbitrarily near the optimal cost. These data need only be separated *within* each group.

## Exact reciprocal recovery

Fix such data for each group and $v=v_*$. Let $D'$ denote the sum in parentheses in (2) with the two costs of these data in place of the minima. Use (6). On each cross pair swap in an interval from the exact crossing to its right of width
$$
                  t(1-\alpha\sqrt t),\qquad \alpha>D'/C.
$$
The crossing is $t(A_i-A_j)+O(t^2)$ in hot-to-cold orientation. Widths fit simultaneously by strict spacing at every common endpoint. Nonincident swaps may be performed in parallel.

On an internal pair let $Z=Y_{ij}/\eta$ and $b=\eta(B_j-B_i)$. Put $I_{ij}=(w_*/2)k q_{ij}$ on the hot side and its negative on the cold side, where $k$ counts opposite terminals. On a band of width $c_{ij}\sqrt t$ adjacent to $Z$ swap this pair. Choose the side for which $b(z-Z)$ has the sign of $I_{ij}$. Start at
$$
               c_{ij}=\sqrt{\frac{2|I_{ij}|}{|b|w(v_*+\eta Z)}}.
$$
The internal bands are away from zero and separate within each group. This realizes a reciprocal unitary by disjoint transpositions, with reflection on unused modes.

To check exact balance, divide the integrated particle and $z$-moment equations by $t^2$ and use $\sqrt t$ as small parameter. These equations extend smoothly to zero by changing to a fixed unit interval on each band. Indeed the logit gap vanishes linearly in displacement from the moving crossing, with slope $tb$ internally and $1+O(t)$ across the cut. The leading cross current and moment are $w_*/2$ and zero, independently of the offsets. The leading internal terms are $I_{ij}(1,Z)$ at the initial widths. Thus (3) solves the limiting equations.

The following rank check permits small changes of internal widths and one probe offset per group. In a group scale the moments by $\eta$ and work with a fixed common normalization and orientation so that the free internal currents have initial values $q_{ij}$. Varying an internal width varies its leading current with nonzero derivative. As the internal currents vary, their two summed vectors $R_i=\sum_j q_{ij}$ and $U_i=\sum_j Y_{ij}q_{ij}$ range over exactly
$$
     \sum R_i=\sum U_i=0,\qquad A^T R+B^T U=0.
$$
In fact these are the compatibility conditions for a symmetric matrix taking $(\mathbf1,A,B)$ to $(0,-U,R)$, as proved above. Drop the lead equations, which have zero multiplier since $A_0=B_0=0$. The internal width columns thus have rank $2n-1$. Vary any one probe offset $A_l$ and differentiate the identity at $R=d,U=0$. Its additional column satisfies $A^T\dot R+B^T\dot U=-d_l=1$, giving full rank. The leading cross loads have zero derivative in this variable. The two groups are independent at zero. Choose invertible column minors and apply the implicit function theorem. The adjusted parameters change by $O(\sqrt t)$ and preserve all strict separations and positivity for sufficiently small $t$. It is essential to allow a small variation of $\sum A_i$ at this stage.

The exact total current is the sum on cross edges. For these devices the expansions are
$$
 \begin{aligned}
 J&=\frac{w_*t^2}2[C-2\alpha C\sqrt t+O(t)],\\
 S&=\frac{w_*t^3}3[C+(D'-3\alpha C)\sqrt t+O(t)] .
 \end{aligned}
$$
The cross terms follow by integrating the linear current and quadratic entropy on the shortened bands. Each internal term has entropy $t^{7/2}|b|^2w(v_*+\eta Z)c_{ij}^3/3+O(t^4)$, achieving (8). The slack $\alpha C>D'$ now implies $S\le(2/3)tJ$. Taking first $\delta\downarrow0$, then $\alpha\downarrow D'/C$ and the two costs to their minima proves the reverse bound in (1). This needs no uniform implicit function radius. For each gap an arbitrarily small common current reduction, for instance a fraction $\delta$, also transfers the result to the [one-location rational class](../2026-12-19-prescribed/one.md) of unbounded order.

## Four probes

For $D_2$ relabel the probes to make $A=(0,a,-a)$ with $a\ge1$. Simultaneous scaling of $A,B$ by $1/a$ preserves feasibility and reduces the cost by a factor $1/\sqrt a$, so set $a=1$. Write $B=(0,b,c)$. All three internal edges must be present. Thus $bc(b-c)\ne0$ and independence gives $b+c\ne0$. Set $x=(b-c)/(b+c)$ and $y=2/(b+c)$. Then (3) forces
$$
     (q_{01},q_{02},q_{12})=(1+x,1-x,x).
$$
For example the probe 1 moment equation is $-q_{01}/b=2q_{12}/(c-b)$. Simultaneous sign reversal of $x,y$ leaves the cost unchanged by swapping the first two terms below. Thus $D_2$ is the global minimum over $y>0$ and $x\notin\{-1,0,1\}$ of
$$
 \Phi(x,y)=\frac{1}{\sqrt y}\sum_{(u,k)=(1+x,1),(x-1,1),(x,\sqrt2)}
                         k u^2 H(-y/u).                          \tag{10}
$$

This objective is strictly convex on each of the four strips. Indeed put $G(s)=|s|^{4/3}H(-1/s)^{2/3}$ on either open half-axis. With $z=-1/s$ and $l=(\log H)'$,
$$
 \frac{s^2 G''(s)}{G(s)}
   =\frac49[1-zl(z)+(zl(z))^2]+\frac23 z^2 l'(z)>0.
$$
Each summand up to its positive constant is $[yG(u/y)]^{3/2}$. The perspective is convex and strictly so between points of different ratio. On a fixed ray the outer power gives strict convexity.

The [rational check](four.py) brackets $v_*$, evaluates the objective and both partial derivatives, and uses tangent planes at three nearby points in each strip. Their gradients have zero in the convex hull, so the smallest of the three tangent intercepts bounds the objective below on the whole strip. Direct evaluation bounds each infimum above. The strip infima in increasing order of $x$ are approximately
$$
        9.1393008406,\quad 3.0738731020,\quad
        2.0212515054,\quad 2.3944648183 .
$$
This gives a direct relation to the [earlier two-probe correction](../2026-12-19-second-order/second-order.md) $\mathcal C_2$. In equation (9) there, take $f=y$, $r=-x$ and multiply its objective by $\sqrt{w_*}$ to recover (10). Consequently
$$
 D_2=\frac{\mathcal C_2}{2\sqrt{3v_*/2}},\qquad
 \Gamma_{p=4}=3^{3/2}(1+\sqrt{T_H/T_C})\,\mathcal C_2 .
$$

The best point is near $(0.29030316256649,1.54790458782816)$. The checker supplies rational bounds for the objective and the stated temperature example. Neither a numerical search nor an assumption of local optimality is needed for these bounds.
