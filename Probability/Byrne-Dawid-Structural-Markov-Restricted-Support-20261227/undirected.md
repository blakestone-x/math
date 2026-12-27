# The restricted-support structural Markov conjecture: a four-graph obstruction and an exact linear criterion

Two independent internal mathematical/source audits passed, 27 December 2026. No external acceptance or first-negative-answer claim.

## 1. Exact source and prior distinction

S. Byrne and A. P. Dawid, *Structural Markov graph laws for Bayesian model uncertainty*, Annals of Statistics 43 (2015), 1647–1681, arXiv:1403.5689, https://arxiv.org/pdf/1403.5689. Definition 3.1 defines undirected structural Markov laws through conditional independence of two induced graphs given a decomposition. Definition 3.2 and Theorem 3.5 define and characterize structural meta Markov families through the graph product closure. Definition 3.6 (PDF physical page 15) explicitly defines the clique exponential family of laws **over** a subset F of the undirected decomposable graphs, with a normalizing constant and finite real parameter. Theorem 3.15 proves equivalence for full support. Its ensuing remark gives a weaker sufficient support requirement involving graphs complete on a clique and sparse elsewhere. Section 6.1 (PDF physical page 30) conjectures that the equivalence extends to structurally meta Markov subsets; it also asks about the analogous directed Markov-equivalence-class result. The present elementary example refutes the undirected restricted-support statement as formulated. No directed claim is made here.

Important direct prior: Ben-Chong Li, *Support condition for equivalent characterization of graph laws* (in Chinese), Scientia Sinica Mathematica 52 (2022), 467–474, DOI 10.1360/SCM-2020-0076, online 16 September 2020, https://files.sciengine.com/pdfs/1674-7216/A4791A37C2D94465A1D9696C8B380147.pdf. The abstract and introduction explicitly identify the Byrne–Dawid conjecture, and Examples 3.1 and 3.2 claim negative answers for undirected and directed families. The undirected example's stated argument is an implication from positivity on three graphs to positivity on a fourth outside their support, based on its clique/separator coordinate support. This does not test Definition 3.6 with the exponential law normalized over the given subset F: a graph outside F has probability zero by the restriction, independently of the finite parameter. In fact, a uniform law on any nonempty F belongs to the restricted clique exponential family (parameter zero). Li's subsequent theorem gives a stronger sufficient condition based on two closure operations, not the exact linear rank criterion below. We do not claim first negative answer; our point is to give an explicit within-support probability identity violated by a genuinely structural Markov law, under the source's literal restricted-family convention. We do not assert an accepted correction to Li's paper.

Related Green–Thomas, *A structural Markov property for decomposable graph laws that allows control of clique intersections* (2018) studies a weaker structural property and clique-separator factorization; not the restricted exponential question here. Initial searches of the public math repository for source ID 1403.5689 and Byrne–Dawid had no exact overlap at the pre-investigation checkpoint, and ordinary source/title/author searches revealed Li's direct prior above. Priority remains provisional.

## 2. Definitions

Let V be a finite labeled vertex set. A graph is decomposable if it is chordal. A covering pair (A,B) consists of subsets whose union is V. It is a decomposition of a graph G if C=A∩B is complete and separates A\B from B\A, equivalently no edge joins these two differences. The induced subgraphs determine G by union. Write F(A,B) for members of a support F admitting this decomposition.

A graph law with support F is structural Markov if, for every covering pair whose decomposition event has positive probability, its induced graphs on A and B are conditionally independent given that event. F is structurally meta Markov if for every covering pair the set of its realized pairs of induced subgraphs during the event is a Cartesian product (empty events are harmless). Equivalently F is closed under swapping the two induced pieces for any two members of F(A,B).

For every U⊆V write c_U(G)=1 when U induces a complete graph, 0 otherwise, including empty and singleton subsets. The source's clique vector t is an invertible linear Möbius transform of c, so a positive law on F is a member of the clique exponential family exactly when its log probability, as a function on F, is a linear combination of the coordinates c_U. The normalizing constant is absorbed by c_empty=1.

## 3. A four-graph counterexample

Use V={0,1,2,3}. The four edge sets and unnormalized positive weights are

| Graph | Edges | Weight |
|---|---|---:|
| G0 | 01,02 | 1 |
| G1 | 01,02,03 | 2 |
| H0 | 12,13,23 | 1 |
| H1 | 03,12,13,23 | 1 |

All four graphs are chordal: G0 and G1 are forests, H0 is a triangle plus isolated vertex, and H1 is a triangle with a pendant vertex. The law assigns respectively probabilities 1/5, 2/5, 1/5, 1/5, and zero to all other graphs.

### Structural Markov property for arbitrary weights on these four graphs

Take a covering pair (A,B). If one of A,B is V the assertion is immediate, because the other induced graph is complete on the decomposition event and hence deterministic. Otherwise A\B and B\A are both nonempty.

We claim no such proper covering pair can decompose both a G_i and an H_j. Their edge-set union contains all edges of K4 except possibly 03, so removal of zero or one vertex leaves a connected graph. A separator of size at most one cannot disconnect this union into the two nonempty differences. Also, to be complete in both graphs the separator C must be complete in their intersection graph. The common edge sets are empty except for G1 and H1, whose intersection consists of 03. Hence the only possible C with at least two vertices is {0,3}, in that last cross pair; deleting it leaves vertices 1,2 joined by edge 12. Again there is no separation into two nonempty differences. This proves the claim.

