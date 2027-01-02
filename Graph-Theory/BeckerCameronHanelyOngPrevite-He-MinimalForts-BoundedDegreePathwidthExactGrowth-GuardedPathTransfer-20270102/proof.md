# Minimal forts with bounded degree: an exact every-order growth rate above the cube root of three

Blake Stone — January 2, 2027

## Abstract

The previously reported solution by He (December 5, 2026, WRS-P003536) of Becker–Cameron–Hanely–Ong–Previte's minimal-fort growth conjecture uses an apex of growing degree and yields consecutive-order growth \(12^{1/6}>3^{1/3}\). We prove a genuinely bounded-degree version: there are connected simple graphs \(G_n\) on every sufficiently large integer order \(n\), with maximum degree at most 23 and pathwidth at most six, whose exact minimal-fort counts satisfy
\[
          f(G_n)=K\lambda^{n+1}(1+o(1)),\qquad
          \lim_{n\to\infty}f(G_{n+1})/f(G_n)=\lambda>3^{1/3},
\]
for explicit fixed algebraic \(\lambda<2\) and a positive fixed constant \(K\). The mechanism is a guarded path of bounded-degree roots with private branches. It gives an exact reduction from minimal forts to weighted maximal independent sets on the internal path, a \(3\times3\) primitive transfer matrix, and a block-product asymptotic. Three bounded root types give integer cost-preserving moves with rationally independent algebraic logarithms, proved by cubic irreducibility and field norms. These moves balance the count at every order, not merely powers along an arithmetic progression. A homogeneous construction also gives an exact exponential-growth base greater than \(12^{3/20}\) with maximum degree at most 20. Neither the original unrestricted conjecture nor He's apex cone formula is claimed as new.

## 1. Source and statement

A fort of a finite simple graph \(G\) is a nonempty vertex subset \(F\) such that no vertex outside \(F\) has exactly one neighbor in \(F\). It is minimal if no proper nonempty subset is a fort. Write \(f(G)\) for the number of minimal forts.

Becker, Cameron, Hanely, Ong and Previte [BCHOP, Conjecture 31, printed p.20] asked whether a family of graphs of consecutive orders \(n\) can satisfy \(3^{1/3}<\lim_{n\to\infty}f(G_{n+1})/f(G_n)<2\), after showing the earlier best observed windmill growth base \(3^{1/3}\). Nguyen Hoang Dat and Kenter [NK, Section 5.2, Question 1] restated this question in May 2026. However, a positive solution was already publicly reported by He on December 5, 2026 [He], WRS-P003536, whose full actual five-page PDF directly gives the apex branch formula, the exact \(K_{2,2,2}\) local numbers 12 and 11, and a logarithmic approximation construction achieving the consecutive-order growth \(12^{1/6}\). This is an explicit exact prior result, not merely a closely related heuristic. We acknowledge it prominently and do not re-claim Conjecture 31 itself. That construction consists of a common universal apex attached to a disjoint collection of fixed branches, so its maximum degree is \(n-1\), growing unboundedly. The present result gives a literal consecutive-order ratio above the cube root of three in a bounded-degree, bounded-pathwidth class, using a different exact weighted-chain count.

Define three positive integers
\[
             a_1=12^3=1728,\quad a_2=2\cdot12^3=3456,\quad
             a_3=3\cdot12^3=5184,
\]
and for any such \(a\) let \(\beta(a)\) be the unique real root greater than \(a\) of
\[
                        t(t-a)(t-1)=a^2.                     \tag{1}
\]
We shall prove \(a<\beta(a)<a+1\). Put \(\beta_i=\beta(a_i)\) and
\[
                  \lambda=(\beta_1\beta_2\beta_3)^{1/65}.     \tag{2}
\]

**Theorem A.** There is a family of connected finite simple graphs \(G_n\) on every sufficiently large integer order \(n\), maximum degree at most \(23\), and pathwidth at most \(6\), for which some constant \(K>0\) satisfies
\[
                    f(G_n)=K\lambda^{n+1}(1+o(1)).
                                                                    \tag{3}
\]
Here \(\lambda\) defined in (2) is an explicit algebraic number strictly between \(3^{1/3}\) and 2. In particular the limit of consecutive-order minimal-fort ratios is exactly \(\lambda\).

