# A quadratic power law in the number of floating probes

**Proposed sharp theorem.** Fix $m\ge3$ Fermi probes and two external leads, with one mode at each terminal. Let $P^{[m]}(\delta)$ be maximal power in the sense of a supremum over all states, biases and reciprocal measurable unitary scatterers, with efficiency at least $(1-\delta)$ times Carnot. Each probe has zero total particle and energy currents separately. Then

$$
\lim_{\delta\downarrow0}\frac{P^{[m]}(\delta)}{\delta^2}
=\left\lfloor\frac{(m+2)^2}{4}\right\rfloor K_*.
$$

The universal upper bound below also applies to fewer probes and arbitrary mode counts. A balanced split of the terminals into two groups attains its leading coefficient for $m\ge3$ in the single-mode model. Each hot-like terminal exchanges particles separately with each cold-like terminal, at different energies. Additional narrow bands inside each group supply the conserved probe currents. They cost asymptotically negligible entropy.

## Conventions

Set $k_B=h_{\rm Planck}=1$, $\mu_H=0$, $\mu_C=V>0$, $\beta_i=1/T_i>0$, $\Delta=T_H-T_C>0$, $g=\beta_C-\beta_H$, $h=\beta_H/g$, $v=V/\Delta$ and $E_0=T_Hv$. Write $x_i=\beta_i(E-\mu_i)$, $F(x)=1/(1+\exp x)$, $w=-F'$, $f_i=F(x_i)$ and

$$
M=\max_{x\in\mathbb R}|x|^3 w(x),\qquad
K_*=\tfrac98(T_H/T_C)\Delta^2 M.
$$

With $n_i$ modes at terminal $i$, use $0\le t_{ij}=t_{ji}\le a_{ij}=\min(n_i,n_j)$ and $j_i(E)=\sum_j t_{ij}(f_i-f_j)$. Unitarity and reciprocity imply these pairwise bounds. Define $J=\int j_H\,dE$, $Q=\int E j_H\,dE>0$ and $P=VJ$. Energy is integrated on the full line. Assume $P\ge (1-\delta)(\Delta/T_H)Q$, with no heat leakage or added power.

## A uniform cut bound

Let $C_{\rm cut}$ be the maximum over partitions of the terminals into two groups with $H$ and $C$ separated of the sum of $a_{ij}$ across the partition. For all $0<\delta<T_C/T_H$,

$$
P\le C_{\rm cut} K_*\delta^2\big(1-(T_H/T_C)\delta\big)^{-3}.
$$

To prove this define $W=\beta_H Q$, $s_i=(\beta_i-\beta_H)/g$ and $\chi_i=\min(1,\max(0,s_i))$. Sort each unordered pair so $s_j\ge s_i$ and write $d=x_j-x_i$, $k=\chi_j-\chi_i$. The entropy production is

$$
S=\sum_{ij}\int t_{ij}d(f_i-f_j)\,dE
=-\sum_i\int x_i j_i\,dE=g(Q-E_0 J).
$$

Here and below the edge sums count each pair once. The identity uses both probe balances and both total conservation laws. Thus $0\le S\le\delta W/h$ and $P\le\Delta W$. The weight $1-\chi_i$ selects the hot term in $\sum_i\int(1-\chi_i)x_i j_i\,dE$ because all probe terms vanish. It follows that

$$
W-\lambda S=\sum_{ij}\int t_{ij}\big[k x_i-(\lambda+1-\chi_j)d\big](f_i-f_j)\,dE .
$$

Take $\lambda>h+1$. A term with $k=0$ is nonpositive, including every parallel pair. Otherwise $b=s_j-s_i\ge k>0$, so $d$ has derivative $gb$. At the unique crossing let $X$ be the common value of $x_i,x_j$. Write

$$
x_i=X+\rho d,\qquad \rho=(h+s_i)/b>0,\qquad k\rho\le h+1
$$

