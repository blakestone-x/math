# Computing every possible coalescence number of a finite Markov chain

Independently internally audited research manuscript, 26 December 2026. Not externally reviewed, not a priority claim. This is an effective exact answer to Grimmett–Holmes Question 3.3, not a simple closed formula or polynomial algorithm for its first part. The kernel-graph mechanism, rank interpretation, and identical-row partition theorem are prior results, explicitly credited below.

## The problem and main theorem

Let S=[n] be nonempty, P any row-stochastic matrix, and \(\mathcal F=S^S\). A law \(\mu\) on deterministic maps is consistent with P if \(\sum_{f}\mu(f)A_f=P\), where \((A_f)_{ij}=\mathbf 1_{f(i)=j}\). Independent identically distributed maps with law \(\mu\), applied simultaneously to all starting states, give the grand coupling by random maps. Let \(k(\mu)\) be the almost sure limiting number of distinct trajectories and \(K(P)=\{k(\mu):\mu\text{ consistent with }P\}\). In the source P is irreducible; our computational characterization does not need irreducibility.

For each simple undirected loopless labeled graph H on S, let End(H) consist of all edge-preserving maps S→S. Include the graph with no edges. Write
\[
L_H(P)=\{\alpha\in\mathbb R_{\ge0}^{\mathrm{End}(H)}:\sum_f\alpha_f A_f=P,\ \sum_f\alpha_f=1\}.
\]
Call H feasible if this polytope is nonempty. For feasible H put
\[
F_H(P)=\{f\in\mathrm{End}(H):\max_{\alpha\in L_H(P)}\alpha_f>0\}.
\]
For a nonempty set F of maps, let \(r(F)\) be the minimum rank of any composition of maps in F, including the empty composition, and let \(H_F\) be the graph on S in which distinct i,j are adjacent precisely if no such composition maps i and j to the same state.

**Theorem 1.** For every P,
\[
K(P)=\{r(F_H(P)): H\text{ feasible}\}
=\{\omega(H):H\text{ feasible and }H_{F_H(P)}=H\}.
\]
For rational P of input bit length L, this is an exact deterministic \(2^{O(n^2)}\operatorname{poly}(L)\) algorithm, including construction of a consistent coupling attaining every reported number. For a specified nonempty support F, the answer to whether its coupling coalesces into one class is computable in time polynomial in n and the size of the explicit list F. The same is true for the exact number of classes.

**Theorem 2.** For rational irreducible P, deciding whether an indicated k belongs to K(P) is in NP. For every fixed k≥2, the decision problem is NP-complete even for strictly positive matrices with identical rows. For variable k, it is strongly NP-complete in the natural common-denominator rational encoding, even for strictly positive identical-row matrices all of whose entries lie strictly between \(3/(4n)\) and \(3/(2n)\). The hardness proofs use the identical-row characterization already proved by Luongo (2026).

## 1. Rank and the kernel graph

Grimmett–Holmes (2021), Theorem 3, identifies the coalescence number with the minimum rank of the support monoid. For completeness, here is a direct argument. The image sizes of compositions of the successive random maps never increase and are at least \(r(F)\), where F is the support. Choose a finite minimum-rank word. If its length is positive, its occurrence in consecutive i.i.d. blocks has a fixed positive probability, independently from block to block. Almost surely it eventually occurs, after which the image has size at most its rank. In the empty-word case the minimum is n and no merging is possible. Thus \(k(\mu)=r(F)\).

The graph \(H_F\) defined above is the standard kernel graph of the transformation monoid, used by Schaefer and in Luongo §5. Each generator preserves its edges: if adjacent i,j became equal or mergeable under f, then a word starting with f would merge them. Hence every generated transformation preserves its edges.

Take a minimum-rank word with image R of size r. Every distinct pair in R is unmergeable, since a subsequent merging word would decrease the image size further. Therefore R is a clique in \(H_F\). The fibers of a minimum-rank transformation give a proper r-coloring, because adjacent inputs cannot belong to one fiber. Consequently
\[
\omega(H_F)=\chi(H_F)=r(F).
\]
If F lies in End(H), every composition preserves the edges of H and each edge remains a distinct pair. Thus \(H\subseteq H_F\). Also, if \(F\subseteq G\), then \(H_G\subseteq H_F\) and \(r(G)\le r(F)\).

## 2. Linear programming and the exact set K(P)

If H is feasible, for each f∈F_H(P) choose a feasible vector with \(\alpha_f>0\). Such vectors exist because the feasible polytope is compact and the maximum is positive; maps outside F_H have zero weight in every feasible vector. Average the chosen vectors over F_H. The resulting consistent law has support exactly F_H, since all coefficients are nonnegative. This is a rational construction for rational P, using rational LP optimum witnesses. F_H is nonempty by normalization.

