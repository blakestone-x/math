# Sharp universal comparison-only reachability labels: a dual-channel encoding using prefix-XOR shattering

2 January 2027. Candidate for independent reconstruction, distinct companion to the graph-specific-label theorem.

## Abstract

For an \(n\)-vertex DAG, assign a tuple of \(d\) integers to each vertex and allow a reachability decoder to inspect only the \(d^2\) strict comparisons between the coordinates of two tuples. Require one decoder, independent of the input DAG, for all DAGs of size \(n\). We prove that the optimal tuple length is
\[
                          (1/8+o(1))\,\frac{n}{\log_2 n}.
\]
The same result holds for all digraphs, not necessarily acyclic. This gives the exact leading coefficient in the universal comparison-only labeling model described by Amarilli in his live reachability-label problem, and closes the factor-two gap in our separate theorem on graph-specific and universal decoders. The construction exploits the two distinct information channels in the comparison matrix. Internal coordinate permutations encode nearly \(d\log_2d\) arbitrary bits per vertex, recoverably even when the within-level order varies across vertices. Simultaneously the equal-level comparisons encode \(d\) arbitrary global vertex permutations. A sharp prefix-XOR shattering lemma lets each collection of about \(k/\log_2 k\) permutations encode all binary vectors on \(k\) queried vertices. We route these collections across regularity blocks by oriented star schedules. Transitivity makes the remaining mixed block graph triangle-free, so both channels can be loaded to \(n/8+o(n)\) bits-equivalent per vertex. The matching lower coefficient is the elementary counting capacity of all scalar-order permutations. Ordinary bit-label schemes are prior and are not the asserted novelty.

## 1. Exact model and antecedents

A presentation of a finite strict poset \(P=(V,<)\), \(|V|=n\), with length \(d\) consists of integer labels \(\lambda(v)\in\mathbb N^d\) and a Boolean decoder \(f_n:\{0,1\}^{d\times d}\to\{0,1\}\), such that for all distinct \(u,v\),
\[
              f_n(M(u,v))=\mathbf 1_{\{u<v\}},
              \qquad M(u,v)_{ij}=\mathbf 1_{\{\lambda_i(u)<\lambda_j(v)\}} .
\tag{1}
\]
No coordinate value may be shared by distinct vertices. We will in fact use \(nd\) distinct values. The decoder may depend on \(n\) but is fixed for every \(n\)-element poset and receives no other information about the input. The strict transitive closure of a DAG is a poset; conversely every finite poset is a DAG reachability relation between distinct vertices. Thus the two questions are equivalent. Denote the least possible universal length by \(U(n)\). For general digraphs, denote the analogous length for all reachability relations between distinct vertices by \(U_{\rm dig}(n)\), allowing both directions of reachability.

The model (1) is exactly the strict cross-comparison version described in Antoine Amarilli, *List of open questions*, section "Graph reachability labellings with total orders", actual live author source https://a3nm.net/work/research/questions/#graph-reachability-labellings-with-total-orders , lines 227–242 of the January 2, 2027 checked version. He requires a graph-independent decoder and asks whether a finite \(d\) can handle every DAG. He cites the historical local-presentation model of Gambosi, Nešetřil and Talamo (Theoret. Comput. Sci. 70 (1990), 251–260), noting that it allows equality tests and repeated labels. We do not claim our coefficient for that different convention. We also distinguish ordinary Boolean dimension, in which only corresponding-coordinate comparisons are available.

The ordinary-bit reachability theorem of Bonamy, Esperet, Groenland and Scott [BEGS], actual arXiv:2012.01764v4 Corollary 1.6, gives \(n/4+o(n)\)-bit labels and is fully prior. Our companion [C] proves that graph-specific cross-comparison dimension has maximum sharply \((\log n)/(\log\log n-\log\log\log n-1-\log\log2+o(1))\), and converts the [BEGS] bit labels into the universal upper bound \((1/4+o(1))n/\log_2 n\), with the counting lower coefficient \(1/8\). We explicitly credit all those results when proving the new sharper universal matching bound below. Our construction is not a new claim about the ordinary-bit theorem.

**Theorem 1.** For the cross-comparison model (1),
\[
             \boxed{\quad
               U(n)=(1/8+o(1))\frac{n}{\log_2 n},
                  \qquad U_{\rm dig}(n)=(1/8+o(1))\frac{n}{\log_2 n}.
                  \quad}
\tag{2}
\]
In particular no dimension fixed independently of \(n\) suffices in the author's problem, even if one permits a separate decoder for each input size at that dimension. The statement is a worst-case existence bound; no polynomial-time algorithm to compute the codes or schedules, and no small Boolean formula or constant query time, is asserted.

We also isolate two general combinatorial coding results used in the proof: a pair-recoverable dual-channel code on symbols of cardinality \(\ge d!/2^d\), preserving all \(d\) independent global permutations, and the following sharp prefix-XOR statement. For \(k\) labeled items, let a prefix chain of a permutation consist of its \(k+1\) prefixes as subsets of the item set, including the empty and full sets. Let \(r(k)\) be the least number of prefix chains whose sums under symmetric difference cover the entire \(2^k\)-element Boolean group. Then
\[
                     r(k)=(1+o(1))\,k/\log_2 k.
\tag{3}
\]
Both lemmas are proved below independently of posets. All logarithms explicitly written \(\log_2\) are binary; \(\ln\) denotes natural logarithm.

## 2. Dual-channel coding without spending extra coordinate positions

**Lemma 2.** For every integer \(d\ge1\) there is a set \({\cal P}_d\) of permutations \(c:[d]\to[d]\) with
\[
                         |{\cal P}_d|\ge d!/2^d
\tag{4}
\]
having the following property. On \(n\) vertices assign any symbols \(c_u\in{\cal P}_d\), with repetitions allowed, and assign any arbitrary \(d\) permutations \(\pi_1,\ldots,\pi_d\) of the vertices (viewed as rank functions \([n]\to[n]\)). There are integer labels satisfying the global distinctness requirement such that for any two distinct vertices \(u,v\), their comparison matrix recovers both symbols \(c_u,c_v\) and all \(d\) bits
\[
                             \mathbf 1_{\{\pi_r(u)<\pi_r(v)\}},
                                \qquad r\in[d].
\tag{5}
\]
The recovery rule depends only on \(d\) and the chosen symbolic code \({\cal P}_d\), not on the input symbols, permutations, relation or numerical values.

