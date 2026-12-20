# An exact ordinary zero-forcing polynomial at an articulation vertex

Let \(G\) be a finite simple connected graph with cut vertex \(v\). Let \(H_1,\ldots,H_m\) be the nonempty components of \(G-v\), and \(G_i=G[V(H_i)\cup\{v\}]\). Count seeds by the ordinary generating variable \(z\). **Main conclusion:** a smallest-order obstruction to the simultaneous ordinary and rooted endpoint-path comparisons is 2-connected. The conclusion requires both smaller-order comparisons. The statements below separate ordinary and root-suppressed zero forcing, where a suppressed root must become blue but is forbidden to act.

For each side \(i\), let \(P_i\) count ordinary forcing seeds of \(H_i\). Let \(S_i\) count seeds contained in \(H_i\) that force \(G_i\) when \(v\) is suppressed and starts white. In particular, \(S_i\le P_i\) coefficientwise: there is no force out of \(v\), and all moves in \(H_i\) remain valid after deleting \(v\). Let \(T_i=P_i-S_i\), and \(R_i=zP_i+S_i=(1+z)P_i-T_i\) be the entire root-suppressed polynomial of \(G_i\).

Let \(A_i\) count seeds in \(H_i\) that become ordinary forcing in \(G_i\) upon adjoining \(v\). Put \(D_i=A_i-P_i\): these seeds need a force by \(v\) into their side. Let \(E_i\) count seeds of \(D_i\) that force \(G_i\) even with \(v\) initially white. Put \(W_i=D_i-E_i\). Thus \(0\le W_i\le D_i\), \(0\le T_i\le P_i\), and \(A_i\le(1+z)^{|H_i|}\). In isolation the ordinary polynomial of \(G_i\) is
\[
 Q_i=(1+z)A_i-T_i-W_i.
\]
Indeed root-present seeds give \(zA_i\). Root-absent successes whose \(H_i\) restriction is ordinary-forcing give \(S_i\): any successful sequence colors \(v\) before its first use, at which time the ordinary forcing seed on \(H_i\) finishes without help. The remaining root-absent successes give \(E_i\).

**Exact formula.**
\[
 P_G=(1+z)\prod_iP_i-\prod_iT_i+
 \sum_j\left((1+z)D_j\prod_{i\ne j}P_i-W_j\prod_{i\ne j}T_i\right).
\]
For a successful global seed, at most one side needs \(v\) to force there because each vertex acts at most once. The restriction to any other side must force \(H_i\) ordinarily: none of its blue vertices are obtained by a force from \(v\), and dropping \(v\) preserves its internal forces. If no side needs \(v\) to act, the root-present term is \(z\prod P_i\); when the root is absent, at least one ordinary side must be able to supply the first force into \(v\), giving \(\prod P_i-\prod T_i\).

If a unique receiver \(j\) needs that force, its seed belongs to \(D_j\). When the root is initially blue, all other sides can finish first and then its receiver side can run. If the root is initially white, a receiver seed in \(E_j\) can supply the first force into \(v\) itself; pause its local sequence after \(v\) first turns blue, finish the other sides, and resume. A receiver seed in \(W_j\) cannot supply that force: a complete sequence using its own side as the first source could be restricted to \(G_j\), implying membership in \(E_j\). It therefore requires a source in an ordinary side other than \(j\), which removes exactly the product over those sides of \(T_i\). Conversely such a source can be run first, after which all ordinary sides finish and finally \(v\) can act inside the receiver. This gives the disjoint counted cases and the formula.

