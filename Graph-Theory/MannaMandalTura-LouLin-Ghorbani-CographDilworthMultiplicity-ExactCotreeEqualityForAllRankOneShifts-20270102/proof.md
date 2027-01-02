# Exact cotree equality criteria for the Dilworth multiplicity bound of cographs

## Abstract

Ghorbani, Lou–Lin, and Li–Wang–Brunetti bounded the multiplicity of nontrivial adjacency, distance, and Seidel eigenvalues of a cograph by its Dilworth number. Manna–Mandal–Tura's November 2026 survey explicitly asks for a characterization of equality in the distance bound and an explicit infinite sharp family, noting a discrepancy in their numerical evaluation of the earlier sharp-family formula. We prove a single exact cotree classification of every equality case for arbitrary two-off-diagonal-value symmetric matrices on a cograph, including heterogeneous real diagonal potentials, away from the finite known diagonal-resonance set. Our preceding universal sensor theorem already establishes the corresponding general multiplicity inequality; we supply its equality classification. A node's shifted nullity and its all-ones response obey a rank-one projective update. Equality occurs at precisely specified unary resonance nodes or zero-update roots; branching nodes in such an equality cotree lose one null direction, reset the scalar response, and require equality at each nontrivial child. This yields a finite scalar if-and-only-if test on the canonical cotree, not a test involving computation of the full graph spectrum. In particular we give a two-parameter explicit family of connected cographs with every Dilworth number \(k\ge2\) attaining the distance multiplicity bound, with eigenvalue parameter \(a-2\) for any integer \(a\ge2\). The established individual and heterogeneous-potential multiplicity bounds and any earlier sharp examples are antecedents, not novelty claims.

## 1. Definitions and statements

For a nonempty finite simple graph \(G\), let \(A=A(G)\) denote its adjacency matrix and \(J\) the all-ones matrix of its order. The vicinal preorder is \(u\preceq v\) if \(N(u)\subseteq N[v]\), where the latter is closed. The Dilworth number \(\delta(G)\) is the maximum cardinality of a set of pairwise incomparable vertices, equivalently the minimum number of chains covering the graph, with the preorder's equivalence classes understood in the usual way. A cograph is a \(P_4\)-free graph, built by disjoint union and join from one-vertex graphs. Its canonical cotree labels internal nodes \(0\) (disjoint union) or \(1\) (join), alternately along internal edges, with at least two nonempty children at each internal node.

For real \(a,b\), arbitrary vertex potentials \(c_v\in\mathbb R\), and real level \(\lambda\), consider
\[
                 H=aA+bJ+\operatorname{diag}(c_v).
\]
Our exact own antecedent [U] already proves \(m_H(\lambda)\le \delta(G)\) and the stronger common-sensor injection whenever
\[
                  \lambda\notin\{c_v,c_v-a:v\in V(G)\}.       \tag{NR}
\]
Our new result classifies equality under precisely this nonresonance hypothesis. In the special case \(a=1,c_v=0,b=\eta\), write \(\xi=\lambda\); this is the real rank-one shift \(A+\eta J\), with the condition \(\xi\notin\{0,-1\}\). No restriction on \(b,\eta\) is needed.  The distance matrix of a connected cograph is \(D=2J-2I-A\), since its diameter is at most two. Consequently its eigenvalue \(\mu\ne-2,-1\) corresponds to \(\eta=-2,\xi=-2-\mu\); the two nullities agree. The Seidel matrix \(S=J-I-2A\) similarly corresponds to \(\eta=-1/2,\xi=-(1+\mu)/2\), with trivial values \(\mu=\pm1\), and adjacency corresponds to \(\eta=0,\xi=\mu\).

