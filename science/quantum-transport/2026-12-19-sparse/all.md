# Four simultaneous resource budgets for rational scattering

Use the [many-mode model](modes.md), now with at most $E$ unordered internal links. Each pair of probes counts once regardless of the number of modes that connect. Distinguish this from counting nonzero entries between individual modes. Write
$$
 p_*=\min\{N,k^2,\sqrt{Ek},E\},\qquad
 d_*=\min\{k,N,\sqrt E\}.
$$
Here $N$ bounds probe count, $M\ge N$ bounds total probe modes and $k$ bounds internal degree.

**Proposed theorem.** As $\min(N,k,E)\to\infty$ at arbitrary relative rates, the optimal power loss in the rational model satisfies
$$
 \boxed{\displaystyle
 \Delta^{\rm rat}_{N,M,k,E}\asymp
 \max\{p_*^{-4},\min(p_*^{-2},(M d_*)^{-1/2})\}.}                  \tag{1}
$$
Either matched heat convention is allowed. With $M=N$ the equality of budgets does allow the use of fewer than $N$ probes, with more modes concentrated at a few probes. This can save a logarithmic factor in links compared to [requiring one mode at every probe](joint.md).

The lower bound follows by combining three observations.

1. Choose one contacting column per contact probe. The [packing](selector.md) and [Gram matrix](joint.md) arguments apply to these columns. In the latter argument count a common probe **reservoir** whenever there is a common probe row. At each reservoir at most its degree plus one chosen columns can occur. Thus the number of contact probes is $O(1+p_*)$, using also the bound $2E+2$ since at most two isolated vertices can contact the leads.
2. At level $s$ let $n_s$ count probes with at least $s$ modes. The induced graph has at most $\min\{E,n_s^2/2,n_s k/2\}\le d_* n_s$ links. Sum over all positive integers $s$ to obtain
$$
                   \sum_{ij\ {\rm edges}}\min(M_i,M_j)\le M d_* .
$$
3. Apply the two lower bounds from [the many-mode proof](modes.md), Section 1, with these counts. This gives the asserted order from below.

For the upper bound we need to separate the cost of contacting the leads from the cost of exchanging currents between probes. A dense auxiliary graph need only have order $d_*$ vertices even if order $p_*$ contact probes are needed. The construction uses intermediate probes with slopes close to the tangent slopes to move the demands to this smaller graph.

## 1. The external selector and its costs

Fix a sufficiently small constant $\epsilon>0$ and take $n=\lfloor\epsilon p_*\rfloor$. Use the sizes of [the joint selector](joint.md), taking $L$ the least power of two at least $\min(n,\sqrt\epsilon\, k)$, $g=\lceil n/L\rceil$, $p=gL$. Thus $n\le p\le3n$ and $g\le L$. Use two copies, one per lead. Use the outer projection, tree splits and phase corrections only. Assign one distinct probe per leaf. Assign **all** the auxiliary ports in a given tree to the same probe as one of its leaves. Assign the pair hubs injectively to leaves, using an additional mode at each recipient. Each probe now has a selectable port even though some of its modes are never individually selected. No permutation or internal cycle layers are used in this external selector.

There are $2p$ probes and $O(p)$ modes. Within each tree no two leaves couple. All possible links internal to the tree therefore cost $O(L)$ per tree. Each of the $\binom g2$ pair hubs per side touches at most $O(L+g)$ probes. Each probe has at most one additional hub and at most one tree's auxiliary modes, so its degree is $O(L)$. Altogether this takes
$$
              O(p+g^2 L)=O\big(p+p^2/(\sqrt\epsilon\, k)\big)
                          =O((\epsilon+\epsilon^{3/2})E)
$$
links and maximum degree $O(\sqrt\epsilon\, k)$. This is where sharing states within a reservoir saves links. The direct lead operation uses the phase-corrected lead congruence of the joint selector. No other mode at a contact probe affects its ideal external demand.

