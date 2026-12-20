# Two floating probes oscillate on a thermal gradient alone

## 1. Thermal oscillation and power generation

**Proposed theorem.** Fix any two lead temperatures $T_H>T_C>0$, any two finite chemical potentials $\mu_H,\mu_C$, and any $s$ strictly between the lead temperatures. Use two floating probes with unit constant densities of states and the instantaneous inventory dynamics of [the two-probe model](../2026-12-19-bistability/roots.md). A time-independent reciprocal scatterer with one channel per terminal admits a hyperbolic attracting periodic orbit and an unstable hyperbolic equilibrium. Both probe temperatures can be kept arbitrarily close to $s$. On the orbit the outgoing hot particle current is positive and nonconstant, and the heat drawn from the hot lead stays strictly positive.

In particular **equal chemical potentials suffice**. For $\mu_C>\mu_H$ the same theorem gives positive output $(\mu_C-\mu_H)I_H$ throughout the cycle, using the cold electrode as voltage reference. The period-averaged electrical power has this sign independently of reference because both probe particle inventories return to their initial values.

Eight disjoint intervals of deterministic swaps suffice, with **no direct transmission between leads**. Alternatively one can use a symmetric rational inner four-port with **four simple determinant poles** and arbitrarily small leakage out of every incident port, uniformly over all energies. The first four-pole realization here has small parasitic direct transmission. A [modified construction](dark.md) eliminates it identically at the same order with one channel per port. It needs no separate lead-to-lead contact. Allowing more channels gives a rational realization with eight simple determinant poles and exactly zero direct transmission.

The proof uses Fermi tails far above a reference energy. The probe potentials need not remain in the lead range. The result gives no positive uniform lower bound on power or frequency. It assumes instantaneous thermalization and the ideal inventory law, with no time modulation or feedback in the scatterer.

## 2. Four point-contact centers

Let $F(t)=1/(1+e^t)$ and $c=\pi^2/3$. In the auxiliary point model a reciprocal weight $w$ at energy $E$ gives outgoing particle current $w(f_i-f_j)$ at port $i$, with $f_i=F((E-\mu_i)/T_i)$, and outgoing energy current $E$ times this. Sum over all contacts. Replace the point sums by ordinary unitary scattering in Section 6.

Choose a finite $L>1$ large enough to select
$$
 \mu_C+T_C L<E_*<\mu_H+T_H L.
$$
Write $E=E_*+s(x-1)$, $f=F(1)$ and choose $1<\ell<T_H/s$. Put
$$
 K_* = \frac{f}{f-F(L)},\qquad D=(1-f)K_*/\ell.
$$
Choose $K>1$ slightly **below** $K_*$ as specified in Section 4. For small $\epsilon>0$ set
$$
 R=\epsilon^{-2},\quad M=(\ell-1)R,\quad X=M+R,\quad
 d=X+D,\quad a=1+\epsilon^2 .
$$
The trial probe occupations are $f_A^0(x)=F(x)$, $f_B^0(x)=F(x-M)$. Define
$$
 \tau=\frac{a-1}{X-1},\qquad \Delta(x)=f_B^0(x)-f_A^0(x)>0.
$$
Place two internal $AB$ weights $(1-\tau)/\Delta(1)$ at $1$ and $\tau/\Delta(X)$ at $X$. At the trial state they give incoming particle and $x$ moments $(1,a)$ to $A$.

At each external row in the table put total weight $W$ from the indicated probe to the leads, with effective lead occupation $m$. The column $J$ is the prescribed incoming particle current at the trial state.

| Probe | $x$ | $J$ | $m$ |
|:---:|---:|---:|---:|
| $A$ | $a$ | $-1$ | $F(a)(1-1/K)$ |
| $B$ | $X$ | $(d-a)/D$ | $F(R-10\log R)$ |
| $B$ | $d$ | $-(X-a)/D$ | $F(R+D)/2$ |

Use
$$
 W=\frac{J}{m-f_i^0(x)},\qquad
 \rho=\frac{m-f_C(x)}{f_H(x)-f_C(x)}
