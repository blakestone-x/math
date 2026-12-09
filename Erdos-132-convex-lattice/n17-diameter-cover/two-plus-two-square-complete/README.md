# A square cannot be one of two disjoint diameter-midpoint clusters

**Theorem.** Suppose eight planar points have exactly four disjoint diameter pairs and two distinct diameter midpoints, each shared by two pairs. If the four endpoints around either midpoint form a square, then the eight points determine at least nine distances. Distinctness of center positions and strict subdiameter cross distances are part of the hypotheses. The square and the other rectangle may have arbitrary orientations and center displacement.

The [two-square case](../two-square-midpoint-clusters.md) has a separate elementary proof. Here we finish the case of exactly one square via the 5,769-clause finite phase reduction below. This is an endpoint theorem; it does not use any 17-point distance-multiplicity bound or isolated-point extension argument. The deterministic full checker is `verify.py`, using Python 3 and SymPy.

## 1. Exact angular projection

Normalize the diameter to 2, put the square at the four cardinal unit directions, and use real tangent-half-angle parameters \(u,v\) for the two diagonal directions of the other centered rectangle. From a triple of 16 distinct centered cross differences, the finite phase checker reconstructs the displacement as the negative circumcenter. The 14 charts cover every feasible geometry by square-dihedral and antipodal-column relabelings. Each chart gives 19 polynomial numerators at a common positive denominator: sixteen cross squared lengths and the three old nondiameter squared lengths. All nineteen must have at most seven labels, and cross lengths must be strictly between 0 and 2.

The underlying first-factor and second-factor branch is computed by exact irreducible factor membership of pair differences, **not** multivariate remainders. For each chart and pair of distinct irreducible factors \(f,g\in\mathbb Q[u,v]\), take \(\operatorname{Res}_u(f,g)\), which is nonzero, and factor it over \(\mathbb Q[v]\). Retain every irreducible factor \(h\) having a real root except the explicit forbidden \(v=0,1,-1\) (the directions would be parallel to a square diameter). Every feasible solution induces one such factor and the associated pair.

## 2. Sound mod-prime rejection

For a clause \((h,f,g)\), choose a prime \(p\) and a root \(v_0\in\mathbb F_p\) of the primitive integer representative of \(h\) with leading coefficient prime to \(p\). Reduce primitive integer representatives of \(f,g\) at this residue. Proceed only if at least one keeps its leading degree in \(u\), and the common normalization of the nineteen numerators is a \(p\)-unit. This permits reduction of any algebraic solution at this specialization: in the localization at the selected place of \(\mathbb Q[v]/h\), \(u\) is integral because one equation has a unit leading coefficient. A place of the extension containing \(u\) lies over the selected one. Therefore the residues of \(u,v\) lie in a finite extension of \(\mathbb F_p\), satisfy the reduced angular equations, and preserve every exact equality among the scaled palette polynomials.

Compute the gcd of the two reduced equations in \(\mathbb F_p[u]\). If it is constant, or if for every one of its irreducible factors more than seven of the common-normalized palette polynomials are distinct modulo that factor, the clause is impossible. The latter is safe because actual equality classes can merge upon reduction, not split; the converse is never assumed. All clauses not rejected this way, including those for which no good prime or no decisive modular test was found, pass to exact characteristic-zero checks.

## 3. Exact quotient and metric guards

For each retained \(h\) in a chart, use \(K_h=\mathbb Q[v]/h\), and compute the squarefree union of the gcds of all its associated clause pairs in \(K_h[u]\). Strip factors forcing a forbidden chart, zero displacement, coincident endpoint, or additional diameter. For every remaining factor, split it by the gcd with every pair of palette differences: if a proper nonconstant gcd is found, replace it by that gcd and its coprime quotient. Thus every pair of palette values is either equal throughout a remaining factor or unequal at all its roots. Direct **univariate** field-polynomial remainders then count the exact number of distinct labels on each piece. Keeping at most seven labels leaves the reported fibers.

The 5,769 bivariate clauses give 18,923 projection-factor incidences, of which 6,962 have eligible real factors. The modular test rejects 5,510 of those incidences. The exact nonconstant quotient fibers have total degree 176 before guards and 15 after guards, summed over chart/projection-factor occurrences. Exactly four linear-in-\(u\) pieces pass the palette test, each with seven nondiameter labels. They occur at the quartic projected factors
\[
 v^4-4v^3-6v^2-4v+1,\quad v^4+4v^3-6v^2+4v+1,quad
 v^4-2v^2-\tfrac13,\quad v^4+6v^2-3 .
\]
These are also compatible with a shared reflection direction, excluded by the separate [univariate proof](../two-plus-two-one-square-shared-reflection/README.md); the complete checker tests their strict geometry directly, without relying on that paper.

For each retained fiber, solve for \(u\) in the exact field, isolate the real embeddings of \(v\), and evaluate all sixteen strict cross inequalities by rational interval sign refinement. Values identically zero in the field are handled as exact equalities. No root passes the metric checks. This excludes the one-square case, and the two-square companion gives the full stated theorem.
