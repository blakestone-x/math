# Changing the sign of the peak response with contact resistance

**27 December 2026 · Research draft with rational certificates.** This extends the [imperfect bond calculation](../README.md) for the [rectangular bridge](../../README.md). The new certificates use trial temperatures that can jump, and optimize the trial flux including the contact cost. They resolve a continuous range of common contact resistances, allow controlled spatial mismatch and locate a change in sign. The proofs concern linear conduction with uniform generation, the stated constant bulk conductivities and insulated broad faces. No measurements, formal verification or priority claim are implied.

[All-resistance mean and large-resistance limit](extreme.md) · [Arbitrary contact variation](../sweep/README.md)

## Results

Use the $32\times16$ rectangle with conductivity 200 on $x<3,\ y<14$ and $x>4,\ y>1$, conductivity 6 on $x>4,\ y<1$, and 1 elsewhere. In the modified specimen change just $3<x<4,\ 10<y<13$ from 1 to 200. Impose contact resistance $r$ at every join between **unlike** materials, with continuous temperature wherever the material is the same. Thus the change can also create or remove contacts. The heat generation is one throughout. The bottom is held at zero or obeys $k\partial_\nu u+10u=0$, while the other edges are insulated. These conditions apply to either plate, including its uniform extrusion. Denote the original and modified peak rises by $M_0,M_1$.

At the illustrative physical scale each unit of $r$ is $10^{-3}$ m² K/W. The upper end $r=0.007$ of the first comparison corresponds to $7\times10^{-6}$ m² K/W.

**Every uniform resistance from 0 through 0.007.** Each specimen may independently choose its own $r$ anywhere in this full interval. Even the largest upper bound for the original peak is below the smallest lower bound for the modified peak.

| Bottom | Original peak | Modified peak | Guaranteed increase |
|---|---:|---:|---:|
| Fixed | $<3.335$ | $>3.891$ | More than $1/6$ of the original peak |
| Exchange 10 | $<5.358$ | $>5.973$ | More than 11.47% |

**Spatial mismatch around each nominal resistance.** Allow each positive nominal $r$ to vary pointwise by up to the displayed fraction across and along the joins, independently between samples. Nominal zero means perfect bonds. Variations must be independent of depth. This model does not allow completely unrelated resistances from 0 to 0.007 at different joins of the same specimen.

| Maximum deviation | Fixed bottom gain | Exchange 10 gain |
|---|---:|---:|
| 0.5% | $>10\%$ | $>5.8\%$ |
| 1% | $>3.9\%$ | $>0.5\%$ |

**Reversal at higher uniform resistance.** Now take one common $r$ for both samples and all their unlike-material joins. The bridge makes the peak **lower** at some larger resistances. A zero of $M_1(r)-M_0(r)$ lies in $(0.158,0.169)$ for a fixed bottom and in $(0.452,0.475)$ for exchange 10. These are existence brackets. Neither uniqueness of the crossing nor monotonicity of the peak difference has been established.

| Bottom | Common $r$ | Original peak | Modified peak |
|---|---:|---:|---:|
| Fixed | 0.158 | $<5.138$ | $>5.143$ |
| Fixed | 0.169 | $>5.261$ | $<5.257$ |
| Fixed | 0.25 | $>6.290$ | $<5.946$ |
| Exchange 10 | 0.452 | $<10.563$ | $>10.567$ |
| Exchange 10 | 0.475 | $>10.825$ | $<10.819$ |
| Exchange 10 | 0.60 | $>12.371$ | $<12.062$ |

Thus at the last resistance in each group the peak falls by more than 5.4% and 2.4% respectively. For this test the comparison varies only the contact model and the presence of the bridge. At nonzero resistance the interface network matters in addition to the bulk conductivities.

## 1. A certificate with two independently optimized fields

Write $\Gamma$ for the material joins, and $E_r$ for the energy from the [piecewise estimate](../peak.md), with its jump cost $\int_\Gamma [u]^2/r$. Denote its bilinear form by $A_r$. Use a trial temperature $U$ continuous within each material, with separate traces at unlike joins, and zero on the bottom when it is held at zero. When $r=0$, require $U$ continuous everywhere. Use a continuous stream function $W$ vanishing on the left, right and top edges. Then the flux

$$
 q=(W_y,y-16-W_x)
