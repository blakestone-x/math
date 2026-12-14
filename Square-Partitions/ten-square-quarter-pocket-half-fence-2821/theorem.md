# A short half-area fence through a domain containing a quarter-disk (2821)

Let \(\mathcal Q=(0,\infty)^2\), \(b=\pi/2\), and let \(U\subset\mathcal Q\) be bounded and open, containing the open unit quarter-disk \(C=\{(x,y)\in\mathcal Q:x^2+y^2<1\}\). Assume \(|U|=2|C|=\pi/2\). No convexity, star-shapedness or connectedness of \(U\) is assumed. Write \(P(E;U)=|D\mathbf1_E|(U)\) for relative perimeter, using the open set \(U\), not length along its exterior boundary.

**Half-fence theorem.** There is a measurable \(E\subset U\) of area \(\pi/4\) with
\[
                           P(E;U)<\frac{31}{20}<\frac{\pi}{2}.       \tag{1}
\]
The splitter uses a radial ray possibly intersecting \(U\) in multiple intervals and one circular arc entirely in \(\overline C\). The proof below analytically reduces the missing-area and relative-perimeter comparison to a one-variable inequality, and the exact bounded-interval checker closes it. The theorem scales with the radius of the inscribed corner quarter-disk.

**Ten-square consequence.** In the open unit square, an actual global minimum of the ten equal-area internal-perimeter problem with one geometric chamber per label cannot contain a one-label quarter-disk corner pocket with its physical unique exterior chamber as in [2700][top] and [2747][pocket]. In particular every one-label corner component in that setting, if a quarter-disk, is impossible. This consequence changes neither prescribed volumes nor any other labels. It does not independently classify all corner components, prove connectedness, or establish an optimal partition.

For geometric context the [longest-shortest-fence theorem][fence] applies to convex domains and has a separate centrosymmetric-set statement. Here the domain need not have either property; the special input is a known quarter-disk occupying exactly half its area. No historical priority claim or arbitrary-nonconvex-domain comparison is made.

## 1. Angular mass and test cuts

