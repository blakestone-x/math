# Searching beyond the one-pole elastic optimum

The [proof](elastic.md) treats a global elastic optimization and two explicit probed examples. This note describes an exploratory search for a better probed design. None of these runs gives an upper bound. The [script](search.py) and [archived run](search.txt) include the input ranges, seeds and full best parameter vectors.

## Numerical results

Use the same two leads, two possible probes, one mode per terminal and no heat links. Maximize gross power enforcing a heat cap of 1.520925068455 in floating point. The table gives the best accepted run of each family.

| Family | Accepted runs | Power |
|:--|---:|---:|
| Direct harmonic | 16 of 16 | 0.21799282 |
| Reciprocal switch | 12 of 16 | 0.24562456 |
| Reciprocal four-port, rank two | 5 of 6 | 0.24562456 |
| Reciprocal four-port, rank one | 5 of 6 | 0.21799282 |
| Reciprocal four-port, rank three | 6 of 6 | 0.21799282 |
| Harmonics with probability constraints only | 1 of 16 | 0.24651895 |

The last family relaxes amplitude constraints. A solution of its inequalities need not correspond to a unitary matrix. Only one run reached the stopping requirements in that family. The heat constraint is active to solver precision on several rows, sometimes with a small positive numerical violation. The [certified witnesses](witness.py) use adjusted parameters with strict heat slack and independent equilibrium checks.

## Parameterization

Put $x=E-2v$, $u=a-2v$, $z=(x-u-ib)/(x-u+ib)$. The first seven parameters are $(v,u,b,a_A,b_A,a_B,b_B)$ for logits $a_i+b_i x$. The last four are unused for the direct harmonic. That row adds a phase $\phi$, mean and modulation for the transmission $m+\rho\Re(e^{-i\phi}z)$. The switch adds only the phase and uses mean and modulation both one half.

For the general reciprocal four-port use
$$
 S=V\operatorname{diag}(zI_r,I_{4-r})V^{\mathsf T},
 \qquad V=(I+iW)(I-iW)^{-1}V_0 ,
$$
$$
 V_0=\frac12
 \begin{pmatrix}
 1&1&1&1\\1&-1&-1&1\\1&1&-1&-1\\1&-1&1&-1
 \end{pmatrix}
 \operatorname{diag}(q,iq,1,i),\qquad q=e^{-i\phi/2}.
$$
The row order is $H,A,B,C$. After $\phi$, read sixteen real numbers in row order into a four-by-four array. Take the lower triangle as the real lower triangle of Hermitian $W$ and the strict upper triangle transposed as the imaginary strict lower triangle. At $W=0,\ r=2$ this gives the switch. For rank three the combination of conjugation and rank reversal preserves real-axis probabilities, giving the same underlying problem as rank one. The trials use both ranks as a cross-check. The parametrization follows from [the two-pole paper](../2026-12-19-two-poles/paper.md), Section 5.

For the relaxation, each of the six unordered edges in lexicographic order has three parameters for the coefficients of $(1,\Re z,\Im z)$. Include the four diagonal probabilities obtained by subtracting the off-diagonal row sums from one. Each triple must have first coefficient at least the Euclidean norm of the other two. The optimization uses a smoothed norm with $10^{-18}$ added under the square root.

## Fast evaluation and acceptance

Let $T_i=1/b_i$, $d_i=-a_i T_i$, $e_i=d_i^2/2+\pi^2T_i^2/6$. Write
$$
 R_i+i L_i=\log T_i+
       \psi\left(\tfrac12+\frac{b+i(u-d_i)}{2\pi T_i}\right).
$$
Here $\psi$ is the digamma function. The first-harmonic current basis is
$$
 N_i=(d_i,\ d_i+2bL_i,\ -2bR_i),
$$
$$
 H_i=(e_i,\ e_i+2b(u L_i-bR_i),\
                          -2b(d_i+bL_i+uR_i)).
$$
Take the dot product of an edge triple with the difference of two $N_i$ for particle flow, and with the difference of two $H_i$ for energy flow measured from $2v$. The formulas follow from Section 3 of [the elastic proof](elastic.md) and polynomial division. Only differences are used.

The script runs SciPy's SLSQP solver from the archived switch seed and deterministic random starts. Accept a solver success if the largest absolute probe residual, heat violation or negative cone slack is at most $2\cdot10^{-8}$. Each family's best point is also integrated on the real line by adaptive quadrature of the original probability and Fermi differences. No certified error bound is assigned to this numerical comparison. The relaxation uses at most 600 optimizer iterations and each other run at most 320. Box constraints on states, poles and matrix coordinates limit the search. A different seed or version may change the outcome.

The best switch sits in the excluded region $b\ge1.96,\ 0<v\le1.089$ of the [temperature test](pressure.md). The best relaxed design lies within $|a|/b\le2.03,\ 0<v\le1.10$ of the logit test. Thus all configurations at their respective pole and bias values, even with other reciprocal mixing, are ruled out as ways to exceed the unrestricted direct benchmark of 0.31634671 at the reference heat cap. These exclusions do not rule out a different optimum elsewhere.
