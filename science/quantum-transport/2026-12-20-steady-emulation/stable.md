---
title: "A steady engine can strictly improve the mean output of a self-oscillating engine"
subtitle: "Stable reciprocal emulation with two prescribed probe temperatures"
author: "AI-assisted research draft for independent review"
date: "19 December 2026"
geometry: margin=0.95in
fontsize: 11pt
---

# 1. Result

Fix two distinct Fermi leads H,C with one mode each, fixed potentials and positive temperatures. A finite number of floating Fermi probes with arbitrary finite mode counts evolve by the instantaneous inventory law below. Scattering is reciprocal, fixed in time and independent of the states. The energy axis is the whole real line. There are no other energy paths. Consider a compactly supported invariant probability in the positive-temperature domain that gives positive mass to points with nonzero probe velocity. A nonconstant periodic orbit with its time average is the simplest example.

**Proposed theorem.** The mean hot particle and energy current pair is an *interior point* of the region attainable at **locally exponentially stable equilibria** of redesigned reciprocal devices. All these restrictions hold simultaneously.

* The two external leads, voltage and their mode counts stay fixed.
* Pick any two distinct positive temperatures in advance. Every new probe has one mode and at equilibrium has one of those temperatures.
* Pick any point in the lower half complex energy plane in advance. The new scattering amplitude can be symmetric rational inner with all poles at that one location, with finite multiplicity allowed.

In particular set $\mu_H=0$, $\mu_C=V>0$, $T_H>T_C$. If the original mean hot heat $Q$ and mean power $P=V\langle I_H\rangle$ are positive, a steady engine can attain exactly $Q$ and strictly more power. It can also increase power and decrease heat simultaneously by small amounts. This is a statement about *redesign*. The new probe count, filter degree, bandwidth, relaxation time and initialization requirements are uncontrolled. The proof gives neither global attraction nor robustness to nonideal heat leaks or delays.

The conclusion makes room for the [local oscillating-engine comparison](../2026-12-20-engine-cycle/README.md). A cycle can win against its own neighboring steady branch. Our theorem concerns optimization across different designs. The comparison uses deterministic mean current. Stochastic shot noise, an external periodic drive and active control are outside its scope.

**Proof route.** An oscillating device leaves a strictly positive entropy budget after the individual lead contacts have been charged. We spend that budget to create a restoring response. Almost reversible internal exchanges damp all perturbations except a four-dimensional space. Two further exchanges and the leads damp the remaining directions. Finally we impose one-mode probes and rational scattering while preserving the exact currents and strict stability.

# 2. Sign conventions and the strict budget

Use $k_B=h_{\rm Planck}=1$, $c=\pi^2/3$, $z=(1,E)^T$, $y_i=(\mu_i/T_i,-1/T_i)^T$ and $\ell_i=y_i^T z$. Write $f_i=\sigma(\ell_i)$, $\sigma(u)=(1+e^{-u})^{-1}$ and $g_i=f_i(1-f_i)$. The outward spectral particle currents and their two moments are
$$
 j_i=\sum_j t_{ij}(f_i-f_j),\qquad J_i=\int z j_i\,dE ,
$$
with $t_{ij}=t_{ji}$ the mode-summed transmission probabilities of a unitary scatterer. A probe of constant density $a_i>0$ has inventories, equation of motion and entropy
$$
 X_i=a_i(\mu_i,(\mu_i^2+cT_i^2)/2)^T,\qquad
 \dot X_i=-J_i,\qquad S_i=a_i c T_i .
$$
Thus $\nabla_{X_i}S_i=-y_i$ and $C_i=\partial X_i/\partial y_i=a_i\int zz^T g_i\,dE$ is symmetric positive definite. All differentiations and averages over compact state sets below are justified by uniform exponential tails after taking differences or derivatives.

For each probe define the inward demand from its lead contacts by
$$
 b_i=\sum_{l=H,C}\int z\,t_{li}(f_l-f_i)\,dE,\qquad
 R=\sum_i y_i^T b_i .
$$
If $D$ denotes the entropy production of the internal edges alone, then
$$
 D=\sum_{i<j\ {\rm probes}}\int t_{ij}(\ell_i-\ell_j)(f_i-f_j)\,dE\ge0,
 \qquad \sum_i\dot S_i=D-R .
$$
Brackets denote the invariant average. Consequently $\sum_i\langle b_i\rangle=0$ and $\langle R\rangle=\langle D\rangle$.

