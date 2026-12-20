# The other three-probe case has a six-thirteenths loss

Use the [moving model](../2026-12-20-moving-cut/cut.md) with three probes. Sort the probe counts as $a\le b\le c_1$ and the lead counts as $m\le n$. All are fixed positive integers. The scatterer can vary in time and the densities are arbitrary positive constants, with no control on their ratios.

**Proposed theorem.** At fixed $T_H>T_C>0$ the sustained-power supremum satisfies
$$
 C-\frac{P_{\max}(\delta)}{D(\delta)}
   \asymp
 \begin{cases}
     \delta^{6/13},&m<a\ \text{and}\ m<n,\\
     \sqrt\delta,&\text{otherwise}
 \end{cases}
                    \qquad(\delta\downarrow0).
$$
The [alternating mode construction](../2026-12-20-programmed/relay-modes.md) and [square-root obstruction](../2026-12-20-programmed/root_gap.md) give the second case. The [programmed cycle](../2026-12-20-programmed/programmed.md) supplies the constructive direction in the first. Here we prove the missing obstruction.

In the first case the mode layer $m+1$ contains the larger lead $L$ and all three probes. Every maximizing cut splits these four terminals evenly. Thus exactly one probe joins $L$ in every maximizing cut, and the opposite lead $J$ has only $m$ modes. This proof uses a price designed for that one probe, even though its identity is unknown and can change with time. A gradient on the inventories of the whole system controls the price when several probes approach $L$ at once.

## 1. Scales and the outer gradient

Use the large supporting parameter $q$ of [the finite bound](../2026-12-20-moving-cut/cut.md), with the notation of [the square-root proof](../2026-12-20-programmed/root_gap.md). In particular $M=\max_X A_q(X)$, $gq^2M\to v_*^3w(v_*)/6$, $v_*>3$, $w=-F'$, and
$$
 x_i=\beta_i/g,\qquad \chi_i=[x_i-h]_0^1,\qquad p_i=q+h+1-\chi_i,
             \qquad \ell_i=(E-\mu_i)/T_i.
$$
By translation and particle-hole reflection use $\mu_H=0$, $\mu_C=\Delta v$, $v\ge0$. Put $E_0=T_H v$. We may restrict to $2\le v\le4$ since outside this range the direct pair alone loses a fixed fraction of $M$ uniformly for large $q$ by the strict direct maximum, compact convergence and exponential tails. Outside this range leave prices unperturbed.

Write $c=\pi^2/3$, $u_i=(\mu_i,(\mu_i^2+cT_i^2)/2)$ and $N_i$ for the storage densities. Evaluating the inventory gradient on $(1,E)$ gives the operator
$$
                 \mathcal D_E=\partial_\mu+(\ell_i/c)\partial_T .
$$
We add gradient prices on probes. An individual bounded potential contributes $\mathcal D_E V$ to the price. A bounded joint potential contributes $N_i^{-1}\nabla_{u_i}V\cdot(1,E)$ at probe $i$. Each such contribution, summed against the outgoing currents, has zero time average by inventory differentiation. In the individual case take the total potential $\sum_i N_i V(u_i)$. All lead perturbations are zero.

Choose smooth temperature cutoffs $\zeta_l$ equal to one near each lead temperature $T_l$, $l=H,C$, with compact disjoint supports in positive temperatures. Put $\sigma_H=-1,\ \sigma_C=1$ and $0<c\alpha<1$. Use
$$
    s_l^2=(T-T_l)^2+\alpha^2(\mu-\mu_l)^2,\qquad
    \phi(s)=\sqrt{s/(1+s)},\qquad
    V_o=\sum_l \sigma_l c(T-T_l)\zeta_l(T)\phi(s_l) .
$$
Write $e_i^o=\mathcal D_E V_o$. The two partial derivatives of $V_o$ in $(\mu,T)$ are bounded and uniformly Hölder of exponent $1/2$. Indeed near each center they are $O(\sqrt{s_l})$ with derivatives $O(1/\sqrt{s_l})$ off the center. For two points separated by $d$, if one is within $O(d)$ of the center use the first bound and otherwise integrate the second. Outside those neighborhoods ordinary bounded derivative estimates apply. The gradient vanishes at the leads. Where $\zeta_l=1$ in its lead neighborhood,
$$
       \sigma_l\operatorname{sign}(\ell_i)e_i^o
                         \ge (|\ell_i|-1)\phi(s_l).                \tag{1}
