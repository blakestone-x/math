# Smooth, passive four-port realizations

This section gives **fixed** rational inner scattering matrices with two locally exponentially stable equilibria and another equilibrium with one unstable direction. The probabilities are reciprocal. Use the full-line, flat-density inventory law and terminal order $A,B,H,C$ of [the band construction](roots.md). No interaction, explicit time dependence, separate feedback element or state dependence of the scatterer is needed. The nonlinear equations arise from the two Fermi occupations at the probes.

## 1. Scattering data

Take $s=10^{-12}$. For a row $(x_j,w_{jA},w_{jB},w_{jH},w_{jC})$ let
$$
 D=\operatorname{diag}(x_j),\qquad
 V_{ji}=\sqrt{s w_{ji}/(2\pi)},\quad M=D-iVV^\top,\qquad
 S(z)=I-2iV^\top(zI-M)^{-1}V .
$$
The square roots are nonnegative. All decimal entries below are exact. The scale $s$ is distinct from the band widths used in the earlier construction.

**Seven resonances.** Use $(T_H,\mu_H)=(2,3)$ and $(T_C,\mu_C)=(1,11)$.

| $x$ | $A$ | $B$ | $H$ | $C$ |
|---:|---:|---:|---:|---:|
| $-.04$ | 166033 | 0 | 4932 | 161101 |
| $.04$ | 174110 | 0 | 1935 | 172175 |
| $.96$ | 0 | 3511 | 211 | 3300 |
| $1.04$ | 0 | 2423 | 1614 | 809 |
| 4 | 12.243 | 12.243 | 0 | 0 |
| 8 | 1.910 | 1.910 | 0 | 0 |
| 20 | 0 | 0 | 37247000 | 37247000 |

**Six resonances.** Use $(T_H,\mu_H)=(4,7)$ and $(T_C,\mu_C)=(1,6.5)$. Drop the last row. Keep the rows at 4 and 8 and replace the first four by

| $x$ | $A$ | $B$ | $H$ | $C$ |
|---:|---:|---:|---:|---:|
| $-.04$ | 166032.828 | 0 | 4459.650 | 161573.178 |
| $.04$ | 174109.843 | 0 | 607.017 | 173502.826 |
| $.96$ | 0 | 3510.836 | 238.513 | 3272.323 |
| $1.04$ | 0 | 2423.899 | 2394.958 | 28.941 |

The matrix is symmetric. The eigenvalues of $M$ have negative imaginary part. Indeed the imaginary part of the Rayleigh quotient is $-\|V^\top u\|^2/\|u\|^2$. Equality at an eigenvector would make it a coordinate vector of the simple diagonal $D$, impossible since each row of $V$ is nonzero. On the upper half-plane the equivalent formula $S=(I-iK)(I+iK)^{-1}$ uses $K=V^\top(zI-D)^{-1}V$ with negative semidefinite imaginary part. Comparing squared norms gives contractivity, with equality on the real line by continuity. The determinant is $\det(zI-\bar M)/\det(zI-M)$ by the matrix determinant lemma. These are the exact determinant degrees and the poles are simple by the separation verified below.

A single isolated row with probe weight $p+q$ and lead weights $p,q$ explains the prescription. For off-diagonal $i,j$ its integrated transmission divided by $s$ is $2w_iw_j/\sum w$. Thus it gives probe contacts $p,q$ and an extra direct lead contact $pq/(p+q)$. Retaining this last contribution is essential for the power. At finite widths different rows also interfere. The certificate uses the entire coherent matrix.

## 2. Results

Values below are rounded. The [exact enclosures](rational.txt) use $I_H/s,Q_H/s$. The scaled powers are obtained by multiplying the scaled particle currents by $8$ or $-1/2$ respectively.

| Degree | State | $T_A$ | $T_B$ | $P/s$ | $Q_H/s$ |
|--:|:--|--:|--:|--:|--:|
| 7 | Stable | 1.939 | 1.860 | $-6.563$ | 59042.31 |
| 7 | Saddle | 1.406 | 1.447 | $-1.951$ | 59041.28 |
| 7 | Stable | 1.029 | 1.040 | $6.893$ | 59039.25 |
| 6 | Stable | 1.898 | 1.839 | $876.273$ | 11998.83 |
| 6 | Saddle | 1.433 | 1.475 | $875.878$ | 11994.23 |
| 6 | Stable | 1.022 | 1.032 | $874.955$ | 11983.41 |

