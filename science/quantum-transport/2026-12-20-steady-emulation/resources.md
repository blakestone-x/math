# Oscillating probes cannot improve the asymptotic cost of approaching maximum power

**Proposed extension of the [stationary resource law](../2026-12-19-resource-rates/resources.md).** Moving the contact lines in time might let a few probes mimic a larger device. One can rule out a change of asymptotic order even when an arbitrary compact invariant law, including a steady state, can be selected. The internal transfer obstruction requires a different argument in this setting. A probe's instantaneous current can charge its own inventory.

## 1. Statement and dependencies

Use the reciprocal full-line model of [the stability paper](stable.md), one mode per lead, $T_H=2,T_C=1,\mu_H=0,\mu_C=v>0$ and $k_B=h=1$. Each probe has flat constant positive density. For either mean heat convention $Q=Q_*$ or $0<Q\le Q_*$, use the corresponding steady unrestricted supremum $P_\infty$, where $Q_*$ is the heat at maximum direct power. Let $P^{\rm inv}_{N,M,S}$ be the supremum of $v\langle I_H\rangle$ over designs, voltages and compactly supported invariant probabilities on positive-temperature states. Allow at most $N$ probes, $M$ total probe modes and at most $S$ distinct probe temperatures *at almost every snapshot*. The actual temperature values may drift. In particular $S=N$ imposes no temperature constraint. Equilibria are eligible irrespective of stability.

For $2\le S\le N\le M$, uniformly as $N\to\infty$,
$$
 \boxed{P_\infty-P^{\rm inv}_{N,M,S}\asymp
 \max\{(NS)^{-2},\,\min\{N^{-2},(NM)^{-1/2}\}\}.}
$$

Thus with one mode per probe the loss is of order $N^{-2}$. With freely varying temperatures and unbounded modes it is of order $N^{-4}$. Reaching that latter order needs $M$ at least of order $N^7$. These are asymptotic rates. They give no concrete device size for a given tolerance, and allow a possible constant-factor benefit from motion.

This is conditional on the stationary paper. Its Sections 1–2 supply the contact envelope, regularity, compactness of optimizing prices and biases, and nondegeneracy used below, including the numerical bias exclusion cited there. Its Sections 4–9 supply the entire upper bound on loss by equilibrium examples. The lower bound allows arbitrary reciprocal transmission probabilities. All limits below are along near-optimal sequences. Compactness is required for each invariant law separately. Constants in the lower bound do not depend on the range of probe states or their densities.

## 2. Two instantaneous obstructions

Put $x=E-v$, $u=(1,x)^{\mathsf T}$, $F(z)=1/(1+e^z)$, $a_H=(v+x)/2,a_C=x$, $z_i=A_i+B_i x=(v+x-\mu_i)/T_i$. Currents into probe $i$ from lead $l$ have density $j_{li}=t_{li}(F(a_l)-F(z_i))$. Denote direct transmission by $t_0$ and internal transmission by $T_{ij}^{\rm tr}$. The internal entropy rate is
$$
 D=\sum_{i<j}\int T_{ij}^{\rm tr}|z_i-z_j|\,|F(z_i)-F(z_j)|\,dx .
$$
All inventory derivatives and entropy derivatives average to zero by invariance. Indeed a probe of density $\rho_i$ has inventory and entropy, in shifted energy coordinates,
$$
 \rho_iY_i=\rho_i(\mu_i,(\mu_i^2+cT_i^2)/2-v\mu_i)^{\mathsf T},
 \qquad \mathcal S_i=\rho_i cT_i,\qquad c=\pi^2/3 .
$$
The entropy gradient with respect to the two inventory components is $(A_i,B_i)$. Hence $\langle\sum\int u j_{li}\rangle=0$ and $-\langle\sum\int z_i j_{li}\rangle=\langle D\rangle$.

For minimizing prices $\lambda,m,r,s$ at fixed $v$ take $p=v-\lambda(v+x)$, $b=r+sx$, $w_H=p-b,w_C=-b$. Set
$$
 J_l(x,z)=(w_l-mz)(F(a_l)-F(z)),\quad
 D_l=\max_z J_l(x,z)=J_l(x,Z_l(x)),
