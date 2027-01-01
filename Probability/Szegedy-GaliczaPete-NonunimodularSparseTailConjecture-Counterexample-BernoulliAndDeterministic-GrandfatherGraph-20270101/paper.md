# Sparse tails on nonunimodular graphs: a binary exponentially finitary counterexample to Szegedy's conjecture

Blake Stone — January 1, 2027

## Abstract

The published formulation of Szegedy's sparse-tail conjecture (Galicza–Pete, Conjecture 8.12) asserts both Bernoulli and deterministic sparse-tail triviality for every factor of iid on every infinite transitive graph. We disprove both assertions in that unrestricted graph class. On the standard simple undirected grandfather graph, an automorphism-invariant binary factor of iid with exponentially decaying coding radius encodes a nontrivial iid hidden spin at each vertex. Every fixed positive-density Bernoulli observation, however small its density, determines the entirety of the hidden iid spin field almost surely. For any specified vertex, the same hidden spin is exactly determined by every member of a nested sequence of deterministic sets whose pairwise distances tend to infinity. A four-symbol version makes the reconstructable spin a one-site observable. The mechanism is the intrinsic parent map's exponentially increasing descendant multiplicities, allowing a weak copy signal to be repeated by enough distant independent branches. This is compatible with the companion positive information-packing theorem on transitive graphs admitting finite Benjamini–Schramm approximations, since the grandfather graph admits none. The example isolates a necessary qualification to the unrestricted conjecture and leaves the corresponding deterministic question on unimodular graphs open.

## 1. Exact source question and theorem

Let \(G=(V,E)\) be an infinite locally finite transitive graph and \(X=(X_v:v\in V)\) a finite-alphabet factor of iid, equivariant under the full graph automorphism group. For a real square-integrable nonconstant statistic \(f(X)\), the clue of a deterministic set \(U\subseteq V\) is
\[
 \operatorname{clue}(f\mid U)
 =\frac{\operatorname{Var}(\mathbb E[f(X)\mid (X_v:v\in U)])}
 {\operatorname{Var}(f(X))}.
\]
Thus clue one means exact almost-sure determination from the observed coordinates. In Galicza–Pete [GP, Definitions 1.5 and 1.6], a function is Bernoulli sparse reconstructable if for every fixed \(\epsilon>0\) its clue from the independent Bernoulli(\(\epsilon\)) subset is one almost surely. It is deterministic sparse-tail measurable if there are decreasing deterministic vertex sets \(U_1\supseteq U_2\supseteq\cdots\) whose minimum pairwise distances tend to infinity and whose clues are all one.

The actual published [GP, Conjecture 8.12] is expressed for any FIID measure on any transitive infinite graph; its statement does not restrict the graph to Cayley, unimodular, or sofic graphs. The graph class in [GP, §2] is transitive (allowing edge labels and general finite approximations), while the positive prior [GP, Proposition 4.2] is explicitly only for amenable Cayley graphs and Bernoulli reconstruction. We address the literal published unrestricted graph statement. We do not attribute the nonunimodular scope to any different unpublished formulation of Szegedy's original question.

**Theorem 1.** For each integer \(b\ge2\), there is a simple, connected, undirected, locally finite transitive graph \(G_b\), the grandfather graph obtained from the \((b+1)\)-regular tree, and a binary automorphism-equivariant finitary factor of iid \(X\) with the following properties.

1. Its coding radius \(R\) has an exponential tail. In particular \(R\) has all finite moments.
2. There is a measurable field \(S=(S_v:v\in V)\), a factor of \(X\), whose coordinates are independent uniform signs. For every fixed \(0<\epsilon\le1\), with probability one over an independent Bernoulli(\(\epsilon\)) subset \(U\), every coordinate of \(S\) has clue one from \(U\) under the law of \(X\). In particular any nonconstant \(f(X)=S_o\) is Bernoulli sparse reconstructable.
3. For every specified vertex \(o\) there are deterministic decreasing sets \(W_m(o)\subseteq V\), determined by the graph and fixed choices of descendants, with \(\inf\{d_G(v,w):v\ne w,\ v,w\in W_m(o)\}\to\infty\), such that \(S_o\) has clue one from \(W_m(o)\) for every \(m\).
4. There is also a four-symbol FIID \(\widetilde X\) on the same graph satisfying the same coding-radius bound and both reconstruction conclusions, with \(S_o\) a function of \(\widetilde X_o\) alone.

