# Two certified folds and a voltage-pulse experiment

Use the **phase-shifted** network at the end of [binary.md](../2026-12-20-equal/binary.md). Keep its scattering matrix fixed as a function of physical energy. Only the cold lead chemical potential $v$ varies. With $x=E-4$ the cold logit is $x+4-v$, or $11-v+(x-7)$ in local coordinates. Keep $T_H=2$, $T_C=1$, and $\mu_H=0$ throughout. Use unit-density inventory dynamics.

The steady equations have two certified local saddle-node bifurcations. At the holding voltage $v=13$ both attracting states have certified neighborhoods of attraction. A separate simulation starts probes near their corresponding reservoirs and switches between the attracting states by voltage alone. The simulation uses two numerical integrators. **The fold and local attraction tests are rigorous. The time histories and pulse-duration crossovers are numerical predictions.**

## What to test

Initialize the probes with $(\mu_A,T_A,\mu_B,T_B)=(0,2,0,1)$, matching the two unbiased exterior leads at that instant. Step the bias to 13. In the model, an instantaneous change in applied bias leaves both probe inventories unchanged. A current reading is taken after the indicated return dwell at 13.

| Operation | Pulse bias | Duration | Dwell at 13 | Simulated hot particle current at 13 |
|---|---:|---:|---:|---:|
| Initialize | — | — | 30,000 | $-0.05742142$ |
| Short upward control | 15 | 8,000 | 100,000 | $-0.05742142$ |
| Set larger magnitude | 15 | 16,000 | 1,500,000 | $-0.25492683$ |
| Short downward control | 9 | 500 | 1,500,000 | $-0.25492683$ |
| Reset smaller magnitude | 9 | 3,000 | 100,000 | $-0.05742142$ |
| Set again | 15 | 16,000 | 1,500,000 | $-0.25492683$ |
| Reset again | 9 | 3,000 | 100,000 | $-0.05742142$ |

These durations use the dimensionless time of the unit-density model with common flux prefactor removed. Multiplying both inventory densities by the same factor multiplies all times by that factor. This protocol presumes no extra energy loss or contact loading, prescribed instantaneous lead voltages, and Fermi probes throughout. The long dwell for the high-temperature state matters. Its slow eigenvalue has magnitude only about $2.2\times 10^{-5}$. A physical time or repetition frequency requires independent inventory and conductance calibration.

For an additional diagnostic, start at the tabulated approximation of either attracting equilibrium. For pulse duration $d$, switch to 15 from the smaller-current state or to 9 from the larger-current state. Then return to 13 for a fixed duration $D$ and solve numerically for $d$ where $T_A$ equals the intermediate saddle temperature. The [simulation log](cycle.txt) gives the following approximate crossings in the searched intervals.

| Pulse | Search bracket for $d$ | $D$ | BDF | Radau |
|---|---|---|---:|---:|
| 15 | 10,000 to 15,000 | 12,000 or 24,000 | 10276.78965 | 10276.78934 |
| 9 | 500 to 3,000 | 12,000 or 24,000 | 1540.84207 | 1540.84223 |

The test specifies a finite-time observable. It does not establish a unique global basin boundary. For the [ODE replay](cycle.py) the state is $(\mu_A,T_A,\mu_B,T_B)$, so for each probe
$$
 \dot\mu_i=-J_i,\qquad
 \dot T_i=3\big[(\mu_i-4)J_i-V_i\big]/(\pi^2 T_i),
 \qquad V_i=\int x j_i\,dx.
$$
The simulation constructs the amplitude matrices, obtains probability residues by multiplication with the reflected conjugate, and uses digamma integrals on the whole energy line. Each computed holding endpoint is checked against a probe-logit tolerance of $10^{-9}$. The numerical integrations do not give interval enclosures of the trajectories.

## Local fold certificate

Let $y=(a,s,b,t)$ be the two local probe logits and slopes as in [binary.md](../2026-12-20-equal/binary.md), and use its residuals with 7 replacing 10. Write $A=F_y$ and introduce the augmented map
$$
 \mathcal H(y,v)=\big(F(y,v),\det A(y,v)\big).
$$
The [fold checker](folds.py) encloses its Jacobian $K$ by differentiating the equilibrium formulas twice. The determinant derivative sums the four determinants replacing one row by its derivative. The only added special function is $\psi''$. For $Z=X+64$ it uses
$$
 \psi''(Z)=-Z^{-2}-Z^{-3}
 -\sum_{k=1}^{10}(2k+1) B_{2k} Z^{-2k-2}+R'',
 \qquad |R''|\le 21\cdot530/64^{22}.
$$
This follows by differentiating the [Euler–Maclaurin remainder](../2026-12-19-nine-poles/residues.md) twice and integrating the majorant $21\cdot22\cdot530(64+t)^{-23}$. Translation back subtracts $2\sum_{j=0}^{63}(X+j)^{-3}$. The other moments use direct differentiation. For example at local logit $h+k(x-c)$ the relative chemical potential is $q=-h/k$ and its first absolute $x$-moment is $((q+c)^2+\pi^2/(3k^2))/2$.