*Proof.* Think of a symbol \(c:[d]\to[d]\) as a permutation ranking the \(d\) coordinate positions into \(d\) distinct levels. Construct a finite undirected conflict graph on all symbols, joining two different permutations whenever one can be obtained from the other by swapping some disjoint pairs of consecutive levels. That is, acting on the assigned levels, exchange \(r,r+1\) in any set of disjoint adjacent pairs, leaving the others fixed. The graph is symmetric because such a product of disjoint swaps is an involution. Its degree is at most \(2^{d-1}-1\), since every product is specified by a subset of \(d-1\) candidate adjacent pairs (not every subset is disjoint). A greedy independent set gives a code of size at least \(d!/2^{d-1}\), which implies (4). For each \(d\), fix one such independent set, for instance obtained by the lexicographic greedy rule. Fix also an enumeration of its symbols, independent of the input graph.

Now put
\[
                    \lambda_i(u)=(n+1)c_u(i)+\pi_{c_u(i)}(u),
                          \qquad i\in[d].
\tag{6}
\]
All coordinate values are distinct: different levels are separated by their first term, and at a level \(r\) each vertex has precisely one coordinate there, with distinct rank \(\pi_r(u)\); the same vertex has different levels in different coordinates. Thus cross comparisons between unequal levels are completely determined by their level order, and for equal level \(r\) the comparison gives exactly bit (5). Unlike the earlier ordered-surjection code, the within-level comparison may vary arbitrarily with \(r,u,v\). This variation is the second information channel.

