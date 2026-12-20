# Universal local dynamics with passive reciprocal Fermi probes

## 1. Statement

Use the instantaneous unit-density [inventory law](../2026-12-20-existence/index.md). There are two fixed Fermi leads and finitely many floating Fermi probes. Each terminal has one channel. Both particle and energy inventories evolve at every probe and the scattering law is independent of time and of all reservoir states. Use $H(z)=\frac12-(1+e^z)^{-1}$ componentwise.

**Proposed local realization theorem.** Let $Q$ be any compact box with nonempty interior in $\mathbb R^m$. Let $G$ be a $C^1$ vector field on a neighborhood of $Q$. Fix any accuracy $\epsilon>0$, lead temperatures $T_H>T_C>0$, a temperature $s$ strictly between them and an open temperature neighborhood of $s$.

With suitable constant chemical potentials $\mu_H<\mu_C$ and finitely many floating probes, there is a passive reciprocal device whose inventory dynamics have a **normally attracting, locally invariant graph** over $Q$. In the specified graph coordinates and after a single positive constant change of time, its vector field $G_{\rm dev}$ satisfies
$$
              \|G_{\rm dev}-G\|_{C^1(Q)}<\epsilon.                \tag{1}
$$
The coordinates are explicit affine combinations of inverse temperatures. The graph extends slightly beyond $Q$. Local invariance and normal attraction refer to motion in this neighborhood, with no claim about trajectories after they leave. Throughout the graph all probe temperatures are in the chosen neighborhood strictly between the lead temperatures, and all chemical potentials are strictly between the lead values.

The scatterer may be deterministic swaps on finitely many disjoint energy intervals, or a symmetric rational inner matrix. In the latter case one can require any prescribed positive upper bound on the total probability of leaving the input port, uniformly over all ports and energies. All these devices consume electrical power. The result supplies no bound on physical speed, bias, readout precision or the size of the attraction neighborhood.

In particular, isolated hyperbolic attracting equilibria and attracting hyperbolic periodic orbits inside $Q$ can be realized with their stability types, by ordinary persistence under $C^1$ perturbations. An analogous consequence holds for compact locally maximal hyperbolic flow sets without equilibria by hyperbolic continuation, allowing orbit-dependent time reparametrization in the topological comparison. Approximation of an arbitrary field in (1) does not imply persistence of its nonhyperbolic behavior.

The proof uses two stages. A pair of copies implements each variable in a signed recurrent network. A faster layer of additional pairs then implements general nonlinear functions.

## 2. A signed recurrent network

First take $L$ logical variables with dynamics
$$
       u_i'=-\lambda_i u_i+\theta_i+\sum_{j\ne i} A_{ij}H(u_j),
       \qquad  \lambda_i>0.                                    \tag{2}
$$
The coefficients are arbitrary real numbers, with zero diagonal in $A$. Replace each variable by a pair $u_{i,+},u_{i,-}$, placing the pairs in order. For each nonzero $A_{ij}$ select
$$
                 \sigma(i,j)=\operatorname{sgn}(A_{ij})
                                   \operatorname{sgn}(j-i).
$$
Use the doubled field
$$
 u_{i,\nu}'=-\lambda_i u_{i,\nu}+\theta_i+
                  \sum_{j\ne i} A_{ij} H(u_{j,\sigma(i,j)}),
                  \qquad \nu\in\{+,-\}.                        \tag{3}
$$
Terms with zero coefficients are omitted. Both copies receive the same nonlinear input. Their difference obeys exactly $\Delta_i'=-\lambda_i\Delta_i$, and the equal-copy subspace realizes (2). The dynamics below approximate (3) on any fixed compact coordinate box. For (2) alone synchronization in the limit need not dominate tangent contraction or expansion. Section 4 will enforce that domination to obtain (1).

### From reciprocal contacts to (3)

Use $2L$ probes, one per copy. Label them by $k$, with pins $r_k=0,1,\ldots,2L-1$ in the chosen order. Write $\sigma_k=\pm1$ for the copy sign, and use the logical constants $\lambda_k,\theta_k$ on both copies. Let
$$
 n\to\infty,\quad N=n^2,\quad e=1/n,\quad E=sN x,\qquad
 \mu_H=-sN,\quad\mu_C=2LsN .
