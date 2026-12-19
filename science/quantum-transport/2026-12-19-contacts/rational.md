---
title: "Two fixed probe temperatures suffice for the contact supremum with passive rational scattering"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

**Proposed theorem.** Fix the bias $v>0$, the two leads, and any positive heat cap as in the [contact bound](contact.md). Prescribe any two distinct positive probe temperatures. The power supremum in that paper is unchanged if all of the following restrictions are imposed simultaneously.

* Every probe has one mode. All probe states are distinct, with each probe temperature set to one of the two prescribed values.
* The full scattering matrix is rational, analytic and contractive in the upper half energy plane, symmetric and unitary on the real line.
* Every probe satisfies both integrated balances exactly.

The prescribed temperatures may be arbitrarily close, even if fixed before specifying the power tolerance. Probe potentials remain unrestricted. The number of probes and rational order are finite in each construction but have no uniform upper bound. The proof gives no estimate of cost, fabrication tolerances, dynamic stability or maximum delay. A single common temperature between the lead temperatures behaves differently, as shown in Section 6.

## 1. Preparing finite bands and two independent controls

We recall the coordinates $x=E-v$, $u=(1,x)^{\mathsf T}$, $h=(x+v)/2$, $F(z)=(1+e^z)^{-1}$. For a lead–probe contact with probe logit $z$, lead logit $g=h$ or $x$ and transmission $t$, the outgoing lead current is $j=t(F(g)-F(z))$. The contact quantities are $(N,W)=\sum\int u j\,dx$ and $R=-\sum\int z j\,dx$. Direct swaps are omitted from these three quantities. The lead power and heat include every external operation. Let $\beta_1,\beta_2$ be the prescribed distinct positive inverse temperatures.

By the contact formula, take a bounded-support design with finitely many logits, $N=W=0$, $R\ge0$ and heat at most the cap, with power arbitrarily near the positive supremum. We may require $R>0$ and strict heat slack at an arbitrarily small power cost. We describe the approximation explicitly to keep track of two controls.

At every energy mix this design with a small fixed fraction $\theta>0$ of the strict example in the contact proof. For the moment this is only an average of labeled actions. In that example the two hot contacts on separated bounded intervals above $x=v$ have the same positive constant outgoing current $J$. Choose closed intervals and $J$ small enough that both hot and cold transmissions there are uniformly interior. Allow the two hot transmissions to be multiplied independently by factors near one. The two resulting columns in $(N,W)$ are $\theta J\int u\,dx$ over the respective intervals, hence independent. With both factors one the average has $N=W=0$, $R>0$, strictly positive heat strictly below the cap, and power as close to the desired supremum as required.

Now replace this average by a finite interval design. Subdivide a compact interval containing all supports into cells of maximum length tending to zero, retaining the two strict-example intervals' endpoints. The action labels distinguish direct swaps, paired or individual lead contacts, and reflection, including the identity of the design being mixed and the finite list of logits used. Within a cell give each label a consecutive subinterval of length equal to its integrated mixing weight there. Ignore zero lengths. On that subinterval give each of its contacts or direct swaps the corresponding conditional mean transmission, weighted by that label. The two hot controls still multiply their respective groups of transmissions and remain admissible in a common neighborhood of one. At each contact on each subinterval use a fresh probe. Give it slope $\beta_1$ and choose the intercept to match the original logit at the cell center. Perturb those intercepts by arbitrarily small amounts to ensure distinct signatures. Use at least two distinct signatures of slope $\beta_1$. Add one auxiliary signature, with no external contacts and slope $\beta_2$, to ensure noncollinearity.

The resulting five integrated quantities $N,W,R,Q,P$ converge to those of the mixture, as do the two derivative columns for $N,W$. Indeed, freeze the original logits and the energy weights at the cell center. Then the conditional averaging identity gives exact equality of the frozen integrals. The errors before and after freezing tend uniformly to zero per unit cell length since the original list of affine logits is finite, the new slope is fixed, the support compact and the intercept perturbations uniformly small. In particular the factor $z$ in $R$ causes no difficulty. Hold $\theta$ fixed while refining. At sufficiently fine resolution solve the two-by-two linear system using the two hot factors to restore $N=W=0$ exactly. The factors tend to one, preserving admissibility, strict reserve, strict heat slack and the desired power tolerance.

## 2. Full rank of the balance controls