The binary law has full support on every finite set of vertices. No degeneracy or continuous output is used. The reconstructable statistic is one fixed nonconstant Boolean function on the infinite configuration space, not a sequence of observables that changes with the mask density.

## 2. Intrinsic nonunimodular graph geometry

Begin with the infinite \((b+1)\)-regular tree \(T\) and distinguish an end \(\xi\). Every vertex \(v\) has a unique neighbor \(P(v)\) on its ray to \(\xi\), called its parent, and precisely \(b\) children. For \(k\ge0\), write \(P^k(v)\) for the \(k\)-fold parent, with \(P^0(v)=v\).

The grandfather graph \(G_b\) has the same vertices, and includes every tree edge and, additionally, the undirected edge joining \(v\) to \(P^2(v)\). This classical transitive graph is described explicitly in [FT, §2.3 and §3], where it is shown that the four kinds of familial relation can be read from the unlabelled graph. For clarity we give that elementary verification.

A vertex \(o\) has neighbors consisting of its parent \(p\), grandparent \(g\), \(b\) children \(c_i\), and \(b^2\) grandchildren \(d_{ij}\) (child \(j\) of \(c_i\)). The induced graph on these neighbors has exactly the edges \(gp\), \(pc_i\), and \(c_i d_{ij}\). Indeed all graph edges are ancestor relations of tree lengths one or two, and the listed edges account for every such relation among these vertices. In this induced graph, the vertices of degree \(b+1>1\) are exactly \(p,c_1,\ldots,c_b\). They induce a star with the unique center \(p\), since \(b\ge2\). Thus the parent of \(o\) is identifiable intrinsically from its unlabelled graph ball of radius one. As \(o\) is arbitrary, every automorphism of \(G_b\) preserves the map \(P\).

Conversely each automorphism of the tree preserving the distinguished end preserves \(P\), hence preserves \(G_b\). This subgroup is transitive: for any two vertices, match their parent rays level by level and identify the corresponding side branches as rooted regular trees, including their descendant branches. These isomorphisms piece together to a tree automorphism sending the first vertex to the second and preserving the distinguished end. Consequently \(G_b\) is vertex-transitive and its parent map is equivariant under the full automorphism group, without any external marking of the end in the factor. The degree is \(b^2+b+2\). Because graph edges join tree vertices at distance at most two,
\[
                  \tfrac12 d_T(x,y)\le d_G(x,y)\le d_T(x,y).       \tag{1}
\]
For vertices in a single ancestor chain the lower bound is attained with ceiling, by successive grandparent steps and, if necessary, one parent step.

The standard mass-transport obstruction to unimodularity is already present: each vertex sends one unit of mass to its parent and receives \(b\) units, and this transport is automorphism-invariant. We can also verify directly that no finite unmarked graph sequence has Benjamini–Schramm limit \(G_b\) with uniform roots. Suppose such a sequence exists. At every vertex of a finite graph whose radius-one ball matches that of \(G_b\), use the intrinsic star criterion to assign its single parent; at other vertices assign no parent. The total number of assigned parent arrows is at most the number of vertices. Every vertex whose radius-two ball matches \(G_b\) receives the parent arrows of its \(b\) true children, since each child's radius-one ball is entirely contained in the given radius-two ball. The fraction of such good vertices would tend to one in a Benjamini–Schramm approximation. Counting arrows gives \(b(1-o(1))|V|\le |V|\), impossible for \(b\ge2\). This also shows concretely why the finite information-packing theorem in [S] does not apply.

## 3. An exponentially finitary binary code

At each vertex \(v\), give the factor two independent labels \(S_v,L_v\), where \(S_v\) is a uniform sign, \(L_v\) takes nonnegative integer values, and all these pairs are independent and identically distributed over vertices. Such a pair can of course be sampled from one uniform iid label; a countable iid label space is also sufficient.

