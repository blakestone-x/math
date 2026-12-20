# A confined thermal branch in every grounded network with constant scattering

Use the [nonlinear thermal-clock equations](../2026-12-20-anticipation/nonlinear.md), including the same two profiles and constants $a,c,v$. Allow $n$ floating probes, any finite channel counts and a **constant unitary scatterer**, without reciprocity. Each reservoir has one state shared by all its channels. Each probe has a positive flat inventory density $N_i$. Require that each probe be connected to some fixed lead in the undirected graph of nonzero transmissions. Keep the lead temperatures fixed and strictly positive.

**Proposed theorem.**

1. For arbitrary bounded smooth lead voltages on a half-line and any prescribed initial probe potentials and positive temperatures, there exists a choice of the $n$ initial temperature derivatives giving a confined future. Here confinement means bounded potentials and temperatures bounded above and away from zero.
2. For bounded smooth lead voltages on the whole line there exists a confined whole-line response. For a periodic drive one can choose a response of the same period.
3. With constant lead voltages every confined future converges exponentially to the unique equilibrium. This equilibrium is the only confined whole-line solution. The local stable manifold is a smooth graph of initial temperature derivatives over the $2n$ initial potentials and temperatures.

Thus even away from common equilibrium the flat storage model with constant scattering has a confined branch for arbitrary initial temperatures. Selecting such a branch is a boundary condition. We prove neither global uniqueness of the derivative choice for multiple probes nor causal selection by a physical device.

## 1. Equations on the graph

Let $n_i$ be the number of channels at probe $i$. Divide the transmission from reservoir $j$ into $i$ by $n_i$, summing squared amplitudes over both sets of channels before dividing. For probe sources write $P_{ij}$, including self-reflection, and for lead sources write $D_{il}$. Thus $P,D$ are nonnegative and $P\mathbf1+D\mathbf1=\mathbf1$. Put $K=I-P$.

Every probe has a path in the row direction to a lead. Otherwise the probe set with no such path would receive all its channels from itself. By column conservation it could have no outgoing channels to its complement either, contradicting grounding. Consequently $P$ has spectral radius less than one, since in finitely many steps the row sums of a power drop strictly below one. In particular $K^{-1}=\sum_{j\ge0}P^j$ is entrywise nonnegative. Also $R K$ for $R=\operatorname{diag}(n_i)$ has strictly positive Hermitian part, since its real quadratic form on complex vectors extended by zero at the leads is half the weighted sum of squared pairwise differences by unitarity.

With $N=\operatorname{diag}(N_i)$, lead voltages $V$ and probe potentials $\mu$, particle balance is
$$
         N\mu'=R(D V-K\mu).
$$
Its homogeneous evolution is exponentially stable by the preceding quadratic form. It gives bounded potentials forward and a unique bounded response on the whole line, periodic when the data are periodic.

Use componentwise powers and set
$$
 z_i=T_i^{-1/2},\qquad m_i=\log z_i,\qquad u_i=z_i^{-4}=T_i^2,
 \qquad B=\frac v{4a},\qquad
 \Lambda=\frac c{4a}R^{-1}N .
$$
After fixing the particle solution put
$$
 g_i(t)=\sum_l D_{il}\left[T_l^2+\frac{(\mu_i-V_l)^2}{v}\right]
          +\sum_j P_{ij}\frac{(\mu_i-\mu_j)^2}{v}.
$$
In particular $g_i\ge (D\mathbf 1)_i T_{\min}^2$ where $T_{\min}$ is the smallest lead temperature. Define
$$
 e_i=\frac{z_i''}{z_i}+B u_i .
$$
The energy equation after subtracting the probe potential times its particle equation is
$$
             K e+\Lambda u'=B g .                              \tag{1}
$$
Indeed the incident energy after removal of its chemical term is $2a e_i$ and the thermal inventory derivative is $N_i c u_i'/2$.

Write $A=K^{-1}\Lambda$ and $f=K^{-1}g$. Then $A\ge0$ entrywise, with strictly positive diagonal, and $T_{\min}^2\le f_i\le C$. The key two identities are
$$
 \frac{z_i''}{z_i}=B(f_i-u_i)-(A u')_i,\qquad
 H_i'= B(f_i-u_i)-(m_i')^2,\qquad H=m'+A u.                    \tag{2}
