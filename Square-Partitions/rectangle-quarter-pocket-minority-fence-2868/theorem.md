# A fragmentation-safe shorter fence when the exterior of a quarter pocket is no larger (2868)

Let \(\mathcal Q=(0,\infty)^2\), \(b=\pi/2\), and \(C=\{x,y>0:x^2+y^2<1\}\), of area \(A=b/2=\pi/4\). Let \(U\subset\mathcal Q\) be bounded and open, contain \(C\), and have \(|U|=A+M\) with \(0<M\le A\). No connectedness, simple topology, convexity or regularity of \(U\) is assumed in the fence statement. Perimeter \(P(E;U)\) is relative BV perimeter inside the open \(U\).

**Theorem.** There is \(E\subset U\) of area \(M\) with
\[
                        P(E;U)<\frac{157}{100}<\frac{\pi}{2}.
\]
By complementation it gives an area-\(A\) part with the same perimeter. Dilating about the corner gives the same assertion for a radius-\(r\) quarter-disk with length bound \(157r/100\).

**Partition consequence.** In a regular rectangle global internal-perimeter minimum with any prescribed positive label masses, suppose a quarter disk at a rectangle corner is one entire geometric chamber of one label, its quarter-circle is an actual single interface, and one physical geometric chamber of another label lies along the entire outside of that interface. Let the pocket and exterior chamber areas be \(A_r\) and \(M_r\). If \(0<M_r\le A_r\), these two chambers give an admissible strictly cheaper partition with the same label masses. No label is assumed connected, and the competitor may fragment either of the changed labels. In particular an equal-area minimum has no such quarter pocket carrying its **whole** label, since the exterior geometric chamber is no larger than its own label. This does not exclude every quarter pocket, all corner components, or fragmented labels generally.

This uses the geometric test cuts of the public [half-fence theorem 2821][half], but the minority-volume quantile and interval proof here cover the whole range \(0<M/A\le1\). The earlier result gives a stronger displayed numerical length at equality of the two masses; the present theorem does not claim the constant is optimal.

## 1. Two minority quantiles give one long angular test interval

On angle \(x\in(0,b)\), let \(d(x)\) be the radial length of \(U\) on the ray, including all its disjoint radial intervals. Let
\[
 V(x)=\int_0^x\int_1^\infty {\bf1}_U(r\cos t,r\sin t)\,r\,dr\,dt .
\]
By boundedness and polar Fubini, \(V\) is absolutely continuous and nondecreasing, \(V(0)=0,V(b)=M\). The area below angle \(x\) is \(x/2+V(x)\), continuous and strictly increasing. A ray contains the unit interval from the corner. Among all additional radial sets of fixed length \(d(x)-1\), the first adjacent interval starting at 1 has the least \(r\,dr\) mass. Therefore
\[
                              V'(x)\ge (d(x)^2-1)/2\quad\text{a.e.}
\tag{1}
\]

Consider the two angular tails of total area \(M\), one from each axis. They are disjoint up to area zero, since \(2M\le A+M\). If both of their angular widths were \(<M\), each would contain inside-disk area \(<M/2\), hence each would contain outside-disk area \(>M/2\), impossible since the total outside-disk area is \(M\). After possibly interchanging axes, the area-\(M\) quantile is at an angle \(x_*\ge M\). For \(0\le x\le M\), the portion before angle \(x\) is missing
\[
       \delta=M-x/2-V(x)\ge0
\]
from the target. In particular it suffices to contradict \(V(M)\le M/2\) in this orientation. This argument does not assume the area-\(M\) quantile is a median; at \(M=A\) it specializes to the two equal halves.

## 2. Test fences and a normalized differential inequality

Put \(\gamma=b-x\). Align coordinates in the complementary wedge with its adjacent physical wall as the positive horizontal axis. The [2821][half] test curve from that wall to the unit point of the bounding ray is drawn on the circle with center \((-c,0)\), \(c\ge0\), radius \(R\), central angle \(\alpha\), arc length \(\ell_c\) and enclosed sector area \(A_c\):
\[
 R^2=1+c^2+2c\cos\gamma,\quad
 \alpha=\arctan\frac{\sin\gamma}{c+\cos\gamma},\quad
 \ell_c=R\alpha,\quad A_c=(R^2\alpha-c\sin\gamma)/2 .
\]
For \(c=0\) use \(\ell_0=\gamma,A_0=\gamma/2\), also at the quadrant endpoint. Otherwise the denominator is positive even there. Along the arc, radial distance increases to 1, while the polar angle strictly increases; the region between it and the wall and ray lies in the known closed quarter-disk. Explicitly its parameterization is \((-c+R\cos t,R\sin t)\), and the position–velocity determinant is \(R(R-c\cos t)>0\). Green's formula gives \(A_c\). For \(\delta\le A_c\), scale about the original corner by \(\rho=\sqrt{\delta/A_c}\le1\) and add the resulting piece to the portion already before angle \(x\). It supplies exactly the missing area on the opposite side of the ray. Its scaled arc replaces the lost initial radial seam of length \(\rho\); the physical wall contributes no relative perimeter. Thus
\[
                         P(E;U)\le d(x)-(1-\ell_c)\rho.                 \tag{2}
\]
Multiple intervals of the ray outside \(\rho\) are charged only their true total length. Intersecting this piecewise smooth plane cut with \(U\) bounds its relative variation in \(U\); no bound on \(P(U)\) is used. The choice \(c=0\) is feasible everywhere because \(\delta\le M-x/2\le A-x/2=\gamma/2\).