$$
As in [the oscillator proof](ring.md), probe $k$ has logit $N[a_k+b_k(x-r_k)]$ and we set
$$
         a_k^*=-\sigma_k e,\qquad b_k=1+u_k/(Ne).                 \tag{4}
$$
Here $u_k$ denotes the copy coordinate in (3).

For each term $A_{ij}\ne0$ and each receiving copy $k=(i,\nu)$ place a reciprocal point contact with the selected source copy $l=(j,\sigma(i,j))$. Choose its position and mass as
$$
 x_{lk}=r_l+\sigma_l e+\omega_{lk}/N^2,\qquad
 w_{lk}=\frac{|A_{ij}|}{Ne\,|x_{lk}-r_k|},
$$
with distinct fixed bounded numbers $\omega_{lk}$. All contact positions are distinct for large $n$. A contact of mass $w$ contributes $w(f_k-f_l)$ to the particle residual of $k$ and its negative to $l$. For the centered first moment of each probe multiply by $x-r_k$ or $x-r_l$ respectively.

At $a=a^*$ the source logit at this contact is $\sigma_l u_l+O(1/N)$ and the receiver logit has magnitude at least $N/2$. The corresponding occupation estimates hold with first derivatives on each fixed compact $u$ box. Subtracting the centered moment at $u=0$ and multiplying by $Ne$, the contribution at $k$ is
$$
        |A_{ij}|\,\operatorname{sgn}(r_l-r_k)\sigma_l H(u_l)
                                  +o(1)=A_{ij}H(u_l)+o(1).
$$
At $l$ the contribution is $O(e)$ because $x_{lk}-r_l=O(e)$. This is how a reciprocal contact implements an approximately one-way influence of either sign on the scaled slope equations. No source terminal has been constrained to retain its occupation during a transfer.

Let $S_k^{\rm int}$ be the sum of internal centered moments. Choose
$$
        d_k=1-\frac{S_k^{\rm int}(a^*,\mathbf1)}{\lambda_k}
                              +\frac{\theta_k}{Ne\lambda_k}.
$$
At each of $r_k\pm h$ split a total mass $\lambda_k/(2h^2 N g(Na_k^*))$ between the two leads to give effective occupation $F(N[a_k^*\pm d_k h])$, where $F=1/2-H$, $g=F(1-F)$. These are positive weights for large $n$ and then small $h$, by strict bracketing as in the oscillator proof.

In the pinned limit $h\to0$ at fixed $n$, the centered residual on the critical graph is
$$
          L_k=\lambda_k(d_k-b_k)+S_k^{\rm int}(a^*,b).
$$
In time $t/[sN(e^2+\pi^2/(3N^2))]$ the critical-graph equation is $u_k'=Ne b_k^3 L_k$. Thus these fields converge to (3) in $C^1$ as $n\to\infty$. For each fixed $n$ the transverse derivatives of the fast pinning equations are the negative diagonal derivatives in Section 4 of the oscillator proof multiplied by $\lambda_k$. The same normally attracting graph argument gives convergence of the reduced equations in $C^1$ to the pinned limit as $h\to0$. One can use $u$ itself as graph coordinate also for small positive $h$, since at the limit the centered inventories are invertible functions of the slopes and the graphs converge in $C^1$. Work over a slightly larger compact box at every step.

When changing graph coordinates here, take the fast graph convergence in $C^2$ to control the $C^1$ transformed field. Indeed in fast time the compactified critical graph has zero tangent dynamics and strictly contracting normal derivative, so Fenichel's theorem applies at any fixed finite differentiability order. All fields at this stage are smooth. Consequently for the network approximation one first chooses $n$ large, then $h$ sufficiently small.

## 3. A dense family of fields

Take a slightly larger box $Q_1$ inside the domain of the target $G$. Let $\Lambda>0$ be a large number to be fixed below. On $Q_1$ approximate $G$ in $C^1$ by
$$
      G_0(X)=-\Lambda X+\theta+
                  A H\big(b+W H(X)\big),\qquad X\in\mathbb R^m,   \tag{5}
