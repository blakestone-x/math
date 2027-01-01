# The sharp logarithmic enumeration of quarter-turn-symmetric queens

Blake Stone — January 1, 2027

## Abstract

Let \(a(n)\) count the nonattacking \(n\)-queens configurations on an \(n\times n\) board invariant under a quarter turn. Along the admissible classes \(n\equiv0,1\pmod4\), we prove
\[
                      \log a(n)\sim \frac14 n\log n.
\]
The result identifies the leading constant in the logarithm, strengthening the earlier order-of-magnitude bounds in our December 30 companion to the Ahrens problem. We use its reduction to doubly colored bipartite magnitude pairings and the weighting of Dai–Kelly. Three disjoint reservoirs of diagonal colors guarantee completion of every sufficiently large rainbow matching in a main pool. A random sparse sample of that main pool, followed by deletion of the small number of non-linear hyperedge intersections, admits an almost-perfect matching by the classical Pippenger–Spencer theorem. The sampling probability gives a sharp counting lower bound, while bounded-length augmentations lose only an arbitrarily small fraction of its logarithmic coefficient. Uniform reservoir density is obtained by an operator-norm concentration argument for bounded color changes. The counting result does not determine the finer exponential constant or assert that every finite admissible board above the conjectured threshold is solvable.

## 1. Statement, precedent and reduction

The \(n\)-queens problem asks for \(n\) queens with no shared row, column or diagonal. Let \(a(n)\) be the number of such placements that are invariant under the rotation of the board by \(90^\circ\), counted as actual subsets of occupied squares (not modulo reflection). Necessarily \(n\equiv0,1\pmod4\), apart from the usual empty convention, by the orbit sizes of the rotation. The question about the existence of such solutions on all sufficiently large admissible boards goes back to Wilhelm Ahrens, and the related enumeration problem is Question 18(2) of the historical collection *Forgotten open questions II* [1], printed p.38. It specifically names OEIS A033148 and A260189 (the count after removing the free binary choices of rotation-orbit orientations). Our December 30 companion [2] proves eventual existence in both admissible classes, a small partial completion theorem, and \(\log a(n)=\Theta(n\log n)\), leaving the leading logarithmic coefficient explicitly undetermined. Huff's 1973 result already establishes odd-board existence, and is credited there. The weighting and rainbow formulation are due to Dai and Kelly [3] with the shifted-color extension for the even boards in [2].

**Theorem 1.** Along \(m\to\infty\),
\[
 \boxed{\ \log a(4m)\sim m\log m,\qquad
             \log a(4m+1)\sim m\log m.\ }
\tag{1}
\]
Equivalently \(\log a(n)\sim (n/4)\log n\) on the two admissible residue classes. Removing the factor \(2^{\lfloor n/4\rfloor}\) gives the same logarithmic leading coefficient. In particular this is a sharp leading coefficient in the logarithm, not a claim of a multiplicative equivalent for \(a(n)\), or of a formula of the form \((cn)^{n/4+o(n/\log n)}\) with a specified constant \(c\).

We will use a general counting lemma for dense multicolored matching problems, proved below. The structural antecedent is Glock, Munhá Correia and Sudakov [4], whose Theorem 5.2 and ensuing discussion (printed p.19) gives a counting counterpart to their rainbow completion lemma with \(n^{\Omega(n)}\) matchings, with an approximate matching and short-augmentation scheme. We explicitly credit this mechanism, the classical asymptotic hypergraph edge-coloring theorem used in their Section 3, and their statement that the roughly counted approximate matchings can be augmented with a limited loss. Our extension isolates the leading coefficient by a sparse-sampling counting argument and a separate simplified completion proof applicable to the dense weighted host here. We do not claim the original counting framework or the first superexponentially many symmetric solutions.

