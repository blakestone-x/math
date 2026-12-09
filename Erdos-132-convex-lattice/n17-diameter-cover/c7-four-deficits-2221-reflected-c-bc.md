# Reflected seven-cycle: the C-short equals BC-skip-three shard

**Proposition.** A planar set determining at most eight distances and containing an exactly-four-deficit reflected \(\mathrm{ABCCBAD}\) diameter trunk with \(q_c=f(b,c)\) has at most fifteen points. This excludes the shard at seventeen points but does not assert no smaller extension.

Use the [five one-parameter models](c7-four-deficits-2221-reflected-five-models.md). In the \(C\)-short \(=BC\) model, the parameter \(x=C\) lies in \((1/2,81/100)\). Indeed \(r=(M+\gamma Q)/D>0\) with \(M=(1-x)(1-4x)<0,\ D=4(1-x)>0\), so
\[
 \gamma^2 Q^2-M^2=-2(x-1)(2x-3)(4x^2-2x-1)>0.
\]
It follows that \(x<(1+\sqrt5)/4<81/100\). Use its positive scale \(D\gamma^2\), polynomial coordinates, and exact degree-eight radical field, certified in the companion model verifier.

## Complete palettes: adaptive cover followed by exact strips

Apply the [adaptive interval method from the A-short \(=AD\) shard](c7-four-deficits-2221-reflected-a-ad.md) on the rational interval \([1/2,81/100]\). In a complete eight-label support every extra point assigns three old labels to \(P_0,P_3,P_4\). For each parameter cell reconstruct outward Cramer coordinate boxes for all assignments, rejecting only definitely failed absolute hits, diameter constraints or anchor-palette incidences. Include the reference boxes, merge overlap clusters, and certify a cell only when each cluster is narrower in squared diameter than the least old-label lower bound and the total cluster count is at most sixteen. Distinct points in a complete-palette set must therefore occupy different clusters. Bisect other cells, to depth 17.

There are 2,630 certified cells, including 14 outside the physical sector, with maximum cluster count fifteen. The 251 undecided finest cells merge exactly into
\[
 [1/2,655763/1310720],\qquad
 [10600247/13107200,5301999/6553600].
\]
On these strips retain the actual potentially admissible three-hit assignments instead of counting boxes. The two lists have 225 and 59 assignments, each with four symbolic reference identities. For each remaining assignment the first absolute equation has a nonzero polynomial norm. Exact isolation of those norm roots in the corresponding strip yields no possible extension phase.

## Incomplete palettes

There are 35 algebraically possible collision phases from norms of all formal label differences, isolated on the wider rational unit interval and then physically filtered. Use positive radical-tower sign recursion to identify equal deficits and exact palette groups. Thirty-two rows fail the physical curve, two have a repeated deficit, and a single support has seven distinct old labels. For that support, enumerate all three-known-hit assignments at all 35 anchor triples and the circumcenters of all triples (covering a repeated sole novel radius). Check absolute distances, exact labels and reference or duplicate points. Its cap is zero. Thus every complete support has size at most fifteen and no incomplete support can extend, proving the proposition.

**Replay.** `python c7-four-deficits-2221-reflected-c-bc.py | diff -u c7-four-deficits-2221-reflected-c-bc-replay.txt -` with Python 3 and SymPy 1.14. The cap script is standalone; the [five-model verifier](c7-four-deficits-2221-reflected-five-models.py) independently verifies the polynomial coordinates and radical field.
