# Passive thermal currents also respect the power upper bound

Use the notation of [the engine proof](one-probe.md), with $k_1=k$ and $k_2=l$ in its two-contact case.

The one-probe engine bound for positive target width $L$ survives an additional class of heat currents. Assign antisymmetric, particle-free thermal currents $H_{ij}$ on the three pairs, with $H_{ij}=0$ at equal temperatures and $H_{ij}(T_i-T_j)\ge0$ otherwise. Write $H_i=\sum_jH_{ij}$. Impose both probe balances using total energy current $\int E j_i + H_i$, and include $H_H$ in the hot heat $Q$. The heat currents may be state dependent, since the argument is pointwise at the operating state.

Use the same prices. If $a=0$ and $s\notin[0,1]$, the thermal current leaving the probe has the same weak sign as $(E-U)j_A$ everywhere. The centered total-energy balance forces both to vanish, hence the probe is disconnected electronically. Any surviving direct heat leak only increases the heat cost.

Otherwise the derivatives of the three prices with respect to $E$ are ordered in the same direction as temperatures, allowing arbitrary order at temperature ties. Indeed $Lp'_H=0$, $Lp'_C=-1$, and $Lp'_A=w'(t)$. The required ranges of $w'$ are $[0,\infty)$ if $s<0$, $[-1,0]$ if $0\le s\le1$, and $(-\infty,-1]$ if $s>1$. The choices $w=0$ and $w=1-t$ occur only for $s\le1$ and $s\ge0$ respectively. In the case $w=-k_1d$ the derivatives satisfy both $w'=-k_1s$ and $1+w'=k_2(1-s)$ with $k_1,k_2>0$, which gives the required ranges. The interpolated price for $d=\alpha(r-t)$ has strictly positive slope, and its complementary case has slope less than $-1$.

Particle and energy conservation and the total probe balances therefore give

$$
I-D/L=\int p\cdot(Tf-f)\,dE-\sum_{i<j}(p_i'-p_j') H_{ij}
\le \int p\cdot(Tf-f)\,dE .
$$

All the electronic rearrangement bounds follow unchanged, including the upper bound after trimming and padding unequal leads. The constructions attain the original conclusions if zero heat current is an allowed choice. There is no new attainment claim for prescribed nonzero heat leaks. This extension concerns the positive-$L$ engine bound. The full current-region equality has only been shown for electronic energy transport.
