# Universality of simple uniform-hypergraph degree fibers: exact Boolean solution spaces, parsimonious #P-completeness, and all distinct degrees

January 2, 2027. A structural strengthening of the degree-realization framework of Behrens et al. and Deza–Levin–Meesum–Onn, with the recent unbounded-switch theorem of He explicitly credited. The new statement is a parsimonious embedding of arbitrary positive exact-one three-variable constraint systems into simple degree fibers, in every fixed uniformity \(k\ge3\), with all vertex degrees distinct and positive. The construction works also under a prescribed \(k\)-partition and preserves an exact weighted Hamming metric on the realization space.

## 1. Statements and prior distinction

For a finite labeled vertex set \(W\), a simple \(k\)-uniform hypergraph has edge set \(E\subseteq\binom Wk\). Its degree vector is \(d(E)=\sum_{S\in E}1_S\). Its degree fiber at \(d\) is the set of all such edge sets satisfying \(d(E)=d\). In the partite version, \(W\) is partitioned into \(k\) specified parts and only transversals are admissible.

A positive exact-one formula \(\mathcal F\) consists of clauses \(x_i+x_j+x_\ell=1\) in binary variables, with three distinct variables in each clause. Repeated clauses are harmless. Let \(r_i\) be the number of occurrences of variable \(i\). We assume each variable occurs, without loss of parsimonious generality as justified in §2.

**Theorem 1 (exact degree-fiber universality).** Fix \(k\ge3\) and an integer \(M>k\). From any such formula \(\mathcal F\), with \(m\) clauses, one can deterministically construct a degree vector \(d\) on
\[
                     n=(3k-1)Mm
\]
vertices, and a bijection between the satisfying assignments of \(\mathcal F\) and the simple \(k\)-uniform hypergraphs realizing \(d\). Every entry of \(d\) is positive, at most \(\binom{n-1}{k-1}\), and distinct from every other entry, regardless of whether the formula is satisfiable. The sum of its entries is divisible by \(k\). In particular every realization has trivial automorphism group, and distinct realizations are nonisomorphic.

The bijection has a common fixed-edge part and exactly two choices of variable-specific, disjoint edge families, each of size \(Mr_i\). If \(E(x),E(y)\) are the realizations associated with satisfying assignments \(x,y\), then
\[
            |E(x)\setminus E(y)|=|E(y)\setminus E(x)|
                          =M\sum_{i:x_i\ne y_i}r_i.                 \tag{1}
\]
The same equality identifies the exact threshold adjacency graph for switches of size at most a prescribed bound, and the realization set, viewed in edge-incidence coordinates, is an affine embedding of the Boolean satisfying-assignment set. For fixed \(k\) and fixed \(M=k+2\), the entire construction and the forward and inverse maps take polynomial time in the explicit formula length. The extra repetition parameter \(M\) can be arbitrarily larger (running time polynomial in the explicitly produced vertex count).

**Theorem 2 (partite version).** With the same formula, \(k,M,n\), one can construct a specified \(k\)-partition of the \(n\) labeled vertices and a degree vector such that its simple \(k\)-partite fiber is likewise in exact bijection with the satisfying assignments, with the same distance identity (1). Degrees are positive and pairwise distinct within each part. Thus distinct realizations are inequivalent even under isomorphisms preserving all the parts individually. We do not need distinct degrees across different parts for this version.

**Corollary 3.** For every fixed \(k\ge3\), counting simple \(k\)-uniform realizations of a given degree vector is #P-complete by parsimonious reductions even on degree vectors consisting entirely of distinct positive entries. This also holds for counting unlabeled (isomorphism classes of) realizations of a degree list restricted to distinct positive entries, and for prescribed-part counting with distinct positive entries within each part (including counting up to part-preserving isomorphism). The decision problems on these restricted input classes are NP-complete. Membership in #P uses the usual explicit input list of \(n\) degrees; each candidate hypergraph is guessed as the one bit vector on all \(k\)-sets or all admissible transversals, not as an ordering of edges. The assertion about unordered counting is confined to the distinct-degree regimes where there is precisely one canonical labeled representation per class.