**Conditional articulation reduction.** Fix all sides other than one indexed by \(i\), and put
\[
 \alpha=\prod_{j\ne i}P_j,\quad
 \beta=\prod_{j\ne i}T_j,\quad
 \gamma=\sum_{j\ne i}D_j\prod_{h\ne i,j}P_h,\quad
 \eta=\sum_{j\ne i}W_j\prod_{h\ne i,j}T_h .
\]
Then equivalently
\[
 P_G=\beta Q_i+(\alpha-\beta)(1+z)A_i+
       (\gamma-\eta)(1+z)P_i+\eta R_i.
\]
To verify the algebra, first collect the exact formula as
\((1+z)(\alpha A_i+\gamma P_i)-\beta(T_i+W_i)-\eta T_i\),
then use \(Q_i=(1+z)A_i-T_i-W_i\) and \(R_i=(1+z)P_i-T_i\). All four multipliers are coefficientwise nonnegative because \(0\le T_j\le P_j\) and \(0\le W_j\le D_j\). Assume both the ordinary path comparison and rooted endpoint-path comparison hold on graphs of order strictly less than \(|G|\). Then \(Q_i, P_i, R_i\) are at most the corresponding polynomials on an endpoint-rooted path side of order \(|G_i|\), and \(A_i\) is at most that of the same path side because every seed from \(H_i\) becomes forcing when the endpoint is added. Replacing the whole side by that endpoint-rooted path can only increase \(P_G\). All intermediate sides remain actual graphs, so their estimates and coefficient signs remain valid. Replace all sides to obtain a spider. The comparison for ordinary spiders follows from [Menon and Singh, Corollary 3.2](https://arxiv.org/html/2405.01423), which proves the comparison for every tree.

Consequently a smallest-order failure of the **simultaneous ordinary and rooted comparison program**, if ordinary, has no cut vertex. Together with the known disconnected reduction, an ordinary failure of such minimal order would be 2-connected (the orders below three are direct). This does **not** assert that a smallest counterexample of the ordinary conjecture alone is 2-connected without the required smaller rooted comparisons. The result dovetails with the [separate suppressed-root formula](../suppressed-root-cut-vertex-4054/theorem.md): in a minimal rooted failure of the simultaneous program, the suppressed root itself is not a cut vertex.

**Reproducibility and source status.** The last section of the standalone check [check.cjs](check.cjs) verified all 5,625 ordered rooted labeled side pairs through order four (any port sets, allowing disconnected sides) by comparing the formula to direct closure enumeration. The proof does not depend on this finite regression. The rooted and ordinary formulas both admit analytic cold reconstructions. [Boyer et al.](https://arxiv.org/abs/1801.08910) frame the splitting question. [Menon and Singh, Lemma 3.3 and Corollaries 3.6–3.7](https://arxiv.org/html/2405.01423) already prove conditional wedge comparisons for cycles and outerplanar sides and should be credited; they do not give the exact arbitrary multiport polynomial in this proof or the present rooted-hypothesis conditional reduction. Targeted literature read December 20, 2026 UTC; no priority claim or external review.

## A suppressed root in a different block: full simultaneous 2-connectivity

Suppose the global problem is rooted at \(a\ne v\), where \(v\) is a cut vertex. The same exact source/receiver decomposition and one-side algebra apply if every count on the unique side containing \(a\) uses suppression of \(a\), in addition to any suppression of \(v\) specified in that count. The counts on all other sides remain ordinary with the indicated permissions at \(v\). In particular the special-side \(R_i\) suppresses both \(a\) and \(v\); this is merely an interface count and does not need a new path comparison. The same proofs work because \(v\) still acts at most once, the unique global restriction at \(a\) is never switched, and only moves into or out of \(v\) couple different sides. The quantities \(P_i,T_i,D_i,W_i\) retain their combinatorial interpretations and \(0\le T_i\le P_i,\ 0\le W_i\le D_i\).

Choose any ordinary side \(i\) not containing \(a\), which exists since \(v\) is a cut vertex. By the same nonnegative coefficient formula and the strictly smaller-order ordinary and rooted comparisons, replacing that entire ordinary side by an endpoint-rooted path does not decrease the global rooted count. Unlike the unsuppressed case, it is unnecessary to replace any other side. The resulting graph \(G'\) has a leaf \(x\) at the far end of the replacement path whose parent \(u\) also differs from \(a\) (if the replacement leg is a singleton, \(u=v\ne a\)). Apply the following leaf comparison to finish by smaller-order rooted induction.

**Leaf recurrence with different suppressed root.** For graph \(K\) with leaf \(x\) and parent \(u\), both distinct from the suppressed root \(a\), let \(f(K;k)\) denote its failed rooted count. The [Menon–Singh leaf injection](https://arxiv.org/html/2405.01423), Lemma 3.1, gives
\[
 f(K;k)\ge f(K-x;k)+f(K-\{x,u\};k-1)
\]
with suppression unchanged. Explicitly, take a failed seed on \(K-x\) and send it to itself if it lacks \(u\), or swap \(u\) for \(x\) otherwise. For its proper stalled closure on \(K-x\), adjoin \(x\) exactly when it contains \(u\). If \(u\) is present, \(x\) is blue and sees no white neighbor while its blue presence changes no prior white-neighbor counts. If \(u\) is absent, \(x\) is white and does not affect any blue vertex. Thus the image is included in a proper stalled set. For a failed seed on \(K-\{x,u\}\), adjoin \(u\) but not \(x\). From a proper stalled closure there, adjoin \(u\), and adjoin \(x\) only if \(u\) has no white neighbor in the closure's old graph. All old blue vertices retain their white-neighbor counts, and \(u\) sees either zero white neighbors or at least two. This produces a proper stalled set containing the image. The first two image categories contain \(x\) but not \(u\), or contain neither; the second injection contains \(u\) but not \(x\). Both are injective within their categories. Hence the counts add. For the endpoint-rooted path benchmark the failed count is \(\binom{n-k}{k}\), so the lower bounds from the two smaller rooted graphs sum to the required benchmark by Pascal when it is nonzero; \(k=0\) or zero target is immediate.

Combining the ordinary articulation reduction, the separate case \(v=a\) in the rooted multiport cut theorem, and the present \(v\ne a\) case shows: **every smallest-order counterexample to the simultaneous ordinary and rooted endpoint comparisons is 2-connected.** Connectivity also uses the previously established disconnected path-concatenation comparison, and orders below three are direct. This is a statement about the simultaneous program, not a proof that an ordinary-only smallest counterexample has no cut vertex unconditionally.

The additional direct closure replay for arbitrary one-vertex sums with a different suppressed root checked 15,750 side pairs with distinguished \(a\), again with arbitrary ports and no graph connectedness required for checking the interface. All pass.
