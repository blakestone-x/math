# Sharp temperature and link costs at matched heat

Use the [ring model](../2026-12-19-ring/ring.md) with one mode per lead, lead temperatures 2 and 1, $k_B=h=1$, individually balanced reciprocal Fermi probes and the heat input $Q_*$ of the maximum-power direct device. Either exact heat or the positive cap is allowed throughout. All losses $\Delta$ are from the [unrestricted global power ceiling](../2026-12-19-support/matched_saddle.md). The probe potentials need not stay bounded.

The following proposed orders hold uniformly for every probe temperature ceiling $T\ge 2$, including $T=\infty$. The constants are not effective. All counts are upper budgets.

**One mode per probe.** With $N$ probes and $E$ internal links, set
$$
 K=\min(N,E),\qquad C=\min(N^2,E).
$$
As $K\to\infty$ the infimum loss obeys
$$
 \boxed{\Delta_{N,E,T}\asymp\max\{K^{-2},(CT)^{-1/2}\}.}         \tag{1}
$$
A link is a probe pair with positive transmission on a set of positive measure. With linearly many internal links, the fastest inverse-square rate needs maximum temperature of order $N^3$. With quadratically many links it needs order $N^2$. At fixed temperature ceiling of at least two the optimal rate is $N^{-1/2}$ in the first case and $N^{-1}$ in the second. The sparse designs in this paper allow large degrees at a few probe vertices.

**Multiple modes.** With $N$ probes, $M\ge N$ total probe modes and unrestricted links, as $N\to\infty$ the infimum obeys
$$
 \boxed{\Delta_{N,M,T}\asymp
 \max\{N^{-4},\ \min(N^{-2},(NM)^{-1/2}),\ (NMT)^{-1/2}\}.}       \tag{2}
$$
In particular, imposing a fixed finite temperature ceiling of at least two removes the $N^{-2}$ plateau in the [unrestricted mode law](../2026-12-19-resource-rates/resources.md). Its first branch becomes $(NM)^{-1/2}$ and the final $N^{-4}$ branch is unchanged.

Both formulas at $T=2$ are achievable with temperatures strictly between 1 and 2. Three fixed temperatures in this interval suffice in (1). The lower bounds permit arbitrary measurable reciprocal probabilities. The constructions use reciprocal unitary swaps or partial swaps and finitely many bands, with exactly the stated heat convention. No rational order, maximum potential or laboratory temperature bound is asserted.

## 1. A contact test on the space of lines

Write $x=E_{\rm phys}-v$ for energy relative to the cold chemical potential. Use [the forest proof](../2026-12-19-ring/forest.md), Sections 1, 3 and 4, for the notation, contact concentration, price bounds and line geometry. In particular along every sequence with $\Delta\to0$, $v\to v_m$, internal entropy $R=O(\Delta)$ and contact score shortfall is $O(\Delta)$. Equations (1), (4), (5) of that paper and its concentration estimates use no acyclicity. Write $z_i=A_i+B_i x$ and use the compactified slope
$$
 d_i= B_i/(1+B_i),\qquad a_i=A_i/(1+B_i).
$$
The line equation becomes $(1-d_i)z=a_i+d_i x$. The limit $d=0$ represents a constant logit and $d=1$ a vertical line. These coordinates describe only the probe geometry.

We first construct bounded Lipschitz functions $u(a,d),w(a,d)$ of compact support on $\mathbb R\times[0,1]$. Their affine test $p_{a,d}(z)=u(a,d)+w(a,d)z$ satisfies
$$
 p_{a,d}(Z_l(x))j_l^*(x)\ge0
 \quad\text{if }(1-d)Z_l(x)=a+dx,\quad x\in\overline\Omega .     \tag{3}
$$
Moreover, on one fixed open hot contact interval this product is bounded below by a strictly positive constant on all lines through each point of that interval. The symbols $Z_l,j_l^*,\Omega$ refer to the limiting return logit, signed current and strict contact set at the matched saddle.

