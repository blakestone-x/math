# One ring of one-mode probes reaches the reciprocal ceiling

Use the [matched reciprocal model](../2026-12-19-resource-rates/resources.md) and count an internal edge whenever two probes exchange on any nonempty energy band. The equilibrium temperatures and potentials of all probes are design variables. Every probe balances its two moments separately. Let $P_\infty$ be the unrestricted supremum, either with exactly the direct reference heat or under that cap.

**Theorem.** For $N$ one-mode probes the optimal loss remains $\Theta(N^{-2})$ with all of these restrictions simultaneously.

* The internal graph is a single cycle. Every probe has exactly two internal partners and only one external partner. Its external connection opens on one bounded interval.
* Every internal edge carries just one bounded interval of complete swaps. On every band all operations are disjoint complete swaps or reflections.
* The probe temperatures are distinct. The total number of consecutive bands is $O(N)$.

Deleting all internal cycles forces at least order $1/N$ loss by the [forest theorem](forest.md), even if each probe can contact both leads. No cost for temperature or energy range is imposed. The graph statement concerns ideal routing. Passive rational approximation can change the support graph.

## How many probes must be in contact with the leads?

Let $K$ count only the probes connected to at least one lead on a set of positive measure. Allow arbitrarily many auxiliary probes and arbitrarily many modes on those auxiliaries. If the $K$ contact probes have only one mode each, then
$$
 P_\infty-P\ \gtrsim\ (K+1)^{-2}.
$$
Consequently a routing with $B$ bands of complete swaps has optimal loss of order $B^{-2}$ even with no bound on auxiliary count, since $K\le 2B$. More generally a measurable routing in which the leads meet only $K$ one-mode probes has the same order of optimal loss.

For the proof let $q_i$ denote the particle current into contact probe $i$ from the leads, and write $z_i=A_i+B_i x$ with $B_i>0$. The internal entropy $R$ obeys
$$
 R\ge \frac12\sum_i B_i q_i^2.                                    \tag{1}
$$
Indeed at each contact probe put $f_i=F(z_i)$ and define $h_i=f_i+\sum_jT_{ij}(f_j-f_i)$ summing only over internal links. This is a convex combination, and balance gives $\int(h_i-f_i)=-q_i$. The entropy on each link is the sum of both directed Bernoulli divergences, weighted by transmission. Keep the terms arriving at contact probes and use convexity in the arriving occupation to get $R\ge\sum_i\int D(h_i\Vert f_i)$.

The reference $f_i^*=F(z_i+B_i q_i)$ has the same integrated change from $f_i$ as $h_i$, since translation by $q_i$ changes the integrated occupation by $-q_i$. The log odds of $f_i^*$ differ from those of $f_i$ by a constant. Expanding the divergences therefore gives
$$
 \int D(h_i\Vert f_i)=\int D(h_i\Vert f_i^*)+\int D(f_i^*\Vert f_i).
$$
The last integral is $B_i q_i^2/2$, as follows by differentiating it in $q_i$ and using $\int -f_i'=1$. This proves (1).

Suppose along a sequence with loss $\Delta$ that $(K+1)\sqrt\Delta\to0$. The [contact compactness and tangent argument](../2026-12-19-resource-rates/resources.md), Sections 1 and 3 through equation (11), applies with $K$ in place of the total number of probes in the contact approximation. Indeed the discarded contact weights are $O(\Delta/\eta^2)$ and the length bound for all lines missing a tangent slope by a fixed positive amount is $O(K\eta)$, with $\sqrt\Delta\ll\eta\ll1/(K+1)$ in the sense of vanishing ratios. No auxiliary probe enters that calculation. Upon subsequence extraction, the same nonzero limiting signed measure gives a compactly supported Lipschitz function $\chi(A,B)$ inside $B>0$ with
$$
 \lim\sum_i q_i\chi(A_i,B_i)\ne0.
$$
On its support $B_i\ge b>0$. Cauchy–Schwarz and (1) bound the absolute sum by $\|\chi\|_\infty\sqrt{2KR/b}$. The entropy multiplier stays positive along the subsequence, so $R=O(\Delta)$ by equation (6) of the same paper. This is a contradiction.

## Constant contact data

For the upper construction use [the resource theorem](../2026-12-19-resource-rates/resources.md), Sections 4 and 5, up to the internal completion. At a fixed large mesh parameter there are $n=O(N)$ private contact states, one for each lead in each used cell. At first their logits are constants $A_i$. The demands for outgoing internal moments are
$$
 b_i=(q_i,m_i)=\int (1,x)(f_{\ell(i)}-F(A_i))\,dx