For fixed distinct \(u,v\), the row sum in \(M(u,v)\) of the coordinate at level \(r=c_u(i)\) equals
\[
                             d-r+\epsilon_r,\qquad
                      \epsilon_r=\mathbf 1_{\{\pi_r(u)<\pi_r(v)\}}.
\tag{7}
\]
Here all \(d-r\) strictly higher levels of \(v\) contribute ones, and only the equal level can contribute one extra. These sums are nonincreasing with \(r\); if two levels differ by at least two, their sums are strictly ordered since for \(r'<r\) with \(r-r'\ge2\), \(d-r'+0>d-r+1\). Thus equal row-sum groups contain at most two coordinates and, if two, their underlying levels are consecutive. Sorting rows by decreasing sum determines their level order except for possible swaps within tied pairs. The pairs are disjoint, determined by the comparison matrix. Consequently the set of candidate permutations compatible with the row sums lies in one collection obtained from the true \(c_u\) by disjoint swaps of consecutive levels. Two different candidate members of \({\cal P}_d\) would conflict by its defining property: each ties only within the same disjoint two-position groups, so their difference is a product of a subset of these disjoint adjacent transpositions. Since the true symbol is in the code, it is the unique compatible codeword, and can be recovered by a finite search or fixed table. No actual \(\epsilon_r\) is assumed known for this step.

Column sums at level \(r=c_v(j)\) equal \(r-1+\epsilon_r\), since all lower levels of \(u\) contribute ones and equal level contributes the same bit. They are nondecreasing with \(r\), strictly separated for levels at distance at least two, and any tie group has exactly the same disjoint-adjacent property (not necessarily the same tie groups as the rows). Sorting and selecting the unique codeword recovers \(c_v\) exactly. Given the recovered two symbols, the entry \(M_{ij}\) for their unique positions \(c_u(i)=c_v(j)=r\) gives (5), for each \(r\). This completes the proof. \(\square\)

By Stirling's formula the first channel can store
\[
               \left\lfloor\log_2|{\cal P}_d|\right\rfloor
                        \ge d\log_2 d-O(d)
\tag{8}
\]
arbitrary bits per vertex using a fixed injection into the code. The second channel supplies \(d\) arbitrary global permutations of the vertices, including all pair comparisons in them, at no additional coordinate cost. The two channels can be independently assigned, so that bits in one need not have any statistical or structural relationship to permutations in the other. The decoder may inspect all \(d^2\) comparisons, as the problem permits.

## 3. Prefix-XOR shattering

Identify the family of subsets of \([k]\) with the additive group \(\mathbb F_2^k\); vector addition is symmetric difference. If \(C\) is a prefix chain, let \(\mu_C\) be the uniform probability on its \(k+1\) prefixes. A sum of independent choices from the chains has convolution law, whose support is exactly the set of attainable symmetric differences because every prefix choice has positive probability. For \(S\subseteq[k]\), write the real Fourier coefficient
\[
                         \widehat\mu_C(S)
                           =(k+1)^{-1}\sum_{A\in C}(-1)^{|A\cap S|}.
\tag{9}
\]

### 3.1 A uniform Fourier second-moment estimate

Choose the underlying permutation of the chain uniformly at random. Fix a nonempty \(S\) of cardinality \(s\). The \(s\) positions of its items in the permutation are a uniform \(s\)-subset \(1\le p_1<\cdots<p_s\le k\). Before the first of these positions, between successive positions, and after the last position, the sign \((-1)^{|A\cap S|}\) among the consecutively indexed prefixes is successively \(+1,-1,+1,\ldots,(-1)^s\). The corresponding counts of prefixes are
\[
            g_0=p_1,\quad g_i=p_{i+1}-p_i\ (1\le i<s),
                       \quad g_s=k-p_s+1 .
\]
These are positive integers summing to \(k+1\). The mapping between \(s\)-subsets of positions and positive compositions of \(k+1\) into \(h=s+1\) parts is bijective, so \((g_0,\ldots,g_s)\) is a uniform positive composition. Consequently \(z_i=g_i-1\) is a uniform weak composition of \(T=k-s\) into \(h\) nonnegative parts.

We record its precise needed moments. For \(i\ne j\), exchangeability and elementary generating functions give
\[
 \begin{split}
 E z_i &=T/h,\qquad
 E z_i(z_i-1)=2T(T-1)/(h(h+1)),\\
 E z_i z_j&=T(T-1)/(h(h+1)).
 \end{split}
\tag{10}
\]
For example, the sum of \(z_i\) over all compositions is the coefficient of \(x^T\) in \((x/(1-x)^2)(1-x)^{-(h-1)}\), and the second factorial moment sum is the coefficient of \((2x^2/(1-x)^3)(1-x)^{-(h-1)}\); two distinct first moments use \((x/(1-x)^2)^2(1-x)^{-(h-2)}\). Dividing each coefficient by \(\binom{T+h-1}{h-1}\) gives (10), including \(T=0,1\) by zero conventions. In particular
\[
              E g_i^2-E g_i g_j
                            =T(T+h)/(h(h+1)).
\tag{11}
\]
By (9) the squared Fourier coefficient is \((k+1)^{-2}(\sum_{i=0}^s(-1)^i g_i)^2\). Since all diagonal moments agree and all off-diagonal moments agree, its expectation equals
\[
    \frac{h(E g_0^2-E g_0g_1)+(\sum_{i=0}^s(-1)^i)^2 E g_0g_1}{(k+1)^2}.
\tag{12}
\]
The first term is at most \(1/(h+1)\) because \(T+h=k+1\) and \(T\le k+1\). When \(s\) is odd the sum of signs is zero, so this is the entire bound. When \(s\) is even and positive, \(h\ge3\); the square of the sign sum is one. Since \(g_i\ge0\) and \(\sum_i g_i=k+1\), exchangeability gives \(h(h-1)E g_0g_1\le(k+1)^2\). Thus the additional term is at most \(1/(h(h-1))\). In both cases, using \(h=s+1\), we obtain the uniform estimate
\[
                E_{\rm random\ C}|\widehat\mu_C(S)|^2
                            \le \min\left(\frac12,\frac2{s+1}\right),
                          \qquad S\ne\varnothing .
\tag{13}
\]
For \(s=1\) the odd-case bound is \(1/3\); for even \(s\ge2\) the sum of the displayed upper terms is at most \(1/4+1/6=5/12\). The second bound follows immediately from those terms for all \(h\ge2\). Thus the estimate is valid for all subset sizes, including \(s=k\), with no uncontrolled small-frequency contribution.

### 3.2 Cover all but a tiny fraction, then fill the missing set

Fix a constant \(\delta>0\). Choose \(r=\lceil(1+\delta)k/\log_2 k\rceil\) independent uniform permutations for sufficiently large \(k\), and let \(\nu\) be the convolution of their \(r\) uniform prefix laws. By independence, (13), and the convolution property, the expected squared Fourier mass off the zero character is bounded by
\[
       E\sum_{S\ne\varnothing}|\widehat\nu(S)|^2
           \le \sum_{s=1}^k \binom{k}{s}
                       \min(1/2,\,2/(s+1))^{r}.
\tag{14}
\]
We show that this is at most \(\exp(-c_\delta k/\ln k)\) for some \(c_\delta>0\). For \(1\le s\le K=\lfloor k/(\ln k)^2\rfloor\), the sum of binomial coefficients is at most \((K+1)(ek/K)^K\) for all large \(k\), using the standard bound \(\binom ks\le(ek/s)^s\) and monotonicity in this range. Its log is \(O(k\ln\ln k/(\ln k)^2)=o(k/\ln k)\). Multiplying by \(2^{-r}\) gives \(\exp(-\Omega(k/\ln k))\). For \(s>K\) use \(\sum_s\binom ks\le 2^k\) and \(2/(s+1)\le C(\ln k)^2/k\). The log of this portion is at most
\[
              k\ln2-r\ln k+O(r\ln\ln k)
                      =-\delta k\ln2+o(k),
\]
since \(r=(1+\delta)k\ln2/\ln k+O(1)\). These two estimates establish the claim with a reduced constant.

There is thus a deterministic choice of the \(r\) chains for which the nontrivial Fourier squared mass is at most this bound. Let \(B\) be the support of their convolution. Parseval's identity on \(\mathbb F_2^k\), with the unnormalized transform (9), gives
\[
         \sum_{S\ne\varnothing}|\widehat\nu(S)|^2
                      =2^k\sum_{x\in\mathbb F_2^k}
                                |\nu(x)-2^{-k}|^2.
\tag{15}
\]
Each uncovered \(x\notin B\) contributes \(2^{-2k}\) to the sum on the right before the factor \(2^k\). Hence the uncovered fraction \(\xi=1-|B|/2^k\) is at most the bound in (14), i.e. \(\xi\le\exp(-c_\delta k/\ln k)\).

If \(\xi=0\), the chains already cover the entire group. Otherwise take \(r'\) independent uniform translations \(t_1,\ldots,t_{r'}\in\mathbb F_2^k\), where \(r'=\left\lceil(2\ln2)k/\ln(1/\xi)\right\rceil\), so \(r'=O_\delta(\ln k)\). For any fixed \(x\), the probability that none of the translated sets \(B+t_i\) contains \(x\) is \(\xi^{r'}\). The union bound across all \(2^k\) points is at most \(2^k\xi^{r'}\le 2^{-k}<1\). Therefore translations exist with \(\bigcup_i(B+t_i)=\mathbb F_2^k\). For each \(t_i\), append a new prefix chain of a permutation that places exactly its support first, in any order, so this chain contains both \(0\) and \(t_i\). The sum of the supports of all the original and additional chains contains \(B+t_i\) for every \(i\): use prefix \(t_i\) in that chain and the empty prefix in every other additional chain. Consequently their full symmetric-difference sum covers the group.