Prior boundary: Deza, Levin, Meesum and Onn [DLMO] solved the unrestricted \(3\)-uniform degree-sequence decision problem and already established the positive/negative-weight saturation reduction from a prescribed zero-weight fiber. Hubai et al. [HMB+], Theorem 3, extended this to the partite \(3\)-uniform decision problem via numerical 3-dimensional matching. Both results are expressly credited; no first general NP-hardness is claimed. Behrens et al. [BEFHRST] and Behrens [B] used pseudo-threshold grids for local-switch obstructions, and He [H] recently gave an arbitrary-size two-realization obstruction in every uniformity. No first unbounded-switch theorem is claimed. Here the new ingredient is the exact small-support rowspace certificate for a cyclic-ported incidence matrix encoding *arbitrary* exact-one instances, yielding the precise full fiber, distinct degrees, and parsimonious count rather than only decision hardness or one family of two-realization fibers.

## 2. Counting source, distinct literal normalization

We use the #P-completeness under parsimonious reductions of positive exact-one-in-three satisfiability, as in Hunt, Marathe, Radhakrishnan and Stearns [HMRS], actual Definition 2.9, Theorem 3.8 and Corollary 3.11. For completeness our reduction does not rely on whether a convention permits repeated literals inside a clause or unused variables.

The following four positive exact-one clauses on six fresh variables have exactly one satisfying assignment:
\[
 (a,b,c),\quad(a,b,d),\quad(c,d,e),\quad(a,e,f).
\]
The first two imply \(c=d\), the third implies \(c=d=0,e=1\), the fourth implies \(a=f=0\), and the first gives \(b=1\). Use \(z=c=0\) as a distinguished fresh forced zero. For every occurrence of an original variable \(x\) in a clause introduce a new occurrence variable \(y\) and another new variable \(u\), and impose the positive clauses \((x,z,u)\) and \((y,z,u)\), both with distinct variables. They force \(u=1-x\) and \(y=x\) uniquely. Replace the original clause by its three distinct occurrence variables. If an original variable occurs nowhere, use one new clause \((x,z,u)\) with fresh \(u\), retaining both choices of \(x\) and exactly one extension per choice. The resulting positive exact-one instance has distinct variables in each clause, every named variable occurs, and every satisfying assignment of the original has exactly one extension; its size is linear. Thus the specified source restriction is parsimonious, including the trivial empty-clause cases. All subsequent formulas mean this normalized input (or an already normalized one).

## 3. Construct the row-star system

Put \(d_0=k-1\ge2\). For each variable \(i\), enumerate its occurrences \(j=0,\ldots,r_i-1\) in any fixed order. Introduce a variable core \(G_i\) with
\[
 N_i=Mr_i,\qquad L_{i,s},R_{i,s}\ (s\in\mathbb Z/N_i\mathbb Z).
\]
Its edges are \(L_{i,s}R_{i,s+h}\) for \(h=0,\ldots,d_0-1\), with cyclic subscripts. These are the **pair columns**. Each column is a distinct formal element, incident with its two endpoints, and all cores are disjoint.

In addition there are \(2M\) distinct **triple columns** for each original clause: one positive and one complementary column for each copy \(q=0,\ldots,M-1\). If the clause contains the occurrence \(j\) of variable \(i\), its positive copy \(q\) is incident with \(L_{i,qr_i+j}\), and its complementary copy \(q\) with \(R_{i,qr_i+j}\). Do this for all three variables of the clause, so each triple column is incident with three vertices in three different cores. Every core vertex has precisely one incident triple column. The \(M\) consecutive copies of the complete occurrence list in the index \(s\) will be essential in §4.

Let \(W\) be the set of all pair and triple columns and \(V\) the set of all core vertices. Define the \(0,1\) incidence matrix \(A\) with rows indexed by \(V\) and columns by \(W\), whose entry is one when that column is incident with that vertex. Write
\[
                      S(v)=\{e\in W:A_{v,e}=1\}.
\]
Each such row-star has size exactly \(d_0+1=k\). All row-stars are distinct: two vertices in different cores share no pair column, while distinct vertices in one core share at most one pair column (the backbone graph is simple), and each vertex has \(d_0\ge2\) pair columns. We shall regard the column set \(W\) as the eventual hypervertex set, and the row-stars as its distinguished \(k\)-sets.