Use the lacunary parameters
\[
 h_0=0,\qquad h_j=8\cdot 2^j\quad(j\ge1),
 \qquad
 p_j=2^{-2^j}\quad(j\ge1),\qquad
 p_0=1-\sum_{j\ge1}p_j .
                                                               \tag{2}
\]
The sum is less than one (indeed \(p_{j+1}=p_j^2\) and \(p_1=1/4\)), so \(p_0>0\). Let \(L_v=h_j\) with probability \(p_j\) for \(j\ge0\). Define the output at \(v\) by
\[
                            X_v=S_{P^{L_v}(v)}.                  \tag{3}
\]
This is a binary FIID, equivariant because the labels are iid and \(P\) is intrinsic. It is finitary: the local label at \(v\) selects a finite distance and only the hidden sign at that ancestor is read besides the selecting label. For label-space coding radius on the fixed graph, the ball of radius \(R_v=\lceil L_v/2\rceil\) contains both required vertices by (1). Equivalently one may use the slightly larger radius \(L_v+1\) when insisting on deriving the parent steps from the entire rooted ball at coding time. Either radius has an exponential tail. More precisely, for the first choice,
\[
 \Pr(R_v>r)
 =\sum_{h_j>2r}p_j\le 2\cdot 2^{-r/4},\qquad r\ge0,             \tag{4}
\]
where choosing the first index with \(h_j>2r\) and using successive squaring bounds the tail by twice its first term. In particular every power moment of \(R_v\) is finite.

There is a related but important distinction: this does not give finite expected *ball volume*. Except when \(L_v=0\), changing the independent sign at \(P^{L_v}(v)\) while retaining the label at \(v\) changes \(X_v\). Hence the minimal radius determining the output from labels in the ball is at least \(\lceil L_v/2\rceil\). More formally, conditional on any ball not containing the selected ancestor, the latter sign remains a fair independent sign. The number of descendants at depth \(2r\) is \(b^{2r}\), and each such vertex belongs to the graph ball of radius \(r\). For our radius,
\[
 \mathbb E |B_{R_v}(v)|
 \ \ge\ \sum_{j\ge1}p_j b^{h_j}=\infty.                         \tag{5}
\]
Thus the robust expected-coding-volume hypothesis in [GP, Proposition 4.3] is not satisfied; that prior tail-triviality result is fully compatible with our example. Counting labels actually read (at most two) is different from counting all vertices in the required metric ball.

For any finite \(F\subset V\), the event \(L_v=0\) for each \(v\in F\) has positive probability \(p_0^{|F|}\); on that event \(X_v=S_v\) are independent fair signs there. This proves full finite-dimensional support.

A possible local-observable version is simply
\[
                              \widetilde X_v=(S_v,X_v).          \tag{6}
\]
It takes four symbols, is the same finitary equivariant code, and has the same radius bound. All decoders below use only the second output component, so recover the first component at remote centers with exactly the same observation sets.

## 4. Exponentially many independent branches carry the copy signal

Fix a vertex \(o\). Its descendant level of depth \(h\) is
\[
                         D_h(o)=\{v:P^h(v)=o\},
\]
of size \(b^h\). Let \(g_j=h_j-h_{j-1}\). At level \(h_j\), partition the vertices according to their ancestor at depth \(g_j\) below \(o\). There are \(N_j=b^{g_j}\) such prefixes, each with precisely \(b^{h_{j-1}}\) descendants at depth \(h_j\). Select once and for all one representative from each prefix, obtaining a set \(A_j(o)\) of size \(N_j\). These choices can be arbitrary and deterministic; their equivariance is not required, because a sparse observation set in Definition 1.6 is an arbitrary deterministic vertex subset. The factor (3) remains equivariant. For Bernoulli observations the random mask itself is still invariant and independent of the labels.

