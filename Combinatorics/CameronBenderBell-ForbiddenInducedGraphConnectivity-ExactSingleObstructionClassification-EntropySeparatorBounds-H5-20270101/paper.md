# The unique single forbidden graph with a nontrivial limiting connectivity probability

## Abstract

We answer Peter J. Cameron's historical Problem 5 (also in the British Combinatorial Conference problem list). Among single finite forbidden induced graphs, the only one whose uniformly random avoiding graph has a limiting connectivity probability strictly between zero and one is the four-vertex path. Its probability is exactly one half at every size greater than one, in both the labelled and unlabelled models, as classically known. The proof does not assume closure under disjoint union. More generally, every hereditary graph class of superexponential normalized speed has a subsequence along which both a random graph and its complement are connected. If its logarithmic speed has positive quadratic coefficient \(\gamma\), for each fixed separator bound the simultaneous failure probability is at most \(\exp(-(2\gamma-\varepsilon)n)\) infinitely often. This coefficient is optimal for the class of all graphs. Neither the subsequence conclusion nor the single-obstruction classification asserts that the connectivity limit exists for all forbidden induced graphs.

## 1. Source question and statements

Let \(\mathcal P\) be an isomorphism-invariant hereditary class of finite simple graphs, meaning that taking an induced subgraph preserves membership. Assume that there are graphs of every positive size (equivalently, arbitrarily large graphs). Write \(L_n\) for the number of its graphs on a specified labelled vertex set of size \(n\), and \(U_n\) for the number of its isomorphism classes of order \(n\). Use either of the two normalizations
\[
 a_n=L_n/n!\quad\text{or}\quad a_n=U_n.
 \tag{1}
\]
Here normalization is only for counting; probabilities in the labelled model are still uniform among the \(L_n\) graphs on the specified set, and probabilities in the unlabelled model are uniform among the \(U_n\) classes.

For a finite graph \(H\) let \(\operatorname{Forb}_{\rm ind}(H)\) be the class of all graphs containing no induced copy of \(H\). The historical Problem 5 [C] asks which \(H\) give a limit of connectivity probabilities strictly between zero and one, in either model. The same question appears in the BCC problem list [BCC]. The source explicitly identifies the four-vertex path, denoted \(P_4\) here, as an example. The same wording is directly available in Cameron's March 28, 2000 printed collection, https://webspace.maths.qmul.ac.uk/p.j.cameron/preprints/oldprob.pdf .

**Theorem 1 (complete single-obstruction answer).** In either sampling model, the only finite nonempty forbidden graph \(H\) for which the limiting connectivity probability exists and belongs to \((0,1)\) is \(P_4\). For \(P_4\) the probability equals \(1/2\) for every \(n>1\). For \(H=K_2,2K_1,P_3,\overline{P_3}\), the limits exist and equal \(0,1,0,1\), respectively. For \(H=K_1\) there are no nonempty avoiding graphs. For every other finite nonempty \(H\), the limsup of the connectivity probability equals one.

The last statement deliberately neither asserts a limit nor excludes failure to converge. It suffices for the exact question asked.

The general mechanism yields stronger joint connectivity information. For \(K\ge0\) fixed and \(n>K+1\), let \(D_{n,K}\) be the event that there exists a set of at most \(K\) vertices whose deletion leaves a disconnected graph, either in the random graph \(G\) or in its complement \(\overline G\). Thus outside \(D_{n,K}\) both graphs are \((K+1)\)-vertex-connected; in this range this description agrees with the standard vertex-connectivity convention. Denote its probability by \(\delta_{n,K}\).

**Theorem 2 (hereditary connectivity and entropy separators).**
In either sampling model:

(a) If \(\limsup_{n\to\infty}a_n^{1/n}=\infty\), then for \(K=0\),
\[
 \liminf_{n\to\infty}\delta_{n,K}=0.
 \tag{2}
\]