This shows \(r(k)\le(1+\delta)k/\log_2 k+O_\delta(\ln k)\) for every fixed \(\delta>0\) and all sufficiently large \(k\). Conversely each chain has \(k+1\) choices, so \(r(k)\) chains can realize at most \((k+1)^{r(k)}\) subsets; covering \(2^k\) forces \(r(k)\ge k/\log_2(k+1)\). As \(\delta\) is arbitrary, (3) follows. For each \(k\) fix a collection of \(r(k)\) witnessing permutations of the \(k\) labeled positions; only existence is needed, and a deterministic finite choice is available by enumeration. It will be used as a fixed universal code for every vertex group of size \(k\), independently of the graph.

## 4. A near-optimal schedule for directed star blocks

We need a schedule for a finite oriented simple graph on \(m\) abstract group vertices, with arcs interpreted as from the owner of a binary adjacency block toward its queried source group. A round is any collection of its arcs in which each group has at most one outgoing arc and no group is both a tail and a head. Thus each round is a vertex-disjoint disjoint union of stars with arcs pointing toward their centers (or isolated groups). Arbitrarily many owners may point to the same source group in one round. We only need outdegree at most \(m/8+1\); note there is no balance assumption on the indegrees or on the graph structure.

**Lemma 3.** For every fixed \(0<\eta<1\), all sufficiently large \(m\) have the following property: every oriented simple graph on \(m\) groups of maximum outdegree at most \(m/8+1\) admits a partition of its arcs into at most
\[
                              R=\lceil(1/8+\eta/8)m\rceil
\tag{16}
\]
rounds of the indicated star form.

*Proof.* Independently for each group \(v\) and round \(j\in[R]\), mark the pair \((v,j)\) as source-available with probability \(p=\eta/32\), independently of all other pairs. A group assigned as a source in a round will be required to have its source mark there; a group assigned as an owner must not have its own source mark in that round. By an elementary Chernoff bound, the probability that some group has more than \(2pR\) marked rounds is at most \(m\exp(-pR/3)\), tending to zero as \(m\to\infty\) for fixed \(\eta\).

Fix one group \(x\) with at most \(2pR\) marked rounds, and condition only on its own source-mark set. Let \(D_x\le m/8+1\) be its outdegree. Its free rounds \(J_x\) number \(R_x\ge(1-2p)R\), and for all sufficiently large \(m\) this is at least \(D_x+\eta m/16\). Indeed \(2pR\le(\eta/16)(m/4+1)\) using \(\eta<1\), whereas \(R-D_x\ge\eta m/8-1\); the claimed margin follows for large \(m\).

For each outneighbor \(v\) of \(x\), form a left demand vertex and allow it to use any round in \(J_x\) at which \(v\) is source-available. Since the orientation is simple, these demand vertices are distinct groups different from \(x\). Conditional on \(x\)'s own marks, each possible incidence is an independent Bernoulli-\(p\) edge. The probability there is no matching assigning distinct free rounds to all \(D_x\) demands is bounded by the union of Hall obstructions. If a demand subset has \(j\) elements and at most \(j-1\) neighboring free rounds, there is a set of exactly \(j-1\) free rounds containing all its neighbors (padding if necessary). Thus, when \(D_x>0\), the failure probability is at most
\[
             \sum_{j=1}^{D_x}\binom{D_x}{j}\binom{R_x}{j-1}
                                      (1-p)^{j(R_x-j+1)}.
\tag{17}
\]
Since \(R_x-j+1\ge\eta m/16\), the summand is at most
\(\exp(2j\ln(2m)-p\eta mj/16)\). For fixed \(\eta\) this is at most \(\exp(-c_\eta mj)\) for all sufficiently large \(m\); summing the geometric bound makes the failure probability \(O(\exp(-c_\eta m))\). For \(D_x=0\) it is zero.

Taking the union bound over all \(m\) groups, conditional on each individual group's own marks in turn as above (not conditioning on the marks of any other group), together with the global mark-count bad event, shows that with positive probability all groups simultaneously have a complete matching of their demands to free rounds. Fix such an availability array. Each owner chooses one of its witness matchings independently of all other owners; there is no joint demand cap on a source group in a round. Assign each arc of the graph to its chosen round. The matching ensures at most one outgoing arc per owner in each round. A target of an arc is marked in that round; a tail is unmarked; hence a group cannot be both. All arcs are assigned exactly once, so the resulting rounds have the desired form. This proves the lemma. \(\square\)

A fixed deterministic choice of schedule for a given small group-graph template can be made by exhaustive search; alternatively its full table of arc-round assignments can be recorded as part of the template. No uniform random schedule that works for every possible graph is required. The ultimately fixed decoder will recover this graph-dependent template as part of the first-channel data and thus know every chosen round, without any external graph information.

## 5. Regularity reduction for an arbitrary finite poset

Fix an eventual accuracy \(0<\eta<1\) in the target coefficient. We describe a uniform construction for sufficiently large \(n\), with all auxiliary constants allowed to depend on \(\eta\) but not on the input poset. This section is a standard regularity-based reduction, and is motivated by the regularity theorem of [BEGS, Theorem 1.2] and our earlier triangle-free template proof for the sharp extremal local dimension [LD]. We give the relevant reduction here explicitly; in particular no unproved assertion about a residual bipartite graph in earlier bit-label proofs is needed.

Given a poset, choose a linear extension of its \(n\) vertices. Regard its comparability graph as an undirected simple graph with an edge between distinct comparable vertices, so edges between consecutive-interval groups are oriented from the earlier vertex to the later in the partial order. Partition the linear extension into \(P\) consecutive intervals of lengths at most \(\lceil n/P\rceil\), for a sufficiently large fixed \(P\) to be specified. Apply the equitable Szemerédi regularity lemma with prescribed initial partition, refining these intervals: for a small fixed \(0<\epsilon<1/4\) and prescribed lower bound \(m_{\min}\), it gives disjoint sets \(V_0,V_1,\ldots,V_m\) partitioning the vertices with
\[
 \begin{gathered}
   |V_0|\le\epsilon n,\qquad
   |V_1|=\cdots=|V_m|=g,\qquad
   m_{\min}\le m\le M(\epsilon,P,m_{\min}),\\
   V_i\text{ contained in one initial interval for }i\ge1,\qquad
   \text{at most }\epsilon m^2\text{ unordered pairs }(V_i,V_j)
                       \text{ are not }\epsilon\text{-regular}.
 \end{gathered}
\tag{18}
\]
This is the usual equitable regularity lemma with an initial finite partition, obtained by the standard energy refinement subdividing each current class and using a common exceptional class for discarded remainders. The version in [BEGS, §2.2] is the ordinary equitable lemma; its initial-partition version follows by starting the refinement with the given partition, padding the initial subparts and preserving containment thereafter. We use it in its standard finite-partition form, for \(n\) larger than its constant threshold, not an effective tower bound. The maximum \(M\) is a finite constant for these fixed choices. A pair is \(\epsilon\)-regular if the edge density on any two subsets of relative sizes at least \(\epsilon\) differs from the density of the whole pair by at most \(\epsilon\).