$$
$$
 J_0=p(F(a_H)-F(a_C)),\quad G=\max(J_0,D_H+D_C),
 \qquad J_{\rm ext}=t_0 J_0+\sum_{li}t_{li}J_l(x,z_i).
$$
Averaging the envelope gives, with $P=v\langle I_H\rangle$,
$$
 \Delta=P_\infty-P\ \ge\
 \lambda(Q_*-Q)+m\langle D\rangle+
 \left\langle\int(G-J_{\rm ext})\,dx\right\rangle . \tag{1}
$$
The three terms are nonnegative. For the equality convention the first vanishes. The fixed-bias upper bound is the same as in the stationary problem, so we may use the stationary subsequence argument to take prices and bias converging to optimizers with $m>0$ at the limit. The analytic $Z_l$ converge smoothly on compacts, have positive derivative, and on compacts the loss $D_l-J_l$ bounds $c_0\min(1,|Z_l-z|^2)$ from below. This loss enters (1) with weight $t_{li}$. Ties of the limiting direct and contact rewards have measure zero.

Choose a compact subinterval of the limiting strict contact region $\Omega=\{D_H+D_C>J_0\}$ where one limiting profile has nonzero curvature and nonzero current. Such an interval exists by the stationary paper. Direct swaps and unused capacity on that lead cost a uniform positive amount per unit there. At each snapshot remove points where $Z_l'$ is within $a/S$ of a current probe slope. Their total length is at most $Ca$. Outside, each line has logit error at most $\eta$ on length at most $4\eta S/a$, by monotonicity on either side of the deleted slope neighborhood for that line. Taking small fixed $a$ and then $\eta=a'/(NS)$ with sufficiently small $a'$ leaves uniformly positive uncovered length. Equation (1) gives $\Delta\gtrsim(NS)^{-2}$ after averaging. Moving the deleted sets cannot help.

## 3. A conservation identity that survives motion

In the stationary argument one can multiply the balance at each probe by any function of its state. That step can fail for a moving probe. Instead choose any smooth function $\Psi$ compactly supported in the interior of the limiting inventory domain. At bias $v$ this domain is $Y_2>Y_1^2/2-vY_1$, so for nearby biases the same support works. Write $d_i=\nabla\Psi(Y_i)$. Invariance gives
$$
 0=\left\langle\frac{d}{dt}\sum_i\rho_i\Psi(Y_i)\right\rangle .
$$
Expanding this identity and pairing internal currents gives, for large $L$,
$$
 \left|\left\langle\sum_{li}\int d_i\cdot u\, j_{li}\,dx\right\rangle\right|
 \le L\langle D\rangle+C_\Psi NM/L^2 . \tag{2}
$$

Here are the details of the remainder estimate. After charging $LD$, only pairs with
$0<L|z_i-z_j|<|(d_i-d_j)\cdot u|$ matter. At least one endpoint is in the fixed compact support. On a unit interval $[k,k+1]$, put $K=2+|k|$. Then $|z_i-z_j|\le CK/L$ and
$|F(z_i)-F(z_j)|\le C e^{-c_1K}K/L$ for sufficiently large $L$, by exponential tails at the compact endpoint. The test as a function of $(A,B)$ is uniformly Lipschitz with compact support away from $B=0$. Thus
$$
 |(d_i-d_j)\cdot u|\le CK(|z_i-z_j|+K|B_i-B_j|).
$$
For $L>2CK$ a contributing pair must have different slopes and the contributing length is at most $C'K^2/L$ by affinity. For $L\le 2CK$ that length bound follows from unit length after enlarging $C'$. Multiplying by $CK$ for the test and summing over cells gives $O_\Psi(L^{-2})$ per unit of pair capacity. The sum of pair capacities is bounded by $\sum_{i<j}\min(M_i,M_j)\le NM/2$ where $M_i$ is the probe mode count. This proves (2).

## 4. Why gradients are enough

Suppose $\Delta=o(\min\{N^{-2},(NM)^{-1/2}\})$. Take $L=(NM/\Delta)^{1/3}$. The right side of (2) tends to zero since $m$ stays above a positive constant and $\sqrt{NM}\Delta\to0$. We will find a test for which the left side has a nonzero limit.

