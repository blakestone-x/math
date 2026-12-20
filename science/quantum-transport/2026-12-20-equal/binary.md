# Bistability from two reciprocal resonances and a weak static coupler

A four-terminal reciprocal lossless rational network of determinant degree two admits **two linearly attracting particle-and-energy-balanced Fermi states at the same external settings**. There is also an equilibrium with exactly one unstable direction. The two attracting states differ in current magnitude by a factor exceeding 2.45. All three states and their stability types are certified by rational interval arithmetic.

The external temperatures are 2 and 1. The example consumes electrical power at a fixed applied bias of 16. In particular, it gives a counterexample to general uniqueness under full balance without asserting bistability on a positive-power engine branch. The higher-temperature state requires probes very far from the external temperature range. No finite bandwidth, phonon leak, voltage sweep, or measured device is assumed.

## Device

Order ports as $H,A,B,C$, one channel per reservoir. Set $x=E-4$ and define
$$
 z_1=-i,\qquad z_2=10-i,\qquad
 L_j(x)=I_2-\frac{i}{x-z_j}
 \begin{pmatrix}1&1\\1&1\end{pmatrix}.
$$
Take $r=1/400$ and
$$
 U=1\oplus
 \begin{pmatrix}\sqrt{1-r}&i\sqrt r\\i\sqrt r&\sqrt{1-r}\end{pmatrix}
 \oplus1,\qquad
 S=U(L_1\oplus L_2)U^T .
$$
These are two ordinary width-one resonances in parallel, each coupling an exterior to a probe. The mixing stage acts on the probes alone and appears on both sides. In particular there is zero direct transmission between $H$ and $C$. Each $L_j$ has eigenvalues 1 and $(x-\bar z_j)/(x-z_j)$ with constant orthonormal eigenvectors. Thus $S$ is symmetric, unitary on the real axis, analytic and contractive in the upper half-plane. Its determinant has precisely the two displayed lower poles. The background $UU^T$ transmits $4r(1-r)=399/40000$ of the intensity between the probes.

The network is connected. Define $l_1=1/(1+x^2)$ and $l_2=1/(1+(x-10)^2)$. For $T_{ij}=|S_{ij}|^2$, all distinct-port probabilities follow by symmetry from
$$
 T_{HA}=(1-r)l_1,\qquad T_{HB}=rl_1,\qquad
 T_{CB}=(1-r)l_2,\qquad T_{CA}=rl_2,
$$
$$
 T_{HC}=0,\qquad
 T_{AB}=r(1-r)\left|
 \frac{x}{x+i}+\frac{x-10}{x-10+i}
 \right|^2.
$$
One mechanism favoring widely separated stationary temperatures is the energy ordering of the two injection windows. The first couples near $E=4$ to a lead with occupation $1/(1+e^2)$, while the second couples near $E=14$ to a lead with occupation $1/(1+e^{-2})$. A single positive-temperature Fermi curve could not interpolate these two occupations. Stronger exchange of particles through the broad background becomes possible at high temperature. These observations motivated the search. The conclusions below follow directly from the finite network.

## Equilibrium and dynamics

Write $f_i=(1+\exp(\ell_i))^{-1}$ with
$$
 (\ell_H,\ell_A,\ell_B,\ell_C)
 =(2+x/2, a+sx,b+t(x-10),-2+(x-10)).
$$
The lead chemical potentials are 0 and 16. Use energy units with $k_B=1$ and omit the common flux prefactor. Put
$$
 j_i=\sum_j T_{ij}(f_i-f_j),\quad
 J_i=\int_{\mathbb R}j_i\,dx,\quad V_i=\int_{\mathbb R}x j_i\,dx,
 \qquad
 F=(J_A,V_A,J_B,V_B-10J_B)^T.
$$
Zero $F$ means simultaneous particle and energy balance. At $y=(a,s,b,t)$ the probe temperatures are $1/s,1/t$. With constant unit density of states and ordinary inventory dynamics, the two inventories per probe have time derivatives equal to minus the associated components of $F$. Use centered energy $x$ at $A$, $x-10$ at $B$, relative to the filled sea at the corresponding center. For a logit $u+k\xi$ in its local coordinate $\xi$ the inventories are
$$
 -u/k,\qquad (u^2+\pi^2/3)/(2k^2).
$$
Their negative Jacobian is the positive definite matrix
$$
 G(u,k)=\frac1k
 \begin{pmatrix}
 1&-u/k\\-u/k&(u^2+\pi^2/3)/k^2
 \end{pmatrix}.
$$
Thus $\dot y=G^{-1}F$ with block diagonal $G=G(a,s)\oplus G(b,t)$. At balance the linearization is $G^{-1}F'$. A common positive time rescaling leaves the stability conclusion unchanged.

| Type | $T_A$ | $T_B$ | $J_H$ | heat from $H$, $V_H+4J_H$ |
|---|---:|---:|---:|---:|
| Attracting | 11.76225 | 12.15025 | $-0.297545$ | $-2.432158$ |
| Saddle | 25.05373 | 26.03936 | $-0.430804$ | $-3.618787$ |
| Attracting | 125.84713 | 127.91681 | $-0.731342$ | $-6.316870$ |

Displayed values are approximate. The [interval log](binary.txt) brackets each value to $10^{-6}$. In particular the magnitudes of the two attracting currents differ by more than 0.4337. The assertion is existential. It gives neither an exhaustive root count nor a global description of the basins of attraction. Each simple root persists under sufficiently small smooth perturbations by the implicit function theorem, and the strict stability signs persist by continuity.