Give each column a desired residual incidence
\[
 b_e=\begin{cases}
 1,& e\text{ a pair column or positive triple column},\\
 2,& e\text{ a complementary triple column}.
 \end{cases}                                                       \tag{2}
\]
Thus \(b\in\mathbb R^W\) belongs to the rowspace of \(A\): take the real row coefficients \(1/3\) at all left vertices and \(2/3\) at all right vertices. Pair sums equal 1, positive triple sums 1, complementary triple sums 2. This fractional solution exists for every formula, whether or not it has a binary solution.

There are \(\sum_iN_i=3Mm\) left vertices and the same number of right vertices. The pair columns number \(d_0\sum_iN_i=3(k-1)Mm\), and the triple columns number \(2Mm\). Hence \(|W|=(3k-1)Mm=n\) as claimed, and \(\sum_e b_e=3kMm\).

We need the following simple cut fact.

**Lemma 4.** For any integers \(d\ge2\) and \(N\ge d\), the bipartite graph with edges \(L_sR_{s+h}\) for \(0\le h<d\) is \(d\)-edge-connected.

Proof. For a nonempty proper cut specified by index subsets \(P,Q\) on its two sides, its size is \(\sum_{h=0}^{d-1}|(P+h)\triangle Q|\). If \(|P|\ne|Q|\), each summand is at least one, giving \(d\). Otherwise \(P\) is nonempty proper. If it has at least one cyclic run, then \(|P\triangle(P+1)|\ge2\). In the single-run case the \(d\) shifts are distinct (their unique starts differ), and all but possibly one contribute at least two, giving \(2(d-1)\ge d\). In the multiple-run case \(|P\triangle(P+1)|\ge4\); pair consecutive summands, obtaining at least \(4\lfloor d/2\rfloor\ge d\). A singleton cut has exactly \(d\) edges, giving equality for the minimum. This includes \(d=2\) (the connected even cycle). \(\square\)

## 4. The central certificate: all smallest rowspace supports are row-stars

**Lemma 5.** For any nonzero \(y\in\operatorname{row}(A)\) with \(|\operatorname{supp}y|\le k\), there is a unique core vertex \(v\in V\) and nonzero scalar \(t\) such that \(y=t1_{S(v)}\). In particular no nonzero rowspace vector has support smaller than \(k\), and the only \(0,1\) rowspace vectors of weight \(k\) are the row-stars.

Proof. Write \(y=A^Tf\), where \(f\) is a real coefficient vector on core vertices. Put \(g(L)=f(L)\), \(g(R)=-f(R)\) in each core. On a pair column \(LR\), the value is \(g(L)-g(R)\). Delete from each backbone core precisely the pair edges whose \(y\) coordinate is nonzero. On each remaining component, \(g\) is constant.

By Lemma 4, a disconnected core consumes at least \(d_0=k-1\) distinct nonzero coordinates. Since \(2d_0>k\), at most one core is disconnected. First suppose all are connected. Write \(a_i\) for the constant signed value \(g\) in core \(i\). For every clause with variables \(i,j,\ell\), its \(M\) positive coordinates are all \(a_i+a_j+a_\ell\), and its \(M\) complementary coordinates are their negatives. If the sum were nonzero, this alone would give more than \(k\) nonzero coordinates. Thus all triple coordinates vanish, and all pair coordinates vanish by connectedness of the retained cores, contradicting \(y\ne0\).

