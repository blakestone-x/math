# Reflected seven-cycle: the AB equals CC skip-three shard

**Proposition.** An exactly-four-deficit reflected \(\mathrm{ABCCBAD}\) seven-cycle diameter trunk with \(f(a,b)=f(c,c)\) cannot admit any additional point in a planar set with at most eight distances.

Use the [five one-parameter models](c7-four-deficits-2221-reflected-five-models.md), specifically the positive midpoint branch for \(AB=CC\) with parameter \(x=C=\cos c\) and positive scale \(2D\). The [companion verifier](c7-four-deficits-2221-reflected-five-models.py) checks the model identity, eight formal squared labels, scaled unit edges and degree-eight radical independence. The final radical's norm in the product subfield is
\[
 (32x^4-56x^3+28x^2-4x+1)
 (32x^4-56x^3-4x^2+36x+1);
\]
its distinct squarefree factors give the necessary nonsquare condition. The complete support checker uses only its own code and SymPy.

Project all pairwise squared-label differences by successive quadratic norms in the positive-radical model, and isolate the real roots. This yields 62 possible palette-collision phases in \(0<x<1\), deliberately including nonphysical phases. For a complete eight-label palette, enumerate all three-known-hit assignments to the first three anchors. Clear Cramer denominators, project the first absolute equation and each subsequent anchor's eight possible relative hit equations, then use gcd/lcm for intersections/unions. Every nonreference assignment has a nonzero necessary projection, and the twenty resulting distinct polynomials yield eight full-palette extension phases. Their union with the collision list has 64 real phases.

At each phase evaluate the positive radicals by recursive exact signs, as in [C-short \(=CC\)](c7-four-deficits-2221-reflected-c-cc.md). Filter the radical-domain and positive midpoint inequalities from the model, and discard exact repeated deficits. Of the 64 rows, 53 fail the physical curve inequalities, two fail the radical domain, and one has a repeated deficit. Five remaining supports have all eight old labels but no extension projection. The other three supports have seven old labels. Test every three-known-hit reconstruction at every noncollinear anchor triple and all 35 circumcenters. Outward dyadic intervals only reject impossible hits, and exact real-radical equality verifies absolute distances, labels, references and duplicate points. The three exact caps are all zero. This closes the collision shard.

**Replay.** `python c7-four-deficits-2221-reflected-ab-cc.py | diff -u c7-four-deficits-2221-reflected-ab-cc-replay.txt -` with Python 3 and SymPy 1.14.