Set \(C_P(H)=H_{F_H(P)}\) for feasible H. Then \(H\subseteq C_P(H)\). Moreover \(C_P(H)\) is feasible: all maps in F_H preserve its edges, and the averaged feasible law has exactly that support. That law also witnesses \(F_H(P)\subseteq F_{C_P(H)}(P)\). Kernel inclusion and preservation then give
\[
C_P(C_P(H))\subseteq C_P(H)\subseteq C_P(C_P(H)).
\]
This shows idempotence on feasible graphs; no monotonicity of the operator with respect to arbitrary graph inclusion is asserted.

Conversely, take any consistent coupling μ with support F, and put H=H_F. Every map in F preserves H, so H is feasible. Since μ itself is feasible, \(F\subseteq F_H(P)\), implying
\[
H_{F_H(P)}\subseteq H_F=H.
\]
Edge preservation gives the opposite inclusion. Thus every coupling is represented by a feasible fixed graph, and the kernel-graph equality above gives its exact coalescence number. Every feasible H yields a coupling by averaging, and closure replaces it by a fixed graph without changing the reported number. This proves both equalities in Theorem 1.

## 3. Exact algorithms and bit complexity

Enumerate all \(2^{\binom n2}\) labeled graphs on S. For each H enumerate the at most \(n^n\) deterministic maps, retaining only edge-preserving maps. Solve the LP feasibility problem L_H(P), and if feasible, maximize each coordinate once to identify F_H(P). Each LP uses at most \(n^n\) variables, at most \(n^2+1\) equality constraints, and nonnegativity inequalities, with integer coefficients 0 or 1 and rational right-hand side from P. Standard polynomial-time exact rational LP gives feasibility, optimum sign and rational witnesses in polynomial bit complexity in the explicit LP size. Averaging at most \(n^n\) witnesses also has polynomial bit complexity in this explicit size (denominator product bit lengths add). Thus the total bit time is \(2^{O(n^2)}\operatorname{poly}(L)\) for n≥2; n=1 is trivial. This improvement over a direct enumeration of \(2^{n^n}\) supports is exponential in the exponent. For arbitrary real input P the characterization remains exact, but no Turing bit-time assertion is made.

To find the kernel graph and minimum rank from an explicit F, form the standard pair automaton whose vertices are unordered distinct pairs and a single absorbing vertex Δ. A generator f gives an arc from {i,j} to {f(i),f(j)} if distinct, and to Δ otherwise. Reverse reachability from Δ identifies all mergeable pairs in time polynomial in n and |F|. In particular r(F)=1 iff all distinct pairs are mergeable. This answers Question 3.3(2), for support specified explicitly; neither exact real-zero testing nor an exponentially compressed support is claimed polynomial.

The same pair automaton yields the minimum rank and a short witness word. Begin with the reachable image S. If its current image contains a mergeable pair, apply a shortest word merging that pair, found by pair-automaton search. That word has length at most \(N=\binom n2\), since there are precisely N nonsink pair vertices and a shortest directed path to Δ repeats no vertex. Its action on the whole image decreases cardinality by at least one. The procedure eventually stops with a reachable image R all of whose distinct pairs are unmergeable. A minimum-rank word is injective on R, so \(|R|\le r(F)\); reachability gives the opposite inequality. Thus the algorithm returns r(F), with a witnessing composite word of length at most \((n-r(F))N\). This is standard greedy pair compression, not a claim about the shortest minimum-rank word.

For each feasible graph, LP averaging gives an explicit stochastic map law attaining its reported rank. If desired, the polynomial-size support construction in the next section can then sparsify that law without changing the rank.

## 4. Polynomial certificates

Assume k∈K(P), and choose a consistent law μ with support F and minimum rank k. Choose a rank-k word in F of length at most (n−k)N, and let A⊂F be the distinct maps occurring in that word. If A is nonempty take \(\varepsilon=\frac12\min_{f\in A}\mu(f)>0\). Then \(|A|\varepsilon\le1/2\). Subtract weight ε at all maps in A and renormalize by \(1-|A|\varepsilon\). The remaining stochastic matrix \(P'\) is still in the convex hull of the deterministic matrices of F. If A is empty, take \(P'=P\) and no subtraction.

