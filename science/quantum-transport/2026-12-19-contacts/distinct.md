---
title: "One-mode probes with distinct states at unchanged lead currents"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

The finite contact witness admits a strengthening. One can use only **one-mode probes, all at distinct states**, keep finitely many energy bands, and preserve the exact two moments at each lead. The internal signatures and edge coefficients are design variables. The construction places no practical bound on the number of probes, the number of bands, or the precision of the controls.

## Setting

Use shifted energy $x$, $u=(1,x)^{\mathsf T}$, and signatures $y_i$ such that the probe occupation is
$$
 f_i(x)=(1+\exp(-y_i\cdot u))^{-1}.
$$
The slope component of $y_i$ is negative. Assume finitely many distinct signatures affinely spanning the plane. Every signature that touches a lead has at least one contact of positive measure, and any one signature touches at most one lead. The two leads can operate their distinct contacts simultaneously. The direct lead-to-lead swaps, when present, occupy separate bands. Take finitely many constant-transmission bands of bounded support. These hypotheses hold for the contact witness, where each signature is used on one band.

Let $b_i$ be the desired internal outgoing two-moment vector at probe $i$, the negative of its outgoing contact moments. Assume
$$
 \sum_i b_i=0,\qquad R=\sum_i y_i\cdot b_i>0 .
$$
Only the strict sign of this last quantity is needed. The signed reserve may be arbitrarily small.

## Choosing interior controls for the internal exchanges

For completeness, write $J$ for rotation by a right angle. On each ordered pair of distinct probe signatures start with antisymmetric currents
$$
 c_{ij}=\frac{R(y_i-y_j)}{\sum_{k<l}|y_k-y_l|^2}.
$$
The residual $b_i-\sum_j c_{ij}$ has zero sum and zero pairing with $y$. Correct it by adding currents proportional to $J(y_i-y_j)$ on each pair. Here is an elimination procedure. Fix three noncollinear anchors. At each nonanchor the two directions toward a suitable pair of anchors are independent after rotation. Resolve its residual into those two directions, updating the anchors' residuals by antisymmetry. For the remaining triangle eliminate one vertex the same way. The residuals at the final two vertices are opposite and perpendicular to their signature difference by the preserved constraints. A final rotated edge accounts for them exactly.

The resulting current on each pair satisfies $(y_i-y_j)\cdot c_{ij}>0$. Two disjoint small intervals suffice to realize it with as many parallel modes as needed. To verify the strict interior property, let $y_i-y_j=(a,b)$. If $b\ne0$, the available rays are $\operatorname{sign}(a+bx)(1,x)^{\mathsf T}$. At a strict current $c$ with nonzero first coordinate, $x=c_2/c_1$ gives a ray parallel to $c$ in the correct direction. Bracket this value strictly with two energies of the same occupation ordering. For zero first coordinate, take energies on opposite sides of the crossing $-a/b$. The equal positive combination of the signed rays is vertical in the correct direction. If $b=0$, the first coordinate is nonzero and the same bracketing works with the common ordering. In all cases the current is strictly inside a cone of two independent rays. This remains true when the rays are replaced by integrals of $u(f_i-f_j)$ on small intervals about the two energies. Use the two strictly positive coefficients in this basis. Divide both by a common integer larger than either, at least two, and realize the result on that many parallel channel pairs. Thus each of those channel pairs uses two transmissions strictly between zero and one, and the two moment columns are independent. Different signature pairs can use entirely separate channels.

## Splitting the modes with a connected graph

Pad each probe to a common power-of-two number $K$ of channels using reflections. Take $K$ large enough to allow channel labels in $\mathbb Z/K\mathbb Z$ to be chosen as follows. On one chosen internal signature pair use two of its parallel channel pairs with respective labels $(0,0)$ and $(1,2)$. All remaining labels can be assigned injectively at each probe, independently across probes. This choice will connect all the resulting copies.

