# Infinitely many wetting tips for smooth metric surface tensions on the disk

**Author freeze v1, 17 December 2026.** Fixed-trace counterexample to finite-network regularity for independently varying smooth metric costs. There is no claim about free boundary, a closed-surface volume-only minimizer, or failure of an exact thin-product theorem.

**Theorem.** There exist five labeled phases, a smooth positive family of metric surface tensions on a neighborhood of the closed Euclidean unit disk, and a prescribed boundary trace, for which the unique minimizing finite-perimeter partition has infinitely many interior wetting tips accumulating at the origin. Every label has positive area, and the same partition uniquely minimizes if its five areas are also prescribed. All three two-edge wetting routes between the endpoint labels have exactly the direct-edge price at every point. The metric is nonmedian everywhere. The tips are actual three-branch vertices of the reduced-interface support, not choices of representatives.

Throughout use coordinates \((y,z)\), endpoint labels \(A,B\), and three intermediate labels \(C,D,E\). Put \(Q=(-1,1)^2\) and \(\Omega=\{y^2+z^2<1\}\). Give the upper semicircle trace \(B\), the lower semicircle trace \(A\); the two boundary points at \(z=0\) have no trace measure.

## 1. Smooth opening functions and their exact lens heights

Let \(\varphi(s)=s\exp(-1/(1-s^2))\) for \(|s|<1\), and zero otherwise. It is odd and smooth, is strictly negative on \((-1,0)\) and strictly positive on \((0,1)\), and satisfies \(\|\varphi\|_\infty\le1\), \(\|\varphi'\|_\infty\le3\). For the derivative bound write \(u=(1-s^2)^{-1}\), so that its absolute value is at most \(e^{-u}(1+2u^2)\le 1+8/e^2<3\).

For \(n\ge1\) choose \(\ell_n=2^{-n-3}\), \(m_n=5\ell_n\), \(a_n=2^{-n^2-20}\), and \(J_n=(m_n-\ell_n,m_n+\ell_n)\). Let
\[
 \begin{split}
 g_C(y)&=\sum_{n\ge1}a_n\varphi((y-m_n)/\ell_n),\\
 g_D(y)&=2^{-20}\varphi(8(y+5/8)),\\
 g_E(y)&=2^{-20}\varphi(8(y-5/8)),\qquad g=g_C+g_D+g_E .
 \end{split}
\]
All supporting open intervals are disjoint, lie in \((-3/4,3/4)\), and only the intervals of \(C\) accumulate, at \(0\). The functions and all their derivatives are flat at the endpoint of every interval. At the accumulation point, \(a_n\ell_n^{-k}\) decays faster than \(2^{-Nn}\) for each fixed \(k,N\). In particular the piecewise formulas and every successive derivative extend by zero at \(0\); the difference quotient for each derivative tends to zero, since \(|y|\) is comparable to \(2^{-n}\) on \(J_n\). This proves global \(C^\infty\) smoothness, not just pointwise smallness. The explicit bounds
\[
             |g|\le 2^{-20},\qquad |g'|\le3\cdot2^{-17}
\]
also hold for each \(g_j\), by disjointness and \(\|\varphi'\|_\infty\le3\).

On each supporting interval \(J=(m-\ell,m+\ell)\), solve
\[
                w'=-\frac{g(y)}{1-g'(y)w},\qquad w(m-\ell)=0. \tag{1}
\]
The solution exists throughout the left half, is strictly increasing in its interior, and has \(0<w\le 2\ell\|g\|_\infty<1/4\) there: as long as \(|w|\le1/4\) the denominator is at least \(1/2\); the indicated integrated bound prevents exit. Since \(g\) is odd and \(g'\) even about \(m\), reflection of \(w\) across \(m\) solves the very same ODE on the right. The smooth uniqueness theorem at \(m\) gives a single smooth solution on the whole interval. It is strictly positive in the interior and zero at both tips. Extension by zero locally past each tip is smooth by the same ODE uniqueness, because \(g\) is flat and stays zero in the adjacent open interval. Put \(w=0\) outside all the intervals. On \(J_n\) the stronger bound \(0\le w\le 2\ell_n a_n\) gives \(w(y)/y\to0\) at \(0\). Hence this extension is differentiable there, with derivative zero, and satisfies (1) on the whole line; the denominator stays bounded away from zero. The smooth ODE now shows \(w\) is globally \(C^\infty\), flat at \(0\).

The reference partition \(X\) puts \(A\) below the graph \(z=-w(y)\) and \(B\) above \(z=w(y)\), and the intervening open lens in each \(J\) gets the label \(C,D\) or \(E\) of its bump. Boundary and graph-null sets may be assigned arbitrarily. Every lens lies in \(\Omega\), since \(|y|<3/4\) and \(w<1/4\), and the labels match the fixed trace. Every label has positive area. The pair of graphs are smooth and of finite total length; the reference has finite perimeter. In explicit BV terms the lens strips can be summed over the disjoint intervals; their end widths vanish, so no vertical end segments arise and their total graph length is bounded by twice the graph length over \((-1,1)\).

## 2. A positive nonmedian smooth metric and a divergence-free calibration

Use the fields
\[
 Z_A=(0,1),\qquad Z_B=(0,-1),\qquad
 Z_j=(g_j(y),-g_j'(y)z)\quad(j=C,D,E).
\]
All are smooth and divergence-free. Set
\[
 p_j=|Z_A-Z_j|,\qquad q_j=|Z_j-Z_B|,\qquad
 S=2+\sum_{j=C,D,E}(p_j+q_j-2),\qquad
 h_j=p_j+\tfrac12(S-p_j-q_j).
\]
Define the symmetric off-diagonal prices by
\[
 \sigma_{AB}=S,\qquad \sigma_{Aj}=h_j,\qquad
 \sigma_{jB}=S-h_j,\qquad \sigma_{jk}=1\quad(j,k\in\{C,D,E\},\ j\ne k).
\]
All norms defining \(p_j,q_j\) are nonzero throughout a neighborhood of \(\overline Q\), so the functions are smooth. On \(\overline Q\), \(3/4<p_j,q_j<5/4\) follows directly from the displayed small bounds on \(g_j,g'_j\). The Euclidean triangle inequality gives \(p_j+q_j\ge2\), with strict inequality exactly when \(g_j\ne0\): at \(g_j=0\) the two vertical differences are positive and sum to \(2\); when \(g_j\ne0\) the two vectors have opposite horizontal components and positive vertical components, and are not parallel in the same direction. At most one \(g_j\) or \(g'_j\) can be nonzero at a given \(y\). Thus \(2\le S<5/2\), and both endpoint prices of each midpoint lie in \((3/4,5/4)\): the active pair uses \(p_j,q_j\) unchanged, and an inactive midpoint has both prices \(S/2\).

These prices obey all metric triangles. A triangle with both endpoints and a midpoint has equality. A triangle with one endpoint and two midpoints has two sides strictly between \(3/4,5/4\) and the other side \(1\), giving all strict inequalities. The three-midpoint triangle is equilateral with side \(1\). Each of its pairwise metric intervals therefore contains only its endpoints, so \(C,D,E\) lack a median. All direct \(AB\) paths through one midpoint tie as asserted, and no walk through two successive midpoints ties: their price difference in the endpoint potentials is less than \(1/2\) whereas the connecting edge costs \(1\). The ratios genuinely vary: at \(z=0\) all \(h_j=S/2\), but
\[
 \partial_z(h_j-h_k)\big|_{z=0}
    =\frac{g_j'}{\sqrt{1+g_j^2}}
                -\frac{g_k'}{\sqrt{1+g_k^2}},
\]
which is nonzero at points within a single bump where its derivative is nonzero. Thus these equal route levels can cross transversely away from the accumulation point. Smoothness at that point was checked above.

All stresses are admissible: \(|Z_A-Z_B|=2\le S\), the two norms \(p_j,q_j\) are at most their prices by construction, and \(|Z_j-Z_k|<1\) for distinct midpoints by the small bounds. If \(g_j\ne0\), the two edges for \(j\) attain their norms; \(AB\) and the endpoint edges for every other midpoint are strictly slack.

On a lens of label \(j\), \(g_j=g\). Use the interface conormal pointing from the lower to the upper label. At \(z=-w\), the vector \(Z_A-Z_j=(-g,1-g'w)\) is a positive multiple of the upward normal \((w',1)\) by (1). At \(z=w\), \(Z_j-Z_B=(g,1-g'w)\) is a positive multiple of the upward normal \((-w',1)\). Their norms are their respective prices even at the isolated midpoint where \(g=0\). Outside all lenses the interface is \(AB\) at \(z=0\), with \(S=2\) and \(Z_A-Z_B\) equal to its weighted upward normal. Hence \(X\) saturates the calibration almost everywhere.

For any finite-perimeter partition \(F\) with the stated trace, Gauss--Green gives the sum of its oriented interface fluxes from the fixed boundary flux and the zero divergences. Each such flux is bounded by its respective weighted interface area. The sum is therefore the same for all \(F\) and equals \(P_\sigma(X)\) for \(X\). This proves minimality even without an area constraint.

## 3. Equality and genuinely infinite tip set

For equality all interfaces must be calibrated almost everywhere. An intermidpoint interface is strictly forbidden. The remaining oriented stress differences give strictly positive upward normal component for the arrows \(A\to B\), \(A\to j\), \(j\to B\), and the ratio of horizontal to upward components is uniformly bounded. Extend \(F\) to \(Q\) outside the disk by \(A\) for \(z<0\) and \(B\) for \(z>0\). The matching trace gives no extra seam, and \(z=0\) is inside the disk for every \(-1<y<1\). Thus the extension has no further interface in \(Q\), and has the prescribed bottom and top labels there. Vertical slicing forces almost every column to follow either \(A\to B\) or \(A\to j\to B\) for a single midpoint. These are the only directed routes with upward normal and the specified extreme labels.

Let \(u(y)\le v(y)\) be the lower and upper thresholds. They are Lipschitz: up to constants and signs each is the integral over the full vertical interval of the \(A\) or \(B\) indicator. For these indicators, the horizontal derivative measures are dominated by a constant times their vertical variation measures, by the above normal ratio. The vertical variations project to Lebesgue measure because there is exactly one jump per column for each of \(A,B\). The threshold graphs therefore realize their one-jump traces and interface slopes almost everywhere.

Where \(g(y)\ne0\), strict slack excludes all but the route using the unique active midpoint \(j\), so its relative normal gives
\[
 u'=\frac{g}{1+g'u},\qquad
 v'=-\frac{g}{1-g'v}.
\]
Where \(g(y)=0\) all possible calibrated stress differences are vertical and the same equations hold with zero right sides. The two Lipschitz functions are thus a.e. solutions of these scalar ODEs on the full interval. Their values at \(y=-1\) are zero by the extension, since any thresholds at that end lie in \([-\sqrt{1-y^2},\sqrt{1-y^2}]\). The right sides are uniformly Lipschitz in the height on \([-1,1]\); uniqueness and (1) give \(u=-w,v=w\). Every positive lens is assigned uniquely almost everywhere to its bump label because \(g\ne0\) there except at its midpoint. The equality partition is precisely \(X\) up to null sets, including all representations of fixed-area minimizers.

At each endpoint of each \(J_n\), the two lens interfaces approach with horizontal tangents and join the \(AB\) contact on the opposite side. All three actual reduced interfaces have positive length in every neighborhood of the tip. These tips have local degree three and accumulate at the interior point \((0,0)\). Thus the support cannot be a finite collection of regular arcs with disjoint interiors and finitely many vertices, even though its two overlaid height functions are both \(C^\infty\).

## Scope and prior context

The mechanism proves failure of finite-network regularity for spatially varying smooth metric prices in a fixed-trace planar problem, even with exact persisting route ties, positive areas, and uniqueness. In particular \(X\) is also minimizing against any compactly supported changes, with or without volume constraints. It does not assert that variable-price minimizers on a closed surface with only area constraints have the same behavior. Nor does it give a thin-product counterexample: for an ordinary product with the same imposed lateral trace in almost every slice, horizontal slicing and the fixed-trace calibration give the unique product at any fiber scale.

The flux argument is the paired calibration method of [Lawlor–Morgan](https://msp.org/pjm/1994/166-1/pjm-v166-n1-p04-p.pdf), §§1–2. The finite-arc result of [Morgan, Theorem 4.3](https://projecteuclid.org/journals/michigan-mathematical-journal/volume-45/issue-3/Immiscible-fluid-clusters-in-R2-and-R3/10.1307/mmj/1030132292.pdf#page=7) concerns constant prices; [Novack](https://arxiv.org/abs/2305.11865) treats a distinguished wetting region and constant label weights. The present claim is the explicit smooth, spatially varying, infinite-tip construction with the stated scope. A targeted literature screen did not locate an earlier identical example, not a historical priority claim.