$$

has divergence one, continuous normal component at interior edges and zero outgoing flux on the three insulated sides. Define

$$
 J=\int_\Gamma [U]^2,\quad C=\int_\Gamma |q\cdot n|^2,\quad
 D=\int |q|^2/k+\int_{\rm bottom}|q\cdot n|^2/10 ,
$$

$$
 B=\int k|\nabla U|^2+10\int_{\rm bottom} U^2-2\int U+D .
$$

Omit both bottom terms for fixed-temperature cooling. The bulk gradients here are piecewise. With $\delta^2=B+J/r+rC$, one has

$$
 E_r(u-U)\le\delta^2.
$$

At $r=0$ drop $J/r$ and require $J=0$. To verify the estimate, the exact heat integral is the maximum of $2\int v-E_r(v)$ over admissible temperatures. Evaluating at $U$ loses precisely $E_r(u-U)$. Integrating $v\,\mathrm{div}\,q$ by parts in each material and completing the square in each jump, gradient and boundary trace bounds the maximum by $D+rC$. Both the jump and the contact flux terms are essential to this argument.

The computation minimizes the primal and dual trial energies separately in piecewise tensor Bernstein spaces of degree six. It rounds every coefficient to a multiple of $10^{-10}$. The checker confirms the traces, material layout, total join lengths, and the integrated inequalities by rational arithmetic. The bulk integral uses the [original Gram matrices](../../README.md). On a join of length $d$ with normal flux up to sign $v-W'$ for constant $v$, the extra flux integral is $dv^2-2v(W(d)-W(0))+\int |W'|^2$. The jump integral is a Bernstein mass form on the edge. The fixed geometry uses only rectangles aligned with the computational cells.


## 2. Pointwise bounds and a whole interval from four pairs of fields

For contact resistances bounded by $R$, the [piecewise proof](../peak.md) applies with the following constants, retaining $R$ instead of the small numerical bound at the end of that proof.

$$
 c_D(R)=\sqrt{9+122R},\qquad
 c_{10}(R)=\sqrt{2+3R/4}+\sqrt{8+122R}.
$$

Indeed the join lengths are 61 and 57. In the dyadic level-set proof the jump contribution to the squared sum of constants is at most $2R\cdot61$. The vertical-line estimate counts at most three horizontal crossings. All finite positive caps are allowed in these steps. With $c$ at least the appropriate constant and $P$ a patch of area greater than $1/512$,

$$
 \inf_P U-c\delta\le M\le\sup U+c\delta+1/512 .
$$

The largest Bernstein coefficient bounds $\sup U$. Lower bounds use exact Bernstein subdivision on the top-left square of side $1/16$ for the modified plate, or a rectangle of width $12/16$ and height $1/16$ at the top right in the original plate at the higher resistances. The certificate bounds $\inf_P U$ by the smallest restricted coefficient.

For the interval calculation the trial meshes are fixed within each geometry and cooling model. Construct trial pairs at

$$
 r=0,\quad 0.000875,\quad 0.0035,\quad 0.007 .
$$

On each successive segment take $r=(1-t)r_0+t r_1$, $0\le t\le1$, and blend both trial fields linearly with the same $t$. The bulk quantity $B$ and both interface integrals $J,C$ are quadratic in $t$. For each quantity $Z$ we compute

$$
 Z(t)=(1-t)Z(0)+t Z(1)-t(1-t)Z_{\rm diff}.
$$

The last term uses the difference of the fields, with source zero, hence flux $(\partial_y\Delta W,-\partial_x\Delta W)$ where $\Delta W=W_1-W_0$. The interpolation is in the fields. The true solution need not vary linearly.

For the original plate let $V(t)$ interpolate the endpoint values of the claimed upper bound minus $1/512$ and minus the largest coefficient. For the modified plate let it interpolate the smallest restricted coefficient minus the claimed lower bound. In either case both endpoint margins are strictly positive. These margins remain valid at intermediate $t$ because every coefficient is affine in $t$. It suffices to prove

$$
 r V(t)^2 - c^2\big(rB(t)+J(t)+r^2 C(t)\big)>0
$$