Choose $z_*=2.425$ and its hot coordinate $x_*$, lying strictly inside the hot interval of [the forest proof](../2026-12-19-ring/forest.md), Section 4. Work on a sufficiently narrow closed strip
$$
 |(1-d)z_*-a-dx_*|\le\delta .
$$
Multiply the affine tests below by a nonnegative Lipschitz cutoff supported there, equal to one on the half-width strip. All lines through hot points sufficiently close to the chosen point are then covered with unit weight.

Use the following three tests, interpolating their coefficients linearly in $d$ on the overlaps. Here $B=d/(1-d)$ is allowed to be infinite and $t,s,d_m,e_m$ are the four fixed saddle prices.

* For $0\le B\le .56$ take $p=z+d_m/t$. At $x_*$ the line has value within $1.56\delta$ of $2.425$. For sufficiently small $\delta$ this value belongs to $[2.41,2.44]$. The secant proof in Section 4 of the forest paper uses only this interval and $2.055<x_*<2.265$ to exclude nonzero cold intersections at these slopes. The test has the required sign on the hot curve.
* For $.559\le B\le .99$ use $4-z$. Since $Z_H'<.5588$ by the explicit derivative estimate there, each line in the strip has a unique hot intersection near $(x_*,z_*)$, with logit in $[2.41,2.44]$. This holds uniformly for $B\ge.559$, including vertical lines, since the derivative in $x$ of $(1-d)Z_H(x)-a-dx$ stays strictly negative and bounded away from zero. The same secant proof excludes a negative cold intersection before the direct interval for $B<1$. Later cold intersections have negative current and logit above 9. This proves (3).
* For $.95\le B\le\infty$ use $z-z_c(a,d)$, where $z_c$ is the unique intersection logit with the entire cold curve including its continuation over the direct interval. Indeed $Z_C'<.90$ globally. In the notation of the derivative proof there, $D\le 2+e^{.276}$ on the cold curve. For $L\le0$ use $F(x)e^{-L}\le e^{.276}$ by $L\ge sx+e_m$ and $F(x)\le\min(1,e^{-x})$. For $L>0$ use $x<0$ and $(1-F(x))e^L\le e^{(1+s)x+e_m}\le1$. Thus $Z_C'\le1+s/D<.90$. The equation
$$
 x_c=-a/d+((1-d)/d) Z_C(x_c)
$$
is uniformly contractive on the whole real line. Its solution stays bounded on the strip and is Lipschitz in the parameters, by the contraction inequality and boundedness of $a,1/d$. The cold intersection is no later than the hot intersection because the cold curve there is below $2.4$, and hence $z_c<2.4$. The test vanishes on cold intersections and is strictly positive at the hot intersection.

These tests all have a uniform positive margin at the selected hot points. After multiplication by the cutoff use zero outside the strip. This gives the stated Lipschitz functions.

Write $p_i=p_{a_i,d_i}$ and let $j_{li}$ be the contact current densities into the probes. The tests have the following uniform consequence as $\Delta\to0$
$$
 \liminf\sum_{l,i}\int p_i(z_i)j_{li}\,dx>0 .                      \tag{4}
$$
Indeed the contribution from the tails is uniformly small by the weighted tail bound in Section 3 of the forest proof. On a fixed compact interval use that proof's good contacts. At good contacts $z_i$ is close to $Z_l$ and the parameters either lie in a fixed compact set or the test vanishes. The product with the limiting current is bounded below by an error tending to zero as the good-contact tolerance decreases, by (3) and compactness. On a smaller closed hot interval inside the positive one the product stays uniformly positive by the same argument. The total contact use there tends to one in local mean. The discarded terms are negligible by equation (4) of the forest proof. Taking first the sequence limit, then shrinking the tolerance and expanding the compact intervals proves (4).