because $s_i<1$. Put $L=\lambda-h-1>0$. Positivity of the integrand requires $d$ to have the same sign as $X$ and $0<|d|<k|X|/L$. Indeed $f_i-f_j$ has the sign of $d$, and the bracket is $k X-(\lambda+1-\chi_j-k\rho)d$. On this half-line every point between $x_i$ and $x_j$ has magnitude at least $|X|$. The even function $w$ decreases in absolute argument, so $|f_i-f_j|\le w(X)|d|$. Consequently the contribution of the entire edge is at most

$$
\frac{a_{ij}w(X)}{gb}\int_0^{k|X|/L}(k|X|-Lr)r\,dr
=\frac{a_{ij}w(X)|X|^3 k^3}{6gbL^2}
\le \frac{M}{6g L^2} a_{ij} k^2 .
$$

The sum $\sum_{ij}a_{ij}k^2$ is at most $C_{\rm cut}$. For example, $k^2\le k$ and $k$ is the probability that a uniform threshold on $[0,1]$ separates $\chi_i$ and $\chi_j$. The random threshold always separates the two leads up to a null event. It follows that

$$
W(1-\lambda\delta/h)\le C_{\rm cut}M/(6gL^2).
$$

Set $L=\tfrac23(h/\delta-h-1)>0$ and $\lambda=L+h+1$. Substitution and $\Delta/(g h^2)=(T_H/T_C)\Delta^2$ prove the claim. No bounds on the probe parameters or the bias entered the estimate.

For unit modes the largest cut has $\lfloor(m+2)^2/4\rfloor$ edges. With just two probes of $N$ modes each and two single-mode leads the cut bound is $(N+3)K_*$ at leading order.

## Two groups and their separated crossings

First suppose $m\ge4$. Split the $m$ probes into $p,q\ge2$ with $p+q=m$. Label the hot group $H_0=H,H_1,\ldots,H_p$ and the cold group $C_0=C,C_1,\ldots,C_q$. Define

$$
A_n=\sum_{i=1}^{n-1}i^2,\qquad
a^{(n)}_0=0,\qquad a^{(n)}_i=i^2\ (1\le i<n),\qquad a^{(n)}_n=-A_n .
$$

Write $a_i=a^{(p)}_i$, $b_j=a^{(q)}_j$, $\gamma=(p+q)^6$, and $z=g(E-E_0)$. For small fixed $e>0$ take

$$
x_{H_i}=v+(h+ei)z+e^2a_i,\qquad
x_{C_j}=v+(h+1-ej)z+e^2\gamma b_j.
$$

These affine functions determine positive inverse temperatures and finite chemical potentials. Use every cross-group edge $H_i\to C_j$, assigning a signed leading particle current $q_{ij}^{\times}$ and a crossing $z_{ij}^{\times}$,

$$
q_{ij}^{\times}=1-e(i+j),\qquad
z_{ij}^{\times}=e^2(a_i-\gamma b_j)/[1-e(i+j)] .
$$

All cross-group currents are positive. The leading $z$-moments on these edges are $q_{ij}^{\times}z_{ij}^{\times}$. We next realize both particle and moment balances inside the groups.

## An elementary group calculation

For a group of $n\ge2$ probes, abbreviate $a_i=a_i^{(n)}$. Supply an outward load of particle current $1-\epsilon i$ and moment $\epsilon^2 a_i$ at each vertex $i=0,\ldots,n$. The following internal edges supply the loads at the probes. The table gives signed currents $Q_{ij}$ and crossings $Z_{ij}$ with respect to a local energy coordinate. For $1\le i<n$ set $B_i=i(n-i)/(ni+A_n)$.

| Edge | $Q_{ij}$ | $Z_{ij}$ |
|---|---:|---:|
| $0\to i$ | $1-\epsilon i-B_i$ | $-\epsilon i$ |
| $0\to n$ | $1-\epsilon n+\sum_{i=1}^{n-1} B_i$ | $\epsilon A_n/n$ |
| $i\to n$ | $-B_i$ | $\epsilon(A_n+i^2)/(n-i)$ |

Every current is nonzero for $0<\epsilon<1/n$, since $B_i<(n-i)/n$. Particle balance holds by inspection. At a leaf $i$ the moment balance follows from $B_i(Z_{in}-Z_{0i})=\epsilon i$. At the hub $n$ it follows from

