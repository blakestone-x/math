# Six-circle \(3\times2\) angular rectangle: exact shared-eighth-color reduction

Let a planar set \(S\) determine at most eight distances and contain the six distinct unit-circle anchors
\[
\{t^{-1},1,t,ut^{-1},u,ut\},\qquad |t|=|u|=1.
\]
Suppose the anchors' own squared-distance palette has size seven. There is an explicit finite exception set \(\mathcal E\), specified as a union of 24,674 coprime polynomial intersections in rational angular coordinates, such that outside \(\mathcal E\) at most **two points** of \(S\) lie off the circle. Every simultaneous angular parameter degree on \(\mathcal E\) is at most 81. The individual finite fibers are not excluded by this result.

In particular any such \(S\) of at least 17 points outside \(\mathcal E\) contains at least nine points on its anchor circle and is therefore exactly the regular 17-gon by the previously proved [nine-circle theorem](nine-concyclic.md). A nonregular Erdős #132 counterexample with this core must occur at one of the explicit algebraic exceptions.

## Angular coordinates and old-radius pins

Write \(a=\operatorname{tr}(t), b=\operatorname{tr}(u), c=\operatorname{tr}(tu)\), where \(\operatorname{tr}(z)=z+z^{-1}\) for unit \(z\). The Gram identity is \(a^2+b^2+c^2-abc=4\). Put
\[
q=(c-a)/(b-2),\qquad D=1+q^2-aq,\qquad H=4-a^2.
\]
Then \(b=2-H/D\), \(c=a-qH/D\). Distinct anchors give \(b\ne2\), \(|a|<2\), and \(D,H>0\). The two within-row old squared lengths are \(2-a,4-a^2\); the five between-row lengths are \(2-\operatorname{tr}(ut^j)\) for \(-2\le j\le2\). Let \(O_\ell\) denote the scaled numerators of these seven colors, so the actual colors are \(O_\ell/D\).

Write \(h=\operatorname{Im}(t)\ne0\). For a candidate point \(w\), use \(X=2\operatorname{Re}(w)\), \(Y=2h\operatorname{Im}(w)\), and \(A=1+|w|^2\). Each anchor \(j\) has coordinates \((C_j/(2D), hE_j/(2D))\), with \(C_j,E_j\in\mathbb Q[q,a]\). Its squared radius to \(w\) is \(A-(C_jX+E_jY)/(2D)\), and
\[
A-1=X^2/4+Y^2/H.
\]
The checker asserts the six unit-circle identities \(4C_j^2+HE_j^2=16D^2\), all 15 scaled anchor distances, and the six coordinate identities for the reflection \(\rho(z)=u\bar z\), which sends anchor \(j\) to \(5-j\).

A noncentral candidate sees a prescribed eighth color at no more than two anchors, by intersection of the two circles centered at that candidate and at the origin. At least four of its anchor incidences are old. The triples \((0,1,4),(0,2,5),(1,2,3)\) and their reflection images cover every four-subset of the six anchors, as verified directly. Reflect \(w\) if necessary; this leaves just three representative pin triples, each with \(7^3\) old-label assignments.

For a pin \((i,j,k)\) with scaled radii \(p_0,p_1,p_2\), subtract its first radius equation from its other two:
\[
(C_j-C_i)X+(E_j-E_i)Y=2(p_0-p_1),\qquad
(C_k-C_i)X+(E_k-E_i)Y=2(p_0-p_2).
\]
The determinant \(G\) is nonzero for physical anchors because three distinct circle points are never collinear. Write Cramer's solution as \(X=P/G,Y=Q/G\), and let \(M=2Gp_0+C_iP+E_iQ\), so that \(A=M/(2DG)\). The checker independently verifies both linear equations for each assignment, and the following norm homogenization by rational symbolic cancellation:
\[
2GH(M-2DG)-D(HP^2+4Q^2)=0,\qquad
R_\ell=\frac{M-C_\ell P-E_\ell Q}{2DG}.
\]
Here \(R_\ell\) is the squared radius to anchor \(\ell\). A point with \(A=1\) is the center and is treated separately; \(A=2\) means a point on the original circle, outside the scope of the desired count.

Of the three remaining radii, at least one is old. If at least two are old, at most one new value is needed for the remaining slot. If exactly one is old, the other two must equal the same eighth color. Thus the entire pin feasibility test uses only equalities of prescribed polynomial functions, with all geometric denominators known nonzero.

## Coprime intersections and the generic shared-color graphs

The checker factors a nonzero initial guard for each pin over \(\mathbb Q[q,a]\). It drops components that identically violate a mandatory physical nonzero condition. On each remaining irreducible component \(f=0\), each tested polynomial equality either holds identically modulo \(f\) or defines an isolated intersection \(f=g=0\) with \(g\) nonzero modulo \(f\). The enumeration records the required intersections for pins not generically feasible. It also records any specialization on a generic component where a prescribed new color becomes old, and the pairwise intersections of distinct generic components.

This first stage gives 112 generic curves with 124 pin records, and 23,921 isolated equation pairs. Pins are grouped into reflection orbits by their rational coordinates modulo \(f\). An entirely old pin is unrestricted, while any other pin requires one specific new color. The shared-color orbit capacities are one on 111 curves and two on one. Without sharing the extra color, three orbit classes would be counted on three curves.

For the stronger bound, use the individual points (restoring their reflected images) and the center as vertices. A candidate color \(n\) admits a point exactly when that point is unrestricted or it requires \(n\); the center is admitted when 1 is old or \(n=1\). The color \(n\) is taken from a designated pin value, the value 1, or the squared distance between two unrestricted vertices, including center–pin distances when the center's radius 1 is old. These alternatives are exhaustive: if the new color is not used at an anchor, it must first appear between unrestricted vertices or not be used at all. Two admitted vertices are adjacent exactly if their squared distance is old or equals \(n\). The distance check uses the metric \(X^2/4+Y^2/H\), so every test remains a rational function modulo \(f\).

Any nonidentical equality that could add a vertex or an edge is included in the isolated ledger. For example, a color mismatch between a pin and the selected \(n\) is such an event, as is a failed comparison of an existing edge radius to an old or selected new color when the edge is absent. Evaluations outside that ledger therefore yield no additional vertices or edges. The largest clique is one on 111 curves and two on the remaining curve. At a parameter on no generic curve and outside the ledger, only the center can occur outside the original circle.

The final union comprises 24,674 pairs with no common algebraic component. Indeed \(f\) is irreducible over \(\mathbb Q\) and \(f\nmid g\); a common absolute component together with its conjugacy orbit would force divisibility over \(\mathbb Q\). Bézout bounds each finite intersection by its degree product, here at most 81, and also bounds the number of simultaneous conjugates of each point. This is an exhaustive finite reduction, not an assertion that any exceptional fiber is geometrically feasible.

## Replay

Run the standalone SymPy checker:
\[
\texttt{python verify_six_circle_rectangle_seven_chord_reduction.py}.
\]
The script asserts all stated counts, the full generic clique histogram (111 at one and one at two), and the joint degree bound. All checks are polynomial or rational arithmetic.