For clarity we recall the reduction in [2]. For a board of size \(4m+1\), use centered coordinates \(-2m,\ldots,2m\). The central queen is forced by the orbit count. Every remaining orbit consists of four queens rotated from a square whose absolute coordinate magnitudes are distinct positive integers \(a,b\), \(1\le a<b\le2m\). A zero coordinate is impossible because the center occupies the zero row/column; equality of absolute magnitudes is impossible because an orbit would repeat rows. The orbit uses the rows and columns with magnitudes \(a,b\), and in either diagonal family the positive absolute labels \(b-a,a+b\). For a board of size \(4m\), use centered coordinates \(\pm(i-1/2)\), \(1\le i\le2m\). Its analogous positive diagonal labels are \(b-a,a+b-1\). In each case these are nonzero, and distinct labels across all orbits are exactly the diagonal nonattacking condition; the two signs of each label both occur in each diagonal family. There are precisely two possible rotation orbits per unordered magnitude pair, independently selectable.

Thus a solution is equivalent to a pairing of the set \([2m]=\{1,\ldots,2m\}\) for which the two labels associated to every pair are all distinct between and within the pairs, plus the \(2^m\) free choices. The total number of unrestricted pairings times \(2^m\) is
\[
                  \frac{(2m)!}{m!}.
\]
This yields the upper bound \(\log a(4m+\epsilon)\le m\log m+O(m)\), \(\epsilon=0,1\), by Stirling's formula.

For a lower bound it suffices to pair each \(i\in[m]\) with \(m+j\), \(j\in[m]\), bijectively. Consider the complete bipartite graph with parts \(A=B=[m]\), and, for \(\eta=0,1\), give edge \((i,j)\) the two-element color set
\[
                \mathcal C(i,j)=\{j-i,\ i+j-\eta\}.
\tag{2}
\]
The actual labels of the magnitude pair are \(m\) plus these two colors, and the corresponding board size is \(4m+1-\eta\). Consequently every perfect rainbow matching, meaning one in which all \(2m\) individual colors are distinct, yields a different admissible board even if we choose just one fixed orbit orientation per pair. The two colors within any edge are distinct since their difference is \(2i-\eta>0\). Each given color occurs on at most two incident edges at a vertex, and each unordered pair of given colors occurs together on at most two edges in the whole graph, by solving the sum and difference linear equations in the two possible roles (at most one if the roles are determined by order). There are \(O(m)\) colors, contained in the integer interval \([1-m,2m]\). This is the boundedness needed below.

## 2. An explicit dense host with color slack

The weighting of Dai–Kelly [3, Lemma 3.2] on the bipartite square \([m]^2\) divides the row and column coordinates into three bins according to whether the coordinate divided by \(m+1\) is below \(1/3\), in \([1/3,2/3]\), or above \(2/3\). On the resulting nine rectangles the weights are
\[
 W=\frac1{48}\begin{pmatrix}43&34&43\\41&38&41\\36&48&36\end{pmatrix}.
\tag{3}
\]
They prove that all weighted row and column totals are \(5m/6+O(1)\), and that each color in (2) with \(\eta=0\) has weighted degree at most \(59m/72\). The extension to \(\eta=1\) is precisely as in [2]: a color changes only its sum diagonal \(i+j=c\) to \(i+j=c+1\); counts on consecutive sum diagonals in any integer rectangle differ by at most one, since the convolution of two interval indicators has consecutive increments of absolute value at most one. Across nine rectangles the change in weight is at most nine, using weights at most one. Thus for either parity the maximum color weight is at most \(59m/72+9\). We use this earlier verified weighting, with its positive linear slack relative to \(d=5m/6\).

Fix a constant \(\alpha_0>0\) small enough, for example \(1/200\). The gap
\[
 (1-\alpha_0)5m/6-59m/72-9
       =\left(\frac1{72}-\frac{5\alpha_0}{6}\right)m-9
\]
is positive linear for large \(m\). Every rectangle weight in (3) is at least \(w_*=17/24\).