$$
and weights $W\rho,W(1-\rho)$ to the hot and cold leads respectively. All are strictly positive. Indeed at $a$ the lead occupations strictly bracket $F(L)$ in the limit, and $m$ tends to $F(L)$ as $K\to K_*$ and $\epsilon\to0$. At the far centers $X,d$, the two lead logits are $(s\ell/T_H)R+O(\log R)$ and $(s\ell/T_C)R+O(\log R)$, bracketing the prescribed effective logits $R+O(\log R)$. This uses $T_C<s\ell<T_H$ even if the lead temperature difference is small. The two $B$ rows supply exactly $(1,a)$ to $B$. Thus both balances hold exactly at the trial state. The lead weights are fixed with the device.

## 3. Reducing the four inventory equations

Use local coordinate $x-r$ on each probe with pin $r=1$ for $A$ and $r=d$ for $B$. Write the logit as $z+b(x-r)$, so $T=s/b$. With the filled sea at the pin as reference the particle and centered energy inventories divided by $s$ and $s^2$ respectively are
$$
  N=-z/b,\qquad W_0=(z^2+c)/(2b^2).
$$
Their time derivatives are the negatives of the outgoing moments with multipliers $1,x-r$, in a common time unit absorbing $1/s$. The symbol $W_0$ is an inventory, distinct from the external weight $W$.

Put $A_0=1+c$. Use variables $P,Q,u,v$ by
$$
 \begin{array}{ll}
 z_A=1+\epsilon^2 P,&W_{0A}=A_0/[2(1+u)^2],\\
 z_B=R+D+\epsilon^4 Q,&W_{0B}=((R+D)^2+c)/[2(1+\epsilon v)^2].
 \end{array}
$$
These are nonsingular local coordinates for each $\epsilon>0$. The trial state is the origin. In fixed small neighborhoods,
$$
 b_A=1+u+O(\epsilon^2),\qquad b_B=1+\epsilon v+O(\epsilon^6).
$$
The bounds below, including little-oh estimates, hold in every fixed finite number of state derivatives on a sufficiently small compact neighborhood. Define
$$
 k=(1-f)K,\qquad S=f+k.
$$

### Current expansion

Here are the **changes** of outgoing particle currents from their trial values. Internal rows are counted at $A$, external rows at the attached probe.

| Contact | Change |
|:---|:---|
| $AB$ at $1$ | $-\epsilon^2 fP+O(\epsilon^4)$ |
| $AB$ at $X$ | $-(\epsilon^4/\ell)[\epsilon Dv+\epsilon^2 D^2v^2/2+o(\epsilon^2)]$ |
| $A$ at $a$ | $-\epsilon^2 k(P+u)+O(\epsilon^4)$ |
| $B$ at $X$ | $o(\epsilon^4)$ |
| $B$ at $d$ | $-2\ell\epsilon^2 Q/D+o(\epsilon^2)$ |

At $1$ the $B$ logit is $-(\ell-1)R+O(\epsilon R+1)$, so the changes of $f_B$ there are exponentially small. At $X$ the $A$ logit exceeds $(1+\eta)R$ for some fixed $\eta>0$ by restricting $|u|$ to a sufficiently small fixed interval. Thus changes of $f_A(X)$ are exponentially small even after dividing by $\Delta(X)\sim e^{-R}$. These exponential estimates survive any fixed number of derivatives, which only cost polynomial factors. The $B$ logit at $X$ is $R-\epsilon Dv+O(\epsilon^4)$. Hence the change of its occupation divided by $F(R)$ is
$$
 \epsilon Dv+\epsilon^2D^2v^2/2+O(\epsilon^3).
$$
Use $\tau=(\epsilon^4/\ell)(1+O(\epsilon^2))$ and $W_X F(R)=O(R^{-9})$ for the external $B$ weight at $X$. At $d$ use $W_d F(R+D)=2(X-a)/D$. At $a$ the logit change is $\epsilon^2(P+u)+O(\epsilon^4)$ and $W_a=K/F(a)$. These give the table.