In fact $\langle R\rangle>0$. Otherwise all probe-to-probe currents vanish almost surely by strict monotonicity. Define the contact potential
$$
 L=\sum_{l,i}\int t_{li}\big[A(\ell_i)-A(\ell_l)-f_l(\ell_i-\ell_l)\big]\,dE,
 \qquad A(u)=\log(1+e^u).
$$
Its $y_i$ gradient is $-b_i$. With internal currents zero, $\dot L=-\sum_i b_i^TC_i^{-1}b_i$ almost surely. Its integral vanishes by invariance. Hence all velocities vanish almost surely, a contradiction.

Both leads have positive-measure contact with probes. Otherwise all probe components see at most one fixed lead state $y_0$ (direct lead exchange does not enter the probe equations). On these components the derivative of $\sum_i(-S_i-y_0^T X_i)$ is the negative sum of all their edge entropy productions, including lead contacts. Invariance again forces zero currents.

# 3. Replacing the time average by strict contacts

Keep the direct fraction $d=t_{HC}$. Let $s_l(E)=\sum_i t_{li}\le1-d$. Where $s_l>0$, set $G_l=\sum_i t_{li}\langle f_i\rangle/s_l$. The mean current density leaving lead $l$ is its direct part plus $s_l(f_l-G_l)$. For fixed $f\in(0,1)$ the function
$$
 B_f(g)=(f-g)\log\frac{g}{1-g},\qquad
 B_f''(g)=-\frac{f(1-g)+(1-f)g}{g^2(1-g)^2}<0 .
$$
Thus the reserve $\sum_l\int s_l B_{f_l}(G_l)\,dE$ is at least $\langle R\rangle>0$. The tails are integrable since the underlying states lie in a compact set.

We construct a **finite menu** of contact probes, all at the first chosen temperature. First choose, separately for each lead, two bounded separated energy sets carrying positive $s_l\,dE$ mass. On these sets add independent constant offsets of magnitude at most $\epsilon_0$ to the corresponding $G_l$. On compact sets $G_l$ stays uniformly inside $(0,1)$. Choose $\epsilon_0>0$ sufficiently small to keep a strict reserve and physical occupancies. The columns changing a given lead's moments are the negatives of the two set integrals of $s_l z$. Their different mean energies give rank two.

Truncate the contacts to a sufficiently large finite interval containing those controls. The omitted four moments tend to zero. Restore them with the controls using less than half their ranges. Retain direct transfers unchanged. For exact target moments and for a neighborhood of them the reserve still has a common positive lower bound. On that interval write each adjusted return logit as $u(E)+B_1E$ with $B_1=-1/T_1$ fixed. The intercepts $u(E)$ are bounded. Bracket them by a finite grid. Mix the two neighboring Fermi occupations linearly to give the requested occupancy **exactly** at each energy. The grid can be arbitrarily fine. The reserve changes uniformly by an arbitrarily small amount by continuity on the compact occupation range. Interpolation weights can be taken continuous in the offsets at each energy where $s_l>0$. Give each grid state a separate potential contact mode for each lead.

Direct exchange with fraction $d$ and the two sets of mixed contacts are implementable as a convex combination of permutations at each energy. First select the direct swap with probability $d$. On the remaining fraction independently select a contact or reflection at each lead with its prescribed conditional weights. The separate modes prevent a conflict. Convex mixtures here and below are intermediate mathematical controls. Section 7 produces a single unitary amplitude.

The construction works for any nearby pair of hot moments with the cold pair its negative. For each such target we have a finite list of positive-temperature contacts, exact $\sum b_i=0$, and $R=\sum y_i^Tb_i>0$. For later use, with this list and states fixed we can still change the lead moments independently in a small neighborhood, allowing the probes to go off balance temporarily.

# 4. Completing the demands at two temperatures

Set $B_2=-1/T_2\ne B_1$, $D_0=B_1-B_2$. Work on the complete bipartite graph with first-layer vectors $(u,B_1)$ and second-layer vectors $(v,B_2)$. Add two previously unused probes to each layer, with intercepts $L$ and $-L$ for a large $L>0$. All original contact probes belong to the first layer. Orient each edge from first to second. Write $d_e=y_i-y_j$ and assign a desired vector of particle and energy currents $J_e$ from $i$ to $j$. We require its outgoing divergences to equal the prescribed $b_i$. Each edge has a positive entropy allocation $q_e=d_e^T J_e$.

There is a fourth balance condition in addition to the two sums and the ordinary entropy budget. Define
$$
 W_1(u)=(u^2/D_0,u)^T,\quad W_2(v)=(v^2/D_0,-v)^T,\quad
 k_e=(u+v)/D_0 .
