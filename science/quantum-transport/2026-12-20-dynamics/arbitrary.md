# Universal probe dynamics at any fixed pair of distinct leads

## 1. Result

Use the instantaneous, unit-density [inventory law](../2026-12-20-existence/index.md) and the local graph convention of [the signed-network construction](universal.md). Let $Q\subset\mathbb R^m$ be a compact box, $G$ any $C^1$ field on a neighborhood of $Q$, and $\epsilon>0$. Fix **any two distinct positive-temperature Fermi leads** $H,C$, with $T_H\ge T_C$. Choose $s$ strictly between the temperatures, or their common value if equal. Set $E_0=(\mu_H+\mu_C)/2$.

**Proposed theorem.** A time-independent reciprocal scattering device with finitely many floating Fermi probes and one mode per terminal has a normally attracting locally invariant graph over $Q$ on which the field, in explicit coordinates and after a constant positive time scaling, is within $\epsilon$ of $G$ in $C^1$. On that graph one can keep all probe temperatures and chemical potentials in arbitrarily small neighborhoods of $s$ and $E_0$ respectively. In particular they are strictly interior whenever the corresponding lead values differ.

The routing can consist of finitely many disjoint swap intervals with **no direct lead exchange**. Alternatively one may take symmetric rational inner scattering with simple determinant poles and any prescribed positive upper bound on off-diagonal transmission uniformly over all inputs and energies.

* At unequal temperatures the hot heat input is strictly positive throughout. With distinct chemical potentials one can choose either sign of the average electrical output at the **same fixed leads**. With identical chemical potentials, electrical work from the voltage difference is zero.
* At equal temperatures the design consumes electrical power.

The average claims concern motions staying on the graph, for instance a periodic orbit, or invariant measures supported there. They do not count changes of stored probe inventories as delivered work. There is no efficiency, power magnitude or physical frequency guarantee. The construction takes very small contact widths and uses an unbounded energy line. It treats local dynamics, without prescribing behavior outside a neighborhood of the graph.

The proof combines [pinning on one side of the leads](interior.md) with a four-layer realization of polynomial approximation in exponential coordinates.

## 2. The field to realize

On a slightly larger box approximate $G$ in $C^1$ to within $\epsilon/3$ by
$$
                G_0(X)=-X+\theta+A(\exp(WX)-\mathbf1),           \tag{1}
$$
where $W$ is $q\times m$ with nonnegative integer entries, $A$ is real $m\times q$ and exponentiation acts componentwise. Indeed express $G(X)+X$ in the smooth coordinates $(e^{X_i})_i$ and use polynomial approximation in $C^1$, for instance tensor Bernstein polynomials. The rows of $W$ are the exponent lists of its nonconstant monomials. Absorb the constant shifts in $\theta$. A dummy monomial with zero output coefficient may be included to make $q\ge1$.

Use four layers with coordinates $X,U,V,Z$ of sizes $m,q,q,m$ and dynamics
$$
 \begin{aligned}
 X'&=-X+\theta+Z,\\
 U'&=M(-U+WX),\\
 V'&=M(-V+\exp(U)-\mathbf1),\\
 Z'&=M(-Z+AV).
 \end{aligned}                                                    \tag{2}
$$
For fixed $X$ the last three equations have a unique stationary graph and the induced limiting slow field as $M\to\infty$ is (1).

In fast time $Mt$ the transverse linearization of this graph at the limit is triangular with diagonal $-1$. It is uniformly attracting on compact boxes. Extend the forcing functions of $X$ smoothly onto a torus and cut off the $X$ field outside the larger box as in [the local graph argument](universal.md), preserving the system near $Q$. The critical graph is compact and normally attracting, with zero tangent field in fast time. By Fenichel's theorem, for all sufficiently large $M$ the graph persists and the reduced field converges to (1) in $C^1$ on the prescribed neighborhood. Take a fixed such $M$ yielding error below $\epsilon/3$ and normal rates dominating the tangent rates with strict slack. Thus it suffices to approximate (2) in $C^1$ on fixed compact coordinate boxes about this graph. Take smooth cutoffs of the difference of fields inside the common chart as needed for graph persistence.

## 3. Coordinates that keep potentials interior

Use one probe for each coordinate of (2), with $E=E_0+sNx$ and large $N$. Write $u_i$ for each individual coordinate of the four layers. Choose a small parameter $\delta>0$ and use the following pins $r_i$ and state scales $\rho_i$.

| Layer | $r_i$ | $\rho_i$ |
|---|---:|---:|
| $X$ | $-\delta^{-6}$ | $\delta^2$ |
| $U$ | $-\delta^{-4}$ | $\delta$ |
| $V$ | $-\delta^{-2}$ | $\delta$ |
| $Z$ | $-1$ | $\delta$ |

Write $F(z)=1/(1+e^z)$ and $g=F(1-F)$. The probe logits and the selected intercepts and slopes are
$$
    N[a_i+b_i(x-r_i)],\qquad
    a_i^*=B_i r_i,\qquad b_i=B_i+\rho_i u_i/(Nr_i).
