# Finite reduction for the seven-edge (3,3) gap branch of the N17 diameter forest

## Scope

Consider the Erdős–Pach #132 seventeen-point diameter-forest residual: maximum diameter degree at most three, at most ten diameter edges, and at most eight ambient distances. Choose seven connected diameter edges, not necessarily consecutive in the full staircase. Order their unit directions in the projective semicircle, and suppose their six consecutive gaps have exactly two values \(\alpha,\beta\), each used three times.

There are only finitely many normalized supported endpoint geometries in this branch; the exact checker gives the conservative upper bound **3,465,186** parameter pairs across canonical marked words. The one continuous chart that survives the core-only tests is cut to a finite set by the required exterior points. This does not exclude all finite candidates.

Together with the [(4,2) finite reduction](../forest-seven-edge-four-plus-two-finite/README.md) and the [(5,1) exclusion](../forest-seven-edge-five-plus-one-complete/README.md), this proves finiteness for **all** two-gap profiles of a connected seven-edge support in the stated N17 residual.

## Core ledger

Use the [diameter staircase](../diameter-forest-staircase/README.md). Selected connected edges have no \(B\)-step in their own ordered word, even if other edges were omitted, because after both endpoint lists increase the old vertices cannot recur. With maximum degree three, no \(LLL\) or \(RRR\) subword occurs. Their eight endpoints are strict convex-hull vertices and hence no three are collinear. They have exactly the seven selected unit pairs: any additional unit pair between anchors would create a cycle in the ambient forest.

Put \(z=e^{i\alpha},w=e^{i\beta}\), begin with first \(A=0,B=1\), and construct unit direction prefixes by successive multiplication by the two chosen gap factors. At \(L\) add the old prefix minus the new one to the \(A\)-coordinate; at \(R\) add the new minus the old to the \(B\)-coordinate. If \(D\) is the difference of two anchor coordinates, then its square length is \(D(z,w)D(z^{-1},w^{-1})\); multiply all such Laurent polynomials by the common monomial \(z^3w^3\), preserving their equalities at every unit-circle phase. Every resulting ordinary polynomial has total degree at most 12, and the cleared unit label is \(z^3w^3\) itself.

Enumerate marked words up to reversal, exchange of endpoint sides, and exchange of the two gap labels (both have multiplicity three, so complementing the three marked positions is allowed). This gives 75 orbits. Each has at least ten distinct formal squared polynomials. Choose nine by the checker's exact coefficient ordering. At a physical phase with at most eight values, some pair difference must vanish. Factor all those pair differences over \(\mathbb Q[z,w]\). Drop monomial factors \(z,w\) (both nonzero), and drop \(z\pm1,w\pm1,z-w\) (the angles lie in a strict aperture and are different). For each remaining irreducible \(f\), compare the polynomial values by their canonical multivariate lexicographic remainders upon division by \(f\). The checker verifies each quotient identity and that no remainder term is divisible by the leading monomial of \(f\); this is exact normal-form reduction, not independent heuristic partial remaindering.

Discard a chart if a formal squared label becomes identically zero modulo \(f\) or if a formal label distinct from the unit becomes identically unit modulo \(f\). Among the other charts, if at least nine residue classes still remain, choose nine representatives. A true \((z,w)\) must make one of their 36 pair differences vanish; none of those differences is divisible by \(f\). In particular the two plane polynomials are coprime over the algebraic closure: a common absolute factor and all of its Galois conjugates would yield a common rational factor. Ordinary plane Bézout bounds the finite solutions by the product of the degrees. This gives the conservative per-chart estimate \(36\cdot 12\deg f\). Summed across 1,654 finite charts, this contribution is **3,464,208** parameter pairs.

The other initial factors yield 262 trivial-angle branches, 791 forced-unit or zero branches (77 among the at-most-eight-remainder charts), and exactly four residual core curves:

| Marked word; zero-based beta indices | Irreducible factor |
|---|---|
| \(\mathrm{LRLRLR};(0,2,4)\) | \(wz-1\) |
| \(\mathrm{LRRLLR};(0,3,4)\) | \(wz-1\) |
| \(\mathrm{LRLRLR};(0,2,4)\) | \(\Phi_5(wz)\) |
| \(\mathrm{LRRLLR};(0,2,4)\) | \(\Phi_{10}(wz)\) |

Here \(\Phi_j\) denotes the \(j\)th cyclotomic polynomial. As \(0<3(\alpha+\beta)<\pi\), the first three branches are impossible: the argument of \(wz\) is strictly between 0 and \(\pi/3\), but a primitive fifth root starts at argument \(2\pi/5\) and 1 requires zero here. The last branch has \(wz=\eta=e^{i\pi/5}\), since this is the only primitive tenth-root choice in that range. This branch has eight distinct normal forms, including the unit.

## The one periodic chart and its exterior obstruction

