# Equality-scale tree certificates reduce to distance shells of connected cores

Let \(m\) be odd, \(H=(m-1)/2\), and let \(T\) be a tree with exactly \(m\) edges and diameter \(D\). Use the folded path target \(0,1,\ldots,H\), consecutive edges, and a loop at \(H\), with the normalized folded homomorphism certificate of [4339](../equality-short-shaft-and-local-barrier-4339/theorem.md), following the forest LP of [Behague–Crudele–Noel–Simbaqueba](https://arxiv.org/abs/2305.16542v2). Equality of the source and target edge counts means that every folded level and every nonloop edge must have expected occupancy and load exactly 2. Put \(q=\min\{\lceil D/2\rceil,H\}\).

**Theorem.** In any equality certificate, almost every folded homomorphism \(f\) has a nonempty connected core \(C=\{v:f(v)\ge q\}\). Every vertex outside the core satisfies
\[
 f(v)=q-\operatorname{dist}(v,C);
\]
in particular \(C\) is \(q\)-dominating. Let \(S\subseteq C\) be the set of core vertices adjacent to exterior vertices. A connected \(q\)-dominating core \(C\) admits a folded homomorphism with this exact outside formula and this high preimage if and only if every pair \(s,t\in S\) of opposite source bipartition satisfies
\[
 \operatorname{dist}_C(s,t)\ge 2(H-q)+1.
\]
If \(S\) is empty the condition is vacuous. Consequently, the level and cut constraints strictly below \(q\), restricted to maps of this connected-core form, are equivalent to a probability distribution on these admissible cores such that
\[
 E|\{v:\operatorname{dist}(v,C)=j\}|=2,\qquad 1\le j\le q.
\]
This is a necessary finite LP reduction for equality domination, and an exact characterization of the indicated bottom constraints, not generally a sufficient test for the full certificate. When \(q=H\), it is a full folded certificate because the top loads are forced by conservation.

**Proof.** For \(i<q\), both low and high preimages are forests. The elementary Euler identities of 4339 give expected low component count 2, expected high component count 1. We prove that the high preimage is nonempty and connected almost surely, inductively over \(i\). If a map has no vertex above \(i\), then all lower positive superlevel sets are connected by the induction hypothesis. Along a diametral path their intersections are intervals, because the source is a tree; hence the label sequence is unimodal. At these levels all edges have label increments \(+1\) or \(-1\), since \(i<H\). Such a sequence of nonnegative integers bounded by \(i\) has length at most \(2i\), less than \(D\) by the definition of \(q\). This contradicts that the path is diametral. At \(i=0\) there is already a contradiction from the absence of a bottom loop. The high preimage is therefore nonempty and its mean component count 1 makes it connected almost surely.

For \(q>0\) this establishes connectedness and nonemptiness of \(C\). Each exterior vertex has a unique path to \(C\). All its lower superlevel preimages containing the vertex and \(C\) contain the entire path, so no step toward \(C\) can decrease: a decrease would separate two higher labels at a cut below \(q\). Equal consecutive labels are impossible outside \(C\). All steps increase by one and the first core vertex has label \(q\), proving the formula. For \(q=0\) the whole tree is the core and there are no bottom constraints.

To prove the lift condition fix \(C\) and put \(r=H-q\). Each attachment in \(S\) must be at level \(q\). If two attachments have opposite bipartition their unique path is odd. Any odd length walk from \(q\) to \(q\) in the target on \([q,H]\) uses a loop at \(H\), so its length is at least \(2r+1\). This proves necessity. Conversely, when \(S\ne\emptyset\) set
\[
 f(v)=\min\{H,q+\operatorname{dist}_C(v,S)\}\quad(v\in C).
\]
Neighboring distances differ by at most one. An equal pair at a level \(q+d<H\) on an edge of the core would imply that nearest attachments lie on opposite sides of that edge (otherwise one distance is at most the other minus one). Their distance along the tree is \(2d+1<2r+1\) and their bipartitions are opposite, contrary to the assumption. Equal pairs at \(H\) are allowed. The formula in the core thus respects all edges, including the attachment edges to exterior labels \(q-1\). If \(S=\emptyset\), the constant value \(H\) works inside the core. If \(r=0\) all distances of distinct opposite-parity attachments are at least one, and the core may be mapped constantly to \(H\).

Each vertex at distance \(j\ge1\) has exactly one parent at distance \(j-1\) toward \(C\); all exterior edges connect neighboring distance shells. Thus the number of vertices mapped to level \(q-j\) equals the load of the nonloop edge from \(q-j\) to \(q-j+1\), and both equal the shell size. The mean conditions are precisely the claimed bottom LP constraints. No restriction has been imposed on the remaining internal-core edge or vertex loads when \(q<H\). When \(q=H\), all nonloop edges have mean load 2, so the top loop has remaining mean load \(m-2H=1\), and all nontop vertices have mean load 2, so top occupancy is \(m+1-2H=2\). These are the full folded certificate requirements in that boundary case.

**Implications.** If \(2(H-q)+1>D\), the admissible core boundary must be monochromatic in the tree's bipartition; in case of equality all opposite pairs must be diametral. The reduction holds for any tree, not merely the specific comb families of 4339. It provides a smaller exact combinatorial search for the equality shell obstruction but does not resolve the linear-threshold question. The shell induction and lift equivalence passed independent reconstruction.