The stronger observation for later use is that (4) requires an amount of hot contact weight bounded below **on the selected closed hot interval itself**, on probes with a nonzero internal edge. A probe with no internal edge integrates to zero against its affine test by its two balances. The compact and tail arguments control all negative contributions in aggregate by a quantity tending to zero, so isolated probes cannot supply a nonvanishing part of the positive contribution on this interval.

## 2. The price paid by each internal link

Let $C_e=\min(M_i,M_j)$ on a used internal link $e=ij$, and write $C_{\rm int}=\sum_e C_e$. Let $U=1+T$. Alternatively, suppose internal links are confined to $|x|\le\Lambda$ while temperatures are arbitrary. The calculation below also works with $U=1+\Lambda$, so either resource can be used when both are finite.

By probe balance the sum tested in (4) equals the integrated internal reward with prices $p_i(z_i)$. For $r\ge r_0$ sufficiently large, its absolute value has the upper bound
$$
 rR+C_0 C_{\rm int} U/r^2 .                                         \tag{5}
$$
We give the argument because the slope coordinates can approach either endpoint.

Fix an edge and write $D=z_i-z_j$, $P=p_i(z_i)-p_j(z_j)$. Consider the excess over $r$ times entropy, bounded above by the integral of
$$
 C_e |F(z_i)-F(z_j)|\,[|P|-r|D|]_+ .
$$
At least one test must be supported, say the one at $i$. Split into unit slices $k\le z_i\le k+1$, $k\in\mathbb Z$, and put $H=2+|k|$. On the positive region bounded coefficients first give $r|D|\le C(H+|D|)$ and hence $|D|\le CH/r$. Thus $|P|\le CH$ and
$$
 |F(z_i)-F(z_j)|\le C e^{-c|k|} H/r
$$
by the derivative bound, increasing $r_0$ if necessary. The length of the slice on the link is at most $2U$. Also $|x|\le CUH$, either by the bandwidth assumption or from $|a_i|\le C$ and $x=(z_i-A_i)/B_i$.

For $H\le c_0 r$ with sufficiently small fixed $c_0$, Lipschitz continuity improves the length bound. Indeed $a_i=(1-d_i)z_i-d_i x$, so
$$
 r|D|<|P|\le CH\big(|D|+(H+|x|)|d_i-d_j|\big).
$$
Absorbing the first term yields $|D|\le CUH^2|d_i-d_j|/r$. If the slopes agree the strict inequality is impossible. Otherwise $D$ is affine of slope $B_i-B_j$ and $|d_i-d_j|\le|B_i-B_j|$. The length is at most $CUH^2/r$. This last estimate holds for $H>c_0r$ too by the original slice bound, with a larger constant. Multiplication and summation over $k$ give an integrated excess of at most $C C_e U/r^2$. Summing the edges proves (5). In these estimates $C,c$ without subscripts inside the proof denote fixed comparison constants.

From (4), (5) and $R=O(\Delta)$, taking $r$ a sufficiently large constant times $\sqrt{1+C_{\rm int} U}$ gives
$$
 \Delta\gtrsim(1+C_{\rm int} U)^{-1/2}.                           \tag{6}
$$
In (1) one has $C_{\rm int}\le C$, and in (2) $C_{\rm int}\le NM$. This proves the temperature-dependent terms. The other terms in (2) follow directly from the unrestricted resource law.

## 3. A separate bound in terms of the number of links

For (1), assume $K^2\Delta\to0$. Then $C_{\rm int}\le K^2$ gives $C_{\rm int}R\to0$. The proof of equation (3) of [the forest paper](../2026-12-19-ring/forest.md) did not use acyclicity. Thus the sum in (4) restricted to $B_i\ge b$ tends to zero for each fixed $b>0$, since the tests have bounded coefficients. By the positivity argument after (4), these probes cannot carry a nonvanishing share of the selected closed hot interval.

