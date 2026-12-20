# The three-probe lower bound when a lead has spare modes

Use [the three-probe density theorem](density.md) in the alternating case. Let $B\ge1$ bound the ratio of the largest to the smallest probe storage density. We prove a lower estimate on the normalized loss
$$
 L_B(\delta)= C-P_B(\delta)/D(\delta).
$$
This estimate applies even when some maximizing cut puts a singleton probe $i$ beside a lead $L$ opposite a lead $J$ large enough for the full simultaneous flows from $L,i$.

**Proposed bound.** With all mode counts and lead temperatures fixed,
$$
     L_B(\delta)\gtrsim
      \min\!\left\{\delta^{6/13},
        (\delta/B)^{1/5},
        \max\!\left(\delta^{13/28},\delta^{29/85} B^{-9/85},
                    \delta^{59/135} B^{-1/45}\right)\right\},       \tag{1}
$$
uniformly in $B$ as $\delta\downarrow0$. Also take the maximum with the universal [square-root estimate](../2026-12-20-programmed/root_gap.md).

The difficulty is that the singleton may switch its crossing from one side of the lead crossing to the other without crowding the opposite lead. Our price follows the crossings with the two opposite probes instead. A weighted average over these two crossings controls errors even when the opposite probes nearly coincide. We stop using this price at the smaller of two radii. At one radius the price can be removed at small cost, and at the other radius one can change back to using the lead crossing.

## 1. Scales

Let $q$ be the large supporting parameter of [the finite bound](../2026-12-20-moving-cut/cut.md), and put $t=1/q$. Use the notation of [the forced three-probe proof](forced-three.md), including the outer potential $V_o$, prices $p_i\ell_i$, orientation signs $\sigma_l$, lead crossing energy $E_0$, crossing logit $v$ and inventory coordinates $u_i$. As there restrict to $2\le v\le4$.

Write
$$
 d=\min\{t^{6/13},\max(t^{29/85} B^{-9/85},t^{59/135} B^{-1/45})\}.
$$
If $d<t^{13/28}$, use the earlier density estimate directly. Otherwise put
$$
 R=d^2,\qquad W=d q R^2,\qquad
 r_* =W^{2/3},\qquad r_c=W^6/t^7,\qquad
 a=\min(r_*,r_c),\qquad b=t/a.
$$
In particular
$$
       R\le a,\qquad a,b\to0,\qquad
       \frac{W^3}{t^3R}=q^6 d^{13}\le1,\qquad B W\le b^{4/3}.      \tag{2}
$$
Indeed $r_c\ge R$ is $d^{28}\ge t^{13}$ and $r_*/R\to\infty$. The last inequality holds if either
$BW\le t^{4/3}W^{-8/9}$ or $BW\le t^{32/3}W^{-8}$, which give exactly the two powers of $B$ in $d$. In particular $W/t=o(1)$ and $W/R=o(1)$. We will use $d$ as the parameter $\theta$ of the forced argument.

## 2. The joint price

Use the assignment switch from Section 1 of [the density proof](density.md). For each candidate singleton probe $i$ beside a lead $L$, let $j,k$ be the other probes, assigned to the other lead $J$. Write $r=r_{iL}$,
$$
   r_{il}^2=(\mu_i-\mu_l)^2+c(T_i-T_l)^2,\qquad
   Z=Z_{iL}=\mu_i-\mu_L+v(T_i-T_L),\qquad c=\pi^2/3.
$$
For an endpoint $j$ near $J$ define $Y_j$ as the displacement from $E_0$ of the crossing of $L,j$. This is smooth near $u_J$ by the lead slope gap and vanishes at $u_J$. Multiply by a smooth compact cutoff supported in this neighborhood and equal to one near $u_J$, extending by zero. Multiply also by a smooth cutoff zero on $r_{jJ}\le\varepsilon b$ and one on $r_{jJ}\ge2\varepsilon b$, with $\varepsilon>0$ a sufficiently small constant. Denote the modified function by $y_j$. It has first derivatives $O(1)$ and second derivatives $O(1/b)$ in inventory coordinates, with constants allowed to depend on $\varepsilon$. Use the same function for $k$.