**Theorem 1.** For every cograph \(G\), every real \(a,b,c_v,\lambda\) satisfying (NR), the previously established bound
\[
                        \dim\ker(H-\lambda I)\le\delta(G)          \tag{1}
\]
has the following exact equality classification. There is an exact finite scalar recursion on its canonical cotree deciding equality, given in Theorem 3 below. At every nonzero-update internal equality node the local shifted kernel has a vector of nonzero coordinate sum. In particular, for connected \(G\) and \(D\), equality at a nontrivial eigenvalue can hold only at a bottom cotree node or at a root having exactly one internal child; all branching nodes encountered in the equality recursion are of the reset type specified below.

**Theorem 2 (explicit all-parameter sharp family for distance).** For integers \(a\ge2,k\ge2\), let
\[
 X_a= K_{a-1}\vee \overline K_{2a},\qquad
 G_{a,k}=K_{2(a-1)}\vee\left(\bigsqcup_{i=1}^k X_a\right).
                                                                    \tag{2}
\]
Then \(G_{a,k}\) is a connected cograph with
\[
 \delta(G_{a,k})=k,\qquad
 \dim\ker(D(G_{a,k})-(a-2)I)=k.                                    \tag{3}
\]
Thus it attains the nontrivial distance multiplicity bound for every \(k\) and infinitely many orders and eigenvalues. In particular \(a=2\) gives the allowed nontrivial distance eigenvalue zero; \(a\ge3\) give positive nonzero values. This family is distinct from the complete multipartite weak-sharpness example discussed in [MMT, Section 6.1]; we do not claim that the bound itself was never known to be sharp.

The original distance result [LL] bounds nontrivial distance multiplicities by \(\delta(G)\). [MMT, Theorem 6.4 and Section 14, Open Problem 14.2(ii)] restates it and explicitly requests a characterization of equality and an explicit infinite family. The survey remarks that some instances of the sharp family attributed to [LL] give multiplicity \(k-1\) rather than \(k\) in its numerical tests. Our classification does not rely on that claim or on diagnosing the old example. The familiar individual adjacency [Gh] and Seidel [LWB] results and our own stronger heterogeneous-potential sensor bound [U] are credited; the common recursion rederives the bound and supplies the new equality classification for exactly that nonresonant heterogeneous-potential family.

## 2. Dilworth number of the canonical cotree

For an internal node \(v\), let \(G_v\) be its induced cograph, and let \(I(v)\) denote its set of internal (non-leaf) children. Its width is
\[
                         \delta_v=\max\left(1,\sum_{u\in I(v)}\delta_u\right),
 \qquad\delta_v=1\ \text{for a leaf}.                               \tag{4}
\]
Here “internal child” means a non-singleton child of the canonical cotree, not an arbitrary non-singleton subset.

To prove this at a union node, each internal child is a connected graph on at least two vertices: its cotree label is join, and every child vertex has some neighbor in that graph. For vertices in two distinct such children, their open neighborhoods are nonempty and lie in disjoint components, so neither can lie in the other's closed neighborhood. Their antichains can therefore be freely combined, giving the sum of child widths, and any antichain meeting only nontrivial components has at most this sum. Singleton children are isolated vertices, comparable below every vertex since their open neighborhoods are empty. All isolated vertices are mutually comparable. An antichain including any singleton thus has cardinality at most one. Within a given child the vicinal preorder is unchanged by other components. This proves (4) for union.

At a join node the complement transforms it to a union node. The vicinal preorder reverses under complement: from \(N_{\bar G}(v)=V\setminus N_G[v]\) and \(N_{\bar G}[u]=V\setminus N_G(u)\), one has \(N_G(u)\subseteq N_G[v]\) if and only if \(N_{\bar G}(v)\subseteq N_{\bar G}[u]\). So \(\delta(\bar G)=\delta(G)\) and the same recurrence applies, since internal children become precisely nontrivial connected complement components, and singleton children become isolated. This proves (4) at join as well.

In particular an internal node with no internal child has width one; an internal node with exactly one internal child has the same width as that child. A node with at least two internal children has width their sum, at least two. Thus the non-leaf skeleton of the cotree has exactly \(\delta(G)\) terminal internal nodes. This observation will make our equality condition purely cotree-based.

