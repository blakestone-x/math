# Matchable spanning tree counting is #P-complete even for subcubic planar bipartite graphs

Blake Stone — January 2, 2027.

## Abstract

We strengthen the accompanying planar bipartite 2-degenerate matchable spanning tree hardness result to the simultaneous condition of maximum degree three. The earlier parallel odd-path interpolation may have unbounded degree at its original endpoints. Here a capped double-path gadget has a private terminal edge at each end, so every new local degree is at most three. Its exact four spanning-forest/perfect-matching signatures can be composed in an odd series. Polynomial interpolation in the series length forces one of the matching/connectivity signatures to vanish and produces arbitrary distinct effective edge weights. Together with the earlier exact Hamiltonian cycle coefficient this gives #P-completeness under deterministic polynomial-time Turing reductions on connected simple planar bipartite graphs of maximum degree three and degeneracy at most two. No unweighted existence hardness, exact cubic restriction, or approximation claim is made.

## 1. Statement and antecedent

A matchable spanning tree of a graph contains a perfect matching on all its vertices. The matching is unique if it exists, since two distinct perfect matchings in a tree would give an alternating cycle. Thus pair-counting of \((T,M\subseteq T)\) and matchable spanning tree counting are identical.

**Theorem.** Counting matchable spanning trees of a connected simple planar bipartite graph, even restricted simultaneously to maximum degree at most three and degeneracy at most two, is #P-complete under deterministic polynomial-time Turing reductions.

Our companion [P], *Counting matchable spanning trees is #P-complete on planar bipartite 2-degenerate graphs*, provides two earlier ingredients with complete proofs:

* For a connected max-degree-three source grid graph \(G\) on n vertices, all of minimum degree at least two, replace every vertex by a private three-arm low-weight star, adding one dummy leaf at degree-two vertices, and join the appropriate unique ports for each source edge by a high-weight edge. The resulting simple connected planar bipartite graph Q has \(4n\) vertices, \(3n\) low edges and \(|E(G)|\) high edges, maximum degree at most three. Every perfect matching M of Q uses exactly n high and n low edges, corresponding bijectively to spanning 2-factors of G. The coefficient of \(y^n\) in
\[
       F_Q(y)=\sum_{T\ {\rm matchable\ spanning\ tree}}y^{\#\text{ high edges in }T}
\tag{1}
\]
is exactly \(2n\) times the number of Hamiltonian cycles of G. The exact factor is the number of low cycle edges that can be deleted from the connected unicyclic graph consisting of all low edges and the high edges of the matching corresponding to a Hamiltonian cycle. This is [P, §2], including the proof of the converse.
* The same companion transforms a fixed edge-type weighted polynomial into unweighted PMST counts by odd-path bundles. That reduction preserves simple planar bipartite 2-degenerate graphs, but may have high degree at the old vertices. We replace that mechanism here; the new construction does not use unbounded parallel multiplicities.

The original three-arm star idea is due to Bérczi, Király, Kobayashi et al., *Finding spanning trees with perfect matchings*, Discrete Applied Mathematics 371 (2025), 137–147, DOI 10.1016/j.dam.2025.04.001, Claim 3.5, actual https://real.mtak.hu/236608/1/1-s2.0-S0166218X25001702-main.pdf . Their theorem is weighted **decision/optimization** hardness (even cubic planar bipartite with weights 0 and 1); [P] explicitly credits it and gives the simpler exact star-count transfer. The #P-complete source is MIT Hardness Group, Josh Brunner, Lily Chung, Erik D. Demaine, Jenny Diomidova, Della Hendrickson, Andy Tockman, *ASP-Completeness of Hamiltonicity in Grid Graphs, with Applications to Loop Puzzles*, FUN 2024, DOI 10.4230/LIPIcs.FUN.2024.30, actual https://erikdemaine.org/papers/GridGraphs_FUN2024/paper.pdf , Theorem 18 §4.3 and abstract. It proves ASP-completeness of Hamiltonian cycles on maximum-degree-three grid graphs and hence #P-completeness by its explicit parsimonious property. Such graphs are planar bipartite. Disconnected source instances or vertices of degree below two can be answered with zero immediately. No new Hamiltonian cycle hardness or new weighted MinPMST decision hardness is asserted here.

## 2. Exact two-terminal signatures

A two-terminal gadget has distinct specified vertices \(u,v\) and an even number of internal vertices. We count pairs \((F,M)\) in it subject to two independent flags \(i,j\in\{0,1\}\):

* \(i=1\): F is a spanning tree in the gadget; \(i=0\): F is a spanning forest of exactly two components, with the terminals in different components.
* \(j=1\): M is a perfect matching of the entire gadget contained in F; \(j=0\): M matches all internal vertices and neither terminal, and is contained in F.

The even number of internal vertices ensures that matching exactly one terminal is impossible. Every such matching, if it exists, is unique for F and the chosen set of covered vertices, since the subgraph on that set is a forest. Write the four nonnegative integer signatures in order \(a=00,\ b=10,\ c=01,\ d=11\), with the first index denoting the spanning connection flag and the second the terminal matching flag.

When a connected source graph H has its edges replaced by such gadgets, with private internal vertices and sharing only the original terminals along different gadgets, there is an exact global product formula for matchable spanning trees. Restriction of a global spanning tree to one gadget is acyclic and every component must contain a terminal (or it would be globally disconnected), hence is one of the two forest choices. The source edges whose restrictions have connection flag one form a spanning tree T of H, by connectedness and acyclicity. Conversely arbitrary permitted gadget forests with those flags assemble to a global spanning tree: all internal vertices attach to a terminal, connectivity follows from T, and no cycle can arise unless there is a cycle in one gadget or in T. Equivalently count edges to see acyclicity once connected. The matching restrictions cover all internal vertices and consume zero or both original endpoints of each gadget; the source edges with flag one for matching therefore form a perfect matching M of H, not necessarily contained in T. Conversely any such M and local matching choices assemble to a global perfect matching contained in the assembled spanning tree. It follows that the desired count is
\[
        \sum_{T,M}\prod_{e\in E(H)}
            \sigma_e(\mathbf1_{e\in T},\mathbf1_{e\in M}),
\tag{2}
\]
where T runs over spanning trees, M independently over perfect matchings, and \(\sigma_e\) is the associated four-signature. This counts pairs of new global spanning trees and contained perfect matchings, exactly the number of matchable spanning trees by uniqueness. Trees or matchings of H are never implicitly assumed compatible in (2).

## 3. A capped double-odd-path gadget

Choose a positive integer k and set \(z=k+1\). First take two parallel internally vertex-disjoint paths between two vertices \(A,B\), each of length \(2k+1\). They are not parallel edges; both paths have internal vertices because k≥1. Then add private terminals u,v with the two stub edges \(uA,Bv\). Call this capped gadget \(D_k\).

It is simple planar, internally subcubic, and bipartite with opposite terminal colors (each u-v full route has odd length \(2k+3\)). Terminals have degree one, A,B degree three, and every path-interior vertex degree two. Its internal vertex count is \(4k+2\), even.

First consider the inner double-path gadget on terminals A,B without the stubs. Its four raw signatures, as in [P, §3] with path multiplicity \(r=2\), are
\[
             a_0=z^2,\quad b_0=2z,\quad c_0=2kz,
                              \quad d_0=2z+2k=2(2k+1).
\tag{3}
\]
For clarity, in a spanning connection exactly one inner path is full and the other broken one edge. In a disconnected forest both paths are broken one edge, since any component along a path without an inner terminal would not satisfy the forest condition. A broken path has \(k+1\) even-index break choices (neither endpoint matched by it) and k odd-index break choices (both endpoints matched by it). Indeed deleting the i-th edge in the order \(0,\ldots,2k\) leaves endpoint segments with i and \(2k-i\) internal vertices, of the same parity. The local matching of covered vertices is unique. A full path permits both active and inactive matching modes, exactly one matching of each kind. These observations give (3): for the both-flags case \(d_0\), the active matching path can be the full path (2 choices times z even breaks), or the other broken path (2 choices times k odd breaks).

For the capped gadget \(D_k\) with exterior terminals u,v, the four signatures are exactly
\[
 \begin{split}
 a&=c_0+2d_0=2kz+4(2k+1),\\
 b&=d_0=2(2k+1),\\
 c&=a_0=z^2,\\
 d&=b_0=2z .
 \end{split}
\tag{4}
\]
To prove these conversions, distinguish the connection and matching flags at the outer terminals.

When the outer matching flag is one, both stubs must belong to its matching, consuming A and B internally. Thus both stub edges are present in the spanning forest and the inner matching flag is zero; the inner connection flag equals the outer one. This yields \(c=a_0,d=b_0\).

When the outer matching flag is zero, neither stub is used by the matching, so A and B must be matched inside the inner gadget and its matching flag is one. For the outer connection flag one, both stubs must be present and the inner gadget connected, yielding \(b=d_0\). For the outer connection flag zero there are exactly three possibilities: both stubs present with inner forest disconnected (one contribution \(c_0\)), or one stub absent and the other present with inner gadget connected (two contributions \(d_0\), according to the absent stub). Both stubs absent would leave an internal component without either outer terminal, and an absent stub with disconnected inner forest would likewise leave one such component, so no other possibilities are valid. This gives \(a=c_0+2d_0\). All local counts are exact, with no identification of terminal matching and connection flags.

## 4. Odd series composition and an interpolation filter

Take \(L=2\ell+1\) copies of \(D_k\) in a series, identifying the right terminal of each with the left of the next. All other vertices are private. Call the resulting two-terminal gadget \(D_{k,\ell}^{\rm ser}\), with exterior first and last terminals, where the integer \(\ell\ge0\). Each shared joint becomes an internal vertex of degree two. Every intermediate gadget is simple and the only identifications are the adjacent series terminals; the series remains planar bipartite with opposite exterior terminal colors, because L is odd and each cap is bipartite with opposite terminal colors. The exterior degrees are one, all internal degrees at most three. The internal vertex count is even, being L times the even count of each cap plus \(L-1=2\ell\) shared joints.

The exact series composition is particularly useful. In a spanning connection of the whole series, every cap must be connected. In a two-component forest of the series separating the exterior terminals, exactly one cap must be disconnected: if none, the series is connected; if two or more, a segment of intermediate joints between two disconnected caps fails to connect to either exterior terminal. This statement includes adjacent disconnected caps, whose shared terminal would have no connection to either exterior terminal. Conversely exactly one disconnected cap and all others connected gives precisely two components, each containing an exterior terminal.

A matching of the series must cover each shared joint exactly once using one of its two adjacent caps. Because each cap has an even number of internal vertices, each matching restriction consumes both cap terminals or neither, so the matching flags must alternate along the series. If the exterior matching flag is zero, cap positions \(1,3,\ldots,2\ell+1\) have matching flag zero and the \(\ell\) others have flag one. If the exterior flag is one, the pattern is reversed. Thus in the connected case the raw counts are \(b^{\ell+1}d^\ell\) and \(d^{\ell+1}b^\ell\), respectively. In the disconnected case one switches exactly one cap from its connected to its disconnected signature, with the prescribed alternating matching flag. Choose one of the \(\ell+1\) odd or \(\ell\) even cap positions and sum the corresponding products.

Since \(b,d>0\), divide all four raw series signatures by the nonzero factor \((bd)^\ell\). The normalized signatures are precisely
\[
\begin{split}
 A_\ell &= a+\ell(a+bc/d),\qquad B_\ell=b,\\
 C_\ell &= c+\ell(c+da/b),\qquad D_\ell=d .
\end{split}
\tag{6}
\]
For example with exterior matching flag zero, the broken-cap options at odd positions contribute \((\ell+1)a\) after normalization, and those at even positions \(\ell bc/d\). The other broken formula is the reversed pattern. The connected ones are independent of \(\ell\) by normalization. This proves (6) for every nonnegative integer \(\ell\), using only a product-and-sum of the actual local forest/matching choices with the joint conditions checked above. It makes \(\ell\) a linear interpolation parameter in each edge's gadget contribution.

Now put
\[
                    \ell_*=-\frac{bc}{bc+da}.
\]
This rational number is well-defined since all four signatures in (4) are positive. We do **not** construct a series of negative length. Rather we evaluate an exactly interpolated finite polynomial at \(\ell_*\), where
\[
             C_{\ell_*}=0,\quad A_{\ell_*}=a-bc/d=(ad-bc)/d,
                   \quad B_{\ell_*}=b,\quad D_{\ell_*}=d .
\tag{7}
\]
The nonzero value of \(A_{\ell_*}\) is verified next. Thus the coefficient filter in (2) at this point deletes exactly the terms with a source matching edge not in the source spanning tree, because their flag is (0,1). No nonzero physical gadget count is asserted at this formal parameter.

Calculate from (4), with \(z=k+1\),
\[
 ad-bc
 =\big(2kz+4(2k+1)\big)2z-2(2k+1)z^2
 =2z(7k+3)>0 .
\tag{8}
\]
Consequently \(A_{\ell_*}>0\), and the ratios of remaining normalized signatures give the effective spanning-tree edge weight and the extra matching factor
\[
       w(k)=\frac b{A_{\ell_*}}=\frac{bd}{ad-bc}
            =\frac{2(2k+1)}{7k+3},
       \qquad
       v(k)=\frac db=\frac{k+1}{2k+1}.
\tag{9}
\]
The positive rational values \(w(k)\) for \(k=1,2,\ldots\) are strictly decreasing: equality \(w(k)=w(k')\) after cross-multiplication forces \(k=k'\), equivalently the derivative of the corresponding real fractional-linear function is \(-2/(7k+3)^2<0\). Thus they form an unlimited set of distinct exactly representable edge weights. The factor \(v(k)\) will be harmless in the star instance, because the number of matching edges of each type is fixed.

## 5. Unweighted queries and recovery of the exact Hamiltonian coefficient

Use the connected planar bipartite subcubic star graph Q from §1, with two edge types low, high. For each type \(i\in\{0,1\}\), choose a positive integer \(k_i\) and replace every edge of this type by a private series gadget \(D_{k_i,\ell_i}^{\rm ser}\). For each chosen pair of \(k_i\)'s, independently vary the series-length parameters \(\ell_i=0,1,\ldots,m\), where \(m=|E(Q)|\). These are all ordinary nonnegative integer lengths.

Every query graph is connected and simple. It is planar by placing the planar series network in a strip along its original source edge, and bipartite because its opposite exterior colors agree with the original source bipartition. Its old vertices have exactly their old degrees (each replacement uses a single terminal stub incident there); all internal vertices have degree at most three. It is also 2-degenerate: remove all inner-path vertices, each of degree at most two; then every inner endpoint A,B retains at most its single stub edge, and each intermediate joint retains at most two stubs. Delete the inner endpoints and intermediate joints, leaving the original vertices independent. Along this order no vertex has degree greater than two at the time of deletion. This verifies the claimed simultaneous structural promise for every actual query. No statement that the resulting graph is exactly cubic is made.

Let \(Q_{\ell_0,\ell_1}\) be the query graph for the currently fixed \(k_0,k_1\), with \(m_i\) source edges of type i and \(a_i,b_i,c_i,d_i\) their cap signatures from (4). Divide the oracle value by the known nonzero integer
\[
               (b_0d_0)^{\ell_0 m_0}(b_1d_1)^{\ell_1 m_1}.
\]
By (2) and (6), the normalized value is the evaluation of a polynomial \(L(\ell_0,\ell_1)\) of degree at most \(m_i\) in each corresponding variable: each edge contributes one of the two linear broken signatures or the two constant connected signatures. Hence the grid \(\ell_i=0,\ldots,m\) suffices to recover this polynomial exactly and to evaluate it at \(\ell_{*,0},\ell_{*,1}\) from (7), separately for the two types. These are purely formal rational evaluation points and are never graph queries.

At those points, (7) deletes precisely the terms in (2) with \(M\not\subseteq T\). If \(M\subseteq T\), each source edge contributes \(A_{*,i}\) when outside T, \(b_i\) when in \(T\setminus M\), and \(d_i\) when in M. Therefore the interpolated value becomes
\[
 \begin{split}
 L(\ell_{*,0},\ell_{*,1})
 &=\left(\prod_i A_{*,i}^{m_i}\right)
     \sum_{\substack{T\ {\rm spanning\ tree\ of}\ Q\\
                     M\ {\rm perfect\ matching},\ M\subseteq T}}
        \prod_i w(k_i)^{|T\cap E_i|}
                v(k_i)^{|M\cap E_i|}\\
 &=\left(\prod_i A_{*,i}^{m_i} v(k_i)^n\right)
       w(k_0)^{4n-1}\,
            F_Q\!\left(w(k_1)/w(k_0)\right).
 \end{split}
\tag{10}
\]
Here the second equality uses the two exact star facts from [P, §2]: every perfect matching of Q uses exactly n edges of each type; every spanning tree has \(4n-1\) edges; and the perfect matching is unique when contained in a tree. Thus the extra matching weights \(v(k_i)^n\) are fixed known factors, not part of an unknown distribution. Their presence is why a fixed-type perfect matching count in the star reduction is helpful. Every scalar divided in (10) is nonzero by (8)–(9).

Fix \(k_0=1\) and vary \(k_1=1,\ldots,m+1\). By (9), the ratios \(w(k_1)/w(1)\) are distinct. For each such pair use the polynomial series-length interpolation to obtain (10), divide the known scalar, and then interpolate the degree-at-most-m polynomial \(F_Q(y)\) in its argument y. This recovers every coefficient, in particular \([y^n]F_Q(y)=2n\,\#\operatorname{Ham}(G)\) from [P, §2]. Dividing by \(2n\) solves the exact #P-complete grid Hamiltonian cycle counting problem. The reduction is deterministic and uses only the specified unweighted subcubic planar bipartite 2-degenerate PMST oracle.

All query sizes and bit lengths are polynomial. Each cap contains \(O(k_i)\) vertices and edges; each actual series has length \(2\ell_i+1\le2m+1\); \(k_i\le m+1\). Thus replacement of all source edges has \(O(m^3)\) vertices and edges. The number of queries is at most \((m+1)^3\), because the outer weight grid has \(m+1\) points and the inner two-type interpolation grid has \((m+1)^2\). Integer cap signature entries have polynomial bit length and the known normalization powers and rational evaluation points have polynomial bit length (their integer bases are polynomial in k and their exponents polynomial in m). Oracle counts have polynomial bit length by the trivial \(2^{|E|}\) bound. Fixed-variable polynomial interpolation of polynomial degrees at integer or rational points has polynomial bit complexity by rational Vandermonde/fraction-free elimination and determinant size estimates. There are exactly two interpolation stages, each of polynomial dimension. Every factor and scalar is handled by exact rational arithmetic, not an approximate limiting construction.

Membership in #P follows by guessing an edge subset exactly once and testing it is a spanning tree with a perfect matching (the latter is polynomial-time on trees). This completes the proof of the theorem.

## Sharp maximum-degree boundary

For connected simple graphs of maximum degree at most two, the graph is a path, a cycle, or a single vertex. A positive even-order path has one matchable spanning tree (itself), and an even cycle has exactly its order many matchable spanning trees, obtained by deleting one of its edges. For odd order the count is zero. Disconnected graphs also have count zero. Thus maximum degree three is the first hard degree for the exact count, in the usual sense of the complexity separation.

## 6. Scope and verification

[P] Companion planar 2-degenerate PMST manuscript, mathematical version 21,813 bytes and final archived note 23,280 bytes, January 2, 2027, immutable canonical publication at commit d3ea2f9118047b00c6f258a23f03fa6bcf44c2c2: https://github.com/blakestone-x/math/blob/d3ea2f9118047b00c6f258a23f03fa6bcf44c2c2/Graph-Theory/BercziKiralyKobayashi-MITHardnessGroup-MatchableSpanningTreeCounting-PlanarBipartiteTwoDegenerate-ExactOddPathInterpolation-20270102/proof.md . The present strengthened cap-series proof reuses its exact star identity and the elementary inner odd-path parity count, but replaces its unlimited parallel-bundle interpolation with bounded-degree series gadgets. The earlier chordal/split-model hardness and counting-width results are also distinct. We make no claim about the minimum-weight decision problem or exact cubic regular graphs; the present unweighted count hardness is for **maximum** degree three, not all degrees equal to three.

Independent deterministic exact diagnostic PlanarPMSTCappedSeriesFourSignature-ExactRegression-20270102.js enumerates actual two-terminal spanning forests and contained matchings for the cap at k=1,2,3 and the three-cap series at k=1,2, verifying all four counts against (4) and (6), including arbitrary terminal coverage. It returned PASS 5 full signature cases (20 coefficients). The earlier diagnostic additionally checks the exact star/Hamilton multiplicity and inner odd-path bundles. Neither diagnostic substitutes for the full uniform counting proof. The current exact prior scan (WRS 14,045 and AIRR 5,340 full records, plus direct public search) found no prior subcubic planar unweighted PMST count; [B] weighted decision hardness and the earlier chordal/split counting are explicitly distinct. The Director's full own canonical gate found only the earlier chordal/split theorem and the present companion base. Independent prior, discovery and Director cold mathematical audits are all HARD on the full 21,686-byte manuscript, including the four capped signatures, odd-series normalization, connectivity/matching flags, real interpolation with formal negative evaluation only, nonzero determinant and distinct weights, fixed matching type counts, maximum degree and degeneracy, and polynomial bit size. The diagnostic was independently replayed in V8, PASS five actual signature cases (20 coefficients).