Condition on the sigma-field of ancestor signs
\[
                  \mathcal A_o=\sigma(S_{P^t(o)}:t=0,1,\ldots).
\]
For a representative \(v\in A_j(o)\), if \(L_v<h_j\), then \(L_v\le h_{j-1}\), so the selected ancestor \(P^{L_v}(v)\) lies in the entire descendant subtree rooted at its prefix at depth \(g_j\), including that prefix. This subtree does not include any vertex on the ancestor ray of \(o\), since \(g_j>0\). For different representatives, these prefix subtrees are disjoint.

If \(L_v=h_j\), the selected sign is \(S_o\). If \(L_v=h_k>h_j\), it is \(S_{P^{h_k-h_j}(o)}\), one of the signs already conditioned on. Therefore all output variables \(X_v\), \(v\in A_j(o)\), are conditionally independent given \(\mathcal A_o\): the random selecting labels are independent at each representative; the lower ancestor signs used by different representatives belong to disjoint subtrees; and the only potentially common higher signs have been fixed by the conditioning. Each output has the same conditional mean,
\[
  m_j=\mathbb E[X_v\mid\mathcal A_o]
      =p_j S_o+\sum_{k>j}p_k S_{P^{h_k-h_j}(o)}.                \tag{7}
\]
The contributions from \(k<j\) are zero because the selected signs below \(o\) are independent centered spins, also independent of the selecting label. The sum from \(k>j\) is uniformly negligible compared to \(p_j\):
\[
  \frac{\sum_{k>j}p_k}{p_j}
  \le\frac{p_j}{1-p_j^2}\longrightarrow0.                     \tag{8}
\]
In fact \(p_{j+s}=p_j^{2^s}\), so the numerator is bounded by \(p_j^2/(1-p_j^2)\).

Now let \(M_v\) be independent Bernoulli(\(\epsilon\)) variables for any fixed \(0<\epsilon\le1\), independent of every factor label. The observer knows the mask and the displayed \(X_v\) values on its retained vertices. In particular the statistic
\[
                 Z_j^{(\epsilon)}(o)
          =\frac1{\epsilon N_j}\sum_{v\in A_j(o)} M_v X_v        \tag{9}
\]
is measurable from these data. Taking \(\epsilon=1\) means there is no random masking within the representative set. The conditional means of \(M_vX_v\) are \(\epsilon m_j\), and their conditional variances are at most \(\epsilon\) because \(X_v^2=1\). Their conditional independence follows from that already proved and the independence of masks. Consequently
\[
 \mathbb E[Z_j^{(\epsilon)}(o)\mid\mathcal A_o]=m_j,\qquad
 \operatorname{Var}(Z_j^{(\epsilon)}(o)\mid\mathcal A_o)
       \le (\epsilon N_j)^{-1}.                              \tag{10}
\]
For \(j\ge2\), \(g_j=4\cdot2^j\), and since \(b\ge2\),
\[
                 N_j p_j^2\ge 2^{\,2\cdot2^j}.                \tag{11}
\]
Using conditional Chebyshev in (10), and then removing the conditioning, gives
\[
 \Pr\left(\left|Z_j^{(\epsilon)}(o)-m_j\right|>\tfrac14p_j\right)
             \le\frac{16}{\epsilon N_jp_j^2}.                 \tag{12}
\]
The sum over \(j\) is finite for every fixed positive \(\epsilon\). No independence between different levels \(j\) is asserted or needed. By (8), the sign of \(m_j\) is \(S_o\) and \(|m_j|\ge3p_j/4\) for all sufficiently large \(j\), uniformly in the ancestor spins. By the first Borel–Cantelli lemma, (12) gives the exact decoding relation
\[
                   \lim_{j\to\infty}\operatorname{sgn}
                       Z_j^{(\epsilon)}(o)=S_o
                   \quad\hbox{almost surely}.                 \tag{13}
\]
Any sign convention at zero may be used, since the signs are eventually strictly correct. The conclusion is for every fixed \(\epsilon>0\), however small. It is not an asymptotic statement in which \(\epsilon\) is required to be bounded below as \(j\) grows for a sequence of finite fields.

## 5. Bernoulli sparse reconstruction of a fixed Boolean statistic