Use the smooth sign $S$ of the forced proof, constant outside $[-\kappa,\kappa]$. Put
$$
 Z_j'=Z+(T_i-T_L)y_j/T_L,\qquad
 D_{jk}=\frac{N_j S(q Z_j')+N_k S(q Z_k')}{N_j+N_k}.
$$
Before modification of $Y_j$, the formula for $Z_j'$ gives exactly
$-T_i(\ell_i-\ell_L)(E_0+Y_j)$. Take a smooth nonincreasing function $\psi$ equal to one on $[0,1]$ and zero above two, and put $\psi_a=\psi(r/(K a))$ for a fixed large $K$.
 Replace the directional factor in that proof by
$$
 U=\psi_a D_{jk}+(1-\psi_a)S_0,\qquad
 S_0=\begin{cases}
        0 & r_*\le r_c,\\
        S(q Z) & r_c<r_* .
      \end{cases}                                                \tag{3}
$$
Use its same radial function $H_R$ with derivative one up to $R^2$ and zero past $4R^2$, the same compact singleton cutoff $\omega$ equal to one near $u_L$, and the same smooth temperature assignment functions $\chi,f_J$ as in the density proof. Thus the new potential is
$$
 \mathcal W=\sum_{i,L}
      N_i\,\sigma_L d q H_R(r^2)\,\omega(u_i) U\,
          \chi\!\left(\sum_{j\ne i}(N_j/N_{\min}) f_J(T_j)\right). \tag{4}
$$
At most one assignment can be active. The lead price perturbations are zero. For probes use $\lambda$ times the sum of the outer price $\mathcal D_E V_o$ and the price $N_i^{-1}\nabla_{u_i}\mathcal W\cdot(1,E)$, with $\lambda>0$ as before. All potentials are bounded and continuously differentiable for a fixed run.

## 3. The estimates before saturation

We check Section 3 of the forced proof, keeping $K,\varepsilon,\kappa$ fixed throughout each limiting argument. Work in an active assignment. The singleton contribution from (4) has coefficients bounded by a constant times
$$
 d q\min(r,R)+d q^2\min(r^2,R^2)
      +(W/a)\mathbf1_{\{r\ge K a\}}
      +W\mathbf1_{\{r\ \mathrm{outside\ a\ fixed\ ball}\}} .
$$
Here and below the linear logit growth factor is suppressed. The two new directional arguments have bounded singleton derivatives before multiplication by $q$. The bound tends uniformly to zero, and its cube divided by $r$ is bounded by (2). For the cutoff term this uses $a\ge R>t$.

The derivative of the assignment factor at the opposite probes satisfies the original estimate of the density proof by $BW\le1$. The new normalized derivatives at these probes, holding the assignment factor fixed, have the same common scalar prefactor, bounded by $C B W$. This follows from the weights $N_j,N_k$ in $D_{jk}$ canceling the inverse densities. Apart from this factor, the two coefficients are evaluations at the respective probes of the gradient of
$$
                   S(q[Z+(T_i-T_L)y/T_L]).
$$
This gradient as a function of the opposite inventory is bounded by $C/b$ and is Lipschitz with constant $C/b^2$, since $r\le2K a$ on its active support and $q a=1/b$. It vanishes at lead $J$. Thus the new normalized coefficients are $O(b^{1/3})$ and their difference on any pair among $j,k,J$ at inventory distance $D'$ is bounded by
$$
         C B W\min\{1/b,D'/b^2\}\le C(D')^{1/3}.                \tag{5}
$$
This uses (2). The coefficients are zero outside a compact region. Hence for a small affine logit distance $Y$ their difference is $O(Y^{1/3})$, as in the shell estimate of the forced proof.