$$
on the assigned contact portions, in the energy coordinate $x=E-v$. The external controls give
$$
 \sum_i b_i=0,\qquad -\sum_i A_iq_i=\rho>0 .
$$
The prescribed heat holds exactly and the loss is $O(N^{-2})$. The [matched saddle proof](../2026-12-19-support/matched_saddle.md) gives the same optimum for the cap and equality. At this optimum the ideal direct set is a single interval. Thus one may simply add its two endpoints to the mesh. There are at most linearly many bands and each retained contact is one interval. The four-control approximation from the resource theorem applies to these logits since they are the analytic optimizing contacts at the maximizing bias with a positive entropy multiplier. In detail, divide the stationary score by the positive power coefficient $\beta_m$. In the contact notation of the resource theorem the entropy multiplier is then $1/\beta_m$, the heat price is $a_m/(2\beta_m)$, and the base affine price is $-((1+s_m)x+e_m)/\beta_m$ from the cold contact. The hot price difference has the required direct offset by the definitions of $a_m,\beta_m$.

Split any zero-particle contact into its positive and negative pieces, using the same constant twice. A private constant cannot coincide with the strictly monotone lead logit on a positive-length interval. Hence every retained $q_i$ is nonzero. The split costs at most one extra cut per contact. The four external controls still apply, with simultaneous shifts on the split labels. The Jacobian of the four grouped controls remains invertible after these operations. The number of probes can be adjusted upwards to any prescribed larger total by cutting further strict-sign subintervals off one contact, keeping the residual particle demand nonzero. For exactly $N$ probes start at a sufficiently small constant multiple of $N$ as mesh parameter. We may assume $n\ge3$.

## A free circulation

Order the probes arbitrarily and use indices cyclically. Orient edge $i$ from $i$ to $i+1$. Choose $r>1+\sum_i |q_i|$ and put
$$
 J_i=r+\sum_{j=1}^i q_j .
$$
All $J_i>1$ and consecutive values differ since every $q_i\ne0$. Choose positive $\rho_i$ summing to $\rho$. Define positive numbers $c_i$ by the differences
$$
 \omega(c_{i+1}-c_i)=\rho_i-(A_{i+1}-A_i)J_i .
$$
These differences sum to zero by cyclic summation. Take $c_1=3/2$ and $\omega>0$ so large that every $1<c_i<2$, uniformly over choices of the split. They can be chosen distinct. Equality $c_i=c_j$ for any distinct pair is one proper affine hyperplane in the open simplex of splits, obtained by summing differences over a nonempty proper arc. Finitely many such hyperplanes cannot cover the simplex.

Set the actual logit slope to $\theta c_i$ for small $\theta>0$. Continue the external controls with $\theta$, retaining zero total moments and the prescribed heat. Use $A_i(\theta)$ and $(q_i(\theta),m_i(\theta))$ for the corrected intercepts and demands. In the rescaled coordinate $s=\theta x$ prescribe on edge $i$ the scaled vector
$$
 (J_i(\theta),K_i(\theta))
 =\left(r+\sum_{j\le i}q_j(\theta),\
         \omega+\theta\sum_{j\le i}m_j(\theta)\right).
$$
Successive differences give exactly the scaled demands $(q_i(\theta),\theta m_i(\theta))$. At $\theta=0$ and $s_i=\omega/J_i>0$ the logit at $i+1$ exceeds that at $i$ by $\rho_i/J_i>0$. Hence the occupation difference $g_i(s,\theta)=F(A_i(\theta)+c_i s)-F(A_{i+1}(\theta)+c_{i+1}s)$ is strictly positive near $(s_i,0)$. Adjacent centers differ, although collisions of centers belonging to disjoint pairs are allowed.

## Exactly one full swap per edge

On edge $i$ use a swap of width $w$ centered at $u/\theta$ in the physical $x$ coordinate. Its two scaled moments are
$$
 \int_{-w/2}^{w/2}(1,u+\theta t)g_i(u+\theta t,\theta)\,dt .