## 3. Singular rank-one response: complete elementary update

Let \(M\) be any real symmetric matrix of positive dimension, and let \(e\) be its all-ones vector. Define
\[
 m=\dim\ker M,\qquad
 p=\begin{cases}1,&\exists x\in\ker M\text{ with }e^\top x\ne0,\\0,&\text{otherwise}.\end{cases}
\]
We call \(p=1\) active or a pole state. The invariant invisible nullity is
\[
 z=\dim(\ker M\cap e^\perp)=m-p.
\]
If \(p=0\), then \(e\) belongs to the range of \(M=(M^\top)\); define its finite scalar response
\[
 s=e^\top y,\qquad My=e.                                           \tag{5}
\]
This value is well-defined since two solutions differ by an element of \(\ker M\subseteq e^\perp\); equivalently it is \(e^\top M^\dagger e\). If \(p=1\) there is no solution and we use the formal pole symbol instead of a finite response.

For the orthogonal direct sum of finitely many child matrices with their respective all-ones vectors, their nullities add. The aggregate state is active iff at least one child is active. If it is inactive, the finite response is the sum of their finite responses, by solving separately in every child. If it is active, its invisible nullity is the sum of child nullities minus one, no matter how many children are active: the common sum functional on the direct-sum kernel is one nonzero scalar functional.

Now update \(M\) to \(\widehat M=M+\tau ee^\top\), where \(\tau\in\mathbb R\). For \(\tau=0\) there is no change. For \(\tau\ne0\) the following alternatives are exact.

* If \(p=1\), take \(u\in\ker M\) with \(e^\top u\ne0\). For any \(\widehat M x=0\), pairing with \(u\) gives \(\tau (u^\top e)(e^\top x)=0\), hence \(e^\top x=0\) and \(Mx=0\). The converse also holds, so the new kernel is exactly the old invisible kernel, dimension \(m-1\). It is inactive, and a solution of \(\widehat M y=e\) is \(u/(\tau e^\top u)\); its response is \(1/\tau\). This proves the reset independent of all old eigenvalues and multiplicities.

* If \(p=0\), choose \(My=e\) with \(e^\top y=s\). The equation \(\widehat M x=0\) gives \(M(x+\tau y(e^\top x))=0\). Since the old kernel is orthogonal to \(e\), necessarily \((1+\tau s)e^\top x=0\). If \(1+\tau s\ne0\), the new kernel is exactly the original one, still inactive; moreover \(\widehat M(y/(1+\tau s))=e\), so its response is \(s/(1+\tau s)\). If \(1+\tau s=0\), then \(s=-1/\tau\ne0\), and \(y\) itself is a new null vector with nonzero sum because \(\widehat M y=(1+\tau s)e=0\). Every new null vector belongs to \(\ker M+\mathbb R y\) by the same equation, and this sum is direct; hence its dimension is \(m+1\), active. There is no finite response in this case.

These rules are exact also when \(M\) has an invisible kernel or multiple active children in a preceding direct sum. They require neither a nonsingular inverse nor division by zero at a pole. Invisible nullity is unchanged by any rank-one update itself, although direct-sum aggregation introduces the stated single sum constraint. The complete update uses only integer nullities, the active/inactive flag, and one real scalar or formal pole per node.

## 4. Cotree recursion for all shifted eigenvalue multiplicities

First suppose \(a\ne0\). Divide \(H-\lambda I\) by \(a\), which does not change its kernel, and write \(d_v=(c_v-\lambda)/a,\ \eta=b/a\). Condition (NR) states exactly \(d_v\notin\{0,1\}\) at every vertex. In the rank-one adjacency-shift specialization \(d_v=-\xi\) is the same at every vertex.