A small price gap involving the active singleton can only be with its own lead. There $Y\asymp r$. On the opposite side (5) and the assignment and outer estimates give the required coefficient difference. All coefficients obey the linear logit bound. Thus (6) and the positive-gap estimates of the forced proof apply. On a hypothetical sequence with
$$
 q\to\infty,\qquad\lambda\downarrow0,\qquad
                     B_{\rm act}/M\ge C-o(\lambda d)
$$
we obtain a maximizing cut and convergence of each probe temperature to its assigned lead temperature. The assignment cutoff is eventually one, with all its derivatives zero, for the actual cut. Section 5 of the forced proof applies since the new normalized coefficients tend to zero. All probe states therefore converge to their assigned leads.

## 4. The two crowded probes

If $n_J<n_L+n_i$, use the **unmodified** factor $S(qZ)$ throughout for that candidate assignment in (4). This convention can be fixed in advance. The estimates of Section 3 still hold, and for any such resulting cut the crowded-lead argument of [the density theorem](density.md) applies directly. It gives the desired contradiction. Hence assume
$$
                          n_J\ge n_L+n_i .
$$
Then **both** $j,k$ have fewer than $n_L+n_i$ modes. Otherwise layer $1+\max(n_L,n_i)$ would see at least two terminals on the side of $J$ and none opposite, inconsistent with maximality.

At either actual crossing $E_0+Y_j$ or $E_0+Y_k$, leading saturation forces
$$
           q\,|Z+(T_i-T_L)Y_j/T_L|>2\kappa                       \tag{6}
$$
eventually, with $k$ in place of $j$ as well. Indeed the opposite terminal cannot accommodate full simultaneous flow from $L,i$ on any shared occupation interval of length comparable to $t$. On the scaled crossing interval $v_*/4\le q|\ell_j-\ell_L|\le v_*/2$ with the productive sign, the energy differs from this crossing by $O(t)$, and $q|\ell_i-\ell_L|$ changes by $O(r)$. Thus failure of (6) for small enough $\kappa$ gives just such an overlap with strictly rewarding prices, contradicting saturation as in Section 2 of the density theorem. Choose $\kappa$ first. Where $\psi_a$ is active, replacing $Y_j$ by $y_j$ in (6) costs at most $C q r\,\varepsilon b\le C' K\varepsilon$ in the scaled argument. Fix $K$ sufficiently large as specified below, then take $\varepsilon$ sufficiently small that this error is less than $\kappa$. Thus the derivatives of the signs in $D_{jk}$ vanish exactly and all terms from (4) at $j,k$ vanish.

Write $r_j,r_k$ for the state distances to $J$, and $r_{\rm opp}=r_j+r_k$. Equation (6) implies
$$
             |Z|\le\kappa t\quad\Longrightarrow\quad
                   r_{\rm opp}\ge c_0 t/r                         \tag{7}
$$
for a positive constant $c_0$. Moreover, if one of the signs contributing to $D_{jk}$ differs from $\operatorname{sign}Z$, then $|Z|\le C r\, r_{\rm opp}$.

## 5. The singleton price after saturation

In the price at $i$, differentiate $H_R$, $\psi_a$ and $S_0$ separately. The remaining factors are locally constant by Section 4. We give bounds in addition to the outer losses of Section 6 of the forced proof.

**Internal pair with $L$.** The first two derivatives are proportional to $\ell_i-\ell_L$ by $\mathcal D_E r^2=-2T_L(\ell_i-\ell_L)$. The coefficient has size at most
$$
                          C(d q+W/a^2)=o(q)
$$
since $a\ge R$ and $W=d q R^2$. This is absorbed in the internal damping. The derivative of $S_0$ matters only in the case $a=r_c$, $r\ge K r_c$ and $|Z|\le\kappa t$. Its extra normalized cost in (9) of the forced proof is at most
$$
       C\lambda^3\frac{W^3}{t^3 r}
             =C\lambda^3\sqrt{t/r}\sqrt{r_c/r}
             \le C'\lambda^3\sqrt{r_{\rm opp}},