### The two attracting graphs

From the centered moments the equations for the slow coordinates are
$$
 \begin{aligned}
 \dot u&=-\frac{\epsilon^3(1+u)^3}{A_0}
 \left[Dv+\epsilon\left(k(P+u)+D^2v^2/2\right)+o(\epsilon)\right],\\
 \dot v&=-\epsilon^3\ell f P(1+3\epsilon v)+o(\epsilon^4).
 \end{aligned}                                                     \tag{1}
$$
For instance the $X$ term in $\dot W_{0A}$ is weighted by $X-1$, and the term from $1$ in $\dot W_{0B}$ by $1-d$. The latter gives $\ell fP+O(\epsilon^2)$ in $\dot W_{0B}$.

The particle equations give
$$
 \dot N_A=\epsilon^2(SP+ku)+O(\epsilon^4),\qquad
 \dot N_B=\epsilon^2(-fP+2\ell Q/D)+o(\epsilon^2).
$$
Differentiating the inventory formulas at fixed $u,v$ or fixed $P,Q$ gives
$$
 \begin{array}{ll}
 N_{A,P}=-\epsilon^2 c/[A_0(1+u)]+O(\epsilon^4),&
 N_{A,u}=(1+u)^{-2}+O(\epsilon^2),\\
 N_{B,Q}=-c\epsilon^8(1+O(\epsilon)),&
 N_{B,v}=\epsilon^{-1}(1+O(\epsilon)).
 \end{array}
$$
Thus the full remaining equations have the form
$$
 \begin{aligned}
 \dot P&=-\frac{A_0(1+u)}c(SP+ku)+O(\epsilon),\\
 \epsilon^6\dot Q&=-\frac{(\ell-1)fP+2\ell Q/D}{c}+o(1).
 \end{aligned}                                                     \tag{2}
$$
Here $N_{B,v}\dot v/\epsilon^2\to-\ell fP$, leaving the term proportional to $P$ in the $Q$ equation.

In fast time $t/\epsilon^6$, the limiting graph $Q=-D(\ell-1)fP/(2\ell)$ is normally attracting. The normally hyperbolic invariant manifold theorem gives a locally invariant attracting graph $Q=Q_\epsilon(P,u,v)$ converging to that graph in $C^3$. Substitute it and return to time $t$. The limiting graph $P=-ku/S$ is again normally attracting by (2), giving a locally invariant attracting graph $P=P_\epsilon(u,v)$ converging to $-ku/S$ in $C^2$. At either step we only need persistence on small nested compact neighborhoods. For instance, extend the base coordinates to a torus by cutoffs outside a larger neighborhood. In the normal coordinate measuring height from the limiting graph blend the limiting normal field there into minus the height, with the base field zero in the limit. Extend the small perturbations by cutoff. The resulting compact graph has trivial limiting tangential dynamics and a strictly negative normal derivative bounded away from zero. The usual compact persistence theorem applies in the indicated finite differentiability classes. The extensions leave the smaller neighborhoods unchanged. The equilibrium at zero lies on both graphs by local attraction.

On the second graph $\dot P=O(\epsilon^3)$ in $C^1$ by (1). The equation $\dot N_A=N_{A,P}\dot P+N_{A,u}\dot u$ therefore sharpens the estimate to
$$
      P=-\frac{k}{S}u
        -\epsilon\frac{D}{S A_0}(1+u)v+o(\epsilon)
       \quad \text{in }C^1.                                     \tag{3}
$$
The correction is needed to determine stability.

## 4. An attracting return

Define positive constants
$$
 A=\frac{D}{A_0},\qquad b=\frac{fk}{S},\qquad
 B=\ell b,\qquad C=\frac{\ell fD}{SA_0},\qquad J_0=\frac{b}{A_0}.
$$
Substituting (3) in (1) and using slow time $\epsilon^3 t$ gives
$$
 \begin{aligned}
 u'&=-(1+u)^3\left[Av+\epsilon(J_0u+ADv^2/2)\right]+o(\epsilon),\\
 v'&=Bu+\epsilon(3Buv+C(1+u)v)+o(\epsilon)
 \end{aligned}                                                     \tag{4}