$$
Then $W_i-W_j=k_e d_e$. Put $R_W=\sum_i W_i^Tb_i$. The necessary and sufficient conditions for the edge vectors are
$$
 \sum_i b_i=0,\qquad \sum_e q_e=R,\qquad \sum_e k_e q_e=R_W . \tag{1}
$$

To prove sufficiency, start with $q_e d_e/\|d_e\|^2$ and add arbitrary perpendicular vectors. A field $w_i$ annihilating all these corrections has differences $w_i-w_j$ parallel to $d_e$. On the four added vertices the four edge constraints are independent. In any dependence, inspection at a vertex gives zero coefficients on its two nonparallel incident directions. Every additional vertex has two independent constraints to the opposite anchors. Thus the annihilator has dimension at most four. It contains the four-dimensional space
$$
 \mathcal L=\{w_i=b+r y_i+s W_i:\ b\in\mathbb R^2,\ r,s\in\mathbb R\}.
$$
Indeed the differences on the like-signed anchor pairs have coefficients $r\pm 2Ls/D_0$, so the exhibited fields are independent. Orthogonality proves (1). Solutions can be taken linear in the demands and allocations on that subspace by a fixed right inverse.

Choose $L$ so $2L/|D_0|>|R_W|/R$. The two like-signed anchor edges have $k_\pm=\pm 2L/D_0$. Assign a small $\epsilon>0$ of entropy to **each** bipartite edge for a narrow exchange at its crossing. The remaining two budgets in (1) can be split between the like-signed pairs with strictly positive shares $q_+,q_-$, bounded away from zero as $\epsilon\to0$. They use separate additional exchanges.

# 5. Exact exchanges and stability

For each share $q_\pm$ use a short interval centered at
$$
 E_\pm=\frac{-2(\pm L)}{B_1+B_2}.
$$
There the two logits are opposite and unequal. Choose a constant transmission by dividing $q_\pm$ by the integral of $(\ell_i-\ell_j)(f_i-f_j)$ over that interval. Subtract the resulting divergences from the target. The two scalar budgets change by exactly $q_\pm$ and $k_\pm q_\pm$. All moments remain bounded as the widths tend to zero since the center gaps are nonzero. Equation (1) supplies uniformly bounded remaining vectors $J_e$ with $d_e^T J_e=\epsilon$ on each edge.

On edge $e$ put $x=E-E_e$ about the crossing, so $\ell_i-\ell_j=D_0 x$. For particle demand $J_{e,1}$ the two integrals required are
$$
 \int t(f_i-f_j)\,dE=J_{e,1},\qquad
 \int t x(f_i-f_j)\,dE=\epsilon/D_0 .
$$
Use two bands $[-2w,-w]$ and $[w,2w]$ in $x$ with $w=c_0\epsilon$. The first-to-second ratios of the unweighted integrals have opposite signs and magnitudes at least $1/(2w)$. Choose $c_0>0$ so the required ratio $D_0 J_{e,1}/\epsilon$ lies strictly between them with uniform fractional slack. Split the second integral accordingly, with strictly positive constant transmissions on both intervals. Since $f_i-f_j=D_0 x$ times a positive smooth function near the crossing, the amplitudes have order $\epsilon^{-2}$ and the integrated weights order $\epsilon^{-1}$. Constants may depend on the finite contact design. Realize each amplitude $t$ by a separate bank of more than $t$ pairs with equal fractional swap probabilities. All unused modes reflect. Simultaneous bands on different banks do not conflict.

Let $H$ be the Jacobian of the **outgoing** probe residuals in their natural coordinates $y$, keeping all bands, amplitudes and leads fixed. For variation vectors $w_i$ write $p_i(E)=w_i^T z$. Its quadratic form has contact terms $\int t_{li}g_i p_i^2$ and internal terms
$$
 \int t_{ij}(p_i-p_j)(g_i p_i-g_j p_j)\,dE . \tag{2}
$$
We prove that its symmetric part is positive definite.

**Fast directions.** On every crossing band expand the integrand of (2) excluding $t_{ij}$ about $E_e$. The leading term is $g_i(E_e)[(w_i-w_j)^T z(E_e)]^2$. The remainder is bounded by $C\epsilon\|w\|^2$. After integration the leading positive form has kernel exactly $\mathcal L$ by (1) and is at least $c'\epsilon^{-1}$ times the squared norm on its orthogonal complement. The remaining matrix is bounded in norm. On $\mathcal L$, $p_i-p_j=(r+s k_e)(\ell_i-\ell_j)$ and $g_i-g_j=O(\epsilon)$. Thus the integrated crossing terms restricted to $\mathcal L$ are $O(\epsilon)\|w\|^2$.