**Theorem B.** For every \(m\ge2\), a connected simple graph \(J_m\) of order \(20m-1\), maximum degree at most \(20\) and pathwidth at most \(6\) has the exact count
\[
              f(J_m)=33m+a_1^m
                     (1,1,0)\,
                     T(a_1^{-1})^{m-2}
                     \begin{pmatrix}1\\0\\1\end{pmatrix},
 \qquad
              T(b)=\begin{pmatrix}1&1&0\\0&b&b\\1&0&0\end{pmatrix}.
                                                                    \tag{4}
\]
Consequently the per-vertex growth base in this family is exactly \(\beta_1^{1/20}>12^{3/20}>3^{1/3}\). By adding at most nineteen vertices on a path attached at an outside guard, one obtains a connected maximum-degree-20, pathwidth-six graph of every sufficiently large order whose minimal-fort count has lower \(n\)-th-root limit at least \(12^{3/20}\). Theorem A additionally has the literal consecutive-order ratio limit and slightly greater maximum degree. We make no claim about the largest possible growth rate with bounded degree or in general.

## 2. The local branch counts (recalled prior)

For a graph \(B\) of minimum degree at least one, write \(d(B)\) for its number of inclusion-minimal dominating sets that contain no nonempty fort of \(B\). Recall that a dominating set meets the closed neighborhood of every vertex. For this use the minimality condition is the usual inclusion minimality, not minimum cardinality.

He [He] already proves the precise universal-apex branch composition identity involving \(d(B)\) and \(f(B)\), including the values for \(K_{2,2,2}\). We recall the small local numbers needed here and give their elementary verification, not a new claim about these branches:
\[
\begin{array}{c|rr}
B&d(B)&f(B)\\\hline
K_2&2&1\\
K_3&3&3\\
K_{2,2,2}&12&11.
\end{array}                                                       \tag{5}
\]
For a clique \(K_b\), \(b\ge2\), the minimal dominating sets are its singletons, none containing a fort. Its minimal forts are exactly its unordered pairs. For \(K_{2,2,2}\), the three independent parts have size two. Any pair with its vertices in two different parts dominates and each selected vertex has an external private neighbor: the unselected twin of the other selected vertex. A private neighbor \(w\notin D\) of \(v\in D\) means \(N(w)\cap D=\{v\}\). This proves inclusion-minimal domination and the absence of any nonempty fort subset: every nonempty subset retains some \(v\), whose private neighbor then sees exactly one selected neighbor. There are \(\binom32\,2^2=12\) such pairs. A singleton fails to dominate its twin; a same-part pair is a fort; any dominating set meeting at least two parts contains a dominating cross-part pair. These exhaust the fort-free minimal dominating sets.

A same-part pair is a minimal fort of \(K_{2,2,2}\). A minimal fort not of that form has at most one vertex per part, cannot be a singleton or a two-vertex cross-part pair (the latter has the private-neighbor obstruction), and is therefore a triple with one vertex from each part. Such a triple is a fort since every outside vertex sees its two selected neighbors in the other parts; every proper nonempty subset fails. Thus the local minimal forts are three same-part pairs and eight triples, giving 11. Again these local values were explicitly present in [He].

The new construction does not identify all these branches at a single apex. We will distribute a bounded number of branches among many roots, with a guard vertex enforcing the path interaction between neighboring roots.

## 3. Guarded path and exact counting identity

For \(m\ge1\) let the backbone \(P\) be the alternating path
\[
                   z_1,g_1,z_2,g_2,\ldots,g_{m-1},z_m .
\]
The \(z_j\) are roots; the \(g_j\) are guards. For each \(z_j\), take a finite nonempty collection of private disjoint branches \(B\) from (5), and join \(z_j\) to *every* vertex of those branches. There are no further edges. In particular each guard has exactly its two neighboring roots as neighbors, every branch has exactly one root, and the graph remains connected and simple.