$$
\sum_{i=1}^{n-1}B_i(Z_{in}-Z_{0n})=\epsilon A_n/n.
$$

These are direct substitutions. The calculation is homogeneous in the currents and in the energy coordinate. Multiplying all currents by $R$ and all crossings by $L'$ multiplies moments by $RL'$. Reversing every direction reverses the sign of every load.

## Application to the physical groups

For the hot group use the table with $n=p$, $\alpha=1-e q/2$, $\epsilon=e/\alpha$, $R=(q+1)\alpha$, $L'=\alpha$. The cross-group load at $H_i$ is exactly

$$
\sum_j q_{ij}^{\times}=(q+1)(\alpha-ei),\qquad
\sum_j q_{ij}^{\times}z_{ij}^{\times}=(q+1)e^2 a_i,
$$

as $\sum_j b_j=0$. These are the scaled table loads. Moreover $L' Z_{ij}$ is exactly the physical crossing of the two hot-group lines in the table.

For the cold group reverse every table edge, using $n=q$, $\alpha'=1-e p/2$, $\epsilon=e/\alpha'$, $R=(p+1)\alpha'$, $L'=-\gamma\alpha'$. The required incoming loads are $(p+1)(\alpha'-ej)$ with moments $-(p+1)e^2\gamma b_j$. They agree with the sums down each cross-group column because $\sum_i a_i=0$. The reversed edges have increasing inverse temperature, and their physical crossings are precisely $L'Z_{ij}$. This completes all leading probe balances.

All crossings are distinct for sufficiently small $e$. The cross-group crossings have distinct $e^2$ coefficients since $a_i,b_j$ are separately distinct integers and $\gamma>2A_p$. Within each group the nonzero order-$e$ coefficients in the table are distinct. In absolute value the hot coefficients are below $2m^3$, whereas the cold ones are at least $\gamma/2$ since $A_q/q\ge1/2$. Hence neither group collides with the other or with a cross-group band for sufficiently small $e$.

## Three probes

Use $H_0=H,H_1$ and $C_0=C,C_1,C_2$ with

$$
x_{H_i}=v+(h+ei)z+i e^4,\qquad
x_{C_j}=v+(h+1-ej)z+e^2 b_j,\qquad (b_0,b_1,b_2)=(0,1,-1).
$$

For the six cross-group edges put $d_{ij}=1-e(i+j)$, $z_{ij}^{\times}=(i e^4-e^2b_j)/d_{ij}$. Their leading currents are $q_{ij}^{\times}=d_{ij}$ except that we add $U$ to $q_{11}^{\times}$ and $W'$ to $q_{01}^{\times}$, where

$$
U=\frac{-3e^3(1-e)}{z_{11}^{\times}+e^3},\qquad
R=3-6e+U,\qquad
W'=\frac{e^3 R}{z_{01}^{\times}} .
$$

Both corrections are $O(e)$, so all six currents tend to one. The internal edge $H_0\to H_1$ has crossing $-e^3$ and current $R$. Indeed row 1 now has total current $R$ and moment $3e^4+Uz_{11}^{\times}=-e^3R$, balancing $H_1$. Row 0 has moment $e^3R$, making the total cross-group moment zero.

Write $R_j=\sum_i q_{ij}^{\times}$ and $M_j=\sum_i q_{ij}^{\times}z_{ij}^{\times}$. Use these internal cold-group edges.

| Edge | Crossing | Signed current |
|---|---:|---:|
| $C_2\to C_1$ | $-2e$ | $Y=(M_1-eR_1)/(3e)$ |
| $C_1\to C_0$ | $e$ | $R_1+Y$ |
| $C_2\to C_0$ | $-e/2$ | $R_2-Y$ |

Since $R_j\to2$ and $M_j=O(e^2)$, these currents have nonzero finite limits. Particle balance is immediate and the moment balance at $C_1$ is $M_1-2eY=e(R_1+Y)$. For $C_2$, note that

$$
\sum_j(e j M_j-e^2 b_j R_j)
=\sum_{ij}q_{ij}^{\times}[(1-e i)z_{ij}^{\times}-i e^4]=0.
$$