There is therefore exactly one disconnected backbone core, say variable \(i\). In all other cores, the signed value is a constant \(a_j\). Every clause not involving \(i\) has all coordinates zero by the same repetition observation. For an occurrence \(j\) of \(i\) in a clause containing two other variables \(u_j,v_j\), define its required signed value
\[
                        t_j=-a_{u_j}-a_{v_j}.
\]
Because a clause has three distinct variables, the values in the two other cores are indeed constants, and the corresponding positive triple coordinate is zero exactly when the value of \(g\) at its \(L\)-port equals \(t_j\). The complementary triple coordinate is likewise zero exactly when the value of \(g\) at its \(R\)-port equals \(t_j\).

We show all \(t_j\) coincide. If two of them differ, choose two such occurrence indices \(j_1<j_2\) once and for all. In each repetition block \(q\), consider the path inside that block of the backbone which joins the left vertices \(L_{i,qr_i+j_1}\) and \(L_{i,qr_i+j_2}\). Explicitly consecutive left vertices \(L_{i,s}\) and \(L_{i,s+1}\) join via \(R_{i,s+1}\), using shifts 1 and 0; both shifts exist since \(d_0\ge2\). The path lies entirely in that occurrence block, no wrap being needed. If the positive triple coordinates at both end ports vanish, their signed values are the different constants \(t_{j_1},t_{j_2}\). Then some pair coordinate along that path is nonzero, since otherwise the signed values would agree throughout the path. Therefore every block supplies at least one nonzero coordinate, either one of its two chosen positive triple coordinates or a pair coordinate on its internal path. These witnesses for different blocks are distinct: their backbone vertices and paths are distinct and the positive triple copies are distinct formal columns. Different column types cannot collide. As \(M>k\), this is impossible. If \(r_i=1\) there is just one target and no comparison needed. Thus there is a common required signed value \(t_*\) throughout the affected core.

Let \(U=\{v\in V(G_i):g(v)\ne t_*\}\). Every member of \(U\) contributes a distinct nonzero triple coordinate, since each core vertex has a unique incident triple column and no triple column contains two vertices of the same core. If \(U\) were empty, every clause involving \(i\) would vanish at all ports, all other clauses already vanish, and every pair coordinate would vanish; this contradicts \(y\ne0\). Also \(|U|\le k\) since there are at most \(k\) nonzero coordinates, and \(|V(G_i)|=2Mr_i>k\), so \(U\) is proper. Each backbone edge crossing \(U\) has endpoints with unequal \(g\), hence contributes a nonzero pair coordinate. Lemma 4 guarantees at least \(d_0\) such edges. These are distinct from the triple coordinates, giving
\[
                         k\ge|\operatorname{supp}y|
                                      \ge |U|+d_0 .
\]
Since \(k=d_0+1\), it follows that \(U=\{v\}\) is a singleton.

Finally consider the row coefficient vector with the original constants in all other cores, and constant signed value \(t_*\) in the affected core. It belongs to \(\ker A^T\): all pair differences vanish, and every clause triple and its complement vanish by the common target and prior observation on other clauses. The actual row coefficient vector differs from it only at \(v\). Hence \(y\) is a nonzero scalar times the row of \(A\) at \(v\). The row-stars are distinct, so this is unique as asserted. \(\square\)

The repeated-block argument is why sparse degree-two backbones already suffice for \(k=3\); there is no expansion, random graph, or large-uniformity hypothesis.

## 5. Deterministic generic kernel weights

By orthogonality, a \(k\)-set indicator \(1_S\) annihilates the real kernel of \(A\) iff it is in \(\operatorname{row}(A)\). Lemma 5 gives
\[
 \Big(\sum_{e\in S}w_e=0\text{ for every }w\in\ker A\Big)
                        \iff S=S(v)\text{ for some }v.             \tag{3}
\]
Moreover \(1_{\{e\}}-1_{\{f\}}\) is not in \(\operatorname{row}(A)\) for distinct \(e,f\), since its support size two is smaller than \(k\). Thus all coordinates can simultaneously be made distinct.