Take $b$ less than half the minimum hot return derivative on that interval. The remaining probes with internal links number at most $2K$. At the actual biases the unshifted optimal hot profile for the fixed prices still has derivative at least $3b/2$ there, for large indices. The length where any one line of slope below $b$ is within $\eta$ of that profile is at most $4\eta/b$. The total transmission farther from it is $O(\Delta/\eta^2)$ by strict quadratic contact loss near the maximizer and uniform coercivity away from it. Choose $\eta$ with $K\eta\to0$ and $\Delta/\eta^2\to0$. This leaves vanishing hot weight on all remaining probes with links, contradicting (4). This proves the $K^{-2}$ term.

## 4. A construction with an adjustable number of internal partners

Fix a mesh size parameter $k\to\infty$, an integer $1\le g\le k$ and a reserve parameter
$$
 k^{-2}\le\rho\le k^{-1}.
$$
Take $0<\theta\le1$. We build loss $O(\rho)$ with $O(k)$ probes and $O(kr)$ modes, where
$$
 r=\max\{1,\lceil\theta/(kg\rho^2)\rceil\}.
$$
Every probe temperature is at most $T_0/\theta$ for a fixed finite $T_0$. When $r$ is bounded we may split the modes to use only one per probe, with $O(k)$ probes and $O(kg)$ internal links.

### Preparing the contacts

Use the contact mesh of [the resource theorem](../2026-12-19-resource-rates/resources.md), Section 4, at the maximizing matched bias and exact heat, with one private probe per lead per contact cell. Include both direct endpoints among the cuts. Write $t_i$ for the center of a used cell, $Z_l$ for the ideal lead return and $h_i$ for the cell length. The mesh on $|x|\le10\log(k)/\kappa$ satisfies $h_i\le Ck^{-1}e^{\kappa |t_i|/50}$, where $\kappa>0$ is sufficiently small and fixed. Within each of a bounded number of lists on a given lead the centers have separation at least $c/k$. Indeed the basic transformed mesh has that spacing, and pieces abutting the finitely many additional cuts can have their own singleton lists. Separate the lists across the four control boundaries as well.

Choose $c_0>0$ strictly below half the infimum of both derivatives $Z_l'$, positive by (12) of that paper. Every contact probe has slope $\theta c_0$ and intercept
$$
 A_i=Z_l(t_i)-\theta c_0t_i+u_i
$$
where $u_i$ is one of the four grouped shifts, or zero. The unshifted logit error on a cell is $O(h_i)$ uniformly in $\theta$. The four-control argument of that paper for the constant approximation therefore gives shifts $O(1/k)$ attaining zero total contact moments, reserve exactly $\rho$ and heat $Q_*$, at loss $O(k^{-2}+\rho)=O(\rho)$. Its estimates are uniform since the logit error bound, convergence of the control columns, uniform second derivatives and squared approximation error are unchanged. Within each list $A_i$ is strictly increasing with center and consecutive differences are at least $c/k$.

For internal operations scale energy by $s=\theta x$. Write signatures $y_i=(-A_i,-c_0)$ and scaled current demands $b_i=(q_i,\theta m_i)$. Then
$$
 \sum_i b_i=0,\qquad \sum_i y_i\cdot b_i=\rho,\qquad
 |b_i|\le C k^{-1}e^{-\kappa |t_i|/2},\qquad |A_i|\le C(1+|t_i|).
$$
The exponential estimate follows by multiplying the mesh length by the uniformly decaying occupation differences and polynomial moment weights, choosing the original $\kappa$ small enough.

### The auxiliary triples

Take $g$ triples of auxiliary probes, with no lead contacts. In scaled energy their signatures are small perturbations of a fixed noncollinear triple $Y_1,Y_2,Y_3$ of the form $(-a,-c)$ with positive $c$ much smaller than $c_0$. Keep the three slopes distinct and fixed. For each slope use $g$ evenly spaced intercepts in a sufficiently small fixed interval. Every contact probe is joined to every auxiliary probe. No other internal links are used.

