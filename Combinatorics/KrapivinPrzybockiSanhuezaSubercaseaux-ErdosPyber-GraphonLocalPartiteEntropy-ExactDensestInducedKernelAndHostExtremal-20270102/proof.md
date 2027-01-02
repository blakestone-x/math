# Exact total and local complete-partite entropy for measurable random kernels and host subgraphs

Blake Stone — January 2, 2027

## Abstract

We identify the exact asymptotic integral complete-partite cover and partition loads of dense random graphs, and of every fixed-uniformity hypergraph sampled from an arbitrary measurable symmetric vertex kernel \(W\). All limits hold almost surely. Total weight is governed by the integral of binary entropy; the maximum local load is instead governed by the largest entropy per vertex of an induced measurable subset. This latter variational quantity is genuinely different from global density or total entropy divided by the full vertex number. The upper bound uses the preceding density-aware hypergraph decomposition, but a new weighted tail-allocation flow assigns entropy across macroblocks rather than assigning every tail uniformly. A finite approximation to the kernel is corrected for exceptional vertices, with their entropy cost controlled uniformly. We also obtain exact worst-case complete-partite loads among **all** subgraphs of a sampled measurable support host, and in particular sharp constants for arbitrary prescribed finite block restrictions and unequal part sizes. These are integral cover and partition results; no claim for fractional decompositions or general exchangeable higher-order hypergraphon models is made.

## 1. Statements

Fix an integer \(d\ge2\). A guest is a complete \(d\)-partite \(d\)-uniform hypergraph, with \(d\) disjoint nonempty sides and all their transversals. Guests are subgraphs of their host. As in the parent manuscript [D], write \(W_c(H),W_p(H)\) for the minimum total vertex load in an integral guest edge cover or edge partition, respectively, and \(L_c(H),L_p(H)\) for the minimum maximum vertex load. Thus the cover may overlap on edges but a partition may not. Both parameters are zero on an edgeless host, and all logarithms used in their asymptotic formulas are base two.

A **vertex kernel** of uniformity \(d\) is a Lebesgue-measurable symmetric function \(W:[0,1]^d\to[0,1]\). On one probability space choose an infinite sequence of iid uniform latent variables \(U_i\in[0,1]\). Given them, independently for every unordered \(d\)-set of distinct positive integers \(e=\{i_1,\ldots,i_d\}\), put \(e\) in a hypergraph with probability \(W(U_{i_1},\ldots,U_{i_d})\). Write \(H_n(W)\) for the induced hypergraph on \([n]\). For \(d=2\) this is the usual random graph from a graphon. For \(d>2\) this is the stated vertex-latent, conditionally independent edge model, not the full class of exchangeable hypergraphs with latent variables on lower-dimensional subsets. A symmetric version may be chosen once; changes on measure-zero subsets have no effect almost surely on the countable collection of distinct-index draws.

For any symmetric measurable \(K:[0,1]^d\to[0,1]\), define
\[
 {\cal T}(K)=\frac1{d!}\int_{[0,1]^d}K,\qquad
 {\cal D}(K)=\sup_{\substack{A\subseteq[0,1]\ {\rm measurable}\\\mu(A)>0}}
            \frac1{d!\,\mu(A)}\int_{A^d} K .               \tag{1}
\]
Set \(h=h_2\) (binary entropy defined continuously at zero and one). Integrals in this paper are with respect to Lebesgue product measure, and \(\mu(A)\) denotes one-dimensional Lebesgue measure. The values (1) are between zero and \(1/d!\); \({\cal T}(K)\le{\cal D}(K)\) because the full set is allowed.

**Theorem 1 (quenched sharp integral loads).** For every vertex kernel \(W\), the following limits hold almost surely in the infinite nested sample:
\[
 \begin{split}
   \frac{\log n}{n^d} W_c(H_n(W)),\
   \frac{\log n}{n^d} W_p(H_n(W))
        &\longrightarrow {\cal T}(h\circ W),\\
   \frac{\log n}{n^{d-1}} L_c(H_n(W)),\
   \frac{\log n}{n^{d-1}} L_p(H_n(W))
        &\longrightarrow {\cal D}(h\circ W).
 \end{split}                                                       \tag{2}
\]
In particular one and the same edge partition attains both asymptotic upper bounds. The local constant uses **induced entropy density**, not the average normalized degree or entropy at the global edge density. No a priori optimal partition has to be supplied.

**Theorem 2 (sampled measurable support extremal).** Let \(F:[0,1]^d\to\{0,1\}\) be symmetric measurable, and let \(G_n(F)\) be the support hypergraph sampled on the same iid latent variables, with edge \(e\) present exactly when \(F(U_e)=1\). Take the maximum of each of \(W_c,W_p,L_c,L_p\) over all simple \(d\)-graphs on \([n]\) whose edges are a subset of \(E(G_n(F))\). Then almost surely these maxima, normalized in the same way as (2), tend to \({\cal T}(F)\) for total load and \({\cal D}(F)\) for local load. For a finite step support host one can equivalently prescribe deterministic type sizes tending to their measure proportions, rather than sampling types.

Theorem 2 concerns the maximum over all subgraphs, not just the support graph itself, which is often easy to decompose. For example, when \(F=1\) everywhere this reduces to the known unrestricted leading constant \(1/d!\), explicitly credited to [K]. The new result is its sharp host-dependent analogue.

