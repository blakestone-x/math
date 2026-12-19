# A single floating probe at every efficiency

**Proposed theorem.** At fixed bias and efficiency target, a single balanced Fermi probe leaves the optimum power unchanged when the two external leads have equal mode counts. This holds even for directional unitary scattering. If the external mode counts differ, one probe mode and reciprocal swaps suffice for a strict improvement at every target. Each spare mode in the larger external lead, up to the capacity of the probe, contributes one extra direct-mode coefficient in the near-Carnot limit.

## Model and statement

Use $k_B=h_{\rm Planck}=1$, $T_H>T_C>0$, $\beta_i=1/T_i$, $c=\beta_C-\beta_H$, $\Delta=T_H-T_C$, $\mu_H=0$, $\mu_C=V=\Delta v>0$, and $U=T_Hv$. Put
$$
 x_i=\beta_i(E-\mu_i),\qquad f_i=F(x_i),\qquad
 F(x)=(1+e^x)^{-1},\qquad g=-F'.
$$
All energies are allowed. Each external reservoir has a fixed positive integer number of modes, $m_H$ or $m_C$. The single probe $A$ may have any fixed positive integer number $n$ of modes, any positive temperature and any real chemical potential. Require its integrated particle and energy currents to vanish separately.

At each energy allow any measurable unitary scatterer. Index individual modes by $i$, repeating reservoir variables. Let $T_{ij}$ denote transmission probability from incoming mode $j$ into outgoing mode $i$, including reflection. The matrix is doubly stochastic, and the particle current density out of mode $i$ is $f_i-\sum_j T_{ij}f_j$. Write $j_H,j_A,j_C$ for sums over each reservoir. This upper-bound model includes arbitrary doubly stochastic probabilities. All lower constructions will use symmetric permutation matrices.

Let $I=\int j_H$, $Q=\int E j_H$, $P=VI$, $D=Q-U I$. Fix $0<\delta<1$ and require $Q>0$ and $P\ge(1-\delta)(\Delta/T_H)Q$, equivalently $Q>0$ and $D\le M I$, with $M=U\delta/(1-\delta)>0$. Write $y=E-U$ and
$$
 j(y)=F(v+\beta_H y)-F(v+\beta_C y).
$$
Let $m=\min(m_H,m_C)$. The optimal direct current at this bias is
$$
 I_{\rm dir}=m\int_0^L j(y)\,dy.
$$
Use the finite $L>0$ whose mean $\int_0^L yj(y)\,dy/\int_0^L j(y)\,dy$ equals $M$, or $L=\infty$ if $M$ is at least the full positive-half-line mean. The mean increases continuously from zero to that limit, since $j(y)>0$ for $y>0$. The direct device swaps $m$ pairs on the chosen interval and reflects the remaining modes. Direct optimality follows from the support inequality below applied without a probe, with $m$ the transmission cap.

The power supremum over single-probe devices equals $VI_{\rm dir}$ if $m_H=m_C$, and it strictly exceeds $VI_{\rm dir}$ otherwise. Both statements also hold after optimizing over bias. Put $k=\min(n,|m_H-m_C|)$. For every bias the power is bounded above by $(1+k/m)VI_{\rm dir}$. Writing $P_{m_H,m_C,n}$ for the supremum over devices and biases, the sharp limit is
$$
 \lim_{\delta\downarrow0}\frac{P_{m_H,m_C,n}(\delta)}{\delta^2}
 =(m+k)K_*,\qquad
 K_*=\max_{v>0}\tfrac98(T_H/T_C)\Delta^2 v^3g(v).
$$

## Equal external mode counts

We prove for **every** $L>0$ that
$$
 I-D/L\le m\int_0^L(1-y/L)j(y)\,dy.\tag{1}
$$
Set $t=y/L$ and $d=(x_A-x_H)/(cL)=a+s t$. After subtracting $x_H$ and dividing by $cL$, the logits at $H,A,C$ are $0,d,t$. Give their modes the affine prices
$$
 p_H=0,\qquad p_A=w(t),\qquad p_C=1-t .