For a given contact and auxiliary, let $X$ denote their crossing in scaled energy. With $c<c_0/2$ and bounded auxiliary intercepts we have $|X|\le C_1(1+|t_i|)$ with $C_1$ independent of any further reduction of the three slopes. Choose the slopes so small that $c C_1\le\kappa/8$. Then throughout distance one of each crossing both logits have absolute value at most $C_2+\kappa |t_i|/8$. Write $w_i=e^{-\kappa |t_i|/4}$. Every intervening logit satisfies $-F'\ge c' w_i$ on these crossing neighborhoods. All scaled slopes are bounded below by $1/T_0$ for a sufficiently large fixed $T_0$.

For fixed contact probe, crossings against one auxiliary group have spacing at least $c'/g$ by the intercept offsets. For fixed auxiliary probe, crossings against each contact list have spacing at least $c'/k$ by the monotone contact intercepts. These constants are uniform. The number of partner lists at any vertex is bounded independently of $g,k$.

### Distributing the currents

We prescribe vector currents $J_{ij}$ oriented from contact $i$ to auxiliary $j$, in scaled moment coordinates $(1,s)$. They will have the required divergences and satisfy
$$
 r_{ij}=(y_i-y_j)\cdot J_{ij}
       =\frac{\rho w_i}{3g\sum_h w_h}\asymp\frac{\rho w_i}{kg},
 \qquad |J_{ij}|\le\frac{C w_i}{kg}.                              \tag{7}
$$
The sum of the weights is of order $k$ since a fixed compact strict contact interval contains order $k$ mesh cells. Treat each auxiliary triple independently. It is to receive the fraction $1/g$ of each contact demand and must have zero divergence at its own three vertices. The entropy assignment in that subproblem has exactly the required sum $\rho/g$.

Start with $J_{ij}=r_{ij}(y_i-y_j)/|y_i-y_j|^2$. Correct each contact divergence by perpendicular edge additions, as in Section 6 of the resource theorem. Two unit perpendicular directions at that contact have an inverse bound $C(1+|t_i|)^2$, because some two signature differences have determinant at least one third of the triangle determinant in absolute value. Thus the edge corrections cost at most
$$
 \frac{C(1+|t_i|)^2}{kg}
       \left(e^{-\kappa |t_i|/2}+\rho w_i\right)\le\frac{C' w_i}{kg}.
$$
Here $|t_i|=O(\log k)$ and $\rho\le 1/k$. The three auxiliary residuals are $O(1/g)$, with zero sum and zero total pairing with their signatures.

These last residuals can be corrected without adding links. Select order $k$ disjoint triples of contact probes at bounded centers, one per member of each triple from three fixed separated subintervals of a compact strict contact interval on the hot lead. The contact signatures in each triple have a common second coordinate and uniformly separated first coordinates by the monotone base intercepts and $O(1/k)$ shifts. Divide the auxiliary residuals equally over these contact triples. For each complete bipartite graph on one contact triple and the auxiliary triple there is a uniformly bounded right inverse for perpendicular corrections with zero total and zero signature pairing. This yields edge corrections of order $1/(kg)$ on the selected contacts, where $w_i$ is bounded below.

Here is a direct rank proof. Write the three contact signatures $(a_i,b_0)$, the three auxiliary signatures $(a'_j,b'_j)$ and $d_j=b_0-b'_j$. A field $(u_i,v_i)$, $(U_j,V_j)$ annihilating the divergences of perpendicular corrections has its differences parallel to the edge signatures. Hence
$$
 d_j u_i+a'_j v_i-a_i v_i=d_j U_j-(a_i-a'_j)V_j .
