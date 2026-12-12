# Reflected seven-cycle: the B-short equals CC-skip-three shard

**Proposition.** An exactly-four-deficit \(\mathrm{ABCCBAD}\) seven-cycle diameter trunk satisfying \(q_b=f(c,c)\) cannot admit any additional point in a planar set with at most eight distances.

In the [reflected rectangle](c7-four-deficits-2221-reflected-rectangle.md), take \(k=2C-1\), \(0<k<1\). The collision is equivalent to
\[
 \cos b=1-k^2/2,\qquad \sin b=(k/2)\sqrt{4-k^2}.
\]
Put \(Q=\sqrt{4-k^2}\), \(G=\sqrt{4-(1+k)^2}\), and \(\gamma=G/2\). Since \(s=b+c\), the rectangle variables are uniquely
\[
 C=(1+k)/2,\quad
 r=P-kQG/4,\quad P=\tfrac12-(1+k)k^2/4,\quad
 \sin s=\gamma(1-k^2/2)+CkQ/2.
\]
Keep only \(0<r<1/2\). The remaining positive radical is \(T=\sqrt{1-r^2}\); use the rectangle coordinates with \(\tau=T,\ \sigma=\sin s\). They are polynomial in the three radicals, with coefficients in \(\mathbb Q[k]\).

The first two radicands have disjoint simple roots. The third radicand belongs to the subfield \(\mathbb Q(k)(QG)\). Its norm to \(\mathbb Q(k)\) is the product
\[
 (2k^4+3k^3-2k^2+1)(2k^4-k^3-6k^2+9)/16,
\]
not a square (the two quartics are squarefree and relatively prime). Consequently it is not a square in \(\mathbb Q(k)(QG)\), nor after adjoining \(Q\): if a square in that quadratic extension belongs to the base, then it is either a base square or a base square times \(Q^2\); both have square rational norm. This justifies all three successive quadratic norm projections.

Use the [real-radical phase method](c7-four-deficits-2221-reflected-c-cc.md). There are eight formal labels, and quadratic norm projections of every label pair give 25 possible collision phases. For a complete palette, reconstruct all \(8^3\) known-hit candidates at the first three noncollinear anchors, clear Cramer denominators, and use gcd/lcm of the first absolute-distance norm and the four other anchor incidence unions. Fourteen distinct final projection polynomials leave three extension phases, already in the collision list. The normalization removes \(k=1/2\) from the equations and the checker explicitly adds that phase back, with a full extension check; \(k=0,1,-1\) are outside the open sector.

Among the resulting 26 phases, exact sign in the positive radical tower excludes fifteen outside the physical rectangle and two with repeated deficits. Seven have a complete palette with no extension projection. The last two phases have eight old labels; exact Cramer reconstruction, absolute distance tests and palette membership give zero extra points at both. There are no incomplete-palette support cases. This proves the shard.

**Replay.** `python c7-four-deficits-2221-reflected-b-cc.py | diff -u c7-four-deficits-2221-reflected-b-cc-replay.txt -` with Python 3 and SymPy 1.14.