$$
in $C^1$. The trace at zero is $\epsilon(C-J_0)+o(\epsilon)$ and the determinant tends to $AB>0$. Since $C/J_0=\ell D/k=K_*/K$, the trial equilibrium is unstable with two expanding directions for $K<K_*$ and small $\epsilon$. Its other two directions contract by the graph construction.

The limiting system has first integral
$$
 \mathcal H(u,v)=\frac B2\left(\frac{u}{1+u}\right)^2+\frac A2 v^2,
$$
with vector field $(1+u)^3(-\mathcal H_v,\mathcal H_u)$. On a compact annulus of small positive levels, use a local return section $v=0,u>0$ parametrized by level $h$. The return displacement in $h$ is $\epsilon I(h)+o(\epsilon)$ in $C^1$, where, writing $(F_1,G_1)$ for the order-$\epsilon$ coefficients of (4),
$$
 I(h)=\oint_{\mathcal H=h}
       \frac{F_1\,dv-G_1\,du}{(1+u)^3}.
$$
Indeed integrate $\mathcal H'$ over the return. After division by $\epsilon$ its integrand converges in $C^1$ to $\nabla\mathcal H\cdot(F_1,G_1)$, and the trajectories and return times converge in $C^1$ by smooth dependence and transversality. The orbit orientation is counterclockwise.

Green's formula followed by $z=u/(1+u)$ yields
$$
 \begin{aligned}
 I(h)&=\iint_{\mathcal H<h}
      \left[-J_0+\frac{3Bu+C(1+u)}{(1+u)^3}\right]du\,dv\\
 &=\iint_{Bz^2+Av^2<2h}
      \left[C+3Bz-\frac{J_0}{(1-z)^2}\right]dz\,dv .
 \end{aligned}
$$
Dividing by the ellipse area $2\pi h/\sqrt{AB}$ gives
$$
     C-J_0-\frac{3J_0 h}{2B}+O(h^2).
$$
This quotient extends analytically through $h=0$ by the convergent series on the scaled unit disk with odd powers integrating to zero. At $K=K_*$ its value at zero vanishes and its derivative there is strictly negative. Thus for $K<K_*$ sufficiently close there is a small positive simple root $h_*$ with $I'(h_*)<0$. The associated ellipse can be placed strictly inside the neighborhoods used for (1) and (2).

Fix this $K$. On a small closed annulus about $h_*$ the actual return has a nearby fixed point for all sufficiently small $\epsilon>0$. Its multiplier is $1+\epsilon I'(h_*)+o(\epsilon)$, strictly inside the unit circle. Normal contraction to the two graphs gives the two remaining transverse stable directions. This proves existence of a hyperbolic attracting orbit of the four-dimensional point model. On it $T_A=s/b_A$ is arbitrarily close to $s$ by the initial choice of $K$ and then $\epsilon$, and $T_B=s/b_B$ tends to $s$.

## 5. Hot current and heat

The outgoing hot particle current in each external row is $W\rho(f_H-f_i)$. At the far rows $X,d$, $f_C/m$ and $f_i/f_H$ are exponentially small in $R$, uniformly near the orbit. Thus the corresponding hot currents are $Wm$ up to exponentially small additive errors, since $Wm=O(R)$. At $X$ this is $(d-a)(1+o(1))/D$, and at $d$ it is $(X-a)/D$. The row at $a$ contributes $O(1)$. Consequently the total outgoing hot particle current is asymptotic to $2\ell R/D$ and the heat to $2s\ell^2 R^2/D$, both positive in the auxiliary normalization. The cold particle current is strictly negative throughout the orbit since $f_C<f_i$ at its external contacts for small $\epsilon$.

The hot-current change from the trial state at row $a$ is, by the table and (3),
$$
 \rho_a\epsilon^2 k(P+u)+O(\epsilon^4)
          =\rho_a\epsilon^2 b u+o(\epsilon^2),
