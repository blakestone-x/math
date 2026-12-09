# No seven-edge (5,1) gap support in the N17 diameter forest

## Scope

In a hypothetical 17-point counterexample to Erdős–Pach #132 in the diameter-forest residual, suppose seven selected diameter edges form a connected subgraph. Normalize diameter to 1 and order the selected edges in the projective semicircle of the staircase construction. Its six consecutive ordered direction gaps cannot consist of one value \(\alpha\) repeated five times and one different value \(\beta\). The selected edges need not be consecutive in the full staircase. The hypotheses used here are: the diameter graph is a forest of maximum degree at most three with at most ten diameter edges; the whole set uses at most eight distances. No count of the common distances beyond these conditions is used.

The selected connected edges form a tree on eight strict hull vertices. They are induced among those eight anchors, because any other diameter pair between their endpoints creates a cycle. Thus every formally nonunit pair of anchors is required to have distance strictly between 0 and 1. At most three of the nine exterior points can have any unit distance to an anchor, each requiring one of the remaining \(m-7\le3\) diameter edges. Hence at least six exterior points must use only nonunit distances to the eight anchors. We combine the finite algebraic phase reduction with an exact finite external-pool bound.

## Exact projection

Use the marked-word parametrization from the [finite phase packet](../forest-seven-edge-five-plus-one-finite/README.md). With \(z=e^{i\alpha}, w=e^{i\beta}\), each squared distance is an integer Laurent polynomial in \(z,w\). Clearing denominators by the common factor \(z^5w\) gives a set of ordinary polynomials \(d_i\) of degree at most two in \(w\). The selected unit pairs have the common formal polynomial \(u=z^5w\). Discarding formal duplicate polynomials can never create an exclusion.

Select nine formal classes. At a phase with at most eight distances at least one of their 36 differences vanishes. Factor each over \(\mathbb Q[z,w]\), and let \(f\) be a nonmonomial irreducible factor. The same exact marked-word and lexicographic normal-form ledger as in the finite packet gives 1,150 candidate finite-intersection charts. This representative ordering yields 146 incidences of trivial factors \(z\pm1,w\pm1,z-w\). Those factors and the 44 nontrivial curve incidences violate the strict aperture, as described in the finite packet. In particular the continuous exceptions are not ignored in the projection. If residues on \(f=0\) still give at least nine classes, choose nine representatives. At least one pair difference \(q\) between those nine must vanish, with \(q\) not divisible by \(f\). For nonvertical \(f\), a true \(z\) is a root of at least one resultant \(R(z)=\operatorname{Res}_w(f,q)\), allowing extra leading-coefficient roots. Removing monomial factors from \(q\) is harmless since \(z,w\ne0\). The code uses direct degree-at-most-two determinant formulas, including the cases when either polynomial is independent of \(w\). For a vertical \(f\), use its own univariate factor instead.

If a monic irreducible factor \(P(z)\) over \(\mathbb Q\) has a nonreal unit root, it also has the reciprocal of that root as a root, because the coefficients are real. Its reciprocal polynomial is therefore proportional to \(P\). Unless \(P=z\pm1\), this implies that \(P\) has even degree and is palindromic: an antipalindromic polynomial has root 1, and a palindromic polynomial of odd degree has root \(-1\). Write
\[
z^{-\deg(P)/2}P(z)=H(z+z^{-1}),\qquad H\in\mathbb Q[x],
\]
using the recurrence \(C_0=2,C_1=x,C_{j+1}=xC_j-C_{j-1}\) for \(z^j+z^{-j}\). The aperture forces \(x=2\cos\alpha\) to lie strictly between \((1+\sqrt5)/2\) and 2. Determine whether a real root of \(H\) lies there using exact real isolation. The verifier starts below this interval at \(809/500\); it rejects \(H=x^2-x-1\), and for all other irreducible factors refines any interval overlapping the lower quadratic boundary. There is no ambiguous common endpoint: \(H\) is irreducible when \(P\) is, since a factorization of \(H\) lifts by the \(C_j\) formula to one of \(P\).

For each such candidate \(P\) we also use a cheap necessary rank test. Make a graph on **all** classes modulo \(f\) with an edge between two classes if their \(w\)-resultant against \(f\) is divisible by \(P\). If the actual distances at some phase coincide, their two classes are joined in this graph by necessity of the resultant. Thus a candidate phase with at most eight true distinct distances can have at most eight graph components. We do not assert that each such graph component consists of actual equal distances. Vertical charts bypass this cheap test.


## Explicit field specialization

