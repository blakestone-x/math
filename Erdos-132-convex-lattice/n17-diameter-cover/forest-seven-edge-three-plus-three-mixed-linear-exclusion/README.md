# Mixed first-factor charts linear in one coordinate in the N17 (3,3) branch

## Result and scope

This excludes **375 mixed finite-core chart rows** in the (3,3) seven-edge support case of the Erdős–Pach #132 N17 diameter-forest residual. The first factor of each chart has positive degree in both phase coordinates and degree 1 in at least one of them. The [96 vertical](../forest-seven-edge-three-plus-three-vertical-exclusion/README.md) and [80 horizontal](../forest-seven-edge-three-plus-three-horizontal-exclusion/README.md) chart exclusions are disjoint from this one; there are now 1,103 mixed rows not covered among the 1,654 original finite-core charts. The [(3,3) periodic chart](../forest-seven-edge-three-plus-three-periodic-exclusion/README.md) is separate.

The N17 hypotheses used are at most eight ambient distances, diameter normalized to 1, and a subcubic diameter forest of at most ten unit edges. For a connected seven-edge support of the staircase, its eight endpoints are strict convex-hull vertices and form an induced unit tree. At least six of the other nine vertices have no unit contact to this core, because each unit-contact outside vertex requires a distinct one of the remaining at most three unit edges. Its two distinct positive direction gaps have multiplicities (3,3) and satisfy \(\alpha+\beta<\pi/3\). Write \(z=e^{i\alpha},w=e^{i\beta}\).

## Original chart census

Use the same 75 canonical marked words and initial nine coefficient-ordered cleared squared polynomials as in the [(3,3) finite reduction](../forest-seven-edge-three-plus-three-finite/README.md). A cleared polynomial is the exact squared distance multiplied by \(z^3w^3\); its degree in either variable is at most six. The cleared unit label is \(z^3w^3\).

Before any exchange of variables, factor the 36 differences of those nine polynomials. Restrict to mixed factors whose minimum variable degree is one, and compute all squared-polynomial normal forms by exact lexicographic division by each chosen irreducible first factor. Check the quotient identities and that no remainder term is divisible by the leading monomial. There are 75 trivial cases, 256 cases forcing unit or zero, and two nonfinite \(zw-1\) charts already excluded by the aperture. The 375 charts with at least nine normal forms have the following original degree census:
 
| \((\deg_z,\deg_w)\) | Rows |
|---|---:|
| (1,1) | 34 |
| (1,2) | 122 |
| (1,3) | 48 |
| (1,4) | 1 |
| (2,1) | 116 |
| (3,1) | 54 |

Only after selecting a chart, if needed exchange the coordinates and complement the three marks. In the resulting coordinates \(f=A(z)w-B(z)\), with \(\gcd(A,B)=1\) by irreducibility. At any phase \(A(z)\ne0\), so \(w=B(z)/A(z)\).

## Exact univariate projection and physical guards

Substitute this expression for \(w\) into all cleared squared polynomials, multiplying by the same \(A(z)^6\) to obtain ordinary rational-coefficient univariate numerators. Remove their common polynomial divisor; it is nonzero at any physical phase because the original cleared unit numerator is nonzero there. There are still at least nine distinct forms because rational substitution realizes the function field of the linear chart. Choose any nine (the checker chooses a deterministic degree and coefficient order), so every admissible \(z\) is a zero of one of their 36 pair differences.

For a difference polynomial, discard its lowest monomial power of \(z\), and intersect it with its reciprocal by exact gcd. This is a necessary filter: at a unit root the conjugate is the reciprocal and the coefficients are rational. Factor these gcds over \(\mathbb Q\), reconstructing each factorization. A nonreal unit root of a rational monic irreducible \(P\) requires \(P\) palindromic of even degree, since a non-palindromic or odd-degree reciprocal alternative forces real endpoint roots. The trace polynomial \(H\) is obtained from \(z^{-\deg(P)/2}P(z)=H(z+z^{-1})\). A physical root requires a real \(H\)-root in the enclosure \([1,2]\). The 8,932 projected factor rows then specialize over explicit coefficient quotients \(\mathbb Q[z]/(P)\); the checker constructs bare ANP coefficients with their monic moduli and asserts the actual generator modulus (no reused symbolic number-field generator).

In each such quotient evaluate \(w=B/A\) and the exact palette of cleared numerator values, normalize them by the unit numerator, and impose the obvious nonzero/distinct-angle and unit conditions. Conjugation is exactly \(z\mapsto z^{-1}\). A formal nonunit becoming the unit, a zero, or more than eight distinct labels excludes the corresponding phase. These exact quotient tests leave 58 rows.

