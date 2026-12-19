# Fixed-state primal and dual check

This is a finite midpoint calculation. The primal and dual use identical states and all ten reciprocal one-mode matchings. Their agreement tests the discretized problem. It does not certify quadrature, contributions outside the mesh, exact continuum probe balances, or an asymptotic bound.

## Replay

From this directory with NumPy and SciPy installed, run

```sh
OPENBLAS_NUM_THREADS=1 python3 replay.py > reproduced.csv
```

The archived `results.csv` used Python 3, NumPy 2.3.5 and SciPy 1.17.0. Tiny residuals can vary with the solver or platform. The script checks each primal balance, every dual inequality, the objective gap, positivity and efficiency. It halts on a failed check. Inputs are in `states.json`. There is no randomness.

## States and budgets

Set $k_B=h_{\rm Planck}=1$, $T_H=2,T_C=1$, $V=v_*$, where $v_*\tanh(v_*/2)=3$. There is one mode on each of H, C, A and B. With $x=(E-2V)/2$, use the logits

$$
u_H=V+x,\quad u_C=V+2x,\quad
u_A=u_H+e^2+ex,\quad u_B=u_H-e^2+2ex .
$$

The opposite-end control replaces $2e$ in $u_B$ by $1-2e$. Set $\delta=e^3/100$ and $h=V\delta/(1-\delta)$. At each pair crossing use the interval extending $3(3h/2)/\sqrt{|s_j-s_i|}$ to either side, with $s_i=du_i/dx$. Merge grid points on the union, reflect outside and use midpoint quadrature. The resolution gives cells per $(3h/2)/\sqrt{|s_j-s_i|}$.

## Optimization

Each variable is a nonnegative fraction of a cell's capacity assigned to one of nine nonempty matchings. Their sum is at most one per cell. Unused capacity reflects. Let $J_i$ include the cell width $2\,dx$ and the normalization $V/(K_*\delta^2)$. For one column take
$$
c=J_H,\quad b=(J_A,xJ_A/R,J_B,xJ_B/R),\quad
d=J_H-\sum_{ij\text{ swapped}} (u_j-u_i)J_{ij}/h ,
$$
where $R$ is the largest absolute mesh midpoint. The sum uses one orientation per swap with $J_{ij}\propto f_i-f_j$. The primal maximizes $\sum c y$ subject to capacities, $\sum b y=0$ and $\sum d y\ge0$. The last inequality is efficiency by the two probe balances. The independent dual LP minimizes the sum of nonnegative cell prices. At each cell the price must cover $c+b\cdot p+d\lambda$ for all patterns, for four unrestricted prices $p$ and one nonnegative multiplier $\lambda$. Columns with very large coefficients are first held out for conditioning. Every violated held-out inequality is added and all inequalities are checked at the end.

## Results and interpretation

The CSV records power and incoming heat in the stated units, objectives in units of $K_*\delta^2$, and signed pair currents in units of $K_*\delta^2/V$. Error columns use the scaled LP units above. At the smallest gap the staggered objective is about 2.92953 on the fine grid and 2.92972 on the coarser one, against the direct asymptotic reference 1 and the switch reference 2. At that point the power is about $1.18\times10^{-26}$ and the heat about $2.37\times10^{-26}$. This compares limiting coefficients at negligible output. The opposite-end control approaches about 1.11 over the tested sequence. Neither sequence is a global optimization over probe states. Floating-point efficiency alone loses sensitivity at the smallest gap, so the code also tests the entropy inequality directly.