The affine dimension of the row-stochastic matrix space is \(n(n-1)\). By Carathéodory's theorem, \(P'\) has a convex representation on a set B⊂F of at most \(n(n-1)+1\) maps. Discard any zero coefficients. Restoring the subtracted weights gives a consistent probability law with positive coefficient at every member of \(A\cup B\), no maps outside F, and with the rank-k witness word still available. For A empty one has k=n, and every subset of F also has rank n. Hence a support of at most
\[
(n-k)\binom n2+n(n-1)+1
\]
maps suffices to realize any attainable rank k. In particular this is polynomial in n.

The NP certificate need only list this support. Verify that its minimum rank is k by pair compression. Verify that it supports a law consistent with P with strictly positive coefficients by maximizing t subject to \(\sum\alpha_fA_f=P,\ \sum\alpha_f=1,\ \alpha_f\ge t,\ t\ge0\). The exact optimum is positive precisely in the desired case; for no feasible LP reject. The LP now has polynomial size and rational entries. This proves NP membership, without requiring a certificate to store real-valued probabilities.

## 5. Hardness even for independent-transition chains

Use the identical-row theorem already established by Luongo (2026), Theorem 6.3: if every row of P equals a positive probability vector π, then
\[
k\in K(P)\quad\Longleftrightarrow\quad
S\text{ can be partitioned into }k\text{ parts each of }\pi\text{-mass }1/k.
\]
Necessity is the classical equal-stationary-mass theorem of the coalescence literature. For sufficiency one can choose one representative independently from each part with probability proportional to its π-mass, choose a uniform random permutation of the k parts, and map each input to the representative of the corresponding permuted part. All k representatives are distinct, the maps have rank k, and every composition has rank k because the part action is a permutation. A given input is sent to state j with probability \((1/k)\cdot k\pi_j=\pi_j\). Thus the law is consistent. The theorem is cited as prior, not a discovery of this note.

For k=2 take a positive-integer PARTITION instance \(w_1,\dots,w_n\), sum W, and the matrix with every row \(\pi_j=w_j/W\). It is positive and hence irreducible. The equal-mass theorem makes 2∈K(P) equivalent to a partition of the weights into equal sums. For a fixed k≥3, first replace every weight w_i by 2w_i, so the target half-sum is the integer W. Append k−2 weights each equal W. The total is kW, and every equal-sum k-partition must put each appended W into its own singleton block because every weight is strictly positive. The two remaining blocks must split the original doubled weights equally. This is a polynomial many-one reduction for every fixed k≥2. Combined with §4 this gives NP-completeness, with no strong-hardness assertion for fixed k.

For variable k take a 3-PARTITION instance consisting of 3k positive integers w_i with sum kB and \(B/4<w_i<B/2\). Form the identical-row matrix \(P_{ij}=w_j/(kB)\) on n=3k states. An equal-mass partition into k blocks has exactly weight B in each block. The strict range forces precisely three entries in each block. Thus the source 3-PARTITION instance is solvable if and only if k∈K(P). In the strongly NP-complete restriction where the input integers B and w_i are polynomially bounded in k, all common-denominator integer data are polynomially bounded in n. In fact \(3/(4n)<P_{ij}<3/(2n)\) for all i,j. Writing the n² identical-row entries explicitly remains polynomial in the source input. This proves strong NP-completeness in the stated rational representation.

The source problems PARTITION and 3-PARTITION are standard NP-complete and strongly NP-complete problems respectively (Garey–Johnson 1979). We do not claim novelty of these reductions in all automata or equal-weight-partition formulations. The exact complexity conclusion here concerns membership in K(P) under the finite rational stochastic-matrix input of the source problem.

## 6. Structural consequences

For fixed P, the set of consistent couplings with k(μ)≥r is a finite union of coordinate-restriction faces of the full coupling polytope:
\[
\{\mu:k(\mu)\ge r\}
=\bigcup_{H:\omega(H)\ge r}L_H(P),
\]
where each L_H is embedded by assigning zero to excluded maps. Indeed, the kernel graph of a law with rank at least r is such an H, and conversely any clique in such a preserved H survives under all compositions. A coordinate-restriction set is a face because coefficients are nonnegative; empty faces may be ignored.

Similarly the set of row-stochastic P for which \(\max K(P)\ge r\) is the finite union
\[
\bigcup_{H:\omega(H)\ge r}\operatorname{conv}\{A_f:f\in\mathrm{End}(H)\}.
\]
It is closed, as a finite union of compact polytopes, so \(P\mapsto\max K(P)\) is upper semicontinuous relative to the row-stochastic matrix space (and on its irreducible subspace). This gives an explicit polyhedral characterization instead of a search over possible coupling laws.