At the root take incoming shift \(t_{\rm root}=\eta\); for any nonroot node \(v\) with parent \(w\), take \(t_v=-\alpha_w\), where \(\alpha_w\in\{0,1\}\) is the parent's cotree label. Consider
\[
                  M_v=A(G_v)+\operatorname{diag}(d_z:z\in V(G_v))+t_vJ .
\]
For a leaf \(z\) with nonroot parent its one diagonal entry is \(d_z+t_z\ne0\), by \(t_z=0\) or \(-1\) and (NR). Hence its state is nullity zero, inactive, finite response \(1/(d_z+t_z)\).

At an internal node \(v\), let \(\alpha_v\) be its own label. Its adjacency decomposes into its child adjacency blocks and all off-block entries \(\alpha_v\), so
\[
        M_v=\bigoplus_{u\text{ child of }v}
                      \big(A(G_u)+\operatorname{diag}(d_z:z\in V(G_u))-\alpha_vJ_u\big)
                    +(t_v+\alpha_v)J_v
             =\bigoplus_u M_u+\tau_v J_v,
 \qquad \tau_v=t_v+\alpha_v.                                      \tag{6}
\]
For all nonroot internal nodes \(\tau_v=\alpha_v-\alpha_{\rm parent}\in\{1,-1\}\) by alternation. The root's only possibly zero update is \(\tau_{\rm root}=\eta+\alpha_{\rm root}\). If \(v\) is a one-vertex root instead, its matrix is simply \((d_v+\eta)\), with nullity one iff \(d_v+\eta=0\).

Given child states, set \(P=\sum_u p_u\), \(m_0=\sum_u m_u\). For an internal node with \(\tau=\tau_v\ne0\), Section 3 and (6) give:
\[
\begin{array}{c|c|c|c}
\text{condition}&m_v&p_v&\text{finite response}\\\hline
P\ge1&m_0-1&0&1/\tau\\
P=0,\ 1+\tau s_0=0&m_0+1&1&\text{none}\\
P=0,\ 1+\tau s_0\ne0&m_0&0&s_0/(1+\tau s_0),
\end{array}                                                       \tag{7}
\]
where \(s_0=\sum_u s_u\) is used only when \(P=0\). If \(\tau=0\), the root state is the direct-sum state just described, with \(m_v=m_0\), active iff \(P\ge1\), and otherwise response \(s_0\). This explicit recursion computes the exact multiplicity of the queried level for every nonresonant input \(H\); no eigenspectrum of a child graph is required. Indeed the nullity recursion itself is valid even at resonance by initializing any zero diagonal leaf with \(m=p=1\) and no finite response, but the Dilworth equality criteria below are only asserted under (NR). The recurrence is given to establish the finer equality classification, not as a first-ever cograph spectral diagonalization algorithm.

Assume by induction that every nonroot internal child satisfies \(m_u\le\delta_u\), with equality implying \(p_u=1\). Leaves have zero nullity and are inactive. Write \(r=|I(v)|\) for the number of internal children.

When \(r=0\), (7) with \(m_0=P=0\) gives either \(m_v=1,p_v=1\), when \(1+\tau s_0=0\), or \(m_v=0,p_v=0\). Since \(\delta_v=1\) these satisfy the bound and equality property. When \(r\ge1\), put \(\delta_v=\sum_{u\in I(v)}\delta_u\) by (4). If \(P\ge1\), then \(m_v=\sum_u m_u-1\le\delta_v-1\). If \(P=0\), the induction equality property forces \(m_u\le\delta_u-1\) at every internal child. Hence \(m_0\le\delta_v-r\); (7) gives \(m_v\le\delta_v-r+1\le\delta_v\). Equality requires \(r=1\), the child to have deficit exactly one, and the scalar resonance \(1+\tau s_0=0\) adding an active pole. This verifies the bound and equality property at every internal nonzero-update node, including the root when its update is nonzero.