Let \(0<\epsilon<\beta/3<1/12\), e.g. \(\beta=\sqrt{\epsilon}\) for small enough \(\epsilon\). A **grey** pair of clusters is a pair from different initial intervals that is \(\epsilon\)-regular and whose edge density lies between \(\beta\) and \(1-\beta\), inclusive. Form the simple grey graph on \([m]\) with these pairs as edges.

**Lemma 4.** The grey graph is triangle-free.

*Proof.* If three clusters \(A,B,C\) form a grey triangle, they lie in three distinct initial intervals, since pairs in one interval are not grey. Reorder them in increasing order along the chosen linear extension. In an \(\epsilon\)-regular pair of density \(p\), all but at most \(\epsilon |A|\) vertices of \(A\) have at least \((p-\epsilon)|B|\) neighbors in \(B\): otherwise the set of bad vertices itself (of size at least \(\epsilon |A|\)) and all of \(B\) violates regularity, with harmless strict-threshold convention. Apply this to \(A,B\), and to the complement of the regular pair \(A,C\) whose density is at least \(\beta\). Since \(2\epsilon<1\), there is \(a\in A\) with at least \((\beta-\epsilon)g>\epsilon g\) neighbors in \(B\) and at least that many nonneighbors in \(C\). Let \(B',C'\) be these sets. Regularity of the grey pair \(B,C\) implies edge density between \(B',C'\) at least \(\beta-\epsilon>0\), so there exist adjacent \(b\in B',c\in C'\). Being adjacent to \(a\) and later in the linear extension gives \(a<b\), and being adjacent with \(b\) earlier than \(c\) gives \(b<c\). Transitivity forces \(a<c\), contradicting that \(c\) is a nonneighbor of \(a\). \(\square\)

By Mantel's theorem every induced subgraph on a subset \(S\) of \(m\) clusters has at most \(|S|^2/4\le(m/4)|S|\) edges. This gives an orientation of all grey edges toward an interpretation of owners with maximum outdegree at most
\[
                                  D=\lceil m/4\rceil .
\tag{19}
\]
For exact existence, construct a bipartite matching problem whose left vertices are the grey edges and whose right vertices consist of \(D\) copies of each group vertex; each grey edge is adjacent to all copies of its two endpoints. Any set of left vertices with endpoint union \(S\) has size at most the number of edges induced by \(S\), at most \(D|S|\); hence Hall's condition holds. Assign each edge to the group matched to it and orient from that group toward the other endpoint. The tail is the owner. This orientation may depend on the input graph.

For each group, split its outgoing arcs into two disjoint classes as evenly as possible. Thus the grey directed arcs are partitioned into first-channel arcs and second-channel arcs, each of maximum outdegree at most \(\lceil D/2\rceil\le m/8+1\). These arc assignments too are part of the input-dependent template. Every unknown grey intercluster block is assigned exactly one owner and exactly one channel. No claim about the relative density of any particular grey block beyond its definition is needed: the code will accommodate its arbitrary raw \(g\times g\) binary adjacency matrix.

### 5.1 All remaining comparisons cost a small first-channel bit label

We show that apart from these grey blocks, the adjacency relation of the comparability graph and the data identifying its direction are decodable from a per-vertex binary payload of length at most
\[
       \left(\epsilon+\frac1P+\sqrt{2\epsilon}
              +\frac1{m_{\min}}+H_2(2\beta)+o(1)\right)n,
\tag{20}
\]
where \(H_2(t)=-t\log_2t-(1-t)\log_2(1-t)\), and the \(o(1)\) is as \(n\to\infty\) with all the preceding constants fixed. The overhead includes the complete group template. Giving slightly larger constants in (20) makes no difference; we describe every field and bit count below.

First, each vertex stores adjacency to all exceptional vertices \(V_0\) (using a fixed enumeration of that set) at \(|V_0|\le\epsilon n\) bits. A query with at least one exceptional endpoint is therefore answered by the other endpoint's bit field; if both are exceptional, either one suffices. Every vertex also stores adjacency to all vertices in its own initial linear-extension interval, which costs at most \(n/P+1\) bits with their known positions in that ordering. Queries within one initial interval are handled there; duplicated storage with the exceptional field is harmless.

Next consider irregular pairs \((V_i,V_j)\) between distinct initial intervals, at most \(\epsilon m^2\) such pairs. Their group graph has an orientation with outdegree at most \(\lceil\sqrt{2\epsilon}\,m\rceil\): if a nonempty subgraph had minimum degree strictly larger than \(\sqrt{2\epsilon}\,m\), it would have more than that many vertices, hence more than \(\epsilon m^2\) edges, contradiction. This bounds degeneracy, and ordering by successive low-degree deletions gives the orientation. For each such directed irregular pair, its owner vertex in the tail cluster stores the raw \(g\) adjacency bits to the head cluster. The number of bits per vertex is at most
\[
                      (\sqrt{2\epsilon}\,m+1)g
                           \le(\sqrt{2\epsilon}+1/m_{\min})n .
\]
The orientation is included in the template, making the raw-bit query unambiguous.