For any fixed \(\tau>0\), select a weighted random spanning subgraph \(G\) by keeping each edge independently with its assigned weight. Chernoff estimates and a union bound show that with probability tending to one the following three conditions hold:
\[
 \begin{aligned}
 d_G(v)&=d+o(m) &&\text{for all vertices }v,\\
 |\{e\in E(G):c\in\mathcal C(e)\}|
       &\le (1-\alpha_0)d&&\text{for every color }c,\\
 e_G(S,T)&\ge (w_*/2)|S||T|
           &&\text{whenever } S\subset A,\ T\subset B,\ 
                                           |S|,|T|\ge\tau m.
 \end{aligned}
\tag{4}
\]
In the first line one can use additive error \(m^{3/4}\) for each vertex, with exponential tail in \(m^{1/2}\) while there are only \(2m\) vertices. In the second there are \(O(m)\) colors, each the sum of at most \(2m\) independent bounded indicators with the stated weight bound and a fixed linear margin. In the third, each expectation is at least \(w_*|S||T|\ge w_*\tau^2m^2\), and the failure probability for a specific pair is \(\exp(-\Omega_\tau(m^2))\), surviving a union bound over at most \(4^m\) pairs. We fix any such realization for the argument below. All assertions are uniform for \(\eta=0,1\). Deleting edges preserves our color boundedness.

The following sections prove that the number of perfect rainbow matchings in any \(G\) of this type is \(m^{(1-o(1))m}\). We allow the host \(G\) to be chosen after the fixed small counting parameters; this is legitimate for a lower bound on the number of matchings in the complete colored graph.

## 3. Three disjoint reserve pools with uniform large-set density

Choose a fixed \(q>0\) so small that \(q<1/10\) and \((1-3q)^2>1-\alpha_0/2\). Independently label each color with a pool \(i\in\{0,1,2,3\}\), with probabilities \(p_0=1-3q\) and \(p_1=p_2=p_3=q\). Let \(G_i\subset G\) consist of those edges whose two colors have both received label \(i\). Discard edges with differing labels. Edge colors of different retained pools are disjoint, although the pools use the same vertex sets.

For each \(i\) and vertex \(v\), the expected degree is \(p_i^2 d_G(v)\). Changing a single color label affects at most two edges incident to a particular vertex, by the boundedness in Section 1. With \(O(m)\) independent color labels, the scalar bounded-differences inequality gives, simultaneously for all vertices and all four pools with high probability,
\[
                  d_{G_i}(v)=p_i^2d+o(m).
\tag{5}
\]
For instance take additive error \(m^{3/4}\), yielding a normal-type exponential tail \(\exp(-\Omega(m^{1/2}))\) for a given vertex; a union bound suffices. This avoids treating the edge-selection indicators as independent when their colors overlap.

We also need large-set density simultaneously over arbitrary linear-size subsets in the small reserve pools. The operator-norm argument below supplies this directly. Let \(A_i\) be the \(m\times m\) bipartite adjacency matrix of \(G_i\), with expectation \(p_i^2A_G\). Expose the color labels one at a time and use the associated Doob martingale for the self-adjoint dilation
\[
                  \mathcal D(A_i)=
             \begin{pmatrix}0&A_i\\ A_i^{\mathsf T}&0\end{pmatrix}.
\]
Changing one color label while keeping all others fixed affects only edges having that color; its difference matrix in bipartite coordinates has maximum absolute row and column sums at most two. Its operator norm is at most two by \(\|B\|_{\rm op}\le\sqrt{\|B\|_1\|B\|_\infty}\). Dilation preserves the rectangular operator norm. Thus changing a label changes the dilated matrix by norm at most two. Conditional averaging over unexposed labels preserves this bound, and the actual Doob difference is the deviation of one conditional value from a convex combination of such values, hence also has norm at most two. These are self-adjoint conditionally mean-zero differences whose squares are bounded above by \(4I\). There are only \(O(m)\) labels.

The matrix Azuma inequality of Tropp [5, Theorem 7.1], applied to these differences and their negatives, therefore gives with high probability
\[
                     \|A_i-p_i^2A_G\|_{\rm op}\le m^{3/4}
                     \quad(i=0,1,2,3),
\tag{6}
\]
since the tails are bounded by \(O(m)\exp(-c m^{1/2})\). Equivalently the dilation of the centered matrix has that same norm. This uses only independent color labels, not independent edge retention or independent matrix entries. In particular for every \(S,T\) with sizes at least \(\tau m\), (4),(6) give
\[
 e_{G_i}(S,T)
 \ge p_i^2e_G(S,T)-m^{3/4}\sqrt{|S||T|}
 \ge (q^2w_*/4)|S||T| \quad (i=1,2,3)
\tag{7}
\]
for sufficiently large \(m\), since \(q,\tau\) are fixed and the error divided by \(|S||T|\) is \(O_\tau(m^{-1/4})\). This is uniform over all such sets, including sets chosen using a matching in the sampled graph. We choose and fix a labeling realizing (5)–(7).

