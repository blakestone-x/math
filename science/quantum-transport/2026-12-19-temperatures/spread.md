# How many modes buy a finite power gain from nearly equal probe temperatures?

Use the reciprocal [matched-heat model](../2026-12-19-contacts/contact.md) with temperatures $T_H=2$, $T_C=1$, one mode at each lead, any finite number of Fermi probes, and hot heat at most $Q_*$. Fix $1/2\le\beta\le1$. Write $M$ for the **total number of internal modes**, contacts included. Compare the two restrictions
$$
 \begin{array}{ll}
 \text{Interval:}&|\beta_i-\beta|\le\delta/2,\\
 \text{Two values:}&\beta_i\in\{\beta-\delta/2,\beta+\delta/2\}
 \end{array}
$$
on the inverse temperatures $\beta_i$ of all probes. The potentials are free.

**Proposed theorem.** For any fixed target power
$$
 0.41959<p<0.4316226
$$
the least $M$ permitting $P\ge p$ obeys
$$
 \boxed{\displaystyle
 M_{\rm interval}(p,\delta)\asymp\delta^{-4},\qquad
 M_{\rm two}(p,\delta)\asymp\delta^{-6}
 }\qquad(\delta\downarrow0).
$$
These orders hold also with heat required to equal $Q_*$ exactly. For the interval upper bound three prescribed inverse temperatures $\beta-\delta/2,\beta,\beta+\delta/2$ suffice. Both upper bounds permit distinct one-mode probes and a symmetric rational inner scattering matrix of unrestricted finite order. Both lower bounds permit arbitrary reciprocal probabilities. At $\delta=0$ no gain over the direct engine's $P_*\simeq0.316347$ is possible. The constants can be very large. This is an asymptotic mode count, with no economy asserted in the number of bands, pole count or equilibration time.

The numerical target interval is convenient for two reasons. The [contact upper bound](../2026-12-19-contacts/contact.md) excludes $v\ge6$ there. Its finite witness gives the required strict performance margin at $v=2.14$. At fixed bias the arguments are more general. For any $v>0$ and positive heat cap, both orders hold for every fixed target strictly above $v\log(1+e^{-v})$ and strictly below the free-probe supremum at that bias and cap. This last statement is for a heat inequality.

## 1. A dual price sensitive to the width

As in the contact argument let $x=E-v$, $h=(v+x)/2$, $F(t)=(1+e^t)^{-1}$, $z_i=a_i+\beta_i x$ and $f_i=F(z_i)$ at probes, with $z_H=h,z_C=x$. Write $j_i=\sum_j T_{ij}(f_i-f_j)$, $P=v\int j_H$, $Q=\int(v+x)j_H$. The entropy production satisfies
$$
 \Sigma=\int\sum_{i<j}T_{ij}|z_i-z_j|\,|f_i-f_j|\,dx
       =Q/2-P.
$$
Indeed the integrand is $-\sum_i z_i j_i$ by reciprocity and monotonicity of $F$. The probe terms vanish after integration. Our positive targets give a uniform upper bound on $\Sigma$.

Let $a_0=(1-\beta)v$, $z_0=a_0+\beta x$. For a fixed $0<t<1$ take the lead prices $p_H=v$, $p_C=0$. For the moment consider auxiliary probe prices
$$
 \widetilde p_i=v\,\Phi_x((z_i-z_0)/t),
$$
where each $\Phi_x$ is nondecreasing, between zero and one, and equals zero and one respectively below $-1$ and above $1$. All internal rewards $(\widetilde p_i-\widetilde p_j)(f_i-f_j)$ are nonpositive. Per unit capacity, the hot and cold contacts pay at most
$$
 v[F(h)-F(z_0+t)]_+,\qquad v[F(z_0-t)-F(x)]_+ .