Suppose no area-\(M\) cut has relative perimeter below \(p=157/100\). Then for every feasible test \(d(x)\ge p+(1-\ell_c)\rho\), and \(d(x)\ge1\) independently. Write
\[
 \beta=M/A,\quad z=x/M,\quad v(z)=V(Mz)/M .
\]
For \(0\le z\le1\), the exact formulas are \(\gamma=b-Mz\) and \(\delta=M(1-z/2-v(z))\); \(v'\) coincides with the right-hand density \(V'(Mz)\) almost everywhere. We will force \(v(z)>1-z/2\) at some \(z\le1\), contradicting \(Mz\le x_*\).

First, \(0<\beta\le1/16\) is analytic. For \(c=0\), \(1-\ell_0=1-\gamma\). If \(\gamma\le1\) this saving is nonnegative. Otherwise \((\gamma-1)/\sqrt{\gamma}\) is increasing and \(\delta\le M\), so the saving is at least \(-(b-1)\sqrt{2M/b}\ge-(b-1)/4\). Hence \(d\ge p-(b-1)/4>\sqrt2\), a strict rational check with the outward bracket for \(\pi\). Equation (1) forces \(v'(z)>1/2\) by a uniform positive margin. Accordingly \(v(1)>1/2\), contradiction.

## 3. Uniform exact rational slabs

The verifier handles the 30 closed slabs \([i/32,(i+1)/32]\), \(i=2,\ldots,31\), for \(\beta\in[1/16,1]\). Each starts with \(v_0=0\) and advances a lower bound on \(v(k/600)\). Let the current lower bound be \(v_k\) and \(h=1/600\). If \(v\) exceeds \(v_k+2h\) anywhere on the step, monotonicity already proves the next lower bound for any increment bounded by \(2h\). Otherwise the rectangle
\[
 [kh,(k+1)h]\ \times\ [v_k,v_k+2h]
\]
contains the actual \((z,v(z))\) along that step, and the whole rational slab contains its fixed \(\beta\). Use outward versions of both ranges (including the ceiling at the upper edge). Enclose \(\gamma,\delta,A_c,\ell_c\) over the whole box, not only at each ratio or angle's midpoint. Try the exact eight centers \(0,1/8,1/4,1/2,1,2,4,8\), using an off-origin arc only when \(\delta_{\rm upper}\le(A_c)_{\rm lower}\). Use the concentric test pointwise with \(\rho\le1\). From the best certified saving lower endpoint obtain a lower bound \(f_k\) for \(v'\) by (1), (2), and \(d\ge1\). Then \(v((k+1)h)\ge v_k+h\min(2,f_k)\) follows either by integration on the rectangle or the monotonicity alternative. Round down for the next step.

The verifier uses rational scale \(10^{15}\), outward products and division, integer square roots, the Machin arctangent bracket for \(\pi\), and the same Taylor bounds and half-angle arctangent reduction as [2821][half]. The trigonometric argument remains between \(\pi/4\) and \(\pi/2\) pointwise. Every box stops at a strict certificate \(v_k>1-k/1200\); the latest is \(k=593<600\). The rational check also gives \(p<\pi/2\). No numerical optimizer is part of the proof.

## 4. Gluing a physical competitor without paying outer interfaces twice

Take the two actual geometric chambers of the consequence, and fill the **shared open quarter-circle seam** into their union, leaving its endpoints on the rectangle walls. The seam is interior in this filled open \(U_r\): each open point is locally between exactly those two physical chambers, with no third triple or exterior crossing along it. The union is bounded in the corner quadrant and contains the pocket; it has area \(A_r+M_r\). By the theorem after scaling, assign its two new parts of areas \(A_r,M_r\) to their original labels. Leave all other geometric pieces, including any other pieces of those two labels, untouched. Each label's full prescribed area is unchanged.

Inside \(U_r\) the single old relative interface of length \(\pi r/2\) is replaced by one of length \(<157r/100\). Along \(\partial U_r\) away from the actual walls and finitely many junctions, the old boundary already is a true interface to a chamber not being reassigned. Each such arc was charged once originally. After reassigning inside, its old outside label is unchanged; the new interface is charged at most once and may even vanish if those labels now coincide. A former non-interface with the same label on both open sides is not a hidden length to add: in the regular representative it is not a boundary between geometric chambers. All physical rectangle walls are uncharged. Gluing the finite relative-perimeter plane cuts along the finite regular outer arc network is BV-admissible; equivalently use the ordinary traces on the piecewise smooth boundary, whose contributions are precisely the just-described one-sided interface lengths. This argument does not require the outside chamber's label to occur only there, that new pieces remain connected, or that a wall or exterior arc vanish. It gives strictly lower total charged length and the contradiction.

## Reproduction

Use \(\texttt{sha256sum -c SHA256SUMS}\) and \(\texttt{python3 -IB verify.py}\), then compare \(\texttt{replay.txt}\). The verifier is only for the scalar rational step; its geometric and BV premises are the proved statements above. There is one immutable mathematical source for the test family, [2821][half]. The separate competitor-ledger.md records the physical area and interface accounting. No general no-fragmentation theorem or global optimum is claimed.

[half]: https://github.com/blakestone-x/math/blob/35b0676ffd4bbefb9956ddd213dfc7c299e5d0c4/Square-Partitions/ten-square-quarter-pocket-half-fence-2821/theorem.md