Consequently the decomposition event intersects F in at most one of the two pairs {G0,G1} and {H0,H1}. If at most one graph remains both induced graphs are deterministic. If both graphs of a pair remain, they differ only by edge 03. That edge cannot cross the differences, since the covering pair decomposes the graph with the edge, and cannot be contained in C, since C would not be complete in the graph without it. Therefore that edge belongs to exactly one of the induced subgraphs. The other induced subgraph is deterministic on the event. Conditional independence follows for **any** positive weights on these four graphs.

The same argument shows each event support of pairs of induced graphs is a Cartesian product: one of the factors is a singleton, or the event is empty. Thus F itself is structurally meta Markov.

### Failure of the exponential family on the given support, not just outside it

Adding 03 to G0 creates no complete subset of size at least three: G1 remains a star. Adding 03 to H0 likewise creates no new complete subset of size at least three: vertex 0 becomes a leaf. In both cases the change in the completeness vector is precisely the unit vector at subset {0,3}. Therefore

c(G1)+c(H0)=c(G0)+c(H1).

By invertible Möbius transformation the same equality holds for t. A restricted clique exponential law necessarily satisfies

p(G1)p(H0)=p(G0)p(H1).

For the weights displayed, the left side is 2/25 and the right side is 1/25. No finite real parameter can represent this law on its actual support. This proves the negative answer.

This is an obstruction among strictly positive probabilities on F, regardless of what probability is assigned to graphs outside F by any ambient convention. The same argument shows the precise family of exponential laws on these four graphs consists of the positive laws satisfying the displayed product identity: their statistic matrix has rank three (constant, pair indicator determined by presence of the triangle, and optional edge 03). In contrast the structural Markov family is the entire positive probability simplex on F.

## 4. Exact general support criterion

There is a simple finite linear characterization of the supports on which Theorem 3.15 really extends. This also separates support closure from the necessary extra linear condition.

For any nonempty F of chordal graphs, let C_F be the |F| by 2^{|V|} matrix whose row at G is c(G). For each covering pair and G,H sharing that decomposition, write a=G_A, b=G_B, a'=H_A, b'=H_B. If F is structurally meta Markov, their two crossed products a⊗b' and a'⊗b belong to F. Form the real row vector

r=e_{a⊗b}+e_{a'⊗b'}−e_{a⊗b'}−e_{a'⊗b},

where e_J denotes the unit coordinate at graph J. Let R_F be the matrix with these rows, ranging over all pairs and covering pairs. Repeated or zero rows may be omitted.

**Theorem.** A nonempty F supports a structural Markov law with support exactly F if and only if F is structurally meta Markov. For such an F, the following are equivalent:

1. Every structural Markov law with support F is in the restricted clique exponential family.
2. ker R_F = im C_F over the reals.
3. rank R_F + rank C_F = |F|.

Moreover the dimension of the positive structural Markov law family modulo normalization is |F|−rank R_F−1, and that of its restricted clique exponential subfamily is rank C_F−1.

Proof. Conditional independence forces Cartesian support at every decomposition event, so meta closure is necessary (as in source Theorem 3.6). Conversely the uniform law on a meta support has independent uniform induced pieces on each event, because the product gluing is injective and the event support is Cartesian. For a strictly positive law on F, put x_G=log p(G). On any given Cartesian event support, independence is equivalent to every multiplicative 2 by 2 minor of the positive weight array vanishing. Taking logarithms gives exactly R_F x=0. Sufficiency can also be seen by fixing one row and column and using the minors to recover each entry as a row factor times column factor; conditional normalization changes neither multiplicative identity.

For each complete subset U, its indicator on a graph admitting decomposition (A,B) equals the indicator in A plus the indicator in B minus the indicator in C (zero for subsets not contained in the respective piece). This is because no complete subset meets both differences, and C is complete. Hence each column of C_F is killed by every swap row, giving im C_F⊆ker R_F. The constant vector belongs to im C_F. The unrestricted real log-weight vectors x can be normalized as p(G)=exp(x_G)/sum_H exp(x_H) by subtracting a constant vector. Thus all structural laws are exponential exactly when ker R_F⊆im C_F; dimensions give the remaining equivalences and formulas. QED.

These conditions are exact rational matrix rank tests, with no probabilistic estimation. This is a linear-space reformulation of the source's product equation and clique vector rather than a claim of an efficient algorithm in a compact support representation. For the four-graph support above R_F=0 and rank C_F=3, hence rank deficit one. The missing constraint is exactly the one within-support relation exhibited in section 3.

## 5. Independent finite diagnostic

An accompanying short checker uses bitmasks in order 01,02,03,12,13,23. It enumerates all 81 ordered covering pairs on four vertices (each vertex lies on only the first side, only the second, or both), checks complete separators and absence of crossing edges, checks the Cartesian product of induced graph pairs, verifies the weights' multiplicative identities, and checks the failed complete-subset identity for every subset. The human proof above does not rely on computation. An additional exhaustive three-vertex diagnostic may be used as a sanity check, but no minimal-vertex claim is needed.

No alteration to the full-support theorem, ordered-DAG model or directed structural Markov notion is claimed.