Use the limiting bias and profiles in the next display. Define $\gamma_l(x)=Y(Z_l-xZ_l',Z_l')$, where $Y(A,B)$ is obtained from $\mu=v-A/B$, $T=1/B$. The signed expression within the absolute value in (2) tends to
$$
 \sum_l\int_\Omega [F(a_l)-F(Z_l)]\,
 \nabla\Psi(\gamma_l(x))\cdot(1,x)^{\mathsf T}\,dx . \tag{3}
$$

Indeed choose $\sqrt\Delta\ll\eta\ll1/N$ with both ratios tending to zero. On a compact energy interval the mean contact weight with logit error above $\eta$ is $O(\Delta/\eta^2)$. For a nonaffine limit profile omit small neighborhoods of the finitely many curvature zeros. On each remaining interval where curvature has fixed strict sign the set with error at most $\eta$ and slope mismatch at least any fixed $d>0$ has length at most $4\eta/d$ per probe at each snapshot. Summing and averaging costs $o(1)$. Thus slopes and intercepts in contact weight converge in measure to the tangents. The strict reward gaps in (1) force the total contact fraction to converge in local mean to one on strict contact regions of nonzero current and zero on strict direct regions. An affine limiting profile has zero contact current by the stationary characterization. Exhaust the regular intervals using boundedness on compacts. Tails on both sides are uniformly integrable since a nonzero test bounds the corresponding temperature and potential in a compact set and the extra factor is only linear in $x$. This proves (3).

A nonzero measure of vector currents could annihilate every gradient if it circulated tangentially. The inventory geometry rules this out. With $g=-F'$, differentiation of the two Fermi moments gives the negative definite matrix
$$
 D Y(A,B)=-\int_{\mathbb R}
   (1,\xi)^{\mathsf T}(1,\xi)\,g(A+B\xi)\,d\xi .
$$
In particular, on any regular arc,
$$
 (-x,1)\gamma_l'(x)=Z_l''(x)(-x,1)D Y\,(-x,1)^{\mathsf T}\ne0.
$$
Hence the transport vector $(1,x)^{\mathsf T}$ has nonzero component **normal** to the inventory arc.

For completeness, distinct regular arcs overlap only on a set of zero parameter measure. Partition each nonaffine curve at curvature zeros. In $(A,B)$ each resulting arc is a graph with $dA/dB=-x$. An interval of coincident graphs would force the same $x$, hence the same profile there. This is impossible for disjoint parameter pieces and for the two different lead profiles by analyticity and Section 1 of the stationary paper. Intersections of any two graphs are therefore at most countable. The map $Y$ is a diffeomorphism onto its inventory domain, so this property survives the change of coordinates.

Choose a short closed regular subarc interior to $\Omega$ on which the selected contact current has strict sign. Use arc length $s$ and signed normal distance $n$ in a tube around a slightly extended embedded subarc. Choose a smooth nonnegative nonzero bump $\psi(s)$ supported inside the shorter arc and a smooth compactly supported cutoff $\zeta$ equal to one near zero. The function
$$
 \Psi_\epsilon=n\,\psi(s)\zeta(n/\epsilon)
$$
extends smoothly by zero for sufficiently small $\epsilon$. Its gradients are uniformly bounded, supported in shrinking tubes inside one compact set, and equal to $\psi$ times the unit normal along the arc. Its contribution there to (3) has fixed strict sign and fixed nonzero magnitude. All other contributions vanish as $\epsilon\downarrow0$ by the zero-measure intersection property and dominated convergence, using the tail estimate above. For some *fixed* small $\epsilon$ the limit (3) is therefore nonzero. This contradicts (2) and proves the second lower bound. A sequence violating uniformity would have yielded exactly the subsequence just ruled out.

## 5. What remains

A first test for a sharper theorem would constrain an attracting cycle and a stable equilibrium to the **same** number of modes and probes, then allow each its own filters. Neither the order estimate nor [stable emulation](stable.md) decides that comparison. In particular, a theorem about an enlarged stationary design cannot invalidate a measured or calculated gain from motion at a fixed gate.