After two centering steps, the same inverse-Jacobian contraction as in the equilibrium test verifies a root of $\mathcal H=0$ on each sup-norm box of radius $10^{-18}$, with center displacement below half the radius and contraction below $1/10$. In particular $K$ is invertible. The [exact replay](folds.txt) gives the following intervals.

| Fold bias $v$ | Cuts for $\det(A-\lambda G)$ in $10^{-6}$ | Sign of $v''$ |
|---|---|---|
| (12.9508413876, 12.9508413877) | $-30000$, $-20000$, $-10000$, $-1000$ | positive |
| (13.8793472667, 13.8793472668) | $-85000$, $-68000$, $-20000$, $-1000$ | negative |

Each determinant has signs $+,-,+,-$ at the four cuts. Its remaining root at zero is forced by the augmented equation. Thus all three other eigenvalues of $G^{-1}A$ are strictly negative and zero is simple.

For clarity, use $\xi=\det A$ as local coordinate on the equilibrium curve, so that $\mathcal H(y(\xi),v(\xi))=\xi e_5$. At the fold $K^{-1}e_5=(q,0)$ because its last component is $\det A/\det K$. Differentiating twice gives
$$
 v''(0)=-\sum_{j=1}^4 (K^{-1})_{5j} F_{j,yy}[q,q].
$$
The coefficient of the remaining component vanishes, avoiding third derivatives. The checker bounds this expression strictly on the indicated side of zero. Consequently the lower fold opens toward larger bias and the upper toward smaller bias. Nearby, on the side with two local solutions, the three nonzero eigenvalues retain negative real parts. The fourth is negative on the $\xi>0$ branch and positive on $\xi<0$ because $\det G>0$. This certifies local attracting and saddle branches. It leaves open the possibility of other remote branches and does not by itself certify the entire continuation between the folds.

## Certified capture neighborhoods at 13

Use $f(y)=G(y)^{-1}F(y,13)$ and the two rational centers $c$ specified in [capture.py](capture.py). They are the same integer seeds divided by $10^{14}$ that initialize the low and high attracting states of the phase-shifted network. Each center has an invertible rational matrix $V$ approximating a basis of dynamic eigenvectors. For $w=V^{-1}(y-c)$ use the cube $\|w\|_\infty\le R$. The [checker output](capture.txt) verifies the following bounds.

| State | $R$ | Guaranteed inner radius in $y$ | Contraction rate at least |
|---|---:|---:|---:|
| Smaller current magnitude | $10^{-5}$ | $4\times10^{-6}$ | $10^{-3}$ |
| Larger current magnitude | $10^{-6}$ | $10^{-8}$ | $10^{-5}$ |

Indeed each ordinary inner cube in $y$ maps into the corresponding transformed cube by the verified bound on $\|V^{-1}\|_\infty$. Enclose the transformed cube by the ordinary coordinate intervals of radii $R\sum_j|V_{ij}|$ to evaluate
$$
 B=V^{-1} f'(y)V,\qquad
 f'(y)\,u=G^{-1}\big[F_yu-(DG[u])f(y)\big].
$$
The checker obtains a positive $m$ at least the displayed rate such that
$$
 \max_i\left(B_{ii}+\sum_{j\ne i}|B_{ij}|\right)\le -m,
 \qquad \|V^{-1}f(c)\|_\infty<mR.
$$
For two solutions inside the cube, the derivative of each signed coordinate attaining their maximum distance is at most $-m$ times that distance, by integrating the derivative along their connecting segment. The same estimate against the center with its small residual makes every boundary face strictly inward. Thus the cube is invariant and the flow is exponentially contracting in the transformed maximum norm. The corresponding exact steady state is inside the inner cube by the [equilibrium bounds](../2026-12-20-equal/binary.txt), so any actual state inside the inner cube converges to it. The computed pulse endpoints pass this membership test numerically. The certificate applies conditionally to experimental or independently validated state enclosures lying inside those cubes.

## Reproduction

Use Python 3 with assertions enabled from this directory. The first two commands need only the standard library and the linked certificate sources. The last two require NumPy and SciPy.

~~~sh
python3 -B folds.py
python3 -B capture.py
python3 -B directfold.py
python3 -B cycle.py
~~~

The [real-axis check](directfold.py) independently builds the scattering matrix and differentiates the Fermi occupations under quadrature. It uses 32 and 64 nodes per panel and four Newton corrections, with detuning from each resonance as local moment variable. The [comparison](directfold.txt) gives the two voltages, nonzero rates and curvatures. This numerical check tests the residue implementation. The interval fold certificate does not depend on it.

## What would change the conclusion

For a numerical reproduction, require current error below $10^{-5}$ at every return to 13 and record both probe temperatures. The two branches differ by over 0.197 in current magnitude. A threshold of 0.15 separates them even with absolute current error 0.09 provided the stated numerical return values are attained. Include both short controls. A device that simply follows the instantaneous voltage, or switches after any excursion of the right sign, fails the simulated sequence. In a physical test first bound total drift, settling and readout error, justify the voltage-independent spectrum and calibrate the time unit. A mismatch could also reveal an omitted loss channel or a faulty inventory model. No physical data are used here.
