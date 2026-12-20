# Six nodes, twelve balances and a power reversal

This is a finite interval certificate using [the Gaussian interpolation](compact.md) with $m=3$. It checks both the interpolation equations and the final simultaneous probe balances. The device is one reciprocal four-port with deterministic pair swaps, one mode per terminal and reflection elsewhere. At fixed leads it has two locally exponentially attracting probe equilibria with opposite power signs and a regular saddle. The chemical potentials at all three states are prescribed exactly. No assertion of equal hot heat is made here.

Use $(T_H,\mu_H)=(2,-8)$ and $(T_C,\mu_C)=(1/2,8)$. The total count is six internal intervals, eight pinning intervals and one direct interval. With $\epsilon=10^{-70}$, all indicated $Q_H/\epsilon$ lie between $4351552.21$ and $4351552.22$. The temperatures and powers in this table are rounded.

| Type | $\mu_A$ | $\mu_B$ | $T_A$ | $T_B$ | $P/\epsilon$ |
|:--|--:|--:|--:|--:|--:|
| Sink | $-6.75$ | $-7.25$ | 0.859452 | 0.698000 | $0.00003589124$ |
| Saddle | $0.25$ | $-0.25$ | 1.005300 | 0.989715 | $-0.00001813433$ |
| Sink | $7.25$ | $6.75$ | 1.151148 | 1.281427 | $-0.00004751277$ |

The output scale and bandwidths are extremely small. The example tests simultaneous solvability and stability. It offers no fabrication tolerance or useful power guarantee.

## 1. Exact device definition

Set $s=1$, $E_0=0$, $a=1/4$, $q_j=1$, $t_j=M_j\in\{-7,0,7\}$ in increasing order and $\sigma=(-3/5,3/5,-3/5)$. Use equation (1) of [the Gaussian proof](compact.md) to specify six centers $z_l$ and six positive interpolation weights. They are the joint root isolated by the first contraction below. The centers are approximately
$$
                    \pm 1.701034,\quad \pm 6.046340,\quad \pm 8.563409 .
$$
The interpolation weights on the respective pairs are about $18.833851$, $14.154553$, $14.414596$. In the physical device use these same centers and solve anew for the six normalized widths $w_l$ of the internal $AB$ intervals. Each such interval is centered at $z_l$ and has length $\epsilon w_l$.

Set $N=24$, $h=10^{-3}$, $R_A=-2N$, $R_B=-N$, $d_A=-4$ and $d_B=7/2+3a/(4N)$. Use $F(x)=1/(1+e^x)$ and $g=F(1-F)$. For probe $i$ and each sign, let
$$
  E=R_i\pm Nh,\qquad
  M=\frac1{2h^2Ng(R_i)},\qquad
  p=\frac{F(R_i\pm Nd_i h)-f_C(E)}{f_H(E)-f_C(E)} .
$$
At each such $E$ center an interval of length $\epsilon M$. Its left fraction $p$ swaps the probe with $H$, and the remainder swaps it with $C$. The checker verifies $0<p<1$. The direct $HC$ interval is centered at 16 and has length
$$
             \epsilon\,\frac{83673.220321}{f_H(16)-f_C(16)} .
$$
The disjointness test covers the two adjacent pieces at each pin as one union. Endpoints can be assigned by half-open intervals.

Impose $\mu_{A,j}=M_j+a$, $\mu_{B,j}=M_j-a$. The second contraction fixes the six inverse temperatures and the six common internal widths by the twelve balance equations. For each probe $i$ and state $j$ use moments $1,(E-R_i)/N$, dividing currents by $\epsilon$. This is an invertible recombination of particle and energy balances. In center order as printed by the checker, positive centers first, the final $w_l$ are approximately
$$
       16.988678,\quad 11.255861,\quad 16.006589,\quad
       21.143485,\quad 4.057805,\quad100.539599 .
$$
The exact device uses the isolated roots. Rounding can spoil the balances.

## 2. Replay and derivatives

Run [six_nodes.py](six_nodes.py) under standard Python 3 with assertions enabled. The [transcript](six_nodes.txt) gives enclosures. The checker uses outward integer arithmetic with denominator $10^{120}$. It reduces exponent arguments by $128$, uses the Taylor polynomial through degree $80$ on $[-1,1]$ with remainder at most $3/81!$, then squares seven times. A Machin identity and alternating arctangent bounds enclose $\pi$ for the storage law.

For each twelve-variable map $\Phi$, the script finds a rational center $y$ by rounded Newton steps and encloses $A=\Phi'(y)^{-1}$ by interval elimination. On the respective closed maximum-norm boxes of radius $r=10^{-60},10^{-28}$ it checks
$$
 \|A\Phi(y)\|_\infty<r/10,\qquad
 \sup_x\|I-A\Phi'(x)\|_\infty<10^{-6}.
$$
The fixed-inverse iteration thus contracts each box into itself. The second check encloses the entire first box for the centers. The outputs of both solves are exact existence and local uniqueness in their boxes. The first check also verifies invertibility of the six weight columns on the $X,zX$ rows. The second verifies the six physical width columns on all $A$ balances at fixed states. Their interval inverse defects are respectively below $10^{-25}$ and $10^{-18}$.

For the physical calculation the verifier encloses the full integrand range on each band. Its normalized integral is the normalized width times an average in that range. This includes finite widths without a small-width extrapolation. For a moving internal width $w_l$ the derivative after normalization is the average of the two endpoint integrands, enclosed by the same range. At fixed chemical potential the inverse-temperature derivative of $f_i$ is $-(E-\mu_i)f_i(1-f_i)$.

The stability calculation instead holds all bands fixed and frees the affine logit coefficients. With physical moments $1,E$ the checker forms the full negative probe Jacobian $L$ divided by $\epsilon$. On a contact $i,k$ the row-block derivative uses the outer product of $(1,E)$ with itself multiplied by $f_i(1-f_i)$ on its own probe column and $-f_k(1-f_k)$ on the other probe column if present. For the two sinks it verifies all four leading principal minors of the symmetric part are positive. For the saddle it checks four sign changes of $\det(L-\lambda G)$ on disjoint open intervals, one negative and three positive. Here $G$ is either the identity or the block diagonal flat inventory metric with probe blocks
$$
 T_i\begin{pmatrix}1&\mu_i\\\mu_i&\mu_i^2+\pi^2T_i^2/3\end{pmatrix}.
$$
The dynamical eigenvalues are $-\epsilon\lambda$, proving the stated classifications. Finally the full hot currents include the direct swap, with $P=16 I_H$ and $Q_H$ the moment in $E+8$.