Finally every pair between distinct intervals that is regular and not grey has either density below \(\beta\) (sparse) or above \(1-\beta\) (dense). For a sparse pair, let discrepancy edges be its actual edges; for dense pairs let discrepancy edges be the missing edges across those clusters. Each discrepancy graph on its two size-\(g\) parts is itself \(\epsilon\)-regular of density at most \(\beta\), the latter case by taking the bipartite complement. It is \(2\beta g\)-degenerate in the integer sense: if a subgraph had minimum degree strictly above \(2\beta g\), its two parts would each have more than \(2\beta g>\epsilon g\) vertices. Its edge density, which can only be increased when including every discrepancy edge on those two subsets, would exceed \(2\beta\) because each other part has size at most \(g\). This contradicts regularity and whole-pair density at most \(\beta\), since \(\beta+\epsilon<2\beta\). Thus choose an orientation of each pair's discrepancy edges with outdegree at most \(\lfloor 2\beta g\rfloor\). Combine these orientations over all such pairs: since the graph edges from distinct pairs are disjoint, every vertex has total discrepancy outdegree at most \(2\beta gm\le2\beta n\). Each vertex stores the set of its outneighbors in this combined discrepancy graph, using original linear-extension indices. A subset of at most \(\lfloor2\beta n\rfloor\) items of \([n]\) can be encoded by its index among all such subsets in a predetermined enumeration, in at most \(\lceil\log_2\sum_{j\le2\beta n}\binom{n}{j}\rceil\le H_2(2\beta)n+O(\log n)\) bits (the usual binomial entropy bound for \(2\beta<1/2\)). From both endpoint fields, presence of a discrepancy is determined by whether either stores the other index. The template specifies whether that pair was sparse or dense, so this gives the actual adjacency bit. Neither the orientation of individual discrepancy edges nor any auxiliary graph needs to be known to the decoder.

Store also the original linear-extension index of the vertex, its initial interval and within-cluster indices, its cluster or exceptional status, and the group template. The latter includes \(m,g,|V_0|\), the initial interval for each cluster, each intercluster pair type, its orientation and channel assignment when relevant, and the schedule of Section 4 for second-channel arcs. Each field has a finite description via indices in \([n]\) or \([m]\); the total template length is \(O(M^2\log(M+1)+\log n)\) bits, and the local indices likewise cost \(O(\log n)\). Since \(M\) is a constant for our choices, this is \(o(n)\). Each vertex stores the same template, encoded with a length prefix and padded fixed field sizes. Thus a decoder that sees the recovered fields need not know any graph-dependent information in advance. Once adjacency is known, the linear-extension indices give the direction of the partial order, since any comparable pair has its smaller element first in the extension. The preceding cases explicitly cover every query not belonging to a grey pair. This proves (20).

## 6. Load both channels to the optimal coefficient

We now use Lemma 2 with
\[
                   d=\left\lceil(1/8+\eta)\frac{n}{\log_2 n}\right\rceil .
\tag{21}
\]
All observations in this section are for \(n\) sufficiently large, depending only on the fixed accuracy \(\eta\). First choose \(P\) sufficiently large, \(\epsilon,\beta\) sufficiently small in the stated ranges, and \(m_{\min}\) sufficiently large that:

* the coefficient in (20) without its \(o(1)\) term, plus another \(1/m_{\min}\) for the first-channel grey field, is less than \(\eta/4\);
* \(m_{\min}\) exceeds the threshold of Lemma 3 for this \(\eta\), and \(R=\lceil(1/8+\eta/8)m\rceil\le(1/8+\eta/4)m\) for every \(m\ge m_{\min}\).

All choices are possible since \(H_2(2\beta)\to0\), \(\sqrt{2\epsilon}\to0\), and \(P,m_{\min}\) can be arbitrarily large fixed integers. Then use (18) with these prescribed constants. For fixed \(\eta\), \(m\le M\), so \(g=(n-|V_0|)/m\to\infty\) uniformly as \(n\to\infty\), and
\[
                         \log_2 g=\log_2 n+O_\eta(1).
\tag{22}
\]
We do not choose \(m\) after \(n\) in a way that invalidates this estimate.

### 6.1 First channel: ordinary raw bit fields and template

At each vertex of a nonexceptional group, for each outgoing **first-channel** grey arc to another group, store the raw \(g\)-bit adjacency row to that group. The number of outgoing first-channel arcs is at most \(m/8+1\), so per vertex these fields use at most
\[
                           (m/8+1)g\le n/8+n/m_{\min}
\tag{23}
\]
bits. The earlier overhead (20) and (23) together are at most \((1/8+\eta/2)n\) bits for sufficiently large \(n\), by our choices and absorbing the \(o(n)\) indexing terms. Use a fixed padded maximum payload length, e.g. \(\lceil(1/8+\eta/2)n\rceil\). Unused slots are zero-padded and all fields can be parsed from the encoded template and fixed index lengths. Exceptional vertices have no grey outgoing fields, which only decreases their payload.

By (8), the symbolic permutation code of Lemma 2 at length \(d\) has logarithmic size at least \((1/8+\eta+o(1))n\), since \(\log_2d=\log_2 n-O(\log\log n)\). This exceeds the padded payload length for all sufficiently large \(n\). Fix an injection of all possible padded binary payloads into \({\cal P}_d\), for example lexicographically. Each vertex obtains its internal symbol through this injection. The injection is independent of the poset. In particular it recovers the group template as part of that vertex's payload.

### 6.2 Second channel: star schedules and prefix-XOR queries

Apply Lemma 3 to the directed graph of second-channel grey arcs; its maximum outdegree is at most \(m/8+1\) by (19). Fix a resulting schedule of at most \(R\) rounds, using any deterministic choice; pad empty rounds if necessary. Include the entire schedule in the common binary template recorded in §6.1. The schedule has \(O(m^2)\) arc-round incidences, each on constant-size group indices, hence its description is within the earlier overhead bound.