$$
with a finite number $q$ of hidden coordinates. Matrices here have the indicated rectangular sizes and need no sign constraint. The argument applies for **every** $\Lambda$.

Indeed $Z=H(X)$ is a smooth coordinate change on these boxes. Approximate $G(X)+\Lambda X$ as a function of $Z$ by a vector polynomial in $C^1$, for example by tensor Bernstein polynomials on the transformed box. Uniform convergence of first derivatives follows from the derivative formula as averages of first divided differences and uniform continuity of the derivatives. Each homogeneous polynomial of degree $k$ is a sum of scalar multiples of powers $(w\cdot Z)^k$ by polarization. Since $H$ is analytic and is not a polynomial, there is a real $\beta$ with $H^{(k)}(\beta)\ne0$. The $k$-th forward difference at zero of $t\mapsto H(\beta+t w\cdot Z)$, divided by the step to the power $k$ and by $H^{(k)}(\beta)$, converges to $(w\cdot Z)^k$ in $C^1$ on the box by Taylor expansion. Constants use $\theta$. This proves the approximation by (5). No uniform bound on the coefficients is needed.

Realize the two-layer differential system
$$
      X'=-\Lambda X+\theta+A H(Y),\qquad
      Y'=M\big(-Y+b+W H(X)\big) .                               \tag{6}
$$
It has the form (2) with $L=m+q$. As $M\to\infty$ its limiting slow field on $Y=b+W H(X)$ is (5).

## 4. Normal attraction survives the approximation

In (3) use mean and half-difference coordinates $(X,Y,D_X,D_Y)$ for the two sets of copy pairs in (6). Thus
$$
               D_X'=-\Lambda D_X,\qquad D_Y'=-M D_Y .
$$
When both differences vanish the mean equations are (6). Off that subspace the two mean equations use appropriately signed shifts by the half-differences inside the activation functions, as specified in (3).

We detail the order of choices to ensure domination of tangent rates. Compactify the $X$ box in a torus with a single coordinate chart containing $Q_1$. Take a smooth cutoff $\chi$ equal to one near $Q$, supported in the interior of $Q_1$. Extend the **mean** $X$ field by multiplying by $\chi$ and setting it to zero elsewhere. In the mean $Y$ field extend its forcing smoothly and periodically in $X$, unchanged near $\operatorname{supp}\chi$. Keep both difference equations unchanged. This extension is only a tool for local persistence.

Let $K>1$ be a bound on $\|D(\chi G_0)\|_\infty+1$ whenever $\|G_0-G\|_{C^1(Q_1)}<1$, using induced norms. This depends on $G,Q_1,\chi$ but not on $\Lambda$. Choose $\Lambda>10K$, then choose (5) with error smaller than $\min(1,\epsilon/3)$. With both differences zero, the critical graph for (6) is compact, with normal derivative $-I$ in fast time $Mt$. Fenichel's theorem gives, for large $M$, a graph $Y=Y_M(X)$ converging in $C^2$ to the extended forcing. Its mean $X$ field converges in $C^1$ to $\chi G_0$. Require the error below $\min(1,\epsilon/3)$ and the derivative norm below $K$.

This synchronized graph is normally attracting also for the entire doubled system. In the normal coordinates
$$
                   D_X,\quad D_Y,\quad Y-Y_M(X)
$$
the normal linearization is block lower triangular. The last diagonal block is $-M I+O(1)$ uniformly on the graph, since the only extra term is the derivative of $-D Y_M(X)X'$ with respect to $Y$. The other blocks on the diagonal are $-\Lambda I$ and $-M I$. Off-diagonal blocks have finite bounds at each fixed $M$. Choose $M$ large enough that the last diagonal block contracts at rate at least $2\Lambda$. The triangular system then contracts forward at rate at least $\Lambda/2$, with a prefactor allowed to depend on $M$, by variation of constants. Both forward and backward tangent derivatives are at most $\exp(K|t|)$ by the mean-field derivative bound. These estimates give normal hyperbolicity with slack for $C^1$ persistence. Equivalently, the normal variational estimates are on the quotient by the tangent bundle. An invariant stable complement is obtained by integrating the tangent forcing from the decaying normal solutions backward from infinite time, which converges since $\Lambda/2>K$.