For a finite type set \(1,\dots,t\) with proportions \(\alpha_i>0\), \(\sum_i\alpha_i=1\), a step kernel has values \(p_{\mathbf m}\) indexed by multisets \(\mathbf m=(m_1,\dots,m_t)\) with \(\sum_i m_i=d\). Formula (1) then becomes the finite variational expression
\[
 {\cal D}(h\circ W)=
    \max_{\substack{0\le x_i\le\alpha_i\\\sum x_i>0}}
    \frac{\displaystyle\sum_{\sum m_i=d}
                 h(p_{\mathbf m})\prod_{i=1}^t x_i^{m_i}/m_i!}
         {\displaystyle\sum_{i=1}^t x_i},                         \tag{3}
\]
with value zero assigned at the zero vector. The total constant is the numerator at \(x=\alpha\). A maximizer exists after including zero by continuity; if the value is positive it is attained at nonzero \(x\). In §4.1 we show the maximum can always be taken at a box corner, i.e. on a union of whole types, and that the supremum in (1) is attained for every measurable nonnegative kernel. For a \(d\)-partite host of positive, not necessarily equal, part proportions \(\alpha_1,\dots,\alpha_d\), allowing exactly one vertex from each part, the numerator becomes \(\prod_i x_i\). Its ratio is nondecreasing in each variable, since for the other variables fixed it is a nonnegative constant times \(x_i/(x_i+\sum_{j\ne i}x_j)\). Thus the extremal local and total constants are both \(\prod_i\alpha_i\). If edges are independently sampled with one fixed probability \(p\) on this host, both constants are \(h(p)\prod_i\alpha_i\). For \(d=2\), this includes unequal bipartite sides and, by adding the two shore cliques at cost at most one per vertex, the local **clique** cover number on the associated cobipartite graph.

For clarity, the leading constant for the local load is not necessarily \({\cal T}(h\circ W)\): for a kernel with \(W=1/2\) on \(A^d\) and zero elsewhere, where \(\mu(A)=a\in(0,1)\), the local constant is \(a^{d-1}/d!\), whereas the total constant is \(a^d/d!\). Both assertions follow directly from (1).

## 2. A finite decomposition inequality for arbitrary assigned orientations

We invoke the exact link-partition construction proved in the preceding manuscript [D, §§2–4], which is itself an extension of the adaptive entropy-slice technique of [K, §4]. We restate precisely the inequalities needed, including a refinement of its entropy accounting by row groups.

Set \(L=\log n\), \(R=\lceil L^3\rceil\), and partition \([n]\) into \(q=O(n/R)\) nonempty macroblocks of size at most \(R\). For each unordered \(d\)-tuple of distinct macroblocks choose a tail block and then a distinct head block; the remaining blocks supply singleton anchor vertices. Such choices are shared by all possible hyperedges on the tuple, not just the present ones. Define a link for each head block and each set of \(d-2\) distinct fixed anchor vertices from different other macroblocks. Its receiver set is the union of all macroblocks that have been assigned the tail role for this head block and these anchor blocks. The exact binary matrix on the head block columns and receiver vertices has a one for a present edge together with those fixed anchors. Every potential transversal edge (one whose \(d\) vertices occupy distinct blocks) corresponds to exactly one such link position, and the present transversal edges are exactly its one-positions.

In a link, partition each binary receiver row into longest consecutive slices with \(\binom{\ell}{a}\le B=\lfloor n/R^8\rfloor\), where \(\ell\) is slice length and \(a\) its one-count. Every non-last slice satisfies \(\binom{\ell}{a}>B/R\), since extending it by one column multiplies that binomial coefficient by at most \(R\). Group receivers having identical slice interval and identical nonempty set of one-positions into one biclique. This is an exact edge partition of the link. At every head vertex and at every singleton anchor, its membership count in guests of this link is at most the number of distinct groups, bounded by \(R^2(R+1)B=O(n/R^5)\). Lift each biclique to a complete \(d\)-partite guest by adding its fixed singleton anchors. From [D]'s exact link enumeration, the total head and anchor contribution at any vertex is at most
\(O_d(n^{d-1}/R^5)\); it is crucial that one link includes all eligible receiver blocks, not just one. Cover nontransversal present edges individually: at any vertex these have count \(O_d(R n^{d-2})\). Both terms are \(o(n^{d-1}/L)\), uniformly over all inputs and orientations when \(q=O(n/R)\).

For a fixed receiver vertex \(v\), its rows in these links can be divided into arbitrarily chosen groups \(\mathcal G\). A group consists of entire rows, not merely a subset of their positions. Let \(P_{v,g}\) and \(E_{v,g}\) be the number of potential positions and present one-positions in all the rows of group \(g\). It follows directly from the slice lower threshold, the possible one extra last slice per row, and the binomial product inequality
\(\prod_i\binom{b_i}{a_i}\le\binom{\sum b_i}{\sum a_i}\)
that the receiver load in group \(g\) is at most
\[
   \#\{\text{rows of this group}\}
       +\frac{\log\binom{P_{v,g}}{E_{v,g}}}{\log B-\log R}
 \ \le\
   \#\{\text{rows of this group}\}
       +\frac{P_{v,g}h(E_{v,g}/P_{v,g})}{\log B-\log R}.
\]
Use the convention \(P h(E/P)=0\) for \(P=0\). The number of all receiver rows of \(v\), over all links, is \(O_d(qn^{d-2})=O_d(n^{d-1}/R)\). Therefore the one common partition \(\mathcal C\) constructed above satisfies
\[
 \ell_{\mathcal C}(v)\le
       \frac{\sum_{g\in\mathcal G}P_{v,g}h(E_{v,g}/P_{v,g})}
                 {L-O(\log L)}
                  +o_d(n^{d-1}/L)                                \tag{4}
\]
for every vertex, with uniform additive error (and likewise after summing over vertices for total load). Equation (4) holds for any fixed grouping of each vertex's rows; the groups are analytical accounting devices and do not change the partition. This refined bound is just the same binomial product inequality applied group-by-group rather than to all rows together. No concentration or approximation assumption on the input \(H\) has yet been made.

## 3. Entropy-balanced tail assignment by weighted flow

