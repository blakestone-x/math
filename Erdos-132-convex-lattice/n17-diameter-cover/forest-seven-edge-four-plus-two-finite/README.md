# Finite reduction for the seven-edge (4,2) gap branch of the N17 diameter forest

**Correction.** This revises the modular exterior test from batch 681. Two recipes in each periodic chart were previously counted as anchor identities before checking their first assigned radius. They instead give nonzero first-radius guards. The finite result is restored with the corrected test and the stronger bound below. The finite core chart count and other gap profiles are unchanged.

## Scope and result

This packet concerns the seven-edge connected support branch of the Erdős–Pach #132 seventeen-point diameter-forest residual. Keep the established hypotheses: maximum diameter degree at most three, at most ten diameter edges, and at most eight ambient distances. Choose any connected seven diameter edges, not necessarily consecutive in the full staircase. This pack treats precisely the pattern in which their own six ordered projective direction gaps have two values, \(\alpha\) occurring four times and a distinct \(\beta\) occurring twice.

There are finitely many possible normalized supported endpoint configurations for this branch. The checker gives the deliberately loose explicit bound **4,922,048** on normalized parameter pairs, counted over canonical marked words (with possible duplications); for each fixed supported endpoint configuration the remainder of the N17 point set has a finite extension pool by the eight-anchor argument below. No claim that all these finite phases are excluded is made. In fact two core-only continuous chart types survive the eight-distance algebra until the N17 exterior-point count is used.

## Marked words and the finite core charts

Use the projective seam and monotone endpoint lists of the [diameter staircase](../diameter-forest-staircase/README.md) as in the [preceding seven-edge reduction](../diameter-forest-monochromatic-seven-edge/README.md). The selected connected edge set still has a staircase without component breaks, and no \(LLL\) or \(RRR\) subword. Its eight anchors are strict convex hull vertices. Their selected unit tree is induced, since any additional diameter between them would close a cycle. In particular every squared distance except the seven selected unit pairs is strictly between 0 and 1. Normalize by making the first \(A\)-endpoint 0 and the first direction 1.

Let \(z=e^{i\alpha},w=e^{i\beta}\); then
\[
0<\alpha,\beta<\pi/3,\quad 4\alpha+2\beta<\pi,\quad\alpha\ne\beta.
\]
Starting from the unit vector 1, form prefixes by multiplying by \(z\) at ordinary marked-word positions and \(w\) at the two exceptional positions. An \(L\)-step adds the old vector minus the new one to the \(A\)-endpoint; an \(R\)-step adds the negative of this difference to the \(B\)-endpoint. The squared distance of two endpoints whose coordinate difference is \(D\) is \(D(z,w)D(z^{-1},w^{-1})\). Multiply all squared Laurent polynomials by \(z^4w^2\): this preserves equality at every phase, makes the unit label \(z^4w^2\), and gives ordinary polynomials with total degree at most 12 since all exponents after clearing lie in \([0,8]\times[0,4]\).

Modulo simultaneously interchanging letters and reversing all positions, the exact enumeration has 105 marked-word orbits. Each has at least 11 distinct formal squared polynomials. Select nine in the explicitly ordered coefficient-vector list; in a support with at most eight labels at least one of their pairwise differences must vanish. Factor those differences over \(\mathbb Q[z,w]\), dispensing with monomial factors \(z,w\) (nonzero) and trivial factors \(z-1,w-1,z+1,w+1,z-w\) (excluded by aperture or distinctness). For each remaining irreducible \(f\), compute the lexicographic normal forms of *all* formal squared polynomials modulo \(f\). The source directly checks each division identity and verifies that no remainder term is divisible by the leading monomial of \(f\); the single polynomial \(f\) constitutes a Gröbner basis for its principal ideal. This is canonical multivariate reduction, not independent partial remaindering via `Poly.rem`.