Apply the internal completion and connected channel splitting in the [distinct-state construction](distinct.md) to these contacts. Stop before perturbing the copies. This gives a finite network of disjoint reciprocal two-mode blocks on finitely many energy bands, with one mode per probe, the prescribed temperatures and both moments at each lead unchanged. Copies of each original probe still have the same signature at this stage. All probe balances vanish. Its internal graph has a spanning tree on the individual probes. Each tree edge has two independent interior transmission controls on separate sets of energies that are finite unions of intervals. These controls vary only the two endpoint balances and their columns at the two endpoints are negatives of each other.

Let there be $n$ one-mode probes. Use the $2(n-1)$ tree controls and the two grouped hot factors, now multiplying the corresponding contacts after relabeling. The former span exactly the subspace of probe moment errors summing to zero, by solving from leaves inward. For the two remaining columns the sum over all probe moments is minus the derivative of $(N,W)$, which is invertible. This property persists when splitting the channels because the grouped controls act on the same lead contacts pointwise. The full $2n$ by $2n$ balance map is therefore invertible in these controls. More precisely, with controls displaced by $c$ from their design values and states fixed, it is an affine map $c\mapsto Bc$ with $B$ nonsingular. The admissible controls contain an open ball about zero.

Perturb only the intercepts of the copies, keeping every temperature fixed and making all signatures distinct. The balance map stays affine in the controls. Its coefficients depend continuously on the intercepts, and its linear part stays invertible. Thus it can be restored to zero exactly by controls tending to the originals as the perturbations shrink. The strict control margins, heat slack and desired power tolerance persist. Recenter the controls at this restored point and use $B$ for the new invertible linear part. This step uses the two extra lead controls to allow the lead moments to change slightly. The stronger exact preservation of lead moments proved in the distinct-state note required freedom to vary the temperatures as well.

## 3. Rational gates for controlled swaps

We approximate the entire network, including variations of all controls on a small fixed compact ball. A constant mixing angle $\alpha=\arcsin\sqrt t$ on one pair gives the desired symmetric unitary block $\exp(i\alpha X)$, where
$$
 X=\begin{pmatrix}0&1\\1&0\end{pmatrix},\qquad
 Z=\begin{pmatrix}1&0\\0&-1\end{pmatrix}.
$$
Its half-angle matrix $V=\exp(i\alpha X/2)$ satisfies $VV^{\mathsf T}=\exp(i\alpha X)$. It is the product of two Hermitian unitary involutions $VZ$ and $Z$, since $ZX=-XZ$. Extend both involutions by the identity on all other ports.

For a chosen finite interval of this pair map its endpoints affinely to $q=-1,1$ with positive slope. For a Hermitian involution $H$ on the full network and a positive integer $k$ put
$$
 G_{H,k}(q)=\frac{q^{2k} I+i H}{\Delta_k(q)},
 \qquad
 \Delta_k(q)\Delta_k^\#(q)=q^{4k}+1 .
$$
Here $\Delta_k$ is the monic product of the lower-half-plane factors and $\Delta_k^\#(q)=\overline{\Delta_k(\bar q)}$. The gate is rational, analytic above the line, unitary on it by $H^2=I$, and tends to identity at infinity. The maximum principle for scalar matrix elements gives contractivity. On the line remove a common scalar phase so the denominator is $\sqrt{q^{4k}+1}$. Uniformly in $H$, the resulting gate tends to identity for $|q|>1$ and to $iH$ for $|q|<1$.

Multiply the two gates $G_{VZ,k}G_{Z,k}$ for each interval and pair in the design. Their limit up to common phases is $V$ on that interval and identity outside it, since the extra minus sign is common to **all** ports. Denote the ordered product of these factors by $A_k$. At energies away from the finitely many endpoints, simultaneous nontrivial limiting blocks occupy disjoint ports. Consequently
$$
 S_k=A_k A_k^{\mathsf T}
$$
is rational, symmetric, analytic and contractive above the axis, unitary on it, and all squared moduli converge to the desired probabilities. The pointwise convergence away from endpoints is uniform in the control ball. It uses common scalar phases only. No choice of a matrix logarithm varying with energy is needed.

## 4. Restoring the exact balances

Keep the signatures fixed. Every integrated current and first moment converges uniformly on the control ball, by applying dominated convergence to the supremum of the absolute errors. There are finitely many ports, and each fixed Fermi difference times $1+|x|$ is integrable. The controls enter continuously into the rational gates. Write the new balance map as $Bc+e_k(c)$, with $\sup\|e_k\|\to0$. For large $k$ the continuous map $c\mapsto-B^{-1}e_k(c)$ sends the closed control ball into itself. Brouwer's theorem gives a fixed point $c_k$, and $\|c_k\|\to0$. The balance equations hold exactly there. The heat cap remains satisfied by strict slack and power converges to that of the prepared design. This proves the theorem by taking the power tolerance arbitrarily small. The reciprocal upper bound already applies to every network in this smaller class.