Here is the new deterministic maximum-density condition controlling the tail assignment. Let every potential \(d\)-edge \(e\subseteq[n]\) have a nonnegative weight \(c(e)\in[0,1]\). Suppose \(c(e)\) is constant over the potential transversal edges of each fixed unordered \(d\)-tuple \(\mathcal U\) of macroblocks, with value \(c_{\mathcal U}\) (weights on other edges need not be constant). Define
\[
 \begin{split}
  C_n&=\sum_{e\in\binom{[n]}d}c(e),\\
  D_n&=\max_{\varnothing\ne S\subseteq[n]}
                       \frac{\sum_{e\subseteq S,\ |e|=d}c(e)}{|S|}.
 \end{split}                                                       \tag{5}
\]
There is a choice of tails, depending only on these weights and macroblocks, such that the **weighted number of tail positions** of each vertex \(v\), denoted \(A_v\), satisfies
\[
    A_v\le D_n+o(n^{d-1})\quad\text{for all }v,\qquad
                \sum_v A_v\le C_n .                               \tag{6}
\]
These uniform errors require only \(q=O(n/R)\), \(R=\lceil L^3\rceil\), and fixed \(d\).

To prove (6), for each unordered transversal macroblock tuple \(\mathcal U\) introduce a demand node of weight
\[
                     w_{\mathcal U}=c_{\mathcal U}
                                          \prod_{P\in\mathcal U}|P|.
\]
It may send its weight to any of its \(d\) macroblocks, and a macroblock \(P_i\) has receiving capacity \(D_n|P_i|\). A fractional assignment saturating all the demands exists by the finite max-flow/min-cut theorem. Indeed for any set of macroblocks \(\mathcal B\), all tuples lying wholly within it satisfy
\[
      \sum_{\mathcal U\subseteq\mathcal B} w_{\mathcal U}
          \le\sum_{\substack{e\subseteq S\\ |e|=d}}c(e)
          \le D_n |S|=D_n\sum_{P_i\in\mathcal B}|P_i|,
       \qquad S=\bigcup_{P_i\in\mathcal B}P_i.                     \tag{7}
\]
For any subset of demand nodes, taking \(\mathcal B\) to be the union of their eligible blocks verifies the exact weighted Hall inequality needed by max-flow. Equivalently attach source capacity \(w_{\mathcal U}\) to each demand, unrestricted arcs to its eligible blocks, and the stated capacities to the sink, and evaluate the finite cuts. Real nonnegative capacities cause no difficulty for the existence theorem (a feasible maximum flow exists by compactness after bounding every arc by the total demand).

Independently round each tuple to one tail block according to the fractions of its flow, divided by \(w_{\mathcal U}\). A tuple of zero weight can choose any tail. After tail selection choose any other block as head. For a vertex \(v\in P_i\), the weighted tail positions contributed by this tuple if its selected tail is \(P_i\) are exactly \(w_{\mathcal U}/|P_i|\): fix \(v\) as its unique tail vertex and then choose one vertex in each other block. Thus the expectation of \(A_v\) is at most \(D_n\). It is a sum over \(O((n/R)^{d-1})\) tuples of independent random quantities each in \([0,R^{d-1}]\) since \(c_{\mathcal U}\le1\). Hoeffding's bound with deviation \(n^{d-1}/L\) gives failure probability at most
\[
  \exp(-\Omega_d(n^{d-1}/(L^2R^{d-1})))
\]
for each \(v\), tending to zero faster than any inverse power of \(n\). A union bound shows there exists a simultaneous orientation with the first inequality in (6), even when the weights are arbitrary reals. Furthermore every transversal edge contributes its weight to exactly one tail vertex, regardless of the choice, hence the second inequality holds for **every** integral assignment. We can choose a deterministic orientation among the finitely many assignments satisfying the first bound, depending only on the weights. When the weights themselves are random but measurable in the latent variables, choose the lexicographically first satisfying orientation (using the explicit positive tolerance \(n^{d-1}/L\) for all sufficiently large \(n\)); this makes the orientation measurable without using any actual sampled edge. No oracle-complexity or exact polynomial runtime for solving an arbitrary real-weight flow is claimed.

## 4. Continuity and finite-step approximation of the entropy functional

