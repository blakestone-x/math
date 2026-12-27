# Verification record

27 December 2026 · Internal mathematical review and exact finite diagnostics

## Proof audit

One internal review focused on Sections 1–5, one on the graph assembly and bridge transfers, and a third read the full draft independently. These were AI reviews. None constitutes outside refereeing. The following points were checked against the argument and the cited statements.

| Potential failure | Resolution in the manuscript |
|---|---|
| Many distinct radii at a pin need not exclude heavy individual radii. | Equation (2) uses the ordered-pair rarity theorem. See the [definitions](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/lean/OAI/Geometry/PinnedDistances/Model.lean) and [theorem](https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/lean/OAI/Geometry/PinnedDistances/Main.lean). This is an imported result. Its Lean library was not rebuilt here. |
| The competing prefix can have much larger multiplicity than the original path. | Both members of the collision are retained light tuples. At every competitor pin its own light edge bounds the number of possible next vertices. |
| A motion inferred later in the path may depend on the current vertex. | For each pin the initial list is formed on the whole original set. Section 4 takes a union over this entire list and all earlier allowed reflection lines before counting the current vertex. |
| A reflection choice could be hidden by other completions in the same hyperplane. | The line case removes the union of all qualifying lines. A nonempty sequence returning to the pin determines its last line from the other entries. Only the remaining completions enter the plane and hyperplane counts. |
| A null direction or projected conic could spoil the dimension count. | Null normals force a union of two lines. The strict line cutoffs rule this out. For a non-null normal the conic determinant is minus one quarter of its split norm. Dependent projections give a line through the pin. |
| The open-path bound is global, so particular endpoints might be bad. | The manuscript now emphasizes this quantifier. Section 6 retains only prefixes with sufficiently many viable descendants. |
| A graph with several bridges may need many good pins at once. | Section 7 starts with the child error divided by the maximum branching factor and restricts to a common set. One-set and maximum-pinned hypotheses are kept separate. |
| A stronger constant or a priority claim might be inferred. | The paper states an asymptotic lower bound, exhibits the regular-polygon obstruction, and identifies the unresolved cases. Novelty remains provisional. |

## Exact diagnostics

[check.py](check.py) and [recorded output](results.txt) cover a line, a square grid, eight points on a circle plus its center, a cross, and an irregular configuration, each of size nine. They compare two counts of collisions, check the rotation identity for signed triangle records, verify the bisector calculation, and test two triangles at a common vertex. The columns C3–C5 are minimum injective counts over pins, bow counts two triangles sharing a pin, and E2–E5 count paths of the indicated edge lengths minimized over distinct ordered endpoint pairs.

[check_cone.py](check_cone.py) and [recorded output](cone-results.txt) test the split quadratic form. In the integer box from −2 through 2 in each coordinate, 448 unequal-radius displacements with nonzero projections yielded 1,536 displacement/line pairs. The code checks the reflection formula after clearing denominators. It also tests the null-direction exception and the conic equation and determinant with small integral parameters.

These finite checks do not prove the asymptotic bounds. A useful external review would independently reconstruct the exceptional-set quantifiers in Sections 4–5 and the order of choosing constants in Section 6. This draft does not rely on the earlier grid calculation for its lower bound.