First use (13) at \(\epsilon=1\). Define a measurable Boolean function \(f_o(x)\) of the entire binary configuration \(x\) by taking the eventual limit of the signs of its representative averages; if no such limit exists, define \(f_o(x)=1\). This convention is Borel on the configuration space indexed by the countable vertex set (a limit of measurable cylinder functions where that limit exists). By (13),
\[
                             f_o(X)=S_o\quad\hbox{a.s.}
\]
Thus the hidden sign is indeed an observable of \(X\), of mean zero and variance one. It is not merely a latent source variable outside the output sigma-field.

For each fixed \(0<\epsilon\le1\), equation (13) shows that the same \(f_o(X)\) is determined almost surely by the retained coordinates and their positions. As the mask is independent of the labels, Fubini implies that for almost every realized deterministic set \(U\) from the Bernoulli law, the equality
\[
 f_o(X)=\lim_j\operatorname{sgn}\left(
                      \sum_{v\in A_j(o)\cap U}X_v\right)
\]
holds almost surely under the original spin law. The normalization in (9) is positive so does not affect the sign. Hence the conditional variance from the observed set equals that of \(f_o\) itself; equivalently
\[
                 \operatorname{clue}(f_o\mid U)=1
                         \quad\hbox{for almost every }U.        \tag{14}
\]
This is exactly [GP, Definition 1.5]. The statistic \(f_o\) is independent of \(\epsilon\). The requirement is almost-sure clue one for each fixed \(\epsilon\); it does not require taking an intersection over uncountably many independent masks.

Since \(V\) is countable, we may choose representative sets for each \(o\) and take a probability-one intersection over all vertices. Then for every fixed \(\epsilon>0\), the thinned configuration determines the entire iid sign field \(S\) simultaneously almost surely. The field \(S\) is a factor of \(X\) in the usual equivariant measure-theoretic sense: its recovery maps using arbitrary representatives give the same hidden signs almost surely; for equivariance without arbitrary representative choices use the full descendant level \(D_{h_j}(o)\) instead. In the full level average, conditional on \(\mathcal A_o\), the group of representatives is replaced by the group of all descendants in the corresponding prefix subtree. These \(N_j\) groups are conditionally independent, each normalized group average has absolute value at most one when \(\epsilon=1\), and conditional mean \(m_j\). Their normalized mean therefore has conditional variance at most \(1/N_j\), so (11)–(13) prove the same recovery with full level averages. The full levels are intrinsic and satisfy \(gD_{h_j}(o)=D_{h_j}(go)\) for every graph automorphism \(g\). With the same default convention, the resulting recovery map is equivariant everywhere. For positive-density reconstruction the representative averages already suffice, and their almost-sure equality to the intrinsic decoded field is enough.

## 6. Deterministic increasingly separated reconstruction

For \(m\ge2\), put
\[
                         W_m(o)=\bigcup_{j\ge m}A_j(o).          \tag{15}
\]
The sets are deterministic and decreasing, and their intersection is empty because their minimum descendant depth goes to infinity. In particular they also satisfy the receding-set interpretation discussed by He [H3, Theorem 1(ii)] for the invariant cubic-tree matching, rather than exploiting a permanently observed singleton allowed by the literal wording of [GP, Definition 1.6]. Two distinct representatives at the same level \(h_j\) have distinct prefixes at depth \(g_j\). Their last common ancestor has depth at most \(g_j-1\) below \(o\), so their tree distance is at least
\[
                 2(h_j-g_j+1)=2(h_{j-1}+1).
\]
By (1) their graph distance is at least \(h_{j-1}+1\). Two vertices on different levels \(h_i<h_j\), both descendants of \(o\), have tree distance at least \(h_j-h_i\ge h_j-h_{j-1}=g_j\). Their graph distance is at least \(g_j/2=h_j/4\) for \(j\ge2\). Therefore
\[
 \inf_{\substack{v,w\in W_m(o)\\v\ne w}}d_G(v,w)
 \ \ge\ \min\{h_{m-1}+1,\ h_m/4\}
 \ \longrightarrow\infty.                                   \tag{16}
\]
In particular the separation is genuinely in the undirected grandfather graph metric, not merely the tree metric.