Here is an integer choice with polynomial bit length. Choose a full-rank square submatrix \(P\) of \(A\) of order \(s=\operatorname{rank}A\), using independent rows and pivot columns, with nonzero integer determinant. For each free column construct an integer kernel vector \(z_j\): put \(\det P\) in that free coordinate, zero in all other free coordinates, and solve for the pivot coordinates by the adjugate formula. The selected rows span the rowspace, so these are in \(\ker A\) and form a real basis. Every coordinate has magnitude at most \(s!\), by the determinant expansion on a \(0,1\) matrix including replacement columns. Put \(U=s!\), \(D=kU+2\), and
\[
                          w=\sum_{j=0}^{n-s-1}D^j z_j.             \tag{4}
\]
For a \(k\)-set functional, the resulting polynomial coefficients in \(D\) have magnitudes at most \(kU\); for a coordinate difference they have magnitude at most \(2U\le kU\). For any such nonzero polynomial with leading index \(j\), the leading term has magnitude at least \(D^j\), strictly exceeding the sum of magnitudes of lower terms, which is at most \(kU(D^j-1)/(D-1)<D^j\). Thus (3) yields the exact equivalence for this one weight vector:
\[
                 w(S)=0\iff S=S(v),\qquad w_e\ne w_f\ (e\ne f).  \tag{5}
\]
Its bit length is \(O(n^2\log(n+1))\), since \(s\le n\) and \(\log(s!)=O(n\log(n+1))\). Rank, pivot minors and integer kernel vectors are computable by exact polynomial-time rational linear algebra. All subsequent enumeration of \(k\)-sets is polynomial for fixed \(k\). This choice is not based on a probabilistic genericity test.

## 6. Saturation turns exactly the binary row choices into the whole degree fiber

Let \(E_+=\{S\in\binom Wk:w(S)>0\}\) and let \(d_+=d(E_+)\). Output
\[
                            d=d_++b.                              \tag{6}
\]
Both \(w\in\ker A\) and \(b\in\operatorname{row}(A)\), so \(w\cdot b=0\). Therefore any candidate simple realization \(E\) of (6) satisfies
\[
 \sum_{S\in E}w(S)=w\cdot d=w\cdot d_+
                              =\sum_{S\in E_+}w(S).               \tag{7}
\]
The right side is the maximum possible sum over all subsets of \(\binom Wk\). If equality holds, no strictly positive set can have been omitted and no strictly negative set can have been included: each such defect would subtract a strictly positive amount from the maximum. By (5), only row-stars \(S(v)\) may then be chosen or not chosen, and the required remaining degrees are exactly \(b\). Conversely every subset of row-stars with those remaining degrees produces a realization by adjoining all of \(E_+\). This is precisely the saturation step credited to [BEFHRST, DLMO, H]. It is valid even if there is no realization, since \(w\cdot b=0\) was assured with an explicit fractional row decomposition not requiring satisfiability.

Write \(\xi_v\in\{0,1\}\) for presence of each row-star. The remaining system is \(A^T\xi=b\). Each pair column gives \(\xi_L+\xi_R=1\) in its core. Connectivity and bipartiteness imply that there is one Boolean variable \(x_i\) per core with \(\xi_{L_{i,s}}=x_i\) and \(\xi_{R_{i,s}}=1-x_i\) for every index. Every positive triple column for clause \(i,j,\ell\) now gives \(x_i+x_j+x_\ell=1\), exactly the original constraint; every complementary triple yields \((1-x_i)+(1-x_j)+(1-x_\ell)=2\), the identical constraint. Repetitions impose no additional freedom or restriction. Hence every satisfying assignment has exactly one extension to a realization, and every realization has exactly one recovered assignment. This is the promised bijection. It proves both counts and decision equivalence, not merely the existence of a special realization.

The fixed positive part is common. For \(x_i=1\) the variable-specific edge set consists of all \(N_i\) left row-stars, and for \(x_i=0\) all \(N_i\) right row-stars. Stars are distinct both between and within cores, and positive edges are disjoint from stars. Thus if a variable changes it deletes \(N_i\) distinct edges and adds \(N_i\) distinct edges; if it does not change no edge changes in its family. This proves (1) exactly. In particular the coordinate map has each variable encoded in at least one affine coordinate \(x_i\) or \(1-x_i\), is injective, and gives an affine isomorphism between the convex hull of satisfying assignments and the convex hull of edge-incidence vectors in the fiber (when nonempty). This is the literal meaning of realization-space universality asserted here; no claim that every abstract polytope is a degree-fiber hull is made.