$$
The matrix of rows $(d_j,a'_j,1)$ is invertible by noncollinearity. Thus $u_i,v_i,-a_i v_i$ are each affine in $a_i$ on three distinct arguments. It follows that $v_i$ is constant and $u_i$ affine. The original equations then force a common translation plus a scalar multiple of the signature field on all six vertices. Conversely these three dimensions always annihilate the image. The image therefore consists exactly of the loads with zero sum and zero pairing. The right inverse is uniformly bounded by continuity of the nine independent columns on the compact family of separated triples. This proves (7).

### From moments to scattering

On a contact-to-auxiliary edge write $q=(J_{ij})_2-X(J_{ij})_1$. The difference $y_i-y_j$ equals $(c_j-c_0)(-X,1)$, so
$$
 (c_j-c_0)q=r_{ij},\qquad |(J_{ij})_1/q|\lesssim1/\rho .
$$
Use the two windows $h\le\pm(s-X)\le2h$ with $h=c_*\rho$ for a sufficiently small fixed $c_*>0$. Both moment columns have the required $q$ sign and particle-to-$q$ ratios of opposite signs with magnitudes at least $1/(2h)$. Thus strictly positive coefficients realize the desired current. At unit transmission each window gives absolute $q$ at least $c w_i h^3/\theta$ by the derivative bound and $dx=ds/\theta$. Both coefficients are consequently bounded by
$$
 C\theta/(kg\rho^2).
$$
Split each over a sufficiently large constant times $r$ parallel channels, with probabilities strictly below one. Windows from a single partner list are disjoint since $g\le k$ and $\rho\le1/k$. Reserve separate modes for each of the bounded number of partner lists and a separate mode for every external contact. The operations are now disjoint reciprocal two-mode unitary blocks. This gives the claimed $O(k)$ probes, $O(kr)$ modes and $O(kg)$ internal links.

When $r$ is bounded, pad every probe to a common bounded mode count by reflection. Use the simultaneous cyclic relabeling of [the contact completion proof](../2026-12-19-contacts/contact.md) on finitely many energy pieces, equating the integrated moments of each channel on every share. Every one-mode copy then balances separately. Each original internal pair becomes at most a bounded number of copy pairs. This proves the one-mode version with the same count orders, retaining all temperatures. Distinctness of the resulting copies is not required.

## 5. Choosing the budgets

First take $T_0$ large enough for Section 4 and the bounded-temperature tangent construction of Section 6 of the resource theorem. For finite $T\ge T_0$ use $\theta=T_0/T$. The case $T=\infty$ follows by taking the ceiling sufficiently large for each fixed pair of budgets.

For (1) take
$$
 \rho=\max\{K^{-2},(CT)^{-1/2}\},\qquad
 k=\min(K,\lfloor 1/\rho\rfloor),\qquad
 W=\theta/\rho^2,\qquad g=\min(k,\max(1,\lceil W/k\rceil)).
$$
Then $k^{-2}\le\rho\le k^{-1}$ for sufficiently large budgets. Indeed when $k<K$ we have $k\le1/\rho<k+1$. Also $W\le T_0 C$ and $W\le\rho^{-2}$, so $W=O(k^2)$ using $C\le K^2$. Thus $r$ stays bounded. Section 4 yields $O(k)$ one-mode probes and $O(kg)=O(k+W)=O(E)$ links.

For (2) first consider $N\le M\le N^3$. Use
$$
 k=g=N,\qquad \rho=\max\{N^{-2},(NMT)^{-1/2}\}.
$$
This satisfies the hypotheses of Section 4 and uses $O(N)$ probes and
$$
 O\left(N+\frac{\theta}{N\rho^2}\right)=O(M)
$$
modes. For $M\ge N^3$ the existing tangent construction gives the required $O(\max\{N^{-4},(NM)^{-1/2}\})$ loss, using only temperatures below a fixed ceiling. This is exactly the right side of (2) in this regime.

All bounds with counts up to fixed factors give the claimed upper budgets by applying the constructions at input counts divided by a sufficiently large fixed constant and rounded down. In (1) reduce $N,E$ together, and in (2) reduce $N,M$ together. The expressions on the right change by at most a fixed factor, uniformly in the temperature ceiling. This proves the proposed laws.

## 6. All temperatures can lie strictly between the lead temperatures

It remains to prove the constructions with ceiling 2. They also cover $2\le T\le T_0$ since the rates differ by at most a fixed factor there. Use the saddle price and endpoint bounds from Section 4 of the forest paper. We first record the derivative bounds
$$
 .5<Z_H'(x)<.56,\qquad .57<Z_C'(x)<.90,
$$
with uniform strict separation from $.57$ for the cold lower bound. Only the lower estimates need proof. For slope $r$ and displacement $L$ in the native lead coordinate $a$ that proof gives
$$
 \frac{dZ}{da}=1+\frac{r-U}{D},\qquad
 U=g(a)(e^L+e^{-L}-2).
$$
For $|a|\ge4$ we have $|L|\le .3355|a|+.276$ and $U\le e^{-.6645|a|+.276}<.093$. On $|a|\le4$ use $D\ge1+e^{-1.618}>1.19$. For $j/2\le|a|\le(j+1)/2$, $0\le j<8$, an upper bound for $U$ is
$$
 g(j/2)(e^{b_j}+e^{-b_j}-2),\qquad b_j=.3355(j+1)/2+.276 .
$$
These eight values are all less than $.15$. The [rational check](bounds.py) verifies the elementary bounds. They give the stated derivative estimates since $r>.2157$ on the hot contact and $r>-.3355$ on the cold one.

### Constant-slope approximation

Use $\theta=1$ in Section 4 with contact slopes $.57$ and auxiliary slopes $.97,.98,.97$. Pick noncollinear auxiliary centers, using distinct intercepts on the two equal slopes. The contact intercepts are strictly decreasing on each hot list and strictly increasing on each cold list with spacing at least $c/k$. The following explicit tail estimates replace the use of very small auxiliary slopes.

In the hot lead coordinate $a_H=(v+x)/2$ the optimizing displacement is $O(\log(2+|x|))$, and in the cold coordinate the return is $(1+s)x+O(1)$ by the [contact asymptotics](../2026-12-19-resource-rates/resources.md), Section 4. Hence the absolute contact intercept satisfies $|A_i|\le C+.10|t_i|$, and both the lead and contact logits have absolute value at least $.49|t_i|-C$ with the sign of $t_i$ in the tails. The original mesh and corrected shifts thus give $|b_i|\le Ck^{-1}e^{-.45|t_i|}$, using small enough $\kappa$. The crossing logit with any auxiliary has magnitude bounded by
$$
 C+\frac{.97}{.97-.57}\,.10|t_i|\le C+.25|t_i|.
$$
This follows directly by solving the two lines, with bounded auxiliary intercepts. Use $w_i=e^{-.30|t_i|}$ everywhere in (7). These bounds give exactly the required derivative and current estimates. The other steps work unchanged. This proves (1) at ceiling 2 with only three fixed temperatures, and (2) there for $M\le N^3$ since the needed reserve is of order $(NM)^{-1/2}$.

### Tangent approximation

For $M\ge N^3$ apply Section 6 of the resource theorem with its six auxiliary slopes distinct in $(.95,1)$ and noncollinear group centers as required there. These slopes exceed all contact derivatives. On the truncated mesh the hot derivative exceeds $1/2$ by at least $c/\log k$. Indeed $r-U$ has a fixed positive lower bound and $D=O(1+|a_H|)$ by the hot stationarity equation, since at either infinity the exponential with growing argument is multiplied by a Fermi factor tending to one. The contact slope perturbations $O(1/k)$ therefore keep every slope strictly between $1/2$ and 1. The rest of the construction, including the crossing separation from the auxiliary groups, is unchanged.

In particular, with the three displayed fixed temperatures and unlimited modes per probe, the [fixed-list lower bound](../2026-12-19-resource-rates/resources.md) and the constant-slope construction give optimal loss of order $N^{-2}$. With a mode cap $M\ge N$ the corresponding sharp order is $\max\{N^{-2},(NM)^{-1/2}\}$.