For each late row, real angle and metric signs are determined without approximate complex roots. Put \(x=z+z^{-1}\). If \(g=\sum_j a_jz^j\) in normalized field form is invariant under conjugation, express it in \(\mathbb Q[x]\) by averaging \(g\) with its conjugate:
\[
g=\frac12\sum_j a_j(z^j+z^{-j}),
\]
and reduce the Chebyshev expansion modulo \(H(x)\). This real-subfield representation is exact. Indeed \(z\) solves \(z^2-xz+1\), conjugation is nontrivial and fixes \(x\), and thus \(H\) is the irreducible real minimal polynomial of degree half that of \(P\). Isolate every real \(x\)-root in \((1,2)\) rationally and determine the sign of each nonzero reduced test polynomial by refining until its isolating interval has no root of the test polynomial. This terminates by coprimeness; when \(H\) has a rational root it is evaluated directly. The strict tests on \(w\) are
\[
w+\bar w>1,\qquad
\frac{w-\bar w}{z-\bar z}>0,\qquad
\frac{(zw)^3-(\overline{zw})^3}{z-\bar z}>0 .
\]
The first two put \(\beta\) in \((0,\pi/3)\). Now \(3(\alpha+\beta)\in(0,2\pi)\), so the last test puts the sum strictly below \(\pi/3\). The test also requires every nonunit width to be strictly between zero and one. This leaves 13 physical chart rows.

## Exact exterior completion, including common hidden labels

For each of the 13 rows construct the eight anchors in the explicit coefficient quotient from the actual marked word and the quotient values of \(z,w\). Use doubled coordinate pair \((a,b)=(P+\overline P,P-\overline P)\), so four times squared distance is \((\Delta a)^2-(\Delta b)^2\). The observed palette computed directly from these anchor pairs is checked to match the previously obtained quotient palette after this scale change.

Let \(h\) be the number of potentially hidden labels (eight minus the total observed labels, including unit). No actual row here has \(h>1\); the code allows up to two. For \(h=0\), three fixed anchors suffice to specify a recipe of known nonunit radii. For \(h>0\), among any \(2h+3\) specified anchors a unit-free outside point must have three known nonunit radii or three equal hidden radii. The second recipe is a circumcenter. Thus a finite list of three-anchor recipes covers all the required exterior points, and because every selected triple of strict hull vertices is noncollinear, each recipe gives at most one solution. The exact linear equations arise by subtracting the first squared-radius equation from each of the other two.

Choose a prime and a root of the fixed univariate modulus modulo that prime. The checker verifies all rational denominators in the modulus, anchor coordinates and palette, injectivity of the observed labels and zero, and invertibility of each recipe triple's determinant. The reduced solution must satisfy the **first unsubtracted radius** when prescribed, before any residue-anchor test. Without that condition a simultaneous offset in all three radius labels could masquerade as an anchor. All surviving anchor cases are also checked symbolically to be exact anchor identities. An unspecified hidden level can reduce to anything, including a known level, zero or unit; the filter merely requires at most \(h\) distinct unknown residues. Lift the remaining recipes to the exact algebraic quotient, deduplicate their exact coordinates, and keep only points with no unit distance to the core and at most \(h\) algebraic unknowns. Every genuine exterior point with no unit contact belongs to this set. The argument transfers to every physical embedding of the same field because the exact labeled linear equations have the same algebraic coefficients.

Eleven chart rows have fewer than six such exact lifts (in fact at most one). The final two rows are the \(\mathrm{LRLRLR}\) marked support \((0,2,4)\) in the two coordinate-elimination orientations with
\[
P(z)=z^4-\frac{20}{13}z^3+\frac{15}{13}z^2-\frac{20}{13}z+1.
\]
Both see seven observed labels, so \(h=1\), and both have exactly six eligible individual lifts, counted only after the exact absolute-radius and hidden tests above. All six would therefore have to be present. In either orientation their distances to the anchors require **three distinct unknown algebraic labels**, contradicting the common budget of one. The checker computes this union exactly; no comparisons between two exterior vertices are needed. For example, in the four-times-squared metric the three hidden labels have coefficient vectors in the ordered basis \(z^3,z^2,z,1\) given by
\[
(56/9,-1120/117,112/117,700/117),\quad
(-4/3,80/39,-8/39,184/39),\quad
(8/3,-160/39,16/39,100/39).
\]
Their differences are nonzero in the checked degree-four coefficient quotient, hence remain distinct in every embedding. This finishes all 375 chart rows in the tranche.

## Replay

Run `python verify.py` with Python 3.12 and SymPy 1.14. The checker regenerates the original first-factor census, exact univariate projections and quotient palettes, exact real angle/sign tests, and all modular/exact-lift completions. Results for the other 1,103 mixed finite-core charts are not part of the packet.
