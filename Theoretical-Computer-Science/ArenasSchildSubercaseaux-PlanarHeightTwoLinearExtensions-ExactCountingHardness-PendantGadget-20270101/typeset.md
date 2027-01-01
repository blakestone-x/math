# Counting linear extensions of planar posets of height two is #P-complete

Blake Stone — January 1, 2027

## Abstract

Arenas, Schild and Subercaseaux (2026) established an exact-counting hardness reduction for height-two posets using repeated copies of incidence vertices, but the copies obstruct planarity. Their latest manuscript explicitly leaves planar versions of their counting problems open. We give a planar, still height-two replacement using a pendant tree. Its conditional order-polytope volume is the difference of a first and a variable power. Expanding this difference and evaluating the rational counting function at a negative pole isolates precisely the exact covers, with no unwanted partial-amplification terms at the highest pole order. This proves #P-completeness of counting linear extensions of height-two posets whose cover graph is planar, under polynomial-time Turing reductions. The source's amplification-and-interpolation framework is used and credited; the new ingredient is an exact planar height-two difference-of-powers gadget.

## 1. Problem and source

A partial order has height two if every chain has at most two elements; its cover graph is the undirected graph of cover relations. For height two this also equals its comparability graph. Its number of linear extensions \(\mathrm{LE}(P)\) counts all total orders respecting its partial order. The decision problem of whether an extension exists is trivial; the exact counting problem is the target.

The source is M. Arenas, M. A. Schild and B. Subercaseaux, *Hardness of Counting Orderings: Taking Gadget Amplification to the Limit*, arXiv:2606.29157v2 (November 4, 2026), https://arxiv.org/pdf/2606.29157v2. The actual latest version, §4, Theorem 4.4, derives height-two #LE hardness by interpolating an amplified exact-cover construction. The concluding discussion in §8, pp.24–25 of the PDF (printed p.24), notes specifically the planarity obstruction for their height-two reduction: repeated copies of element vertices sharing three neighbors can create a \(K_{3,3}\) subgraph. The complexity of planar variants is stated as open. We address exactly the planar-cover-graph restriction of height-two #LE from that discussion. We do not address the other planar counting problems there.

**Theorem.** Counting linear extensions of finite height-two posets with planar cover graphs is #P-complete under polynomial-time Turing reductions.

Membership in #P is immediate, since a permutation of the explicitly listed vertices can be checked against every relation in polynomial time, and each valid permutation has one standard accepting witness encoding.