## 5. Exact heat for the finite witness

A useful variant applies directly to the finite [contact witness](contacts.json) at $v=2.14$. Use its two interior hot transmissions, the strict internal reserve and the separate direct negative-energy trimming band giving exactly $Q_*$ with a strictly interior coefficient. The witness uses a different signature at each external contact, with temperatures strictly between 1 and 2. Its two hot moment columns are independent by the verified linear solve. The preceding splitting, perturbation and tree argument therefore apply directly, without the approximation in Section 1.

Append the heat equation $Q-Q_*=0$ to the balance map and use the direct trimming coefficient as one additional control. It has zero probe columns and nonzero heat derivative. Hence the enlarged affine map remains invertible. The same rational construction and fixed-point argument preserve exact heat equality and every probe balance simultaneously. Any strict power or gain lower bound of that trimmed witness is retained for all sufficiently large finite orders. This gives existence and does not bound the order needed for a particular tolerance.

The same strict lower bounds at exact heat hold for any two prescribed distinct positive temperatures. First apply the cell subdivision of Section 1 directly to the untrimmed witness, with no mixture. Its two existing hot controls suffice. Split each original band into many cells, keep its transmissions, and assign fresh states of slope $\beta_1$, matching the original logits at the cell centers up to arbitrarily small perturbations. Add an unused auxiliary signature of slope $\beta_2$. The two grouped hot moment columns converge to the original independent columns. Restore $N=W=0$ with these controls and then set the direct trimming coefficient from the remaining heat slack. Since the original controls are all interior, $R>0$, and both power and gain inequalities are strict, all of these properties persist for sufficiently fine subdivisions. Apply the connected splitting, intercept-only perturbation, and rational approximation with the augmented control map.

## 6. A single temperature between the lead temperatures

Suppose instead all probes have exactly one common inverse temperature $\beta\in[1/2,1]$. At every fixed bias, regardless of probe count or mode count,
$$
 P\le v\log(1+e^{-v}).
$$
Thus there is no improvement over the direct maximum at its heat cap. This conclusion already holds under reciprocal probabilities with the external capacities, using only the probe particle balances.

Indeed, set $a_0=(1-\beta)v$ and $z_0=a_0+\beta x$. Give price $v$ to the hot lead and to probes with intercept $a_i>a_0$, and give price zero to every other terminal. Internal exchanges pay nonpositively since the order of all probe logits is fixed by their intercepts. For $x<v$ we have $x\le z_0\le h$. The hot lead can receive positive price difference only against probes of logit at most $z_0$, and the cold lead negative price difference only against logits above $z_0$. Neither contact can pay positively there, and the direct exchange pays nonpositively as well. For $x>v$ we have $h\le z_0\le x$. The hot and cold contacts pay at most $v(F(h)-F(z_0))$ and $v(F(z_0)-F(x))$ per unit, respectively. Their sum equals the direct reward. Integrating with each lead's unit capacity and using the vanishing probe currents proves the bound.

At the direct engine's maximum-power heat cap the supremum with any two prescribed distinct positive probe temperatures is strictly above $0.4316226$ by the preceding sections. At a common temperature between the leads it is exactly $P_*$, about $0.316347$. For the latter supremum the direct step can be approached by finite-band direct swaps leaving strict heat slack, then by Section 3's rational gates. There is no contradiction with continuity for fixed finite resources. This limit permits the total number of modes to grow without bound.

The direct supremum at this common temperature also holds for exact heat equality, even in the rational class. Truncate the favorable direct half-line at a large energy. Fill the missing heat using an interior direct transmission on a fixed interval of strictly negative physical energy. Its full heat is positive, and the coefficient and the power cost go to zero as the truncation recedes. The gate approximation restores exact heat via this one control, with probes reflected.

## 7. Two probes at one temperature outside the lead interval

The range in Section 6 is necessary. At **every** common probe temperature strictly outside the two lead temperatures, two distinct one-mode probes can give strictly more power than the best direct engine at exactly $Q_*$. No estimate uniform in that common temperature is asserted. The claim also holds with passive rational reciprocal scattering.

Fix $v$ at the maximizing direct bias. Write $y=v-x=2v-E$, and parameterize the probe logit by $z=v-\beta y+c$. First take $\beta>1$ and set
$$
 \kappa=\beta-1/2,\qquad \alpha=\beta-1,\qquad 0<\alpha<\kappa .