For the main pool \(G_0\), put \(d_0=p_0^2 d\). By (4),(5),
\[
 d_{G_0}(v)=d_0+o(m),\qquad
 d_{G_0}(c)\le(1-\alpha_0)d
       \le(1-\alpha_0/2)d_0.
\tag{8}
\]
The last inequality uses \(p_0^2>1-\alpha_0/2\) and
\(1-\alpha_0\le(1-\alpha_0/2)^2\). Hence the near-regularity and color slack survive the reservation step.

## 4. Arbitrary almost-perfect rainbow matchings can be completed

We next establish the exact robustness used for counting. Choose \(\tau=q^2/20\) in Section 2, and let the fixed \(\varepsilon>0\) be small enough, depending only on \(q,\tau,w_*\), that
\[
 13\varepsilon<q^2/10,\qquad
 6\varepsilon<(q^2w_*/8)\tau^2 .
\tag{9}
\]
The choice can be made arbitrarily small. We show that **every** rainbow matching \(M_0\) in \(G_0\) of size \(k\ge(1-\varepsilon)m\) can be completed to a perfect rainbow matching using at most \(m-k\) augmentations, deleting at most two edges and inserting at most three per augmentation.

Suppose the current rainbow matching \(M\) has not yet saturated the parts and was obtained after at most \(m-k\le\varepsilon m\) augmentations. At most \(3\varepsilon m\) of its edges belong to the reserve pools. Block all reserve colors already used by \(M\), at most \(6\varepsilon m\) colors, and delete from each reserve graph any edge using such a color. This deletes at most \(12\varepsilon m\) edges incident to any one vertex, and at most \(6\varepsilon m^2\) edges globally, by our color boundedness and the fact that each color in the host has at most \(d\le m\) occurrences by (4). Colors used in \(G_0\) never occur in reserve graphs and need not be blocked there.

Choose an unmatched vertex \(a\in A\) and an unmatched vertex \(b\in B\). Let \(U\subset B\) be the neighbors of \(a\) in unblocked \(G_1\) that are matched by \(M\), and \(V\subset A\) the corresponding neighbors of \(b\) in unblocked \(G_2\) that are matched. Each reserve has vertex degree at least \(q^2d/2\) for large \(m\) by (5). Since the current matching misses at most \(\varepsilon m\) vertices on each side, (9) gives
\[
 |U|,|V|\ge q^2d/2-13\varepsilon m
             \ge\tau m .
\tag{10}
\]
Here \(d=5m/6\), and the indicated constants leave a strict margin. Let \(S\subset A\) be the \(M\)-partners of \(U\), and \(T\subset B\) the \(M\)-partners of \(V\); they have the same respective sizes. By (7), \(G_3\) contains at least \((q^2w_*/4)|S||T|\ge(q^2w_*/4)\tau^2m^2\) edges between them. Removing all edges blocked by already-used colors costs at most \(6\varepsilon m^2\), strictly smaller by (9). Hence there is an unblocked \(G_3\) edge \(xy\), \(x\in S,y\in T\).

Let \(x'\in U\) denote the \(M\)-partner of \(x\), and \(y'\in V\) the \(M\)-partner of \(y\). The middle reserve edge \(xy\) is not in \(M\), since all colors of any reserve edge of \(M\) are blocked. Thus \(x,x',y',y\) are distinct: if the two indicated matching edges were the same then \(xy\) would be that edge. None is \(a\) or \(b\), which are unmatched. The alternating path
\[
                         a\,x'\,x\,y\,y'\,b
\tag{11}
\]
has its first, third and fifth edges in unblocked pools \(G_1,G_3,G_2\) respectively, and its second and fourth edges in \(M\). Its three new edges have mutually disjoint color sets because the reserve pools are disjoint, and none of those colors is used by \(M\), by blocking. Replacing the two matching edges of the path with its three new edges increases the size by one and preserves the rainbow property. The number of current matching edges outside \(G_0\) increases by at most three. This establishes the inductive hypothesis and enlarges the matching until size \(m\). In particular all choices of near-perfect \(M_0\) are completable, and the final matching differs from \(M_0\) in at most \(5(m-k)\le5\varepsilon m\) edges in symmetric difference. The argument is a length-five specialization of the reserve-augmentation mechanism of Glock–Munhá Correia–Sudakov [4]; the stronger large-set density of (4) and its preservation (7) make five reserve pools unnecessary here.

