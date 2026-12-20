# A sharp density threshold for the alternating construction

Use [the moving model](../2026-12-20-moving-cut/cut.md) with three probes and a fixed positive mode list allowing [alternating maximal cuts](../2026-12-20-programmed/relay-modes.md). Let $B\ge1$ bound the largest-to-smallest probe density ratio, possibly depending on the deficit. Write
$$
      L_B(\delta)=C-\frac{P_B(\delta)}{D(\delta)}
$$
for the normalized loss from the maximum cut with this restriction. We obtain the following bounds, uniform in $B$ for all small positive $\delta$,
$$
 \boxed{\displaystyle
  \max\{\sqrt\delta,\min(\delta^\alpha,(\delta/B)^{1/5})\}
    \ \lesssim\ L_B(\delta)\
    \lesssim\ \max\{\sqrt\delta,\min(\delta^{6/13},(\delta/B)^{1/5})\}.}   \tag{1}
$$
Here $\alpha=13/28$ always works. One can take $\alpha=6/13$ if, for **every** maximizing cut, the lead $J$ opposite the singleton probe $i$ has
$$
                         n_J<n_L+n_i ,                              \tag{2}
$$
where $L$ is the lead on the singleton side. In particular both bounds match for one mode at each terminal. They also match without (2) when $B\gtrsim\delta^{-37/28}$.

**Proposed threshold theorem.** In all alternating cases one has $L_B(\delta)=O(\sqrt\delta)$ if and only if $B(\delta)\gtrsim\delta^{-3/2}$. With one mode at each terminal the full transition is
$$
       L_B(\delta)\asymp
           \max\{\sqrt\delta,\min(\delta^{6/13},(\delta/B)^{1/5})\}.
$$
For instance $B=\delta^{-7/5}$ gives loss of order $\delta^{12/25}$. The unrestricted programmed comparison and all qualifications on scheduling and dissipation are as in the moving model. The proof determines orders, without leading constants.

The [construction](density-design.md) gives the upper bound in (1). Here we prove its lower bound. Write $q$ for the supporting parameter, with $q\delta\to 2h/3$ by the direct interval mean. The [square-root bound](../2026-12-20-programmed/root_gap.md) allows us to restrict to $B\le q^{3/2}$. Put
$$
       \theta=\min\{q^{-\alpha},(qB)^{-1/5}\},\qquad
       R=\theta^2 .
$$
Then
$$
 q^{-1/2}\le\theta\le q^{-6/13},\qquad
         Bq\theta^5\le1,\qquad q^6\theta^{13}\le1.
$$

## 1. A switch between the possible assignments

Follow [the forced three-probe proof](forced-three.md), with these new scales in its equation (2). Use its outer gradient unchanged. Take for each lead $L$ the singleton potential $W_L$ there, with its cutoff $\omega$ in a small fixed neighborhood of $u_L$. Choose smooth nonnegative functions $f_J$ of temperature, zero near $T_J$, equal to two outside a slightly larger compact neighborhood of that temperature, chosen disjoint from the corresponding neighborhood of $T_L$. Take $0\le \chi\le1$ smooth, one near zero and zero on $[1,\infty)$. Replace the joint potential there by
$$
       \sum_{i,L}N_i W_L(u_i)\,
                 \chi\left(\sum_{j\ne i}\frac{N_j}{N_{\min}}f_J(T_j)\right),
        \qquad N_{\min}=\min_j N_j ,
$$
with the inner sum over other probes and $J$ the lead opposite $L$. Keep the support of $W_L$ inside the small neighborhood in temperature of $L$. At most one assignment is active at any time. In a maximizing configuration of limiting probe temperatures the cutoff for the actual assignment is eventually one, since $f_J$ vanishes on a neighborhood.

In each active term, the normalized gradient at $i$ is that of $W_L$ times the cutoff. At any other probe $j$ the new gradient is
$$
       \frac{N_i}{N_{\min}} W_L(u_i)\chi'(\cdots)\nabla_{u_j} f_J(T_j).
$$
The factor before the last gradient is common to both other probes and uniformly bounded because $B\theta q R^2=Bq\theta^5\le1$. The last gradient evaluated on $(1,E)$ is $f'_J(T_j)\ell_j/c$. Thus the two probes near $J$ have a perturbation difference bounded by a constant times $\min(1,Y)(1+|z|+|A+B'z|)$ in the notation of the affine sublevel estimate, with $A+B'z=\ell_k-\ell_j$ and $Y=|A|+|B'|$. The same bound applies against lead $J$ since $f_J'$ vanishes there. This shared factor is the reason to weight temperatures before applying the cutoff.

