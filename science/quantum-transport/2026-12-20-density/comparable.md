# Keeping the three storage densities comparable changes the order

Use the [moving model](../2026-12-20-moving-cut/cut.md) with three probes and arbitrary fixed positive integer mode counts. Write $P_B(\delta)$ for the optimal power with the added requirement
$$
                       \max_i N_i/\min_i N_i\le B
$$
on the three positive storage densities, for any fixed $B\ge1$.

**Proposed theorem.** At fixed lead temperatures,
$$
            C-\frac{P_B(\delta)}{D(\delta)}\asymp\delta^{6/13}
                   \qquad(\delta\downarrow0).
$$
In particular, for every mode list permitting [alternating maximal cuts](../2026-12-20-programmed/relay-modes.md), optimizing over unrestricted densities improves the exponent to $1/2$. For fixed comparable densities one cannot attain this square-root order even with unrestricted time-dependent directional scattering. The constructive direction here uses [unit densities and periodic swaps](../2026-12-20-programmed/programmed.md).

The same result holds when $B=B(\delta)$ is allowed to grow, provided $1\le B(\delta)=O(\delta^{-1/3})$. The growth exponent in this sufficient condition is not claimed optimal.

## 1. Localizing to the current assignment of the probes

Use the notation and outer gradient of [the forced three-probe proof](forced-three.md), taking $q$ large and $2\le v\le4$ as there. We allow density ratios at most $B_0 q^{1/3}$ for a fixed constant $B_0$. The change in this proof concerns the joint potential in Section 2 there. We no longer know which lead has a single probe in its group.

Use cutoff radii
$$
      d=q^{-11/13},\qquad b=q^{-3/13}.
$$
Here $d$ is for the probe by itself with its lead and $b$ is for probes near the opposite lead. For a candidate probe $i$ beside lead $L$ with opposite lead $J$, use $r_{iL}^2=(\mu_i-\mu_L)^2+c(T_i-T_L)^2$ and $Z_{iL}=\mu_i-\mu_L+v(T_i-T_L)$. Use the same $H_R,S,\sigma_L,R,\theta$ as in that proof. Let $\chi$ be a smooth nonnegative cutoff on the positive half-line equal to one up to one and vanishing beyond two. Sum the following over all probe and lead choices:
$$
   \mathcal W=\sum_{i,L}N_i \sigma_L\theta q
      H_R(r_{iL}^2) S(q Z_{iL})\,
           \chi(r_{iL}/d)\prod_{j\ne i}\chi(r_{jJ}/b),
$$
where the product is over the other two probes. This potential is bounded for each set of densities and $C^1$ on physical states. For large $q$ at most one assignment can have active cutoffs, because the two lead temperatures are distinct and only one side of a two-versus-one split of probes can contain a singleton.

Where there is an active assignment use $r_i$ for the distance to the assigned lead. Differentiate on inventories and divide each probe's derivative by its density as in the joint price formula. The normalized gradient coefficients for the selected singleton $i$ obey
$$
       O(\theta q\min(r_i,R))
      +O(\theta q^2\min(r_i^2,R^2))
      +O(q^{-6/13})\mathbf1_{\{d\le r_i\le2d\}},
$$
from the derivatives of $H_R$, $S$ and the cutoff, respectively. Here $\theta qR^2=q^{-17/13}$. The cube of this bound divided by $r_i$ is uniformly bounded, and the full bound is $O(q^{-4/13})$. On the other two probes the coefficients, from differentiating the product, are
$$
              O(B_0 q^{1/3}q^{-17/13}/b)=O(q^{-29/39}).
$$
All gradients vanish outside bounded state regions.

## 2. Leading saturation and a crowded column

Consider as before a hypothetical sequence with $q\to\infty,\ \lambda\downarrow0$ and $B_{\rm act}/M\ge C-o(\lambda\theta)$. The leading saturation argument in Section 3 of the forced proof still applies. To verify the only new estimate, suppose a price gap $k$ tends to zero and the joint perturbation is active. The selected singleton can be paired at such a gap only with its own lead, since the other probes are near the opposite lead. Its gradient bound above then gives (6) of that proof, since $Y\asymp r_i$. All other small-gap pairs have only the smaller joint perturbations.