$$
Indeed the differentiation in Section 2 of the square-root proof uses only $0\le s\phi'(s)\le2\phi(s)$ and the choice of $\alpha$.

## 2. A price localized to the side of the larger lead

Put
$$
      \theta=q^{-6/13},\quad R=\theta^2,\quad
      r^2=(\mu-\mu_L)^2+c(T-T_L)^2,\quad
      Z=\mu-\mu_L+v(T-T_L).
$$
In particular $\ell(E_0)-v=-Z/T$. Choose a smooth nondecreasing $H$ on $[0,\infty)$ equal to its argument up to one and constant beyond four. Write $H_R(w)=R^2 H(w/R^2)$. Let $S$ be smooth, odd and nondecreasing, equal to the sign at arguments of modulus at least a fixed small $\kappa>0$. In a small fixed inventory neighborhood of $u_L$ use the potential
$$
             W(u)=\sigma_L\theta q H_R(r^2) S(q Z)\,\omega(u),   \tag{2}
$$
where $\omega$ is a smooth cutoff equal to one near $u_L$, supported in that neighborhood. These scales and the directional factor follow [the one-probe argument](single_gap.md). Choose the neighborhood so that its twentyfold enlargement stays in a compact positive-temperature region, separated in temperature from $T_J$. This is possible uniformly for $2\le v\le4$.

### Inventory shell lemma

For any finite number of probes there is a bounded $C^1$ joint potential $\mathcal W$ whose normalized gradients $b_i=N_i^{-1}\nabla_{u_i}\mathcal W$ have these properties, uniformly in all positive densities. Set $b_l=0$ at the leads.

* The $b_i$ vanish outside the enlarged neighborhood. If only one probe lies there, its $b_i$ equals $\nabla W(u_i)$.
* For $D=|u_i-u_j|$,
$$
           |b_i|\le C_0 q^{-4/13},\qquad
           |b_i-b_j|\le C_0 D^{1/3}.                             \tag{3}
$$
The second bound compares two endpoints in a common configuration, not the same endpoint across configurations.

To prove this, take a smooth dyadic partition of unity in the radius $|u-u_L|>0$, writing $W=\sum_d W_d$ with $W_d$ supported on $d/2\le|u-u_L|\le2d$. Take cutoffs formed by dilating fixed smooth functions, for example by telescoping differences of two consecutive dilations of a decreasing radial cutoff. Omit zero terms. At these radii $r\asymp d$, and
$$
        |W_d|/d+|\nabla W_d|
                \le C_1\min(d^{1/3},q^{-4/13}).
$$
Indeed apart from bounded factors the radial terms are at most $\theta q\min(d,R^2/d)$, and differentiating $S$ costs $\theta q^2\min(d^2,R^2)$. Each bound and its ratio to $d^{1/3}$ are maximized at $d=R$, where $\theta q R=q^{-5/13}$ and $\theta q^2 R^2=q^{-4/13}=R^{1/3}$.

For each scale take a smooth cutoff $\eta_d$ equal to one on that shell and supported between $d/4$ and $4d$, with derivatives through order two bounded by constants times the corresponding inverse powers of $d$. Let
$$
      A=\sum_i N_i\eta_d(u_i),\qquad
      \bar u=A^{-1}\sum_i N_i\eta_d(u_i)u_i,\qquad
      \mathcal W_d=A W_d(\bar u),
$$
summing over probes. Use nonnegative cutoffs and set the last expression to zero when $A=0$. For $A>0$ the normalized gradient is
$$
 \eta_d(u_i)\nabla W_d(\bar u)
  +\left[W_d(\bar u)+\nabla W_d(\bar u)\cdot(u_i-\bar u)\right]
                             \nabla\eta_d(u_i).                   \tag{4}
$$
At $A=0$ all cutoffs and their first derivatives vanish, so the expression extends by zero with a continuous derivative for the potential. This follows directly from $|\mathcal W_d|\le A\|W_d\|_\infty$ and (4).