For each candidate \(P(z)\), specialize using the coefficient quotient \(K=\mathbb Q[z]/(P)\). The implementation uses explicit ANP operations with the monic rational coefficient list of \(P\) as the modulus; it asserts the modulus of the formal element \(z\) on every such construction. It does not use an `AlgebraicNumber` or `AlgebraicField` constructor with symbolic generators. This is essential: SymPy 1.14 can cache two such constructors with the same symbolic generator as one field even when their supplied polynomials differ.

In \(K[w]\), if the specialized chart equation vanishes identically (a vertical chart), there are still at least nine distinct specialized forms because \(P\) is the vertical chart factor. Start instead with each pair difference between nine of them. Otherwise the specialized polynomial has degree at most two. Work recursively with each nonconstant \(D(w)\) supplied by the chart. A root equal to \(0,1,-1,z,z^{-1}\) is impossible by nonzero strict apertures, \(\beta\ne\alpha\), and \(0<\alpha+\beta<\pi\). Remove those roots. The involution \(z\mapsto z^{-1}\) agrees with conjugation at all admissible embeddings. A unit \(w\) must satisfy both \(D(w)=0\) and \(w^{\deg D}\overline{D(1/w)}=0\); for the quadratic branch intersect by the exact coefficient gcd.

For a degree-one \(D\) substitute its precise field root and check that its evaluated metric spectrum has at most eight values. For degree two compare by univariate polynomial remainder modulo \(D\), which is canonical. When at least nine residue classes remain, intersect with the differences among nine of them by exact gcd. Every such new gcd decreases degree since representatives were incongruent. Reject a polynomial if a formally positive distance is identically zero modulo it, or if a formally nonunit distance becomes identically unit modulo it. Formal nonunit incidences are retained separately from deduplication after specialization. This sometimes immediately excludes phases that would otherwise appear in a shorter distance spectrum.

## Exact real phase guards

The real subfield of \(K\) is represented by \(x=z+z^{-1}\), whose minimal polynomial is \(H(x)\) from the projection step. Express each conjugation-invariant field element in the basis \(1,x,\ldots,x^{\deg H-1}\) by an exact rational linear solve; verify the entire embedding vector equality. For each root of \(H\) in the angular enclosure, rationally isolate it. To determine the sign of a nonzero reduced real test polynomial at that root, bisect its isolating interval until it contains no root of the test, or evaluate directly when the isolated root is rational. Distinct reduced polynomials cannot share a root with \(H\).

For a linear terminal, test \(w\overline w=1\), \(w+\overline w>1\), and \((w-\overline w)/(z-z^{-1})>0\), which certify \(0<\beta<\pi/3\). Then \((z^5w-\overline{z^5w})/(z-z^{-1})>0\) is necessary and sufficient for \(5\alpha+\beta<\pi\) in this aperture, since the sum lies strictly between 0 and \(4\pi/3\). Test every nonunit squared length strictly between 0 and 1.

For quadratic terminals put \(R=(z-z^{-1})/2=i\sin\alpha\) and \(w=(1+Rr)/(1-Rr)\) with \(r=\tan(\beta/2)/\sin\alpha\) real. Multiply \(D(w)\) by \((1-Rr)^2\). Its real and scaled imaginary parts have coefficients in the real subfield, and a true \(r\) must be a root of both. Intersect them by exact gcd. A linear resulting polynomial lifts back to exact \(w\in K\). For a quadratic \(r^2+Ar+B\) use discriminant \(\Delta=A^2-4B\). The polar constraints are
\[
r>0,\quad 1+3R^2r^2>0,\quad
\frac{z^5-z^{-5}}{2R}\,(1+R^2r^2)+(z^5+z^{-5})r>0.
\]
These give the small positive exceptional angle and the required aperture; the common denominator \(1-R^2r^2\) is positive. Each squared length and its difference from 1 also give quadratic sign tests upon multiplying by that positive denominator, since the original squared Laurent forms have \(w\)-powers only \(-1,0,1\). Reduce every test modulo the quadratic equation. At \(r=(-A\pm\sqrt\Delta)/2\), the reduced value is \(C\pm E\sqrt\Delta\); its sign is determined exactly by the signs of \(C,E,\Delta,C^2-E^2\Delta\). This entails no approximate sampling of either angle.

## Exterior completion


Every phase admitted by the strict real guards observes all eight distance labels (including unit). Thus every external point with no unit contact to the anchors must choose its anchor radii among the seven known nonunit radii; there are no hidden labels. The following modular test is the same fixed-three-anchor recovery as in the [monochromatic packet](../diameter-forest-monochromatic-seven-edge/README.md). Solve circles by subtraction of the first of three prescribed squared radii. The resulting two linear equations give one possible point for each assignment of radii to the three anchors. Upon modular reduction the equations still hold, and it suffices to find zero residue points with these radii to all eight anchors. The checker obtains zero in all eight supports, so it does not need to infer bounds on real point counts from possibly coincident candidate residues.