For hardness we use planar exact cover by 3-sets (#Pl-X3C). An instance consists of a universe \(U\) of \(m=3h\) elements, and a family \({\cal S}=\{S_1,\ldots,S_n\}\) of triples of distinct elements of \(U\), such that its incidence graph between triples and elements is planar. The task counts subfamilies of \(h\) pairwise disjoint triples covering \(U\). The direct primary source H. B. Hunt III, M. V. Marathe, V. Radhakrishnan and R. E. Stearns, *The complexity of planar counting problems*, SIAM J. Comput. 27(4) (1998), 1142–1167, DOI 10.1137/S0097539793304601, proves #Pl-X3C #P-complete. The actual preprint, https://arxiv.org/pdf/cs/9809017v1, Definition 2.12 and the paragraph immediately following it on PDF p.4, explicitly define the incidence bipartite graph; PDF p.5 specifies exactly that this graph is planar. Corollary 3.11 on PDF p.14 proves the stated counting hardness.

If \(U\) is empty, or some element is not covered by any available triple, or \(h>n\), the answer is directly computable (one empty exact cover for an empty universe, otherwise zero in the latter cases). We therefore assume \(h\ge1, n\ge h\) and every universe element belongs to some triple. No additional restrictions on incidence degrees or connectedness are needed.

## 2. The pendant-tree height-two gadget

For any positive integer \(q\), form a height-two poset \(P_q\). Create one lower vertex \(s_i\) for each triple \(S_i\) and one upper vertex \(y_u\) for each universe element \(u\). Put \(s_i<y_u\) exactly when \(u\in S_i\). This induces the planar incidence cover graph.

For each \(u\), add one new private lower vertex \(x_u\), with \(x_u<y_u\). Add \(q-1\) new private upper vertices \(b_{u,1},\ldots,b_{u,q-1}\), each lying above \(x_u\) only. None of these new vertices has any other imposed relation. Thus the added edges form a tree attached to the original upper vertex \(y_u\) by a single edge:

\[
  \text{incident set vertices}\longrightarrow y_u
  \longleftarrow x_u
  \longrightarrow b_{u,1},\ldots,b_{u,q-1}.
\]

The arrows here are from lower to upper. Every vertex belongs to one of the two layers and all relations go from lower to upper, so the poset still has height at most two (and exactly two in every nontrivial instance). Transitive closure introduces no new strict comparabilities. Attaching pendant trees preserves planarity of any graph, independently at all original vertices; no simultaneous cloning of the original incidence edges occurs. Hence \(P_q\) has planar cover graph. The number of vertices is

\[
 N_q=n+m(q+1).
 \tag{1}
\]

The size of its explicit presentation is polynomial in the input and \(q\).

## 3. Exact normalized order-polytope formula

Assign independent uniform random values in \([0,1]\) to every vertex. Almost surely all values are distinct, and all \(N_q!\) relative orders are equiprobable by symmetry. Therefore

\[
 \frac{\mathrm{LE}(P_q)}{N_q!}
   =\Pr(\text{all lower-to-upper inequalities hold}).
 \tag{2}
\]

Fix the original set-vertex values \(a_i\in[0,1]\). For an element \(u\), set

\[
 M_u=\max\{a_i:u\in S_i\},\qquad
 w_u=1-M_u=\min\{1-a_i:u\in S_i\}.
\]

Both maxima and minima are nonempty by the input assumption. For that element, the upper \(y_u\) has a value \(y\ge M_u\); the private lower \(x_u\) has a value \(x\le y\); each of the private upper \(b_{u,j}\)'s must have value at least \(x\). Integrating over these \(q+1\) independent variables yields exactly

\[
 \begin{aligned}
 \int_{M_u}^1\int_0^y(1-x)^{q-1}\,dx\,dy
 &=\frac1q\int_{M_u}^1[1-(1-y)^q]\,dy\\
 &=\frac1q\left[w_u-\frac{w_u^{q+1}}{q+1}\right].
 \end{aligned}
 \tag{3}
\]

This computation also covers \(q=1\) when the new upper-leaf set is empty: the inner integrand becomes 1.

The private variables for distinct elements are disjoint, so the conditional probabilities multiply. Set \(t=q+1\) and \(z_i=1-a_i\); the \(z_i\)'s remain independent uniform. Define the rational counting function below on integers \(t\ge2\) by

\[
 F(t)=(t-1)^m \frac{\mathrm{LE}(P_{t-1})}{N_{t-1}!}.
\]

By (2)–(3),

\[
 F(t)=\int_{[0,1]^n}\prod_{u\in U}
       \left[w_u-\frac{w_u^t}{t}\right]\,dz_1\cdots dz_n .
 \tag{4}
\]

Expand the finite product, marking by \(J\subseteq U\) the elements from which the second term is chosen. Then

\[
 F(t)=\sum_{J\subseteq U}(-1/t)^{|J|}
       \int_{[0,1]^n}
       \prod_{u\in J}w_u^t\prod_{u\notin J}w_u\,dz.
 \tag{5}
\]

Partition the unit cube (up to measure-zero ties) into the \(n!\) order simplices associated with permutations \(\sigma\) of the set indices, namely

\[
 0<z_{\sigma(1)}<\cdots<z_{\sigma(n)}<1.
\]

Within such a simplex, the first set in the order containing \(u\) realizes \(w_u\). Let \(C_i(\sigma)=\bigcup_{j=1}^i S_{\sigma(j)}\), and put

\[
 c_i=|J\cap C_i(\sigma)|,\qquad d_i=| (U\setminus J)\cap C_i(\sigma)|.
\]

As each triple has exactly three elements, always

\[
 c_i,d_i\ge0,\qquad c_i+d_i\le\min(3i,m).
 \tag{6}
\]

Successive elementary monomial integrations over the order simplex give

\[
 I_{\sigma,J}(t)=
   \prod_{i=1}^n\frac1{i+t c_i+d_i}.
 \tag{7}
\]

Indeed after gathering factors by the first covering set, the integrand is a product of powers of the ordered \(z\)'s. Integrating the smallest coordinate first adds its exponent plus one to the exponent of the next coordinate and produces the corresponding reciprocal denominator. Repeating the argument at each step gives the prefix sum of exponents \(t c_i+d_i\) and the added \(i\) in the denominator. This proves (7) for the queried integers \(t\ge2\), where all exponents are nonnegative.

Consequently the exact rational function

\[
 {\cal F}(t)=\sum_{\sigma\in{\mathfrak S}_n}\sum_{J\subseteq U}
       (-1/t)^{|J|}\prod_{i=1}^n(i+t c_i+d_i)^{-1}
 \tag{8}
\]

agrees with \(F(t)\) at every integer \(t\ge2\). We will evaluate its rational continuation at a negative pole, not the original integral at negative powers. Equation (8) is a structural proof of rationality; its exponential sums need not be evaluated by the algorithm.

## 4. The negative pole isolates exactly the exact covers

The special point is \(t_0=-1/3\). A denominator in (7) vanishes there if and only if

\[
 c_i=3i+3d_i .
\]

Combining this with (6) implies \(d_i=0,\ c_i=3i\). Conversely those two equalities imply the denominator vanishes. Thus the vanishing condition is equivalent to the first \(i\) triples being pairwise disjoint and their entire union lying in \(J\). It is impossible for \(i>h\), since \(3i>m\). Each vanishing denominator is a nonconstant linear factor, since \(c_i=3i>0\), so the factor gives exactly a simple pole. The multiplier \((-1/t)^{|J|}\) is analytic and nonzero at \(t_0\).

Every summand in (8) therefore has pole order at most \(h\). A summand can have order \(h\) if and only if all factors indexed by \(i=1,\ldots,h\) vanish. In particular the \(i=h\) condition then gives a union of size \(3h=m\) contained in \(J\), so \(J=U\), and the first \(h\) triples form an exact cover. Conversely those conditions imply all of the first \(h\) factors vanish, and none later. This is the key new cancellation-safe feature of the pendant gadget: although (5) contains all possible partial amplifications, only the term \(J=U\) can contribute at order \(h\).

If \(\sigma\) begins with an exact cover and \(J=U\), then for \(i\le h\) the denominator is \(i+3it=i(1+3t)\), while for \(i>h\) it is \(i+3ht\), since all elements are covered after the first \(h\) sets. Hence

\[
 \begin{aligned}
 \lim_{t\to-1/3}(1+3t)^h I_{\sigma,U}(t)
 &=\frac1{h!}\prod_{i=h+1}^n \frac1{i-h}\\
 &=\frac1{h!(n-h)!}.
 \end{aligned}
 \tag{9}
\]

The sign-bearing multiplier equals \((-1/t_0)^m=3^m>0\). Every other summand in (8) vanishes when multiplied by \((1+3t)^h\), since its pole order is smaller, and the sum is finite. Each exact-cover subfamily is the prefix-set family of precisely \(h!(n-h)!\) permutations \(\sigma\). Thus we obtain the exact identity

\[
 \boxed{\displaystyle
 \#\mathrm{Pl\text{-}X3C}({\cal S},U)=3^{-m}
     \lim_{t\to-1/3}(1+3t)^h{\cal F}(t).}
 \tag{10}
\]

If no exact cover exists, no summand of the maximal pole order contributes and the limit is zero. The case \(n=h\) also fits (9), with the empty product equal to one. The proof uses no asymptotic numerical approximation.

## 5. Exact polynomial interpolation and bit complexity

Define the explicit common denominator

\[
 Q(t)=t^{m}
       \prod_{i=1}^n
       \prod_{j=0}^{m}
       \prod_{k=0}^{m} (i+tj+k).
 \tag{11}
\]

Some factors are constants or repeated, neither of which creates difficulty. Crucially factors are indexed by \(i,j,k\), so even when distinct triples of indices yield the same polynomial their multiplicities in (11) are retained. For each summand in (8), the \(t^{|J|}\) factor divides \(t^m\), and every denominator factor indexed by \(i\) appears as the corresponding explicit \((i,c_i,d_i)\) factor in (11). Consequently \(Q(t){\cal F}(t)\) is a polynomial \(P(t)\) with rational (indeed integer) coefficients, of degree at most

\[
 L=m+n(m+1)^2 .
\]

This harmless overestimate includes constant factors. Although \(P(t)\) may be identically zero in some abstract rational interpolation setting, here \(F(t)>0\) on positive queried integers; the algorithm works even without using positivity.

Query the linear-extension counting oracle on the planar height-two posets \(P_{t-1}\) for integers \(t=2,3,\ldots,L+2\). There are \(L+1\) distinct queries. At each such point recover exactly

\[
 P(t)=Q(t)(t-1)^m\,\frac{\mathrm{LE}(P_{t-1})}{(n+mt)!}
\]

using rational arithmetic and the known vertex count (1). The denominator \(Q(t)\) never vanishes at these positive points. Rational polynomial interpolation then recovers the unique degree-at-most-\(L\) polynomial \(P\) from those samples.

Every queried poset has \(N_{t-1}=n+mt\le n+m(L+2)\) vertices, polynomial in the source size, and explicit planar height-two cover graph. The factorial and the oracle integer each have \(O(N_{t-1}\log N_{t-1})\) bits. The product \(Q(t)\) at the query point contains at most \(L\) factors plus harmless constants bounded by \(O(n+m(L+2))\), so its bit length is polynomial as well. The factor \((t-1)^m\) is a polynomial-bit integer. Standard exact Lagrange interpolation now uses polynomially many operations on rational numbers of polynomial bit complexity: for example all sample values have polynomial-bit numerator/denominator, and Lagrange coefficients use products of at most \(L\) differences of sample abscissas (each bounded by \(L\)) and sums of products of the given samples. A common product of all sample denominators and Lagrange denominators therefore has polynomially many bits, since there are polynomially many samples and each denominator has polynomial length. The computed coefficient numerators satisfy the corresponding polynomial bit bound. This justifies the arithmetic model explicitly, rather than relying on a unit-cost oracle.

Finally compute the limit in (10) exactly from

\[
 (1+3t)^h P(t)/Q(t)
\]

at the rational point \(t=-1/3\). For example substitute \(t=(s-1)/3\), expand numerator and denominator as rational polynomials in \(s\), identify their first nonzero coefficients and their orders of vanishing, and take the limit as \(s\to0\). Degrees and coefficient bit lengths remain polynomial under this affine substitution by elementary binomial expansion. The proof of (10) guarantees the numerator order is not smaller than the denominator order; if greater, the limit is zero, and if equal it is the ratio of the leading nonzero coefficients. An identically zero numerator gives zero directly. Divide by the known integer \(3^m\), also polynomial-bit.

This procedure computes the exact #Pl-X3C count by a polynomial-time Turing reduction using only planar height-two posets. Together with #P membership, this proves the theorem.

## 6. Scope and antecedents

The use of a negative pole and its exact-cover prefix filtering is adapted from Arenas–Schild–Subercaseaux, actual v2 §4 Propositions 4.2–4.3 and Theorem 4.4; §8 explicitly discusses why their repeated element copies fail to preserve planarity. We credit that interpolation framework, and do not claim novelty for height-two #LE hardness without planarity (classically Dittmer–Pak, *Counting Linear Extensions of Restricted Posets*, Electron. J. Combin. 27(4) (2020), P4.48), ordinary order-polytope volume, or polynomial interpolation. Our new gadget is attached by one edge to every element, maintains height two, and yields the difference of two powers in (3). The mixed-subset pole extraction (6)–(10) proves its exact validity and the planar hardness.

A simpler height-three planar gadget can also realize literal repeated-copy amplification: one middle \(y_u\) above its incident set vertices, with \(q-1\) private upper leaves above \(y_u\), gives \(\int_{M_u}^1(1-y)^{q-1}dy=w_u^q/q\). But this leaves height two. The present two-layer gadget and its mixed-amplification proof overcome that extra-layer cost; the height-three consequence is already dominated by the theorem.

Prior search: actual arXiv2606.29157v2 latest November 4, 2026 retains the planar question in §8. Igor Pak, *Linear extension numbers of posets of height two*, Hexagon 2612.13580v1 (December 2026), §5.1, explicitly derives the repeated-copy rational formula from ASS; its subsequent sections concern range, divisibility and connectivity, not the planar complexity resolution. Dittmer–Pak general height-two hardness, Felsner–Manneville N-free and other restricted-poset hardness, and general counting complexity precede this work as credited; none is asserted new. Focused broad searches for planar cover graph height-two exact #LE, planar incidence amplification, author/source ID, and raw own/WRS/AIRR exact-title or scope checks did not locate this planar answer. Independent current and mathematical gate requested.

We claim only exact counting under polynomial-time Turing reductions. We do not claim parsimonious hardness, a bounded-maximum-degree result, an N-free result, hardness under planarity of the Hasse diagram in the stronger upward-drawing sense, or a resolution of the source's other planar counting problems.