Freeze this finite architecture. Choose the compact $u$ box of Section 2 to contain a neighborhood of the synchronized graph over a neighborhood of $Q$ where the extended equations are unchanged. A sufficiently small $C^1$ perturbation on this box extends to a small perturbation near the compact graph by multiplying the **difference** of fields by another cutoff, equal to one on a smaller neighborhood of that part of the graph. Standard persistence of compact normally hyperbolic invariant manifolds gives a nearby invariant graph over $X$. The graph and its reduced $X$ field are $C^1$ close to the unperturbed ones. On the smaller neighborhood it solves the actual equations. Apply this to the approximation of (3) in Section 2. In particular the coordinates in (1) are
$$
             X_i=Ne\left(\frac{s}{2T_{i,+}}+
                        \frac{s}{2T_{i,-}}-1\right)
                    \qquad(1\le i\le m).                       \tag{7}
$$
No state-dependent time change occurs. The fast pinning directions add strictly contracting normal directions, with rates of order $h^{-2}$ at fixed $n$. To see domination, first use coordinates relative to the fast graph. Its quotient variational equation in fast time has uniformly negative diagonal limit on the compact box. The full normal linearization is triangular between these fast deviations and the normals within the reduced graph problem. Variation of constants gives contraction dominating the tangent rates for small $h$. Here one can take $n$ large before taking $h$ small since the limiting reduced dynamics already have strict domination.

## 5. Finite devices

Let $d_A$ count the nonzero couplings of (2) for (6), including both directions when present. There are $2L$ probes and $2d_A$ internal contacts. Each probe has two external sites. Thus **$2d_A+8L$ swap intervals** suffice by using widths equal to the point masses times a common multiplier $\xi>0$, keeping the two swaps at a shared site adjacent. Alternatively **$2d_A+4L$ simple determinant poles** suffice by the [weak-contact construction](../2026-12-20-multistability/poles.md) with one row per internal contact or external site. The off-diagonal probability constraint can be met by the dominant-port choice at each row. Its extra direct lead exchange at the external sites does not enter the probe equations in the point limit.

For either choice the full currents and all fixed finite orders of their state derivatives, divided by $\xi$, converge uniformly on compact neighborhoods to the point model as $\xi\downarrow0$. For intervals this follows by translation and averaging. For simple poles the isolated-row estimate in the linked proof applies unchanged, since the derivatives affect only Fermi factors with locally uniform exponential tails. For fixed $n,h$ the inverse capacities are smooth on these neighborhoods. These perturbations therefore preserve the fast graph by the same cutoff and persistence procedure, with $C^2$ closeness if needed for a change of coordinates. They preserve the normally attracting graph within it and bring the aggregate additional $C^1$ error below $\epsilon/3$ by making the successive choices sufficiently accurate. This proves (1). The final time coordinate for (1) is
$$
                    \frac{\xi\, t}{sN(e^2+\pi^2/(3N^2))},
$$
where $t$ is the unit-density inventory time and $\xi$ is the interval or rational width multiplier.

The strict temperature and chemical potential inclusions follow from (4) on the chosen compact boxes for large $n$, then from closeness to the pinned graph. At each external site the hot occupation is strictly below the corresponding probe occupation, and the cold one strictly above it. Thus in the convention of positive outgoing particle currents we have $J_H<0<J_C$ on the point model graph, uniformly at fixed parameters. Any direct exchange added by the rational construction reinforces these signs in the limit. They persist for the finite devices by uniform convergence. Consequently $-\mu_H J_H-\mu_C J_C<0$ since $\mu_H<0<\mu_C$. The same sign holds on averaging any bounded complete motion on the graph. In a long-time mean the bounded probe inventories carry no net particle or energy flux. This construction uses chemical work supplied by the leads and does not claim electrical gain from the emulated dynamics.
