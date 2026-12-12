# Complete fixed-trace rectangle geometry at \(a=-5/3\)

Take six distinct unit-circle anchors \(\{t^{-1},1,t,ut^{-1},u,ut\}\) having seven old squared distances, in the rational angular chart \(a=\operatorname{tr}(t)\), \(b=\operatorname{tr}(u)\), \(c=\operatorname{tr}(tu)\), \(q=(c-a)/(b-2)\). Restrict to \(a=-5/3\).

For **every real physical \(q\)**, the exact maximum compatible number of off-circle points is
\[
\begin{cases}
3,&q=-4/3\ \text{or}\ q=-1/3,\\
1,&\text{otherwise}.
\end{cases}
\]
The two parameters attaining three are exchanged by \(t\mapsto t^{-1}\). At each of them the maximizing triple of geometric points is unique for the fixed anchor set, with the one shared new squared length \(44/45\). In particular there is no four-outsider attachment anywhere on this trace line.

No planar set of at least 17 points and at most eight distances contains an anchor core in this trace line. Otherwise at least 14 of its points would lie on the anchor circle, so the earlier [nine-circle theorem](nine-concyclic.md) would make it the regular 17-gon. Then \(t\) would be a root of unity (a ratio of vertices), which is impossible because its rational trace \(-5/3\) is not an algebraic integer.

## Exact angular specialization

Use the frozen generic rectangle reduction and its 24,674 pairs of coprime polynomials \(f(a,q),g(a,q)\). The generic clique upper bound is one except on \(a=1\); the checker recomputes this unique cap-two curve, independently of the fixed-trace angular geometry.

Specialize each pair at \(a=-5/3\) and take the univariate rational gcd in \(q\), including the case that one polynomial vanishes identically. Both cannot vanish identically or \(a+5/3\) would divide both original polynomials. The distinct squarefree factors are exactly nine linear factors. Three roots, \(q=-8/3,-5/6,1\), violate the seven-old condition. The remaining six physical ledger values, in increasing order, are
\[
-2,\quad -4/3,\quad -7/6,\quad -1/2,\quad -1/3,\quad 1/3.
\]
Thus every physical ledger value on this trace line is rational; no irrational or complex candidate is being skipped. Inversion \(t\mapsto t^{-1}\) leaves the anchor set unchanged and sends \(q\) to \(a-q\), so the smaller representatives are \(-2,-4/3,-7/6\).

## Exact geometry at the three representatives

Set \(H=4-a^2=11/9\), \(D=1+q^2-aq>0\), and represent a point by \((x,y)\) for \(x+i\sqrt H\,y\). Then \(t=(a/2,1/2)\) and \(u=((2D-H)/(2D),(2q-a)/(2D))\). All three fibres can be checked directly with rational coordinates (no modular or prime assumptions).

A noncentral outside point sees the one possible new squared radius at at most two anchors, by the two-circle intersection bound. It therefore has at least four old anchor incidences. Enumerate all 20 three-anchor pins and all \(7^3\) assigned old radii for each; the difference-of-squared-distance equations determine a unique point since three distinct circle anchors are never collinear. Check the pinned norm, every remaining anchor radius, and that the point is off the circle. Treat the center separately. Deduplicate the coordinates.

A candidate requiring a new anchor value can only enter a palette with exactly that extra value; entirely old candidates are unrestricted at the anchors. The global extra color thus belongs to the finite list of required candidate values and the distances between unrestricted pairs (including center–pin edges if 1 is old), plus a dummy unused value. For each such palette compute the clique number of the exact mutual-distance graph. The three ordered representatives have caps \(1,3,1\). Away from the ledger cap one follows from the generic theorem and is attained by adding the center, which costs at most one new squared color.

## The unique maximizing triple

For \(q=-4/3\) use instead coordinates \((x,y\sqrt{11})\), so the coordinate list matches the standalone three-witness. In these coordinates \(t=(-5/6,1/6)\), \(u=(-1/10,-3/10)\). The exhaustive local catalogue is:

| Outside point \((x,y)\) | Additional squared radius needed at the anchors |
|:---|---:|
| \((1,-1/3)\) | \(55/9\) |
| \((-7/15,-1/15)\) | none |
| \((4/15,2/15)\) | none |
| \((-6/5,2/5)\) | \(33/5\) |
| \((-1/10,1/30)\) | \(44/45\) |
| \((0,0)\) | \(1\) |

A compatible triple must use both unrestricted points, since the other four require mutually distinct extra colors. The mutual squared length of the unrestricted points is \(44/45\), so the third is necessarily \((-1/10,1/30)\); its two edges to them are both old. At \(q=-1/3\) represent the same anchors with \(t^{-1}\) instead of \(t\), giving the same geometric conclusion.

The maximizing fibre has actual angular rank two: at a prime above 5, \(t\) is a unit but \(u\) is not, because their rational traces are \(-5/3\) and \(-1/5\). This eliminates the \(u\)-exponent in any multiplicative relation modulo roots of unity, and the nonintegral trace of \(t\) then eliminates its exponent.

## Replay

Keep \(\texttt{verify_six_circle_rectangle_seven_chord_reduction.py}\) as the frozen dependency in the same directory. Run \(\texttt{python -u verify_six_circle_rectangle_seven_chord_minus_five_thirds.py}\) for the complete angular specialization, physical root ordering and clique checks. Run \(\texttt{python verify_six_circle_rectangle_seven_chord_minus_five_thirds_local.py}\) for an independent immediate check of the six-point local catalogue and unique compatible triple at \(-4/3\). The earlier standalone three-witness additionally checks the complete nine-point squared-distance spectrum.