At degree seven even the **sign** of output depends on the state. Here both probe temperatures and potentials lie strictly between the respective lead values. At degree six both stable states generate power, with efficiencies about 7.30%. In this second example the probe chemical potentials need not lie in the lead interval. The heat is evaluated separately for each state. Determinant degree is a sufficiency result. We make no minimality claim.

## 3. Certifying simple poles and residues

For the $r$th eigenvalue normalize the right eigenvector by $u_r=1$. Write $g=\min_{j\ne r}|x_j-x_r|$ minimized over all $r$, $\eta=\|M-D\|_\infty$. The [checker](rational.py) verifies $\eta<g/20$. On the complex unit polydisk in the other components use
$$
 z=(Mu)_r,\qquad
 u'_j=\frac{\sum_{i\ne j}M_{ji}u_i}{z-M_{jj}},\qquad j\ne r.
$$
Every denominator has modulus at least $g-2\eta$. The map preserves the polydisk and is Lipschitz with constant at most $a+a^2<1/2$ for $a=\eta/(g-2\eta)$. Thus each rounded approximate vector in the domain gives a rigorous enclosure by taking twice the maximum residual as radius. The eigenvalues lie in disjoint disks, one at each site. Interval square roots use integer square roots with outward rounding.

Distinct eigenvectors of the complex symmetric $M$ are orthogonal for transpose pairing. Since they form a basis, $u^\top u\ne0$. At the resulting lower pole $z$ the residue of the scattering amplitude and the scaled probability residue are
$$
 B_z=-2i(V^\top u)(V^\top u)^\top/(u^\top u),\qquad
 A_z=s^{-1}B_z\odot\overline{S(\bar z)} ,
$$
with $\odot$ denoting entrywise product. No conjugation enters the eigenprojection. On real $E$ the probabilities equal $I+2s\Re\sum_z A_z/(E-z)$. Each $A_z$ kills constants by the row-sum identity.

## 4. Current and stability checks

Use the [residue identity and Euler–Maclaurin estimates](../2026-12-19-nine-poles/residues.md) with no shift of the energy origin. Write the occupation logits as $a_i+b_iE$ and set
$$
   m_i=-a_i/b_i,\qquad
   L_i(z)=\psi(1/2+i_{\rm imag}(a_i+b_i z)/(2\pi))-\log b_i .
$$
The two full terminal vectors of outgoing currents divided by $s$ are
$$
  -2\Re\sum_z A_z L(z),\qquad
  -2\Re\sum_z A_z(m+z L(z)).
$$
The code differentiates these formulas directly. At $b_i=1/4$ it uses $\log b_i=\log(4b_i)-2\log2$. It imports the existing [integer interval implementation](../2026-12-19-nine-poles/exact.py).

Let $Y$ denote the four probe residuals divided by $s$, in the coordinates of the band example. For each candidate center $y$, interval elimination encloses $A=Y'(y)^{-1}$. On the maximum-norm box of radius $r=10^{-17}$ the code verifies
$$
     \|AY(y)\|_\infty<r/3,\qquad
     \sup_{\|t-y\|_\infty\le r}\|I-AY'(t)\|_\infty<1/2.
$$
Hence $t\mapsto t-AY(t)$ contracts the box into itself. It gives one regular root per box, without excluding others elsewhere. With the flat storage metric $G$ from the band example, the same [quartic sign check](roots.py) isolates four real simple roots of $\det(-Y'-\lambda G)$ over each box. The dynamical eigenvalues are $-s\lambda$. The proof concerns local exponential attraction. The small scale implies long relaxation times.

The optional [real-axis replay](mesh.py) inverts $I+iK$ at each node and integrates the probability currents without computing complex poles. It uses 24 and 40 Gauss points per panel, doubling distances from each center starting at the row's squared coupling norm, with panels ending halfway to neighboring centers or at the exterior truncation points $\pm160$. The [numerical record](mesh.txt) lists the four logit parameters and both scaled lead observables, ordered as above. The two orders agree to within $10^{-6}$ in those coordinates. This check is independent of the analytic continuation and supplies no error bound on quadrature.