When \(X\) is observed on \(W_m(o)\), all unmasked averages \(Z_j^{(1)}(o)\) for \(j\ge m\) are visible. Their sign limit exists almost surely and is \(S_o=f_o(X)\), by (13). Removing finitely many terms of the sequence does not change its limit. Thus for every \(m\),
\[
                          \operatorname{clue}(f_o\mid W_m(o))=1.
                                                               \tag{17}
\]
This is exactly the decreasing-separation formulation [GP, Definition 1.6]. It is independent of the random-mask reconstruction assertion. Combining (14) and (17), each of the two versions of the unrestricted [GP, Conjecture 8.12] has a counterexample.

The construction works unchanged for the four-symbol factor (6); now the reconstruction target is the first component of the spin at \(o\). Both conclusions therefore admit a fixed one-site target if a four-symbol output is allowed, while the stronger alphabet restriction to binary still permits the same fixed global Boolean target.

## 7. Consequences and limits

The literal unrestricted conjecture fails due to the geometry of nonunimodular graph automorphisms rather than due to a failure of finite-volume approximation. Every finite graph with a uniformly chosen vertex satisfies the equality of total sent and received mass. The intrinsic parent orientation above violates equality of the outgoing and incoming multiplicities in the limit, forbidding any such approximate finite model.

Conversely the companion theorem [S] proves Bernoulli sparse-tail triviality quantitatively for every finite-alphabet FIID on every transitive graph admitting finite Benjamini–Schramm approximations, including infinite regular trees with their full unoriented automorphism groups, nonamenable sofic Cayley graphs, and all amenable Cayley graphs. It bounds the information obtainable about every fixed finite-valued local source observable by a constant times the expected Bernoulli reveal density, uniformly over how large an observation window is used. Its perfect-matching specialization independently recovers the prior matching-specific Bernoulli assertion of He [H3, Theorem 1(i)]; his theorem also proves the exact deterministic intersection for that particular matching law. These antecedents on the ordinary regular tree are distinct from the present nonunimodular counterexample. Thus its positive domain cannot simply be enlarged to all transitive graphs. The present graph deliberately differs from the ordinary regular tree with its full symmetry: an invariant parent map with \(b\) children is not present on the latter.

We do not prove that the failure occurs on all nonunimodular transitive graphs, that every unimodular transitive graph is sofic, or deterministic sparse-tail triviality for sofic graphs. In particular the deterministic part of the corresponding unimodular conjecture and the Bernoulli part for any non-Benjamini–Schramm-approximable unimodular graph remain outside the present results.

The signal construction also clarifies why exponential coding radius alone is not enough on a graph of exponential growth: a single very distant hidden sign can be transmitted by an enormous number of independent descendants, despite individual long-copy probabilities decreasing exponentially. Finite expected metric ball volume would prevent this particular mechanism (and [GP, Proposition 4.3] yields ordinary tail triviality under its robust variant). Our factor has finite radius moments but not finite expected ball volume.

## References and attribution