Write \(a_j\) for the product of the \(d(B)\)'s of the branches of \(z_j\) and let \(L\) be the sum of \(f(B)\) over all branches of all roots. The following exact formula extends the local prior composition to this multi-root path:
\[
               f(G)=L+\sum_{F\in\mathcal F(P)}
                                       \prod_{z_j\in F}a_j. \tag{6}
\]

### Lemma 1 (classification of minimal forts on the guarded path).

The minimal forts of this graph are precisely of two types:

(i) a local minimal fort lying wholly in one private branch;

(ii) a minimal fort \(F_0\) of the ordinary backbone path \(P\), augmented at every selected root \(z_j\in F_0\) by an arbitrary fort-free minimal dominating set from each of its private branches, with all branches of unselected roots omitted.

Proof. Every nonempty fort in a private branch has size at least two, since that branch has minimum degree at least one. Such a fort remains a fort in the full graph: its root, which is outside, sees at least two selected vertices, and no other outside branch or backbone vertex has a neighbor in it. Conversely any proper nonempty subset of a local minimal fort either fails locally or, if it were a local fort, would contradict minimality there. Thus every local minimal fort is globally minimal.

Take a global minimal fort \(F\) not confined to a private branch. It must meet the backbone: otherwise each nonempty branch intersection is a local fort (its root unselected), hence yields a proper nonempty global fort subset. For any unselected root \(z_j\notin F\), its branch intersection must be empty for the same reason. Indeed without the root, any nonempty branch intersection satisfying the global fort condition is a local fort. Its size is at least two, so it is itself a global fort contained in \(F\) and not meeting the backbone, contrary to minimality.

For any selected root \(z_j\in F\), the portion in each of its branches must dominate that branch. Every outside vertex in that branch sees its selected root and therefore requires at least one selected neighbor within the branch. This portion must be an inclusion-minimal dominating set; otherwise deleting a suitable part of it while retaining the root and all other selected vertices leaves every outside branch vertex sufficiently adjacent, and does not change any condition at an outside backbone vertex. The portion cannot contain a local fort, since such a fort would be a nonempty proper global fort subset. Thus the permitted choices are counted by \(d(B)\) for every branch. Conversely such sets ensure that all outside branch vertices satisfy the fort condition.