For clarity, if an additional perturbation of coefficient size $l=O(q^{-29/39})$ is present in the small-gap estimate, the bound (6) can be replaced by
$$
       B_{ij}(\lambda)/M
                \le C_1 (k+\lambda\sqrt Y)^3/Y+C_2 q\lambda^2 l^2 .      \tag{1}
$$
Indeed the outer contributions have size $O(\sqrt Y)$ times the usual linear logit factor. If $l$ is no greater than $k/\lambda+\sqrt Y$, use (6) with the increased constant in the first term. Otherwise the positive set requires $|A+Bz|\le C_3\lambda l(1+|z|)/q$. Bound the integral on the whole real axis by the exponential estimate there, without using the length of the sublevel set. This gives $O(\lambda^2l^2/q)$ before dividing by $M$. Ties $Y=0$ give zero. Importantly,
$$
                          q l^2=O(q^{-19/39})=o(\theta).
$$

This proves leading saturation and hence convergence to the temperatures of a maximizing cut. Every maximizing cut has a singleton probe $i$ beside one lead $L$ by the first layer. If the joint price is active its assignment must agree with this cut eventually. Section 5 of the forced proof now implies that every probe approaches its assigned lead state, since the joint coefficients are $o(1)$ and (1) supplies the needed small-gap bound.

There is a terminal $j$ among the three opposite terminals with $n_j<n_L+n_i$. Indeed otherwise the layer $1+\max(n_L,n_i)$ would have three terminals on one side and none on the other, incompatible with maximality. Thus the two pair capacities from $L,i$ to $j$ sum to more than $n_j$.

Whenever the joint perturbation is active we must have
$$
                            q|Z_{iL}|>\kappa                     \tag{2}
$$
eventually. To see this, use the crossing of $L$ and this $j$ in place of the lead crossing. It has positive logit tending to $v_*$. On the interval of scaled cold-minus-hot logit gap from $v_*/4$ to $v_*/2$, the energies are within $O(b+q^{-1})$ of $E_0$. Thus if (2) fails,
$$
     q|\ell_i-\ell_L|\le \kappa/T_L+o(1)+O(q d(b+q^{-1}))
                                =\kappa/T_L+o(1).
$$
As in Section 4 of the forced proof, choose $\kappa/\min_l T_l<v_*/16$. Both contacts have a strictly rewarding price gap and occupation intervals with common length at least a constant times $1/q$. On this common part the combined intensity is at most $n_j$, strictly below the sum of the two capacities. Integrating the resulting loss over energy violates leading saturation, as in [the one-probe argument](single_gap.md). This proves (2).

## 3. Concluding the loss

In the singleton group (2) leaves only the radial term and the inner cutoff derivative. As in Section 6 of the forced proof, the radial term is absorbed into the damping coefficient on this internal pair. The inner cutoff derivative is $O(q^{-6/13})$ only for $r_i\ge d$, hence $o(\sqrt{r_i})$ uniformly. The internal bound (9) there follows. In the larger group (1) gives the same bound up to an added $o(\lambda\theta)$.

For the cross pairs the outer gradient again yields the loss proportional to $\lambda(\sqrt{r_i}+\sqrt{r_j})$. Derivatives of the outer product of cutoffs cost $o(\lambda\theta)$ in normalized scores, and the inner cutoff term is absorbed in the outer loss just as above. The radial term is precisely (8) of the forced proof times the product of nonnegative cutoffs. Thus its lower estimate (10) holds with the main term multiplied by those cutoffs. If any probe has distance at least $R$, its outer loss already contributes at least a constant times $\lambda\theta$. Otherwise every cutoff of the limiting assignment is one since $R<d<b$, and the radial term gives this loss. Summation as in that proof contradicts the assumed sequence.

The resulting supporting inequality therefore loses at least a constant times $q^{-6/13}$ for all large $q$ with the stated density restriction. For the conversion to power, $q\asymp\delta^{-1}$. Indeed the direct optimal crossing tends to $v_*$, and scaling its window to unit length gives mean displacement $(2/3+o(1))X/q$ by uniform convergence of the scaled occupancy difference to a positive multiple of the displacement. Thus $q\delta\to2h/3$. Any $B(\delta)=O(\delta^{-1/3})$ fits the bound $B_0 q^{1/3}$ for sufficiently large fixed $B_0$. The direct equality argument now proves the proposed theorem.

This is an AI-assisted mathematical derivation for independent review.