$$
At a contact the outgoing hot current has the sign of $c-\kappa y$, and the outgoing cold current the sign of $c-\alpha y$. Start with the favorable direct half-line $y<0$. Use four small additional lead contacts with positive mean coordinates $y_i$ given by
$$
 y_3=1,\qquad y_4=\frac{1+\alpha/\kappa}{2},\qquad
 y_2=\epsilon=\frac{1-y_4}{8},\qquad
 y_1=\frac{\alpha y_2}{2\kappa}.
$$
They satisfy $0<y_1<y_2<y_4<y_3$. Choose two offsets
$$
 \kappa y_1<c_A<\alpha y_2,\qquad
 \alpha<c_B<\kappa y_4.
$$
Both ranges are nonempty. Set
$$
 \theta=\frac{y_2-y_1+\epsilon(1-y_2)}{1-y_4},\qquad
 \epsilon<\theta<1/4.
$$
The last bounds follow from $y_1<y_2/2$, $0<y_2<1/16$ and $1-y_4=8y_2$.

Use the following signed amounts of particles leaving the respective leads, times a common sufficiently small positive scale $t$. Each contact has the indicated mean $y$, meaning that the $y$-moment is its signed particle amount times that mean.

| Contact | Mean | Signed particle amount divided by $t$ |
|:---|---:|---:|
| $H$ to $A$ | $y_1$ | $1$ |
| $C$ to $A$ | $y_2$ | $-1+\epsilon$ |
| $C$ to $B$ | $y_3$ | $\theta-\epsilon$ |
| $H$ to $B$ | $y_4$ | $-\theta$ |

The signs are strict by the chosen offsets. The two total contact moments vanish by construction. At $A$ the desired outgoing internal particle amount is $t\epsilon>0$ with mean
$$
 y_{AB}=\frac{y_1-(1-\epsilon)y_2}{\epsilon}<0.
$$
This is feasible by a single reciprocal $A,B$ link because $c_A<c_B$ gives $f_A>f_B$ everywhere. The residual at $B$ then vanishes in both moments. For each of the four contacts and the internal link, take two small intervals strictly bracketing the required mean, preserving the strict current sign. The two integrated moment columns are independent, and positive coefficients realize the specified signed vector. Choose disjoint contact neighborhoods inside $y>0$. The internal link uses $y<0$ and may run simultaneously with the direct swap. All coefficients are strictly between zero and one when $t$ is sufficiently small.

For $0<\beta<1/2$ take $\kappa=1-\beta$, $\alpha=1/2-\beta$ in the same numerical prescription. Negate the offsets, interchange the two external leads in the table, and negate every signed amount. Indeed the new hot-contact sign is that of $-c+\alpha y$, the negative of the former cold sign. The new cold sign is that of $-c+\kappa y$. The internal link reverses as well. All total contact moments still vanish, and the two hot moments are unchanged because they are now the negatives of the former cold moments. Interval widths or transmissions may change with the occupations.

In both cases the added hot current is $t(1-\theta)$ and the added hot heat is $tq$ with
$$
 q=2v(1-\theta)-y_1+\theta y_4,\qquad 0<q<(2v+1)(1-\theta).
$$
Here $v>1$. Reduce the direct transmission on $-2<y<-1$ by a constant fraction giving exactly the heat reduction $tq$. This fraction is strictly between zero and one for sufficiently small $t$, and the lost current is at most $tq/(2v+1)<t(1-\theta)$. Hence the exact-heat power strictly exceeds $P_*$.

To recover the same strict inequality with rational scattering, fix such a $t$ and truncate the high-energy direct tail, decreasing the trimming fraction to restore heat. For a sufficiently distant truncation the fraction is still strictly interior and the power gain persists. The two controls on the internal pair have independent columns for the opposite probe moments. Two independent external contact controls span the sum of the probe moments. The direct trimming control changes only the additional heat equation. Thus the five equations have an invertible control matrix. Sections 3 and 4 restore all five equalities exactly for sufficiently large finite rational order. The two probe temperatures are unchanged and their states are distinct.

This establishes a dichotomy for the question of strict gain at a single prescribed probe temperature. It does not give the optimal power outside the lead interval.


The accompanying [exact checker](common.py) takes common temperatures $4$ and $1/2$. It uses a nearby rational bias $v=1.14455444$, computes the favorable direct heat there, then restores the precise reference heat on the same trimming band. The two verified positive power gains are about $7.36\times 10^{-8}$ and $1.48\times 10^{-7}$, respectively. These examples illustrate strictness. No numerical optimization of their gain was attempted.
