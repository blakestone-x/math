# Sharp comparator for the reciprocal switch

**Restricted theorem.** Use the [six-band paper's notation](sequence.md) with fixed $T_H>T_C>0$ and fixed integer $N\ge1$. In the switch class, the only nonzero off-diagonal transmissions, together with their reciprocals, are

$$
t_{HC}=W,\qquad t_{AB}=NW,\qquad t_{HA}=t_{BC}=1-W.
$$

For the upper bound allow every measurable $0\le W(E)\le1$. For the lower bound use a single interval with $W=1$ and zero elsewhere. Inside it swap $H,C$ and all $N$ pairs of probe modes. Outside it swap $H,A$ and $B,C$ using one mode each and reflect the rest. Each probe has exactly zero integrated particle and energy currents. With $I=\int j_H$, $Q=\int E j_H>0$, $P=VI$ and $P\ge(1-\delta)(V/U)Q$, the supremum in either class satisfies

$$
\lim_{\delta\downarrow0}\frac{P_{\rm switch}(\delta)}{\delta^2}
=(N+1)K_*,\qquad
K_*=\max_{v>0}K(v),\qquad K(v)=\tfrac98 VcU^2 g(v).
$$

The direct comparator, using only $t_{HC}=W$ and no probes, has limit $K_*$. Here $V=(T_H-T_C)v$, $U=T_H v$, $c=1/T_C-1/T_H$, $F(x)=1/(1+e^x)$ and $g=-F'$.

## Upper bound uniform in bias and probe states

Write $r_{ij}=F(x_i)-F(x_j)$ and $p_{ij}=(x_j-x_i)/c$, so $p_{HC}=E-U$. Each product $p_{ij}r_{ij}$ is nonnegative. Summing over unordered pairs, the entropy identity from [the paper](sequence.md) and the efficiency constraint give

$$
0\le M=Q-UI=\sum_{ij}\int t_{ij}p_{ij}r_{ij}\,dE
\le \ell I,\qquad \ell=\frac{U\delta}{1-\delta}.
$$

Uniformly, $M\le\delta Q=O(\delta)$. Indeed, the one hot mode implies $E j_H(E)\le |E|F(|E|/T_H)$ on both half-lines, an integrable envelope from above.

On each interval $[-2T_H,-T_H]$ and $[V-2T_C,V-T_C]$, $p_{HC}r_{HC}$ has a strictly positive lower bound independent of $V>0$. On the first, $x_H\in[-2,-1]$ and $x_H-x_C\ge cT_H$. On the second, $x_C\in[-2,-1]$ and $x_H-x_C\ge 1-T_C/T_H$. Thus $\int W=O(\delta)$ on either interval. In each outer third of the first interval there is a point where $W\le1/2$ and $p_{HA}r_{HA}=O(\delta)$, by nonnegativity and the integrated bound on the $HA$ term. There $|x_A-x_H|=O(\sqrt\delta)$ because $x_H$ is in a compact set, $F$ is strictly decreasing and $g$ is positive there. More explicitly, a difference of at least one costs a fixed positive amount, and for smaller differences $g$ has a positive minimum on $[-3,0]$. Apply the same argument to $BC$ on the second interval. Extrapolating the affine differences from the two separated points in each interval gives

$$
|x_A-x_H|\le C\sqrt\delta(1+|E|),\qquad
|x_B-x_C|\le C\sqrt\delta(1+|E-V|).
$$

Their slope errors are $O(\sqrt\delta)$ as well. In particular $p_{AB}$ has slope $1+O(\sqrt\delta)$, and at $E=U$ it is $O(\sqrt\delta(1+v))$.

By the particle balance of $A$, $I=\int W(r_{HC}+Nr_{AB})\,dE$. For either crossing edge $ij=HC,AB$, on $0<p_{ij}<2\ell$ we have $|E-U|=O(\sqrt\delta(1+v))$. Thus both Fermi arguments are $v+O(\sqrt\delta(1+v))$. Since $r_{ij}=c p_{ij}\int_0^1 g(x_i+s c p_{ij})\,ds$, there $r_{ij}\le C p_{ij} e^{-v/2}$ for sufficiently small $\delta$. Currents with $p_{ij}<0$ are nonpositive. Those with $p_{ij}\ge 2\ell$ contribute at most $M/(2\ell)\le I/2$ in total. Changing variables from $E$ to $p_{ij}$ in the remaining integrals gives $I\le C_N\ell^2e^{-v/2}$, so $P/\delta^2\le C_N v^3e^{-v/2}$. Both $v\to0$ and $v\to\infty$ therefore give zero.

On compact positive bias ranges take $L=3\ell/2$. Dropping nonnegative contact costs and discarding negative integrands gives

$$
(L-\ell)I\le LI-M
\le\sum_{ij=HC,AB} n_{ij}\int_{0<p_{ij}<L}(L-p_{ij})r_{ij}\,dE,
\qquad (n_{HC},n_{AB})=(1,N).
$$

Each integral is $(1+o(1))cg(v)L^3/6$, uniformly by the preceding slope and argument bounds and $\int_0^L(L-p)p\,dp=L^3/6$. Dividing by $L-\ell$ and multiplying by $V$ gives $P\le (1+o(1))(N+1)K(v)\delta^2$. For direct transport omit the probe terms and the step estimating the probe states. The same estimates give the claimed direct upper bound.

## Matching construction with exact balances

Fix $v>0$ and use the interval $[U,U+w]$. At $w=0$ take $x_A=x_H$, $x_B=x_C$. Let the unknown affine differences $x_A-x_H$ and $x_B-x_C$ each have two free coefficients in the basis $(1,E)$. For each probe impose zero outgoing moments against $b=(1,E)^\top$. The derivative of the four moments in these coefficients at zero has two diagonal blocks

$$
-\int_{\mathbb R} g(x_i)b b^\top\,dE,\qquad i=H,C.
$$

Both are negative definite. The equations are smooth near zero since all four slopes stay positive, the full-line differences and derivatives have exponential tails with polynomial factors, and the moving-band integrals extend by signed integration to negative $w$. With unperturbed states the band forcing is $O(w^2)$ because $r_{HC}(U)=0$. The implicit function theorem therefore gives exact balances with all four coefficients $O(w^2)$.

The contact contributions to $M$ are $O(w^4)$ by the mean value formula and the same integrable tails. Inside the interval $r_{HC}=cg(v)(E-U)+O(w^2)$, $p_{AB}=E-U+O(w^2)$ and $r_{AB}=r_{HC}+O(w^2)$. Hence

$$
I=(N+1)cg(v)w^2/2+O(w^3),\qquad
M=(N+1)cg(v)w^3/3+O(w^4).
$$

The achieved deficit $M/(UI+M)$ extends smoothly to zero with derivative $2/(3U)>0$. Every sufficiently small prescribed $\delta$ is attained, with $w=(3U/2)\delta+O(\delta^2)$ and $Q>0$. Maximizing the resulting coefficient over $v$ completes the proof. With only the direct band the identical expansion has multiplier one.