For fixed P the independent-row coupling has full possible support \(F^*=\{f:P_{i,f(i)}>0\ \forall i\}\). Every consistent support is a subset of F*, and the independent-row law realizes it, hence \(r(F^*)=\min K(P)\); already noted by Grimmett–Holmes. If μ* has this full support, any mixture \(t\mu^*+(1-t)\mu\), t>0, has support F*, so the set of minimum-rank laws is dense and star-shaped with respect to μ*. In fact its relative interior contains the whole relative interior of the full coupling polytope. To see the latter, for any μ in its relative interior and f in F*, a witness positive at f exists, and the ray from that witness through μ can be extended slightly in the polytope, forcing μ_f>0 by nonnegativity. These observations do not assert that other rank strata are convex.

## 7. Checks and scope

Ancillary independent implementation during discovery: enumerate transformation monoids by repeated left-composition from the identity, and compare direct minimum rank with both kernel-clique number and greedy pair-compression rank, across 200 pseudorandom map-family instances for each n=2,3,4,5,6, using LCG seed 123456789 and 1–8 maps in each family; all 1000 cases agreed, largest monoid encountered 26594. This numerical check is not required for the proofs, and not an LP implementation or formal verification.

Theorem 1 is an exact effective answer to the two parts of the primary Question 3.3, improving naive enumeration of every possible support, but it does not give a simple analytic formula for general K(P) nor an efficient algorithm polynomial in the matrix input. Theorem 2 identifies an actual matrix-input complexity barrier. The result does not address source Questions 3.8, 3.11, or 7.4 as new discoveries. No claim of first priority without additional independent literature screening.

## Primary source and prior work

- G. R. Grimmett and M. Holmes, *Coalescence in Markov Chains*, J. Theor. Probab. 39 (2026), article 49, https://doi.org/10.1007/s10959-026-01500-w ; arXiv https://arxiv.org/abs/2510.13572 ; source Question 3.3 p.8 in author manuscript https://researchers.ms.unimelb.edu.au/~mholmes1%40unimelb/coalescenceMC.pdf . Irreducible finite P, exact K(P) and which consistent couplings have k=1.
- G. R. Grimmett and M. Holmes, *Non-coupling from the past*, In and Out of Equilibrium 3 (2021), https://arxiv.org/abs/1907.05605 ; Theorem 3 gives support-monoid minimum rank, Lemma 2 support-inclusion monotonicity.
- P. Luongo, *On the number and sizes of coalescence classes in finite Markov chains*, arXiv:2612.29619v1 (17 December 2026), https://arxiv.org/abs/2612.29619 (full PDF https://arxiv.org/pdf/2612.29619). Directly checked: §5 kernel graph method, Thm 5.2 characterizes rank-two couplings with nonconstant cardinality profiles for positive P under partition balance identities, §6 generic result Thm 6.1 and Cor 6.2 answers Q3.8, Thm 6.3 exact identical-row equal-mass characterization. Its Q3.11 result is outside this manuscript. These strengthen the need for explicit attribution; none is claimed new here. The present result is all-P graph/LP enumeration and complexity.
- A. Schaefer, kernel graphs of transformation semigroups, https://arxiv.org/abs/1601.04295 (also credited by Luongo). Standard equality of clique and chromatic number with minimum rank.
- V. V. Gusev and E. V. Pribavkina, *On Synchronizing Colorings of Digraphs and the Eigenvectors of Digraphs*, MFCS 2016, https://doi.org/10.4230/LIPIcs.MFCS.2016.48 ; full paper https://drops.dagstuhl.de/storage/00lipics/lipics-vol058-mfcs2016/LIPIcs.MFCS.2016.48/LIPIcs.MFCS.2016.48.pdf . Theorem 8 connects partitionable stationary integer weights and existence of nonsynchronizing colorings in the corresponding digraph class. Related prior structure, not a claim of a new equal partition principle here.
- M. V. Volkov, *Synchronization of finite automata*, Russian Math. Surveys 77 (2022), 819–891; standard automaton pair reachability and greedy compression methods. The algorithm here is their standard minimum-rank variant, not an automata novelty claim.
- M. R. Garey and D. S. Johnson, *Computers and Intractability*, 1979, standard PARTITION and 3-PARTITION hardness.

Conventional source/priority searches on 26 December 2026: exact source ID, coalescence number plus kernel graph, coalescence grand coupling algorithm, Markov chain endomorphism kernel graph, coalescence number NP-completeness and NP-hardness, kernel graph linear programming, plus direct reading of current Luongo source. No exact general graph-polytope algorithm/complexity match was returned. This is a limited conventional search, not a universal priority guarantee. Existing public repository search for 2510.13572 found a Q7.4 rare-corner packet crediting He; this does not treat Q3.3. 
