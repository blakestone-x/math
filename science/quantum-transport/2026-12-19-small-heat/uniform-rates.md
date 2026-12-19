---
title: "The joint price of voltage, probe count and channel count at small heat"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

# 1. A uniform law

Consider reciprocal full-line thermoelectric scattering with one mode per external lead, lead temperatures $H>C>0$, chemical potentials $0,V$ and $k_B=h=1$. Each internal Fermi reservoir, or probe, has its own positive temperature and separately balances particles and energy. Use at most $N$ probes and at most $M$ probe modes in total, including modes used at contacts. Allow all reciprocal links and arbitrary states. Let $p_\infty(q)$ be the [unrestricted reciprocal power supremum](../2026-12-19-jeffreys/frontier.md) at fixed small heat $q>0$. Denote the power supremum subject also to the probe and mode limits and the voltage ceiling $0<V\le\bar V$ by $p_{N,M,\bar V}(q)$. The ceiling may be infinite.

**Proposed joint theorem.** With no restrictions on the relative rates of $q\downarrow0$, $N\to\infty$, $M\ge N$ and $\bar V\to\infty$,
$$
 \boxed{\displaystyle
 p_\infty(q)-p_{N,M,\bar V}(q)
 \ \asymp\
 \max\left\{\frac{q^2}{\bar V^2},\frac{q^4}{N^4},
      \min\left(\frac1{N^2},\frac{q^{3/2}}{\sqrt{NM}}\right)\right\}.} \tag{1}
$$
The same statement holds under a positive heat cap $q$. It also holds if $V$ must equal the specified finite $\bar V$. The comparison constants depend only on $H,C$. The upper bounds on power allow arbitrary reciprocal probabilities. The matching constructions allow distinct Fermi states and symmetric passive rational scattering of unrestricted finite order. In the one-mode-per-probe model take $N=M$. The law concerns **growing** reservoir count. The two-reservoir logarithmic penalty is absent here.

With the voltage ceiling removed, the terms of (1) have the following meaning.

* For $NMq\ll1$ the loss from the reversible power $\eta q$, where $\eta=(H-C)/H$, has order $q^{3/2}/\sqrt{NM}$.
* For $NMq\gg1$ the best engine attains the unrestricted first correction $\eta q-Aq^2+o(q^2)$, where $A=(H+C)/((\pi^2/3)H^3)$. The remaining loss in (1) is strictly smaller than $q^2$.
* With one mode per probe the loss relative to $p_\infty$ has order $\min\{N^{-2},q^{3/2}/N\}$. The two strategies exchange at $N\asymp q^{-3/2}$. These are losses to the unrestricted frontier at the **same** heat.
* To reach the fastest order $q^4/N^4$, one needs both $\bar V\gtrsim N^2/q$ and $M\gtrsim N^7/q^5$, which also suffice. The [unlimited-mode approximation theorem](quantization.md) computes the best constant in the absence of both constraints.

Thus the [fixed-heat resource rates](../2026-12-19-resource-rates/resources.md) and the [growing-budget efficiency law](crossover.md) have a common extension in which the prefactors in heat matter. The proof uses the crossing estimate of the latter and the shared groups in Section 5 of [the high-voltage result](voltage-resources.md). The uniform bounds in heat are additional work. In particular auxiliary crossings must be separated on a scale set jointly by heat and entropy, and contact approximation has to continue past arbitrarily small heat on the entire energy line.

# 2. Lower bounds on the loss

Write $\Delta=p_\infty(q)-p$ at exact heat $q$, and let $R$ be the internal entropy, the sum of $T_{ij}(z_j-z_i)(F(z_i)-F(z_j))$ integrated over all probe pairs. Here $z_i=\beta_i(E-\mu_i)$, $F=(1+e^x)^{-1}$ as a function of its argument and $T_{ij}$ are symmetric total transmissions. The voltage and internal entropy terms can both be retained in the [frontier inequality](../2026-12-19-jeffreys/frontier.md), since the internal exchanges have zero lead reward. For $p\ge\eta q/2$ this gives, with a constant $c>0$,
$$
 \Delta\ge c\left(\frac{q^2}{(1+V)^2}+R\right). \tag{2}