$$
By both probe balances and conservation, the integral of $p\cdot(Tf-f)$ equals $I-D/L$. At each energy, this scalar product is maximized by assigning the largest occupations to the largest prices. Indeed a doubly stochastic matrix is a convex combination of permutations, and exchanging any inverted pair cannot lower the payoff. The desired maximizing assignment is the identity outside $[0,1]$, and the simultaneous swap of the $m$ external pairs inside it, leaving all probe modes alone. Because the external multiplicities agree, it suffices to find prices that put the resulting occupations and prices in the same weak order.

For clarity, if
$$
 w d\le0,\qquad (1-t-w)(t-d)\le0,\tag{2}
$$
the two contacts are already ordered before any external swap. Outside $[0,1]$ so is the direct pair. Inside $0<t<1$ the only inversion can be the direct pair. In fact (2) forces $d\le0$ with $w\ge1-t$, or $d\ge t$ with $w\le0$. Swapping the two external populations then orders all modes. When $0\le d\le t$ and $0\le w\le1-t$, the swapped populations are also ordered.

Here are prices covering all possibilities.

* If $0\le d(1)\le1$ and $a\ge0$, take $w=0$. On $0<t<1$ the hot occupation dominates both others because $d\ge0$. It goes to the cold modes, which alone have positive price. For $t<0$, $d\ge t$ and the cold occupation is largest. For $t>1$, $d\le t$ and the cold occupation is smallest. The identity works on both exterior intervals.
* If $0\le d(1)\le1$ and $a\le0$, take $w=1-t$. On $0<t<1$ the cold occupation is smallest because $d\le t$, and goes to the hot modes. For $t<0$ the hot occupation is smallest since $d\le0$. For $t>1$ it is largest since $d\ge0$. Again the exterior identity works.
* If $d(1)>1$ and $a>0$, or $d(1)<0$ and $a<0$, set $k_1=(d(1)-1)/a$, $k_2=d(1)/a$. Both are positive. Take $w=-k_1d$, so $1-t-w=-k_2(t-d)$, giving (2) everywhere.
* If $d(1)<0$ and $a>0$, write $d=\alpha(r-t)$ with $\alpha>0$ and $0<r<1$. Define $\tau=\alpha r/(1+\alpha)$, so $0<\tau<r$. Choose the unique affine $w$ with $w(\tau)=0$, $w(r)=1-r$. On $[\tau,r]$ we have $0\le d\le t$ and $0\le w\le1-t$. For $t<\tau$ we have $d>t$, $w<0$, and $d>0$. For $t>r$ we have $d<0$, $w>1-t$, and $w>0$. Thus (2) holds off the middle interval.
* If $d(1)>1$ and $a<0$, apply the preceding construction to $t-d$ and replace the resulting price by its complement relative to $1-t$. Explicitly $d=t+\alpha(t-r)$ with the same constraints on $\alpha,r$, and the affine price has $w(\tau)=1-\tau$, $w(r)=0$. The two inequalities in (2) exchange roles, while the two middle-interval conditions are unchanged.

Finally if $a=0$ and $s\notin[0,1]$, the probe occupation is extremal on both sides of $E=U$, changing from smallest to largest or conversely. Thus $(E-U)j_A$ has one sign on the whole line. Its integral is zero by balance. Away from $U$, the probe occupation is strictly extremal, so the probe takes no input from any external mode almost everywhere. Double stochasticity then excludes output to them as well. This leaves the direct problem.

In all cases the pointwise maximum integrated over $E$ gives (1). The argument uses occupation order alone. In particular it is uniform in the bias and probe state, including coincident logits and escaping temperatures.

For finite target width $L$, we have $M<L$ and
$$
 (1-M/L)I\le I-D/L\le(1-M/L)I_{\rm dir}.
$$
For an infinite target width, take $L\to\infty$ in (1) for each device, using integrability of the direct current. This proves equality, since reflecting the probe implements every direct route.

## Unequal counts