A branch fails immediately if any formal squared value becomes 0 identically modulo \(f\) or any formal value different from the unit label becomes congruent to it. There are 1,072 such branches (including 120 with at most eight normal forms). If at least nine normal forms remain, choose nine. Some second difference among them must vanish, and this difference is not divisible by \(f\). This gives at most 36 pairs of coprime plane polynomials per chart, with both degrees bounded by 12. Coprimeness over \(\mathbb Q\) implies coprimeness over \(\overline{\mathbb Q}\) (hence \(\mathbb C\)) here: a shared absolute factor would have a whole Galois orbit of common factors, giving a rational factor. By plane Bézout each such pair has at most the product of the total degrees in distinct finite complex solutions. The 2,307 finite charts together contribute at most **4,879,872** pairs by summing \(36\cdot12\deg f\).

## The six residual core curves

The six charts with at most eight normal forms *and* no forced zero or extra unit are exactly:

- \(wz-1\) in one marked word;
- \(wz^2-1\) in two;
- \(w^2z^4+wz^2+1\) in one;
- \(w^2z^4-wz^2+1\) in the two alternating marked words \(\mathrm{LRLRLR}\) with exceptional indices \((0,3)\) or \((1,4)\), starting at zero.

The first three equations fail in the strict physical chamber, since \(0<\alpha+\beta<\pi\) and \(0<2\alpha+\beta<\pi/2\); \(wz^2\) in the third equation would have first positive argument \(2\pi/3\). In the last two charts the same range implies \(wz^2=\eta=e^{i\pi/3}\). Write \(w=\eta z^{-2}\), and now work exactly over \(\mathbb Q(\eta)(z)\), with \(\eta^2=\eta-1\). This substitution is the rational presentation of the curve's coefficient function field: use the bare pair \(a+b\eta\), with both coefficients in the rational function field of \(z\). No abstract algebraic-field constructor with reused formal symbols is used.

Each periodic chart has seven generically distinct values, including 1. The checker verifies this in the exact rational function field and verifies pairwise distinct residues of these values and 0 at the sample \(p=103,\eta=47,z=2\) (squared distances are multiplied by 4 in the exterior test). Outside possible collisions among these eight values, at most one ambient distance label is hidden from the eight anchors.

## Exterior recipes and generic obstructions

There are nine points outside the seven-edge support, and at most three of them can have any unit distance to one of its anchors because only \(m-7\le3\) diameter edges remain and different outside points require different such edges. Thus at least six exterior points have only nonunit distances to the anchors. Fix the first five anchors, ordered by the two endpoint lists concatenated. Any exterior point without unit contact has three known nonunit radii among these five, or three occurrences of the one possible hidden radius. For each of the ten anchor triples, enumerate the \(6^3\) ordered known radius assignments and one equal-radius recipe (the circumcenter construction). There are 2,170 recipes over the rational function field. Subtracting squared equations in each triple gives a two-equation linear system, and it has a unique solution whenever the triple is noncollinear. This applies at all physical supports, since their strict hull vertices have no collinear triples.

For exact computations use coordinate pairs \((a,b)=(P+\bar P,P-\bar P)\) associated to the complex point \(P\), where \(\bar P\) is the Laurent-conjugate expression with \(z\mapsto z^{-1}\) and \(\eta\mapsto\eta^{-1}=1-\eta\). For actual phases the metric \(4d(P,Q)^2=(a_P-a_Q)^2-(b_P-b_Q)^2\). This also works as exact algebra and in the residue field. The sample has eight different core positions, distinct observed and zero label residues, and all ten chosen triple determinants are nonzero. Thus every rational recipe has the indicated residue obtained by solving the same linear system, and every invertible denominator used in the modular calculation is checked by its inverse.

There are two kinds of recipe, and a known-radius recipe must satisfy the original first circle equation as well as the two subtracted equations. The latter alone fix only the *differences* of the three squared radii. In particular a candidate can reduce to a residue anchor while all three of its assigned radii have the same nonzero offset from the actual residues. The following disjoint test fixes this issue.