where $r>0$. Here $c=3.15$ or $4.4$ even up to $R=0.00707$. The expression is a polynomial of degree at most four. The checker recovers its exact degree-four Bernstein representation from five rational values by Lagrange interpolation. Recursive midpoint subdivision and positive coefficients prove positivity. A zero leftmost coefficient is allowed since the expression has a factor $r$ at the perfect-bond endpoint, which is checked directly. A second polynomial check proves $\delta<0.018$ throughout. Also $J/r\le6.56^2$ by the knot checks and convexity of $J$ on each segment. This procedure controls the continuum of resistances without a sampling assumption.

For the isolated higher resistances the fields are computed separately. The constants used for the two fixed-bottom bracket endpoints and $r=0.25$ are respectively 5.45 and 6.3. For the two exchange bracket endpoints and $r=0.6$ they are 9.66 and 10.6. The script checks their validity by squaring rational inequalities.

## 3. Deviations that can vary from join to join

Let $\tilde r$ be any field on the joins satisfying $|\tilde r/r-1|\le e$ for positive nominal $r$, where $e\le0.01$. Use the same interpolated trial temperature $U$. Testing the perturbed residual against a field $v$ gives

$$
 |A_{\tilde r}(\tilde u-U,v)|
 \le \delta\sqrt{E_r(v)}
 +\left|\int_\Gamma (1/r-1/\tilde r)[U][v]\right|.
$$

Since $E_r(v)\le(1+e)E_{\tilde r}(v)$ and $|1/r-1/\tilde r|\sqrt{r\tilde r}\le e/\sqrt{1-e}$, the square root of the new error energy is at most

$$
 \sqrt{1+e}\,\delta + \frac{e}{\sqrt{1-e}}\sqrt{J/r}.
$$

The increase over the old error bound is at most $0.018e/2 + 6.56e/0.994$. Adding $c$ times this amount to the original upper bound and subtracting it from the modified lower bound proves the mismatch table. The actual cap is at most $0.00707$.

## 4. Why the bracket endpoints force an equality

For $r$ tending to a positive $r_*$ in a fixed geometry, the preceding residual argument with the exact solution at $r_*$ as trial implies energy convergence. The vertical-line estimate implies $L^2$ convergence. This gives lower semicontinuity of the essential supremum. For the reverse direction, fix any $\epsilon>0$. The area above $M(r_*)+\epsilon$ tends to zero by Chebyshev. Once that area is below $1/2$, the last iteration of the [piecewise proof](../peak.md) bounds the remaining height by that area. It uses the equation for the true solution, with nonnegative contact terms, independently of $r$. Taking the upper limit and then sending $\epsilon$ to zero proves continuity at every positive resistance. The sign changes therefore force a zero in each reported open interval. This argument does not extend the isolated sign checks to all larger or smaller resistances.


## 5. Reproduction, status and limits

With Python, NumPy and SciPy run **OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python3 -B prove.py** from this directory. Keep assertions enabled. The [driver](prove.py) builds the [trial fields](solve.py), applies [rational integration](certify.py), checks the endpoint and interval bounds, and produces the [recorded output](checks.txt). In that output $P_0$ is the original primal lower bound for the temperature **integral**, $D_1$ is the modified upper bound **including the contact term** $D+rC$, and $C_1$ is the modified flux cost $C$. Divide by 512 for means. These auxiliary numbers are distinct from peak bounds.

For parallel execution pass two arguments to the driver. They are the modification flag (0 or 1) and bottom code (0 for fixed, 10 for exchange). The four independent commands with argument pairs $(0,0),(1,0),(0,10),(1,10)$ took about 46 seconds in parallel and about 143 seconds of summed CPU time in the test environment. Runtime depends on sparse solver and hardware. Concatenating their outputs in that order gives the posted log.

There are 28 trial pairs. Mesh knots near the corners use three grading levels at ratio four for the resistance interval and the two largest sample points, and five levels at ratio five for the tighter brackets. The verifier uses the actual rational values of the generated mesh coordinates, including any floating-point rounding. Numerical solves propose fields only. A failed inequality on another platform calls for examination of the candidate, not relaxation of a bound.

The argument uses the complementary energy, slicing and coarea estimates in the linked plate proofs. This is a computer-assisted draft for a specified model. No claim of optimality, complete transition diagram, broad-face cooling tolerance in these particular bounds, or experimental confirmation is made. A next question is whether a single crossing is forced in either common-resistance experiment.