## 7. All degrees distinct and the partite version

Every column belongs to \(c_e=2\) or \(3\) distinct row-stars, corresponding to the vertices incident with it. Its residual \(b_e\) is at least 1 and at most \(c_e\). Therefore each \(d_e=d_+(e)+b_e\) is positive and at most the number of all \(k\)-sets through \(e\), since its \(c_e\) zero-weight row-stars are all excluded from \(E_+\). The sum is a multiple of \(k\), by \(\sum_e b_e=3kMm\) and the obvious divisibility for the positive part.

For distinct columns \(e,f\) with \(w_e>w_f\), replacing \(f\) by \(e\) in each positive \(k\)-set through \(f\) but not \(e\) injects into positive \(k\)-sets through \(e\) but not \(f\). Every row-star containing \(f\) but not \(e\) gives an additional image point outside that injection: replace \(f\) by \(e\) in the zero-weight star, obtaining a strictly positive set with zero-weight inverse. Distinct such stars give distinct additional points. Consequently
\[
 d_+(e)-d_+(f)\ \ge\ 
                  |\{v:f\in S(v),e\notin S(v)\}|.                 \tag{8}
\]
We verify the right side is large enough despite the residual difference.

Any two distinct pair columns have different unordered endpoint pairs (within a core the graph is simple). Any two distinct triple columns have disjoint incidence vertices, because each core vertex has just one triple column. A pair column has both ends within one core, whereas a triple column has one incident vertex per participating core; so a pair and triple share at most one incidence vertex. Thus every pair of distinct columns has at least one row-star containing \(f\) but not \(e\). In the sole case that \(b_f>b_e\), namely \(b_f=2,b_e=1\), column \(f\) is a complementary triple and has three incidence vertices. If \(e\) is a pair it shares at most one vertex with \(f\), giving at least two witnesses; if \(e\) is a positive triple it shares none, giving three. In either case (8) is at least two and hence strictly exceeds \(b_f-b_e=1\). All other cases already have at least one witness and \(b_f\le b_e\). Therefore \(d_e>d_f\) whenever \(w_e>w_f\); all final degrees are pairwise distinct by (5).

This forces every automorphism to fix each vertex. More generally, an isomorphism between realizations of the vector must fix labels, since degrees are distinct and equal coordinatewise. Conversely every unlabeled realization of the sorted degree list admits exactly one relabeling by matching degrees to their assigned labels; it is thus one of the labeled realizations already enumerated. This proves the exact isomorphism-class interpretation on the stated distinct input regime, including no satisfiability assumption for the construction.

For the partite case, put the pair columns of the same shift \(h\) (over every variable core) into part \(h\), for \(h=0,\ldots,d_0-1\), and all triple columns into the final part. Each row-star meets every part once. Restrict \(E_+\) throughout to positive transversals of this partition and use (6) with their degree vector. The same argument (7) applies to the maximum over admissible transversals, and (5) still makes the row-stars the only admissible zero sets. The exact row-choice bijection and distance proof are unchanged.

For two columns in the same part, the replacement injection (8) preserves transversality, including the additional zero-star witnesses. The same inequality proves strict ordering and distinct degrees within each part. Every degree also obeys its admissible transversal upper bound, for the same reason as before; its total sum remains divisible by \(k\). The distinctness within parts makes each part-preserving isomorphism unique after the canonical degree relabeling. This completes Theorems 1–2.

For Corollary 3, use the parsimonious #P-hard source [HMRS] with the normalization in §2, choose \(M=k+2\), and output the explicit degree vector (6). All bounds, distinctness, and divisibility are automatic on every produced instance. Membership in #P follows by guessing the unique bit vector in the lexicographic order of the at most \(\binom nk\) possible edges (or transversals) and checking all vertex degrees. For the unlabeled version on distinct lists, sorting the degrees canonically specifies labels with an exactly one-to-one correspondence as proved above; hence the same #P membership argument is valid there, not a claim that arbitrary unlabeled graph counting belongs to #P. Dropping the count gives the stated NP-complete restricted decision cases.