Once unselected roots have no selected private vertices, an unselected root's selected neighbors in the full graph are exactly its selected guard neighbors in \(P\). Guards have only backbone neighbors. It follows that \(F_0=F\cap V(P)\) is a nonempty fort in \(P\). If it had a proper nonempty fort subset \(F'_0\), retain exactly the branches of those roots retained in \(F'_0\) and delete the other branches along with their roots. The resulting proper subset is a global fort because the backbone subset is a fort and the retained rooted branch portions all dominate. Therefore \(F_0\) must be a minimal fort of \(P\).

Conversely choose a minimal fort \(F_0\) of \(P\) and the branch sets specified in (ii). The resulting set is a fort by the preceding checks. Any nonempty fort subset cannot be confined to a branch, because the chosen branch sets were fort-free. More generally any branch portion remaining after its root is dropped would have to be a local fort contained in its original fort-free portion, impossible. Any root retained must retain its entire original local dominating set, by its inclusion minimality and the fort test at outside branch vertices. Thus every fort subset is determined by a nonempty fort subset of \(F_0\) retaining exactly the original branches at every retained root. By backbone minimality it equals \(F\). This proves type (ii) is globally minimal. The two classes are disjoint and exhaust all possibilities. Their counts give (6). \(\square\)

In particular (6) is an *exact total count*; it does not bound only a specially selected exponential family. The guards are actual vertices, not directed edges or weighted gadgets. Their role is to require the ordinary path fort condition on the backbone, while the private branches contribute independent multiplicative weights at retained roots.

## 4. Weighted minimal forts of the backbone path

For \(m=1\) the backbone is a singleton, its only minimal fort is that singleton, and (6) directly reads \(f(G)=L+a_1\), with \(a_1\) the single root's product of local choices.

For \(m\ge2\), every nonempty fort in the path \(P_{2m-1}\) contains both endpoints. Indeed if the left endpoint is omitted, take the first selected vertex along the path: its preceding omitted vertex sees exactly that one selected neighbor, contrary to the fort condition. The same argument applies to the right endpoint. Between selected endpoints there cannot be consecutive omitted vertices, since the first such run after a selected vertex would again have a vertex seeing exactly one. Conversely if the endpoints are selected and the omitted vertices are pairwise nonadjacent, each omitted vertex sees exactly two selected neighbors. Thus nonempty forts are precisely the complements of independent sets in the internal path \(P_{2m-3}\). They are minimal if and only if the omitted independent set is inclusion-maximal in the internal path. This also agrees with the classical path minimal-fort description of [BCHOP]; the weighted calculation below is new for our guarded root types.

Put \(b_j=1/a_j\). The backbone minimal-fort sum in (6) becomes
\[
                \left(\prod_{j=1}^m a_j\right)
                \sum_{\substack{I\text{ maximal independent}\\
                         I\subseteq V(P_{2m-3})}}
                         \prod_{z_j\in I}b_j .                \tag{7}
\]
The internal path in (7) begins and ends with a guard, and its vertices alternate guard of weight one and internal root of weight \(b_j\). The endpoints \(z_1,z_m\) are not available to \(I\), so their weights appear in the prefactor only.

For completeness, the weighted maximal-independent-set transfer has three states. Encode membership in \(I\) by 1 and omission by 0. An admissible binary string has no consecutive ones, and no nonmember with both neighboring positions also nonmembers (maximality). Equivalently interior strings have no consecutive ones or three consecutive zeros, and the first and last gaps of zeros have length at most one. For a partial string, record \(A\) if it ends in a one, \(B\) if it ends in a single zero following a one, and \(C\) if it ends in two zeros following a one. At the very first position, represent the possible initial zero by state \(C\), to disallow another initial zero but allow a following one. This special initialization suffices, because after the first one the states have their ordinary meaning.

Appending a position of membership weight \(w\) sends the column vector of weighted partial counts through
\[
                M(w)=\begin{pmatrix}0&w&w\\1&0&0\\0&1&0\end{pmatrix}.
\]
Indeed a one may follow either a single-zero or a double-zero state and multiplies by \(w\); a zero follows a one into state \(B\) or follows one trailing zero into state \(C\). No other transitions are allowed. At termination only states \(A,B\) are valid, ensuring no terminal double-zero gap. The first internal position is a guard of weight one, so its state vector is \(r=(1,0,1)^T\); the final acceptance row is \(\ell^T=(1,1,0)\). This initialization also handles a one-vertex internal path: only the selected one is accepted. Each remaining internal root of weight \(b_j\) is followed by a guard of weight one, and their combined transfer is
\[
                        M(1)M(b_j)=T(b_j)
                       =\begin{pmatrix}1&1&0\\0&b_j&b_j\\1&0&0\end{pmatrix}.
\]
Thus the exact weighted path sum in (7) is
\[
          \left(\prod_{j=1}^m a_j\right)
                    \ell^T T(b_{m-1})\cdots T(b_2)r.          \tag{8}
\]
An empty product of matrices is the identity. In particular at \(m=2\) this gives \(a_1a_2\), as both roots must be selected and the only minimal backbone fort omits the middle guard. This proves the formula across the edge cases, rather than appealing to an asymptotic recurrence alone.

## 5. Homogeneous roots and Perron eigenvalues

For \(b>0\), the nonnegative matrix \(T(b)\) is irreducible (its directed support links all three states) and primitive (it has a self-loop and is irreducible). By Perron–Frobenius its spectral radius \(\rho(b)\) is a simple positive eigenvalue, it has positive left and right eigenvectors, and if they are normalized to give a rank-one projector \(P(b)\), then
\[
                        \rho(b)^{-s}T(b)^s\ \longrightarrow\ P(b)
                                                                  \tag{9}
\]
entrywise as \(s\to\infty\). The characteristic equation is
\[
                         \rho(\rho-1)(\rho-b)=b.             \tag{10}
\]
In our cases \(b=1/a<1\), and (10) has a unique root greater than one (the function on the left is strictly increasing there, from zero to infinity). This is its Perron eigenvalue: it is a real eigenvalue and the spectral radius is at least one by the self-loop, with \(\rho=1\) impossible in (10). Multiplying (10) by \(a^3\) with \(\beta=a\rho\) gives (1).

We verify the algebraic and arithmetic facts needed for the log balancing. For any positive integer \(a\ge1\), the polynomial
\[
                         p_a(t)=t(t-a)(t-1)-a^2
\]
has exactly one real root. For \(t\le0\), \(t(t-a)(t-1)\le0\). For \(0<t<1\), that product equals \(t(a-t)(1-t)\le a/4<a^2\). For \(1\le t\le a\) (if this interval is nontrivial) the product is nonpositive. Above \(a\) the product increases strictly from zero to infinity. At \(a\), the polynomial value is \(-a^2\), while at \(a+1\) it is
\((a+1)\cdot1\cdot a-a^2=a>0\). Therefore
\[
                              a<\beta(a)<a+1.
\]
The monic integer cubic has no integer root because its sole real root lies strictly between consecutive integers. By the rational root theorem it is irreducible over \(\mathbb Q\). From its constant term \(-a^2\), the cubic field norm of \(\beta(a)\) is \(a^2\).

For the homogeneous type with three private \(K_{2,2,2}\) branches per root, the weight is \(a=12^3\), the local contribution in (6) is \(L=33m\), and the graph order is \(m+(m-1)+18m=20m-1\). Equations (6),(8) yield (4). The scalar \(\ell^TP(b)r\) is strictly positive, as all entries of \(P(b)\) are positive and the row and column are nonnegative nonzero. Thus (9) yields
\[
                              f(J_m)\sim C\,\beta_1^m
\]
with a fixed \(C=\rho(1/a_1)^{-2}\ell^TP(1/a_1)r>0\); the local linear term is negligible. It follows that the per-vertex root-growth is \(\beta_1^{1/20}>12^{3/20}\). The last quantity exceeds \(3^{1/3}\) exactly because \(4^9=262144>177147=3^{11}\).

All roots in this graph have degree at most \(18+2=20\), guards have degree two and private branch vertices degree five. A path decomposition of width six visits the roots in chain order and processes each private branch in its own bag consisting of the root and that branch's six vertices. Then it moves to the next root via bag \(\{z_j,g_j,z_{j+1}\}\). Every vertex's bags are consecutive and each edge appears in one bag. The same proof works with additional smaller private branches.

For arbitrary sufficiently large order \(n\), choose \(m\ge2\) maximal with \(20m-1\le n\) and append a path of fewer than twenty new vertices at a guard. For each root select one cross-part pair in every branch, retaining all roots and omitting all guards and padding vertices. There are \(12^{3m}\) such minimal forts in \(J_m\) by (6). Each remains a fort and minimal after padding: the outside guard still sees its two selected roots, new outside vertices see none, and no subset of the old selected set contains any new vertex. All prior outside-vertex violations for proper subsets remain. Thus the padded graph has at least \(12^{3m}\) minimal forts. The attached path can be processed in the decomposition immediately after its guard transition bag while retaining the two adjacent roots, using at most two extra path vertices per bag. This preserves width at most six, and the guard degree increases only to three. Hence the lower per-vertex liminf of these every-order bounded-degree graphs is at least \(12^{3/20}\), as asserted in Theorem B.

## 6. Three root types and positive block-product asymptotics

Use three types of root in the guarded graph:
\[
\begin{array}{c|lrrr}
\text{type}&\text{private branches}&
\text{local count per root}&a_i&\text{order cost }c_i\\\hline
1&3K_{2,2,2}&33&1728&20\\
2&3K_{2,2,2},K_2&34&3456&22\\
3&3K_{2,2,2},K_3&36&5184&23 .
\end{array}                                                       \tag{11}
\]
The order cost is the number of private vertices plus the root plus one guard; the eventual total subtracts one for the missing guard at the end of the path.

The roots will be in three contiguous blocks, first \(m_1\) of type 1, then \(m_2\) of type 2, then \(m_3\) of type 3, where all block lengths tend to infinity. The total order is
\[
                            n+1=20m_1+22m_2+23m_3.           \tag{12}
\]
Set \(b_i=1/a_i,\rho_i=\rho(b_i)\), so \(\beta_i=a_i\rho_i\), and use \(P_i=P(b_i)\) in (9). By (6),(8) the exact total is
\[
 f(G)=33m_1+34m_2+36m_3+
 a_1^{m_1}a_2^{m_2}a_3^{m_3}
                     \ell^T T(b_3)^{m_3-1}
                              T(b_2)^{m_2}
                              T(b_1)^{m_1-1} r.               \tag{13}
\]
This formula holds for all positive block lengths. The first root of the type 1 block and the last root of the type 3 block are endpoints of the backbone, so they are forced selected and omitted from the internal transfer product. Hence the exponents \(m_1-1\) and \(m_3-1\) are exact.

Apply (9) separately to the three long blocks, in this fixed order. Every projector \(P_i\) has strictly positive entries; their product and its contraction against \(\ell^T,r\) are strictly positive. Thus
\[
          f(G)
            =K\,\beta_1^{m_1}\beta_2^{m_2}\beta_3^{m_3}(1+o(1)),
 \qquad
          K=\rho_1^{-1}\rho_3^{-1}\ell^TP_3P_2P_1 r>0 .       \tag{14}
\]
The convergence in (14) holds along any choices of these block lengths tending to infinity, because each normalized power converges separately in a fixed finite-dimensional matrix space. In particular \(K\) depends on the three types and the fixed order of blocks, not on how their lengths vary. The additive local-only term in (13) is \(O(n)\) and negligible since all \(\beta_i>1\) and the graph order is linear in their block lengths. This establishes the exact positive multiplicative leading constant necessary for a consecutive-order ratio result, rather than merely an n-th-root estimate.

## 7. All-order logarithmic balancing using cubic field norms

Let \(N=n+1\). We want the right side of (14) asymptotic to \(K\lambda^N\) with \(\lambda\) given by (2), while satisfying (12) exactly.

First note that each individual \(\beta_i^{1/c_i}>3^{1/3}\). As \(\beta_i>a_i\), it suffices to check \(a_i^3>3^{c_i}\) for the three types. For type 1 this is \(2^{18}>3^{11}\), as above. For type 2 it is \(2^{21}>3^{13}\), or \(2097152>1594323\). For type 3 it is again \(2^{18}>3^{11}\). Since (2) is the geometric mean of the three per-cost bases with weights \(c_i/65\), it follows that \(\lambda>3^{1/3}\). It is also strictly less than two: each \(\beta_i<a_i+1<2^{c_i}\), so the same weighted mean is less than 2.

Choose preliminary integer counts \(m_i^{(0)}=\lfloor N/65\rfloor\) for each type. Their total cost is \(65\lfloor N/65\rfloor\), and the bounded residual \(s=N-65\lfloor N/65\rfloor\) lies in \(\{0,\ldots,64\}\). Subtract \(s\) from \(m_2^{(0)}\) and add \(s\) to \(m_3^{(0)}\). Since \(23-22=1\), this gives exact total cost \(N\); all counts remain positive for large \(N\) and satisfy \(m_i^{(0)}=N/65+O(1)\). By (2) the residual
\[
                       R_N=N\log\lambda
                                   -\sum_i m_i^{(0)}\log\beta_i
\]
is bounded independently of \(N\).

There are two independent integer cost-preserving moves
\[
                         u=(11,-10,0),\qquad
                         v=(23,0,-20),                         \tag{15}
\]
with zero dot product against the cost vector \(c=(20,22,23)\). Let their logarithmic product changes be \(L_u,L_v\), the dot products with \((\log\beta_1,\log\beta_2,\log\beta_3)\).

The crucial arithmetic assertion is that these two changes are rationally independent. Suppose to the contrary that integers \(p,q\), not both zero, have \(pL_u+qL_v=0\). Let \(e=pu+qv\in\mathbb Z^3\); it is nonzero because \(u,v\) are linearly independent, and \(c\cdot e=0\). Exponentiating gives
\[
                              \prod_{i=1}^3\beta_i^{e_i}=1.
\]
All \(\beta_i\) are positive real algebraic numbers of degree three, with the cubic norm \(a_i^2\) proved in Section 5. Take field norm in the common compositum \(K_0=\mathbb Q(\beta_1,\beta_2,\beta_3)\); no assumption that these three cubic fields are distinct or linearly disjoint is necessary. The norm of each \(\beta_i\) is \((a_i^2)^{[K_0:\mathbb Q]/3}\) by transitivity of norms. Hence
\[
                               \prod_i a_i^{e_i}=1
\]
since the \(a_i\) are positive and the common exponent is a nonzero integer. The prime exponents of \(a_1,a_2,a_3\) at 2 are \(6,7,6\) respectively, and at 3 they are \(3,3,4\). Unique factorization of rational numbers gives
\[
                 6e_1+7e_2+6e_3=0,\qquad
                 3e_1+3e_2+4e_3=0 .
\]
Together with the cost equation, the \(3\times3\) system has determinant
\[
                       \det\begin{pmatrix}
                        20&22&23\\6&7&6\\3&3&4
                       \end{pmatrix}=-1\ne0 .
\]
Thus \(e=0\), contradiction. The changes in (15) are indeed rationally independent.

Consequently their additive integer span is dense in \(\mathbb R\); one can prove this elementarily by finding arbitrarily small nonzero combinations via the pigeonhole principle for irrational fractional parts, then taking integer multiples of such small quantities. The approximation is uniform for bounded moving residuals: for each fixed \(\epsilon>0\), finitely many \(\epsilon\)-neighborhoods centered at integer combinations of \(L_u,L_v\) cover a fixed compact interval containing all \(R_N\). Hence some finite coefficient bound \(M_\epsilon\) suffices to approximate every \(R_N\) within \(\epsilon\). Looking for the best approximating integer combination with coefficients of absolute value at most \(\lfloor\sqrt N\rfloor\) therefore gives an approximation error \(o(1)\) as \(N\to\infty\). This finite exhaustive choice specifies one concrete family, with no algorithmic irrationality-measure requirement.

Apply the chosen moves to the preliminary counts. Their order cost stays exactly \(N\) and each final block length is \(N/65+O(\sqrt N)\), so every block grows to infinity with positive lengths. By construction
\[
                         \sum_i m_i\log\beta_i
                                 =N\log\lambda+o(1).
\]
Equation (14) now gives \(f(G_n)=K\lambda^{n+1}(1+o(1))\), with the *same* positive \(K\) for every order \(n\) since the block types and their ordering do not change. Dividing the formulas at \(n+1\) and \(n\) proves the literal consecutive ratio tends to \(\lambda\).

By (11), a type 3 root has 21 private neighbors and at most two guards, so the maximum degree is at most 23, independent of \(n\). Each branch is of order at most six; the sequential path decomposition described in Section 5 therefore has width at most six for all three types. The graphs are connected and simple. Any finitely many small orders may be filled arbitrarily without affecting the limiting assertion. This proves Theorem A.

The graph counts and the existence construction are deterministic and exact. No claim is made that the value (2) is extremal under the degree or pathwidth restriction. Nor is a rate matching He's \(12^{1/6}\) obtained at bounded degree. The new statement is the strict improvement over the clique-windmill \(3^{1/3}\) base in a class of uniformly bounded degree and pathwidth, with a true consecutive-order limit, not just a subsequence or a lower \(n\)-th-root exponent.

## 8. References and exact prior scope

[BCHOP] P. Becker, T. R. Cameron, D. Hanely, B. Ong and J. P. Previte, *On the number of minimal forts of a graph*, Graphs and Combinatorics 41 (2025), 25, DOI 10.1007/s00373-025-02891-z, arXiv:2404.05963, actual primary https://arxiv.org/pdf/2404.05963 . Corollaries 28–29 give the clique-windmill formula and per-vertex base \(3^{1/3}\), and Conjecture 31 at printed p.20 gives the literal consecutive-order question.

[NK] Nguyen Hoang Dat and Franklin H. J. Kenter, *On the Number of Zero Forcing Minimal Forts on Trees*, arXiv:2605.07298v1, May 8, 2026, actual primary https://arxiv.org/pdf/2605.07298 . Section 5.2 Question 1 restates BCHOP Conjecture 31; the same paragraph reports unsuccessful attempts to find a larger growth rate. Their independent tree theorem is not re-proved here.

[He] He, *Consecutive-order growth of minimal fort counts above the cube root of three*, WRS-P003536, December 5, 2026, actual primary five-page PDF https://worldresearchstate.com/research/papers/WRS-P003536/v/1/paper.pdf . The complete paper was directly inspected by the independent prior-art reviewer. Its Theorem 1 gives the universal-apex product/sum formula, including \(d(K_{2,2,2})=12,f(K_{2,2,2})=11\), and Theorem 2 performs a rationally independent logarithmic smoothing to construct an all-order family with growth ratio \(12^{1/6}\). We discovered an overlapping cone argument independently, then discarded it entirely as an exact prior after finding this actual paper. Neither the cone calculation nor the all-order logarithmic smoothing by itself is a novelty claim. The new ingredients are the multi-root guarded-path classification, exact weighted path transfer and positive PF block-product analysis, irreducible-cubic norm argument specific to those transfer eigenvalues, and the uniformly bounded maximum degree and pathwidth. [He]'s actual construction is apex-only; it has no bounded-degree result and its universal vertex degree grows as \(n-1\).

Final peer/prior receipt: independent prior and discovery reviewers each reconstructed the entire 30,729-byte frozen mathematical draft and returned HARD. They checked the exact local-only versus backbone minimality classification, path-endpoint and maximal-independent-set equivalence, three-state initialization and transfer including the one-root and two-root boundary cases, exact homogeneous count, PF block-product common positive prefactor, sole cubic real root and irreducibility, compositum norms and determinant −1, every-order cost correction and dense log balancing, degree and pathwidth. Prior directly checked He WRS-P003536 full actual PDF, credited above; WRS 14,045/AIRR 5,312 fresh 02:50 UTC raw scan found no exact bounded-degree minimal-fort growth result; WRS-P003831 concerns unlabelled trees, and 2609.11754 gives exponential counts of all forts/compatible collections on bounded-degree graphs but not the present minimal-fort count or consecutive-order ratio. Root own broad Zero-Forcing paths were checked and concerned other fort structures, not this result. Exact V8 diagnostic `MinimalFortsGuardedPath-WeightedTransferAndNormDiagnostic-20270102.js` (1,316 bytes) independently matched 140 weighted-path minimal-fort counts by exhaustive backbone subsets versus integer-rescaled transfer, and checked the exact cubic brackets and determinant. The earlier `MinimalFortsConeWindmill-ExactBranchAndGuardDiagnostic-20270102.js` (1,702 bytes) separately passed 37 exact local cone counts and 196,584 nonempty proper-subfort tests on guarded witnesses. Director final mathematical receipt pending.

Final Director cold mathematical audit, January 2 2027: HARD for the integrated 32,256-byte version, independently reconstructing local-versus-backbone minimality, weighted path recurrence and endpoints, common positive Perron prefactor, irreducible cubic norms and determinant, dense log-balancing at each exact order, and degree and pathwidth bounds. The two other independent reviewers also returned HARD on the 30,729-byte mathematical core; subsequent changes were final source/diagnostic receipts only. He’s exact earlier unrestricted cone theorem is explicitly credited and not claimed anew.