At a root with \(\tau=0\) the nullities simply sum. If there are no internal children they sum to zero, below width one. If there is at least one internal child, the sum is at most \(\delta_v=\sum\delta_u\), with equality iff every internal child attains its own width. A root consisting of a single leaf was handled separately. For the remaining case \(a=0\), condition (NR) says that \(\operatorname{diag}(c_v-\lambda)\) is invertible. Its rank-one update by \(bJ\) can have nullity at most one, with equality to one exactly when \(1+b\sum_{v}1/(c_v-\lambda)=0\), by the update calculation in Section 3. Thus equality to \(\delta(G)\) holds exactly when \(\delta(G)=1\) and this scalar equation holds. This proves the bound portion of Theorem 1 for every case.

## 5. Exact equality classification with only two recursive states

For fixed nonresonant \(a\ne0,b,c_v,\lambda\) with normalized \(d_v,\eta\) as above, the complete equality test can be stated without retaining all nullities. At an internal nonzero-update node define the following labels:

* \(E\): its shifted nullity equals its local Dilworth width and its kernel is active (\(m_v=\delta_v,p_v=1\)).
* \(B(s)\): its shifted nullity is exactly one less than its local width and is inactive, with finite response \(s\) (\(m_v=\delta_v-1,p_v=0\)).
* \(O\): all remaining possibilities, including a deficit-one but active state, and any larger deficits. No response need be stored for this state in the equality test.

Leaves with parent label \(\alpha\) contribute response \(1/(d_z-\alpha)\) and zero nullity; they are treated separately, not labeled \(B\). At an internal node with singleton-child set \(L(v)\) and own label \(\alpha\), their total scalar response is exactly
\[
                              L_v=\sum_{z\in L(v)}\frac{1}{d_z-\alpha}.
                                                                    \tag{8}
\]
Every denominator is nonzero by (NR). For a homogeneous rank-one shift this becomes \(L_v=|L(v)|/(-\xi-\alpha)\).

**Theorem 3 (if-and-only-if cotree resonance criterion).** For each internal nonzero-update node, use these rules bottom-up.

(i) If there are no internal children, label \(E\) exactly when \(1+\tau_v L_v=0\). Otherwise label \(B(L_v/(1+\tau_v L_v))\).

(ii) If there is at least one internal child and **all** internal children have label \(E\), label the node \(B(1/\tau_v)\).

(iii) If there is exactly one internal child and its label is \(B(s)\), put \(s_0=s+L_v\). Label \(E\) when \(1+\tau_v s_0=0\); otherwise label \(B(s_0/(1+\tau_v s_0))\).

(iv) In every other case label \(O\).

For a nonzero-update internal root, the graph attains the multiplicity bound exactly when the root receives \(E\). At a zero-update internal root, equality holds exactly when it has at least one internal child and every internal child is labeled \(E\). For a singleton root equality holds exactly when \(d_v+\eta=0\). The case \(a=0\) is covered by the elementary scalar rule at the end of Section 4.

Proof. For (i) apply (7) to its leaves, whose nullities vanish and whose responses sum to (8); the two resulting states are exactly those listed. For (ii) the active children make \(P\ge1\), while their nullities add to \(\delta_v\), giving the reset \(B(1/\tau_v)\) by (7). For (iii), the inactive single internal child's nullity is \(\delta_v-1\), its finite response plus those of the singleton children is exactly \(s_0\), and (7) yields the two displayed outcomes.

Conversely at a node with internal children, an \(E\) state requires the nonzero-update equality argument from Section 4: \(P=0\), exactly one internal child of deficit one (therefore inactive), and scalar resonance. This is exactly (iii). A \(B\) state with at least one active child instead requires by the first row of (7) that \(\sum_u m_u=\delta_v\), so every internal child is \(E\) by the inductive equality property, giving exactly (ii). For a \(B\) state with no active children, the output is inactive and thus nonresonant by the last row of (7); since every internal child has deficit at least one, to have exactly one total deficit there must be precisely one internal child, with deficit one and inactive, again (iii). These exhaust the possibilities; all other configurations are \(O\), which cannot create an \(E\) or \(B\) state of a higher node except through one of the already-exhaustive cases. The root statements follow from the equality property in Section 4 and the direct sum rule for its possibly zero update. This proves both necessity and sufficiency.

