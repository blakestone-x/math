# A complementary linear band at high mark density

**Theorem.** Let \(K\) be a simple connected bridgeless cubic graph of girth at least six, with ordinary order \(O\), and let \(U\) be obtained by once-subdividing \(R\) distinct ordinary links. Let \(r=1+O/2+R\) be even. Assume the rank-\((r-2)\) acyclic-matching construction applies to simple connected bridgeless unit graphs, including adjacent degree-two units. If
\[
 R>O/2,\qquad 18R>10r-45,
\]
then \(U\) has an acyclic matching of at least \(r/2-1\) edges. There is no bound on \(O\). In fact these inequalities force an adjacent-mark or mixed local rank-two transfer, so no literal quotient ledger is needed.

If a marked link outside every ordinary two-edge cut meets a second mark, use the [adjacent-mark transfer](rank50-o42-o44.md). If exactly two links are marked at an ordinary vertex and its third, unmarked link is outside every ordinary two-cut, use the [mixed transfer](rank60-mixed-transfer.md#mixed-local-transfer). Both reduce represented rank by two and restore one pair. We show that their simultaneous failure is impossible in the stated region.

Call a vertex all-cut if each of its three links belongs to some two-edge cut. If neither transfer applies, every vertex not all-cut is incident to at most one mark. Thus if \(a\) denotes the number of all-cut vertices, \(2R\le O+2a\), and \(a\ge a_0=R-O/2>0\).

Use the [two-cut cactus count](rank64-o60/README.md#cactus-geometry-after-the-local-transfers): after contracting the equivalence classes of ordinary vertices never separated by a two-edge cut, the blob–cycle incidence graph is a tree. Each leaf is a blob of ordinary boundary two and order at least fourteen. If there are \(L\) leaves, all-cut vertices are outside these leaves, so \(O\ge14L+a\). A blob of incidence degree \(d\ge3\) has \(2d\) cut incidences, hence at most \(\lfloor2d/3\rfloor\le2(d-2)\) all-cut vertices. The sum of positive degree excesses of the tree is \(L-2\); hence \(a\le2(L-2)\). These two bounds use only the cactus and the girth-six shore bound and have no order cap.

It follows that
\[
 O\ge14\bigl(\lceil a_0/2\rceil+2\bigr)+a_0.
\]
Since \(r\) is even, \(a_0=2R-r+1\) is odd. Substitution now gives \(O\ge16R-8r+43\). But \(O=2r-2-2R\), so \(18R\le10r-45\), contrary to the hypothesis. Therefore a rank-two transfer applies and the child supplies the desired matching.

For even \(r\ge28\), the single strict inequality \(18R>10r-45\) implies \(R>O/2\): otherwise \(R\le r/2-1\), which gives \(18R\le9r-18\le10r-45\). In particular this supplies a high-mark band of asymptotic slope \(R/r>5/9\). Together with the existing [linear low-mark band](linear-high-order-bound/README.md), it gives complementary ranges at both ends of the subdivision count. Neither band covers the entire intermediate range.