For loss $O(p^{-2})$ the [constant-contact cycle](selector.md), Section 5, applies with $p$ paired pieces. Use two extra modes per probe, one for each incident internal edge. Implement each of these edges by an independent two-mode rational gate on its own modes. Thus there is no extra support cost from rational interpolation. The selector uses the same fixed external schedule on the correcting ball and all extra transmission from it vanishes in the integrated limit. Use the same four external controls, spanning path, and exact restoration. This costs $O(p)$ more links and modes and constant additional degree. In particular $M\ge N$ suffices upon choosing $\epsilon$ small.

## 2. A coarse partition with two intermediaries per cell

It remains to give loss $O(\rho)$ for
$$
              p^{-4}\le\rho\le p^{-2},\qquad
              d=\min(p,\lfloor\sqrt\epsilon\, d_*\rfloor)
$$
using $O(1/(d\rho^2))$ modes and $O(p+d^2)$ additional links. Since $d_*\le p_*\le d_*^2$ and $p_*\le k d_*$ we have
$$
           c\sqrt p\le d\le p,\qquad p/d\le 1+C\sqrt\epsilon\,k
$$
with absolute constants for sufficiently large budgets. In particular $p/d=O(d)$.

Use [the resource theorem](../2026-12-19-resource-rates/resources.md), Section 4, with the same small decay parameter $\kappa$, cutoff $10\log p/\kappa$ and coordinate of derivative $\exp(-\kappa |x|/50)$. Insert the direct boundaries, zero, control boundaries and curvature zeros of both contacts. On the contact portions partition each remaining interval into cells of transformed length at most $C_0/d$ by a uniform grid on that interval. Take $C_0$ large and fixed so there are at most $d$ cells for large $d$. End intervals may be shorter. For a cell with physical midpoint $t$ put
$$
          u=1+|t|,\qquad H=e^{\kappa|t|/50}/d .
$$
Its physical length is at most $C_1 H$, with $H\le p^{1/5}/d=o(1)$. Indeed even using the worst inverse derivative on the entire cutoff gives an $o(1)$ upper bound, so within the cell the inverse derivative changes by a bounded factor. Subdivide each coarse cell into pieces of equal physical length for a total of exactly $p$ fine cells, giving each coarse cell either the floor or the ceiling of $p$ divided by the number of coarse cells. The latter number is comparable to $d$ by the positive length of a fixed contact interval. Thus each coarse cell contains $O(p/d)$ fine cells and their lengths are at most $C e^{\kappa|t|/50}/p$.

Give each fine cell one leaf per lead, with its logit equal to the tangent at the fine center plus its grouped control shift. This uses the stationary contacts $Z_l$, with no slope adjustment at the leaves. The four targets $(0,0,\rho,Q_*)$ and invertible controls follow exactly as in the resource theorem. The correcting shifts are $O(p^{-2})$ and the ideal power loss is $O(p^{-4}+\rho)$. For a given coarse cell and lead write $Z=Z_l$, $G=F(Z(t))(1-F(Z(t)))$, and for a fine cell $i$ write $\ell_i$ for its length and $b_i=(b_{i1},b_{i2})$ for its demand. By (4) of that theorem the ideal current density is at most $C u G$ throughout this cell in absolute value. Indeed the difference between the affine price and $Z$ is $O(u)$ and the density $F(1-F)$ has log derivative of magnitude at most one. The same estimate holds for the corrected contact since its logit differs uniformly by $O(H^2)$. In particular
$$
 |b_{i1}|\le C\ell_i G u,\qquad
 |b_{i2}-t b_{i1}|\le C\ell_i G u H .                              \tag{2}
$$