On the last chart put \(w=\eta z^{-1}\); the coefficient field is \(\mathbb Q(\eta)\). This is an exact presentation of the function field of \(\Phi_{10}(wz)=0\), because the change on the nonzero torus from \((z,w)\) to \((z,wz)\) is invertible. The gap sequence \(w,z,w,z,w,z\) alternates; its prefix vectors are \(\eta^j\) at even positions and \(\eta^{j+1}z^{-1}\) at odd positions. Thus each coordinate Laurent polynomial has \(z\)-exponents in \([-1,0]\) before conjugating. Write
\[
(a,b)=(P+\overline P,P-\overline P)
\]
for a point \(P\), where conjugation in the formal expressions sends \(z\) and \(\eta\) to their reciprocals. These two scaled coordinates have exponents in \([-1,1]\). Four times squared Euclidean distance in these coordinates is
\[
Q(a-a',b-b')=(a-a')^2-(b-b')^2.
\]
Each anchor label (now four times squared) is a Laurent polynomial in \([-2,2]\). Distinctness of all eight generic labels and zero follows also from the injective modular sample below, together with the upper bound of eight formal normal forms on the curve. We count any coincidences of these labels or zero at special phases separately.

A candidate N17 configuration has nine points outside the core; at most \(m-7\le3\) can meet an anchor at distance 1, each needing a different unselected unit edge. At least six exterior points are therefore unit-free to the anchors. In a phase with eight observed labels, all their anchor radii belong to the seven known nonunit labels. Fix anchor indices \((1,2,3)\) measured from zero in the concatenated \(A\)-list then \(B\)-list. There are \(7^3=343\) ordered radius assignments to this triple. Subtracting the first quadratic equation from each of the other two gives a linear system for the scaled coordinates, with a unique solution at every physical phase because the triple is noncollinear. For any given phase, different exterior points cannot arise from the same recipe.

The checker reduces Laurent expressions at \(p=101\), \(\eta=6\), \(z=18\) (thus \(w=34\)). It verifies the cyclotomic equation, nonzero denominators, eight distinct anchor coordinate residues, injectivity of the observed and zero label residues, and the nonzero triple determinant. It solves all 343 systems modulo \(p\). The assignments divide into:

* **341 first-radius obstructions.** The candidate does not even have the first assigned radius to anchor index 1. The corresponding distance-minus-first-radius numerator is a nonzero Laurent polynomial, witnessed by the residue.
* **One anchor identity.** The candidate residue equals an anchor and has all three prescribed radii, since the first matches and the last two follow from the subtracted equations. Injectivity of the observed and zero label residues identifies these assigned values with the three *fixed symbolic* distances of that anchor. In the function field the same unique linear solution is therefore the anchor itself; it can never supply an exterior point at a nondegenerate phase.
* **One retained recipe.** No claim that this recipe is impossible is needed. It can supply at most one candidate point at any phase.

All residue operations lift soundly to the rational functions in the coefficient field: the sample inverts only nonzero \(z,\eta\) in the prescribed Laurent expressions, and the explicitly checked nonzero triple determinant for the linear recipes. A guard numerator that evaluates nonzero under this reduction cannot be identically zero. No inference of distinctness of real candidates from distinct modular residues is used.

## Explicit combined bound

The metric factors above bound the exponents of all squared anchor values in \([-2,2]\). Include every pair among the eight generic labels and zero as a potential collision; the \(\binom{9}{2}=36\) nonzero differences contribute at most \(36\cdot4=144\) exceptional nonzero parameters. The triple determinant has exponents in \([-2,2]\); for a fully conservative bound include all zeros of its norm to \(\mathbb Q(z)\), whose exponents lie in \([-8,8]\) because the \(\eta\)-field has degree four. This adds at most 16 roots, though a physical strict-hull triple never has an actual zero determinant. Laurent denominators in the anchor and palette expressions are powers of nonzero \(z,\eta\).

A recipe Cramer's-rule numerator has exponents in \([-3,3]\), and its denominator is the determinant. Squared distance to any anchor over this squared denominator thus has numerator range \([-6,6]\). Comparing to a known label retains that exponent range after clearing the common denominator (each label is in \([-2,2]\) and the squared determinant is in \([-4,4]\)). A first-radius guard has at most 12 nonzero roots. To have six physical unit-free exterior points, of which at most one can come from the retained recipe, at least five distinct guarded recipes must succeed. Count their root incidences **with recipe multiplicity**, even if different recipes have the same guard polynomial. Thus the bound from the periodic chart is
\[
36\cdot4+16+\left\lfloor\frac{341\cdot12}{5}\right\rfloor=978,
\]
and \(3\,464\,208+978=3\,465\,186\) overall.

For a fixed supported geometry, the standard eight-anchor finiteness argument from the [(4,2) packet](../forest-seven-edge-four-plus-two-finite/README.md) also gives finitely many possibilities for the rest of the N17 configuration. The strict convex eight anchors have at least five observed labels by the convex eight-point distance theorem and the no-eight-cocircular exclusion. At most three labels are hidden. An outside point with two known radii lies in the intersection of two known circles; otherwise at least seven of its radii are hidden, and three must be equal, giving a circumcenter. This includes points with unit anchor contact, as well as all exceptional palette-collision phases.

## Replay

Run `python verify.py` with Python 3.12 and SymPy 1.14. The checker enumerates all marked words, verifies the quotient identities and the chart partition, checks the overdetermined exterior recipe test in exact finite arithmetic, and prints the conservative finite caps. No numerical geometry is used in the proof.