The first equality is the crossing equation, and the second follows from the row moments just computed. Thus $M_2+2eY=-(e/2)(R_2-Y)$, as required.

To check separation, $z_{00}^{\times}=0$ and $z_{10}^{\times}\sim e^4$. For $j=1,2$ the two crossings in column $j$ are asymptotic to $-b_j e^2$ with difference $z_{1j}^{\times}-z_{0j}^{\times}\sim-b_j e^3$. Neither collides with the others. The four internal crossings are distinct from each other and from all six cross-group crossings for sufficiently small $e$.

## Exact balances and achieved power

Let $a\to b$ now denote any oriented edge just constructed. Set $d_{ab}=s_b-s_a>0$, let $X_{ab}$ denote the common Fermi argument at $z_{ab}$, and write $q_{ab}$ for its signed leading particle current. Swap $a,b$ on the interval between $z_{ab}$ and $z_{ab}+\operatorname{sign}(q_{ab})t c_{ab}$, using the identity everywhere else. Initially put

$$
c_{ab}^0=\sqrt{2|q_{ab}|/(d_{ab}w(X_{ab}))}.
$$

For fixed states and sufficiently small $t>0$, every interval is disjoint, so this is a symmetric unitary scattering law. After division by $t^2$, the signed particle and $z$-moment integrals in $dz$ extend smoothly to $t=0$ with values $\tfrac12\operatorname{sign}(q_{ab})d_{ab} w(X_{ab})c_{ab}^2(1,z_{ab})$. Indeed rescale each interval to $[0,1]$ and expand the Fermi difference, which has a simple zero at the crossing and derivative $d_{ab}w(X_{ab})$.

For each probe vary the widths on its edge to each external lead. These $2m$ edges are distinct. At the initial factors the $2m$ divided equations vanish. Their Jacobian has one diagonal block per probe, with columns nonzero multiples of $(1,z_{ab})$ at its two different crossings with the leads. Thus the implicit function theorem supplies positive width factors $c_{ab}=c_{ab}^0+O(t)$ enforcing both balances exactly. For fixed $e$ and sufficiently small $t$, the resulting intervals remain disjoint.

Set $J_0=\sum_{i,j} q_{ij}^{\times}$, the hot coefficient by probe conservation. Let $B=\sum_{ab}\sqrt{d_{ab}/w(X_{ab})}|q_{ab}|^{3/2}$. The hot current and total entropy obey

$$
J=\frac{t^2}{g}J_0+O(t^3),\qquad
S=\frac{t^3}{3g}\sum_{ab} d_{ab}^2 w(X_{ab})(c_{ab}^0)^3+O(t^4)
=\frac{2\sqrt2\,t^3}{3g} B+O(t^4).
$$

The entropy expansion follows by multiplying the particle density by $d_{ab}(z-z_{ab})$ on each band before integrating. Hence $J,Q>0$ and the realized gap $\delta=S/(gE_0 J+S)$ extends smoothly to zero with positive derivative. Every sufficiently small prescribed gap is attained, and

$$
\frac{P}{\delta^2}\longrightarrow
\frac98\frac{V}{g}(gE_0)^2\frac{J_0^3}{B^2}.
$$

Finally take $e\downarrow0$ in this lower bound on the liminf, keeping the number of terminals fixed. Each $X_{ab}\to v$. The internal edges have $d_{ab}=O(e)$ and bounded currents, so their total contribution to $B$ vanishes. Each cross-group edge has $d_{ab}\to1$, $q_{ab}\to1$. Thus $J_0\to(p+1)(q+1)$ and $B\sqrt{w(v)}\to(p+1)(q+1)$, including $(p,q)=(1,2)$ for three probes. Maximizing over $v>0$ and choosing $|p-q|\le1$ yields the claimed sharp limit.

This order of limits requires no uniform implicit function radius. It supplies no practical energy resolution or finite-coherence circuit. The gain concerns power vanishing as $\delta^2$ at fixed probe count. In particular it does not justify letting the probe count diverge at fixed efficiency.