For every nonexceptional group use its fixed local index set \([g]\) as the items in the prefix-XOR theorem (3). Choose a fixed witnessing collection of \(r(g)\) permutations of \([g]\); this is independent of the input graph and used repeatedly in all star-rounds and source groups. For an arc from an owner \(i\) to a source group \(j\) in a specified round, each vertex \(u\in V_i\) has an arbitrary set of its neighbors in \(V_j\). By the definition of \(r(g)\), choose one prefix from each of the \(r(g)\) source permutations whose symmetric difference is exactly that neighbor set. This can be done separately for every owner vertex, with no consistency requirement among their chosen prefixes beyond the stated vector identity.

Allocate \(r(g)\) second-channel global vertex orders to this round, indexed by the local permutations. To construct one such global order, take each star separately. Place its central source group's \(g\) vertices in the prescribed local source permutation order. For every owner vertex in every group pointing to this source, insert that vertex immediately after its chosen prefix of the source order, i.e. in the gap corresponding to that prefix length. The empty prefix means before the first source vertex, and the full prefix means after the last. Multiple owner vertices may be inserted in the same gap, in any order. Since the round is a disjoint union of stars, each group appears in at most one of them and no owner is simultaneously a source. Thus these local orders have pairwise disjoint vertex sets. Concatenate them in any order, adding all groups or exceptional vertices not participating in an arc as singleton blocks or arbitrarily ordered disjoint sets. This yields a genuine global permutation of all \(n\) vertices.

For an owner \(u\) and a vertex \(v\) of its queried source group, the comparison \(\mathbf 1_{\{\pi(v)<\pi(u)\}}\) in this order is exactly the indicator that \(v\) belongs to the chosen prefix for \(u\). Taking the XOR of these indicators over the \(r(g)\) orders of the round gives the raw adjacency bit \(uv\), for every such pair. This is independent of how other owner vertices were interleaved in the same gaps or how different stars were concatenated. Thus the same second-channel global orders simultaneously encode all the grey pairs assigned to this round, including any number of owner groups sharing one source. By taking disjoint level slots for consecutive rounds we obtain global orders for the entire second channel, with exact decoding by the known round's XOR.

Their total number is \(Rr(g)\). For fixed accuracy use (3) with e.g. \(\eta/4\) in its upper relative error, valid for all sufficiently large \(g\). From (16), our choice of \(m_{\min}\), and (22),
\[
      Rr(g)\le(1/8+\eta/4)m\,(1+\eta/4)\frac{g}{\log_2 g}
                    \le(1/8+\eta/2+o(1))\frac{n}{\log_2 n}
                     <d
\tag{24}
\]
for large \(n\). For the middle estimate,
\((1/8+\eta/4)(1+\eta/4)=1/8+(9/32)\eta+\eta^2/16
 \le1/8+(11/32)\eta<1/8+\eta/2\)
when \(0<\eta<1\), and \(mg\le n\). Any leftover level slots up to dimension \(d\) are filled by arbitrary global orders. The entire list \(\pi_1,\ldots,\pi_d\) required for Lemma 2 is therefore available.

### 6.3 One decoder for every poset

Now assign the actual scalar labels by (6) using the internal symbols chosen in §6.1 and the global permutation orders chosen in §6.2. For any distinct vertices \(u,v\) the comparison matrix determines both symbols and all same-level order bits by Lemma 2. The fixed symbolic-code injection determines the two complete padded payloads from these symbols. Parse the common template and local vertex indices from the payloads. There is no need for the decoder to know the actual regularity partition, orientations or schedule before it reads the matrix: every piece of graph-dependent template data is in the payloads.

The ensuing decision rule is uniform:
1. For a non-grey query, use the exact exceptional, same-initial-interval, irregular-pair or discrepancy decoding specified in §5.1.
2. For a first-channel grey query, the recovered template gives the owner and identifies its raw bit row and the other vertex's within-cluster index, so read the designated bit from that owner's payload.
3. For a second-channel grey query, the recovered template identifies the owner and the source, and the round in which that group arc appears. For each of the \(r(g)\) global orders of that round, Lemma 2 supplies the comparison of the two vertices. Use its complement if the ordered query has the owner first and the desired comparison is source-before-owner; equality cannot occur in a global permutation of distinct vertices. XOR those bits to recover exact adjacency as proved in §6.2.
4. Once adjacency is recovered, output the ordered poset relation using the two original linear-extension indices.

The template specifies its own lengths and indices, so for fixed \(n,d\) all these steps are finite functions of the input matrix. The Boolean decoder need not efficiently implement large code searches; existence of the function is sufficient. It can be set to zero on any invalid matrix or inconsistent payload pair. All actual encoder outputs satisfy the required format and common-template consistency. Thus this is one Boolean map \(f_n\) valid for every poset on \(n\) vertices, not a graph-specific decoder disguised as a fixed one. The symbolic code and its bit injection, the possible \(g\)-dependent prefix code parameters, and the parsing conventions can all be fixed once for each \(n,d,\eta\); the graph-dependent template is explicitly recovered from the comparison data. No auxiliary point-coordinate comparisons, scalar values or graph access are needed.

This proves \(U(n)\le\lceil(1/8+\eta)n/\log_2 n\rceil\) for every fixed \(\eta>0\) and all sufficiently large \(n\). Taking \(\eta\downarrow0\) proves the desired upper limit \(1/8\).

## 7. Matching lower count and extension to arbitrary digraphs

The lower bound from the companion [C] is recalled directly. For a fixed decoder and \(n\) labeled vertices, rank all \(nd\) coordinate values in a presentation. Any equal values within a vertex may be consistently refined to distinct positions without changing cross comparisons, because none are shared by distinct vertices. Thus there are at most \((nd)!\) possible labels in the normalized scalar-order form. The fixed decoder creates at most this many different strict relations on the labeled vertices. But already the height-at-most-two posets on a fixed bipartition of sizes \(\lfloor n/2\rfloor,\lceil n/2\rceil\) include all \(2^{\lfloor n^2/4\rfloor}\) binary relations from the first part to the second. Accordingly
\[
                           \lfloor n^2/4\rfloor
                                \le\log_2((nd)!)
                                \le nd\log_2(nd).
\]
If \(d>n\) the claimed lower bound is immediate. Otherwise \(\log_2(nd)\le2\log_2 n\), giving \(d\ge(1/8-o(1))n/\log_2 n\). Together with §6 this proves the exact first assertion of (2).