## Certificate

Run the [checker](binary.py) with Python 3 and assertions enabled. It imports the [rectangle arithmetic](../2026-12-19-nine-poles/exact.py) from the neighboring nine-poles directory. There is no quadrature cutoff or floating-point input.

~~~sh
python3 -B binary.py
~~~

For the real rational continuations of the probabilities use
$$
 T=T_0+2\Re\sum_{j=1}^2R_j/(x-z_j)
$$
on the real line, with $T_0$ equal to identity except for the probe block with exchange probability $4r(1-r)$. For each exterior pair proportional to $l_j$, the residue is the coefficient times $i/2$. For the probe pair the residue at $z_j$ is
$$
 -ir(1-r)\left(\frac12+
 \frac{z_j-c_k}{z_j-\bar z_k}\right),
 \qquad c_k=\Re z_k,\quad k\ne j.
$$
This follows by multiplying the amplitude sum by its reflected conjugate. The diagonal residues are fixed by zero row sums.

For terminal logits $h_i+k_i(x-c_i)$, put $m_i=c_i-h_i/k_i$,
$w_i=(m_i^2+\pi^2/(3k_i^2))/2$, and
$$
 D_i(z)=\psi\!\left(\frac12+\frac{i}{2\pi}(h_i+k_i(z-c_i))\right)-\log k_i.
$$
Using the [residue and Euler–Maclaurin identities](../2026-12-19-nine-poles/residues.md),
$$
 J=(I-T_0)m-2\Re\sum_jR_jD(z_j),\qquad
 V=(I-T_0)w-2\Re\sum_jR_j(m+z_jD(z_j)).
$$
The checker differentiates these formulas in the four probe parameters. Logarithms of small positive slopes use exact doubling and subtraction of integer multiples of $\log 2$. The common constant subtracted by the imported digamma routine cancels against every $R_j$.

The script refines three integer seeds by two Newton iterations with recentering. These steps only select rational centers. For each resulting center $y_0$, take a closed sup-norm box of radius $\rho=10^{-19}$, entirely at positive slopes. An interval inverse enclosing $A=F'(y_0)^{-1}$ then verifies
$$
 \|AF(y_0)\|_\infty<\rho/2,\qquad
 \sup_{y\ \text{in box}}\|I-AF'(y)\|_\infty<1/10.
$$
Contraction gives a unique zero within each box. Their current enclosures are disjoint. For each box the checker evaluates by interval arithmetic the determinant $\det(F'-\lambda G)$ at the following five cuts in units of $10^{-6}$.

| Type | Cut 1 | Cut 2 | Cut 3 | Cut 4 | Cut 5 |
|---|---:|---:|---:|---:|---:|
| Attracting | $-90000$ | $-70000$ | $-40000$ | $-5000$ | $-180$ |
| Saddle | $-60000$ | $-40000$ | $-25000$ | 0 | 40 |
| Attracting | $-30000$ | $-23000$ | $-10000$ | $-1000$ | $-4$ |

The signs are $+,-,+,-,+$ throughout each box. Since $G$ is positive definite, the polynomial is quartic, giving exactly one simple real eigenvalue in every successive open interval. All four are negative in each attracting case. Exactly one is positive at the saddle. This proves the asserted local dynamics.

## Larger ratio at lower probe temperatures

The same checker includes a second two-pole example. Set $c_1=0$, $c_2=7$, $\epsilon_j=3/5$, $z_j=c_j-i\epsilon_j$, $r=7/8000$, and
$$
 d_1=-1/100,\quad d_2=1/100,\quad
 \beta_j=(1+i d_j)/(1-i d_j),\quad
 B_j(x)=\beta_j\frac{x-\bar z_j}{x-z_j}.
$$
Keep the definition of $U$ with the new $r$. Replace each block $L_j$ by $I+(B_j-1)P$, where $P$ has all four entries $1/2$. This changes only a constant unit-modulus phase on each resonant mode besides the indicated changes of centers and widths. Retain $x=E-4$ and replace 10 by 7 in the logits and probe moments. The external bias becomes 13. The two exterior line shapes replacing $l_j$ are
$$
 \frac{(d_j(x-c_j)-\epsilon_j)^2}{(1+d_j^2)((x-c_j)^2+\epsilon_j^2)}.
$$
Their residues are $i\epsilon_j\beta_j/2$. The probe exchange probability is $r(1-r)|1+(B_1+B_2)/2|^2$, giving background $r(1-r)|1+(\beta_1+\beta_2)/2|^2$ and residue
$$
 -i\epsilon_j\beta_j r(1-r)
 \left(\frac12+\frac{1+\bar\beta_k}{2}+
 \frac{i\epsilon_k\bar\beta_k}{z_j-\bar z_k}\right),\quad k\ne j.
$$
These formulas include the small constant exterior transmissions in both particle and energy moments.

| Type | $T_A$ | $T_B$ | $J_H$ | heat from $H$ |
|---|---:|---:|---:|---:|
| Attracting | 3.79034 | 3.28397 | $-0.057421$ | $-0.364452$ |
| Saddle | 24.50079 | 25.22623 | $-0.199300$ | $-1.386003$ |
| Attracting | 37.33529 | 38.40543 | $-0.254927$ | $-1.793196$ |

The attracting current ratio exceeds 4.43. The determinant checks again alternate signs, with cuts in units of $10^{-6}$ given by $(-150000,-125000,-50000,-5000,-2000)$, $(-30000,-23000,-11000,0,40)$, and $(-23000,-15000,-10000,-1000,-20)$ in table order.