$$
This is a regular second-order system in $m$. All bounds below allow the homotopy
$$
     P\mapsto \tau P,\qquad
     g\mapsto (1-\tau)g^0+\tau g,\qquad 0\le\tau\le1              \tag{3}
$$
for any fixed strictly positive constant vector $g^0$. Recompute $K,A,f$ accordingly. The row deficit of the modified matrix times a fixed positive constant still bounds the new $g_i$ from below. All upper and lower bounds above remain uniform with changed constants.

## 2. A priori estimates on finite intervals

On $[0,L]$ with $L\ge1$ prescribe $m(0)$ and require $m'(L)=0$. Alternatively impose periodic boundary conditions with a given positive period on periodic data. In either case we claim uniform bounds on $|m|,|m'|$, independent of $L$ and of (3), with fixed data bounds. In the periodic case extend the solutions periodically and work on the line.

First, $H_i\ge-C$. Below a large negative threshold, $m_i'=H_i-(A u)_i\le H_i<0$, so $H_i'\le-H_i^2/2$. This precludes a return to the required nonnegative terminal value, or a periodic solution. Next
$$
          \left(\sum_i H_i\right)'\le C_1-c_1\sum_i H_i,\qquad c_1>0,
$$
by (2), since the sum on the right is controlled above by a constant times $1+\sum_i(u_i+(m_i')^2)$. Thus on periodic solutions $H$ is bounded on both sides.

For fixed initial $m$ we need a bound independent of its unknown initial velocity. From $u_i'=-4u_i m_i'$ and the lower bound on $H_i$,
$$
        \left(\sum_i u_i\right)'\le C_2\left(1+\sum_i u_i\right)^2.
$$
Thus $u$ is uniformly bounded on a fixed short interval $[0,2\epsilon]$ with $2\epsilon<1$. Here $H_i'\le C_3-H_i^2/2$ by (2), so $H_i(\epsilon)$ is bounded above independently of $H_i(0)$ by scalar comparison. The summed inequality now bounds all $H_i$ above from $\epsilon$ on.

Each $u_i$ is bounded above on the entire interval. Indeed at a maximum outside the initial segment we have $m_i'=0$, including at the terminal endpoint, so $A_{ii}u_i\le H_i$. The same argument applies for periodic solutions. This bounds $|m'|$ away from the initial segment. On that segment $m_i'$ is bounded below, hence each $u_i'$ is bounded above. Since $u_i$ is bounded, its total variation there is bounded. In particular, writing
$$
                     z_i''=q_i z_i,\qquad q_i=B(f_i-u_i)-(A u')_i,
$$
the coefficients $q_i$ have a uniform $L^1$ bound on the initial segment and are uniformly bounded from $\epsilon$ on. The argument works with any smaller fixed $\epsilon$, with corresponding constants for the bounds on $H,m',q$ away from zero.

## 3. Preventing escape to zero temperature

It remains to bound $z_i$ above. Suppose a sequence has largest value $M\to\infty$ over all probes and times, attained on probe $i$ at $t_0$, fixing $i$ on a subsequence. Write $Z=z_i/M$. At this maximum $Z=1$ and $Z'=0$, since the fixed left data cannot realize it. On the initial segment all normalized $z_j/M$ are uniformly Lipschitz. Indeed their derivatives at $\epsilon$ are bounded, and the $L^1$ coefficient estimate controls the change of the derivatives. Elsewhere their derivatives are bounded directly.

The times $t_0$ stay a fixed distance from any initial endpoint. In particular $Z\ge1/2$ throughout a fixed interval immediately before $t_0$. Pass to a subsequence so that at $t_0$ each $z_j$ either stays bounded or tends to infinity. Denote the latter set of probes by $S$, containing $i$. On any fixed distance range about $t_0$ staying a fixed positive distance from the initial endpoint, these alternatives hold uniformly by the bounds on $m'$. Thus $u_j,u_j'$ tend uniformly to zero there for $j\in S$. For $j\notin S$ we have $u_j$ bounded below by a positive constant on the fixed interval immediately before $t_0$, shrinking it if necessary.

Now eliminate the $S$ rows of (1) using $(I-P_{SS})^{-1}$, which is uniformly bounded and nonnegative, using the homotopy notation for $P,g$. On the specified ranges
$$
        e_i=\sum_{j\notin S} \omega_j e_j
                     +B [(I-P_{SS})^{-1}g_S]_i+o(1).
$$
Here the $\omega_j$ are the $i$th row of $(I-P_{SS})^{-1}P_{S,S^c}$, with nonnegative entries summing to at most one. By the lower bound on $g$ the middle term is at least $B c_2(1-\sum_j\omega_j)$ for some $c_2>0$.

Use a Lipschitz cutoff $\eta$ equal to one on the fixed interval before $t_0$ and supported within the specified range, zero near the left endpoint if present. A right endpoint needs no cutoff. For $\varphi=\eta Z$ we have by integration by parts, for every probe $j$,
$$
      \int(\varphi'^2+e_j\varphi^2)
          =\int\left[(\varphi'-m_j'\varphi)^2+B u_j\varphi^2\right].
$$
There is no boundary term because $m_j'(L)=0$ when a right endpoint is present.
Using $j=i$ the expression is $\int(\eta')^2 Z^2+o(1)$. Using the eliminated formula instead, it is at least a fixed positive constant plus $o(1)$, by the strictly positive lower bounds on the interval where $Z\ge1/2$ and $\eta=1$. This constant is independent of the choice of cutoff.

But $\limsup\int(\eta')^2 Z^2$ can be made arbitrarily small. Take a cutoff one up to distance $R$ from $t_0$ and decreasing linearly to zero by distance $2R$, restricted to the available interval. This costs $O(1/R)$. If there is an initial endpoint, multiply by a cutoff rising from zero to one between times $\xi$ and $2\xi$. This adds at most $O(\xi)$ in the limit, up to an absolute factor on the first cost, because $Z(t)\le O(1/M)+Ct$ near zero by the Lipschitz bound. First fix $R$ large and $\xi$ small, then pass along the sequence. This contradiction bounds $z$ above.

We now have both bounds on $m$, and the initial-segment coefficient estimate applied to the unscaled $z_i$ bounds $m'$ there as well. The whole system therefore stays in a fixed compact set, including its velocities, and (2) bounds its accelerations.

## 4. Existence by shooting

For the mixed boundary condition shoot with the $n$ initial velocities, using terminal velocities as residuals. Choose $g_i^0=u_i(0)$ in (3). For periodic data shoot with all $2n$ initial values and velocities, using final minus initial values and velocities, with any fixed positive $g^0$. At $\tau=0$ the equations are independent and have only the constant solutions $u_i=g_i^0$ under either boundary condition. Indeed at a maximum above the constant $z_i=(g_i^0)^{-1/4}$ the acceleration is strictly positive, impossible, and a minimum below it is likewise impossible. This includes a right endpoint with derivative zero.

The initial zero is regular in both shooting problems. Each scalar linearization in $m_i$ there is
$$
           x''=4\Lambda_{ii}g_i^0 x'+4B g_i^0 x,
$$
so the same extremum argument gives trivial kernel. The shooting maps are continuous on the relatively open set of parameters and initial data for which solutions exist through the prescribed endpoint. Their joint zero sets are compact within these domains by the a priori bounds and ordinary differential equation continuation, at each fixed interval length. Thus the nonzero Brouwer degree persists to $\tau=1$. Explicitly, at each parameter choose a bounded open neighborhood of its compact zero fiber with closure in the existence domain. The same neighborhood works at all sufficiently close parameters by compactness of the total zero set. Degree is locally constant by homotopy invariance and independent of the choice of neighborhood by excision. This proves both finite-interval and periodic existence.

For initial data on a half-line, let $L\to\infty$. Compactness on bounded time intervals gives a confined future, by the length-independent estimates and (2). For the whole line use the bounded particle solution and start on half-lines at times $-k$ with the same prescribed initial temperatures. The estimates are uniform in the starting times since only bounds on the voltage data enter. A diagonal limit gives a confined whole-line solution.

## 5. A dissipation estimate for every confined future at fixed voltages

At fixed voltages $\mu$ tends exponentially to the unique constant $\mu_*$, and likewise $g,f$ tend exponentially to $g_*,f_*$. The unique equilibrium has $u_*=f_*>0$. For any confined future $m'$ is bounded. Indeed $H_i$ cannot be too negative by the finite-time blowup comparison of Section 2, and bounded $u$ gives the upper Riccati bound there. This also bounds $m''$. On a confined whole-line solution all these bounds are uniform by applying the same bounds starting one unit of time earlier.

Put $s_i=u_i/f_{*,i}$. On every interval $[t_1,t_2]$ in the future, integration of (2) gives
$$
     \int (s_i-1)+\frac1{B f_{*,i}}\int (m_i')^2\le C.          \tag{4}
$$
All constants here are independent of interval length. In fact the same bounds hold on all finite intervals of a confined whole-line solution, since there $\mu=\mu_*$ identically.

To obtain the opposite control multiply each row of (1) by $z_i^2$ and integrate. The storage term is a boundary term because $z_i^2 u_i'=2(\sqrt{u_i})'$. For all $j$,
$$
 \int z_i^2\frac{z_j''}{z_j}
   =\big[z_i^2 m_j'\big]_{t_1}^{t_2}
              +\int\big[(z_i'-m_j' z_i)^2-(z_i')^2\big].
$$
Thus the derivative contribution in row $i$ of $K e$ after removing boundary terms is nonpositive. Use $g-g_*$ integrable and $K f_*=g_*$ to conclude
$$
      \int \frac{(s_i-1)-\sum_j \widetilde P_{ij}(s_j-1)}
                         {\sqrt{s_i}}\ \ge -C,
      \qquad
      \widetilde P_{ij}=P_{ij} f_{*,j}/f_{*,i}.
$$
The new matrix is substochastic and similar to $P$. By
$(s_i-s_j)/\sqrt{s_i}\le2(\sqrt{s_i}-\sqrt{s_j})$,
also using $s_j=1$ for the missing row weight, the nonnegative inverse of $I-\widetilde P$ yields
$$
                           \int (\sqrt{s_i}-1)\ge -C .
$$
Together with (4) this gives
$$
                  \int\big[(\sqrt{s_i}-1)^2+(m_i')^2\big]\le C .
$$
Uniform continuity implies convergence to equilibrium as time tends to infinity. For a confined whole-line solution the same argument gives convergence at both ends. Apply the estimates again on expanding symmetric intervals. Every boundary term then tends to zero and the forcing errors vanish identically, so the integrals of squares must vanish. This proves whole-line uniqueness for constant voltages.

## 6. Exponential convergence and the local graph

The particle block is autonomous and stable. For the linearized thermal block with zero particle variation put $U=\operatorname{diag}(f_*)$, $W=N U$, and let $x$ vary $m$. Then
$$
                  x''=4 A U x'+4B U x,\qquad
             W A U=\frac c{4a}\, U N (R K)^{-1} N U .
$$
The last matrix has strictly positive Hermitian part since $R K$ does. Thus
$$
     \frac{d}{dt}\left[(x')^*W x'-4B x^*W U x\right]
                    =8\Re\big((x')^*W A U x'\big).
$$
No nonzero purely imaginary mode is possible, and zero is excluded by invertibility of $U$. The same argument works upon scaling $A$ by any strictly positive scalar. At scale zero the modes are $\pm2\sqrt{B f_{*,i}}$. Continuity therefore gives $n$ stable and $n$ unstable thermal directions, with multiplicity. A decaying thermal solution with $x(0)=0$ vanishes by the displayed identity.

The full equilibrium is hyperbolic, with stable dimension $2n$. The stable subspace projects injectively onto the initial particle and temperature coordinates by the last observation and autonomy of the particle block. This projection is therefore an isomorphism. The stable manifold theorem gives exponential convergence for trajectories converging to equilibrium and the claimed smooth local graph by the inverse function theorem. These results concern the continuum equations with instantaneous local currents and no frequency cutoff.