The sum $\mathcal W=\sum_d\mathcal W_d$ is bounded and $C^1$ for each choice of densities by the summable $d^{1/3}$ bound on the normalized gradients and geometric decay of the potentials. At any endpoint only boundedly many scales are active, proving the first estimate in (3). For a common configuration, view (4) as a function of the displayed argument $u_i$ with $\bar u$ held fixed. It is bounded by $C_2d^{1/3}$ with Lipschitz constant $C_2 d^{-2/3}$ since $|u_i-\bar u|\le8d$ on the cutoff support. It vanishes at both leads. Thus the difference at two endpoints is at most $C_3\min(d^{1/3},D d^{-2/3})$, summing to $O(D^{1/3})$. When only one probe lies in the enlarged neighborhood its normalized gradient is that of $\sum_d\eta_d W_d=W$, including at the center. This proves the lemma.

## 3. Leading saturation fixes the partition

Use the prices
$$
           P_i=p_i\ell_i+\lambda(e_i^o+e_i^s),\qquad
                  e_i^s=b_i\cdot(1,E),
$$
where $\lambda>0$ is small. Let $B_{\rm act}$ be the actual instantaneous total integrated reward. For each pair write $k=|\chi_i-\chi_j|$, $m_{ij}=\min(n_i,n_j)$ and
$$
         B_{ij}(\lambda)=\int[(P_i-P_j)(F(\ell_i)-F(\ell_j))]_+\,dE.
$$
The directional projection gives
$$
     B_{\rm act}\le\sum_{i<j}m_{ij}B_{ij}(\lambda),\qquad
       B_{ij}(0)\le kM,\qquad\sum_{i<j}m_{ij}k\le C.
$$
Suppose there were a sequence $q\to\infty$, $\lambda\downarrow0$ and instantaneous states, densities and scatterers with
$$
                     B_{\rm act}/M\ge C-o(\lambda\theta).           \tag{5}
$$
Pass to subsequences with all $k$ convergent. Constants below can depend on fixed temperatures and mode counts.

When $k\to0$ and a perturbation is active, choose the endpoint $i$ with temperature in the fixed compact supports. Set $z=\ell_i$ and write $\ell_j-\ell_i=A+Bz$, $Y=|A|+|B|$, with $k\le C_4Y$ as in Section 3 of the square-root proof. If $Y=0$ the score vanishes. Otherwise the perturbation difference before multiplication by $\lambda$ is bounded by
$$
       C_5\min(1,Y^{1/3})(1+|z|+|A+Bz|).
$$
Indeed for small $Y$ the state separation in $(\mu,T)$ is $O(Y)$, and the outer derivative coefficients are Hölder of exponent $1/2$. For a shell contribution the states are then in a common bounded region, so (3) applies with $D=O(Y)$. For larger $Y$ bounded coefficients suffice, using bounded $\mu$ where the shell terms are nonzero.