1. **First-radius guards.** For a known-radius recipe, check the unsubtracted first radius at the residue sample. A mismatch gives a nonzero rational guard (the difference from the assigned first radius). This must vanish for that recipe to give a physical exterior point, including when its computed residue coordinates happen to match an anchor. The first and second charts have 2,118 and 2,117 such recipes.
2. **16 anchor identities in each chart.** After the first-radius test, the other two assigned radii also agree if the residue point is an anchor, by the subtracted equations. The observed and zero residues are injective, so these are the three true symbolic anchor distances; nonsingularity of the system gives the anchor identically. Equal-radius recipes do not prescribe the first radius: a residue-anchor hit here certifies equality of the three true anchor distances by the same injectivity, so again the construction is the anchor identically.
3. **Other guards.** For each remaining candidate whose eight sample squared distances have at least two distinct residues outside the six known nonunit labels, choose one such pair. At a physical phase with seven observed labels, the two actual distances either coincide as a hidden label, or at least one is a known nonunit label. The product of 13 differences for these possibilities is nonzero by its residue value. There are 32 such recipes in the first chart and 33 in the second.
4. **Four symbolic lifts in each chart.** Solve the remaining recipes over the full coefficient function field. The four give one symbolic point with identically unit distances to anchors 0 and 7. None can furnish an exterior point without unit contact.

Thus away from collisions and singularities at least six **different recipes** in classes 1 and 3 have vanishing guards. Repeated guard polynomials still count with recipe multiplicity; one fixed recipe cannot produce two different points at any nonsingular phase.

## Effective bound on these two curves

Every original anchor coordinate is a Laurent polynomial in \(z\) with exponents between \(-4\) and \(4\): each prefix has four possible \(z\) steps and two possible \(\eta z^{-2}\) steps, and conjugation preserves the exponent bound. The metric above therefore puts each original squared palette value in Laurent range \([-8,8]\). Including zero, the 28 label-collision differences each contribute at most 16 nonzero roots (the modular sample verified none is identically zero). The ten recipe determinants are in \([-8,8]\), hence their norms under coefficient conjugation in \(\mathbb Q(\eta)\) each contribute at most 32 roots. This conservatively includes both zeros of the actual determinant and zeros of its coefficient conjugate, although actual determinants of valid supports never vanish. The coordinate substitutions require only \(z\ne0\) and the fixed nonzero \(\eta\); no other Laurent denominators give exceptional loci.

A recipe coordinate by Cramer's rule has numerator in Laurent range [-12,12] and denominator the triple determinant. A squared distance to a core anchor over the common squared determinant therefore has numerator in [-24,24]. Comparing with a known squared label or another distance retains this range. Each first-radius guard has at most 48 nonzero roots and each product guard has at most 624. With recipe multiplicity, every remaining physical phase contributes at least six incidences in the root count. Thus the first two periodic chart bounds are
\[
768+\left\lfloor\frac{2118\cdot48+32\cdot624}{6}\right\rfloor=21040,
\qquad
768+\left\lfloor\frac{2117\cdot48+33\cdot624}{6}\right\rfloor=21136.
\]
Here 768 is the sum of the previous collision and determinant allowances. The wholly finite core charts contribute 4,879,872 as before, giving 4,922,048 possible normalized parameter pairs overall. No claim is made that the bound is sharp.

## Why the ambient completion is finite over each supported phase

Any eight diameter endpoints are in strictly convex position. The convex eight-point distance theorem (Erdős–Fishburn, Lemma 2(ii) in the standard [convex distance citation](../diameter-forest-staircase/README.md)) gives at least four labels, with equality only for a regular octagon or a regular nonagon missing one point. Both are ruled out by the N17 no-eight-cocircular theorem. Thus these anchors observe at least five labels and at most three ambient labels are hidden. For an outside point, if at least two of its distances to anchors are known, two circles about the corresponding distinct centers give at most two points. Include unit among the known radii in this separate finiteness argument. Otherwise at least seven radii are hidden and one of at most three hidden values is repeated at least three times. Three distinct noncollinear anchors then determine the point as their circumcenter. There are finitely many radius assignments and anchor choices. This also covers points with unit incidence to the core and all possible exceptional palette collisions counted above.

## Replay and limitations

Run `python verify.py` with Python 3.12 and SymPy 1.14. This verifies the normal-form chart partition, checks exact geometric identities for the modular survivors, and reproduces the finite bounds, without sampling real phases. The open work is to eliminate the resulting finite phase candidates; this reduction alone does not settle the two-gap \((4,2)\) branch, or the wider N17 forest problem.