Use a common partition of the energy axis into $K$ shares, each a finite union of intervals, such that **each individual channel-pair band** has exactly $1/K$ of its two currents in each share. Include in the list of split integrands the transmission on each such band times the two Fermi-difference moments there, separately by band. Also include the indicators of lead-contact bands to ensure positive contact measure in every share. The Hobby–Rice theorem bisects a finite list of real integrable functions on a bounded interval by a sign function with finitely many sign changes. Apply it to the full list, then recursively to its products with the indicators of the previously formed pieces. All partitions are common to all probes. Outside the finite support take any one share.

Now separate each channel into its own one-mode probe with the same signature. On share $s$, shift every original probe channel label by $s$ modulo $K$, leaving the leads fixed. This is a simultaneous relabeling of unitary reciprocal two-mode blocks and reflections. Each copy receives one share of every original channel's integrated balance at its signature, hence has zero net moments individually. The outgoing lead currents are unchanged pointwise.

Each original internal channel pair with labels $(a,b)$ now supplies the matching $i_{a+s}$ to $j_{b+s}$ for all $s$. Each such clone edge retains two independent transmission controls. Indeed their moment columns are exactly $1/K$ of the original columns on the two separate bands, by the partition and positivity of the original transmissions. On the chosen signature pair the matchings with offsets zero and one together connect all copies of both signatures. Every other signature is attached by a matching to this connected set. Thus the internal graph of copies has a spanning tree.

## Perturbing the states exactly

For a signature with lead contacts write $y_{ik}$ for the signature of copy $k$. The outgoing contact moments of that copy are
$$
 C_{ik}(y_{ik})=\int u\,t_{ik}(x)(f_{ik}(x)-f_{\rm lead}(x))\,dx.
$$
The transmission $t_{ik}$ is fixed by the partition. At the original signature the derivative is the positive definite matrix
$$
 H_{ik}=\int t_{ik}(x)f_i(x)(1-f_i(x))uu^{\mathsf T}\,dx.
$$
Positive measure suffices for strict definiteness since a nonzero affine function vanishes on at most one point. Hence, by the implicit function theorem, one can keep $\sum_k C_{ik}$ unchanged by varying copy zero to compensate small perturbations of the other copies. This restoration preserves both moments at the corresponding lead even for a unit-transmission contact.

In detail fix $\xi\ne0$ and distinct positive $a_k$ for $1\le k<K$, and set $y_{ik}=y_i+\tau a_k\xi$ for these copies. The derivative at $\tau=0$ of the compensating copy is
$$
 -H_{i0}^{-1}\sum_{k=1}^{K-1} a_k H_{ik}\xi.
$$
It cannot equal any positive multiple of $\xi$. Multiplying a putative equality by $\xi^{\mathsf T} H_{i0}$ would equate a negative scalar with a positive one. Therefore all copies are distinct for sufficiently small positive $\tau$. At signatures without lead contacts use arbitrary distinct perturbation vectors. The original signatures are separated and the temperature restriction is open. Thus all perturbed signatures can be taken distinct, with positive temperatures, and any strict original temperature bounds are preserved.

After this step leave the lead contacts fixed. The residual balance errors at the copies sum to zero since the aggregate moment of each contact group was preserved. On each edge of the chosen spanning tree vary its two internal transmission controls. The corresponding two moment columns at each edge remain independent by continuity. Solve from the leaves inward, correcting each residual exactly on the incident tree edge and updating its neighbor by antisymmetry. The last residual vanishes by the total sum condition. All corrections tend to zero with $\tau$, so each coefficient stays strictly interior. At every energy the active pairs are still disjoint and each is realized by a symmetric unitary block with diagonal $\sqrt{1-t}$ and off-diagonal $i\sqrt t$.

This proves existence with exact prescribed lead moments, including separate particle and energy balances of every one-mode probe. The perturbation and the internal controls are selected together. The argument gives no dynamical stability or uniqueness at fixed scattering parameters.