## 8. A consequence and the important priority boundary

Equation (1) says explicitly that a switch exchanging at most \(Q\) edges connects two distinct realizations if and only if their satisfying assignments differ in variables of total occurrence weight at most \(Q/M\). Indeed the exclusive edges in the two realizations must be replaced, and replacing just those is a valid degree-preserving switch since the final degrees agree; no smaller direct move can effect it. Thus the complete threshold graph of such moves on the fiber agrees exactly with the corresponding weighted Hamming threshold graph of satisfying assignments. This is stronger than furnishing one obstruction to bounded switches, and may be used at any threshold without requiring a search through unwanted intermediate realizations. We make no PSPACE-completeness assertion about the resulting reconfiguration problem here.

For illustration, the three clauses \((x,y,z),(x,y,t),(z,t,u)\) give exactly two satisfying assignments. The first two force \(z=t\); the third forces \(z=t=0,u=1\); then \(x+y=1\). Arbitrary \(M\) gives a two-realization fiber with all distinct positive degrees, requiring replacement of \(4M\) edges (both \(x,y\) occur twice). This is a consequence of the general construction, not a new first unbounded-switch answer. He [H] already established that answer in December 2026. Our independently developed regular dual-graph construction for that same question has been retained as a rediscovery record and is not released as a first result.

For \(k=2\), ordinary graph degree fibers have classical two-switch connectivity and degree realizability is polynomial. Our rowspace argument crucially uses \(2(k-1)>k\); no two-uniform analogue of the above arbitrary exact-one embedding is claimed.

## 9. Exact sources, scope and verification

[HMRS] Harry B. Hunt III, Madhav V. Marathe, Venkatesh Radhakrishnan, Richard E. Stearns, *The Complexity of Planar Counting Problems*, SIAM J. Comput. 27 (1998), 1142–1167, DOI https://doi.org/10.1137/S0097539793304601 , actual https://arxiv.org/abs/cs/9809017 , Definition 2.9, Theorem 3.8, Corollary 3.11 (HTML lines 111–118, 239–241, 304–307). Positive exact-one-in-three SAT is the parsimonious counting source; the small normalization in §2 additionally ensures three distinct variables per clause and no unused variables, and proves exact unique extensions without extra counting assumptions.

[BEFHRST] Sarah Behrens, Catherine Erbes, Michael Ferrara, Stephen G. Hartke, Benjamin Reiniger, Hannah Spinoza, Charles Tomlinson, *New Results on Degree Sequences of Uniform Hypergraphs*, Electronic J. Combin. 20(4) (2013), P14, DOI https://doi.org/10.37236/3414 , actual updated PDF https://www.combinatorics.org/ojs/index.php/eljc/article/download/v20i4p14/9723/ , Proposition 3.2 and Problem 3.3, pp. 11–12. Its \(k\times k\) pseudo-threshold grid supplies exactly the positive/negative saturation and row-column selection paradigm. The appended November 2026 corrigendum pp. 19–20 only corrects degree-sum graphicality Corollaries 2.2–2.4. [B] Sarah Lynne Behrens, *Graph centers, hypergraph degree sequences, and induced-saturation*, Nebraska PhD thesis (2015), §§3.2–3.3, classifies pseudo-threshold matrices and isolated pairs differing by a three-switch. Actual searchable PDF https://scispace.com/pdf/graph-centers-hypergraph-degree-sequences-and-induced-215rckkftq.pdf .

[DLMO] Antoine Deza, Asaf Levin, Syed M. Meesum, Shmuel Onn, *Optimization over Degree Sequences*, SIAM J. Discrete Math. 32 (2018), 2067–2079, DOI https://doi.org/10.1137/17M1134482 ; also their actual one-page proof *Hypergraphic Degree Sequences are Hard*, arXiv:1901.02272v1 (2019), https://arxiv.org/pdf/1901.02272 . Its reduction (2)→(3) is explicitly the positive-weight saturation step (7), with \(wc=0\), and is bijective for a given residual zero-weight family. They use 3-partition to obtain NP-hardness. We do not claim novelty for that saturation reduction nor for general decision hardness, and do not depend on any theorem about the counting complexity of numerical 3-partition: our source is directly positive exact-one SAT, with a new exact arbitrary-formula zero-family representation and all distinct final degrees.