$$
At $a=a^*$ the temperature is $s/b_i$ and the chemical potential is $E_0+s\rho_i u_i/b_i$. The coordinate $X_i$ is explicitly $Nr_i(s/T_i-B_i)/\rho_i$ for each first-layer probe.

For unequal temperatures choose $B_i$ constant within each layer, strictly increasing from $X$ through $Z$, all as close to one as needed inside $(s/T_H,s/T_C)$. For equal temperatures first take $\mu_H<\mu_C$ and choose $0<d<(\mu_C-\mu_H)/(2s)$. Set $B_i=1+d/(N|r_i|)$. In either case both lead logits strictly bracket $Na_i^*$ at $r_i$ when $N$ is sufficiently large at fixed $\delta$. Indeed the leading terms are $(s/T_H)Nr_i$ and $(s/T_C)Nr_i$ for unequal temperatures. In the other case the effective logit is $Nr_i-d$ and the lead logits are $Nr_i\pm(\mu_C-\mu_H)/(2s)$.

### Pinned field

At each fixed $\delta$ let $N\to\infty$ first, then take $\delta\downarrow0$. The external pinning procedure to obtain each such field uses a separate innermost limit. Explicitly, let $S_i^{\rm int}$ be the sum of internal outgoing currents weighted by $x-r_i$ in the point model. Set $\lambda_i=1$ on $X$ and $M$ elsewhere. Let $\theta_i$ have the value in (1) on $X$ and zero elsewhere. Choose
$$
 D_i=\lambda_i r_i^2/B_i,\qquad
 d_i=B_i+\frac{\rho_i r_i\theta_i/(NB_i)-S_i^{\rm int}(a^*,B)}{D_i}.
$$
Use the two external sites $r_i\pm h$ with masses $D_i/(2h^2 N g(Na_i^*))$ split between the two leads to prescribe the effective occupations $F(N[a_i^*\pm d_i h])$. For each fixed $\delta,N$ strict bracketing ensures positive weights for sufficiently small $h$. By Sections 3–4 of [the interior oscillator](interior.md), as $h\to0$ the strongly attracting intercept graph gives the limiting slow field in time $t/(sN)$

$$
 u_i'=\frac{N r_i b_i^3}{\rho_i (B_i^2r_i^2+c/N^2)}
 \left(\frac{\rho_i r_i}{NB_i}(\theta_i-\lambda_i u_i)
                              +\Delta S_i^{\rm int}\right),       \tag{3}
$$
where $c=\pi^2/3$ and $\Delta$ denotes change from $u=0$. This follows directly from differentiating the centered inventory $sN(B_i^2r_i^2+c/N^2)/(2b_i^2)$ on that graph. In $C^1$ on the chosen boxes, (3) has the following asymptotic form at fixed $\delta$:
$$
       u_i'=\theta_i-\lambda_i u_i+
                         \frac{NB_i}{r_i\rho_i}\Delta S_i^{\rm int}
                         +o(1).                                 \tag{4}
$$
Here $N\Delta S_i^{\rm int}$ is bounded for fixed $\delta$ by the next calculations. Thus the only required terms are the three transfers between successive layers and the last transfer back to $X$.

## 4. Realizing the three forward transfers

For a source $j$ in one layer and receiver $i$ in the next layer use an internal contact at $x<0$. Write
$$
        t_k=(x-r_k)/r_k,\qquad
        w=\frac{q_e}{N e^{N B_j x}},\qquad q_e>0 .
$$
The $q_e$ here denote individual contact constants with finite positive limits as $N\to\infty$ for fixed $\delta$. At the pins the logit at $k$ is $NB_kx+t_k\rho_k u_k$. By expansion of the vacancies, the change in the outgoing particle current of $i$ multiplied by $N$ is
$$
         q_e\left[e^{t_j\rho_j u_j}-1-
             e^{N(B_i-B_j)x}(e^{t_i\rho_i u_i}-1)\right]+o(1).   \tag{5}
$$
The error tends to zero in $C^1$ at fixed $\delta$. The change at $j$ is its negative.

In the contacts below $\lvert r_j\rvert/\lvert r_i\rvert=\delta^{-2}$ and $|x|/|r_j|$ is one of $2,1/2,1+\delta^{-1}$. Thus $t_i>0$ grows at least as a constant times $\delta^{-2}$. The reverse term in (5) vanishes at fixed $\delta$ as $N\to\infty$ at unequal temperatures. At equal temperatures its prefactor is
$$
           \exp\{-d(1-\delta^2)(t_i+1)\}.
$$
On each chosen box $|\rho_i u_i|<d/2$ for small $\delta$. Thus the reverse term tends to zero as $\delta\to0$ even after any fixed polynomial factor in $1/\delta$, including first derivatives. Every coefficient used below has at most polynomial growth in $1/\delta$.