$$
where $\rho_a$ tends to a strictly positive number. The changes at the far rows are exponentially small. The limiting orbit at $h_*>0$ has nonconstant $u$, proving strict nonconstancy of the hot current. These signs and variations occur in the point model using only contacts incident on a probe. They require no direct path between the two leads.

## 6. Actual scatterers

Fix the point orbit and equilibrium through the choice of $\epsilon$. Every weight is finite. For each of the eight pairs take a deterministic swap interval of physical width $\sigma$ times its weight, with all intervals disjoint up to endpoints and approaching their designated centers as $\sigma\downarrow0$. Use adjacent intervals at shared centers. Outside the intervals use reflection. The reciprocal device has no lead-to-lead transmission at any energy. Dividing currents by $\sigma$ gives convergence in $C^1$ to the point currents on compact state neighborhoods by smoothness. After the same time rescaling the vector fields converge in $C^1$ since the inverse inventory derivatives are smooth here. Hyperbolic equilibria and hyperbolic periodic orbits persist under this convergence by continuation of zeros and of return-map fixed points on a local transverse section. Hence all the indicated strict properties persist.

For a rational four-port use [the weak reciprocal realization](../2026-12-20-multistability/poles.md). The contacts at each distinct center form a star, including at $X$ where the hub is $B$ and the leaves are $A,H,C$. For a star with leaf weights $w_j$ and total $W_\Sigma$ use one row $Y$ with
$$
 Y_{\rm hub}=\frac{(1+\delta)W_\Sigma}{2\delta},\qquad
 Y_j=\frac{(1+\delta)w_j}{2},\qquad 0<\delta<1,
$$
and zero elsewhere. With rows indexed by the four physical centers $E_k$, set
$$
 V_{ki}=\sqrt{\sigma Y_{ki}/(2\pi)},\qquad
 S(z)=I-2iV^\top(zI-\operatorname{diag}(E_k)+iVV^\top)^{-1}V.
$$
This symmetric rational inner matrix has four simple determinant poles for sufficiently small positive $\sigma$ at fixed $\delta$. As $\sigma\downarrow0$ the isolated-row estimates in the cited realization give convergence of the currents divided by $\sigma$ in $C^1$ to point currents with weights $2Y_iY_j/\sum_lY_l$. They apply also to the four-entry row. On disjoint fixed neighborhoods of the centers the other rows perturb the isolated real-axis scattering amplitudes by $O(\sigma)$, giving integrated errors $O(\sigma^2\log(1/\sigma))$ for the off-diagonal probabilities. Away from those neighborhoods the probabilities are $O(\sigma^2/(1+E^2))$ and all required weighted occupation differences have exponential tails.

Thus the desired hub-to-leaf weights are exact in the limit. Extra leaf pairs have weights $\delta w_iw_j/W_\Sigma$. These include extra probe contacts as well as parasitic direct transmission. They give a perturbation tending to zero in $C^1$ as $\delta\downarrow0$. The isolated-row total probability out of any port to the other ports is bounded by $4\delta/(1+\delta)^2$ because its largest coupling fraction is $1/(1+\delta)$. Choose $\delta$ sufficiently small for persistence and for strict slack in any positive leakage bound, and then $\sigma$ sufficiently small. Uniform convergence to the isolated amplitudes on the corresponding neighborhoods and to reflection away from them gives the claim.

For the rational variant with *exactly* zero direct transmission take the direct sum of eight isolated two-port rows, one per pair, on separate channels of their designated reservoirs. Channels of each probe share the same single occupation and the same total inventory law as before. Use sufficiently small positive row parameters $\delta$, chosen separately to make the imaginary widths at coincident centers distinct. Each block contributes one simple determinant pole. The same convergence and persistence argument applies with no extra leaf pairs.

These successive limits only establish existence. Very large weights can be required before the last scaling, and the physical period can diverge. No assertion about fast internal equilibration in a specific physical implementation follows from this inventory calculation.

This is an AI-assisted mathematical result for independent review.