$$
At $t=0$ the sum reduces to $v[F(h)-F(x)]_+$, since $z_0$ lies between the lead logits. The increase in the displayed upper bound is at most $v(F(z_0-t)-F(z_0+t))$. Including the direct swap by the two external capacity constraints and integrating gives
$$
 \int\sum_i\widetilde p_i j_i\le v\log(1+e^{-v})+2vt/\beta. \tag{1}
$$
Here the auxiliary prices at the leads equal the actual ones. When all $\beta_i=\beta$ one may take the step at $z_0$, giving constant probe prices and the exact direct bound without the last term.

We need affine prices whose integrated probe terms vanish. Let $\phi$ increase from zero to one on $[-1,1]$ with derivative proportional to $(1-u^2)^3$ there, constant outside. Thus $\phi$ has three continuous derivatives. Set
$$
 d_i=(a_i-a_0)/t,\quad h_i=(\beta_i-\beta)x/t,\qquad
 p_i=v[\phi(d_i)+h_i\phi'(d_i)] .
$$
For the interval restriction take $\Phi_x=\phi$. Taylor's formula gives
$$
 |p_i-\widetilde p_i|\le C_t\min(\delta|x|,\delta^k|x|^k),
 \qquad k=2 . \tag{2}
$$
The constants are uniform for bounded $v$. Also an error is possible only when $|z_i-z_0|\le t+\delta|x|/2$.

For two temperatures one can use **$k=3$** in (2). Put $b=\delta|x|/(2t)$, so $h_i=\pm b$. For $b\le1$, Taylor expansion about $u=d_i+h_i$ gives
$$
 \phi(d_i)+h_i\phi'(d_i)
   =\phi(u)-b^2\phi''(u)/2+O(b^3)
$$
uniformly. Importantly, the quadratic correction is the same on both rows. The function $G_b=\phi-b^2\phi''/2$ differs by $O(b^3)$ from a nondecreasing function with the required range and endpoint values. Indeed inside the support with $r=1-|u|$ one has $\phi'(u)\asymp r^3$ and $|\phi'''(u)|\lesssim r$. Negative derivative of $G_b$ can occur only when $r\le Cb$, and the total negative variation is $O(b^4)$. Take the running maximum and clip it to $[0,1]$. This leaves both constant tails intact. Use that clipped maximum for $\Phi_x$ when $b\le1$, and take $\phi$ when $b>1$. The claimed bound and error support follow.

## 2. Lower mode counts without bounds on potentials

We compare the affine prices with (1) using the entropy identity. Consider incidences of an edge $ij$ at a probe $i$ with nonzero price error. Fix a sufficiently large constant $C_0$ depending only on the bias bound. If $|x|>C_0$, then $z_i$ has the sign of $x$ and $|z_i|\ge |x|/4$ by the error support and $\beta\ge1/2$, for small $\delta$. In this region, when $|z_i-z_j|\ge |x|/8$, the price error is at most $8C_t\delta|z_i-z_j|$. The contribution of all such incidences is bounded by $16C_t\delta\Sigma$.

At all remaining incidences the mean value theorem gives
$$
 |f_i-f_j|\le C e^{-|x|/8}|z_i-z_j|.
$$
Indeed for large $|x|$ the whole logit segment has magnitude at least $|x|/8$, and on bounded energies use $|F'|\le 1/4$. Thus by (2) and Cauchy–Schwarz the remaining contribution is at most
$$
 C_t\delta^k (2\Sigma)^{1/2}
 \left(\int\sum_{i\ {\rm probe},j}T_{ij}|x|^{2k}e^{-|x|/8}\,dx\right)^{1/2}
 \le C'_t\delta^k\sqrt{M\Sigma}.
$$
Both estimates count an edge at most twice. The estimates are uniform even if some probe potentials diverge. The affine probe terms have zero integral, so
$$
 P\le v\log(1+e^{-v})+2vt/\beta+
 C''_t(\delta\Sigma+\delta^k\sqrt{M\Sigma}). \tag{3}
$$
Choose $t$ small enough that the first two terms together remain strictly below the target. The entropy bound proves $M\gtrsim\delta^{-2k}$ for $k=2$ or $3$ as appropriate.

## 3. Finite contact data for the matching upper bounds

We describe both constructions at once. Put $r=k-1$, so $r=1$ for the interval construction and $r=2$ for two temperatures. Write
$$
 y_i=(A_i,B_i)=(-a_i,\beta-\beta_i),\qquad
 z_i=\beta x-y_i\cdot(1,x).
$$
Use $m=3$ rows with $B_i/\delta\in\{-1/2,0,1/2\}$ for $r=1$, and $m=2$ rows with $B_i/\delta\in\{-1/2,1/2\}$ for $r=2$.

Use a **fixed** finite contact design at slope $\beta$ with the following properties. Each contact has its own distinct intercept, the two total contact moments $N,W$ vanish, two independent groups of interior hot-contact controls can restore those moments, and the strict internal reserve $R=-\sum\int z_i j$ is positive. Here $j$ is the outgoing lead current on that contact. Power strictly exceeds the target. There is strict positive heat below the cap, or in the equality version there is an independent interior direct control setting heat exactly. These conditions concern only the contacts and any direct bands. Internal completion at slope $\beta$ itself would generally be impossible.

Such data follow from [the finite-band preparation](../2026-12-19-contacts/rational.md). In detail, for the numerical target take the finite witness with its two hot controls. Subdivide the original contacts into sufficiently small cells. Match each logit at its cell center using slope $\beta$ and perturb the intercepts slightly for distinctness. The integrated data and the two grouped derivative columns converge by uniform continuity. Solve for zero total moments. The original controls are interior, and $R>0$ persists. Use the separate direct trimming control for heat equality if required. For the general fixed-bias assertion use instead a near-optimal contact design mixed with a small strict example as in that preparation. Take the finite subdivision and solve the two controls before choosing $\delta$.

Call the contact demands $b_i=\int(1,x)j\,dx$ at their corresponding probes. Small perturbations of the contact signatures can still be corrected by those same controls. Uniformly on a fixed sufficiently small neighborhood of the data after correction,
$$
 \sum_i b_i=0,\quad 0<c\le R=\sum_i y_i\cdot b_i\le C,
 \qquad \sum_i |b_i|\le C . \tag{4}
$$
The common $\beta x$ term cancels by the second total moment. The strict performance margin and all interior control margins can be taken uniform. Nodes without contacts have zero demand.

## 4. A narrow array of probe states

Fix a sufficiently large constant $A_*>0$, independent of $\delta$. Use $n=1+\lceil2A_*/\delta\rceil$ columns, and one node for each row in each column. Its coordinates are
$$
 A_{j,l}=-A_*+(j-1)\delta+\delta s_l,\qquad
 B_{j,l}=\delta b_l^*,\qquad
 1\le j\le n,\quad 1\le l\le m ,
$$
where the $b_l^*$ are the specified row heights and the shifts $s_l$ are arbitrary in $[0,1/10]$. For the moment work at fixed shifts. Use one chosen row for the contacts, assigning each to the nearest unshifted column in that row. For small $\delta$ the assignments are distinct and the states differ from the prepared ones by $O(\delta)$. Apply (4). All estimates will be uniform in the row shifts.

Join every pair of nodes in different rows whose column numbers differ by at most two. This gives $O(1/\delta)$ edges, bounded degree at each node, and every edge difference $\Delta y$ satisfies
$$
 |\Delta y|\asymp\delta,\qquad |\Delta B|\asymp\delta .
$$
We claim there are antisymmetric edge currents $c_{ij}$ with
$$
 \boxed{\displaystyle
 \sum_j c_{ij}=b_i,\quad
 (y_i-y_j)\cdot c_{ij}\asymp\delta,\quad
 |c_{ij}|\lesssim\delta^{-r}.} \tag{5}
$$
The constants in $\asymp$ in the second assertion are strictly positive. The node indices $i,j$ in (5) run over individual nodes. We prove the claim next.

## 5. The extra constraint with two temperatures

Consider any two or three consecutive columns. Edges within this group form the complete multipartite graph on its rows. On an edge allow a correction perpendicular to the signature difference. For a vector load $F_i$ at each node define its constraint vector by the following sums:
$$
 \sum_i F_i,\qquad \sum_i y_i\cdot F_i,\qquad
 \sum_i \Psi(y_i)\cdot F_i\quad\text{only for }m=2,
 \qquad \Psi(A,B)=(A^2,2AB).
$$
There are $2+r$ scalar constraints. For two rows,
$$
 \Psi(y_i)-\Psi(y_j)=(A_i+A_j)(y_i-y_j)
$$
on every edge because $B_i=-B_j$. Thus all these sums vanish on divergences of perpendicular corrections.

Conversely every load annihilated by these sums is such a divergence. To see this, any vector field $(U_i,V_i)$ annihilating all the divergences must have differences parallel to the corresponding signature differences. For two distinct rows with heights $B,D$ and horizontal coordinates $a,c$ this says
$$
 (B-D)(U_B(a)-U_D(c))=(a-c)(V_B(a)-V_D(c)).
$$
Take mixed differences in the horizontal arguments. Every divided difference of $V_B$ is the negative of every divided difference of $V_D$. Each row contains at least two distinct coordinates. With three rows all these slopes vanish. Then $V$ is constant on each row and $U$ is affine with the same slope on all rows. The equation further forces the same intercept for $U$ and gives $V$ affine in row height with that same slope. The field is a translation plus a multiple of $y$. With two rows the opposite slopes of $V$ can be removed by subtracting a multiple of $\Psi$, leaving exactly the previous constant-on-each-row case. This proves the converse by finite-dimensional orthogonality.

After recentering a group at a horizontal coordinate $a_*$ of its central or first column and scaling by $1/\delta$, write
$$
 Y_i=((A_i-a_*)/\delta,B_i/\delta).
$$
Perpendicular unit directions are unchanged. In the two-row case
$$
 \Psi(Y_i)=\delta^{-2}
 [\Psi(y_i)-2a_*y_i+a_*^2(1,0)] .
$$
The rescaled constraints are independent. Indeed translations and $Y$ are independent, and for two rows the second component of $\Psi(Y)$ varies along each row while those of translations and $Y$ are constant there. The rescaled coordinates range over a compact family with the stated row separations. Hence both of the following operations have uniformly bounded linear right inverses on their ranges.

* Assign a load on two consecutive columns with any prescribed rescaled constraint vector.
* Solve for perpendicular edge corrections on two or three consecutive columns with any load having zero constraints.

For the second operation use scalar multiples of perpendicular **unit** vectors as the unknowns. Uniformity follows by constant rank and compactness, or by using finitely many neighborhoods with fixed nonsingular minors.

## 6. Constructing the currents

First assign to each undirected edge $e=ij$ a positive number $w_e\asymp\delta$ with
$$
 \sum_e w_e=R,\qquad
 \sum_e (A_i+A_j)w_e=\sum_i\Psi(y_i)\cdot b_i
       \quad\text{only for }m=2. \tag{6}
$$
For three rows equal weights suffice. For two rows the ratio of the right sides in (6) is bounded uniformly by (4) and the bounded positions of the finitely many contacts. This bound is independent of how far the unused columns extend. Choose $A_*$ large enough that the ratio is strictly bracketed by the values of $A_i+A_j$ on two fixed positive-length regions at opposite ends of the array, with a uniform margin. Give every edge a small weight $c_0\delta$ first. The remaining ratio stays strictly bracketed for sufficiently small fixed $c_0>0$, since the total weight and weighted sum used at this step are $O_{A_*}(c_0)$. Distribute the remaining mass between the two regions, uniformly on the edges inside each, interpolating their two mean values. Each region has order $1/\delta$ edges. This proves (6).

Start with
$$
 c^0_{ij}=w_{ij}\frac{y_i-y_j}{|y_i-y_j|^2}.
$$
These currents are bounded, and the residual load $F_i=b_i-\sum_j c^0_{ij}$ has zero global constraints by (6). Moreover every prefix of columns has constraint sums of $F$ bounded by a constant. For the demand part this follows from (4). For the initial currents the interior edges cancel in the vector sum and pay $w_e$ or $(A_i+A_j)w_e$ in the scalar sums. Edges crossing the cut have bounded current, bounded positions and bounded number.

For $j=1,\ldots,n-1$ place a load $H_j$ on columns $j,j+1$ whose constraint vector equals that of the residual on the first $j$ columns. The rescaling formula above shows the required rescaled constraint vector is $O(\delta^{-r})$ because the unscaled one is bounded. The first right inverse gives $|H_j|\lesssim\delta^{-r}$. Let $H_0=H_n=0$. The load
$$
 F|_{\text{column }j}+H_{j-1}-H_j
$$
is supported on two or three consecutive columns, has zero constraints, and is $O(\delta^{-r})$. Solve it with the second right inverse. Summing the resulting perpendicular corrections restores precisely $F$ by telescoping. Each edge belongs to only a bounded number of groups. The corrections are therefore $O(\delta^{-r})$ on every edge and preserve the initial positive pairings. This proves (5).

## 7. Moving crossings to reuse modes

The small crossing windows must share modes efficiently. Choose a power of two $K\asymp\delta^{-r}$ with $\delta^{-r}\le K<2\delta^{-r}$. Use all $K$ variants of every array node, corresponding to shifts
$$
 s_l=k_l/(10K),\qquad 0\le k_l<K .
$$
Take the uniform average over $K^m$ assignments of these shifts, independently by row. Each assignment uses one variant at every node in a row. In that assignment correct the external controls as in Section 4 and choose currents as in (5).

Implement the averaged **external** contacts exactly by partitioning the energy line into $K^m$ shares. Each share receives an equal fraction of every one of a finite list of integrals. Include the current moments of every external operation under every assignment and the derivatives of the grouped controls, band by band. Repeated Hobby–Rice bisection gives finite unions of intervals as in the [one-mode construction](../2026-12-19-contacts/distinct.md). On each share use its assigned contacts. The leads retain their unit capacities and every variant has exactly the average demand from the assignments in which it occurs, with zero for assignments in which it is absent. One external mode per contacting variant suffices. These assignments use a common finite band plan, with only the states and the coefficients moving. Any direct heat adjustment can be included in this averaging.

Implement the internal currents separately, on fresh channels. On an original edge $ij$ between two different rows, any pair of endpoint variants occurs with probability $1/K^2$. Its required current is therefore $c/K^2$, where $c$ is the conditional mean of the assigned currents. Since the endpoint signatures are fixed under the conditioning, (5) still gives
$$
 (y_i-y_j)\cdot c\asymp\delta,\qquad |c|\lesssim\delta^{-r}.
$$
The desired divergences hold by linearity. For this pair of variants write $x_*=-\Delta A/\Delta B$ for its crossing, with differences from $j$ to $i$. The crossing remains bounded. Put $q=c_2-x_*c_1$. Then
$$
 \Delta B\,q\asymp\delta,\qquad |q|\asymp1,\qquad
 |c_1/q|\lesssim\delta^{-r}.
$$

Choose a sufficiently small fixed $\eta>0$ and take the two intervals at
$$
 \eta\delta^r\le\pm(x-x_*)\le2\eta\delta^r .
$$
On each, the occupation gap has the sign of $\Delta B(x-x_*)$ and absolute value comparable to $\delta^{1+r}$ by the mean value theorem, using the bounded logit range on these intervals. For a full unit of transmission let $w_\pm$ be the resulting two-moment columns and let $q_\pm=(w_\pm)_2-x_*(w_\pm)_1$. Thus
$$
 |(w_\pm)_1|\asymp\delta^{1+2r},\qquad
 |q_\pm|\asymp\delta^{1+3r}.
$$
Both $q_\pm$ have the sign of $q$. The ratios $(w_\pm)_1/q_\pm$ have opposite signs and magnitudes at least $1/(2\eta\delta^r)$, since the weighted mean displacement lies inside its interval. Taking $\eta$ small places $c_1/q$ strictly between them. Therefore $c/K^2$ is a positive combination of the two columns with coefficients at most
$$
 C K^{-2}\delta^{-1-3r}=O(\delta^{-1-r}).
$$
Each pair of variants can be given a common integer number of parallel channels of order $\delta^{-1-r}$, strictly larger than either coefficient. Dividing the coefficients over those channels gives independent strictly interior transmissions on two bands.

Crucially, at one fixed endpoint variant, as the other endpoint varies through its $K$ shifts, the crossings are spaced by
$$
 \frac{\delta}{10K|\Delta B|}\ge\frac{1}{10K}.
$$
The same holds at the other endpoint. This is at least $\delta^r/20$. Choose $\eta$ also small enough that the two-interval supports associated with distinct partners of any one variant are disjoint. Thus the very same channel list can serve all $K$ partners of a given original edge. Reserve separate lists for the bounded number of original edges incident at a node. This is an actual unitary implementation by disjoint two-mode blocks at each energy. No averaging of incompatible simultaneous swaps is required.

There are $O(\delta^{-1}K)=O(\delta^{-1-r})$ variants, each requiring $O(\delta^{-1-r})$ modes. The total is $O(\delta^{-2-2r})$, as desired.

## 8. Distinct one-mode and rational implementations

The variant graph is connected. Indeed the original array graph is connected, and each original edge is replaced by a complete bipartite graph on the two endpoint lists. The two moment controls on every variant edge are strictly interior and independent. Pad each node to a common power-of-two channel count $O(\delta^{-1-r})$. On one original edge use two of the parallel channel pairs with label offsets zero and one modulo that count, for a chosen pair of its endpoint variants. These choices can be made on the lists reserved for that original edge. Compatible labels at all its other uses are arbitrary since the corresponding partner intervals are disjoint.

Apply the simultaneous cyclic splitting of [the distinct-state proof](../2026-12-19-contacts/distinct.md) to these padded channel lists. Include separate moment integrands for every physical channel pair on every band and the derivatives of the two grouped hot controls. Every copy balances separately. The connected original graph and the two parallel offsets on the chosen edge give a connected graph on all copies. Thus the two independent transmission columns per tree edge span exactly the subspace of balance errors summing to zero. The two grouped hot factors span the two remaining coordinates since their total derivatives are averages of matrices converging uniformly to the fixed invertible contact matrix in Section 3. The heat-equality variant adds the interior direct trimming coefficient and the heat equation, preserving invertibility.

Perturb just the intercepts of the copies slightly to make every state distinct. The full linear control matrix stays invertible, so a sufficiently small perturbation permits restoration of all balances, and heat equality where required, within the open control margins. The finite band structure is retained. The perturbation need not be uniform in $\delta$. Finally apply the [rational gate approximation and continuous balance correction](../2026-12-19-contacts/rational.md) at each fixed $\delta$, keeping all temperatures, all modes and the strict power margin. None of these operations changes the claimed mode orders.

The bounds isolate a resource cost of the temperature restriction. They give no lower bound on the number of distinct reservoirs when an individual reservoir can have arbitrarily many modes. For one-mode probes the mode and probe counts coincide.