For the connected distance case, the root label is \(1\), \(\eta=-2\), \(\tau=-1\), so (i)–(iv) alone apply. At a bottom internal node the active test simplifies to the explicit rational scalar \(1+\tau l/(-\alpha-\xi)=0\). Along a unary spine in the non-leaf skeleton, a finite response is updated by the Möbius expression of (iii) with the known singleton contribution. At every branching internal node, any successful equality recursion must pass through (ii), a reset node, and all nontrivial subchildren must attain their respective \(E\) tests. In particular a distance-equality root with \(\delta(G)\ge2\) has exactly one internal child. These structural conditions are not merely necessary: the listed finite scalar resonance tests supply the exact sufficient conditions at every level.

Thus the result explicitly characterizes every pair \((G,\mu)\) with a nontrivial distance eigenvalue of multiplicity exactly \(\delta(G)\): form its canonical cotree, put \(\xi=-2-\mu\), and apply the finite tuples and scalar formulas above, using \(E\) at the connected root. The same statement works for Seidel and adjacency with their respective affine parameter changes and root rule. The same rules also give a new complete equality test for every nonresonant heterogeneous diagonal input (NR) in the earlier universal sensor theorem [U]. This is a recursive cotree characterization rather than a new claimed closed finite list of isomorphism types. In particular it can be used on arbitrary algebraic input \(\mu\) without computing any full matrix spectrum.

In the homogeneous rank-one case \(d_z=-\xi\), one may also decide whether a graph of width at least two possesses some equality eigenvalue, rather than testing a specified value, using a finite candidate set from a proper threshold subtree, without requiring the full graph's spectrum. In its non-leaf cotree skeleton choose a deepest branching node \(w\); because \(\delta\ge2\) such a node exists. Every successful root equality recursion labels every internal descendant \(E\) or \(B\): this follows immediately from the root criteria and (i)–(iii), all of which require every internal child to be one of those two states. Any nonroot branching node cannot be \(E\), so it must satisfy (ii); in particular each of its internal children is \(E\). The same holds if \(w\) is the zero-update root, whose criterion explicitly requires all such children \(E\). If \(w\) is a nonzero-update root, equality is impossible because it branches. Choose any internal child \(u\) of \(w\). Its skeleton has no branching nodes by deepest choice, so \(G_u\) is a threshold graph: this follows directly by building its consecutive unary levels of isolated or dominating singleton children from the bottom clique or independent set. A successful equality value \(\xi\) is necessarily a root of the monic characteristic polynomial of the shifted threshold matrix \(A(G_u)-\alpha_w J\), by the \(E\) condition at \(u\). This gives a finite list of real algebraic candidates (excluding \(0,-1\)); apply (i)–(iv) and the root rule to each. Conversely every accepted candidate attains equality. At width one, the whole cotree is a unary skeleton and the same scalar tests apply directly to any eigenvalue candidate; we need no stronger characterization there. The candidate method for \(\delta\ge2\) invokes no spectrum of the full original graph.

## 6. Verification of the explicit sharp family

Let \(a,k\) satisfy Theorem 2, and put \(t=2(a-1)\). The split graph \(X=X_a\) is threshold: take \(2a\) isolated vertices then \(a-1\) dominating vertices. It is connected and has no isolated vertices. Its width is one, since its independent vertices are mutually duplicate and all clique vertices are mutually coduplicate, with every independent vertex below every clique vertex in the vicinal preorder. For the union of \(k\) copies, any two vertices in distinct copies are incomparable under the vicinal preorder, because each has a nonempty private neighborhood and their components are disjoint. Joining the universal clique \(K_t\) retains these within-union comparabilities and incomparabilities: its vertices are added to every former open and closed neighborhood identically; the universally adjacent clique vertices are comparable above every vertex and with one another. Thus the resulting connected graph has width exactly \(k\). It is a cograph by the union/join closure.

