# A seven-edge acyclic matching on Hamiltonian 23-vertex unit graphs

**Theorem.** A simple Hamiltonian graph on 23 vertices of maximum degree three and girth at least five, with at most eight edges outside a fixed Hamiltonian cycle, has an acyclic matching of size seven. In particular, this establishes the rank-16 upper bound 8 in the residual \(O=16\) case whenever its unit graph is Hamiltonian of girth at least five. Together with the earlier order-24 argument, both residual ordinary orders now have the Hamiltonian girth-five subclass covered. The unrestricted rank-16 maximum is not determined.

## Weighted cycle patterns

Label the Hamiltonian cycle \(0,1,\ldots,22\). All off-cycle edges are chords forming a matching, because the maximum degree is three. Since girth is at least five, their cyclic distances are at least four and at most eleven.

A pattern selects seven disjoint adjacent pairs on the Hamiltonian cycle, with at least one unselected vertex in every cyclic gap between them. Use these two gap patterns, where each entry is the number of unselected vertices after the corresponding pair:
\[
 (2,2,1,1,1,1,1),\qquad (2,1,2,1,1,1,1).
\]
Use every rotation of the first pattern with weight two, and every rotation of the second with weight one: there are 69 weighted occurrences.

For a single pattern let \(m\) be the number of chords whose endpoints are selected, and let \(t\) be the number of alternating six-cycles whose three cycle edges are all matching edges of this pattern. The induced graph on the selected vertices consists of the seven chosen cycle edges plus the retained chords. Contract the chosen cycle edges. The resulting chord graph has maximum degree two, with no loops or parallel pairs (a parallel pair would lift to a 4-cycle of the original graph). If it has a cycle, that cycle either uses at least four chords or uses three and lifts to one of the alternating six-cycles counted by \(t\). In either case \(m+t\ge4\).

Thus, if every selected pattern were cyclic, their weighted total would satisfy
\[
3\sum_{\text{patterns}}(m+t)\ \ge\ 3\cdot4\cdot69=828.
\]

## Exact local charge certificate

For a chord \(e\) at cyclic distance \(d\), let \(q_d\) count the weighted patterns retaining both its endpoints. Let \(W_d\) bound the sum, over all alternating six-cycles through \(e\), of their weighted pattern-occurrence counts. Each such cycle is counted at each of its three chords, so
\[
3\sum_{\text{patterns}}(m+t)
\ \le\ \sum_{\text{chords }e}(3q_{d(e)}+W_{d(e)}).
\]

The compact checker computes the following local values:
\[
\begin{array}{c|rrrrrrrr}
d&4&5&6&7&8&9&10&11\\\hline
q_d&27&17&30&29&20&26&29&23\\
W_d&13&14&13&12&13&13&13&11\\
3q_d+W_d&94&65&103&99&73&91&100&80
\end{array}
\]
Here is completeness of the local calculation. Fix the chord as \(0d\) by rotation, choosing the first endpoint to give the shorter positive cyclic distance. An alternating six-cycle through it determines a cycle neighbor \(a\) of \(0\) and a cycle neighbor \(b\) of \(d\). The chords at \(a,b\) must end at two adjacent cycle vertices \(x,y\) respectively; the three matching-cycle edges are \(0a,db,xy\). Enumerate all four choices of \((a,b)\) and all directed adjacent pairs \(x,y\) with six distinct vertices and chord distances at least four. The count for a candidate is simply the number of weighted pattern occurrences that contain those three cycle edges.

For each fixed \((a,b)\), the actual chord matching gives at most one candidate, since each of \(a,b\) has only one chord. The verifier chooses zero or one from each of the four groups, and checks that the union of their chords is a matching (common copies of the same chord are allowed). It also checks that the cycle with the currently accumulated chords has girth at least five, pruning only combinations that already contain a triangle or 4-cycle. Further chords cannot remove such a cycle. Every actual family of positive-weight alternating six-cycles through \(e\) is therefore tested among the compatible combinations. Zero-weight cycles may be omitted from this local enumeration. The computed maximum sum for the group choices is a valid \(W_d\).

There are at most eight chords, giving \(3\sum(m+t)\le 8\cdot103=824<828\). Hence at least one selected seven-edge matching induces a forest.

## Reproduction

Run `node verify_weighted_hamilton23.js` with no dependencies. The checker asserts both the table of charged maxima and the final strict inequality. It searches only the local possibilities around one fixed chord at a time, not all Hamiltonian cubic graphs. The result does not require a Hamiltonian cycle containing arbitrary prescribed matching edges; Hamiltonicity of the actual unit graph supplies the cycle used here.