**The four remaining directions.** On $\mathcal L$, as the two auxiliary intervals shrink, each auxiliary contribution tends to
$$
 q_\pm\,g_i(E_\pm)
 \frac{(\ell_i-\ell_j)(E_\pm)}{(f_i-f_j)(E_\pm)}
 (r+s k_\pm)^2 .
$$
The coefficient is positive because $g_i=g_j$ at the center and the Fermi function increases with the logit. The two contributions force $r=s=0$ in their common kernel. The remaining common vector $b$ is controlled by the contacts, since no nonzero affine function vanishes on a positive-measure set. Consequently the limiting restricted form is positive definite. Fix the auxiliary widths sufficiently small first, then take $\epsilon$ sufficiently small. The off-block norms are bounded and the fast diagonal block grows as $1/\epsilon$, so the Schur complement is positive.

The linearization is $-C^{-1}H$ with block diagonal $C$ positive definite. It is similar to $-C^{-1/2}H C^{-1/2}$, whose symmetric part is strictly negative. Smoothness gives local exponential stability for all positive constant densities. The rate need not be uniform in those densities.

# 6. One mode per probe and full moment control

Replace each probe group $i$ with $n_i$ one-mode probes at the same state. Average all allowed routing patterns over uniform permutations of the modes within each group, applying the same relabeling to both directions and permuting groups independently. There are no within-group exchanges except reflection. Each copy has average current $1/n_i$ times its group's total, hence balances.

The clone quadratic form splits into the original form on variations constant in each group and positive diagonal terms on variations summing to zero within each group. In detail, a diagonal derivative block in group $i$ is the original own block divided by $n_i$, while each off-group block from $j$ to $i$ is the original divided by $n_i n_j$. All own blocks are positive definite by the exchange bands. The new symmetric part is therefore still positive definite.

At these fixed states the vector of **all** terminal particle and energy moments has a feasible neighborhood in the subspace where their two totals vanish. To see this, the four contact controls from section 3 independently vary the four lead coordinates with continuous small changes of probe moments and Jacobian. For the remaining probe-only corrections take any edge between a pair of copies in opposite layers. Fix a relabeling matching the two copies to a particular internal bank on one of its crossing bands. That relabeling has positive weight. Conditional on it, the swap probability lies strictly between zero and one and is independent of other disjoint operations. Vary that probability on two separated subsets inside this one band. The two integrated vectors are independent because the occupation difference has constant nonzero sign and the mean energies differ. This changes only the two copies' opposite currents. A spanning tree in the complete bipartite clone graph now supplies arbitrary small zero-sum probe corrections via a fixed linear right inverse. Overlapping parameter changes can be made simultaneously because the changes are small, on fixed disjoint mode pairs or different mixture components. Thus we have a continuous local family of relaxed assignments, exact in its moment coordinates and still strictly stable in its Jacobian form. The perturbed assignments serve as controls. Only the central target is required to balance.

# 7. Exact correction with a single prescribed pole location

Here are details of the approximation step to make clear that we also preserve stability. Fix the finite states and mode counts from section 6. Choose a small simplex of realizable moment vectors enclosing the target in the conservation subspace. The relaxed assignments at its vertices have a common positive lower bound on the symmetric Jacobian. Interpolate the assignments by their barycentric weights. All operations are mixtures of mode permutations consisting of disjoint swaps and reflections. Both currents and Jacobian entries depend linearly on mixture probabilities. It suffices to approximate this entire family uniformly in these integrals by a continuous family of symmetric rational inner amplitudes.

Use the circle coordinate $z_0=(E-\bar\zeta)/(E-\zeta)$ for the chosen lower-half-plane point $\zeta$. After the change of variables all integrands for each pure pattern are continuous even at the point at infinity, since Fermi differences and derivatives decay exponentially. Subdivide the circle into short arcs. On each arc use the patterns in a fixed order on subarcs with lengths equal to their integrated probability masses in angle. The resulting errors in all integrals tend uniformly to zero by uniform continuity. The endpoints depend continuously on the simplex parameters and the jump count is now uniformly finite.

For clarity we give the gate step from the [prescribed-location construction](../2026-12-19-prescribed/one.md) with a small regularization. Smooth each individual swap indicator on the circle by a Fejér kernel of order $n$, and mix in a fraction $1/n$ of the constant $1/2$. The result $F$ is strictly between zero and one. Its $L^1$ error tends uniformly to zero since translating an indicator changes its integral norm by at most the jump count times the angle, and the kernel is an approximate identity. Set
$$
 a=1-(1-\cos\phi)F,\qquad b=F\sin\phi,\qquad \phi=\pi/4 .