For arbitrary directed graphs on \(n\) vertices, contract their strongly connected components to obtain the condensation DAG, whose reachability is a strict partial order on the components. Add dummy isolated elements so that this component poset has exactly \(n\) elements. Use the full universal poset construction above at this size, hence the same \(d\), internal symbols, global orders and fixed data format. Its binary payload includes the linear-extension index of each component or dummy element, so all these symbols are distinct (because the padded payloads are distinct and the code injection is injective).

Assign to each original vertex the internal symbol of its component. Modify each of the global orders on condensed elements by replacing a component with a block containing its original vertices, in arbitrary fixed order, and deleting dummy elements. This gives \(d\) genuine permutations of the \(n\) original vertices. For two vertices in different components, all equal-level comparison bits are preserved from the component order; their symbols and therefore complete data payloads also are preserved. Formula (6) then gives integer labels for each original vertex, with all coordinate values distinct (including vertices sharing an internal symbol, since their within-level ranks are distinct). Lemma 2's recovery remains valid even for equal symbols. The fixed decoder for arbitrary digraphs first checks whether the recovered internal symbols (equivalently their original component element IDs in the payload) coincide. If they do, output reachability one, since distinct vertices of the same component are mutually reachable. Otherwise apply the same poset decoder to the two recovered component data payloads and equal-level comparison bits. Since both components are distinct valid elements of the padded poset and all these data are preserved, it returns the original directed reachability relation exactly. This creates one universal decoder for all \(n\)-vertex digraphs. The lower bound applies by considering only DAGs, a subclass. This proves the second assertion of (2).

The theorem was stated for distinct vertices, as in its strict-poset formulation. It also allows the usual reflexive reachability convention without changing length: when a label is compared with itself, (7) holds with every equal-level bit zero, so the same row/column decoding recovers the identical symbol twice. The same-element test in the poset case uses its unique element ID; in the digraph case a common component ID correctly implies reflexive reachability. For strictly positive-length reachability from a vertex to itself, a one-bit component flag indicating a directed cycle in that strongly connected component supplies the answer: a component with more than one vertex always has such a cycle, and a singleton does precisely when it has a loop. This flag is part of the negligible overhead; on every same-symbol query return the component flag for the positive-length convention. All components containing two distinct vertices have flag one, so this also gives the correct answer on their distinct pairs without needing to distinguish a self-query from such a pair. No additional coordinate is needed.

## 8. References and exact scope

[A] A. Amarilli, *List of open questions*, actual author website section "Graph reachability labellings with total orders", https://a3nm.net/work/research/questions/#graph-reachability-labellings-with-total-orders , January 2, 2027 checked version, lines 227–242. The strict cross-coordinate comparison-only decoder model and its finite dimension question are the source.

[GNT] G. Gambosi, J. Nešetřil, M. Talamo, *On locally presented posets*, Theoretical Computer Science 70 (1990), 251–260, DOI https://doi.org/10.1016/0304-3975(90)90125-2 . Historical local presentation, credited through actual publisher abstract and the modern source's explicit historical discussion. The full older text was not obtainable from the indexed publisher interface, and we make no priority claim about its exact theorem list. The equality-allowed variant is not claimed to have coefficient (2).

[BEGS] M. Bonamy, L. Esperet, C. Groenland, A. Scott, *Optimal labelling schemes for adjacency, comparability, and reachability*, arXiv:2012.01764v4, actual https://arxiv.org/html/2012.01764v4 , Theorem 1.2, Corollary 1.6 and standard regularity setup in §2.2, proof of Theorem 1.2 in §3. Their asymptotically optimal ordinary bit labels for posets and digraphs are fully prior. Our small-discrepancy regularity encoding uses analogous elementary degeneracy/entropy steps, and our source credit is explicit. The new optimal comparison-only coefficient requires the distinct two-channel and star-scheduling construction, not merely their ordinary bit-label theorem.

[C] Our companion, *Comparison-only reachability labels: the sharp graph-specific dimension and a universal-decoder separation*, January 2, 2027, immutable parent proof https://github.com/blakestone-x/math/blob/f1d48764cfc8a8a3a5f0e35b949e9f369569e980/Theoretical-Computer-Science/GambosiNesetrilTalamo-Amarilli-ComparisonOnlyReachabilityLabels-ExactExtremalDimensionOrderedBellAndUniversalDecoderSeparation-20270102/proof.md . It proves the sharp graph-specific inverse ordered Bell result and the universal interval between coefficients \(1/8\) and \(1/4\), credits [BEGS], and supplies the standard scalar-order counting lower bound used here. The present theorem closes that remaining coefficient interval. Its dual-channel code uses a different recoverable symbol set than [C]'s ordered-surjection encoding, preserving arbitrary same-level global orders.

[LD] Our January 2, 2027 earlier local-dimension maximum leading coefficient theorem, immutable proof https://github.com/blakestone-x/math/blob/f1d48764cfc8a8a3a5f0e35b949e9f369569e980/Combinatorics/KimMartinMasarikLewis-Krapivin-PosetLocalDimension-SharpQuarterConstant-OrderedRegularityEntropy-20270102/proof.md , uses the ordered regularity mixed-triangle obstruction also proved directly in Lemma 4. This lemma is imported conceptually and not claimed new in isolation.

The proof makes no assumption on efficient running time, which the literal labeling existence problem does not require. The scalar labels in (6) use only order comparisons; their actual range is \(O(nd)\). The Boolean map may be very large and need not have a succinct formula. The claimed optimum is exact to leading order in dimension, not an exact integer formula or an assertion for planar-only Boolean dimension. The prefix-XOR lemma is a separate sharp sumset statement about maximal chains in the Boolean group; its Fourier and translation proof is entirely included. Independent cold mathematical reconstruction by geometry, prior, and root has passed. The exact comparison and prefix-XOR claim-level native/direct prior screening found no matching result; final receipt from the remaining reviewer and nearest-record primary check pending.