For a field-linear phase, construct the complex anchor coordinates and their conjugates from the staircase and convert them into the real coordinate pair \((a,b)=(2\Re p,\Im p/\sin\alpha)\) using the \(x\) basis. Four times squared Euclidean distance is \((\Delta a)^2+(4-x^2)(\Delta b)^2\). To define the residue map \(x\mapsto x_0\) at prime \(p\), the checker chooses a root of \(H\) modulo \(p\) and verifies invertibility of every rational denominator in the **reduced** coefficient representations of \(H\), the anchor coordinates, \(4-x^2\), and the nonunit squared palette (using four times squared lengths). These elements then lie in the subring \(\mathbb Z_{(p)}[x]\), where the coefficient rational denominators are prime to \(p\). The sole additional denominator in solving for the new point is the determinant of the subtracted linear equations; the checker chooses a triple with nonzero determinant modulo \(p\) and explicitly inverts it. Unit and zero have integer representation. Their residues and the nonunit labels are all verified pairwise distinct, and \(4-x^2\) is checked nonzero at the residue. No inversions of unknown hidden radii are involved.

A quadratic terminal has field presentation \(\mathbb Q[z,w]/(P,D)\) with \(D=w^2+B(z)w+C(z)\). Before using this as a field the checker verifies a simple root \(z_0\) of \(P\) modulo some odd prime \(p\) and a nonzero nonsquare value of the discriminant \(B^2-4C\) there (by Euler's criterion), checking all coefficient denominators are prime to \(p\). By Hensel lifting this root provides an embedding \(\mathbb Q[z]/(P)\hookrightarrow\mathbb Q_p\). A square root of the discriminant would be a \(p\)-adic unit and have a nonzero square residue, impossible. Thus \(D\) is irreducible in the base field, and every physical pair \((z,w)\) is an embedding of this same tower. The verifier explicitly computes in its degree-two coefficient quotient with multiplication
\[
(a+bw)(c+dw)=(ac-bdC)+(ad+bc-bdB)w.
\]
Generate conjugate direction coordinates via the reciprocal steps \(z^{-1}\) and \(w^{-1}=(-B-w)/C\), with the inverses checked in the exact tower. Scale the anchor coordinates as above using \(z-z^{-1}\ne0\) algebraically; the same metric factor is \(4-(z+z^{-1})^2\).

The actual completion reduction may use a different prime or root of \(P\). It verifies simultaneous roots \(z_0,w_0\) of \(P,D\), with \(z_0,w_0,C(z_0)\ne0\) and \(4-(z_0+z_0^{-1})^2\ne0\), so also \(z_0-z_0^{-1}\ne0\). Thus the reciprocal steps and vertical coordinate scaling have invertible denominators. It checks all rational denominators in the reduced two-coefficient representations of the anchors, labels, \(B,C\), \(P\), and the metric factor, then requires the same determinant and injective-label tests as the linear proof. This defines reduction on every coefficient actually used to solve the new-point equations. Whenever the real phase guard tests multiple isolating intervals or quadratic signs, this final modular test applies to **every** embedding of that \(P,D\) into the complex numbers: the exact anchor equations and equality of their known algebraic radii transport by the field embedding, and a true candidate solves one of the same finite collection of three-line assignments over the abstract field.

The two quadratic tower witnesses are:
 
| \(P\) | \(D\) | nonsquare-discriminant \((p,z_0,\Delta)\) | completion \((p,z_0,w_0)\) |
|---|---|---|---|
| \(\Phi_{18}\) | \(w^2-z\) | \((127,24,96)\) | \((109,4,2)\) |
| \(\Phi_{22}\) | \(w^2+(z^4-z^3+z^2-z)w-z^5\) | \((199,11,48)\) | \((199,74,48)\) |

The scan has 39 marked word orbits, 1,150 finite charts, 8,867 aperture-compatible projection rows, 1,273 collision-rank rows, and 39 raw field rows (30 linear and 9 quadratic). Exact metric and angular tests leave six linear and two quadratic physically feasible algebraic supports, all with zero possible exterior points not incident to the selected unit tree. Since the ambient N17 support would require at least six such points, all these phases are excluded.

## Replay

Run `python verify.py` (Python 3.12, SymPy 1.14). The verifier re-enumerates all case charts and prints all accepted field-embedding guard and reduction receipts. Run with `--detail` for the projection counts by marked word. The main result is a finite exact completion proof, not a claim that the eight endpoints by themselves must determine nine distances.