For angle \(x\in(0,b)\), let \(d(x)\) be the one-dimensional length of the radial intersection \(U\) along that ray. Define the outside mass density and its cumulative integral by
\[
 v(x)=\int_{1}^{\infty}{\bf1}_U(r\cos x,r\sin x)\,r\,dr,
 \qquad V(x)=\int_0^x v(t)\,dt .
\]
All intersections and measures here are ordinary Lebesgue intersections in polar coordinates. Boundedness makes these functions integrable; \(V\) is absolutely continuous, nondecreasing, and \(V'=v\) almost everywhere. The initial radial interval \(0<r<1\) belongs to \(U\); any additional radial set of length \(d-1\) has radial mass at least \(\int_1^d r\,dr\). This follows by replacing that set with the lowest adjacent radial interval of the same length, or comparing the same amounts omitted below and added above \(d\). Thus
\[
                       V'(x)\ge\frac{d(x)^2-1}{2}\quad\text{a.e.}   \tag{2}
\]

The region of \(U\) with angle less than \(x\) has area \(x/2+V(x)\) by polar Fubini. It is strictly increasing and continuous in \(x\), so it has a unique median angle. Swapping the two axes if necessary, assume the median is at least \(b/2=\pi/4\). Before the median that region is missing area
\[
           \delta(x)=\frac{b-x}{2}-V(x)\ge0
\]
from the required half \(|U|/2=b/2\). To add the missing area, work inside the known quarter-disk in the complementary angular wedge of angle \(\gamma=b-x\). Use coordinates in that wedge with its adjacent physical wall as the positive horizontal axis and its bounding ray making angle \(\gamma\). This is an isometry (possibly a reflection) and does not affect area or length.

Choose \(c\ge0\), let \(P=(\cos\gamma,\sin\gamma)\), and use the circle centered at \((-c,0)\) through \(P\). Put
\[
 R=\sqrt{1+c^2+2c\cos\gamma},\qquad
 \alpha=\arctan\frac{\sin\gamma}{c+\cos\gamma},\qquad
 \ell_c=R\alpha,\quad A_c=\frac{R^2\alpha-c\sin\gamma}{2}.             \tag{3}
\]
The parametrized arc is \((-c+R\cos t,R\sin t)\) for \(0\le t\le\alpha\), with the limiting arctangent use if the denominator is zero. In the actual comparison \(0<\gamma<b\) and the denominator is positive. Its starting point \(R-c\) is positive and at most one. On the arc the radial distance squared \(c^2+R^2-2cR\cos t\) increases weakly to 1, and the polar angle increases strictly, since the signed cross product of position and velocity is \(R(R-c\cos t)>0\). Hence the arc lies in the known closed quarter-disk and in the complementary wedge; its open part is strictly between the wall and ray. Together with the radius and the wall it encloses a simple radial sub-sector. The two straight boundary pieces have zero Green integral about the corner; integrating the arc gives exactly \(A_c>0\) in (3). For \(c=0\), these are the unit circular arc and \(A_0=\gamma/2,\ell_0=\gamma\).

Whenever \(\delta\le A_c\), scale the whole sub-sector by \(\rho=\sqrt{\delta/A_c}\) about the corner, so \(0\le\rho\le1\). Add it to the smaller angular part of \(U\). It has area exactly \(\delta\) and belongs to \(U\) except possibly for length-only boundaries: it is contained in the known quarter-disk on the opposite side of the radial line. The added portion overlaps the first angular part only on the ray boundary, a set of zero area. Thus the new set has exactly the required half area. Its relative perimeter is at most
\[
                          d(x)-\rho+\rho\,\ell_c.                  \tag{4}
\]
Indeed inside \(U\), the original ray up to radius \(\rho\) has now disappeared as a dividing interface, since both its sides locally receive the same label; the new interface consists only of the ray outside that radius and the scaled arc. The physical wall is outside the open quadrant and contributes no relative perimeter. The finite endpoints contribute zero length. This description can be made by a piecewise smooth dividing set in the plane, then intersected with \(U\); its variation restricted to \(U\) is bounded by the lengths of those pieces intersecting \(U\). Multiple components of \(U\) along the remaining ray are simply charged their actual total length, not the length of their convex hull. The zero-scale case is the original ray. In particular no regularity assumption on \(\partial U\), nor an estimate of its global perimeter, is used.

## 2. An exact scalar contradiction

Suppose that all equal splits have relative perimeter at least \(p_0=31/20\). It follows from (4) that each feasible \(c\) before the median gives
\[
      d(x)\ \ge\ p_0+(1-\ell_c)\sqrt{\delta/A_c}.                  \tag{5}
\]
There is always at least the choice \(c=0\), because \(V(x)\ge0\) and \(\delta\le\gamma/2=A_0\). Also \(d(x)\ge1\) independently. Combining (2) and (5) gives an exact differential inequality valid almost everywhere, with all quantities geometric functions of \(x,V(x)\).

Use step \(h=1/2000\). Suppose a grid lower bound \(V(x_i)\ge v_i\) has been proved, and set \(x_{i+1}=x_i+h\). If \(V\) somewhere on that step already exceeds \(v_i+2h\), monotonicity gives \(V(x_{i+1})>v_i+2h\). Otherwise throughout the step one may use the full rectangle
\[
    (x,V)\in[x_i,x_{i+1}]\times[v_i,v_i+2h].
\]
All steps considered are strictly before \(\pi/4\) and hence before the assumed median. Use outward interval arithmetic to enclose \(\gamma,\delta,A_c,\ell_c\) on the rectangle. Among the eight rational choices
\[
                 c=0,\ 1/8,\ 1/4,\ 1/2,\ 1,\ 2,\ 4,\ 8,
\]
take the largest certified lower bound for the saving \((1-\ell_c)\sqrt{\delta/A_c}\), considering an off-origin choice only if the interval upper bound for \(\delta\) is no greater than the interval lower bound for \(A_c\). The \(c=0\) choice is always feasible pointwise. This choice is valid on the **whole** rectangle, not just at center samples. Using \(d\ge1\), it gives a nonnegative interval lower bound \(f_i\) for \(V'\). In either step case,
\[
       V(x_{i+1}) \ \ge\ v_i+h\min(2,f_i),
\]
so round this down to define the next rational \(v_{i+1}\). In the rectangle case this is integration of the almost-everywhere lower bound for an absolutely continuous function. In the other case the increment is at most \(2h\) by construction. Begin at \(V(0)=v_0=0\).

The included exact integer interval verifier uses scale \(10^{15}\), directed products/divisions and integer square roots, with a Machin arctangent bracket for \(\pi\). Sine/cosine are evaluated with alternating Taylor tails on their proved interval; the arctangent is reduced by the exact half-angle relation twice to argument below .42 before its alternating Taylor evaluation. The checker verifies the rational Taylor remainder comparisons and every interval feasibility and endpoint relation used by the recurrence. At \(x=1547/2000<\pi/4\), it yields the strict comparison
\[
      V(x)\ge\frac{398796936844493}{10^{15}}
            >\frac{398648163397449}{10^{15}}
            \ \ge\ \frac{b-x}{2}.
\]
This contradicts being before the median. The assumption that every equal split costs at least \(p_0\) fails, proving (1). There is no claim that the constant \(31/20\) is optimal.

## 3. Applying the fence to a physical quarter pocket

Let \(C_r\) be the actual quarter pocket of radius \(r\), area \(a=\pi r^2/4=1/10\), and let \(J\) be the single physical exterior chamber along its quarter-circle interface. With connected labels, \(J\) is a full label of the same area. Take the **filled open region** \(U_r\) formed by them, including the former common arc in its interior (apart from its two wall tips). This is the literal filling used in [2700][top] and [2747][pocket], not the disjoint union of two open chambers with the seam removed from the open domain. The arc is indeed an interior seam because it has exactly the pocket and its one physical exterior chamber on its two sides. Normalize coordinates by dividing by \(r\) from their common square corner. The filled open region is bounded in the quadrant, contains the unit quarter-disk and has area \(\pi/2\). The half-fence theorem thus gives two area-\(a\) portions with new relative interface length \(<31r/20<\pi r/2\), strictly shorter than their original quarter-circle interface.

Assign those two portions the two original labels. All other labels are untouched, and the outside boundary of the union still separates their two labels collectively from the other labels. This changes no outside interface length and only replaces their common interior interface. The regular original outer arc network has finite perimeter, and the constructed dividing portions have finite relative perimeter in the filled region, so gluing them along that unchanged outside boundary gives an admissible BV partition. Its volumes are exactly the prescribed ones and its \(L\) is strictly smaller. No connectedness restriction is imposed on the competitors. This contradicts global minimality.

## Reproduction and scope

Run \(\texttt{sha256sum -c SHA256SUMS}\), then \(\texttt{python3 -IB verify.py}\), comparing \(\texttt{replay.txt}\). All interval data are exact integers and rational constants in the displayed verifier; there is no fitted curve, approximate optimizer, or other certificate packet. The computed part is only the scalar proof above. The geometric comparison and its perimeter interpretation do not depend on a prior classification of other topologies.

[top]: https://github.com/blakestone-x/math/blob/0e4a3162fbc2af3c3b7fed1a4d61d0e0493f065b/Square-Partitions/ten-square-pressure-corner-topology-2700/theorem.md
[pocket]: https://github.com/blakestone-x/math/blob/1101b489adc5ad5cdd09d5439196092a19348749/Square-Partitions/ten-square-connected-quarter-pocket-pruning-2747/theorem.md
[fence]: https://arxiv.org/abs/1011.6248
