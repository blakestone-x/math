# Fifty-three phase boxes for the two periodic \((4,2)\) forest charts

**Proposition.** In the N17 seven-edge connected diameter-forest branch, consider only the two periodic alternating \((4,2)\) charts from the [corrected finite reduction](../forest-seven-edge-four-plus-two-finite/README.md): word \(\mathrm{LRLRLR}\), exceptional indices \((0,3)\) or \((1,4)\), and \(2\alpha+\beta=\pi/3\). The first chart has at most 20 candidate phases, and the second at most 33, counted with chart multiplicity. These are exact phase upper bounds, not yet claims that the phases are infeasible. The other 2,307 finite-core charts and other gap profiles are untouched.

## Laurent coordinates and an exact first-radius guard

Set \(z=e^{i\alpha}\), \(\eta=e^{i\pi/3}\), and \(w=\eta z^{-2}\). Compute in the bare Laurent coefficient quotient \(\mathbb Q[\eta]/(\eta^2-\eta+1)\), with conjugation \(z\mapsto z^{-1}\), \(\eta\mapsto1-\eta\). As in the corrected reduction, write each point as \((P+\overline P,P-\overline P)\); its squared metric is \(X^2-Y^2\), four times the Euclidean square. The exact coordinate arrays give the same seven observed squared polynomials in both charts, including unit (scaled to 4), and their Laurent exponents lie in \([-2,2]\).

The first five anchors give ten triples. For each of these there are six choices for each of three known nonunit radii, and one equal-radius recipe; thus 2,170 recipes per chart. Use the corrected residue sample \(p=103,\eta=47,z=2\), with injective observed and zero label residues, distinct anchor residues and all ten sampled triple determinants nonzero.

For a known-radius recipe use its **absolute** first-radius test before inferring an anchor identity. The exact guard can be written without coordinate division: for the three anchor squared distances \(d_{01},d_{02},d_{12}\) and assigned squared radii \(r_0,r_1,r_2\), use the determinant
\[
\det\begin{pmatrix}
2d_{01}&d_{01}+d_{02}-d_{12}&d_{01}+r_0-r_1\\
d_{01}+d_{02}-d_{12}&2d_{02}&d_{02}+r_0-r_2\\
d_{01}+r_0-r_1&d_{02}+r_0-r_2&2r_0
\end{pmatrix}.
\]
Its upper-left Gram block is nonsingular at a noncollinear triple. Subtracting the squared circle equations determines the point; the determinant vanishes exactly when its original first radius is correct, by the Schur complement. The code checks a nonzero residue of this determinant whenever the corrected sample test fails. It is a nonzero Laurent guard with exponents in \([-6,6]\).

If the first radius test passes and the reconstructed residue point is an anchor, the two subtracted equations and injectivity identify all three assigned radii as the actual symbolic anchor radii. The recipe then gives that anchor identically. For the equal-radius recipe no absolute radius is prescribed; a residue anchor identifies equality of all three symbolic radii and also gives the anchor identically.

For another recipe choose two anchor distances with different sampled residues both outside the six known nonunit labels. At a regular physical phase, there is at most one extra distance label, so either these two actual distances agree or one is observed. This gives the same 13 comparison factors as the corrected reduction. They have a common squared Cramer denominator. Keep the 13 **individual numerators**, not their expanded product; each also has Laurent exponents in \([-6,6]\), verified directly. They all have nonzero residues by the choice of comparison. The four remaining recipes per chart are checked by exact cross multiplication: they give a single point identically at unit distance from anchors 0 and 7. They cannot give an exterior point with no core unit incidence.

The corrected disjoint classification is reproduced:

| Chart | First-radius guards | Other guards | Anchor identities | Forced-unit recipes |
|---|---:|---:|---:|---:|
| \((0,3)\) | 2118 | 32 | 16 | 4 |
| \((1,4)\) | 2117 | 33 | 16 | 4 |

## Rational factor incidence on the physical arc

Set \(t=\tan(\alpha/2)\). Since \(0<\alpha<\pi/6\), its physical range satisfies \(0<t<2-\sqrt3<268/1000\). The equality \(\alpha=\beta\) is excluded. Substitute \(z=(1+it)/(1-it)\), \(\eta=(1+i\sqrt3)/2\) into each Laurent comparison. Its conjugation-invariant value, times \(2(1+t^2)^d\) where \(d\) is the maximal absolute exponent, is \(A(t)+\sqrt3 B(t)\) for rational polynomials \(A,B\). The checker forms the coefficients with binomial products and checks that the imaginary terms cancel identically. The rational norm \(A^2-3B^2\) is nonzero and contains every real physical root of the comparison; it can also contain roots in the conjugate embedding, which are kept conservatively. Factor it over the rationals and retain factors with roots in the covering interval. Discard factors dividing the excluded faces \(t(1+t^2)\), \(\cos(3\alpha)=0\), or \(2\cos(3\alpha)=1\) after clearing denominators. The latter two are respectively the aperture endpoint and the repeated-gap value in the physical range.

Apply the same rational projection to all 28 palette-and-zero collision differences and the ten squared triple determinants. Their projected exception list, after the preceding physical exclusions, consists of two quartics in either chart:
\[
t^4-\frac{22}{25}t^2+\frac1{25},\qquad
t^4-6t^2+\frac19.
\]
Each has one root in the covering interval. These are treated as possible exceptional phases, even if only a conjugate norm vanishes there.

Away from this list, each recipe guard is represented by a **set** of rational irreducible factors (one for a first-radius comparison, potentially several for a product guard). Count a factor at most once per recipe, regardless of multiplicity or occurrence in more than one of its comparisons. Different outside points require different recipes, since the anchor triples are noncollinear. At least six of the nine outside points have no unit incidence to the supported core, because at most three further diameter edges exist. Thus at least six distinct recipe guards must vanish, and the irreducible minimal polynomial of the physical \(t\) must occur in at least six sets. This is an incidence filter, not a count of all single-guard roots.

| Chart | Regular factors with incidence \(\ge6\) | Regular root boxes | Exceptional boxes | Total |
|---|---:|---:|---:|---:|
| \((0,3)\) | 18 | 18 | 2 | 20 |
| \((1,4)\) | 30 | 31 | 2 | 33 |

## Replay

Run `python3 verify.py | diff -u replay.txt -` with SymPy 1.14. The receipt lists outward rational brackets at denominator \(10^{12}\), and regenerates the exact irreducible factors and counts. There are no floating-point evaluations or shared-symbol algebraic-number fields in the census.