[HMB+] András Hubai, Tamás Róbert Mezei, Ferenc Béres, András Benczúr, István Miklós, *Constructing and sampling partite, 3-uniform hypergraphs with given degree sequence*, PLOS ONE (2024), DOI https://doi.org/10.1371/journal.pone.0303155 , actual Theorem 3 and its proof use numerical three-dimensional matching and the same saturation principle in the partite setting. Their two-realization fixed nine-vertex obstruction is also prior. Our stronger partite assertion is the exact formula-bijection, within-part degree distinctness and preserved distance for every fixed \(k\ge3\), not the first partite NP decision hardness.

[H] He, *Unbounded switch sizes in simple uniform hypergraphs*, World Research State WRS-P010366 v1, December 19, 2026, actual https://worldresearchstate.com/research/papers/WRS-P010366/v/1/ . Independent retrieval of the actual abstract found the exact arbitrary fixed-uniformity unbounded-switch claim, exactly two realizations at arbitrary even switch sizes, a cubic prism star construction and higher-rank lift. This is direct prior for the unrestricted Ferrara–Reiniger switch question, not merely a nearby result. The present proof neither claims to have posed/resolved that first nor reuses a first-priority statement for it.

Exact own canonical recursive tree at actual main 475db1f, complete Combinatorics 3,615; Graph-Theory 5,909; Discrete-Mathematics 894; Theoretical-Computer-Science 1,834; Complexity-Theory 94, checked under hypergraph-degree-fiber realization, universality, exact-one and related aliases; only unrelated hypergraphic triangulations were found. Independent current gate at 17:14 UTC: fresh AIRR 5,408 complete titles/abstracts and complete WRS 14,045 titles (live refreshed at 17:15 UTC) under two independently normalized claim rankings, no matching exact arbitrary-instance degree-fiber universality or distinct-degree parsimonious counting; actual nearest WRS-P010366 expressly credited above. Direct current and Hexagon aliases for parsimonious #P, distinct degree sequences and simple uniform-hypergraph realization counting recovered [DLMO, HMB+] and 2024 algebraic unique threshold-reconstruction results rather than this exact theorem. These are scoped searches, not a guarantee of external novelty.

Exact portable diagnostic `HypergraphDegreeFiberUniversality-ExactPortedIncidenceDiagnostic-20270102.js` (4,286 bytes) independently computes a fraction-free integer kernel and generic weights, enumerates 912,431 candidate subsets including 157,734 transversals in five formula tests, verifies all zero sets and degree distinctness, and independently enumerates the residual binary system by propagation and branching. It verifies 13 satisfying solutions (including an unsatisfiable formula case) and 47 weighted Hamming identities: PASS. The general result follows from the all-size support lemma and algebraic saturation, not from these finite checks. Independent full mathematical cold reconstructions by geometry, discovery and prior lanes all recorded HARD: exact repeated-block small-support lemma for k=3 as well as higher k, normalization, integer kernel and fractional residual, distinct positive degree witnesses, partite bijection, metric and parsimonious scope. Director independent full mathematical reconstruction also HARD; independent root checker replay PASS on all five cases, 912,431 subsets, 157,734 transversals, 13 solutions and 47 metric pairs. Final actual canonical main 46425cb complete recursive Combinatorics 3,619; Discrete-Mathematics 894; Graph-Theory 5,909; Optimization 886; Probability 14,435; Statistics 119; Theoretical-Computer-Science 1,837, with no exact CodegreeFiber, CrossPolytopeFlag, HypergraphDegreeFiber, FerraraReiniger, DeLoeraOnn or DezaLevinMeesum antecedent under the corresponding target aliases.