(b) If
\[
 \gamma=\limsup_{n\to\infty}\frac{\log a_n}{n^2}>0,
 \tag{3}
\]
then for every fixed \(K\) and every \(0<c<2\gamma\), infinitely many \(n\) satisfy
\[
 \delta_{n,K}<e^{-cn}.
 \tag{4}
\]
The convention \(-\log0=+\infty\) is harmless. Equivalently the limsup of \(-n^{-1}\log\delta_{n,K}\) is at least \(2\gamma\).

The conclusions concern subsequences separately in the two sampling models. Under (b), by diagonal selection there is a subsequence with growing deterministic \(K\) and joint failure probability as in (4) for any fixed \(c<2\gamma\). No assertion about the rate at which that growing \(K\) can be chosen is made.

(c) When \(\mathcal P\) has finite colouring number \(r\ge2\) in the Alekseev–Bollobás–Thomason theorem, \(\gamma=(1-1/r)\log2/2\), so its joint failure probability is less than
\[
 2^{-((1-1/r)-\varepsilon)n}
 \tag{5}
\]
infinitely often for every \(0<\varepsilon<1-1/r\). This applies to non-addable hereditary classes as well.

For the class of all graphs, the coefficient \(2\) in (4) is sharp in both models, for every fixed \(K\). 

## 2. Counting bad graphs by induced pieces

Call a graph bad if the event \(D_{n,K}\) holds. For \(n>K+1\), a bad graph admits a partition
\[
 V=S\sqcup A\sqcup B,\quad |S|=K,\quad |A|,|B|\ge1,
 \tag{6}
\]
such that there are either no edges or all edges between \(A\) and \(B\). Indeed a deletion of \(s\le K\) vertices from \(G\), or from \(\overline G\), gives two nonempty parts with no edges between them in that graph. Retain one vertex in each part and move any additional \(K-s\) vertices to the separator. This is possible since \(n-2\ge K\), and it preserves the no-edge or all-edge condition.

The induced pieces \(G[S\cup A]\) and \(G[S\cup B]\) are in \(\mathcal P\). Crucially this remains true for an all-edge cut in \(G\): the pieces are taken in \(G\), not in its complement, so no complement-closure hypothesis is needed. They determine \(G\) when their common separator is identified and the type of cross adjacency is specified. Conversely arbitrary pieces may fail to agree on the separator or may give a graph outside \(\mathcal P\). Counting all pieces therefore gives an upper bound, with no assumption of closure under any gluing operation.

Write \(m=n-K\), \(i=|A|\), \(j=m-i=|B|\). In the labelled model there are \(n!/(K!i!j!)\) ways to choose the ordered triple of sets \(S,A,B\). With either cross type there are at most \(L_{i+K}L_{j+K}\) possibilities for the induced pieces. Therefore, dividing the bad count by \(n!\),
\[
 \delta_{n,K}a_n
 \le \frac{2}{K!}\sum_{i=1}^{m-1}
 \frac{(i+K)!}{i!}\frac{(j+K)!}{j!}a_{i+K}a_{j+K}
 \le 2n^{2K}\sum_{i=1}^{m-1} a_{i+K}a_{j+K}.
 \tag{7}
\]
In the unlabelled model choose two isomorphism classes of induced pieces, choose an ordered list of \(K\) different marked vertices in a fixed representative of each, identify corresponding marked vertices, and specify either cross type. Every graph admitting (6) is obtained by such a tuple: an arbitrary ordering of its actual separator determines one tuple in representative pieces via isomorphisms. The number of choices in each representative is at most \(n^K\); the gluing produces at most one isomorphism class per tuple. Thus (7) holds in this model too, including \(K=0\).

Consequently, in either model with the shifted series \(b_m=a_{m+K}\),
\[
 \delta_{m+K,K} b_m
 \le 2(m+K)^{2K}\sum_{i=1}^{m-1} b_i b_{m-i}\qquad(m\ge2).
 \tag{8}
\]
All coefficients are strictly positive by the nonempty-at-all-sizes assumption.

## 3. A weighted convolution growth lemma

We use the following general estimate, which also quantifies why separators are rare along a subsequence.