For each coarse cell and lead add two intermediate probes without direct external demands. Use the logits
$$
      Z(t)+\big(Z'(t)+D(t)\big)(x-t)\ \pm B H^2,\qquad
      D(t)=\operatorname{sgn}(t)\operatorname{sgn}(Z'') A H ,
$$
where $Z''$ has fixed sign in the list, using sign one for an affine portion. Choose $A$ large compared with $C_1\sup|Z''|$, then $B$ large enough to dominate the bound on the error at $t$ in units of $H^2$. All slopes stay positive since $H=o(1)$. Between either intermediary and any of its fine leaves, the slope separation is comparable to $H$. The two crossings $X_\pm$ lie at distance $O(H)$ from $t$, on opposite sides and at least $cH$ apart. These conclusions follow by dividing the intercept differences at $t$ by the common slope difference.

## 3. Exact transfer to the intermediate probes

Put $V=e^{\kappa|t|/50}=dH$. Assign each of the two edges from leaf $i$ entropy
$$
                   r_i=c_2\rho\,\ell_i G V u^5 .
$$
Take $c_2>0$ fixed small enough that their sum is at most $\rho/2$, possible by exponential decay and the bounded cell lengths. Use the same orientation from leaf to intermediary on both edges. For an edge current $(J_\pm,W_\pm)$ prescribe
$$
 W_\pm-X_\pm J_\pm=q_\pm
       =\frac{r_i}{B_{\rm mid}-B_{\rm leaf}},
$$
where the denominator denotes the difference in logit slopes. This is precisely the required entropy pairing. Impose $J_++J_-=b_{i1}$ and $W_++W_-=b_{i2}$. Since
$$
                   \rho V u^4/H^2\le u^4 e^{-\kappa|t|/50}=O(1),
$$
we have $|q_\pm|\lesssim\ell_i G u H$. The two crossings are separated by at least $cH$. Solving the two equations after subtracting $t$ times the first from the second and using (2) gives
$$
         |J_\pm|\lesssim\ell_i G u,\quad
         |W_\pm-tJ_\pm|\lesssim\ell_i G u H,\quad
         |J_\pm/q_\pm|\lesssim H/(\rho V u^4).                        \tag{3}
$$
These bounds include fine cells with vanishing particle demand.

At each crossing use the pair of windows from [the many-mode construction](modes.md), Section 4, at displacements between $h$ and $2h$ on either side, with $h=c_3\rho V u^4/H$. By (3) they strictly bracket the target ratio for small fixed $c_3$. Also $h=O(H)$, so the density $F(1-F)$ along the intervening logits is comparable to $G$ and the slope separation is comparable to $H$. A unit transmission on either window therefore contributes at least $c G H h^3$ in absolute $q$. Both positive transmission coefficients needed are bounded by
$$
        C\,\frac{\rho\,\ell_i G V u^5/H}{G H h^3}
             =C'\frac{\ell_i H}{\rho^2 V^2 u^7}
             \ =\frac{C^\prime\ell_i}{d\rho^2 V u^7}.
$$
Use separate modes per edge with multiplicity the next integer strictly above the bound and strictly interior transmission fractions. Since $\sum_i\ell_i/(V u^7)=O(1)$ on each lead, this takes $O(p+1/(d\rho^2))$ modes. Each leaf has two links of this kind, and each intermediary has $O(p/d)$.

## 4. A smaller dense network

The demand at each intermediary for its remaining edges is the sum of the currents from its leaves. It is bounded by $C_m u^{-m}/d$ for every fixed $m$, by (3), the total leaf length $O(H)$ and the exponential decay of $G$ with the chosen $\kappa$. The total of these demands is zero. Their pairing with the signatures $(-A_i,-B_i)$ is the remaining reserve, in $[\rho/2,\rho]$, by subtracting the spent edge entropies from the original demand pairing.

We can now apply Section 6 of [the resource theorem](../2026-12-19-resource-rates/resources.md) with $d$ replacing its mesh parameter, the intermediaries replacing its contact probes and the remaining reserve as entropy budget. We give the necessary checks, since the reserve here may be much smaller than $d^{-4}$.

Take the same six noncollinear auxiliary groups of size $d$ with fixed separated slopes above all intermediary slopes and group intercepts of the prescribed signs. The intermediary lines have intercepts $O(\log(2+|t|))$ since $|t|H=o(1)$ and the tangent intercept has that bound. Their values at $t$ are $Z(t)+O(H^2)$. Thus an assigned auxiliary crossing $X$ has $|X|=O(\log(2+|t|))$ and again $X<t-c$ on the positive side, $X>t+c$ on the negative side for a fixed $c>0$. Within each auxiliary type paired with a fixed intermediary the crossings have separation at least $c'/d$ by the evenly spaced intercepts. This also holds between the auxiliary types.

For a fixed auxiliary probe order the intermediaries in each original transformed grid by increasing $|t|$, separately for each lead and choice of sign in $\pm B H^2$. For consecutive centers $t,t'$ the second line minus the first at the first crossing equals
$$
 \int_t^{t'} Z''(y)(X-y)\,dy
 +(D(t')-D(t))(X-t')-D(t)(t'-t)
 \ \pm B(H(t')^2-H(t)^2).
$$
The first three nonzero summands all have sign opposite to $Z''$, using the chosen sign convention also if the curvature vanishes identically. The third has size $A H(t)|t'-t|$. The last is $O(H(t)^2|t'-t|)$ by the exponential formula and bounded step lengths, so cannot offset even half the third for large budgets. The consecutive spacings $|t'-t|$ are at least $c'/d$ within each uniform grid with two or more cells. This follows from using the ceiling of the transformed interval length divided by $C_0/d$ as the cell count, and the transformed derivative is at most one. Dividing by the bounded strictly separated slope differences proves monotonicity and crossing separation at least $c''/d^2$ in each list. There are only a bounded number of lists.

Thus the demand, crossing and slope hypotheses used in that construction all hold. Specifically normalize the channel entropies to the remaining reserve with weights $(1+|t|)^{-m}$ on intermediary channels and one on auxiliary pairs. Resolve residual currents against triples and then the six auxiliary groups, exactly as in [the two-partition proof](modes.md), Section 3, with a single block of $d$ per auxiliary type. This gives currents of order at most the respective weight divided by $d^2$. The channels have entropy comparable to $\rho$ times that weight divided by $d^2$. Two windows of size $c_4\rho$ near each crossing bracket the prescribed currents, and all windows in a given list stay disjoint at a given vertex for sufficiently small fixed $c_4$, since $\rho\le p^{-2}\le d^{-2}$. The bound on $|X|$ allows $m$ sufficiently large that the Fermi density is bounded below by a constant times the weight on these windows. It follows as in Section 4 of the same proof that the needed multiplicity is at most $C/(d^2\rho^2)$ per probe per list, with common channels reused at disjoint energies. This argument needs only the upper bound on $\rho$. The total is $O(1/(d\rho^2))$ modes.

## 5. Exact realization and choice of budgets

Use the [rational gate approximation](../2026-12-19-contacts/rational.md) on the modes of Section 4 as one block. This adds at most $O(d^2)$ possible links and $O(d)$ degree, since this block has only $O(d)$ probe states. Use a separate block for each leaf-to-intermediary pair from Section 3. Take their direct sum with the external selector. There are $O(p)$ probes, the internal construction has a connected spanning tree, and every edge on it has two independent interior coefficients since each ratio was strictly bracketed. Hold all windows fixed. The four intercept controls together with the spanning tree controls have the same invertible derivative as in [the many-mode proof](modes.md). In particular the auxiliary and intermediate lines can be held fixed while varying the leaf intercepts at this step. Integrated uniform approximation followed by the same Brouwer argument restores the exact balances and heat, at power change less than $\rho$.

The probe, link and degree counts meet their respective upper budgets by taking $\epsilon$ small. Indeed $d\le p$, $d^2\le\epsilon E$, $d\le\sqrt\epsilon\,k$ and $p/d\le1+C\sqrt\epsilon\,k$. The comparison constants in these counts are independent of $\epsilon$. The mode count including the selector is bounded by $C/(d\rho^2)$ since $p d \rho^2\le1$. Fix such a constant after fixing $\epsilon$. When $M\ge C p^4/d$ take
$$
             \rho=\max\{p^{-4},\sqrt{C/(M d)}\}.
$$
This meets the budget. Otherwise use the $O(p^{-2})$ cycle from Section 1. Since $p\asymp p_*$ and $d\asymp d_*$, the two regimes give exactly the order in (1). This proves the theorem without any bound on rational degree, delay, maximum modes per probe or precision of small transmissions.
