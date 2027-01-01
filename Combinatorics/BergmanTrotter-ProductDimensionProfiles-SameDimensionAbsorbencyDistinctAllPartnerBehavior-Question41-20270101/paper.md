# Equal dimension and absorbency do not determine all-partner product dimensions

## 1. Exact question and answer

George M. Bergman's *Further thoughts on dimensions of posets* [1, §4, displayed question (4.1), printed p. 3] asks whether finite nonempty posets having equal dimension and equal absorbency must be equivalent under the relation
\[
 P\approx P' \quad\Longleftrightarrow\quad
 \dim(P\times Q)=\dim(P'\times Q)\quad\hbox{for every finite nonempty poset }Q.
\]
Here dimension is Dushnik–Miller order dimension, the least number of chains into whose direct product a poset order-embeds. Absorbency \(\operatorname{abs}(P)\) is the largest integer \(r\ge0\) for which multiplication by every family of \(r\) nonempty chains, of arbitrary cardinality, preserves \(\dim(P)\). The question has a negative answer even when the two posets are connected (their comparability graphs are connected).

Let \(S=S_3\) be the six-element standard example: its elements are \(a_1,a_2,a_3,b_1,b_2,b_3\), with strict comparisons precisely \(a_i<b_j\) for \(i\ne j\). Let \(S_+\) denote \(S\) with an additional least element \(z\). Let \(\mathbf2=\{0<1\}\), and let \(V=\{o,u,v\}\) with strict comparisons precisely \(o<u,o<v\).

**Theorem 1 (negative answer to [1, (4.1)]).** The connected posets
\[
                 P=S\times\mathbf2,\qquad P'=S_+
\]
satisfy
\[
 \dim(P)=\dim(P')=3,\qquad
 \operatorname{abs}(P)=\operatorname{abs}(P')=1,
\]
but
\[
                 \dim(P\times V)=3,\qquad \dim(P'\times V)=4 .
\]
In particular \(P\not\approx P'\).

The first witness \(P=S\times\mathbf2\) and its product with \(V\), including the exact value of its absorbency, were already independently formalized in Lean in the public trureturing counterexample to the **different** earlier Question 4.4 of Bergman, published December 5, 2026 [3]. The second product value also follows from the older theorem of Reuter and Lin, as explicitly recorded in Bergman's [2, §3 following Question 3.3]. Our contribution is the comparison of these two witnesses to answer the later question [1, (4.1)], with a short fully self-contained proof of every value. No novelty is claimed for the earlier Question 4.4 counterexample, for the general product theorem of Reuter and Lin, or for the covering criterion in the recent Dong–Wang paper [4].

## 2. Elementary upper-bound lemma

Identify \(S\) with the six nonconstant vectors of \(\{0,1\}^3\), by setting \(a_i=e_i\) and \(b_i=\mathbf1-e_i\). Identify \(S_+\) with these six vectors together with \(\mathbf0\). These are order embeddings into the product of three binary chains.

For arbitrary nonempty chains \(C_0,C_1\), embed \(S\times C_0\times C_1\) in three chains by the coordinate rule
\[
 (p,c_0,c_1)\ \longmapsto\
              (\, (p_i,c_{p_i})\,)_{i=1}^3 .
\]
Each target chain is the ordinal sum of \(\{0\}\times C_0\) and \(\{1\}\times C_1\). The order on the two pieces is their given chain order; each point in the zero piece precedes each point in the one piece. This map is isotone. To see order reflection, if \(p\nleq q\) then some \(p_i=1>0=q_i\) detects failure. If \(p\le q\) then \(p\) has a coordinate equal to one, and \(q\) has a coordinate equal to zero; at these coordinates both vectors share, respectively, a one and a zero. Thus the two auxiliary comparisons \(c_1\le c'_1\) and \(c_0\le c'_0\) are both forced by the images. The construction is the binary special case of Bergman's earlier [2, Theorem 2.1 and Corollary 2.2], included for completeness.

For \(S_+\), every vector still has a zero coordinate. Hence for an arbitrary nonempty chain \(C\), the map
\[
                         (p,c)\longmapsto ((p_i,c))_{i=1}^3
\]
with lexicographic target chains is an order embedding: if \(p\le q\), they share a zero at any coordinate where \(q\) is zero, so a failure of \(c\le c'\) is detected there. This proves the one-chain absorption upper bound for \(S_+\), the special case of [2, Corollary 2.3].

The standard example \(S\) has dimension three: in each linear extension at most one of the ordered incomparable pairs \((a_i,b_i)\) can be reversed, since for \(i\ne j\) one has \(a_i<b_j\) and \(a_j<b_i\). A realizer must reverse all three. The cube embedding gives the upper bound. Both \(P\) and \(P'\) contain copies of \(S\), so the embeddings just given establish their dimension three and absorption of at least one arbitrary chain.

The six-element poset \(\mathbf2\times V\) has dimension two. Here are two linear extensions whose intersection is the product order:
\[
\begin{array}{rcl}
L_0&:&(0,o)<(0,u)<(1,o)<(1,u)<(0,v)<(1,v),\\
L_1&:&(0,o)<(0,v)<(1,o)<(1,v)<(0,u)<(1,u).
\end{array}
\]
Indeed, within any one \(V\)-fiber the first coordinate is ordered in both, each \((i,o)\le(j,u),(j,v)\) exactly when \(i\le j\), and any two elements over \(u,v\) are incomparable because their orders reverse between the two displayed lists. In particular the map to the pair of ranks in these two orders is an embedding into two chains. Therefore
\[
 P\times V=S\times(\mathbf2\times V)
\]
embeds in \(S\) times two chains, which embeds in three chains by the previous construction. Containment of \(S\) gives \(\dim(P\times V)=3\).

## 3. Exact lower bounds by finite conflicting pairs

For any poset \(R\), associate to each ordered incomparable pair \((x,y)\) the requirement that some realizer order put \(y<x\). Two such requirements \((x,y),(x',y')\) conflict whenever \(x\le y'\) and \(x'\le y\); no single linear extension can reverse both, because then
\[
                         y<x\le y'<x'\le y
\]
would hold in a strict linear order. Thus every \(d\)-realizer gives a proper \(d\)-coloring of the conflict graph on any chosen collection of ordered incomparable pairs, by assigning each pair to one order reversing it.

First consider \(S\times\mathbf2^3\), writing the three-bit auxiliary coordinate as a subset of \(\{1,2,3\}\). There are four pairwise conflicting ordered incomparable pairs:
\[
   ((a_1,\varnothing),(b_1,\{1,2,3\})),
\qquad
   ((a_2,\{j\}),(b_3,\{1,2,3\}\setminus\{j\}))\quad(j=1,2,3).
\]
The first pair is incomparable because \(a_1\nleq b_1\); each of the other three is incomparable because \(j\) lies outside its corresponding target subset. The reverse comparabilities also fail, since no \(b\)-element is below an \(a\)-element. For the pairs indexed by distinct \(j,k\) with \(1\le j,k\le3\), \(a_2<b_3\), and the singleton \(\{j\}\) is contained in the complement of \(\{k\}\), and conversely. The first pair conflicts with each of them since \(a_1<b_3,\ a_2<b_1\), with auxiliary inclusion in both required directions. Consequently the conflict graph contains a four-clique, so
\[
                 \dim(S\times\mathbf2^3)\ge4 .
\]
Since \(P\times\mathbf2^2=S\times\mathbf2^3\), \(P\) cannot absorb two arbitrary chains. Along with §2 this proves \(\operatorname{abs}(P)=1\).

The product \(P'\times V=S_+\times V\) has the following seven ordered incomparable pairs, numbered \(0,\ldots,6\):
\[
\begin{array}{c|cc}
i& x_i& y_i\\\hline
0&(z,u)&(b_3,v)\\
1&(z,v)&(b_3,u)\\
2&(a_1,o)&(b_1,u)\\
3&(a_1,o)&(b_1,v)\\
4&(a_2,o)&(b_2,u)\\
5&(a_2,o)&(b_2,v)\\
6&(a_3,o)&(b_3,v).
\end{array}
\]
For the first two pairs the incomparability is detected in the \(V\)-coordinate. For the other five, it is detected in the \(S_+\)-coordinate. The following conflict edges are enough:
\[
 \{0,1\},\quad
 \text{all three edges of each of the triangles }
 \{0,2,4\},\{2,4,6\},\{1,3,5\},\{3,5,6\}.
\]
Each claim follows by the cross inequalities. In particular, \(z<b_i\) for all \(i\), \(a_i<b_j\) for \(i\ne j\), and the auxiliary comparisons are either \(o\le u,v\) or equality of \(u\) or \(v\) at the cross endpoint. For edge \(\{0,1\}\) the cross auxiliary coordinates are equal, and both use \(z<b_3\).

These edges form the well-known Moser spindle conflict subgraph. In any hypothetical proper three-coloring the triangles \(024\) and \(246\) force vertex \(0\) and vertex \(6\) to have the same color (both are adjacent to the mutually adjacent vertices \(2,4\)). In the same way triangles \(135\) and \(356\) force vertices \(1,6\) to have the same color. But \(0,1\) are adjacent. Thus three colors are impossible, and \(\dim(P'\times V)\ge4\).

Since \(V\) embeds in \(\mathbf2^2\) by \(o\mapsto(0,0),u\mapsto(1,0),v\mapsto(0,1)\), the one-chain absorption of \(P'\) gives
\[
     \dim(P'\times V)\le\dim(P'\times\mathbf2^2)
           \le\dim(P'\times\mathbf2)+1=4 .
\]
The lower bound gives equality and also rules out two-chain absorption of \(P'\). Thus \(\operatorname{abs}(P')=1\). Finally the comparability graph of \(S\) is a six-cycle, hence connected. In \(S\times\mathbf2\), the copies of \(S\) at the two chain levels are connected by the comparable vertical pairs \((p,0)<(p,1)\). In \(S_+\), the least element connects to every other vertex. Both posets meet the optional stronger connectedness restriction, completing the proof of Theorem 1.

## 4. Sources and scope

[1] G. M. Bergman, *Further thoughts on dimensions of posets*, arXiv:2607.13385v1, July 2026; actual PDF https://arxiv.org/pdf/2607.13385v1, p. 3, §4, Definition 4.1 and displayed question (4.1). The author-hosted PDF actually retrieved from https://math.berkeley.edu/~gbergman/papers/unpub/re_poset_dim.pdf retains the same question. The author's September 30 updated abstract page https://math.berkeley.edu/~gbergman/papers/unpub/abstracts.html acknowledges the disproof of the separate Kelly–Trotter general lower conjecture [4]. We do not claim to resolve displayed questions (4.2), (4.4), or (4.5) of the addendum.

[2] G. M. Bergman, *Some frustrating questions on dimensions of products of posets*, Discrete Mathematics 349 (2026), 115002, https://doi.org/10.1016/j.disc.2026.115002; full PDF https://arxiv.org/pdf/2312.12615v4. Theorem 2.1 and Corollaries 2.2–2.3 give the chain embedding upper bounds. His §3 following Question 3.3 explicitly reports the previously known exact value of the product of a finite poset with a least element and the three-element \(V\) (Reuter Theorem 3′, Lin Theorem 10). This old theorem is not claimed anew. We give the small relevant instance a direct finite proof.

[3] The Omega Institute, trureturing, *Bergman's Question 4.4 is false*, actual published proof page https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Combinatorics/Poset/BergmanQuestion44Refutation.html, snapshot 087f2d5, last changed Dec. 5, 2026 as recorded on page. Its Lean formalization already identifies \(S_3\times\mathbf2\) and \(V\), proves the relevant dimension and absorbency values, and refutes the earlier question. This antecedent is fully credited. That earlier question concerned equality in the upper bound for a two-poset product, not the comparison between posets of equal invariants in [1, (4.1)].

[4] Z. Dong and K. Wang, *The Kelly–Trotter conjecture and dimension of poset products*, arXiv:2609.31441v1, September 25, 2026, actual full text https://arxiv.org/html/2609.31441v1. Their Definition 2.1 and Theorem 5.6 already establish the necessary-and-sufficient chain-covering criterion and a computable grid threshold; their Theorems 3.3 and 4.6 disprove the classical lower bound in broad families. Those recent results are outside the present claim, and no re-publication of the independently reconstructed covering theorem is made.

The novelty scope sought here is **only** the explicit negative comparison answering [1, (4.1)], with self-contained finite certificates. The ingredients \(P\), its product \(P\times V\), the chain absorption upper bounds and the general theorem yielding \(\dim(P'\times V)=4\) are prior. This note organizes these ingredients together with an elementary conflict graph obstruction into the counterexample to [1, (4.1)], and does not claim that either ingredient was unknown.

**Prior and independent proof audit.** The independent prior reviewer checked the actual July addendum (4.1), exact current searches against trureturing and the source title, and the previous live broad Bergman-poset registry gate (WRS 14,045; AIRR 5,277, only unrelated Santaló result; own aliases zero in the checked tree). No separately named answer to this exact comparison question was found. Dong–Wang's full September manuscript was also checked and does not discuss absorbency or state the comparison; it is explicitly credited for the separate covering theorem. An independent cold mathematical reviewer reconstructed the two orders on the six-element poset, the four-clique and the seven-pair Moser spindle conflict witnesses, and verified the two exact absorbencies and connectedness. No gap was identified. The pre-existing witness and old product theorem are fully credited, so no independent-priority assertion is made for those ingredients.
