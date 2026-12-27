# A reconstruction certificate for all 18-site binary cells

**Model and scope.** This is a finite, exact arithmetic experiment in the marked, second-neighbor model of the accompanying note. The input examples are the twelve words of the six original nearest-neighbor ambiguity pairs. Adding the marker and second-neighbor coupling changes the experiment. The exercise is a test of reconstruction from synthetic measurements and says nothing about achievable laboratory precision.

**Result.** A fixed design of 551 scalar spectral readings per word recovers **every binary 18-site profile** up to reflection about the marked site. The claim follows from the two full-rank matrices and the recovery argument below. On the twelve challenge inputs, all twelve reconstructions passed, with seven in the supplied orientation and five reflected. The design uses only the period. The solver receives a scalar measurement callback and never consults the challenge list or enumerates possible words.

## Reproduction

Run **python3 -B fast.py --basis --direct** from this directory using Python 3.10 or later. Only the standard library is needed. The expected output is in fast.txt. Running without the flags skips the independent checks. Supply one or more binary strings of equal length to change the input. The certified settings below apply specifically to length 18.

- The basis check uses every one-site and every two-site input to verify all homogeneous linear and quadratic response coefficients independently by interpolation of transfer determinants. This gives $28(18+\binom{18}{2})=4,788$ checks.
- The direct check independently compares the fourth-order transfer calculation with fraction-free determinants of the full periodic or antiperiodic matrices for all $12\cdot551=6,612$ challenge observations.

## The measurements

Let $n=18$, $q=1$ and let $h$ in the code denote the Bloch multiplier $\pm1$. In the main note the argument to $F$ is $2h$. Each reading is the product of $\omega_l^2-1$ over all $n$ bands, equivalently the scaled determinant divided by the scaled mass product. For integers $m,k\in[n,2n]$, $r\in\{0,1,2\}$ and $j=0,\ldots,n$, use

$$
M_i=\frac{m+ju_i+n\mathbf1_{i=0}}{n},
\qquad K_i=\frac{k+rj(u_i+u_{i+1})}{n}.
$$

The marker stays in place throughout. Integer mass and stiffness arguments in the code are scaled by $n$. Round each scalar to 246 fractional bits, then use continued fractions to recover it. In particular the reduced denominator is at most $D=(6n)^n$, and $2^{-247}<1/(4D^2)$. The forward model uses exact matrix identities before rounding the **product**. No individual noisy eigenvalue measurements are simulated.

The first 19 readings have $m=n$, $j=1$, $r=0$, $h=-1$ and all 19 values of $k$. The leading coefficient in $k$ of the scaled determinant is the determinant 4 of the unit antiperiodic nearest-neighbor Laplacian. Finite differences recover the scaled mass product $B$. If $s$ is the count of ones away from the marker and $c=u_0$, then

$$
B=(n+1)^s n^{n-1-s}(2n+c).
$$

Divide out powers of $n+1=19$ to obtain $s$ and then $c$. This determines the mass product for every setting as $(m+j)^s m^{n-1-s}(m+n+jc)$. The solver can now convert each normalized reading into an integer determinant.

The remaining 532 readings use the 28 fixed quadruples $(m,k,r,h)$ in **SETTINGS_18**, each at the same 19 values of $j$. Interpolate the linear and quadratic coefficients in $j$ of the degree-at-most-18 determinant. After recovering the exact integer determinant, all following steps work in the prime field modulo $p=2^{31}-1$. The interpolation nodes are distinct in this field.

## Coefficient construction

For each fixed quadruple the scaled matrix is $A+jU$, where $A$ is its zero-contrast matrix and $U=\sum_i u_i U_i$. In terms of the signed nearest bond vectors $d_i=e_i-e_{i+1}$ with $e_n=h e_0$,

$$
U_i=-e_i e_i^\top+r(d_{i-1}d_{i-1}^\top+d_i d_i^\top).
$$

The preceding bond for $i=0$ uses $d_{n-1}$, with sign irrelevant to the outer product. The selected $A$ are invertible modulo $p$. Set $L_i=A^{-1}U_i$. The first two coefficients are $\ell^\top u$ and $u^\top Q u$ with

$$
\ell_i=\det(A)\operatorname{tr}(L_i),\qquad
Q_{it}=\frac{\det A}{2}\left(\operatorname{tr}(L_i)\operatorname{tr}(L_t)-\operatorname{tr}(L_iL_t)\right).
$$

These are the first two elementary-symmetric coefficients of the determinant. The program evaluates the traces using signed rank-one terms. It verifies invariance of $\ell,Q$ under reflection.

## Compressed reconstruction

Write $a_i=(u_i+u_{-i})/2$ and $b_i=(u_i-u_{-i})/2$. The linear coefficients determine the ten independent entries $a_0,\ldots,a_9$ using a $10\times10$ minor with determinant **1949547283 modulo p**. The odd entries $b_0,b_9$ vanish. Binary labels imply $b_i^2=a_i-a_i^2$.

Reflection eliminates cross terms between the even and odd parts of $u^\top Q u$. Subtract $a^\top Q a$ and the known diagonal part of the odd quadratic form. The remaining 28 unknowns are $b_i b_l$ for $1\le i<l\le8$. Their coefficients are

$$
2(Q_{il}-Q_{-i,l}-Q_{i,-l}+Q_{-i,-l}).
$$

The determinant of the resulting $28\times28$ matrix is **1529244349 modulo p**. These nonzero values certify both ranks directly. Select the first index with nonzero $b_i^2$ and fix $b_i=1/2$. All remaining $b_l$ follow from the cross products. The other possible sign reverses the entire profile. If there is no such index the profile is already even. Binary values remain distinct in this field, and the solver checks all recovered labels, products and response coefficients.

The use of the finite field avoids rounding during elimination. The certificate applies uniformly over the binary input space because both matrices are fixed before the measurements are taken. The observation count is sufficient. Optimality of that count and stability under uncertain parameters remain open here.
