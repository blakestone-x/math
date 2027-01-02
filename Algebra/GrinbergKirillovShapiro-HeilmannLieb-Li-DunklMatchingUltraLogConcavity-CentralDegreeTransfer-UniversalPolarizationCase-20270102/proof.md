# Ultra-log-concavity and equivariant log-concavity in centrally controlled matching Specht degrees

January 2, 2027. Short companion to the independently audited cactus/block and two-row Kronecker results; pending final parent publication pins and independent review.

## 1. The exact source conjectures and the degreewise result

Let \(G\) be any finite simple graph on \(n\) vertices, with \(c(G)\) connected components including isolated vertices and matching number \(\nu=\nu(G)\). Work in characteristic zero. Following Grinberg–Kirillov–Shapiro [GKS], put
\[
P_k(G)=\operatorname{span}\left\{\prod_{ab\in M}(x_a-x_b):M\text{ a }k\text{-matching of }G\right\},\quad
h_k=\dim P_k(G),\quad r=n-c(G).
\]
Their Theorem 3.2 identifies \(h_k\) with the Hilbert function of the Dunkl matching algebra, and their Section 6 gives \(h_0=1,h_1=r\). Let \(m_k\) be the ordinary number of \(k\)-matchings. We call a degree **independent** if its matching products are linearly independent, so \(h_k=m_k\), and **saturated** if \(P_k(G)=P_k(K_n)\).

The actual source [GKS], arXiv:2609.34260v3, §6, asks:
- Conjecture 6.2: \(h_k/\binom rk\) is log-concave, \(0\le k\le\nu\).
- Conjecture 6.3: for \(1\le i\le j<\nu\), there is an \(\operatorname{Aut}(G)\)-equivariant injection
\[
P_{i-1}(G)\otimes P_{j+1}(G)\ \longrightarrow\ P_i(G)\otimes P_j(G). \tag{1}
\]

We prove the following two degreewise tests, beyond the complete-graph/forest result from the two-row Kronecker companion [KR].

**Theorem 1.** For every graph \(G\), the numerical inequality of Conjecture 6.2 holds at \(k=1\) whenever relevant. It also holds at every interior degree \(k\) (that is, \(1\le k<\nu\)) which is either saturated or independent, regardless of the properties of its two neighboring degrees. In particular Conjectures 6.1 and 6.2 hold on every graph in either of these classes:
1. Every interior degree \(k\ge2\) is saturated or independent.
2. Every connected component belongs to class 1.

These classes include all forests, all connected graphs saturated in every matching degree (in particular complete multipartite graphs with at least one edge), all pure cycles, all connected unicyclic graphs whose cycle deletion is edgeless, and arbitrary disjoint unions of these examples, with isolated vertices permitted.

**Theorem 2.** For every graph \(G\), (1) holds in the entire \(i=1\) column. For \(i\ge2\) it holds whenever both central degrees \(i,j\) are independent, with no independence requirement on the outer degrees \(i-1,j+1\). The separate saturated-central case was proved in [KR] and remains valid. Therefore Conjecture 6.3 holds in full for all forests, all pure cycles, all connected unicyclic graphs whose cycle deletion is edgeless, and every graph saturated in every feasible matching degree. More generally for cactus graphs, (1) holds at any \(i\le j\) with
\[
\nu(G-V(C))<i-1\quad\text{for every simple cycle }C, \tag{2}
\]
as well as the unrestricted \(i=1\) result and the prior saturated-central case. We do not claim arbitrary cactus log-concavity outside these tests, arbitrary mixing of one saturated and one independent central degree in (1), or an all-automorphism statement for arbitrary disjoint unions of the nonforest families.

The only needed new ingredients are the degreewise comparisons and the polarization/splitting arguments, while the classical Heilmann–Lieb matching theorem, Newton's inequalities, finite-order Liggett convolution, the GKS complete graph formula, and the already-audited signed matching and cactus relation results are fully imported.

## 2. Universal bounds and Newton comparison for independent degrees

Always \(r\ge\nu\): each component of order \(n_s\) has at most \(\lfloor n_s/2\rfloor\) matching edges, and \(\lfloor n_s/2\rfloor\le n_s-1\) for \(n_s\ge1\), including equality zero when \(n_s=1\). Summing gives the claim. All positive matching degrees through \(\nu\) have \(h_k>0\), because a matching of size \(k\) supplies a nonzero polynomial. Matching count bounds \(h_k\le m_k\) follow by spanning.