$$
By spectral factorization write $1-a^2-b^2=2(1-\cos\phi)F(1-F)=c_1^2+c_2^2$ with $c_1,c_2$ real trigonometric polynomials continuous in the controls. Indeed take the real and imaginary parts of the outer polynomial factor normalized positive at zero. Its coefficients depend continuously on the positive trigonometric polynomial, for example by the analytic exponential of the nonnegative Fourier part of its logarithm with half the constant coefficient. The usual factorization follows by pairing reciprocal conjugate roots.

On the selected pair use $aI+i(b X+c_1Y+c_2Z)$ with the Pauli matrices, and identity elsewhere. This is unitary on the circle. Multiply the entire matrix by a common sufficiently high power of $z_0$ to clear negative powers. It is a polynomial inner matrix on the disk, hence rational inner on the energy half-plane with only the prescribed possible pole. Up to phase it approximates the selected half-swap or identity with error bounded by a constant times the square root of the indicator error. The integrated error tends uniformly to zero by Cauchy–Schwarz. Multiply one gate per pair in fixed order to make $U$ and use $UU^{\mathsf T}$. Ideal active half-swaps are disjoint and square to swaps up to phases. Telescoping the finite product proves uniform integral approximation for all required entries. The use of a scalar phase on **all** modes leaves every probability unchanged.

In moment coordinates on a closed ball about the target $m_0$ inside the simplex, the actual rational family has continuous moment map $m+e(m)$ with $\sup\|e\|$ less than the ball radius. The map $m\mapsto m_0-e(m)$ lands inside the ball. Brouwer gives a fixed point, hence **exact** moments. The Jacobian remains strictly positive in symmetric part throughout the ball by uniform approximation. At the fixed point all probes balance, so the stability calculation applies. Repeating this for the neighborhood of external pairs supplied by section 3 proves the theorem.

# 8. Scope, related work and falsification

The strict-contact argument also works for any positive reserve contact plan with both leads in contact. Mixing an arbitrary stationary reciprocal plan with an arbitrarily small fraction of such a plan shows that the unrestricted stationary current region and the locally stable restricted region have the same closure. A strict plan at fixed voltage is obtained by full contacts to two probes at their respective lead potentials and squared temperatures $T_H^2-\alpha$ and $T_C^2+\alpha$ for small positive $\alpha$ when $T_H>T_C$. The Fermi moments give equal and opposite contact energies $c\alpha/2$, zero particle transfer and positive reserve. For equal lead temperatures and different potentials, use two probes at the common midpoint potential, each with squared temperature $T^2+(\mu_H-\mu_C)^2/(4c)$ and then displace their potentials slightly **toward** their own leads, adjusting the common squared temperature to conserve energy. The resulting opposite particle currents have strictly positive dot sum. These are comparison plans, not measurements.

The theorem does not quantify a useful gain for a given oscillator. At fixed internal resources the strongest possible cycle may still beat every equilibrium. A distribution supported on several stationary states is excluded from the strict-improvement hypothesis. The two prescribed temperatures are operating states of floating probes, with no external thermostats attached. A high-order repeated-pole approximation could entail large delay. Its stability proof uses instantaneous occupancies and gives no stability guarantee for a delayed circuit.

The proof builds on the [stationary contact completion](../2026-12-19-contacts/contact.md), [two-temperature rational realization](../2026-12-19-contacts/rational.md), [prescribed pole argument](../2026-12-19-prescribed/one.md) and [inventory dynamics](../2026-12-20-existence/index.md) in this repository. The extra tasks are strictness for recurrent motion, control of the additional bipartite constraint, stability of the completed equilibrium, and exact unscaled restoration of moments with derivative control. Compare the distinct setting of externally driven scattering in [Potanina et al., Physical Review X 11, 021013 (2021)](https://doi.org/10.1103/PhysRevX.11.021013). No claim of priority, hardware validation or independent peer review is made.

The [fixed-device separation](../2026-12-20-free-voltage/README.md) compares a cycle with steady mixtures while retaining the fixed scattering network. Here the scattering network may change.

For a numerical stress test see the [six-probe example](demo/README.md). It concerns the internal allocation and Jacobian only. A useful independent challenge is to derive (1) and the fast and slow quadratic forms without using the code, then repeat the stability test for a nontrivial cloned and rationalized device including its scattering delay.