$$
using (7). This is absorbed by the outer cross losses. The other internal pairs use just the outer estimates.

**Productive pairs.** On both positive score regions of a cross pair meeting $i$, one has $|E-E_0|\le C(r+r_{\rm opp}+t)$, with all crossing logits tending to $v_*>0$. The derivative of $S_0$ has favorable sign as in the density theorem because $\mathcal D_E Z=1+v\ell_i/c>0$.

On $r\le2R$ take $K>2$ so $U=D_{jk}$. The term after multiplication by $\sigma_L$ from the derivative of $H_R$ has the form
$$
     2 T_L d q H_R'(r^2)
             \big[ Z U/T_i+O(r|E-E_0|)\big].
$$
Here $Z U\ge |Z|-C r r_{\rm opp}$ by the sign comparison above. Since $d q R=W/R=o(1)$, the error is $o(\sqrt r+\sqrt{r_j}+\sqrt{r_k})$, including the contribution $O(d r)$ from $t$ in the energy bound. If $r\le R$ and $|Z|>\kappa t$, the leading term is at least a constant times $d$. The radial term vanishes beyond $2R$.

On $Ka\le r\le 2Ka$ the cost of differentiating $\psi_a$ is bounded by $C W/(K a)$, since $\mathcal D_E r$ stays bounded there. If $a=r_*$ this is at most $C K^{-3/2}\sqrt r$. Otherwise the differentiated cutoff multiplies $D_{jk}-S(qZ)$, which vanishes unless $|Z|\le\kappa t+C r r_{\rm opp}$. In that region we improve the derivative estimate by
$$
 |\mathcal D_E r|\le C\big(|Z|/r+|E-E_0|\big)
                \le C'(t/r+r+r_{\rm opp}).
$$
The resulting cutoff cost is at most
$$
       C''W t/r^2+o(\sqrt r+\sqrt{r_j}+\sqrt{r_k})
          \le C'' K^{-2} d +o(\sqrt r+\sqrt{r_j}+\sqrt{r_k}),
$$
since $r\ge K R$ and $W t=d R^2$. All constants in these cutoff cost bounds can be chosen independently of $K,\varepsilon$, because they use only $|y_j|\le C r_j$ and the vanishing sign derivatives. Take $K$ sufficiently large to absorb these errors into the outer losses.

Summing over the finitely many cross pairs with their mode weights therefore gives a normalized loss at least
$$
 c_1\lambda\left(\sqrt r+\sqrt{r_j}+\sqrt{r_k}
             +d\,\mathbf1_{\{r\le R,\ |Z|>\kappa t\}}\right).
$$
As in the forced proof, use the common positive subinterval on each pair for the main terms. Each signed error can be charged on the full union of the two positive sets by the Lipschitz bound for the positive part. This union has energy width $O(t)$ and occupation gap $O(t)$, so its normalized cost is bounded by a constant times the displayed error in the price. Errors involving a third endpoint are absorbed after summing all pairs. All internal costs beyond the cut estimate are of order $\lambda^3$ times the sum of square roots and are absorbed as $\lambda\downarrow0$.

The parenthesis is bounded below by a positive constant times $d$. Indeed $r>R$ suffices, and if $r\le R$ but $|Z|\le\kappa t$, (7) gives $r_{\rm opp}\ge c_0t/R\gg R$. This contradicts the putative sequence. The fixed-small-$\lambda$ selection, inventory averaging and supporting-parameter conversion in the forced proof now give a lower bound of order $d$ in this range. Combining with the density theorem in the remaining range and using $q\delta\to 2h/3$ proves (1).

This is an AI-assisted mathematical derivation for independent review.