If \(\nu\le1\), the conjectured inequalities have no interior degrees, so assume \(\nu\ge2\). At \(k=1\) the original authors' square-zero vertex generator bound \(h_2\le\binom r2\) is sufficient: \(h_0=1\), \(h_1=r\), so normalization gives \(1^2\ge h_2/\binom r2\). The bound is itself the immediate consequence of the stated graded quotient by \(r\) square-zero incidence generators in [GKS, §6], and not claimed new here.

For an arbitrary graph, the Heilmann–Lieb theorem [HL] gives negative real roots for
\[
M_G(t)=\sum_{k=0}^{\nu}m_k t^k .
\]
One can see this formulation from their real-rooted matching polynomial \(x^n M_G(-x^{-2})\); its nonzero roots are real, so every root of the degree-\(\nu\) polynomial \(M_G\) is negative real. Newton's inequalities then give log-concavity of \(m_k/\binom{\nu}k\). We need the order \(r\), not necessarily \(\nu\), but
\[
\frac{m_k}{\binom rk}=
\frac{m_k}{\binom{\nu}k}\,\frac{\binom{\nu}k}{\binom rk}
\quad(0\le k\le\nu).
\]
The last factor is log-concave: its ratio at \(k+1\) to its value at \(k\) is \((\nu-k)/(r-k)\), nonincreasing for \(0\le k<\nu\) since \(r\ge\nu\). The pointwise product of two positive log-concave sequences is log-concave, by multiplying their three-term inequalities. Thus the ordinary matching numbers satisfy the ultra-log-concavity inequality of order \(r\), irrespective of the cycle structure of \(G\).

At a central independent degree \(k\), \(h_k=m_k\). Hence the normalized three-term comparison gives
\[
\left(\frac{h_k}{\binom rk}\right)^2
=\left(\frac{m_k}{\binom rk}\right)^2
\ge\frac{m_{k-1}m_{k+1}}{\binom r{k-1}\binom r{k+1}}
\ge\frac{h_{k-1}h_{k+1}}{\binom r{k-1}\binom r{k+1}} .
\]
No matching-independence hypothesis on the neighboring degrees is needed. This proves the first nontrivial degreewise test.

## 3. The saturated central degree comparison

If a graph on \(n\) vertices is saturated in degree \(k\ge1\), it is \(k\)-connected by [GKS] Proposition 5.4, hence connected and \(r=n-1\). (Equivalently connectedness already follows from the simple componentwise coefficient obstruction.) For all degrees up to \(\lfloor n/2\rfloor\), [GKS] Theorem 4.1 gives
\[
h_k(G)\le b_{n,k}:=\dim P_k(K_n)
  =\binom nk-\binom n{k-1}.
\]
Define \(\binom n{-1}=0\). Over the admissible range,
\[
\frac{b_{n,k}}{\binom{n-1}k}
   =\frac{n(n-2k+1)}{(n-k)(n-k+1)}. \tag{3}
\]
This normalized Catalan-triangle sequence is log-concave, as follows directly from its positive real interpolation. For \(n\ge3\), set
\[
F(x)=\log n+\log(n-2x+1)-\log(n-x)-\log(n-x+1)
\quad(0\le x\le n/2).
\]
Then
\[
F''(x)=-\frac4{(n-2x+1)^2}
    +\frac1{(n-x)^2}+\frac1{(n-x+1)^2}<0.
\]
To see the strict sign uniformly, \((n-2x+1)/(n-x)\) is decreasing on the interval, because its derivative is \((1-n)/(n-x)^2\). Its value is at most \((n+1)/n\le4/3<\sqrt2\). Hence \(4/(n-2x+1)^2>2/(n-x)^2\), whereas the sum of the other two terms is smaller than \(2/(n-x)^2\). The cases \(n\le2\) have no interior matching degree. Thus restriction to successive integer x proves the required log-concavity of (3).

If \(k\) is saturated, the central \(h_k=b_{n,k}\) and both neighbors are bounded above by their complete-graph \(b\) counterparts. Apply the exact same normalized comparison as in Section 2 with \(b_{n,k}\) in place of \(m_k\), and order \(r=n-1\). This proves the second degreewise test.

Combining the two tests and the universal \(k=1\) inequality gives the first global family of Theorem 1. Unnormalized log-concavity (Conjecture 6.1) follows since the positive binomial sequence \(\binom rk\) is itself log-concave.