**Lemma 3.** Let \(w_m>0\) be finite and suppose for sufficiently large \(m\)
\[
 w_m\le C\sum_{i=1}^{m-1}w_i w_{m-i}
 \tag{9}
\]
for a fixed \(C>0\). Then \(w_m\le B^m\) for some finite \(B\).

**Proof.** Choose an integer \(M\) beyond which (9) holds, and the polynomial \(P(z)=\sum_{m=1}^{M}w_mz^m\). The power series
\[
 W(z)=\frac{1-\sqrt{1-4CP(z)}}{2C}
     =P(z)+CW(z)^2
\]
has nonnegative coefficients and positive radius, since \(P(0)=0\). By induction its \(m\)-th coefficient majorizes \(w_m\), using its \(P\)-term for \(m\le M\) and (9) for \(m>M\). Evaluating at one sufficiently small positive \(z\), the inequality \(w_m z^m\le W(z)\) implies an exponential majorant. \(\square\)

First, the \(K=0\) version of (2) follows immediately: if \(\delta_{m,0}\ge d>0\) eventually, (8) gives (9) for \(b_m=a_m\).

For positive quadratic entropy, the polynomial overhead in (8) is absorbed by a quadratic exponential normalization; this is why (b) holds for every fixed K. We now prove that claim.

Suppose contrariwise that \(\delta_{n,K}\ge e^{-cn}\) eventually for some \(c<2\gamma\). By (8), for sufficiently large \(m\),
\[
 b_m\le 2(m+K)^{2K}e^{c(m+K)}
      \sum_{i=1}^{m-1} b_i b_{m-i}.
 \tag{10}
\]
Choose \(d\) with \(c<d<2\gamma\), and set \(w_m=b_m e^{-dm^2/2}\). On substituting in (10) and dividing by \(e^{dm^2/2}\), the coefficient of \(w_iw_{m-i}\) is
\[
 2(m+K)^{2K}\exp\big(c(m+K)-di(m-i)\big).
 \tag{11}
\]
Since \(i(m-i)\ge m-1\) for \(1\le i\le m-1\), (11) is bounded above by a fixed finite constant independent of \(m,i\). This uses exactly \(d>c\), which dominates the factor polynomial in \(m\). Lemma 3 yields \(w_m\le B^m\), whence
\[
 \limsup_m \frac{\log b_m}{m^2}\le d/2<\gamma.
\]
But the left side equals \(\gamma\), since \(b_m=a_{m+K}\) and \(K\) is fixed. The contradiction proves (4). Diagonal selection applies as stated under (b).

To clarify the sharp scope, the zero-radius statement is for simultaneous connectivity of \(G,\overline G\) only (\(K=0\)); all stronger fixed-\(K\) and growing-\(K\) conclusions are taken under (3).

For either model, \(L_n/n!\le U_n\le L_n\) implies that the normalized quadratic growth rates coincide, since \(\log n!=O(n\log n)\). The classical Alekseev–Bollobás–Thomason theorem [ABT] supplies \(\gamma=(1-1/r)\log2/2\) for finite colouring number \(r\); the formula is applied only to its established range. This proves (5).

For all graphs, \(L_n=2^{\binom n2}\), so \(\gamma=\log2/2\). In the labelled model the event that one specified vertex is isolated has probability \(2^{-(n-1)}\), and is contained in \(D_{n,K}\) for every \(K\). In the unlabelled model adding one isolated vertex to any \((n-1)\)-vertex graph is an injection on isomorphism classes (remove an isolated vertex to invert). Also \(U_n\le 2^{n-1}U_{n-1}\): every isomorphism class of order \(n\) can be produced from a representative of an order \(n-1\) class by appending one vertex with an arbitrary neighbourhood. Thus in either model
\[
 \delta_{n,K}\ge 2^{-(n-1)}.
\]
Together with (4) this proves sharpness of the factor \(2\).

## 4. Classification for one forbidden graph