Write $X$ for the larger lead and $Y$ for the smaller. Start with the optimal direct window. Pick a small positive energy scale $q$ with $10q<\min(M,L)$. In the coordinate $z=y/q$ set the probe logit to
$$
 x_A=\begin{cases}
 x_H+cq(z-3)/2,&X=H,\\
 x_C-cq(z-3)/2,&X=C .
 \end{cases}
$$
This is one Fermi state with positive inverse temperature $(\beta_H+\beta_C)/2$. Let $J_q(z)$ denote the current on a swap between $A$ and $Y$, oriented from hot to cold. Thus $J_q=f_A-f_C$ for $X=H$ and $J_q=f_H-f_A$ for $X=C$. Let $R_q(z)=j(qz)-J_q(z)$ be the corresponding current on a swap between $X$ and $A$ with the same orientation. On bounded $z$ intervals we have, uniformly,
$$
 \frac{j(qz)}{c q g(v)}\to z,\qquad
 \frac{J_q(z)}{c q g(v)}\to(z+3)/2,\qquad
 \frac{R_q(z)}{c q g(v)}\to(z-3)/2.\tag{3}
$$
The rescaled functions extend smoothly to $q=0$ by integrating the Fermi derivative between the two logits.

Replace one direct pair by an $AY$ swap in two narrow intervals starting at $z=1,9$. Keep every direct pair in a third interval starting at $z=4$, adding an $XA$ swap using the spare mode of $X$. Reflect unused modes. Let the three widths in $z$ be $\epsilon l_1,\epsilon l_9,\epsilon$, respectively. Require the integrals of $(1,z)J_q$ in the first two intervals combined to equal the integral of $(1,z)R_q$ in the third. These two equations give exactly the probe balances in either orientation, since $E=U+qz$.

Divide both equations by $\epsilon c q g(v)$, changing variables on each interval to a fixed unit interval. At $q=\epsilon=0$ the smooth extension gives
$$
 2l_1+6l_9=1/2,\qquad 2l_1+54l_9=2.
$$
The solution is $l_1=5/32$, $l_9=1/32$ with determinant $96$. The implicit function theorem gives positive nearby widths for all sufficiently small positive $q,\epsilon$. The intervals are disjoint and lie in the direct window.

Compute changes at the smaller lead, where the extra swap has no effect. Particle and energy conservation transfer these changes to the hot current and heat after correcting the orientation. The gain densities in the two replacement bands are $J_q-j(qz)=-R_q$. In the limit their respective values in (3) are $1$ and $-3$. Consequently
$$
 \frac{\Delta I}{\epsilon c g(v)q^2}\longrightarrow\frac5{32}-\frac3{32}=\frac1{16},\qquad
 \frac{\Delta D}{\epsilon c g(v)q^3}\longrightarrow\frac5{32}-\frac{27}{32}=-\frac{11}{16}.
$$
Current increases and excess heat decreases, preserving the efficiency inequality strictly. The hot heat remains positive by continuity. This proves the strict reciprocal improvement at every fixed bias and target, with only one probe mode. The construction uses an additional mode on the larger lead, so it does not challenge the equal-count theorem.

## Optimizing over bias and taking the small-gap limit

For fixed external temperatures and $\delta$, the direct value is continuous in $v>0$ by the monotone mean characterization and dominated convergence, including the transition to infinite width. It is bounded above by
$$
 m V\int_0^\infty j(y)\,dy=m V\Delta\log(1+e^{-v}),
$$
which tends to zero at both bias extremes. Thus its positive maximum is attained. The unequal-count construction at a maximizing direct bias proves strict improvement of the optimized value.

For equal counts, writing $\rho=\delta/(1-\delta)$ and
$$
 K(v)=\tfrac98(T_H/T_C)\Delta^2 v^3g(v),\qquad K_*=\max_{v>0}K(v),
$$
the bound $j(y)\le c g(v)y$ for $y>0$ in (1), with $L=3U\rho/2$, gives $VI\le m K(v)\rho^2$. A direct window of that same width is feasible since $j(y)/y$ decreases, so its mean is at most $2L/3$ by nonpositive covariance. It attains the leading coefficient $mK(v)$ at each fixed positive bias. This proves the optimized limit $mK_*$ after division by $\delta^2$.