To pass to disjoint unions, polynomial variables of different components are independent and matchings split. Hence \(H_G(t)=\sum_k h_k t^k\) is the product of the Hilbert polynomials of its components, and the ranks \(r\) add. The finite-order convolution theorem of Liggett [Lig], in the equivalent stated form [Gur, Theorem 1.1], says that convolution of ultra-log-concave sequences of orders \(r_1,r_2\) is ultra-log-concave of order \(r_1+r_2\). It allows nonnegative sequences with interval support and trailing zeros; our sequences have precisely that property. Isolated vertices contribute the constant polynomial one and rank zero, which can simply be omitted. Inductively the product polynomial satisfies precisely Conjecture 6.2 with the graph's total rank \(r\).

Forests have all degrees independent by [GKS] Proposition 5.16. Complete multipartite graphs are saturated in every feasible degree by [DM], a prior December 30 result. For a connected unicyclic graph with unique cycle \(C\) and edgeless \(G-V(C)\), the exact [GKS, Theorem 5.17] formula is \(H_G=M_G-t\). Thus every degree \(k\ge2\) is independent, and the numerical conjectures follow from the tests. Cycles are a special case. The two results also apply at individual degrees of arbitrary other graphs, without a complete classification of saturated or independent degrees. This completes Theorem 1.

## 4. Universal equivariant polarization

For every graph and any nonnegative integers \(a,b\), define a linear map
\[
\Pi_{a,b}:P_{a+b}(G)\longrightarrow P_a(G)\otimes P_b(G)
\]
by taking the bidegree-\((a,b)\) homogeneous component of \(f(X+Y)\), where \(X,Y\) are two independent copies of the vertex variable family and polynomial multiplication identifies the target tensor product with its space of separated-variable polynomials.

This is well-defined on the actual polynomial span, not on a chosen formal matching basis. Indeed for a matching product of size \(a+b\),
\[
\Pi_{a,b}(p_M)=\sum_{\substack{N\subseteq M\\|N|=a}}
p_N(X)p_{M\setminus N}(Y).
\]
Both smaller edge sets are matchings, so the map lands in the stated target; the definition by polynomial substitution automatically respects every linear relation among matching products. The map is equivariant for the simultaneous permutation of both variable families under \(\operatorname{Aut}(G)\).

On setting \(X=Y=x\), every one of the \(\binom{a+b}a\) terms becomes the original product \(p_M(x)\). By linearity diagonal restriction of \(\Pi_{a,b}(f)\) is \(\binom{a+b}a f(x)\). This scalar is nonzero in characteristic zero, so \(\Pi_{a,b}\) is injective. In particular take \(a=1,b=j\); since \(P_0(G)\) is the trivial representation, we obtain exactly (1) with \(i=1\) for every admissible \(j\) on every graph. This argument does not depend on any saturation, graph connectivity or absence of relations among matching products.

## 5. Independent central-degree equivariant transfer

Let \(W_k(G)\) be the signed matching-basis representation described in [KR]. Its canonical surjection onto \(P_k(G)\) sends an oriented matching-basis vector to its product. The sign twist of Li's explicit matching injection was verified in [KR]: every term of the image has the same uncolored edge multiset as its input, so the tensor orientation sign is identical for every such term. Thus the same map is an \(\operatorname{Aut}(G)\)-equivariant injection in characteristic zero
\[
W_{i-1}(G)\otimes W_{j+1}(G)\longrightarrow W_i(G)\otimes W_j(G).
\]
The theorem here is a quotient-aware transfer of that injection, not a claim that the map directly respects all original polynomial relations.

Since the finite group \(\operatorname{Aut}(G)\) acts in characteristic zero, Maschke's theorem gives equivariant splittings of the two outer surjections \(W_{i-1}(G)\twoheadrightarrow P_{i-1}(G)\) and \(W_{j+1}(G)\twoheadrightarrow P_{j+1}(G)\). Choose such equivariant right inverses. Their tensor product is injective, and composing with the signed matching injection gives an equivariant injection into \(W_i\otimes W_j\). If both central degrees are independent, each central surjection \(W_k\to P_k\) is an isomorphism (it is surjective and maps one matching basis to linearly independent products). Compose with these two isomorphisms to obtain (1). No assumption of independence at the outer degrees was made, and no descent-to-quotient assertion was used.

The same broad central-degree observation works for saturation by [KR]: use the all-size complete graph Specht equivariant injection and restrict its group to \(\operatorname{Aut}(G)\), then restrict its domain to the outer subspaces; both central spaces already equal the full complete-graph target.