The class of all bipartite graphs, the class of all complements of bipartite graphs, and the class of all split graphs are each hereditary. A split graph admits a partition into a clique and an independent set. If \(H\) fails to belong to at least one of these three classes, then the entire corresponding class is contained in \(\operatorname{Forb}_{\rm ind}(H)\), by heredity.

For each of these three classes, fixing a labelled partition into two balanced parts and making all cross edges arbitrary produces \(2^{\lfloor n^2/4\rfloor}\) distinct labelled graphs. The within-part choices are respectively both edgeless, both complete, or one of each. Thus their normalized labelled speed and their unlabelled speed are at least \(2^{\lfloor n^2/4\rfloor}/n!\). In particular \(\gamma\ge\log2/4>0\). Theorem 2(b) then says, for every such \(H\), that along infinitely many sizes even the stronger simultaneous connectivity event has probability at least \(1-2^{-(1/2-\varepsilon)n}\). This excludes a limiting ordinary connectivity probability strictly between zero and one.

It remains to classify graphs \(H\) that are simultaneously bipartite, co-bipartite and split. Bipartiteness implies that a clique has at most two vertices; co-bipartiteness gives a partition into two cliques, so \(|V(H)|\le4\).

For order four, a co-bipartite graph in this intersection admits two disjoint edges covering its vertices (the two cliques of size two). A bipartite graph on four vertices has at most four edges. With exactly two edges it must be \(2K_2\), with exactly three it must be \(P_4\) (the other three-edge forest on four vertices, \(K_{1,3}\), lacks disjoint covering edges), and with exactly four it is \(C_4\). Neither \(2K_2\) nor \(C_4\) is split: in each any possible two-vertex clique leaves an adjacent pair in its complement, and no larger clique exists; a clique of size at most one cannot meet all edges. Conversely \(P_4\) is split, bipartite and co-bipartite.

On three vertices the intersection is exactly \(P_3\) and \(\overline{P_3}=K_2\sqcup K_1\), since \(K_3\) is not bipartite and \(3K_1\) is not co-bipartite. On two vertices it contains \(K_2,2K_1\), and on one vertex \(K_1\). This gives the complete finite list.

Forbidding \(K_2\) allows only the edgeless graph and forbidding \(2K_1\) allows only the complete graph. A graph avoiding \(P_3\) is a disjoint union of cliques, since a shortest path between two nonadjacent vertices in any connected component would contain an induced three-vertex path. Among these graphs only the complete graph is connected. There are at least \(n\) different isomorphism classes, the graphs \(K_j\sqcup(n-j)K_1\) for \(2\le j\le n\) together with the edgeless graph; likewise at least \(n\) labelled graphs. Thus the connectivity probabilities tend to zero. Forbidding \(\overline{P_3}\) gives exactly the complements of those clique unions; all are connected except the edgeless graph, so the connectivity probabilities tend to one. The single-vertex obstruction leaves no positive sizes.

Finally, the classical cograph complement property [BCOR] states that every \(P_4\)-free graph on more than one vertex is disconnected or has disconnected complement, but not both. For completeness, here is a direct induction. Assume a \(P_4\)-free graph \(G\) on \(n>2\) vertices has both \(G,\overline G\) connected. Choose a vertex \(v\) such that \(G-v\) is connected (take a leaf of a spanning tree). By induction \(\overline{G-v}\) is disconnected; write its connected components as \(A_1,\ldots,A_k\), \(k\ge2\), so all edges between distinct parts are present in \(G\). Since \(\overline G\) is connected, \(v\) has a nonneighbor in each \(A_i\). Since \(G\) is connected, \(v\) has at least one neighbor \(x\) in some \(A_i\). By connectivity of the complement within \(A_i\), it has an edge \(xy\) across the partition of \(A_i\) into neighbors and nonneighbors of \(v\), choosing \(x\) accordingly, so \(xy\) is not an edge of \(G\). Let \(z\) be any nonneighbor of \(v\) in a different part. Then \(v,x,z,y\) in order induce a \(P_4\): the three consecutive pairs are edges in \(G\), and \(vz,vy,xy\) are not. This contradiction proves the property; \(n=2\) is immediate.

