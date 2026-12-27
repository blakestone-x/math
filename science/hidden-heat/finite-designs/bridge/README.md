# A rectangular plate whose peak rises by more than 20% when a thermal bridge is added

**27 December 2026 · Working proof with a rational computational certificate.** No assertion of experimental validation or historical priority. The finite material interfaces here are part of the model. They do not require fine spatial oscillations.

## 1. Geometry and result

Take the rectangle $\Omega=(0,32)\times(0,16)$ with the bottom at $y=0$. Solve

$$
 -\operatorname{div}(k\nabla u)=1
$$

with the bottom held at zero temperature and all other edges insulated. Use these scalar conductivities in the initial sample.

| Horizontal range | Lower region | Upper region |
|---|---|---|
| $0<x<3$ | 200 below $y=14$ | 1 above |
| $3<x<4$ | 1 throughout | 1 throughout |
| $4<x<32$ | 6 below $y=1$ | 200 above |

In the second sample change **only** $(3,4)\times(10,13)$ from 1 to 200. This replaces $3/512$ of the material by area. The left strip has a resistive cap and a conductive path to the cold edge. The wider right region has a resistive strip at its base. The bridge lets more heat from the wide region enter the narrow one.

[Layout and temperature contours](Plate.pdf) · [Plot source](diagram.py) · [Independent integration](independent.md) · [Robustness](robustness.md) · [Surface reading](window.md) · [Imperfect bonds](bonds/README.md) · [Two materials](../two-material/README.md). Red outlines show the changed patch. Cyan circles locate the largest cell averages in the independent finite-volume calculation at eight cells per unit. The two maps use the same temperature scale.

**Certified claim.** Write $M_0,M_1$ for the essential suprema and $A_0,A_1$ for the spatial averages of temperature rise before and after the change. Then

$$
 1.205<M_1/M_0<1.22,\qquad A_1/A_0<0.90 .
$$

This is a continuum statement. Extrusion to any positive thickness, with insulated broad faces and the same data across the thickness, gives an exact three-dimensional example by uniqueness. The base contact spans the full bottom. Conductivity is piecewise constant, interfaces are perfectly bonded and heating per volume is unchanged.

An illustrative rescaling uses one millimeter per length unit, conductivities $1,6,200$ in W/(m K) and $5\times 10^6$ W per cubic meter of generation. One dimensionless temperature unit then equals 5 K by the factor $q L^2/k_{\min}$. At 1 mm thickness the total power is 2.56 W. The certified lower bound on the peak increase exceeds 3.34 K for the ideal isothermal contact. These units illustrate the equations. No specific material, coolant or fabricated device was tested.

## 2. Transforming an energy certificate into peak bounds

A small energy error alone does not control a two-dimensional point value. We use level sets and the source equation. The argument also treats finite exchange $k\partial_\nu u+hu=0$ at the bottom with $h\ge1$. Write

$$
 E(f)=\int_\Omega k|\nabla f|^2+h\int_{y=0} f^2 .
$$

In the isothermal case omit the boundary term and impose zero trace at the bottom.

**Relative perimeter.** Any finite-perimeter subset of the rectangle of area $a\le128$ has relative perimeter at least $\sqrt{2a}$. Indeed if no positive-measure family of rows or columns is full up to null sets, the two directional variations dominate the measures of the two essential projections by slicing. Their product is at least $a$, and the perimeter dominates their Euclidean norm by the triangle inequality. If there are full rows but no full columns, almost every column contributes at least one, giving 32. The transpose gives 16 for full columns alone. If both occur, at most $a/16\le8$ units of width can have full columns and the remaining columns give at least 24. These arguments use only variations interior to the rectangle.

For a nonnegative Sobolev function $f$ with zero trace at the bottom one may instead count the bottom boundary in the perimeter. This gives the same bound up to area 512 by extending through the bottom by zero. Vertical slicing then counts every nonempty column, including full ones. If a positive measure of rows is full, this already gives 32. The coarea formula for positive levels of $f$ counts no extra bottom variation since the trace is zero.


**Halving argument.** Suppose $|\{f>s\}|\le a$ and $|\{f>t\}|\ge a/2$ with $s<t$, within the area range above. On the band $D=\{s<f<t\}$ the coarea formula and Cauchy–Schwarz give

$$
 (t-s)^2 a\le \left(\int_D|\nabla f|\right)^2
 \le |D|\int_D|\nabla f|^2\le \frac a2\int_D|\nabla f|^2 .
$$

Thus halving an area bound from $a$ to $a/2$ costs at most $\sqrt{\int_D|\nabla f|^2/2}$ in height. Precisely, choose the next level to be the smallest $t\ge s$ with $|\{f>t\}|\le a/2$. Apply the displayed estimate up to $t'<t$ and pass to the limit. This includes plateaus, with zero cost when $t=s$.

Let $U$ be an approximate temperature, and suppose $E(u-U)<\delta^2$. With $f=|u-U|$ under isothermal conditions, start at zero with area 512. Eighteen halvings cost at most $3\delta$ by Cauchy–Schwarz on the disjoint bands. Thus $|u-U|\le3\delta$ except possibly on area $1/512$.

Under finite exchange, integration along vertical lines gives $\|u-U\|_2^2\le256 E(u-U)$, since $|w(x,y)|^2\le2|w(x,0)|^2+2y\int_0^{16}|\partial_y w|^2$. Start at height $\sqrt 2\delta$ with area 128, then halve sixteen times. The total height is at most $(\sqrt 2+\sqrt 8)\delta<4.25\delta$.

