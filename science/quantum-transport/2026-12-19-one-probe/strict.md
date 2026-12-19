# A strict advantage at every efficiency when the independent capacity increases

**Proposed analytic theorem.** In the [independent-probe model](independent.md), let $h,c$ be the external mode counts and $m_0=\min(h,c)$. At fixed $T_H>T_C>0$, $V>0$ and $0<\delta<1$, a reciprocal device with no interprobe links beats the direct maximum strictly **if and only if** $B>m_0$, with $B$ from Eq. (1) there. This holds also after optimizing bias. Compare power at an efficiency floor $(1-\delta)(T_H-T_C)/T_H$ and positive hot heat, without passive leaks or restrictions on the probe states.

For $x=N_S$, $y=N_{S^c}$ a simplification is

$$
 B=\max_S\min(h+c,\ h+y,\ c+x).
$$

For fixed $S$, $d+\min(h-d,x)+\min(c-d,y)$ is bounded by each term in the minimum. If $x\ge h$ or $y\ge c$, take $d=0$ to attain it. Otherwise take $d=\min(h-x,c-y)$. With no probes one gets $m_0$. With one probe of size $n$ one gets $m_0+\min(n,|h-c|)$. With at least two probes a strict increase is always possible, using $m_0-1$ direct pairs and assigning one probe to each side.

## Inserting a narrow band into an optimal direct device

The current set bound in [the independent-probe proof](independent.md) rules out improvement when $B=m_0$. Suppose $B>m_0$. Fix $v=V/(T_H-T_C)$, $U=T_Hv$, $M=U\delta/(1-\delta)$, $D=Q-UI$ and $\kappa=1/T_C-1/T_H$. As in [the single-probe proof](one-probe.md) the direct optimum swaps $m_0$ pairs on $(U,U+L)$ with $0<L\le\infty$ and reflects elsewhere.

Use the construction attaining $B$ from the independent-probe proof with each reference interval chosen **below** $U$, disjoint from the others. Choose $0<z<L$. Use the construction on these intervals and on $(U,U+z)$. Retain the direct optimum on $(U+z,U+L)$. This last addition touches no probe. The reference intervals use capacity where the original optimum reflects. The same implicit functions enforce both balances exactly.

Subtracting the direct contribution of the replaced band gives

$$
 \Delta I=(B-m_0)\kappa g(v) z^2/2+O(z^3),\qquad
 \Delta D=(B-m_0)\kappa g(v) z^3/3+O(z^4).
$$

Thus $\Delta I>0$ and $\Delta D/\Delta I\to0$. In particular $\Delta D<M\Delta I$ for sufficiently small $z$, so $D\le MI$ remains satisfied. Hot heat stays positive by continuity. The direct optimum over positive biases is attained, as established in [the main proof](one-probe.md), giving the unrestricted-bias assertion by choosing that bias.

The improvement here can be arbitrarily small. The exact near-Carnot coefficient $BK_*$ follows separately from the construction with only the short band and return contacts. The three-band perturbation in the single-probe proof gives the stronger sign $\Delta D<0$ for unequal leads.

## Other directions of the external current region

The same local replacement works for any real affine objective $p(E)$ with $p(U)\ne0$ acting on hot particle current. A direct maximum transmits on $p(f_H-f_C)>0$. There is a short transmitting interval next to $U$ and a reflecting interval next to $U$ on the other side. Choose the disjoint positive-length reference intervals within the latter, bounded away from $U$. On the transmitting side insert the short band, keeping the rest of the direct optimum. When it is on the left, integrating the linear term $\kappa g(v)(E-U)$ over $[U-z,U]$ reverses the sign of the current change. The implicit-function argument is unchanged. The objective increases by

$$
 (B-m_0)|p(U)|\,\kappa g(v)z^2/2+O(z^3)>0
$$

for small enough $z$ whenever $B>m_0$. This does not treat $p(U)=0$ or require a common set of probe states for different prices.