On each \(X\), define the vector \(x\) by the constant value 1 on its clique of \(a-1\) vertices and the constant value \(-(a-1)/a\) on its \(2a\) independent vertices. For a clique vertex the adjacency sum is
\[
 (a-2)+2a\big(-(a-1)/a\big)= -a,
\]
and for an independent vertex it is \(a-1=(-a)(-(a-1)/a)\). Hence \(A(X)x=-a x\). Its coordinate sum is \(S=-(a-1)\ne0\).

On \(G_{a,k}\), assign the vector \(u_i x\) on each copy \(i\) of \(X\), and a constant coordinate \(b\) on every vertex of the universal clique. For a vertex inside copy \(i\), the distance matrix block within the copy is \(2J-2I-A(X)\), and the distance to every vertex in a different copy is two, while that to each universal clique vertex is one. Thus its full distance image is
\[
            (a-2)u_i x+\big(2S\sum_{j=1}^k u_j+t b\big)\mathbf1 .
\]
For a universal clique vertex, distance to each vertex outside the clique is one, and to every other clique member is one. Its image is therefore
\[
                              (t-1)b+S\sum_{j=1}^k u_j.
\]
Requiring the eigenvalue \(\mu=a-2\) amounts to the two equations
\[
 2S\sum_j u_j+t b=0,\qquad
 (t-1-(a-2))b+S\sum_j u_j=0 .
\]
They are exactly the same constraint up to a factor of two, since \(t=2(a-1)\). The first is a nonzero linear functional on the \(k+1\) real parameters \((u_1,\ldots,u_k,b)\); the vectors on the disjoint vertex classes depend injectively on these parameters. Its kernel produces a \(k\)-dimensional subspace of distance eigenvectors at \(\mu=a-2\). Since \(\mu\ne-1,-2\), Theorem 1 (or the prior Lou–Lin bound) gives multiplicity at most \(\delta(G)=k\); equality follows. The graph order is \(2(a-1)+k(3a-1)\), unbounded independently in either parameter. This proves (3) without computational checks or any assumption about earlier examples.

## 7. Sources and scope

[MMT] Pallabi Manna, Santanu Mandal and Fernando C. Tura, *The Spectral Theory of Cographs: A Survey, Organized by Graph Matrix*, arXiv:2611.06981v1, November 4, 2026, actual primary https://arxiv.org/html/2611.06981v1 . Section 6.1 Theorem 6.4 restates the Lou–Lin multiplicity bound, and its Examples and sharpness paragraph reports the tested \(k-1\) multiplicities for the earlier family. Section 14, Open Problem 14.2(ii) explicitly requests characterization of equality and an explicit infinite family. We answer that part in Theorems 2–3. The literal nontrivial exclusion is \(\mu\ne-1,-2\), so zero is allowed. We do not claim the first use of cotree diagonalizations.

[LL] Zhenzhen Lou and Huiqiu Lin, *Distance eigenvalues of a cograph and their multiplicities*, Linear Algebra and its Applications (2021), actual primary publisher https://www.sciencedirect.com/science/article/pii/S002437952030389X . Its abstract explicitly gives the Dilworth bound and gap. We credit the full bound and their preceding claimed infinite sharp-family result; our family (2) is an independent direct construction, and our principal contribution beyond that family is the full equality characterization.

[Gh] Ebrahim Ghorbani, *Cographs: Eigenvalues and Dilworth Number*, arXiv:1803.00246v2, https://arxiv.org/html/1803.00246v2 , Section 3, the adjacency bound and sharpness, and Definition of vicinal preorder \(N(u)\subseteq N[v]\). The adjacency case of (1) is explicitly prior.