## Sharp coefficient for arbitrary mode counts

For an upper bound trim the larger external lead to $m+k$ modes if necessary. Indeed, aggregate the probability matrix into reservoir blocks, summing all entries of each block. Both the row and column sums of this three-by-three matrix are the corresponding mode counts. If the larger lead has more than $m+n$ modes, its off-diagonal row and column sums are each at most $m+n$ by the capacities of the other terminals. Reduce only its diagonal block total to make both sums $m+n$. This changes no terminal currents. Increase the smaller lead's diagonal total to give it $m+k$ modes as well. The resulting block totals can be divided uniformly among the entries of each block to give a doubly stochastic mode matrix with the same currents. No physical realization of this relaxation is required. The equal-count support bound now gives $P\le(1+k/m)VI_{\rm dir}$, hence the asserted upper coefficient uniformly over bias.

For the reverse bound suppose $k>0$. Fix $v>0$ and a narrow window $0<y<w$. Inside, swap $m$ external pairs and simultaneously swap $k$ further modes of the larger lead $X$ with $k$ modes of $A$. Outside, swap just one mode of $A$ and one mode of the smaller lead $Y$. Reflect everything else. These are reciprocal permutations with the original mode counts, including all probe contacts.

Write $\Phi_i=(\mu_i,\mu_i^2/2+\pi^2 T_i^2/6)$ for the two moments of $f_i-\mathbf 1_{E<0}$. These follow by translation and the integral $\int_0^\infty z/(1+e^z)\,dz=\pi^2/12$. The moment map is smoothly invertible at positive temperature. The exact balance equations are
$$
0=\Phi_A-\Phi_Y+
\int_U^{U+w}(1,E)\big[k(f_A-f_X)-(f_A-f_Y)\big]\,dE.
$$
At $w=0$ the solution $\Phi_A=\Phi_Y$ has identity Jacobian in probe moments. The integral there is $O(w^2)$ at the unperturbed state because the two lead occupations agree at $U$. The implicit function theorem thus yields a smooth balanced probe with $\Phi_A-\Phi_Y=O(w^2)$ and positive temperature. In the window $f_A=f_Y+O(w^2)$ uniformly.

Evaluate both oriented external moments at $X$, reversing signs if $X=C$. Outside the window $X$ is disconnected. Within it the current is $(m+k)j(y)+O(w^2)$, giving
$$
 I=(m+k)c g(v)w^2/2+O(w^3),\qquad
 D=(m+k)c g(v)w^3/3+O(w^4).
$$
The realized deficit $D/(UI+D)$ extends smoothly to zero with derivative $2/(3U)>0$. Therefore every sufficiently small target is attained, with positive heat and power and $VI/\delta^2\to(m+k)K(v)$. Maximization over bias proves the claim.

## Scope and checks

The direct-window comparator follows the coherent two-terminal problem studied by R. S. Whitney, [Phys. Rev. B 91, 115425 (2015)](https://doi.org/10.1103/PhysRevB.91.115425), equations (31) and (47)–(50) in the [author manuscript](https://arxiv.org/abs/1408.3348). The argument above uses the classical rearrangement inequality and Birkhoff's characterization of doubly stochastic matrices. It establishes a result for one probe with a common Fermi state. It does not establish a corresponding price order for two independently floating probes. The unequal-count construction requires a mode that is spare on the larger external side. It makes no claim about a loaded device, extra heat leakage or component costs.

Whitney’s single-reservoir comparison in Sec. XV assumes reciprocal transmission and an intermediate reservoir temperature. Eq. (76) uses the **larger** external mode count. The improvement here is over the smaller direct bottleneck. The new upper count never exceeds the larger one. Secs. XV B and XV D treat low-power efficiency and maximum power. The present assignment argument also covers intermediate efficiency targets, all positive probe temperatures and directional scattering.

Run `python3 check_one.py` with assertions enabled for exact rational regression tests of the price ordering and the unequal-count perturbation. These finite checks are independent of the analytic proof.
