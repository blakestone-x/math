# Independent real-axis check of the leakage law

Take the reciprocal [three-resonance chain](../2026-12-20-existence/index.md) with width $h=1/4$, $\tau=8$, lead settings $(\mu_-,T_-)=(0,2)$, $(\mu_+,T_+)=(16,1)$, and probe density one. Both extra channels connect to the colder $+$ lead. The added transmission weights are $\eta/(1+x^2)$ and $\beta$ for $x=E-8$. We compare the leading predictor $M$ and decay rate of [the leakage law](leak.md) with numerical solutions of the original balance equations.

The resonant-only temperature grows from about 467 thousand to 24.58 billion as $\eta$ halves from 0.01 to 0.005. Replacing that contact by a constant transmission at the same peak gives temperatures near 5 and 6. The two paths have very different bandwidths. Even a constant transmission about $5\times10^{-24}$ added to the second resonance changes the equilibrium temperature by roughly 35%.

| $\eta$ | $\beta$ | $M$ | $T_*$ | $T_*/M$ | Slow rate | Rate / prediction |
|---:|---:|---:|---:|---:|---:|---:|
| .01 | 0 | 467748 | 467125 | .99867 | $1.390\times10^{-14}$ | 1.00077 |
| 0 | .01 | 2.7970 | 5.2024 | 1.85997 | .010111 | .93806 |
| .005 | .005 | 3.9295 | 5.8822 | 1.49694 | .0051171 | .95128 |
| .01 | $2.77737\times10^{-14}$ | 305400 | 305048 | .99885 | $6.036\times10^{-14}$ | 1.00022 |
| .005 | 0 | $2.45980\times10^{10}$ | $2.45845\times10^{10}$ | .99945 | $2.511\times10^{-24}$ | 1.00031 |
| 0 | .005 | 3.8693 | 5.8748 | 1.51830 | .0050795 | .95946 |
| .0025 | .0025 | 5.4077 | 6.9774 | 1.29026 | .0025621 | .97279 |
| .005 | $5.02132\times10^{-24}$ | $1.60605\times10^{10}$ | $1.60528\times10^{10}$ | .99953 | $1.091\times10^{-23}$ | 1.00009 |

At each reference peak $e$, the matched cases are $(e,0),(0,e),(e/2,e/2)$. The [full log](realaxis.txt) also tests $(e,e)$ at twice that total peak. The very small constant backgrounds in the table correspond to the $d=1$ crossover, $\beta=2r^2\eta/M_0^2$ with $M_0=\exp(A/\eta+K_L-k(\alpha))$. Constant leakage at the larger settings shows substantial finite-parameter corrections. In particular the cold lead injects the additional energy $\beta(8^2+c)/2$ in these coordinates. At $\beta=.01$ it exceeds three times the unperturbed moment $A$, while it is absent from the leading asymptotic balance.

## Method

Run the [NumPy script](realaxis.py) with Python 3 and assertions enabled.

~~~sh
python3 -B realaxis.py
~~~

The implementation uses Gauss–Legendre integration on both half-lines after $|x|=e^z$. It evaluates the original transmission functions at real energies. In particular it includes the constant path **inside** the quadrature. The unknowns are $u=(8-\mu)/T$ and $t=\log T$. For $x>0$ write $f=F(u+x/T)$ and $g=F(-u+x/T)$ for the particle occupation at $x$ and the hole occupation at $-x$. For each lead let $P_j(x)$ include all of its incoming weights and let $f_j,g_j$ denote the corresponding particle and hole functions. The signed integrands are
$$
 D_+=\sum_j P_j(x)(f_j-f),\qquad
 D_-=\sum_j P_j(-x)(g-g_j).
$$
Integrating $D_++D_-$ and $x(D_+-D_-)$ gives the full particle and centered energy velocities. Using holes on the negative half-line avoids subtracting two numbers rounded to one. The cutoff grids are $|z|\le44$ with two panels per unit and order 12, then $|z|\le52$ with three panels per unit and order 18. The origin of the log coordinate is a panel boundary to resolve the subtraction in $k$.

The solve first brackets charge-balanced energy by varying $t$ over a common interval $[-2,30]$, then takes coupled Newton steps. The asymptotic prediction is computed separately and supplies no initial guess. If $P$ denotes the derivative of the two integrated velocities in $(u,t)$, the slow decay rate is the smaller eigenvalue of
$$
 -\begin{pmatrix}-1&-u\\u&u^2+c\end{pmatrix}^{-1}
   \operatorname{diag}(1/T,1/T^2) P,
$$
obtained by differentiating the inventories $(-uT,(u^2+c)T^2/2)$. It is evaluated using the determinant divided by the larger eigenvalue to avoid subtracting nearly equal roots. The script also recomputes the rate with a centered fourth-order finite-difference stencil on the integrated velocities.

With extended-precision NumPy arithmetic on the replay machine the maximum relative grid shift across temperatures, rates and their comparisons was below $10^{-12}$. The stencil and analytic derivatives agreed in the rates to better than $10^{-12}$ relative. These are convergence diagnostics and supply no rigorous error bounds. The [additive offset calculation](offsets.md) compares a separate high-precision pole evaluation on the resonant-only branch.

## Time to reach a target temperature

The [transient replay](transient.py) instead takes the width-$1/4$ chain centered at zero with leads $(-8,1)$ and $(8,1)$, a leakage lead at $(0,1)$, density one and initial probe state $(0,1)$. The probe potential stays at zero by reflection symmetry. Thus $r=1/\sqrt c$, $Y=c T^2/2$ and the energy velocity $V(T)$ is the second line of (3) in [the leakage law](leak.md). In this case $V$ is strictly decreasing, since the outgoing energy increases strictly in $T$ at fixed zero potential. The scaled arrival time at $q M$ for $1/M<q<1$ with $V(q M)>0$ is
$$
                S\int_{1/M}^q\frac{z}{V(Mz)}\,dz .
$$
Replace $V$ by the expression in (1) and the lower endpoint by zero to obtain (4) with the current shares. The script computes both times by quadrature. It checks the digamma evaluation of both outgoing moments against real-axis integration at temperatures 1, 10, 100 and 1000. The [output](transient.txt) uses both paths separately and in the $d=1$ crossover. Its labels full and limit refer to the two dimensionless arrival times. For the pure resonant path at $\eta=0.008$ the times to $0.9M$ are about 1.180126 and 1.180124. At $\eta=0.03$ they are 1.2440 and 1.1742. The limit gives no finite-parameter error guarantee.
