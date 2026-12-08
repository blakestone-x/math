# Complete \(a=1\) geometry of the seven-color \(3\times2\) angular rectangle

Consider a planar set of at most eight distances containing the six distinct unit-circle anchors \(t^{-1},1,t,ut^{-1},u,ut\), with seven squared distances among those anchors. Use the rational angular chart \(a=t+t^{-1}\), \(b=u+u^{-1}\), \(c=tu+(tu)^{-1}\), \(q=(c-a)/(b-2)\). This note covers **every real physical \(q\) at \(a=1\)**, not only rational \(q\).

The number of compatible off-circle points is at most four, and the exact maximum is as follows:

| Maximum | Monic polynomials for \(q\), modulo \(q\mapsto1-q\) |
|---:|:---|
| 4 | \(q^2+5q-2,\ q^2+2q-1,\ q^2+8q-2\) |
| 3 | \(q^2+q/2-2,\ q^2+2q-7/2,\ q^2+q/2-7/2,\ q^2+7q/2-1/2,\ q^2-2\) |
| 2 | Every other physically admissible real \(q\) |

Each listed quadratic contributes its two real roots and their inversions; distinct listed polynomials represent disjoint inversion classes of roots. In particular 12 physical real parameters achieve four and 20 achieve three. No \(\ge17\)-point eight-distance set contains such an \(a=1\) core: at least 13 points would lie on its circle, giving the regular 17-gon by the [nine-circle theorem](nine-concyclic.md), but \(a=1\) makes \(t\) a primitive sixth root and it cannot occur as a ratio of distinct vertices of that polygon.

## Coverage and exact algebraic checks

Outside the [generic rectangle's ledger](erdos132-six-circle-rectangle-seven-chord-reduction.md), the existing generic theorem gives the upper bound two. The explicitly verified family in \(\texttt{verify_six_circle_rectangle_seven_chord_a1_family.py}\) gives a matching pair on the entire physically admissible real \(a=1\) curve.

For the ledger, take every one of its 24,674 coprime pairs \(f,g\) and substitute \(a=1\). Their univariate rational gcd captures all common zeros, including when one of the specializations vanishes identically. Both cannot vanish identically by coprimality. The sweep finds 242 distinct nonconstant monic squarefree gcds. Factor them individually over \(\mathbb Q\) and collect the distinct irreducibles. The sum of degrees is 350, reduced to 337 after removing factors violating a required physical condition. Only factors having a real root are retained, by exact univariate root counting. Replacing \(t\) by \(t^{-1}\) reverses the two anchor rows as point sets and maps \(q\) to \(1-q\); pairing factors by this transformation leaves 57 real inversion-orbits of irreducible polynomials, with degrees \(1:3,\ 2:15,\ 3:14,\ 4:25\).

For each remaining factor \(p\), work over the exact field \(\mathbb Q[q]/(p)\). Every real root of \(p\) has the same equality tests in its real embedding. In the rational scaled coordinates \(X=2\operatorname{Re}(w),Y=\sqrt3\operatorname{Im}(w)\), use the metric \(X^2/4+Y^2/3\). Select three old anchor radii from one of the three representative triples of the generic proof. At least four old incidences exist for any noncentral outsider, so these triples and their reflections cover every case. Solve the radius difference equations, impose the exact norm, and directly verify all six anchor radii in the field. Restore reflected points and deduplicate the geometric coordinates. Handle the center separately; its anchor radius 1 is old.

Each candidate needs at most one extra color at the anchors. For a global extra color \(n\), keep those candidates that use no extra or whose required extra is exactly \(n\). Edges between them must have old squared length or the same \(n\). All necessary \(n\) are among the required vertex values, the edges between two entirely old vertices (including the center), or an arbitrary unused color when no extra is needed. The exact clique search is consequently an equality computation in a number field; it uses no modular reductions or good-prime assumptions.

The maximum is two on 49 of the exceptional inversion-orbits, three on five, and four on three. All eight higher-cap orbits are quadratic, precisely the table above. The degree/cap tally is \((1,2):3,\ (2,2):7,\ (2,3):5,\ (2,4):3,\ (3,2):14,\ (4,2):25\).

## Explicit four-point attainment

For either \(q=-1\pm\sqrt2\), append the following four off-circle points in \((X,Y)\) coordinates:
\[
\left(\frac{-9q-3}{7},\frac{3q+15}{14}\right),\
\left(\frac{-3q+6}{7},\frac{15q+12}{14}\right),\
\left(\frac{-9q+4}{7},\frac{3q-6}{14}\right),\
(0,0).
\]
All outside points and anchors use only the seven old squared lengths together with \(N=(4-9q)/7\). The tiny attainment checker directly verifies all 45 squared lengths in \(\mathbb Q[q]/(q^2+2q-1)\), and the roots are physical. Separately, the analytic generic pair together with the center gives an immediate three-point witness at \(q=1\pm\sqrt2\): its center edges are the shared \(N\) and an old color, respectively (these parameters are represented by \(q^2-2\) under inversion).

## Replay

Put the frozen \(\texttt{verify_six_circle_rectangle_seven_chord_reduction.py}\) and \(\texttt{verify_six_circle_rectangle_seven_chord_a1_complete.py}\) in one directory and run the latter using Python/SymPy, which asserts the full projection and both exceptional lists. Run \(\texttt{verify_six_circle_rectangle_seven_chord_a1_four_witness.py}\) for the standalone four-point attainment check. The generic family has its own symbolic checker, and \(\texttt{verify_six_circle_rectangle_seven_chord_a1_center_three.py}\) verifies its three-point specialization with that family checker as a dependency.