[LWB] Lei Li, Jianfeng Wang and Maurizio Brunetti, *Seidel matrices, Dilworth number and an eigenvalue-free interval for cographs*, Linear Algebra and its Applications 698 (2024), 56–72, DOI 10.1016/j.laa.2024.05.022, actual author PDF https://iris.unina.it/retrieve/d9e78694-73ef-40e6-a302-89d080b1eadc/Seidel_Dilworth_Brunetti_LAA.pdf . Their Seidel multiplicity bound and sharpness, and their structural exclusions for disjoint unions of threshold graphs, are credited. We make no first claim for the Seidel bound or for the existence of Seidel equality examples.

[U] Blake Stone, *Dilworth multiplicity and a universal observation set for arbitrary diagonal potentials on cographs*, December 28, 2026, immutable repository file https://raw.githubusercontent.com/blakestone-x/math/82f52b38b06c9bed4d325ceb333d8816b20f5006/Graph-Theory/Ghorbani-Cographs-Universal-Sensors-Heterogeneous-Diagonal-Potentials-20261228/Proof.md . Section 2 proves the bound (1) under (NR), in the much stronger form of injectivity on one universal coordinate-sensor set depending only on \(G\), and a further exceptional-vertex deletion bound. This exact own antecedent was read in full. No claim of first all-real rank-one-shift or heterogeneous-potential Dilworth inequality is made here; the new theorem specifies **when equality holds** in its nonresonant case, rather than producing another sensor bound. The connected sharp variable-potential examples in its companion are distinct from the ordinary unweighted distance family (2).

The general rank-one update itself is elementary linear algebra, as proved in Section 3; the new mechanism is the invariant invisible nullity, active-pole reset and width-deficit-one response, which give complete cotree equality rules for all real shifts and heterogeneous potentials in the nonresonant parameter range. No equality claim is made about the excluded resonant parameters, including \(\xi=0,-1\) in the homogeneous special case, or about spectral reconstruction of arbitrary graphs from their spectra. Independent cold mathematical audits by the director, comb worker and prior worker reconstructed the full heterogeneous-potential classification, including (NR), singular rank-one response, zero-update root, width induction, E/B/O rules, finite candidate criterion and the exact ordinary-distance family; all returned HARD with no gap. The exact own stronger inequality and connected variable-potential sharpness were directly checked at immutable 82f52b38b06c9bed4d325ceb333d8816b20f5006 and are explicitly credited. The canonical own repository path gate at 7b5a7353619573a5eb26cb0b33e5a822d0d1a930 found no matching cograph equality-gap or Lou–Lin/Manna–Mandal manuscript. Fresh registry checks covered 14,045 WRS and 5,316 AIRR works under broad cograph spectral/multiplicity aliases, with adjacent ordinary signless multiplicity, eccentricity reconstruction and creation-sequence spectral exclusion results but no matching rank-one E/B cotree equality classification. Current direct primary searches identified the antecedents [LL], [Gh], [LWB], and the actual open wording in [MMT]. These are scoped checks, not exhaustive priority claims.

Exact diagnostic: accompanying `CographDilworthEquality-ExactCotreeRationalDiagnostic-20270102.js` (4,831 bytes) uses integer-scaled rational data on randomly generated canonical cotrees, deterministic seed, and exact integer row elimination. It compares the scalar recursion and E/B/O decisions against the direct matrix nullity, the active flag via adjoining a row of ones, and finite responses via consistency of the bordered linear system. It passes 3,840 nonresonant cases with orders 2–17, including 11 exact equality states; 3,840 additional resonant cases check exact nullity and active flags without applying the nonresonant width bound. It separately verifies 20 instances of the explicit ordinary-distance family (2), for a=2–5 and k=2–6. The diagnostic is supplementary, not a premise of the symbolic proof.