As in the forced proof suppose
$B_{\rm act}/M\ge C-o(\lambda\theta)$ along a sequence $q\to\infty$, $\lambda\downarrow0$ with the perturbed prices there. On small-gap pairs the preceding paragraph and the outer Hölder estimate give the bound (6) there for both endpoints near $J$. A small-gap pair with an active singleton term can then involve only its own lead. On this pair the singleton gradient bound at distance $r$ is
$$
        O(\theta q\min(r,R))
         +O(\theta q^2\min(r^2,R^2))
         +O(\theta q R^2)\mathbf1_{\{r\ \text{outside a fixed ball}\}} .
$$
As usual this bounds coefficients with the linear logit factor suppressed. It is $o(1)$ uniformly and its cube divided by $r$ is bounded, using $\theta^3 q^6 R^5\le1$. This gives (6) on that pair too. Pairs with only the outer term satisfy the same estimate.

Thus Section 3 of the forced proof gives leading saturation. On a subsequence there is a singleton probe $i$ with lead $L$ and both other probes beside $J$. The assignment multiplier is one and its gradient terms at the other two probes vanish. Section 5 applies since the singleton perturbation before multiplication by $\lambda$ is $o(1)$, so every probe approaches its assigned lead state. Denote their respective distances by $r_k$, as in that proof, and put $r=r_i$, $Z=Z_{iL}$.

## 2. Restriction from simultaneous contacts

As in [the comparable-density argument](comparable.md), at least one opposite terminal $j$ satisfies $n_j<n_L+n_i$. Otherwise layer $1+\max(n_L,n_i)$ violates maximality. We claim that for small fixed positive constants $\kappa,c_0$ at least one inequality holds eventually:
$$
              q|Z|>\kappa \qquad\text{or}\qquad
              q r r_j>c_0 .                                      \tag{3}
$$
Indeed take the interval $v_*/4\le q|\ell_j-\ell_L|\le v_*/2$ on the positive side in hot-to-cold order. There $|E-E_0|=O(r_j+q^{-1})$ and consequently
$$
          q|\ell_i-\ell_L|\le q|Z|/T_i+O(qr r_j+r).
$$
If both inequalities fail this is less than $v_*/16$ for sufficiently small constants and large indices. The two rewarding contacts to $j$ then have a common occupation interval of length at least a constant times $1/q$. Their capacities sum to more than $n_j$, which bounds the combined intensity there. The resulting loss contradicts leading saturation by the occupation-level argument in [the two-probe proof](forced-two.md). Under (2) take $j=J$, so the first inequality is necessary since $r_J=0$.

## 3. Costs on a displaced pair

If $q|Z|>\kappa$, Section 6 of the forced proof applies as written. It uses $\sqrt R=\theta$, $\theta qR=o(1)$ and $\theta q|Z|\ge\kappa\theta$ on the core, all valid here. This gives the required contradiction, in particular proving the sharper estimate when (2) holds.

It remains to consider $q|Z|\le\kappa$ without (2), with $\theta\le q^{-13/28}$. Now $r_j\ge c_0/(qr)$ by (3). The same internal and cross estimates hold with the following changes.

* On a productive cross contact involving $i$, differentiation of $S(qZ)$ contributes to $\sigma_L e_i^s$ a nonnegative term. Indeed $\mathcal D_E Z=1+v\ell_i/c>0$ on either positive score set, since the logit tends to $v_*>0$. The radial term has the same error estimate as (10) there, with $|S|\le1$ and $ZS(qZ)\ge0$. Drop its nonnegative main term. Thus the outer loss of at least a constant times $\lambda\sum_k\sqrt{r_k}$ still applies.
* On the internal pair with $L$ the radial term is still aligned with the internal logit difference, so it is absorbed in the damping coefficient. The added derivative of $S$ changes the bound (9) there by at most a constant times
$$
       \lambda^3\theta^3 q^6
                    \frac{\min(r^2,R^2)^3}{r}.
$$
This follows by cubing the coefficient bound in the affine sublevel estimate. Dividing the last expression by $\lambda^3\sqrt{r_j}$ and using (3) gives at most a constant times
$$
       \theta^3 q^{13/2}\frac{\min(r^2,R^2)^3}{\sqrt r}
              \ \le\ \theta^3 q^{13/2}R^{11/2}
              =\theta^{14}q^{13/2}\le1.
$$
Thus this cost is absorbed by the cross loss since $\lambda\downarrow0$.

Finally either $r\ge R$, or $r_j\ge c_0/(qR)$, which is larger than $R$ for large $q$ because $qR^2\to0$. Therefore the summed loss is at least a constant times $\lambda\theta$, again impossible. Selecting a fixed small $\lambda$ and averaging as in Section 6 of the forced proof gives the lower estimate of (1).

This is an AI-assisted mathematical derivation for independent review.