$$
At zero they equal the target for $u=s_i$ and $w=J_i/g_i(s_i,0)$. Their derivative with respect to $(w,u)$ has determinant $w g_i(s_i,0)^2>0$. Continue these two controls by the implicit function theorem to attain the two target components exactly. Consecutive centers diverge from one another in physical energy, and all centers diverge from the bounded lead contact bands for fixed mesh. All widths stay finite for that mesh. Thus incident bands do not overlap, every probe has exactly one mode and all balances hold separately. There are two new endpoints per edge. Taking $\theta$ sufficiently small preserves the claimed power order, with no bound on the scale required. This proves the construction.

## Six finite ring designs

The same construction permits both leads to use a single probe, provided their two contact intervals are disjoint. The following examples use this option. They have exactly $Q_*$, exactly the displayed power, positive distinct probe temperatures, one mode per terminal and exactly as many internal links as probes. Each internal link has one full-swap interval.

| Probes | Power | Gain above direct | Lead-to-probe links |
|---:|---:|---:|---:|
| 31 | 0.411750 | $30.15\%$ | 61 |
| 32 | 0.412950 | $30.53\%$ | 62 |
| 67 | 0.427170 | $35.03\%$ | 130 |
| 123 | 0.430240 | $36.00\%$ | 239 |
| 256 | 0.431270 | $36.328\%$ | 492 |
| 480 | 0.431506 | $36.402\%$ | 922 |

The displayed percentage gains are strict lower bounds. The 480-probe power lies within $0.000117$ of the [unrestricted ceiling](../2026-12-19-support/high.md). The 32-probe row uses 32 internal links and exceeds the power of the [previous 32-probe example](../2026-12-19-networks/windows.md) with 256 internal links. These comparisons involve no upper bound on probe temperatures, potentials or energy range.

### Inputs

In [rings.json](rings.json), $v$ is the bias and each entry in **bands** gives $(A_i,l_i,h_i,u_i,t_i)$ in the energy coordinate $x=E-v$. The hot lead swaps with probe $i$ on $[l_i,h_i]$ and the cold lead swaps with it on $[u_i,t_i]$. An interval of zero length is unused. The leads swap directly on **hc**. All listed decimals are exact. At a shared endpoint either matching may be chosen. Each probe starts with the constant logit $A_i$ before the four corrections and the small positive slopes.

To generate candidates we placed logits on a common mesh for the two leads. For a lead with Fermi argument $a$ and an affine contact price $c(a)$, the pointwise comparison uses $(c(a)-A)(F(a)-F(A))$. As $a$ increases, two successive constants $A<A'$ exchange order at most once for increasing $c$. Indeed the difference has derivative
$$
 (A'-A)F'(a)+c'(a)(F(A')-F(A))<0 .
$$
The resulting cuts can differ at the two leads. Varying both affine prices allowed the four lead moments to be fitted numerically. This explains the data construction. No numerical search is used by the proof.

### Exact corrections

Let $(n_0,w_0)$ be the two hot moments on **hc**. For the prescribed power $p$ and heat $Q_*$ the required four contact moments in order hot particles, hot $x$ moment, cold particles, cold $x$ moment are
$$
 (j,w,-j,-w),\qquad j=p/v-n_0,\qquad w=Q_*-p-w_0.
$$
Use the four zero-based indices in **controls**. Changing the constant occupation by $d_i$ subtracts from the four contact moments $d_i$ times the column
$$
 (h_i-l_i,(h_i^2-l_i^2)/2,t_i-u_i,(t_i^2-u_i^2)/2)^{\mathsf T} .
$$
The [checker](rings.py) verifies this matrix is nonsingular by rational elimination and solves for the exact four corrections using interval enclosures of the initial mismatch. It uses the [rational Fermi moment library](../2026-12-19-networks/heat_intervals.py) and [its error bounds](../2026-12-19-networks/windows.md). All corrected occupations are strictly between zero and one. If a correction stays inside $[a,b]\subset(0,1)$, the change in logit is at most $|d_i|/[a(1-b)]$ by differentiation.

The correction leaves every particle demand nonzero and the reserve above $10^{-7}$, as shown in the [log](rings.txt). As the slope parameter $\theta$ increases from zero, parameterize these four contacts by the occupation at $x=0$. The same nonsingular derivative continues the four target moments exactly by the implicit function theorem. The preceding circulation construction now gives all internal intervals. The proof supplies existence at finite positive temperatures and finite energies. It gives no useful numerical bound on those temperatures or energies.

Run the following in this folder with Python 3.11 or later and assertions enabled.

~~~sh
PYTHONPATH=../2026-12-19-networks python3 -B rings.py
~~~