Finally apply the same procedure to $f=u$ itself. Testing its weak equation by $\min((u-s)_+,t-s)$ gives $\int_D|\nabla u|^2\le (t-s)a$ because $k\ge1$ and any exchange term is nonnegative at positive levels. The increment is at most $a/2$, so the height needed to pass from area $a$ to the actual essential supremum is at most $a$ by the geometric series. Writing $c=3$ for isothermal cooling and $c=4.25$ for finite exchange, we have proved

$$
 \inf_P U-c\delta \le M\le \max U+c\delta+1/512
$$

for every measurable patch $P$ of area strictly greater than $1/512$.

## 3. Exact arithmetic check of the energy error

Seek continuous piecewise tensor Bernstein polynomials $U,W$ of degree six in each variable on a rectangular mesh containing every interface. For isothermal cooling set $U=0$ on the bottom. Set $W=0$ on the other three sides. Define the flux

$$
 q=(W_y,\ y-16-W_x).
$$

It has divergence one and continuous normal components across each interface by tangential differentiation of a common trace. It has zero normal flux on the insulated boundary. Let

$$
 B(q)=\int_\Omega |q|^2/k+h^{-1}\int_{y=0}(q\cdot\nu)^2,
$$

again omitting the last term under isothermal cooling. Integration by parts and completion of squares give

$$
 E(u-U)\le E(U)-2\int_\Omega U+B(q),\qquad
 2\int_\Omega U-E(U)\le\int_\Omega u\le B(q).
$$

Indeed $E(u)=\int u$, and $B(q)-E(u)$ equals the integral of $|q+k\nabla u|^2/k$ plus, for finite exchange, the integral of $(q\cdot\nu-hu)^2/h$ along the contact.

The script generates candidate coefficients for each model with two sparse solves, then rounds each Bernstein coefficient to an integer multiple of $10^{-10}$. All reported inequalities are checked from these rounded coefficients using rational arithmetic in [certificate.py](certificate.py). The sparse solves need not have a trusted error estimate. The checker uses the Gram entries for Bernstein polynomials of degree $p$,

$$
 G_{ij}=\frac{\binom pi\binom pj}{(2p+1)\binom{2p}{i+j}},
$$

and applies the degree-$p-1$ Gram matrix to the scaled forward differences for derivative energy. Each patch shares its edge coefficients with its neighbors. Positivity and partition of unity of the Bernstein basis bound $U$ by its extreme coefficients. Exact subdivision near the top corners supplies the local lower bounds.


## 4. What was checked

For ideal cooling $P$ before the change is $[11/4,47/16]\times[16-1/16,16]$. In the other cases use the top-left corner square $[0,1/16]\times[16-1/16,16]$. Both have area greater than $1/512$. In the next table all finite decimals are rational thresholds. The gradient-error bound is on the square root of the energy.

| Cooling | Sample | $\delta$ | Lower bound on $\inf_P U$ | Upper bound on $\max U$ | Bound on the true mean |
|---|---|---:|---:|---:|---|
| Zero wall temperature | Before | 0.002 | 3.249 | 3.254 | $>2.5275$ |
| Zero wall temperature | After | 0.003 | 3.940 | 3.943 | $<2.2704$ |
| Exchange $h=10$ | Before | 0.002 | 5.275 | 5.278 | $>4.2063$ |
| Exchange $h=10$ | After | 0.002 | 6.034 | 6.037 | $<4.1256$ |

In the first pair §2 gives $M_1>3.931$ and $M_0<41753/12800$. The opposite bounds give the claimed upper limit on the gain. For the second pair, the same material change **raises the peak by more than 13.9% and less than 15%, while lowering the mean by more than 1.9%**. Here the bottom condition is $k\partial_\nu u+10u=0$, an exterior reservoir at zero and a finite exchange coefficient. With the dimensions in §1 this corresponds to $10^4$ W/(m² K). The lower bound on the peak increase is then 3.68 K. Actual transfer coefficients, external losses and contact resistance require separate measurements.

## 5. Reproduction and scope

- Run **python3 -B verify.py** from this directory with Python 3.10 or later, NumPy and SciPy, keeping assertions enabled. The [recorded log](results.txt) is from this run. The generator uses graded meshes around interfaces. The fine mesh serves to certify the equations and adds no physical features. All physical lengths in the planar design are integer multiples of the shortest unit.
- The independent [cell-centered calculation](coarse.py) uses harmonic face averages. Run **python3 -B coarse.py** for its [convergence table](coarse.txt). The finite-volume calculations give supporting evidence only. The theorem uses the polynomial energy certificates and the level-set argument.
- The design came from a numerical search over three vertical strips with a bottom strip, top cap and added bridge. The final result checks the selected candidate from scratch. No claim is made that this is an optimal shape or minimum contrast.
- The optional plot uses Matplotlib. The method uses the classical complementary energy principle, also known in this setting as the [Prager–Synge hypercircle identity](https://arxiv.org/abs/1907.00440), and standard slicing and coarea for Sobolev functions. The peak step is included in full to avoid treating observed convergence of sampled maxima as an error estimate.
- This is a prescribed-source model. Electrical dissipation or thermal runaway that changes with the material is outside its scope. The conclusion compares two steady states. It makes no claim about identical transient or boundary measurements.

Can a smaller contrast or a less insulated exterior still give a comparable certified increase? The same method permits an explicit pass or fail test for other layouts but does not give a universal upper bound across designs.