Consequently, up to errors vanishing in the indicated successive limits, the contributions to (4) at $i$ and $j$ are
$$
 \frac{B_i t_i q_e}{\rho_i}(e^{t_j\rho_j u_j}-1),\qquad
 -\frac{B_j t_j q_e}{\rho_j}(e^{t_j\rho_j u_j}-1).                \tag{6}
$$

### Linear terms $X\to U$ and $V\to Z$

For a nonzero desired coefficient $K$ in $MW$ or $MA$, respectively, set $x=2r_j$ for $K>0$ and $x=r_j/2$ for $K<0$. Thus $t_j=1$ or $-1/2$. Choose
$$
                  q_e=\frac{K\rho_i}{B_i t_i t_j\rho_j}>0 .
$$
Then $q_e=O(\delta)$ on $X\to U$ and $O(\delta^2)$ on $V\to Z$. The first expression in (6) is $K u_j+o(1)$ by Taylor expansion and the second is $O(q_e)$. This gives all required signed linear terms in $C^1$.

### Nonlinear terms $U\to V$

Connect each corresponding pair with $x=(1+\delta^{-1})r_j$. Here $t_j=\delta^{-1}$, $t_i$ has order $\delta^{-3}$ and $\rho_i=\rho_j=\delta$. Use
$$
                       q_e=\frac{M\rho_i}{B_i t_i}=O(\delta^4).
$$
The receiver in (6) gets $M(e^{u_j}-1)$ and the source term is $O(\delta^2)$ in $C^1$ on the chosen boxes.

## 5. Closing the system and realizing finite devices

For each $Z\to X$ term, connect the corresponding source $j$ and receiver $i$ at $x=0$ with weight $q_e/N$, where $q_e=4\rho_i/(B_i\rho_j)=O(\delta)$. At this point the occupations are $1/2+H(\rho_k u_k)$ with $H=1/2-F$. Thus the contribution at $i$ is
$$
    \frac{B_i q_e}{\rho_i}
                [H(\rho_j u_j)-H(\rho_i u_i)]=u_j+o(1)
$$
since $H'(0)=1/4$ and $\rho_i/\rho_j=\delta$. The contribution at $j$ with opposite sign and prefactor $B_j q_e/\rho_j$ is $O(\delta)$. These bounds also hold for first derivatives.

This proves the desired convergence to (2). First choose $\delta$ sufficiently small, then $N$ sufficiently large, then $h$ sufficiently small and positive. As in Sections 4–5 of [the signed-network proof](universal.md), the normally attracting graph persists for these choices. Explicitly the graph for the last three layers persists by $C^1$ closeness of their full field together with the $X$ equation. The faster intercept directions add ordinary normally contracting directions. Use $C^2$ convergence of the fast graph for the change to slope coordinates, available since at fixed parameters the pinning limit is smooth with zero tangent dynamics in fast time. The graph coordinate remains the affine slope expression of Section 3.

There are $L=2m+2q$ probes. With $d$ now denoting the number of internal contacts, $d=\operatorname{nnz}(W)+\operatorname{nnz}(A)+q+m$, where $\operatorname{nnz}$ counts nonzero entries. At fixed finite parameters separate any coincident point centers by arbitrarily small shifts, keeping the weights fixed. This is a small smooth perturbation of the field on the compact neighborhoods. Keep the two external weights of each individual site together. Use either $d+4L$ disjoint swap intervals or $d+2L$ simple determinant poles by the finite-device argument of the signed-network proof. These realizations approximate the point field with all needed state derivatives and preserve the graph and all strict bounds. Choose errors in the successive approximations sufficiently small to keep the final $C^1$ error below $\epsilon$. The final scaled time is $\xi t/(sN)$ with $\xi$ the common width multiplier. Equation (4) is only an intermediate limit.

At the external sites the hot occupation is strictly below the probe occupation and the cold one strictly above it, in the unreflected construction. These strict inequalities persist near the pinned graph for sufficiently small $h$. The sites lie below $\mu_H$. Thus $J_H<0<J_C$ and the hot heat input is positive in the unequal-temperature case. In the equal-temperature case the same particle signs hold for $\mu_H<\mu_C$. The extra lead weights in the point limit of the rational construction reinforce the corresponding strict signs. They leave the limiting probe equations unchanged. These inequalities therefore persist for the finite devices, although their margins can be arbitrarily small.

Finally, one may start at reflected chemical potentials $-\mu_H,-\mu_C$ and reflect all energies and potentials about zero, replacing the rational matrix by $\overline{S(-\bar z)}$ if needed. This complements the occupations, preserves heat and the slope coordinates and reverses particle currents. It treats either equal-temperature bias orientation and selects either current sign at unequal temperatures. For bounded probe trajectories the averaged lead particle currents sum to zero in the limit, since the probe inventories remain bounded. Thus the mean electrical output equals $(\mu_C-\mu_H)\langle J_H\rangle$ whenever the averages exist. The strict signs hold with a uniform margin at each fixed device on the compact graph. This proves the power assertions.
