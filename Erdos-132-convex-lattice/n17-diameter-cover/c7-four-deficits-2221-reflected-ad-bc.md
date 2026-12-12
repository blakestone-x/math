# Reflected seven-cycle: the AD equals BC skip-three shard

**Proposition.** A planar set determining at most eight distances and containing an exactly-four-deficit reflected \(\mathrm{ABCCBAD}\) seven-cycle diameter trunk with \(f(a,d)=f(b,c)\) has at most sixteen points. This closes the final reflected collision shard at seventeen points, but does not assert no smaller extension.

Use the [AD=BC one-parameter model](c7-four-deficits-2221-reflected-five-models.md), with \(x=C=\cos c\in(1/2,1)\) and the positive \(r\)-root of its quadratic closure. Its exact algebra uses the square roots of \(1-x^2\), \((3+2x-4x^2)(4x^2-2x+1)\), and the dependent last radicand specified there. The companion verifier checks the scaled unit edges, exact collision, eight formal labels and degree-eight field independence. Polynomial exact computations use the positive coordinate scale \(4(1-x^2)\); the interval cover below instead evaluates the unscaled rectangle coordinates directly, which avoids deterioration of relative accuracy near \(x=1\). Scaling does not change which old labels, assignments, or point sets are admissible.

## Complete palettes: interval cover and exact endpoint strips

With all eight formal labels distinct, every candidate extra point uses three old hits to \(P_0,P_3,P_4\). Use the [adaptive interval method](c7-four-deficits-2221-reflected-a-ad.md) on the rational interval \([1/2,1]\), forming outward Cramer enclosures and checking the absolute hit, remaining anchor-palette hits and diameter. Include all reference boxes, merge every overlap group conservatively, and accept a cell only if each final cluster's squared diameter is strictly less than the least old-label lower bound and there are at most sixteen clusters. Since every distance between distinct points must be among the eight old labels, such a cell can contain no seventeen-point configuration. The original curve's positive radicals and radius bounds are checked conservatively; there is no sampling assumption.

At depth at most 17 the checker certifies 1,418 cells, with maximum cluster count sixteen. The 104 finest unresolved cells merge exactly into the two rational strips
\[
 [1/2,131167/262144],\qquad[262135/262144,1].
\]
For these strips retain instead the actual label assignments possibly satisfying interval checks. There are respectively 225 and 104 assignments, including four symbolic reference identities apiece. For every other assignment the exact first absolute equation has a nonzero rational-polynomial norm. Its parameter roots are isolated only in that strip. **Neither strip yields a possible full-palette extension phase.** Thus every complete support is bounded by sixteen. No upper bound stronger than sixteen is claimed for all complete phases.

## Exact exception phases for incomplete palettes

Independently project all pairwise formal label differences by the degree-eight field norms and isolate on \(0<x<1\). There are 32 possible collision phases, including roots outside the physical domain. Use recursive exact order in the positive radical tower to identify equality and strict inequalities; at the rational base, use remainder modulo the isolated irreducible factor for equality and refine its rational isolator for sign. Four rows are outside the radical domain, twelve outside the physical curve, and one has repeated deficits. Twelve have all eight old labels and are already handled by the complete-palette argument. The three remaining physical supports have seven distinct labels. Enumerate three-known-hit assignments at every noncollinear anchor triple and every triple circumcenter, covering also a single novel label repeated on most anchors. Check absolute distances, label membership, reference equality and duplicate points by exact radical equality after interval pruning. Each support admits zero extra points, completing the proof.

**Replay.** `python c7-four-deficits-2221-reflected-ad-bc.py | diff -u c7-four-deficits-2221-reflected-ad-bc-replay.txt -` with Python 3 and SymPy 1.14. The cap script imports no private companion; the [five-model verifier](c7-four-deficits-2221-reflected-five-models.py) is the separate symbolic identity check.
