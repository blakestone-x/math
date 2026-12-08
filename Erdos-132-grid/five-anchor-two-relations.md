# All five-anchor lines with two independent length equalities

**Theorem.** Let a planar set of at most eight distinct positive distances contain five specified collinear points. Write \(g=(g_1,g_2,g_3,g_4)>0\) for their consecutive gaps. A *length equality* means an equation between two different sums of consecutive nonempty intervals of \(g\). Independence is the ordinary linear independence of their four coefficient vectors. If at least two independent length equalities hold, **either the five form an arithmetic progression, or the planar set has at most 12 points**.

Consequently, by the [five-anchor progression classification](five-collinear-progressions.md) and the [sharp six-anchor bound](https://github.com/blakestone-x/math/blob/e8a0ef1649dd68880350a6f586d49c705130a614/Erdos-132-grid/six-collinear.md), any seventeen-point Erdős–Pach #132 counterexample with a line of five would have precisely one independent equality and exactly eight different lengths *already on this line*. Four of its five anchors have the same midpoint in pairs, and the full five contain **no three-term arithmetic progression**. This is not an exclusion of that last case, nor of configurations with fewer than five collinear.

Run [verify_two_relation_pencils.js](verify_two_relation_pencils.js) in Node.js 18+. This exact checker builds 44 positive gap planes, tracks the exceptional algebraic parameters without sampling, and verifies the remaining small integer rays. No packages are needed.

## Cover by one-parameter families

There are ten interval sums. Form the row of each pairwise equality and enumerate every rank-two row space spanned by two such rows which meets the strict positive orthant. Every admissible configuration under the hypothesis lies in one of them. Discard spaces having more than eight formally distinct lengths: in fact two independent old equalities already identify at least two pairs' worth of the ten, so none is needed for coverage. Row operations are rational (primitive integer rows); positivity uses the cone's nonnegative extreme rays as described in the six-anchor proof. There are 44 distinct spaces: 21 with eight generic squared anchor distances, 17 with seven, six with six. Scale one free positive gap to one, using the other as parameter \(t\), and clear any fixed denominators by a similarity. Each anchor is now an affine polynomial in \(t\) with integer coefficients.

Collisions of two generic squared line lengths are roots of differences of squares of affine polynomials, hence rational. We treat feasible positive collision parameters separately. Elsewhere, the beyond-line budget \(u=8-|S|\) for the list \(S\) of squared line distances is 0, 1 or 2. If the original line contains a sixth point, its entire configuration already has at most twelve points. We may thus **discard every zero-height candidate**, not merely coincident anchors.

## Locations of off-line candidates

If two anchor radii are known to belong to \(S\), take the two-circle parameterization \(x=N/D,\ h=H/D^2\) from the [progression proof](five-collinear-progressions.md). The five scaled squared anchor radii \(T_c=D[(x-c)^2+h]\) have degree at most three in \(t\); so do the scaled old values \(Dw\), \(w\in S\).

At least \(5-2u\) anchors have old radii. The only possible missing case is exactly one old radius, when \(u=2\). Among the other four anchors some pair is equidistant, so their midpoint fixes \(x\). Enumerate every such pair and the old radius \(r\) at a third or any anchor \(a\), taking \(D=2,\ N\) the sum of the two midpoint anchors, \(H=rD^2-(N-aD)^2\). Then the same numerator formulas apply.

Deduplicate rational functions \(x,h\) (a hash at 97 selects a bucket only; every proposed equality is checked as a polynomial identity). Skip identically zero heights. For every candidate whose scaled radii generically require more than \(u\) beyond \(S\), take \(u+1\) formally distinct extra values. At a valid parameter, one agrees with an old value or two of them agree; all roots lie in the finite factor list from those differences. This yields necessary strata, never an unjustified rejection based on a sample.

Candidates which **generically** require at most \(u\) extra values need separate treatment. Include them in every exceptional-stratum check, and also collect all roots at which one of their generic extra colors can equal an old color or two distinct generic extras (possibly from different candidates with different denominators) can coincide. After cross multiplication the latter polynomials have degree at most four. Away from the resulting finite set, the pattern of extra-color equalities is the generic one. A candidate whose \(x\) or \(h\) coalesces with another at a specialization can only lower the weight; later grouping always deduplicates. All denominator roots at actual positive gaps are excluded by the choice of distinct circle anchors.

The polynomial routine factors degrees at most three by the rational-root theorem. For a primitive quartic without a rational root the only remaining nontrivial factorization is into primitive integer quadratics. For each proposed \(at^2+bt+c\) the values \(a,c,a+b+c\) divide respectively the leading coefficient, constant, and value at 1 of the quartic (the latter two are nonzero once rational roots are removed). Enumerate divisors and test exact division. Thus identity modulo any remaining irreducible factor \(Q\) is tested by fraction-free polynomial remainder, which is exactly equality at any root of \(Q\). Discard nonpositive gaps at rational roots, while even allowing nonreal embeddings or heights at nonrational roots only weakens the upper bound.

For each factor, keep at most two signs for each different surviving \(x,h\), and count candidates whose extra values can *simultaneously* fit in the same budget of \(u\) colors. For \(u=2\) the maximum group is found by including every zero-extra candidate, then either choosing the two best single colors, or fixing the two colors of an actual double-color candidate and adding compatible singles. Distances among off-line points are ignored. The resulting upper bounds on the **number of off-line points** are:

| Generic line spectrum size | Planes | Away from exception factors | At noncollision exception factors |
| ---: | ---: | ---: | ---: |
| 8 | 21 | 0 | 0 |
| 7 | 17 | 0 | 2 |
| 6 | 6 | 2 | 6 |

The word “factor” here denotes the nonzero polynomial's full algebraic root set, not a single tested approximate parameter.

## Smaller line spectra and the residual case

The rational parameters at which the line spectrum itself collides give eleven normalized gap tuples up to reflection. Four have at most five line distances (including AP5) and are covered by the [fixed-palette results](five-collinear-progressions.md). On each other integer ray the two-circle and midpoint constructions above give a finite rational list \(x,h\). With zero-height points already handled by the six-anchor theorem, grouping exact extra colors gives at most nine points in total. The noncollision and collision bounds together prove the stated theorem.

Finally, zero independent equalities would give ten line distances, impossible. With just one independent equality, the checker lists precisely the following possible positive gap hyperplanes with at most eight generic distinct lengths:
\[
   g_1=g_3,\quad g_1=g_3+g_4,\quad g_1=g_4,\quad
   g_1+g_2=g_4,\quad g_2=g_4.
\]
In each case there are exactly eight generic lengths and every equality says two *disjoint* segments have equal lengths; the four endpoint coordinates consist of two pairs with the same midpoint. None of these equations alone expresses a three-term progression among the five. Any additional independent equality was treated above. Up to translation and scale the still-open case can therefore be written \(\{-1,-t,t,1,s\}\), with \(0<t<1\) and with eight distinct squared differences. The reduction alone makes no assertion that this last case is impossible.
