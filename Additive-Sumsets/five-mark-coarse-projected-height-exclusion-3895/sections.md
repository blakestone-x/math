# Exact section obstruction for coarse projected-height layers

December 19, 2026 UTC. Independently internally audited. For any \(K_s\)-admissible lattice in determinant-one shear coordinates whose Z-coordinate image is the nonzero discrete group \(t\mathbb Z\), \(0\le s\le1/2\), write \(\Delta\) for its covolume. Then
\[
 \Delta \ge t \max_{0\le\theta\le t}\sum_{j\in\mathbb Z} S_s(\theta+jt)
\]
where \(S_s(z)\) is the area of the section \(K_s/2\) at height \(z\). With \(d=1-s/2\) and \(a=|z|\),
\[
S_s(z)=
\begin{cases}
3/4-s/4-4a^2/s,&0\le a\le s/4,\ s>0,\\
(4/d-1/d^2)(1/2-a)^2,&s/4\le a\le1/2,\\
0,&a>1/2 .
\end{cases}
\]
At \(s=0\) use \(3(1/2-a)^2\) throughout the support.

Projection of the zero-height sublattice to XY gives a planar lattice of covolume \(\Delta/t\). At any physical height \(\theta\), interiors of sections by translates of \(K_s/2\) are disjoint because \(\Lambda\) is \(K_s\)-admissible. Modulo the zero-height planar lattice, one translate per lattice height suffices and the resulting planar sections have disjoint interiors, including their own lattice copies. Their areas sum to at most \(\Delta/t\); sign/reindexing gives the formula. This argument applies in any direction for which projection onto the real line has discrete image.

In the shear coordinates of 3827, \(K_s/2\) is given by
\[
 |Y|\le1/2,\quad |X|+(1+s)|Y|/2\le1/2,\quad
 |Z|+d|Y|\le1/2,\quad |X|+|Z|+|Y|/2\le1/2 .
\]
For a fixed \(a\), write \(L=1/2-a\). Integrate in the positive quadrant \(0\le Y\le\min(1/2,L/d)\) with width \(\min(1/2-(1+s)Y/2,L-Y/2)\), then multiply by four. Its switch is \(Y=2a/s\) for \(s>0\). If \(a\le s/4\), integrate to \(1/2\) and subtract the triangular width loss \(\int_0^{2a/s}(a-sY/2)\,dY=a^2/s\) from baseline. If \(a\ge s/4\), there is no switch before the upper limit \(L/d\). The endpoint formulas agree at \(a=s/4\). At \(s=0\) the unequal-width expression directly integrates to the stated parabola.

At \(s=0\), the layer sum is maximized at \(\theta=0\). Each noncentral contributing summand has nonnegative second derivative in \(0<\theta<t\), with continuous first derivatives at support entry/exit; zero-height cusps only occur at the endpoints of this interval. Its maximum is therefore at \(0\) or \(t\), which agree by periodicity. In particular for \(1/4\le t\le1/2\), the lower bound is
\[
 t\big(3/4+6(1/2-t)^2\big).
\]
Its derivative is \(18(t-1/3)^2+1/4\), giving \(\Delta\ge9/32>7/25\) throughout. If \(t\ge1/2\) the central section alone gives \(\Delta\ge3t/4>7/25\). This excludes the coarse \(Z\)-layer subclass at the endpoint (not all lattices containing any chosen axis vector, nor lattices with dense Z projection).

For every \(0\le s\le1/2\) and \(1/4\le t\le1/2\), the lower bound at \(\theta=0\) is \(t(3/4-s/4+2k_s(1/2-t)^2)\) where \(k_s=4/d-1/d^2\). It is increasing in \(t\), since the derivative is bounded below by \(3/4-s/4-k_s/6\ge 5/8-16/27>0\) (here \(k_s\le32/9\)). It is decreasing in \(s\), since \(dk_s/ds=(2d-1)/d^3\le 32/27\) on \(d\in[3/4,1]\), and \(2(1/2-t)^2\le1/8\). Consequently it exceeds \(7/25\) uniformly in \(s\) already at \(t=33/80\) (substitute \(s=1/2\)). With \(t\ge1/2\) use \(\Delta\ge5t/8\).

The endpoint statement also covers an open neighborhood in orientation and parameter for each fixed lower step \(t_0\ge1/4\): replace the coordinate normal by a Euclidean unit vector \(n\) close to \(e_Z\), and the plane sections of \(K_s/2\) by their area orthogonal to \(n\). Section areas are jointly continuous at interior heights in \(s,n,z\) by convexity and continuity of the bodies, and are lower semicontinuous even at supporting heights. To see the needed lower semicontinuity directly, rotate each section plane continuously back to the limit plane; interiors of any strictly interior section disk remain inside for close parameters, and on supporting planes use only the nonnegative lower bound. In the endpoint proof the heights used for the positive lower bound are interior; at \(t=1/2\) omit the zero-area exterior terms and use the central section. Compactness over \(t\in[1/4,1/2]\), the strict margin \(\ge9/32-7/25\), and the central-section bound for \(t\ge1/2\) give some uniform positive orientation and small-\(s\) neighborhoods. No numerical angular width and no condition on dense image are claimed.
