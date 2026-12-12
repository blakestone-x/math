# Reflected seven-cycle: the B-short equals AB-skip-three shard

**Proposition.** If an exactly-four-deficit reflected \(\mathrm{ABCCBAD}\) seven-cycle diameter trunk satisfies \(q_b=f(a,b)\), a planar set containing it and having at most eight distances has at most nine points. This entirely excludes the \(B\)-short versus \(AB\)-skip-three collision in the seventeen-point problem. The other reflected collisions are not addressed.

Use the [reflected collision reductions](c7-four-deficits-2221-reflected-collision-cuts.md) and [rational branch analysis](c7-four-deficits-2221-reflected-finite-extension.md). The sole physical projection of this comparison is
\[
 H_0=u^2v^2+u^2v+uv+v+1=0.
\]
In the quadratic for the middle-edge direction \(p\), one split sign gives \(p=-1\), because \(uv(u(1+v)+S^\ast)=H_0\); it cannot be physical because the last step would be \(p^{-2}=1\). The remaining sign is \(p=-S/S^\ast\), with \(S=1+u+uv\) and \(S^\ast=1+u^{-1}+u^{-1}v^{-1}\). The exact coordinate algebra works in \(\mathbb Q(u)[v]/(H_0)\). Its physical denominators cannot vanish even after reduction: the leading coefficient of \(H_0\) is \(u^2\), and the resultants in \(v\) of \(S\), \(uvS^\ast\), and \(v\) with \(H_0\) are respectively \(-u,-u^3,1\). Unit \(u\) excludes zero.

## The finite necessary phase sets

The seven trunk vertices give eight formal distinct squared labels on this branch. Project every possible label collision by the quadratic norm of its difference and the gcd of the resulting numerator with its reciprocal, for \(u\) on the unit circle. These give 25 tangent-angle phase rows.

Separately, when all eight labels are distinct, every new point must assign three old labels to the first three anchors. For all \(8^3\) assignments, solve the two linear equations obtained by subtracting its squared-distance equations. Use Cramer numerators to impose the first absolute distance. If the resulting coordinate functions are identically reference coordinates, ignore only that assignment. For every other candidate and for each remaining anchor, require one of the eight old labels. Intersect the first absolute norm with the union of the eight relative-equation norms at each additional anchor, using gcds and lcms. A zero function contributes an unconstrained branch, retained throughout. None of the nonreference assignments is identically admitted. The squarefree projected phase product has degree 82 and gives 14 tangent-angle rows, including boundary and nonphysical rows. The projections may accept different \(v\)-branches for different incidences, which only enlarges the finite set.

## Every exceptional support

For each phase in either list, use the rational half-angle substitutions \(u=(-1+it)/(1+it)\), \(v=(-1+iy)/(1+iy)\). Isolate all real roots in the inclusive \(0\le t,y\le29/50\), via the original norm polynomials in \(t\) and a resultant of the \(t\)-factor with a nonzero real or imaginary component of the cleared \(H_0\) in \(y\). Verify the original closure, angle sector and diameter by outward dyadic intervals, excluding only definite failures or exact angle-endpoint factors. For every unresolved paired phase, form \(\mathbb Q(t)\) from the exact irreducible factor and factor the retained polynomial for \(y\) there. Every factor compatible with the isolated \(y\)-interval is checked.

Seven paired phases remain until exact inspection: two are exact angle boundaries, one has two equal deficits, and four are genuine support candidates. Two have seven known labels and the other two have eight. With seven old labels any new point either has three known hits, or repeats the sole novel label at at least three anchors; construct all candidates from known assignments at all 35 noncollinear triples and all 35 circumcenters. For an eight-label support it suffices to use one triple. Check the absolute equations and all seven reference incidences, count distinct novel labels, and remove existing references and duplicate candidates by exact equality in \(\mathbb Q(t,y)\). No pairwise conditions between extra points are needed for an upper bound. The two seven-label supports admit zero extras, and the two eight-label supports admit at most zero and two. This proves the size-nine bound.

**Replay.** `python c7-four-deficits-2221-reflected-b-ab.py | diff -u c7-four-deficits-2221-reflected-b-ab-replay.txt -` with Python 3 and SymPy 1.14. The decimal tangents are printed only to label exact interval rows; all decisions are exact or use outward enclosures.