[GP] Pál Galicza and Gábor Pete, *Sparse reconstruction in spin systems II: Ising and other factor of IID measures*, Probability Theory and Related Fields 195 (2026), 1359–1454, open-access [DOI 10.1007/s00440-025-01395-4](https://link.springer.com/article/10.1007/s00440-025-01395-4); [arXiv:2406.09232](https://arxiv.org/abs/2406.09232). Actual Definitions 1.5–1.6, Section 4.2 Propositions 4.2–4.3, and Conjecture 8.12. The literal graph quantifier and both reconstruction notions were checked in the published text. The original conjecture is credited there to Balázs Szegedy [their reference 88]. Our negative answer is to that published unrestricted graph statement, and the positive sofic Bernoulli theorem is separate.

[FT] Joshua Frisch and Omer Tamuz, *Transitive graphs uniquely determined by their local structure*, [arXiv:1411.6534](https://arxiv.org/abs/1411.6534), actual §2.3 and §3, in particular their local description of the familial relations in the grandfather graph. The graph, transitivity, intrinsic orientation, and nonunimodularity are classical; these are not new graph constructions. We included the local star and finite-model counting proofs to make the factor equivariance and nonsofic qualification self-contained.

[S] Blake Stone, *Bernoulli sparse-tail triviality of factors of iid on every sofic transitive graph: a quantitative information-packing theorem*, January 1, 2027, companion manuscript, [immutable source](https://github.com/blakestone-x/math/blob/4e3fc91f8bc3c3f5d44bc0c9533611902e0a13d5/Probability/Szegedy-GaliczaPete-SparseTailConjecture-BernoulliHalf-AllSoficTransitiveGraphs-ExactInformationPacking-20270101/paper.md). This is the positive theorem in the complementary graph domain, not an input to the negative construction.

[H] Zixuan He, *Sparse reconstruction from regular finite-volume approximations of an exponentially finitary factor*, [WRS-P002039 v1](https://worldresearchstate.com/research/papers/WRS-P002039/v/1/paper.pdf). This preceding counterexample concerns [GP, Question 8.6] on finite regular approximations and varying global observables, not a fixed reconstructable function of one infinite factor. [WRS-P001757](https://worldresearchstate.com/research/papers/WRS-P001757/v/1/paper.pdf), [WRS-P002037](https://worldresearchstate.com/research/papers/WRS-P002037/v/1/paper.pdf), and [WRS-P002038](https://worldresearchstate.com/research/papers/WRS-P002038/v/1/paper.pdf) concern finite spin-field revealment, entropy, and spectral-gap questions respectively, and do not supply the present infinite nonunimodular counterexample.

[H2] Zixuan He, *Extremal bond-percolation thresholds on Bienaymé grandparent graphs at fixed offspring mean*, [WRS-P008262 v1](https://worldresearchstate.com/research/papers/WRS-P008262/v/1/paper.pdf). The actual abstract and model section concern annealed bond-percolation threshold optimization on rooted random grandparent graphs, not equivariant coding or sparse-tail reconstruction.

[H3] Zixuan He, *Sparse information, coding volume and finite approximations of the invariant tree matching*, [WRS-P002042 v1](https://worldresearchstate.com/research/papers/WRS-P002042/v/1/paper.pdf). Actual Theorem 1(i) proves Bernoulli sparse-tail triviality of the invariant cubic-tree matching; Theorem 1(ii) identifies the deterministic separated intersection as the field of the at most one permanently observed vertex, trivial when the observation sets recede. Theorem 2 proves a coding-radius lower bound at reciprocal sphere growth on every regular tree and Theorem 3 gives a finite connected cubic matching approximation admitting sparse reconstruction. No nonunimodular counterexample to Conjecture 8.12 is stated or proved. The broader matching-information prior search located this paper after the initial version and its exact matching scope is credited here.

Scoped priority checks on January 1, 2027: direct current semantic searches for Szegedy sparse-tail conjecture, nonunimodular FIID reconstruction, grandfather-graph factor of iid, and exact definitions/source found the cited primary antecedents but no matching construction. The complete raw WRS (14,045 entries) and AIRR (5,205 entries) catalogs were screened with broad nonunimodular, grandparent/grandfather, and sparse-reconstruction terms; relevant WRS papers were inspected and credited above, other hits concerned percolation, spanning forests, tree flows, or distinct finite-field questions. An untruncated direct own-repository category tree search (Probability 14,017 entries, Graph-Theory 4,602, Combinatorics 3,265, Mathematical-Physics 2,921, Information-Theory 237 and Dynamical-Systems 202) found no nonunimodular sparse-tail or grandfather-factor paper. The existing own December 25 sharp tree Ising finite-volume theorem concerns varying targets on exhaustions and is distinct. No exhaustive priority assertion is made. Two independent full cold mathematical reviews reconstructed the intrinsic orientation, conditional branch independence, coding-radius bounds, mask disintegration, equivariant decoding and deterministic separation. A third root cold review also independently checked the exact published source scope and all mathematical steps; no unresolved mathematical gap was identified.