For \(K,K'\) with values in \([0,1]\) and \(\xi=\|K-K'\|_1\), clearly
\[
        |{\cal T}(K)-{\cal T}(K')|\le \xi/d!.
\]
For any \(A\) of measure \(a>0\), the absolute difference of the two local ratios is bounded by
\[
             \frac{\min(a^d,\xi)}{d! a}
                        \le \frac{\xi^{(d-1)/d}}{d!};
\]
if \(\xi=0\) the assertion is immediate. Taking suprema gives
\[
         |{\cal D}(K)-{\cal D}(K')|
                    \le \xi^{(d-1)/d}/d!.                        \tag{8}
\]
Also \(\|h\circ W-h\circ W'\|_1\to0\) whenever \(\|W-W'\|_1\to0\), by uniform continuity and boundedness of \(h\) on \([0,1]\) (split the integral into small and large differences, using Markov on the latter). Every symmetric measurable \(W\) has symmetric finite step approximations \(W^0\) in \(L^1\), for example conditional expectations onto common dyadic product partitions of all coordinates, which converge in \(L^1\) because simple rectangular functions are dense. Thus cumulative errors in both variational functionals tend to zero. If \(W\) has only values zero and one and binary step approximations are needed, threshold these conditional expectations at \(1/2\); the resulting binary step function differs in \(L^1\) by at most twice the preceding approximation error.

We need also the exact finite-sample statement for fixed step kernels. Suppose \(K^0\) takes values \(k_{\mathbf m}\in[0,1]\) on its tuple types and the proportions of the \(t\) types in \([n]\) tend to \(\alpha_i\). Whether these proportions are deterministic, or sampled iid and converging almost surely, the following two quantities converge:
\[
  \begin{split}
  n^{-d}\sum_{|e|=d} K^0(U_e)&\longrightarrow {\cal T}(K^0),\\
  n^{1-d}\max_{\varnothing\ne S\subseteq[n]}
      \frac{\sum_{e\subseteq S,\ |e|=d}K^0(U_e)}{|S|}
                         &\longrightarrow {\cal D}(K^0).
  \end{split}                                                       \tag{9}
\]
Indeed an induced set \(S\) with \(s_i\) vertices of type \(i\) has total weight exactly
\(\sum_{\mathbf m}k_{\mathbf m}\prod_i\binom{s_i}{m_i}\).
Replacing each product by \(\prod_i s_i^{m_i}/m_i!\) incurs an error
\(O_{d,t}(|S|^{d-1})\): the difference between the falling-factorial product and its leading degree-\(d\) monomial is a polynomial of degree at most \(d-1\) with bounded fixed coefficients. This is valid even when some \(s_i<m_i\). After division by \(|S|\) and normalization by \(n^{d-1}\), the error is \(O_{d,t}(1/n)\), uniformly in nonempty \(S\). The corresponding continuous objective in \(x_i=s_i/n\) is the expression (3) with \(k\) in place of \(h(p)\). It extends continuously to zero because its numerator is homogeneous of degree \(d\ge2\). The grid \(0\le s_i\le |{\rm type}\ i|\), scaled by \(1/n\), approaches the compact box \(0\le x_i\le\alpha_i\); uniform continuity implies convergence of the maxima. Every such \(x\) is realized by a measurable set of portions \(x_i\) in the original types, since Lebesgue measure is nonatomic. Consequently the maximum is exactly \({\cal D}(K^0)\), giving the second equation of (9); its first follows by taking the full set before dividing by \(|S|\).

The elementary estimates with almost sure limits used below can all be obtained from bounded differences. For a fixed bounded measurable function \(J\) of \(d\) variables, the average of \(J(U_e)\) over unordered distinct-index \(d\)-sets has expectation \(\int J\), provided \(J\) is symmetric (as all our functions are). Changing one latent variable affects at most \(\binom{n-1}{d-1}\) terms, so for the normalized average the change is \(O_d(1/n)\). McDiarmid's bounded-differences inequality gives, for every fixed positive tolerance, an exponential error \(\exp(-\Omega_d(n))\). Borel–Cantelli yields almost sure convergence. This standard argument avoids any exchange of infinite approximations and finite sampling.

### 4.1. Attainment of the induced entropy density and a finite subset formula

In fact the supremum in (1) is attained for every nonnegative measurable kernel \(K\). Moreover, for a step kernel (3) its maximum is attained at a box corner \(x_i\in\{0,\alpha_i\}\), so it suffices to maximize over **unions of whole types**.

We first prove the general assertion. Consider fractional measurable selections \(f:[0,1]\to[0,1]\), modulo null sets, and the functional
\[
       J_K(f)=
         \frac{\int_{[0,1]^d} K(u_1,\ldots,u_d)
                           \prod_{j=1}^d f(u_j)\,du_1\cdots du_d}
                   {d!\int f}
\]
when \(\int f>0\), with value zero at zero mass. The selection set \(0\le f\le1\) is weak-* compact in \(L^\infty=(L^1)^*\): it is a weak-* closed subset of the unit ball, since the order constraints can be tested against all nonnegative \(L^1\) functions. By separability of \(L^1([0,1])\), that compact ball is metrizable and sequentially compact in the weak-* topology. The numerator is weak-* continuous on this set. Indeed approximate \(K\) in \(L^1([0,1]^d)\) by finite linear combinations of rectangles, on which the numerator is a finite linear combination of products of the weak-* continuous scalar quantities \(\int_{A} f\). The \(L^1\) approximation error bounds the error of the numerator uniformly over \(0\le f\le1\), so continuity follows. The mass \(\int f\) is weak-* continuous, and at zero mass the ratio is continuous as well because
\(0\le J_K(f)\le(\int f)^{d-1}/d!\). Consequently \(J_K\) attains a maximum on the fractional selection set.

Among its maximizers choose one with largest mass, which exists by compactness and continuity of mass. If the maximum is zero, the full interval is a maximal-mass maximizer because its nonnegative objective is also zero, and is an indicator. Otherwise the selected maximizer \(f\) has positive mass. Suppose \(f\) is not an indicator modulo null sets. Then some \(\epsilon>0\) and measurable \(E\) of positive measure satisfy \(\epsilon\le f\le1-\epsilon\) on \(E\). After decreasing \(\epsilon\) if necessary, every \(f+t1_E\) for \(|t|\le\epsilon\) has positive mass and remains a valid selection. Let \(M=J_K(f)\), and consider
\[
       G(t)=\int K\prod_{j=1}^d(f(u_j)+t1_E(u_j))
                       -d!M\int(f+t1_E).
\]
By maximality, \(G(t)\le0\) on this interval and \(G(0)=0\). But \(G\) is convex there: the second derivative of the numerator is a sum of integrals of \(K\) times two indicators and \(d-2\) factors \(f+t1_E\); all are nonnegative throughout the interval. The mass term is affine. A convex function on a closed interval with an interior global maximum is constant on the interval, here zero. For completeness, any point on either side of zero and the opposite endpoint give a strict convex combination equal to zero; if either value were strictly negative while both are nonpositive, this would contradict \(G(0)=0\). Thus \(G(\epsilon)=0\), and the selection \(f+\epsilon1_E\) is another maximizer with strictly larger mass. This contradiction proves \(f=1_A\) a.e. for a measurable \(A\) of positive measure. It also shows that permitting fractional selections does not enlarge \({\cal D}(K)\), and that the induced-set supremum (1) really is a maximum.

For a finite step kernel the analogous argument is entirely finite-dimensional: among maximizers of the ratio in (3), including zero with the continuous extension, choose one of largest \(\sum x_i\). If an \(x_i\) is strictly between zero and \(\alpha_i\), vary it a small amount in both directions. The numerator, as a polynomial in that coordinate with the other nonnegative coordinates fixed, has nonnegative second derivative; subtracting the optimal ratio times the linear denominator gives a convex function with interior maximum zero as above. Increasing that coordinate preserves the maximum, contradicting maximal mass. If the optimum is zero then the full box corner is already a maximizer. Hence a maximizing corner always exists. For fixed finite type count the variational constant is therefore an explicit finite subset maximum, not a nonconvex continuous optimization problem. In particular when the kernel is itself supported on a positive subset of types, the maximizing union of types can be a proper subset; no claim of universal optimality of the full set is made.

## 5. Upper bounds for the arbitrary measurable kernel

Fix a small positive tolerance \(\delta<1/16\), and choose a symmetric step kernel \(W^0\) with \(\|W-W^0\|_1\le\delta\). Its type partition and step values are fixed as \(n\) grows. Conditional on the latent sample, put
\[
       J(e)=|W(U_e)-W^0(U_e)|,\qquad
       b(v)=\sum_{e\ni v,\ |e|=d} J(e).
\]
By the preceding bounded-differences law, almost surely for sufficiently large \(n\),
\(\sum_{|e|=d}J(e)\le 2\delta n^d\) (a loose upper bound suffices). Declare a vertex exceptional if \(b(v)>\sqrt{\delta}\,n^{d-1}\), and write \(E_n\) for their set. Since \(\sum_v b(v)=d\sum_e J(e)\), the exceptional count satisfies
\[
                       |E_n|\le2d\sqrt{\delta}\, n                \tag{10}
\]
almost surely eventually. The exceptional set is determined from latent variables and the fixed kernels, not from the actual edge sample. If the kernels already agree a.e. this bound is still valid with any prescribed positive tolerance.

Split each type further according to exceptional or nonexceptional status, then partition each resulting class into blocks of size at most \(R\) (at most one incomplete block per class). There are \(q\le n/R+2t=O(n/R)\) blocks. Apply the weighted tail assignment of §3 to the following weights on every potential edge:
\[
 c(e)=
   \begin{cases}
      1,&e\cap E_n\ne\varnothing,\\
      h(W^0(U_e)),&e\cap E_n=\varnothing .
   \end{cases}                                                     \tag{11}
\]
Since every macroblock is homogeneous both in step type and exceptional status, \(c(e)\) is indeed constant for all transversal potential edges of a fixed macroblock tuple. Choose the orientation satisfying (6), measurable in the latent variables, before inspecting any present edges.

Let \(K^0=h\circ W^0\). The difference between \(c(e)\) and \(K^0(U_e)\) is nonnegative and at most \(1_{\{e\cap E_n\ne\varnothing\}}\). For every nonempty vertex subset \(S\) of size \(s\),
\[
 \frac{\#\{e\subseteq S:|e|=d,\ e\cap E_n\ne\varnothing\}}{|S|}
       \le \frac{|S\cap E_n|\binom{s-1}{d-1}}{s}
       \le |E_n| n^{d-2}.
\]
This uses \(d\ge2\); if \(s<d\) the count is zero. Likewise the total extra weight is at most \(|E_n|\binom{n-1}{d-1}\le |E_n|n^{d-1}\). Combining (9), (10), and (5)–(6), almost surely eventually the weighted tail counts satisfy
\[
 \begin{split}
     A_v&\le n^{d-1}\big({\cal D}(K^0)+O_d(\sqrt\delta)+o(1)\big)
                      \qquad\text{for every }v,\\
     \sum_v A_v&\le n^d
                \big({\cal T}(K^0)+O_d(\sqrt\delta)+o(1)\big).
 \end{split}                                                       \tag{12}
\]
These limits for fixed \(\delta,W^0\) use only latent variables. We next analyze the actual receiver entropies in the partition, conditional on the choices just made.

### 5.1. The tail entropy for every receiver

Each grouped link row in §2 fixes the receiver vertex \(v\), a homogeneous head block, and its singleton anchors. Thus either all potential positions in that row touch \(E_n\), or none do. Classify every row of the first kind into a special group \(*\). In every other row the probability \(p=W^0(U_e)\) is a fixed step value, the same for every position of that row. Group these ordinary rows of a receiver by this value \(p\). This is a finite grouping, with at most \(t^d+1\) groups per vertex. Let \(P_{v,*}\) and \(P_{v,p}\) denote their potential row positions, and \(E_{v,*},E_{v,p}\) their actual present edges. These groups partition that vertex's tail positions. In particular
\[
                  A_v=P_{v,*}+\sum_p h(p)P_{v,p}.
                                                                    \tag{13}
\]
Every potential position counted is a distinct edge, conditional on the latent variables and the role assignment.

Since the actual sampled edges are conditionally independent Bernoulli variables with probabilities \(W(U_e)\), let \(Q_{v,p}\) denote the conditional expectation of \(E_{v,p}\). For nonexceptional receivers, using disjointness of the groups and their fixed \(p\),
\[
            \sum_p|Q_{v,p}-pP_{v,p}|
             \le \sum_{e\ni v} |W(U_e)-W^0(U_e)|
             \le\sqrt\delta\,n^{d-1}.                             \tag{14}
\]
For an exceptional receiver there are no ordinary groups at all, so (14) holds trivially. No constancy of the actual probabilities within a row is needed; the probability values only have to average close to their step labels across the ordinary positions of the vertex.

Conditional Hoeffding concentration of \(E_{v,p}\) around \(Q_{v,p}\), with at most \(\binom{n-1}{d-1}\le n^{d-1}\) independent bounded summands and absolute tolerance \(n^{d-1}/L\), has failure probability at most \(2\exp(-\Omega_d(n^{d-1}/L^2))\) for each \(v,p\) (if no positions occur, the estimate is exact). This bound is uniform in the latent sample and the orientation chosen from it. Union over at most \(t^d n\) quantities, followed by Borel–Cantelli after removing the conditioning, shows that almost surely eventually
\[
            \Delta_v:=\sum_p|E_{v,p}-pP_{v,p}|
                   \le(\sqrt\delta+o(1))n^{d-1}
                       \qquad\text{for all }v.                    \tag{15}
\]
The \(o(1)\) here can depend on the fixed step approximation; that is allowed because \(n\to\infty\) before refining it.

The elementary binary entropy inequality
\[
                      |h(x)-h(y)|\le h(|x-y|)                     \tag{16}
\]
holds for \(x,y\in[0,1]\). One proof couples Bernoulli variables of parameters \(x,y\) so their mismatch probability is \(|x-y|\) (threshold the same uniform variable). Given either Bernoulli variable, the other is determined by its mismatch indicator. The ordinary conditional entropy chain rule and conditioning inequality give the absolute entropy difference at most the entropy of that indicator. The endpoint cases hold by continuity.

Let \(P_v=\sum_p P_{v,p}\). If \(P_v>0\), concavity of binary entropy, (16), and Jensen's inequality give
\[
 \sum_p P_{v,p}\big|h(E_{v,p}/P_{v,p})-h(p)\big|
       \le P_v h(\Delta_v/P_v)
       \le n^{d-1}h(\Delta_v/n^{d-1}),                             \tag{17}
\]
where zero-sized groups are omitted. The second inequality uses \(P_v\le n^{d-1}\) and the fact that \(s h(a/s)\) is nondecreasing in real \(s\ge a\) for fixed \(a\ge0\) (differentiate on the interior to obtain the nonnegative derivative \(-\log(1-a/s)\), then use continuity at the endpoints). If \(P_v=0\), the left side is zero. Because \(\delta\) was chosen small, (15) and continuity imply a uniform upper bound
\[
        n^{d-1}\big(h(\sqrt\delta)+o(1)\big)
\]
for (17). This modulus is independent of the number of step types: only the aggregate error \(\Delta_v\) appears. The special group \(*\) contributes at most \(P_{v,*}\) to the row entropy since \(h\le1\). We have therefore proved
\[
  P_{v,*}h(E_{v,*}/P_{v,*})+
             \sum_p P_{v,p}h(E_{v,p}/P_{v,p})
       \le A_v+n^{d-1}\big(h(\sqrt\delta)+o(1)\big)                \tag{18}
\]
for all \(v\), including exceptional ones.

### 5.2. A single partition bounds both loads

Apply (4) of the exact partition construction with the stated row grouping, (18), and (12). For this one partition \(\mathcal C\), almost surely eventually
\[
 \begin{split}
   \frac{L}{n^{d-1}}\max_v\ell_{\mathcal C}(v)
        &\le {\cal D}(h\circ W^0)
                    +O_d(\sqrt\delta)+h(\sqrt\delta)+o(1),\\
   \frac{L}{n^d} W(\mathcal C)
        &\le {\cal T}(h\circ W^0)
                    +O_d(\sqrt\delta)+h(\sqrt\delta)+o(1).
 \end{split}                                                       \tag{19}
\]
For the total bound we used the second estimate of (12), not \(n\) times its first one. We may choose a countable sequence \(\delta\downarrow0\) and step approximants. All preceding almost-sure events hold simultaneously for these countably many choices. Pass to the limsup for each fixed approximation, then let \(\delta\downarrow0\). Equation (8) and \(L^1\) continuity of binary entropy identify the limiting right sides as precisely those of (2). This also shows there is a single partition sequence attaining both limiting bounds: for each \(n\) choose any partition minimizing the larger of the two excesses over the limiting coefficients (both minima are finite, and with (19) the minimum greater excess tends to zero). The partitions themselves do not require a limiting coupling, only the hypergraph sample does. Since covers may also use a partition, these are valid upper bounds for both types of parameters.

## 6. Sharp lower bounds, conditional self-information and induced measurable subsets

The elementary integral encoding in [D, §6] will be used, not any conjectural graphon representation lower bound. An irredundant complete-partite edge cover of a graph on \(s\) vertices has at most \(\binom sd\) guests, since each guest has a private edge (delete redundant guests repeatedly). Label them in a universe of that size, and arbitrarily label their \(d\) sides. The graph is determined uniquely by its subset of vertex/guest/side incidence triples. If the total weight is at most \(w\), the number of such graphs is therefore at most
\[
            \sum_{j\le w}\binom{d\,s\binom sd}{j}.                 \tag{20}
\]
This overcounts invalid codes and duplicate encodings but is an upper bound; it applies to covers, not just partitions. For \(s\) of positive order \(n\) and \(w\) of positive order \(n^d/L\), the logarithm of (20) is at most
\[
                         (1+o(1))\,w L ,                         \tag{21}
\]
uniformly when the two order constants range over fixed positive compact intervals. This follows from
\(\binom mj\le (em/j)^j\) and \(\log(d\,s\binom sd/w)=L+O(\log L)\). A bound on maximum vertex load \(k\) implies the total-weight cap \(sk\), so the same encoding lower bound will yield local information.

Fix any measurable \(A\subseteq[0,1]\) with \(a=\mu(A)>0\). Given the latent variables, consider the induced set \(S_n=\{i\le n:U_i\in A\}\). By the iid law it has size \(s_n=(a+o(1))n\) almost surely. The conditional entropy of its random induced \(d\)-graph is
\[
  H_n^A=\sum_{e\subseteq S_n,\ |e|=d}h(W(U_e)).
\]
Use the bounded-differences law in §4 for the bounded symmetric integrand
\(\prod_{j=1}^d1_A(u_j)h(W(u_1,\ldots,u_d))\). It gives
\[
          H_n^A/n^d\ \longrightarrow\
            b_A:=\frac1{d!}\int_{A^d}h(W) \quad\text{almost surely}. \tag{22}
\]

The actual conditional self-information of a sampled induced realization is the random sum
\[
    I_n^A= \sum_{e\subseteq S_n,\ |e|=d}
               \big(-\log\Pr(H_e\mid U_1,\ldots,U_n)\big),
                                                                    \tag{23}
\]
where \(H_e\) is the realized zero or one. For a deterministic edge of probability zero or one the realized outcome has conditional probability one and contributes zero. Impossible outcomes have probability zero and may be omitted. Given all latent variables the terms are independent, their expectations sum to \(H_n^A\), and each has second moment uniformly bounded: the function
\(p(\log p)^2+(1-p)(\log(1-p))^2\) is bounded on \((0,1)\) and tends to zero at either endpoint. Therefore the conditional variance of (23) is \(O_d(n^d)\), uniformly in the latent variables. Chebyshev's inequality with tolerance \(n^{d-1/4}=o(n^d)\) gives
\[
     \Pr\big(|I_n^A-H_n^A|>n^{d-1/4}\mid U_1,\dots,U_n\big)
                        =O_d(n^{-d+1/2}),                         \tag{24}
\]
which is summable in \(n\) for every fixed \(d\ge2\). Dependence between successive nested samples is irrelevant to Borel–Cantelli. In particular, conditional on the latent variables, the probability of any particular induced realization satisfying
\(I_n^A\ge H_n^A-n^{d-1/4}\) is at most
\(2^{-H_n^A+n^{d-1/4}}\).

Suppose \(b_A>0\). Fix \(0<\varepsilon<b_A/a\), and consider the maximum local-load cap \(k=(b_A/a-\varepsilon)n^{d-1}/L\) on the induced graph. Such a cover would have total weight at most \(s_n k\). By (20)–(21), when \(s_n=(a+o(1))n\) the number of its possible induced labeled realizations is at most
\[
            2^{(b_A-a\varepsilon+o(1))n^d}.
\]
On the latent event in (22), multiplying this by the conditional probability upper bound above and excluding the unlikely downward deviation (24), the probability of such a low-load graph is summable in \(n\). To state this without conditioning on an eventual event, one can restrict at each \(n\) to the latent-good set on which (22) and the size estimate hold to sufficiently small fixed tolerances, e.g. chosen to preserve a gap \(a\varepsilon/2\). Its complement has summable probabilities by the bounded-differences estimate for (22) and ordinary Hoeffding for \(s_n\). On that latent-good set the exponent gap is at least a fixed positive constant times \(n^d\), and the remaining conditional error (24) is summable. Thus almost surely, eventually the induced graph requires local cover load strictly larger than \(k\).

Restricting a complete-partite guest cover to an induced vertex set preserves the guest type whenever all restricted sides are nonempty: if any side is empty the guest contains no induced hyperedge and can be discarded. Every induced edge remains covered and no local load increases. Therefore the full sampled hypergraph satisfies
\[
       \liminf_{n\to\infty}\frac{L}{n^{d-1}} L_c(H_n(W))
                        \ge b_A/a\quad\text{almost surely}.        \tag{25}
\]
The case \(b_A=0\) is trivial. The assertion for an arbitrary fixed \(A\) is made almost sure separately. To take the supremum in (1), select a countable deterministic sequence of measurable sets whose ratios tend to that supremum (if it is zero no lower work is needed), and combine only their countably many almost-sure events. There is no uncountable probability-one intersection. Equation (25) then proves the first needed lower bound \({\cal D}(h\circ W)\) for local cover, hence also for local partition.

For the total weight take \(A=[0,1]\), so \(s_n=n\) and \(b_A={\cal T}(h\circ W)\). Apply directly the code count (20) with \(w=(b_A-\varepsilon)n^d/L\) (rather than bounding it by a local cap) and repeat the same conditional self-information argument. It yields almost surely
\(\liminf (L/n^d)W_c(H_n(W))\ge b_A\), with the case \(b_A=0\) trivial. This proves the total lower bound. The upper bounds of §5 and monotonicity of cover relative to partition establish every limit in (2).

## 7. Worst-case subgraphs of sampled measurable support hosts

Let \(F\) be binary-valued as in Theorem 2. To give the simultaneous upper bound for **all** subgraphs of the same host realization, choose a binary step kernel \(F^0\) with \(L^1\) error at most \(\delta\), possible as shown in §4. Define
\[
   J(e)=|F(U_e)-F^0(U_e)|,\qquad
   E_n=\{v:\sum_{e\ni v}J(e)>\sqrt\delta\,n^{d-1}\}.
\]
The same bounded-differences argument gives (10) almost surely eventually. This exceptional set and the host are fixed independently of the choice of subgraph. Split types into homogeneous blocks as before. In (11) use the weights
\[
            c(e)=1\quad(e\cap E_n\ne\varnothing),\qquad
            c(e)=F^0(U_e)\quad(e\cap E_n=\varnothing).
\]
The tail-flow argument then gives (12) with \(K^0=F^0\). Fix that orientation once for these weights. For an arbitrary subgraph of the realized host, use the exact link partition of §2. Classify its rows as touching exceptional vertices, ordinary allowed (\(F^0=1\)) or ordinary forbidden (\(F^0=0\)); every row has one definite classification as in §5.1.

For the exceptional and allowed groups, total row entropy is at most their number of positions, exactly the contribution of those groups to \(A_v\). In ordinary forbidden rows, any present edge of the subgraph must nonetheless be a present host edge, hence be a position where \(F(U_e)=1\ne F^0(U_e)\). If such rows occur at receiver \(v\), it is nonexceptional by definition. Thus the total number of actual ones in its ordinary forbidden group is at most \(\sqrt\delta\,n^{d-1}\), independently of which subgraph was chosen. Applying the entropy bound to that entire group and using the monotonicity of \(s h(a/s)\) from (17), its row entropy is at most
\(n^{d-1} h(\sqrt\delta)\)
for fixed \(\delta<1/16\). All loads therefore obey (18) and (19), with \(F^0\) in place of \(h\circ W^0\). This proof is deterministic for the given latent sample and host, **uniform over the exponentially many subgraphs**: it does not take a union bound over subgraphs. The binary step approximation (8) and countable limiting sequence give almost sure upper bounds \({\cal T}(F)\) and \({\cal D}(F)\) for the extreme parameter values.

For the matching lower bound, on the given support sample retain each host hyperedge independently with probability \(1/2\). The resulting random subgraph has precisely the vertex-kernel law \(H_n(F/2)\): probabilities are \(1/2\) on allowed tuples and zero on the others. Its entropy kernel is exactly \(h(F/2)=F\). By Theorem 1, almost surely on the joint latent and independent retention space, it realizes both asymptotic lower bounds. Fubini's theorem (or projection of this probability-one statement to the latent coordinates) implies that for almost every latent sequence there exists such a subgraph sequence achieving the limiting rates. Thus the maximum over all subgraphs for each \(n\) is at least those rates in the liminf. This proves the first assertion in Theorem 2.

For a finite step support host with deterministic type sizes converging to \(\alpha\), the proof is shorter: the weights are already constant by type, there are no exceptions, and (9) holds deterministically. For every subgraph the allowed-group entropy is at most its number of potential positions and all forbidden rows have zero ones. This proves the deterministic upper bound. For the lower bound sample each allowed edge fairly and independently; the same code-count information proof gives exact lower constants since there are deterministically the appropriate numbers of allowed edge positions in every selected type-subset. In particular one can choose a sequence of type subsets whose proportions approximate a maximizer in (3), giving the local lower bound, and use the whole vertex set for the total lower bound. The same reasoning applies to independent Bernoulli step edge probabilities with deterministic type sizes; in that case §5 ordinary grouping has no exceptions and concentration follows identically, while lower self-information is the independent fixed-type version of §6. These statements give the deterministic type-size versions of the examples in §1.

## 8. Attribution, novelty boundary, and proof ingredients

[K] A. Krapivin, B. Przybocki, N. Sanhueza-Matamala and B. Subercaseaux, *Optimal and Efficient Partite Decompositions of Hypergraphs*, arXiv:2511.11855v1 (14 November 2025), actual https://arxiv.org/html/2511.11855v1 . Its Theorems 13 and 15 already establish the sharp unrestricted integral leading constants for all fixed \(d\); Theorem 6 establishes the density-aware total graph weight, §4.1 Theorem 23 the local graph refinement, and §4 gives the adaptive row slicing mechanism. We explicitly import these antecedents, not claim either unrestricted result or graph constant-density case as new. Their §10 first bullet asks the density-aware hypergraph analogue, addressed in our separate parent [D].

[D] Blake Stone, *Density-aware complete-partite decompositions of uniform hypergraphs: sharp entropy and pointwise local load*, January 2, 2027, companion, immutable main commit `748cdeae5082d10ded26aba19b5029b1b70f37b1`, https://github.com/blakestone-x/math/blob/748cdeae5082d10ded26aba19b5029b1b70f37b1/Combinatorics/KrapivinPrzybockiSanhuezaSubercaseaux-ErdosPyber-HypergraphDensityEntropy-ExactTotalAndPointwiseLocal-20270102/proof.md. Its §§2–4 give the exact aggregated head-block/anchor link construction and the adaptive row entropy inequalities; §5 gives sharp homogeneous deterministic density bounds and exact fourth-moment deterministic tail balancing; §6 gives the irredundant-cover entropy coding bound. The present paper explicitly uses those finite constructions and extends them by a weighted tail-allocation flow, exceptional-vertex and kernel approximation argument, and induced measurable-entropy lower bound.

Classical finite capacitated max-flow/min-cut, elementary binary entropy, Hoeffding and McDiarmid inequalities, Chebyshev, Borel–Cantelli, and approximation by rectangular conditional expectations are used in their ordinary forms, with the precise estimates given above. We do not assert novelty for these ingredients, the standard graphon entropy integral, or the elementary representation count in isolation. The precise new conclusion is the variational **local** integral complete-partite entropy law (2) for arbitrary symmetric measurable vertex kernels, coupled with the exact host-subgraph extremal law of Theorem 2 and the total-weight analogue.

No additional hidden latent variables are introduced beyond the independently sampled vertex coordinates and the conditionally independent Bernoulli hyperedges. In particular our statement does not cover the general higher-order exchangeable hypergraphon model with influences from pairs or higher-dimensional latent subsets. Nor do we assert a finite-size multiplicative error bound for sparse varying kernels, an optimal rate of convergence for arbitrary measurable kernels, or a fractional-cover lower bound. Fresh scoped prior screening (January 2, 2027, 07:20 UTC) checked WRS 14,045 and AIRR 5,360 complete records for graphon/partite/biclique local entropy, kernel and induced-subset aliases: zero exact matching records. Targeted current searches found generic graphon entropy and [K], not this local variational theorem. This is a scoped search, not a universal priority assertion.

Independent cold review of the 44,990-byte mathematical manuscript: prior HARD, discovery HARD, Director HARD. Each reconstructed the weighted Hall allocation, ordinary and exceptional row accounting, weak-* indicator attainment, conditional entropy coding and uniform host-subgraph extremal transfer. Standalone diagnostic `GraphonLocalEntropy-ExactWeightedHallFlowAndTypeCornerRegression-20270102.js` (2,771 bytes) passed 300 weighted Hall cases (3,640 demands / 14,500 subset cuts), 270 corner cases and 15,568 exact grid comparisons. Diagnostics supplement rather than replace the proof. Frozen after these reviews and the immutable parent citation.