We recall the affine sublevel estimate. With perturbation difference bounded by $L'(1+|z|+|A+Bz|)$ for bounded $L'$, the positive set satisfies
$$
    |A+Bz|\le C_6(k+\lambda L')(1+|z|)/q
$$
by the sign condition and $p_j\ge q$. On $n\le|z|<n+1$ its length is $O((n+2)^2(k+\lambda L')/(qY))$. Indeed if $|B|\ge Y/(2(n+2))$ use the affine slope, and otherwise $|A+Bz|\ge Y/2$ there. The occupation difference is $O(|A+Bz|e^{-|z|/2})$ and the price difference $O((k+\lambda L')(1+|z|))$ on the positive set. Summing over the shells and using $M\asymp q^{-2}$ gives
$$
         B_{ij}(\lambda)/M\le C_7(k+\lambda L')^3/Y
                          \le C_8(k^2+\lambda^3).                \tag{6}
$$
The last inequality uses $L'\le C_5\min(1,Y^{1/3})$. Unperturbed pairs already satisfy $B_{ij}(0)/M\le k$.

When $k$ has positive limit, the large-gap calculation in Section 3 of the square-root proof applies, since each perturbation is affine with modulus $O(1+|\ell_i|)$. In particular
$|B_{ij}(\lambda)-B_{ij}(0)|/M=O(\lambda)$. To saturate $B_{ij}(0)/M\to\lim k$ one needs $k\to1$, the two slopes tending to $h,h+1$, and absolute crossing logit tending to $v_*$. Indeed the limiting score relative to $M$ contains the factor $k^3/(x_j-x_i)$ in hot-to-cold order, with $x_j-x_i\ge k$, times the ratio of $|X|^3 w(X)$ to its optimum at the crossing logit $X$. Escape in the slope gap or crossing cannot saturate by estimate (3) there.

Now (5), (6) and finiteness force all such pairs to saturate and the limiting cut to be maximizing. Each probe has a positive limiting gap to at least one lead, so its temperature tends to a lead temperature. The direct pair gives $v\to v_*$. The probe potentials are bounded by the crossings with the opposite leads. By the mode layer argument there is a unique probe $i_0$ beside $L$, fixed on a subsequence. Thus the shell price vanishes at every other terminal and equals $\mathcal D_E W$ on $i_0$.

## 4. Displacement at a crowded lead

For $i_0$ one necessarily has
$$
                                q|Z|>\kappa                      \tag{7}
$$
eventually. Otherwise consider $v_*/4\le z=q(\ell_C-\ell_H)\le v_*/2$. On this scaled interval,
$$
         q|\ell_{i_0}-\ell_L|\le \kappa/T_L+o(1)
$$
by the formula at $E_0$ and convergence of the slope. Choose $\kappa/T_L<v_*/16$. The two cross pairs from $L,i_0$ to $J$ have prices separated in the rewarding direction by a positive constant. Their occupation differences from $J$ have the same sign and magnitudes
$$
            w(v_*)[z+o(1)]/q,\qquad
            w(v_*)[z+O(\kappa/T_L)+o(1)]/q
$$
with coefficient at most one on the displayed logit error. Both pair capacities are $m$, since $n_L>m$ and all probe counts exceed $m$.

On these intervals the effective transmissions in the occupation-level directional projection must converge to $m$ in $L^1(dz)$ on each of the two pairs. Indeed the total loss from filling the positive parts to capacity is $o(M)$ by leading saturation, while the positive integrands exceed a constant times $1/q$ and $dE=dz/(gq)$. Yet the sum of the two effective transmissions times the respective absolute occupation differences is at most $m$ times the larger difference. This follows by integrating the mode budget at $J$ over the two nested occupation-level intervals as in Section 4 of the square-root proof. Multiplying by $q$ and integrating contradicts full use of both capacities. This proves (7).

## 5. Both groups approach their lead states

Let $r_i$ denote the distance $r$ defined as in Section 2 using each terminal's assigned lead. We first show $r_i\to0$. For any cross pair in hot-to-cold order use the scaled variable $z=q(\ell_j-\ell_i)$. For both unperturbed and perturbed positive scores, $|z|$ is bounded, the sign of $z$ is that of the crossing logit $X$, and throughout the union of the positive sets
$$
           \ell_i,\ell_j=X+O(1/q),\qquad
           P_i-P_j=kX-(1+O(1/q))z+O(\lambda).
$$
Indeed the endpoint slopes are bounded with difference tending to one, and the gradients have bounded affine coefficients. The sign condition for a positive score gives the bounded support first, and then these expansions. In particular the interval $v_*/4\le|z|\le v_*/2$ with that same sign belongs to both positive sets. There the absolute occupation difference is bounded below by a constant times $1/q$.

The outer perturbation difference times $\operatorname{sign}X$ is at most $-c_2(\sqrt{r_i}+\sqrt{r_j})$ on this union by (1), using bounded state distances and $|X|\to v_*>3$. The shell perturbation is $o(1)$ by (3). Thus
$$
 \frac{B_{ij}(\lambda)-B_{ij}(0)}M
       \le -c_3\lambda(\sqrt{r_i}+\sqrt{r_j})+o(\lambda).
$$
Indeed the outer perturbation cannot increase the positive part on the union and gives the stated strict loss on the common interval. The shell error integrates to $o(\lambda M)$ by Lipschitz continuity of the positive part, since the union has energy width $O(1/q)$ and occupation difference $O(1/q)$.

For each pair within a group, (6) gives $B_{ij}(\lambda)/M\le k+O(\lambda^3)$, also true for unchanged pairs. Summing with capacities and using (5), every $r_i$ tends to zero since every probe has at least one cross pair.

## 6. The quantitative loss

On the singleton probe $i_0$ write $r=r_{i_0}$. By (7) and the local cutoff, the shell price is now exactly
$$
   e^s_{i_0}(E)
   =-2 T_L\sigma_L\theta q H_R'(r^2)
                  \operatorname{sign}(Z)(\ell_{i_0}-\ell_L).       \tag{8}
$$
This uses $\mathcal D_E r^2=-2T_L(\ell_{i_0}-\ell_L)$, obtained by differentiating $r^2$ directly.

Within either group we claim
$$
       B_{ij}(\lambda)/M\le C_9 k^2+
                   C_{10}\lambda^3(\sqrt{r_i}+\sqrt{r_j}).       \tag{9}
$$
In the group containing $J$ there is no shell price. In the group containing $L$ the sole internal pair has the shell term proportional to the actual logit difference by (8), with coefficient $O(\theta q)=o(q)$. It therefore only shifts the damping coefficient $p_j\ge q$ on $A+Bz$ in the sublevel argument by $o(q)$. In both groups the remaining outer gradient difference has bound $L'=O(Y^{1/2})$ in (6). Since $Y=O(r_i+r_j)$ here, its cube divided by $Y$ gives the second term of (9). Identical states give zero directly.

For cross pairs now all crossing logits are positive and tend to $v_*$. On the union of positive sets we have
$$
                   |E-E_0|\le C_{11}(r_i+r_j+q^{-1})
$$
by the slope gap and the logit differences from the leads at $E_0$. If $i_0$ is an endpoint of this pair, write $j'$ for its partner. Then (8) gives
$$
 \begin{aligned}
  \sigma_L e^s_{i_0}(E)
     &=2T_L\theta q H_R'(r^2)
               \left(\frac{|Z|}{T_{i_0}}
                         +O(r|E-E_0|)\right)\\
     &\ge c_{12}\theta\,\mathbf 1_{\{r\le R\}}
                    -o(1)(\sqrt r+\sqrt{r_{j'}}).
 \end{aligned}                                                   \tag{10}
$$
Here $H_R'$ is nonnegative, equals one on $r\le R$ and vanishes for $r\ge2R$. Use (7) for the main term. In the error, $\theta q r\le2\theta qR=2q^{-5/13}$ on the support, while the $q^{-1}$ part contributes $O(\theta r)$.

Combining (1) and (10), for every cross pair the perturbation cannot increase the reward anywhere in the union. Integrating on the common interval as in Section 5 now gives
$$
 \frac{B_{ij}(\lambda)}{M}\le k-
   c_{13}\lambda\left(\sqrt{r_i}+\sqrt{r_j}
            +\theta\,\mathbf1_{\{i_0\in\{i,j\},\ r\le R\}}\right).
$$
Sum the estimates with capacities. For the internal pairs $C_9 k^2\le k$ eventually, and the remaining costs in (9) are absorbed by the outer cross losses because $\lambda^3=o(\lambda)$. Consequently
$$
 \frac{B_{\rm act}}{M}\le C-c_{14}\lambda
             \left(\sum_i\sqrt{r_i}+\theta\,\mathbf1_{\{r\le R\}}\right)
                        \le C-c_{14}\lambda\theta .
$$
Indeed if $r>R$, then $\sqrt r>\theta$. This contradicts (5).

Thus there is a fixed $\lambda>0$ and a large-$q$ threshold such that every instantaneous reward is bounded by $(C-\lambda^2\theta)M$ at this perturbation. Otherwise choose $\lambda=1/n$ and violations for $q\ge n$, giving (5). All potentials are bounded for each fixed run, and the inequalities are uniform over positive densities. Average and use a supporting $q$ for the requested small deficit as in the finite comparison. Since $q<h/\delta$, the direct equality argument yields
$$
                   P\le \big[C-\lambda^2(\delta/h)^{6/13}\big]D(\delta).
$$
This proves the missing order.

This is an AI-assisted mathematical derivation for independent review.