Since the four-vertex path is self-complementary, the complement operation is an involution on its avoiding graphs, in both labelled and unlabelled models. It interchanges connected and disconnected graphs on each \(n>1\). Thus the probability is exactly \(1/2\).

This completes the classification.

## 5. Prior work and limits of the new conclusions

[C] P. J. Cameron, *Problems*, historical Problem 5, actual author page https://cameroncounts.github.io/web/QM/oldprob.html . The question is explicitly about existing limiting connectivity probabilities strictly between zero and one, rather than proving all such limits exist.

[BCC] *BCC Problem List*, author-maintained compilation, actual p.25 source https://webspace.maths.qmul.ac.uk/p.j.cameron/bcc/allprobs.pdf#page=25 . Same single-forbidden-graph question, with the \(P_4\) example.

[BCOR] E. A. Bender, P. J. Cameron, A. M. Odlyzko and L. B. Richmond, *Connectedness, classes, and cycle index*, Combinatorics, Probability and Computing **8** (1999), 31–43, DOI 10.1017/S0963548398003423. Author PDF https://www-users.cse.umn.edu/~odlyzko/doc/probability.connected.pdf . Proposition 1.1 is the classical cograph complement property; its direct statement is also in the publisher's reprinted chapter https://www.cambridge.org/core/books/abs/recent-trends-in-combinatorics/connectedness-classes-and-cycle-index/F0C854D5543FD568BB4FECD16C1D5A87 . The exact one-half probability is expressly prior.

[B] J. P. Bell, *When structures are almost surely connected*, Electronic Journal of Combinatorics **7** (2000), R36, actual article abstract https://www.combinatorics.org/ojs/index.php/eljc/article/view/v7i1r36 . The zero-radius limsup-one result for classes assembled from connected components proves a conjecture of Compton and is expressly prior.

[BBCR] J. P. Bell, E. A. Bender, P. J. Cameron and L. B. Richmond, *Asymptotics for the probability of connectedness and the distribution of number of components*, EJC **7** (2000), R33, https://www.combinatorics.org/ojs/index.php/eljc/article/view/v7i1r33 and author PDF https://uwaterloo.ca/combinatorics-and-optimization/sites/default/files/uploads/documents/2000_09.pdf . Their qualitative classification of possible liminf/limsup pairs under the labelled/unlabelled component generating-function identities is prior. We do not claim it again. Our elementary upper enumeration (7) requires only induced heredity, not the equality of assembly generating functions or closure under disjoint union; it also handles simultaneous graph/complement separators and positive-entropy exponential subsequence bounds.

[ABT] V. E. Alekseev, and independently B. Bollobás and A. Thomason, classical hereditary speed theorem. See actual statement and prior citations in N. Alon, J. Balogh, B. Bollobás and R. Morris, *The structure of almost all graphs in a hereditary property*, J. Combin. Theory B **101** (2011), 85–110, DOI 10.1016/j.jctb.2010.10.001, author PDF https://web.math.princeton.edu/~nalon/PDFS/abbm3.pdf . The speed theorem is entirely prior; the entropy-separator bound uses it as an optional consequence, not in the elementary single-forbidden classification.

The new scope is the exact single-obstruction answer, its general non-addable hereditary mechanism, and the simultaneous fixed-size graph/co-graph separator estimate at positive quadratic entropy. Adjacent work of C. McDiarmid and P. Saller, *Random graphs embeddable in order-dependent surfaces*, DOI 10.1002/rsa.21199, Theorem 11(b), proves a limsup-one connectivity result for particular hereditary surface-embeddability classes and is credited; it does not state the simultaneous graph/co-graph separator theorem or single-obstruction classification here. Independent scoped current primary searches and the full raw WRS (14,045 records), AIRR (5,212 records), and fresh own recursive path search found no matching result. Independent prior and discovery workers both reconstructed the entire proof without gap (HARD). No ensemble-specific convergence for all other forbidden graphs is claimed.