## 5. A sharp count of almost-perfect rainbow seeds

Fix any constant \(0<\delta<1/2\). From the fixed main graph \(G_0\), independently keep each edge with probability
\[
                              p=m^{-1+\delta}.
\tag{12}
\]
Call the resulting random graph \(G'\), and put \(D=p d_0\asymp m^\delta\to\infty\). By (8) the mandatory vertex degrees have expectation \(D+o(D)\), and the color degrees have expectation at most \((1-\alpha_0/2)D\). For a fixed small \(\zeta>0\), Chernoff estimates and a union bound over \(O(m)\) degrees ensure with probability \(1-o(1)\) that
\[
 (1-\zeta)D\le d_{G'}(v)\le(1+\zeta)D,\qquad
                   d_{G'}(c)\le(1+\zeta)D
\tag{13}
\]
simultaneously. The error in the original mandatory mean is \(o(D)\). The upper tails for any color with small mean can be bounded by domination by a binomial with at most \((1-\alpha_0/2)d_0\) trials of probability \(p\), rounding harmlessly; all failures are exponentially small in \(m^\delta\) for fixed parameters.

Turn \(G'\) into a 4-uniform hypergraph \(\mathcal H'\): its vertices are the two bipartite parts and the disjoint set of color labels, and edge \((a,b)\) gives the hyperedge \(\{a,b,c_1,c_2\}\) for its color pair. A hypergraph matching is exactly a rainbow bipartite matching. Two distinct hyperedges share two or more vertices only if some pair of vertices is contained in both. In the original host every pair codegree is at most two: two graph vertices determine at most one edge, a graph vertex and color at most two, and two colors at most two as explained in Section 1. Therefore each original edge belongs to at most \(\binom42=6\) unordered-other-edge conflict possibilities involving a shared vertex pair. The total number of conflicting unordered pairs in the original \(\mathcal H\) is \(O(m^2)\). By independence in (12), the expected number remaining with both edges sampled is \(O(m^2p^2)=O(m^{2\delta})\).

Let \(R_m=m^{(1+3\delta)/2}\). Markov's inequality shows that with probability \(1-o(1)\) the number of conflicts is at most \(R_m\), because \(2\delta-(1+3\delta)/2=(\delta-1)/2<0\). Furthermore \(R_m=o(mD)\), since \((1+3\delta)/2-(1+\delta)=(\delta-1)/2<0\). Delete one sampled hyperedge for each conflicting pair (the union of those deletions is at most the number of pairs). This leaves a **linear** 4-uniform hypergraph \(\mathcal L\), in which two distinct hyperedges share at most one vertex. Its maximum degree is at most \(\lceil(1+\zeta)D\rceil\) by (13). Its number of edges is at least
\[
               |E(\mathcal L)|\ge (1-\zeta)mD-R_m
                              =(1-\zeta-o(1))mD,
\tag{14}
\]
because each original bipartite edge was counted once in the degree sum over \(A\). No assertion of near-regularity of \(\mathcal L\) at every color vertex is needed.

We invoke the classical Pippenger–Spencer asymptotic chromatic-index theorem [6], in exactly the linear maximum-degree formulation stated and justified by Glock et al. [4, Theorem 3.1, printed p.10]: for each fixed uniformity and \(\zeta>0\), a linear hypergraph of sufficiently large maximum degree \(D'\) has its edges partitioned into at most \((1+\zeta)D'\) matchings. The same bound with any larger upper degree parameter is valid (and here the actual maximum tends to infinity by (14), since each edge meets exactly one of \(m\) vertices in \(A\)). Thus \(\mathcal L\) has a matching of size at least
\[
 \frac{|E(\mathcal L)|}{(1+\zeta)\lceil(1+\zeta)D\rceil}
     \ge \left(\frac{1-\zeta-o(1)}{(1+\zeta)^2+o(1)}\right)m .
\tag{15}
\]
All uses of the theorem are now on a linear hypergraph, even though the original two-fold coloring was only 2-bounded. We did not assume a sparse exact balanced matching theorem.

Choose \(\zeta>0\) sufficiently small in terms of \(\varepsilon\), for example \(\zeta\le\varepsilon/20\). For large \(m\), the size in (15) exceeds \(k=\lceil(1-\varepsilon)m\rceil\), so a submatching of exactly \(k\) exists in \(G'\) with probability \(1-o(1)\). Denote by \(\mathcal S_k\) the set of all rainbow matchings of size \(k\) in the fixed \(G_0\). For any particular such matching the probability that all of its edges are sampled in (12) is exactly \(p^k\), since edge sampling is independent. A union bound over all candidates then gives
\[
             |\mathcal S_k|p^k\ge 1-o(1),\qquad
             |\mathcal S_k|\ge \tfrac12 m^{(1-\delta)k}
\tag{16}
\]
for sufficiently large \(m\). This is the counting step: drawing a very sparse host automatically forces many potential almost-perfect rainbow matchings in the original host. Its leading exponent can approach \(m\log m\) because \(\delta>0\) was arbitrary.

## 6. From counts of seeds to perfect matchings

For every \(M_0\in\mathcal S_k\), select one perfect rainbow matching supplied by Section 4; one may select deterministically by imposing an arbitrary edge ordering and taking the first valid sequence of augmentations. Every such chosen completion \(M\) differs from its seed by at most \(5(m-k)\le5\varepsilon m\) edges in symmetric difference. For any fixed output \(M\), the number of possible seeds that can be assigned to it is no more than the number of subsets of the at most \(m^2\) host edges of size at most \(\lfloor5\varepsilon m\rfloor\), because the symmetric difference with \(M\) determines the seed uniquely. Hence this number is at most
\[
 \sum_{t=0}^{\lfloor5\varepsilon m\rfloor}\binom{m^2}{t}
 \le(\lfloor5\varepsilon m\rfloor+1)m^{10\varepsilon m}
 =m^{10\varepsilon m+o(m)}.
\tag{17}
\]
We need no injectivity of augmentation, and the bound counts many invalid seeds only to enlarge the preimage bound.

Combining (16),(17) gives at least
\[
 m^{\big((1-\delta)(1-\varepsilon)-10\varepsilon-o(1)\big)m}
\tag{18}
\]
distinct perfect rainbow matchings in the original dense colored host. For each fixed \(\delta>0\), the choices of \(\zeta,\varepsilon\) can be made arbitrarily small while satisfying (9); all subsequent asymptotics hold for these fixed choices as \(m\to\infty\). Taking the lower limit of logarithms divided by \(m\log m\), then \(\varepsilon\downarrow0\) and \(\delta\downarrow0\), gives a lower limit at least one. One may equivalently fix any desired error in the leading coefficient and choose both constants sufficiently small before taking \(m\) large. There is no unproved simultaneous asymptotic uniformity in vanishing parameters; all probabilistic and hypergraph estimates were used at fixed parameters followed by this limit.

The same argument holds for each of the two colorings in (2), giving the lower bound in (1). The unrestricted magnitude-pairing upper bound in Section 1 gives the matching upper limit. This proves Theorem 1, including the same coefficient for the orientation-quotient counts.

The main quantitative improvement over the \(\Theta(n\log n)\) result of [2] lies in obtaining a nearly full-size collection of distinct seeds in (16), and controlling all completions by disjoint-color reserve pools so that the inverse multiplicity only loses an arbitrarily small part of the leading logarithmic exponent. A count produced by arbitrary small partial matchings and uniform completion, as in [2], only fixes a positive unspecified coefficient.

## 7. Sources and precise scope

[1] F. Alderliefste, *Forgotten open questions II*, December 2026, [Hexagon 2612.08091v1, printed p.38, Question 18(2)](https://hexagonmath.org/pdf/2612.08091v1#page=38). The source explicitly asks the asymptotic growth of quarter-turn symmetric queens and its orientation-quotient analogue. It separately asks the full finite existence conjecture, not resolved anew here.

[2] B. Stone, *Quarter-turn-invariant queens on all sufficiently large admissible boards*, December 30, 2026, [immutable own prior manuscript](https://github.com/blakestone-x/math/blob/e5f3365acb98bf688af9293d0cc0d51cf12ba250/Combinatorics/Ahrens-QuarterTurnQueens-ForgottenQuestionsIIQ18-EventuallyAllAdmissibleOrders-UniformCompletion-20261230/manuscript.tex). Section 1 gives the magnitude-pairing representation, Section 2 the shifted-color even branch and positive-margin weighting, Section 3 the prior \(a(n)\) bounds establishing \(\Theta(n\log n)\) without a leading coefficient. It expressly credits Huff (1973) for odd-board existence. All these prior results are acknowledged, not reasserted as new.

[3] T. Dai and T. Kelly, *On the existence of reflecting \(n\)-queens configurations*, Forum of Mathematics, Sigma **13** (2025), e169, [DOI 10.1017/fms.2025.10097](https://doi.org/10.1017/fms.2025.10097). Actual [journal primary PDF](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/C1B55C296E7F2333FCBC734237967FB0/S2050509425100972a.pdf/on_the_existence_of_reflecting_nqueens_configurations.pdf), Lemmas 2.2 and 3.2, pp.5–8, give the bounded-color rainbow formulation and weight matrix with its row and color bounds. We use these direct antecedents, including the even-color shift supplied by [2].

[4] S. Glock, D. Munhá Correia and B. Sudakov, *The \(n\)-queens completion problem*, Research in the Mathematical Sciences **9** (2022), 41, [DOI 10.1007/s40687-022-00335-1](https://doi.org/10.1007/s40687-022-00335-1), [actual author PDF](https://people.math.ethz.ch/~sudakovb/queens-completion-problem.pdf). Lemma 2.2 is the rainbow matching lemma; Sections 3, printed pp.10–15, give the asymptotic hypergraph edge coloring formulation and reserve augmentation. Their Theorem 5.2 and discussion on printed p.19 explicitly establish a counting variant with \(n^{\Omega(n)}\) completions/rainbow matchings and explain the approximate-matching augmentation and inverse-multiplicity strategy. We credit this as the substantial precedent. The leading coefficient in (1), the sparse-sampling proof at the necessary almost-perfect size, and the quantitative simplification using three color pools and operator-norm concentration are the new scope here.

[5] J. A. Tropp, *User-friendly tail bounds for sums of random matrices*, Found. Comput. Math. **12** (2012), 389–434, [DOI 10.1007/s10208-011-9099-z](https://doi.org/10.1007/s10208-011-9099-z), [arXiv:1004.4389](https://arxiv.org/abs/1004.4389), Theorem 7.1 (matrix Azuma). Standard matrix martingale concentration; not a new concentration inequality. Scalar bounded differences and Chernoff inequalities are classical.

[6] N. Pippenger, J. Spencer, *Asymptotic behavior of the chromatic index for hypergraphs*, J. Combin. Theory Ser. A **51** (1989), 24–42, [DOI 10.1016/0097-3165(89)90074-5](https://doi.org/10.1016/0097-3165(89)90074-5). Its linear maximum-degree version is stated and justified by [4, Theorem 3.1]. The hypergraph matching and coloring machinery itself is standard.

Direct current searches for the Ahrens, quarter-turn, doubly centrosymmetric and rotationally symmetric \(n\)-queens enumeration asymptotic returned the recent historical formulation, classical symmetric-count sources, ordinary \(n\)-queens enumeration, and related rainbow matching results, not an exact leading coefficient for this symmetry class. Raw WRS (14,045 records), AIRR (5,212 records), and native LeftToSolve author/symmetry searches returned no matching result. The broad own search located the December 30 manuscript [2], which was read and is deliberately credited. No claim of first eventual existence, first symmetric pairing characterization, first general rainbow completion count, or full second-order/exponential equivalent is made. Independent internal cold mathematical reconstructions checked the host weights, sparse matching count, matrix concentration, reserve augmentation, and completion multiplicity; no gap was identified.