For forests every degree is independent. For a unicyclic graph whose cycle deletion is edgeless the exact [GKS] unicyclic formula gives independence in every degree \(k\ge2\). Combining Section 4 (all \(i=1\)) and the independent central-degree criterion therefore proves the full Conjecture 6.3 for such a graph, including pure cycles. For a cactus graph, the independently audited exact relation theorem [CB] states that every formal matching-product relation is spanned by the cycle sum \(c_C u_N\) for matchings \(N\) of \(G-V(C)\). In degree \(k\) these relations are present exactly when \(\nu(G-V(C))\ge k-1\) for some cycle: each such generator is a nonzero linear combination of distinct formal matching basis elements, and if none exists the kernel is zero by the relation theorem. Consequently condition (2), with \(j\ge i\), implies both central degrees \(i,j\) independent, as claimed. For all-degree saturated graphs [KR] already proves the full conjecture. No additional claim for arbitrary graph classes or for tensor quotient maps is implied.

## 6. Sources and scope

[GKS] D. Grinberg, A. Kirillov, B. Shapiro, *Matching algebras and their Dunkl subalgebras*, [arXiv:2609.34260v3](https://arxiv.org/html/2609.34260v3), November 1, 2026, Section 6 Conjectures 6.1–6.3, Theorem 3.2, Theorem 4.1, Proposition 5.4, Proposition 5.16 and Theorem 5.17. Their exact bounds, matching-product duality, completed/pure-forest/unicyclic formulas and problem statements are mandatory antecedents.

[HL] O. J. Heilmann and E. H. Lieb, *Theory of monomer-dimer systems*, Comm. Math. Phys. 25 (1972), 190–232. Classical matching polynomial real-rootedness and Newton inequalities used above; no new matching number inequality claimed.

[Lig] T. M. Liggett, *Ultra logconcave sequences and negative dependence*, J. Combin. Theory Ser. A 79 (1997), 315–325, [DOI 10.1006/jcta.1997.2790](https://doi.org/10.1006/jcta.1997.2790). Finite-order convolution theorem cited, with the exact finite-order formulation also in [Gur].

[Gur] L. Gurvits, *A short proof, based on mixed volumes, of Liggett's theorem on the convolution of ultra-logconcave sequences*, Electron. J. Combin. 16 (2009), N5, Theorem 1.1, [primary PDF](https://www.kurims.kyoto-u.ac.jp/EMIS/journals/EJC/Volume_16/PDF/v16i1n5.pdf).

[Li] Shiyue Li, *Equivariant log-concavity of graph matchings*, Algebraic Combinatorics 6 (2023), 615–622, [DOI](https://doi.org/10.5802/alco.284). Existing unsigned linear map expressly credited, as is the signed extension in [KR].

[DM] *Sharp degree thresholds for matching Specht saturation*, December 30, 2026, [immutable manuscript](https://github.com/blakestone-x/math/blob/d34819febadaec6d49bb8e4d2d5f23af2a2acb67/Algebra/GrinbergKirillovShapiro-DunklMatchingSaturation-SharpOreMinimumDegree-AllCompleteMultipartite-20261230/manuscript.tex), prior complete multipartite result credited.

[CB] *Matching Specht spaces on cactus and block-decomposed graphs: exact cycle relations, Hilbert recurrences, and chordal saturation*, January 2, 2027. [Immutable independently audited parent](https://github.com/blakestone-x/math/blob/b713c917529b7d297992136da2e78d2459fe3b5d/Algebra/GrinbergKirillovShapiro-DunklMatching-CactusExactAllDegreeRelations-BlockTreeHilbertRecurrence-ChordalSaturation-20270102/proof.md).

[KR] *Strong equivariant log-concavity of two-row Specht modules: exact complete-graph multiplicities and the signed forest extension*, January 2, 2027. [Immutable independently audited parent](https://github.com/blakestone-x/math/blob/f3d26df4a8cf49e42ff061da213f16d717384ab0/Algebra/GrinbergKirillovShapiro-Rosas-Li-TwoRowKroneckerExactStrongEquivariantLogConcavity-AllCompleteGraphs-ForestSignedLift-20270102/proof.md).

The results are degreewise transfers and complete special graph-family resolutions of the stated conjectures. They do not assert general conjectural inequalities for all graphs, nor do they claim priority for the classical numeric matching, convolution, or signed matching machinery imported above. The universal polarization is the exact elementary \(i=1\) column regardless of any quotient relations. Focused current prior search of the named GKS graph-family/degree-specific ULC and polarization results returned only the original manuscript and classical antecedents. Root, prior, and comb independently reconstructed the complete argument (cold HARD receipts on January 2, 2027). Fresh raw WRS 14,045 and AIRR 5,383 broad GKS/matching-Dunkl scope and direct current focused searches found no matching theorem; the classical antecedents and two exact published parents are explicitly credited. The result is independently audited, not externally peer reviewed.