$$
This follows from the derivative of the scalar frontier equation, which stays bounded above and away from zero in magnitude near the origin. The $q^4/N^4$ obstruction follows directly from [the approximation theorem](quantization.md), already allowing unbounded voltage and modes.

Suppose for contradiction that $\Delta=o(E)$ where
$$
 E=\min(N^{-2},q^{3/2}/\sqrt{NM}).
$$
Then $p\sim\eta q$ and $\Sigma=(\eta q-p)/C=O(q^2)+o(E)$. If $NMq\to0$ on a subsequence, the [uniform cut bound](../2026-12-19-many-probes/sharp_many.md) at the actual relative deficit $\delta'=1-p/(\eta q)$ gives
$p\lesssim NM(\delta')^2$, whence $\eta q-p\gtrsim q^{3/2}/\sqrt{NM}\gg q^2$, a contradiction. Thus we may take $NMq$ bounded below. In particular $\Delta=o(q^2)$ and $\Sigma=O(q^2)$.

We now show that the weighted current $W$ across the internal graph in Section 2 of [the growing-budget proof](crossover.md) still satisfies
$$
 W=q/H+o(q) \tag{3}
$$
even for arbitrarily large $N$. Use the same weights $\chi_i=\operatorname{clip}_{[0,1]}((\beta_i-1/H)/(1/C-1/H))$ and prices $(1-\chi_i)z_i$. By probe balances $W$ equals the price pairing with the incoming contacts. Replacing $z_i$ there by its lead logit $x$ costs at most $\Sigma$. The absolute $x$-weighted current on $|x|>B$ is at most
$$
 2\Sigma+\left(\Sigma T_l\int_{|x|>B} x^2 e^{-|x|/2}\,dx\right)^{1/2}
$$
at either lead, independently of $N$ as proved there. The direct contact on compact intervals contributes $o(q)$ by the fixed lead slope difference. Indeed where the logit gap is at least $q^{3/4}$ its absolute current is at most $\Sigma/q^{3/4}$, and otherwise it is confined to length $O(q^{3/4})$ with density $O(q^{3/4})$.

For the other contacts fix a compact lead interval. We need the stronger hypothesis $\Delta=o(N^{-2})$ here. In the frontier proof use its own tilted heat and charge prices. The internal entropy and all contact reward losses on the fractions actually used can be retained together, since the direct estimate only charges the positive part of its own support. More explicitly the lower entropy estimate with offset $d=\kappa q/(1+V/(H-C))$ still holds with $R$ and the integrated contact losses added to its right side, by the same sum over pairs. Thus on this compact interval
$$
 \sum_i\int T_{li}\min(1,|z_i-Z_l|^2)\,dE\lesssim\Delta ,
$$
where $Z_l$ is the pointwise maximizing contact logit at these prices. The quadratic estimate follows from strict local curvature of the reward near the optimizer and coercivity at large logit, uniformly on compacts. Its physical derivative tends uniformly to $1/T_l$ by the small-price expansion. Choose a tolerance $a_q$ with $\sqrt\Delta\ll a_q\ll1/N$. The total transmission measure with error above $a_q$ tends to zero. For a probe whose slope differs from $1/T_l$ by at least fixed $d_0>0$, the remaining part lies on length $O(a_q/d_0)$ by monotonicity of the difference. Summed over probes, the total measure tends to zero. Cauchy–Schwarz using $\Sigma=O(q^2)$ and $|F'|\le1/4$ shows that the absolute weighted current of these probes is $o(q)$. The other weights differ from the lead weights by $O(d_0)$ and the total absolute weighted current is $O(q)$. Sending $d_0\downarrow0$ and $B\to\infty$ proves (3).

The internal cut inequality of that proof gives $W\le tR+C_1 NM/(t-C_2)^2$ for $t>C_2$. Take $t=C_3\sqrt{NM/q}$ with $C_3$ sufficiently large. Equations (2)–(3) imply $\Delta\gtrsim R\gtrsim q^{3/2}/\sqrt{NM}$, a contradiction. These sequential arguments prove all lower estimates at exact heat. Under the cap any competitor with $\Delta$ smaller than the proposed scale uses heat $q'\sim q$ by the positive limiting slope of $p_\infty$ and the fact that the scale in (1) is $o(q)$. Apply the lower estimates at $q'$ and monotonicity to conclude.

# 3. Contact estimates uniform in small heat

The constructions use a working heat $Q\to0$ and a subsequent common transmission multiplier $\tau=q/Q\le1$. Let $V$ be any prescribed voltage tending to infinity. With no ceiling one can choose it arbitrarily large. Use no direct exchange at the finite-band stage. Let $p_*=p_\infty(Q)$ and let $Z_l(x)$ be the zero-charge optimal scalar partner logit on lead $l$, where now $x=E-\mu_l$ is the **physical centered energy**. Its signed dimensionless heat is $u_H=Q/H^2$ or $u_C=(p_*-Q)/C^2$. Its scalar heat price is $t_l=J'(u_l)$.

We record three estimates uniform in $Q$.
$$
 \begin{aligned}
 |Z_l(x)-x/T_l|&\le C_4 Q|x|,\\
 |Z_l'(x)-1/T_l|&\le C_4 Q,\qquad
 |Z_l''(x)|\le C_4 Q^2 .
 \end{aligned} \tag{4}
$$
They follow from (10) of [the approximation paper](quantization.md). The curvature has sign $-\operatorname{sign} x$ off zero for small $Q$. On compact intervals this follows by the differentiable expansion of the scalar shift through order $Q^2$, with one extra derivative at zero. In the dimensionless coordinate $s=x/T_l$ its nonlinear term is $-t_l^2\psi(s)/16$, where $\psi''>0$ on the positive half-axis and $\psi'''(0)=3$. All profiles are odd. The Taylor expansion holds in $C^3$ on compacts by smoothness. To verify the tails, write $P(s,\ell)=t_l s$ for the stationarity equation of that paper, with $\ell=Z_l-s$ and $|t_l|\le1/4$. For large positive $s$,
$$
 \frac{d^2\ell}{ds^2}
     =-\frac{P_{\ell\ell}(\ell')^2+2P_{s\ell}\ell'+P_{ss}}{P_\ell}.
$$
Here $P_s=g(s)(e^\ell+e^{-\ell}-2)=O(t_l^2)$, $P_{s\ell}$ has the sign of $\ell$, and $\ell'=(t_l-P_s)/P_\ell$ has that same sign for small $Q$. Also
$P_{\ell\ell}=(1-F(s))e^\ell-F(s)e^{-\ell}\gtrsim e^\ell$ since $|\ell|\le s/4$, and $P_\ell\lesssim1+e^\ell$. Hence $P_{\ell\ell}(\ell')^2\gtrsim t_l^2 e^{-s/4}$ while $|P_{ss}|\lesssim t_l^2 s^2e^{-3s/4}$. This proves strict negative curvature on the positive tail, uniformly.

**A graded mesh.** For an integer $n\to\infty$ place $n$ cells on each half of each lead. In $s=|x|$ the consecutive inner endpoints are
$$
 s_j=L_0\log(n/j),\qquad j=n,n-1,\ldots,1,
$$
with the last cell extending to infinity. Here $L_0=40/\kappa$ and $\kappa>0$ is a small fixed tail rate, depending only on $H,C$. Subdivide also at $|x|=1,2$. Use one label per resulting nonempty cell and its **inner endpoint** $x_i$ for the line anchor. Each finite width is at most $2L_0/j$. The number of labels is $O(n)$.

Let the desired unscaled entropy reserve be of order $\rho$ with
$$
 Q^4/n^4\le\rho\le Q^2,\qquad Q/V\le\sqrt\rho,\qquad
 nh\le c_0,\quad h=\rho/Q , \tag{5}
$$
where $c_0$ is a sufficiently small fixed constant. We will arrange this inequality through the choice of $n$. Within each half-axis and lead, split the lists at $|x|=1,2$. In each list rank the anchors in order of increasing $|x_i|$ starting at $j'=1$. Let $s$ denote the sign of $Z_l''$ on that half, $\sigma$ the sign of the half. Use the line
$$
 L_i(x)=Z_l(x_i)+\big(Z_l'(x_i)+\sigma s\,j'h\big)(x-x_i). \tag{6}
$$
The slope perturbation is at most $O(nh)$, leaving uniformly positive slopes. The value error on that cell obeys
$$
 |L_i(x)-Z_l(x)|\le C_5\left(Q^2 |x-x_i|^2+nh|x-x_i|\right).
$$
Since $h\le\sqrt\rho$ and $Q^2/n^2\le\sqrt\rho$, on a finite cell the error is bounded by $C_6\sqrt\rho\,e^{2|x_i|/L_0}$. On the last cell retain the displayed polynomial bound in $|x-x_i|$. All intervening logits between the line and the ideal profile grow at least linearly with $|x|$ away from a fixed compact set, by (4), the anchor value and the direction of the cell. Choosing $\kappa$ small, the reward Hessian with respect to partner logit, and the first derivatives of both centered moments, are bounded by constants times $e^{-2\kappa|x|}$ along these segments. Thus the two contact moment errors per lead are $O(\sqrt\rho)$, and the integrated reward loss is $O(\rho)$ by stationarity. On the final cell these bounds follow also by direct integration since $e^{-\kappa s_1}=n^{-40}$ and $Q^2+nh\le(n^2+n)\sqrt\rho$.

Choose target power
$$
 p=p_*-D_0\rho
$$
for a sufficiently large fixed $D_0$. Relative to the zero-charge ideal actions, the centered moment targets have changes $O(Q/V+D_0\rho)$. Vary the two grouped intercepts on $[-2,-1]$ and $[1,2]$ per lead. The Jacobians converge to the two columns $\int_I(1,x)g(x/T_l)\,dx$, independent by their separated means. Consequently $O(\sqrt\rho+D_0\rho)$ shifts restore the exact currents by the inverse function theorem, with inverse bounds uniform in the limits. Use common shifts within each affected list. The same estimates now give integrated reward loss $\mathcal E\le C_7(\rho+D_0^2\rho^2)$. For fixed large $D_0$ the full entropy reserve before internal completion is
$$
 R=\frac{1+t_C}{C}D_0\rho-\mathcal E\asymp\rho . \tag{7}
$$
This follows by subtracting the actual lead reward minus entropy at heat $Q$ from its ideal value at $p_*$, at the same zero-charge prices. No charge term occurs. Also $p=\eta Q-O(Q^2)>0$.

Each contact's incoming particle and centered energy vector $b_i$ satisfies
$$
 |b_i|\le C_8(Q/n)e^{-\kappa|x_i|},\qquad
 \sum_i |b_i|\lesssim Q. \tag{8}
$$
Indeed the ideal particle density with its first moment is bounded by $C Q e^{-2\kappa |x|}$ by (4), and the logit errors just estimated have $\sqrt\rho\le Q$. Multiply by the graded cell width on finite cells and integrate directly on the last tail. These estimates persist under sufficiently small generic intercept perturbations followed by re-solving the four control equations. As in [the fixed-heat proof](../2026-12-19-resource-rates/resources.md), Section 8, each individual compact control column is $O(1/n)$, so a perturbation of one intercept inside such a group cannot be canceled by the re-solved grouped shift for large $n$. This permits distinct signatures.

# 4. Carrying the internal currents

The following cost before fitting the budgets is the key estimate:
$$
 \text{probes}\ \lesssim n,\qquad
 \text{probe modes}\ \lesssim n+\frac{\tau Q^3}{n\rho^2}. \tag{9}
$$
The factor $\tau$ arises from scaling all transmissions by the same amount **before** rounding channel counts. We give the details for the distant lead regions because a crude bound using absolute energy moments would grow with $V$.

**Geometry.** In each lead's own centered energy introduce the six groups of $n$ auxiliary probes of Section 6 of [the resource proof](../2026-12-19-resource-rates/resources.md). Their slopes are separated by fixed positive gaps and are larger by a fixed margin than all contact slopes. The two triples of centers have respectively high positive and low negative intercepts and noncollinear signatures. In each group choose equally spaced small intercept offsets in a fixed interval. Join every contact to every member of the corresponding triple according to the half-axis, and all distinct groups to one another.

For a contact and a partner, the crossing $X_i$ in centered physical energy satisfies
$$
 \sigma(X_i-x_i)<-c_1,\qquad
 |X_i|\le C_9\big(1+(Q+nh)|x_i|\big).
$$
The first estimate uses the intercept and slope margins at the anchor, even at zero. The second follows from (4) and (6) by computing the intercept at zero. For a fixed partner the crossings in one list are monotone with spacing at least $c_2 h$. Indeed the next contact line minus the current one at $X_i$ is
$$
 \int_{x_i}^{x_{i+1}} Z_l''(r)(X_i-r)\,dr+
 \sigma s h(X_i-x_{i+1})-\sigma s j'h(x_{i+1}-x_i).
$$
All nonzero terms have sign $-s$, and the middle term has magnitude at least $c_1h$. Divide by the uniformly bounded positive slope difference. The common grouped corrections cancel. Make any generic perturbations for distinctness small enough to retain half the spacing at each fixed design. In a list of auxiliary partners facing a fixed contact or another group the crossing spacing is at least a fixed multiple of $1/n$, by their intercept spacing.

Use also three **shared** groups of $n$ probes with logits $a_i+c_i E/V$, as in Section 5 of [the high-voltage proof](voltage-resources.md). Use three fixed positive distinct $c_i$ values with noncollinear centers in the scaled coordinate, small equally spaced intercept offsets and a fixed intercept separation between the first two groups at both $E=0,V$. Connect each shared probe to all members of a local auxiliary triple at each lead. In each local centered coordinate the shared intercepts stay bounded and the slopes are $c_i/V$. Crossings on these links are bounded and have spacing at least a constant times $1/n$ as either partner varies in its group. Use separate partner lists for the different groups and for the two lead regions. Their total number per probe stays bounded.

**Demands.** In any chosen energy coordinate use signatures $y_i$ equal to the negative logit intercept and slope. The contact demands $b_i$ in (8) must be carried out by the internal links. They sum to zero in physical particle and absolute energy coordinates, and their total pairing with signatures is the reserve $R$. This pairing is unchanged by transforming both vectors and signatures to a new affine energy coordinate.

At each lead treat the shared probes as extra demands $d_i^l$ in the local coordinate, chosen so that
$$
 \sum_{\rm shared}d_i^l=-\sum_{\rm contact} b_i,\qquad
 \sum_{\rm shared}y_i\cdot d_i^l
       =R/3-\sum_{\rm contact}y_i\cdot b_i .
$$
Both right sides are $O(Q)$ by (7), (8) and $|y_i|\lesssim 1+|x_i|$. Give each shared probe an equal part of the desired vector total, then shift opposite particle totals between the first two groups, uniformly among their members, using the fixed separation of their mean intercepts. This realizes both constraints with loads $O(Q/n)$ each.

For each local graph assign a positive entropy to each edge. Give every original contact edge an amount comparable to $\rho w_i/n^2$, $w_i=e^{-\kappa|x_i|/3}$, and to every other edge an amount comparable to $\rho/n^2$. Normalize to total $R/3$ using a bounded factor bounded away from zero. Start with the edge vectors along $y_i-y_j$ having these pairings. Then correct perpendicularly to achieve the required divergences. The uniform bounds are
$$
 |c_{ij}|\lesssim Q w_i/n^2\quad\text{on original contact edges},\qquad
 |c_{ij}|\lesssim Q/n^2\quad\text{otherwise}. \tag{10}
$$
Here is the argument for these bounds. Split each contact residual evenly among $n$ triples of its partners. The directions perpendicular to signature differences to two members of any triple can be chosen with inverse bounded by $C_{10}(1+|y_i|)^2$ using their nonzero triangle area. The contribution of (8) easily absorbs this polynomial in $|x_i|$ into $w_i$. For the starting currents use $h(1+|x_i|)^2=O(1)$ by (5) and $|x_i|\lesssim\log n$. The same solution for shared demands uses bounded signatures. The remaining loads on auxiliary probes are $O(Q/n)$ with zero total and pairing. The grouped inverse in Section 6 of the resource proof gives edge corrections $O(Q/n^2)$. It resolves zero-sum deviations within a group toward two other groups, spreads each group total over $n^2$ edges and corrects small offsets by a geometric series. Its constants depend only on the fixed centers and their small offset ranges. This proves (10).

The remaining demands on the shared probes in $s=E/V$ are
$$
 b_i^*=-\sum_{l=H,C}
  \left((d_i^l)_1,\ \frac{\mu_l}{V}(d_i^l)_1+\frac{(d_i^l)_2}{V}\right).
$$
They sum to zero by absolute conservation, have total pairing $R/3$ by subtracting the two local pairings and are $O(Q/n)$ per node. Join the three groups by all intergroup edges in $s$. The same construction with entropy shares comparable to $\rho/n^2$ gives (10) with weight one, using the noncollinear triple and the same centered inverse. Crossings have bounded locations and spacing at least a fixed multiple of $1/n$ in their respective partner lists.

**Transmission.** On any used edge let $X$ denote its crossing in the chosen coordinate and $w$ its weight, equal to one away from the original contact edges. Its prescribed moment relative to $X$ is comparable in absolute value to $\rho w/n^2$ by the fixed slope gaps, and the particle-to-relative-moment ratio has magnitude $O(Q/\rho)=O(1/h)$. Two windows on opposite sides of $X$ at distances between $c_3 h$ and $2c_3 h$ strictly bracket this ratio, by taking $c_3$ small. The two integrated columns are independent. As in Section 5 of [the growing-budget proof](crossover.md), on either window the relative moment has the needed sign. Its magnitude at unit transmission is at least $c_4 w h^3$. Indeed the Fermi derivative between the logits has magnitude at least a constant times $w$ since the crossing logits are bounded by $C_{11}(1+(Q+nh)|x_i|)$ on contact edges and are uniformly bounded elsewhere. Fix $c_0$ in (5) sufficiently small for this weight bound, then use sufficiently small $Q$. All constants in the crossing and slope estimates can first be fixed under a loose upper bound on $nh$ preserving positive slope margins.

Consequently the required positive transmission coefficients are
$$
 O\left(\frac{\rho}{n^2 h^3}\right)
 =O\left(\frac{Q^3}{n^2\rho^2}\right).
$$
On the shared-group edges in $s$ also divide the transmission by $V$ to account for $dE=V\,ds$. Multiply every external and internal coefficient by $\tau$ to scale both heat and power. On each list split internal coefficients over an integer number of channels strictly larger than the scaled coefficients. The spacing estimates and (5) ensure that, with $c_3$ sufficiently small, the same channels can be used at the disjoint energies of each partner in that list. A separate lead channel per contact suffices. The bounded number of lists proves (9). Every active pair is implemented by a reciprocal unitary two-mode block.

# 5. Fitting the budgets and the heat

We first achieve, for any prescribed large $V$,
$$
 p_\infty(q)-p_{\rm actual}\ \lesssim\
     \max(q^2/V^2,q^4/N^4,q^{3/2}/\sqrt{NM}). \tag{11}
$$
Choose constants $a>0$ sufficiently small and $B_1>1$ sufficiently large, independent of all budgets. Set
$$
 \begin{aligned}
 n&=\left\lfloor a\min\{N,V^2/q\}\right\rfloor,\\
 Q&=\max\{q,\sqrt{B_1 q/(nM)}\},\qquad \tau=q/Q,\\
 \rho&=\max\{Q^4/n^4,\ Q^2/V^2,\ \sqrt{B_1\tau Q^3/(nM)}\}.
 \end{aligned} \tag{12}
$$
Then $n\to\infty$, $Q\to0$ and $\rho\le Q^2$ by the definition of $Q$. The three contributions to $nh=n\rho/Q$ are bounded by
$$
 Q^3/n^3,\qquad a+\sqrt{B_1nq/M}/V^2,\qquad
 \sqrt{B_1nq/M},
$$
respectively. Hence (5) holds for small $a$ and sufficiently far along the limit. The constants in (9) are fixed under (5), independently of $a,B_1$. They give probe count at most $N$ and mode count at most $M$ by first taking $a$ small so the terms proportional to $n$ cost at most half either budget, then $B_1$ large so the second term fits.

When $Q=q$, the loss is $D_0\rho$. If $n\asymp N$ the bound (11) is immediate. If $n$ is cut down by the ceiling, $n\asymp V^2/q$ and $M\ge N\gtrsim V^2/q$, so both the first and third terms in $\rho$ are $O(q^2/V^2)$. When $Q>q$ the ceiling cannot have cut down $n$ for large $V$, and $n\asymp N$. Then $p_{\rm actual}=\tau(\eta Q-O(Q^2))=\eta q-O(qQ)$ with $qQ\lesssim q^{3/2}/\sqrt{NM}$. This proves (11) in every case.

**The second strategy.** It remains to achieve $O(q^2/V^2+N^{-2})$ when $N^{-2}<q^{3/2}/\sqrt{NM}$. This condition implies $N>q^{-3/2}$ since $M\ge N$, so $N^{-1}=o(q)$. Use $Q=q$, $n=\lfloor a N\rfloor$ and the same graded mesh as before, but start with constant logits at each finite cell's inner endpoint. Omit the last infinite tail of each half. The errors in centered moments are $O(1/n)$ and the integrated reward loss is $O(1/n^2)$ since the ideal slopes are uniformly bounded and each finite cell has width $O(n^{-1}e^{|x_i|/L_0})$. The omitted optimal tails cost $O(n^{-2})$ by exponential decay. Use $\rho=n^{-2}+q^2/V^2$. The same four grouped shifts yield the exact moments at power $p_*-D_0\rho$ with reserve comparable to $\rho$ by (7). Perturb and restore the shifts so all corrected intercepts are distinct.

The one-mode realization of Section 5 of [the high-voltage proof](voltage-resources.md) now applies at each fixed $n,V,q$. Give the contact probes common slope $\theta>0$, one auxiliary slope $2\theta$, and correct the four shifts for exact moments. In $s=\theta E$ the signatures are noncollinear at the limiting $\theta=0$ and the rescaled demands have positive total pairing. Use finitely many disjoint internal windows away from zero in $s$ with two independent moment controls on every edge. Their coefficients stay bounded as $\theta\downarrow0$ for this fixed design. In physical energy multiply by $\theta$ and take it sufficiently small so the windows are disjoint from all contacts and coefficients are strictly below one. This uses one mode per probe, and fits the budgets for small $a$. It proves the second strategy, hence (1). For an infinite ceiling take $V$ large enough that its contribution is negligible.

**One-mode and rational versions.** For the first strategy with $N=M$ apply the connected splitting of Section 5 of [the growing-budget proof](crossover.md), counting its constant overhead already in (9). We specify the controls needed here. At fixed design truncate the final infinite external cells arbitrarily far out, and decrease external transmissions slightly if necessary. The four grouped intercept shifts restore exact lead targets, and the internal tree controls restore probe balances with arbitrarily small changes since the removed tails carry vanishing moments. Use a finite control ball inside all strict transmission margins. Each lead has two separated intervals with particle current of strict sign on each, by the nonzero heat and finite piecewise analytic construction. Include these subdivisions and all internal windows separately in the Hobby–Rice partition. Parallel labeling with two offsets on one chosen edge connects the copy graph. Four grouped external transmission factors span the lead moments, and two independent controls per tree edge restore all probe balances except one, which follows by conservation. This rank also permits arbitrarily small perturbations of intercepts to separate any repeated states. The mode count changes by at most a fixed factor, since each probe initially uses at most $O(1+\tau Q^3/(n^2\rho^2))$ channels and we can pad to a common power of two in that range.

The same control argument, with no splitting if not required, works for either strategy. The [analytic gates](../2026-12-19-contacts/rational.md) converge uniformly in integrated moments on a sufficiently small closed control ball for each fixed target. Brouwer with the invertible finite-band controls restores all imposed equations at sufficiently large finite order. These steps do not change heat, power or bias. Exact-heat constructions also prove achievability under the cap.

# 6. Limitations

The exponent law (1) does not bound useful finite prefactors, the total number of resonances, delay, attainable temperatures, accessible energy range or fabrication errors. The construction uses very hot probe states in the one-mode branch, and shared probes with temperatures proportional to the voltage in the other branch. Restricting to bounded temperatures, prescribed temperatures, or a fixed energy band is a different resource problem. The result controls the gap to the unrestricted reciprocal frontier. It gives no positive limiting power at Carnot efficiency.
