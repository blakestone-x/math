# Inverse Kostka coefficients with unary input: GapP hardness and C_=P-completeness of vanishing

Blake Stone — 31 December 2026

**Abstract.** We resolve both conjectures in §13.4(7) of Igor Pak's *What is a combinatorial interpretation?* Unary inverse Kostka coefficients are #P-hard; more strongly, they are GapP-complete under nonzero-factor product reductions. Their zero test is C_=P-complete under polynomial-time many-one reductions. The key new construction expresses every coefficient of the graph polynomial as one ordinary inverse Kostka coefficient up to a computable sign. Each graph edge is represented by a two-by-two Jacobi–Trudi block giving a difference of two symmetric pairs of homogeneous-function indices. Dummy rows force all unused columns and isolate these blocks. A signed permanent becomes one graph polynomial coefficient by replacing positive edges with length-two paths. All bounds are polynomial in the unary sizes of the resulting partitions. This settles the unrestricted cancellation problem, beyond a separate sign-controlled numerical matching reduction.

## 1. Exact source and statements

Igor Pak, *What is a combinatorial interpretation?*, in Open Problems in Algebraic Combinatorics, author manuscript dated December 20, 2022, https://math.ucla.edu/~pak/papers/Polemic4.pdf, §13.4(7), printed p.41, conjectures that the inverse Kostka coefficient with unary partition input is #P-hard and that its zero test is C_=P-complete. The author's live page https://math.ucla.edu/~pak/papers/research.htm lists many resolutions of §13.4, but not item (7) as of the search on December 31, 2026. Recent unary hardness results for ordinary Kostka and LR coefficients do not give the inverse result.

With the classical Kostka convention \(s_\lambda=\sum_\nu K_{\lambda\nu}m_\nu\) and \(h_\mu=\sum_\lambda K_{\lambda\mu}s_\lambda\), let
\[
k(\mu,\lambda)=[h_\mu]s_\lambda=(K^{-1})_{\mu\lambda}.
\]
This explicit coefficient notation avoids ambiguity between transposed conventions. Partitions are ordinary positive partitions of the same size.

**Theorem 1.** Computing \(k(\mu,\lambda)\) is GapP-hard under nonzero-factor product reductions, even for unary partitions, and is in GapP. In particular it is #P-hard (under one-call polynomial-time exact metric reductions).

**Theorem 2.** The problem of deciding \(k(\mu,\lambda)=0\), with unary partitions, is C_=P-complete under polynomial-time many-one reductions. Its complement is coC_=P-complete.

These statements follow from two exact constructions:

**Theorem 3.** Given a finite loopless graph \(G\) with an ordering on its vertices and any nonnegative exponent vector \(\alpha\) of total degree \(|E(G)|\), construct ordinary unary partitions \(\mu,\lambda\) in deterministic polynomial time and a computable sign \(\epsilon\in\{-1,1\}\) such that
\[
k(\mu,\lambda)=\epsilon[x^\alpha]\prod_{\{u,v\}\in E(G),\ u<v}(x_u-x_v).
\tag{1}
\]
The graph is given explicitly; parallel edges, if desired, do not affect the construction.

**Theorem 4.** Given an integer matrix \(A\) in binary, construct a finite simple loopless graph and a nonnegative exponent vector \(\alpha\), in deterministic polynomial time, such that its graph polynomial coefficient is \(\operatorname{per}(A)\) up to a computable sign. Thus (1) converts any integer permanent to one unary inverse Kostka coefficient up to sign, without a multiplicative magnitude loss.

The classical hardness antecedent is Sanjeev Saluja, *A note on the permanent value problem*, Information Processing Letters 43 (1992), 1–5, DOI https://doi.org/10.1016/0020-0190(92)90021-M. The publisher abstract directly states GapP-hardness of integer permanent under product reductions and the completeness results for PP and C_=P. The standard product reduction has a nonzero computable factor, so equality to zero is preserved. The stronger fact for \(\{-1,0,1\}\)-valued matrices and testing their permanent for zero is also explicitly confirmed by E. Jeřábek's answer/comment (with I. Pak providing the source) at https://cstheory.stackexchange.com/questions/53012/complexity-of-permanent-verification (December 1, 2025). We do not rely on that restricted claim: Section 4 gives a direct exact reduction from arbitrary binary integer entries to signed unit entries. The full closed Saluja article was not retrieved during the initial source check; its publisher's exact integer-permanent hardness statement is the established counting-complexity input used here.

## 2. Jacobi–Trudi framework and the graph polynomial construction

Write \(b_i=\lambda_i-i\). The ordinary Jacobi–Trudi identity is
\[
s_\lambda=\det(h_{b_i+j})_{i,j=1}^n,\qquad h_0=1,\ h_a=0\ (a<0),
\tag{2}
\]
where \(n=\ell(\lambda)\). The complete homogeneous symmetric functions \(h_1,h_2,\ldots\) freely generate the symmetric function ring over the integers, so the coefficient of a product indexed by a partition \(\mu\) is obtained by summing the signs of exactly those permutation terms whose multiset of positive indices equals \(\mu\), ignoring zero indices and killing negative ones. In the construction below \(\mu\) has exactly \(n\) positive parts, so no zero or negative index can occur in any contributing term.

Let the vertices of \(G\) have distinct tags \(1,\ldots,V\), respecting their given order, and let \(E\) be its number of edges. Assume \(E\ge1\) for the construction; if \(E=0\) the graph polynomial is one and its only degree-zero coefficient is one, represented by \(k((1),(1))=1\). Isolated vertices pose no problem (a positive target exponent on one then gives zero). Set \(M=V\), and list the edges \(e_j=(u_j,v_j)\) with \(1\le u_j<v_j\le M\), \(1\le j\le E\).

Give edge \(j\) two active column positions
\[
p_j=1+(j-1)(4M+1),\qquad q_j=p_j+u_j+v_j .
\tag{3}
\]
These are all distinct and ordered in separated pairs. Let \(n=q_E\), and let \(g_1<\cdots<g_d\) be the positions in \([n]\) not among the \(2E\) active columns, so \(d=n-2E\). Set \(C=n+M+1\). The desired active row offsets, listed by edge order, are
\[
b_{d+2j-1}=C-u_j-p_j,\qquad
b_{d+2j}=C-v_j-p_j .
\tag{4}
\]
They are positive and strictly decreasing: within an edge this is \(u_j<v_j\); across edges \(p_{j+1}-p_j=4M+1\) is larger than the possible changes of the tags. Prepend \(d\) dummy offsets
\[
b_i=C+M+2n+(d-i)(n+1),\quad 1\le i\le d .
\tag{5}
\]
They are pairwise separated by \(n+1\), and the smallest dummy offset exceeds all active ones. Thus the entire sequence of \(n\) offsets is strictly decreasing. The sequence \(\lambda_i=b_i+i\) is consequently a positive partition.

For the target partition \(\mu\), sort the following multiset of \(n\) positive integers:
\[
\{b_i+g_i:1\le i\le d\}\ \uplus\
\biguplus_{v=1}^V\left(\alpha_v\text{ copies of }C-v
\ \uplus\ \alpha_v\text{ copies of }C+v\right).
\tag{6}
\]
Indeed there are \(d+2\sum_v\alpha_v=d+2E=n\) entries. All active target indices lie in \([C-M,C+M]\) and are positive. The range \([b_i+1,b_i+n]\) of any dummy row is disjoint from the range of any other dummy row and from all active row ranges. Each dummy row range contains precisely one index in (6), namely \(b_i+g_i\), because of (5). Thus each contributing permutation must send dummy row \(i\) to column \(g_i\). Conversely all dummy rows can be matched in this prescribed way, independently of what happens in active blocks.

The total size of \(\mu\) equals the total size of \(\lambda\). For every edge the sum of its two active offsets and its two active columns is
\[
(C-u_j-p_j)+(C-v_j-p_j)+p_j+q_j=2C.
\]
Consequently the sum of the entries in (6) is \(\sum_i b_i+\sum_{c=1}^n c=\sum_i\lambda_i\), as required.

Next, an active row belonging to edge \(j\) cannot use the column of any other edge in a contributing permutation. Its index at such a column \(a\) is \(C-t+(a-p_j)\), where \(t=u_j\) or \(v_j\). If the column belongs to a later edge, \(a-p_j\ge4M+1\) and the index exceeds \(C+M\). If the column belongs to an earlier edge, \(a-p_j\le 2M-(4M+1)\), and the index is less than \(C-M\). All dummy targets have already been used, so both possibilities are forbidden. Each contributing permutation therefore uses exactly the two rows and two columns of an edge together, independently across edges except for the global index-multiplicity requirement.

For the edge with tags \(u<v\), its two-by-two matrix of permissible factors, in the prescribed row and column order, is
\[
\begin{pmatrix}
h_{C-u} & h_{C+v}\\
h_{C-v} & h_{C+u}
\end{pmatrix}.
\tag{7}
\]
Define \(X_v=h_{C-v}h_{C+v}\). The determinant of (7) is \(X_u-X_v\). Let \(\sigma_0\) be the permutation assigning the dummy rows to their specified columns and each active row pair to its two columns in increasing order. Relative to \(\sigma_0\), each off-diagonal assignment in (7) is a transposition, disjoint from the other such assignments. Hence the sum of the relevant signed permutation terms in (2) is exactly the coefficient with target multiset in (6) of
\[
\operatorname{sgn}(\sigma_0)\left(\prod_{i=1}^d h_{b_i+g_i}\right)
\prod_{j=1}^E(X_{u_j}-X_{v_j}).
\tag{8}
\]
This assertion concerns the coefficient, not the entirety of the Jacobi–Trudi polynomial; other terms outside the target multiset need not be block diagonal. No two \(X_v\) use a common homogeneous-function index, since the tags are distinct positive integers and \(1\le v<C\). The dummy indices are also distinct from them. Consequently the multiset condition of (6) is exactly the monomial condition on the exponent vector \(\alpha\) in (1). Equations (7)--(8) prove (1) with \(\epsilon=\operatorname{sgn}(\sigma_0)\).

If factors of the desired graph polynomial have any other endpoint order, reversing one factor changes its sign, so an additional overall sign is computed by counting such reversals. There is no effect on the partitions or unary size.

The number of columns \(n\) is \(O(ME)\); all \(b_i\) are \(O(n^2+M)\) and all partition parts are bounded by the same order. Thus the total number of boxes is \(O(n^3+Mn)\) and the entire unary output is polynomial in the explicit graph input. This proves Theorem 3.

## 3. Signed permanent as a graph polynomial coefficient

First take an \(s\times s\) matrix \(D\) with entries in \(\{-1,0,1\}\). If it has a zero row or column, its permanent is zero; this can be mapped directly to the fixed zero inverse Kostka coefficient \([h_{(1,1,1)}]s_{(3)}=0\), or to a graph polynomial with a zero requested coefficient. An empty matrix has permanent one and is also trivial. Otherwise every row degree below is at least one.

Make one vertex \(x_i\) for every row and one vertex \(y_j\) for every column. For each nonzero \(D_{ij}\), introduce one original bipartite edge idea, with the following replacement:
* If \(D_{ij}=-1\), use the direct edge \(x_i y_j\), whose oriented factor is \(x_i-y_j\).
* If \(D_{ij}=+1\), use a path \(x_i-w_{ij}-y_j\) with a new private vertex \(w_{ij}\). Its two oriented factors are \((x_i-w_{ij})(w_{ij}-y_j)\).

The resulting graph is simple and loopless; different positive entries have different internal vertices. The specified factors correspond to its graph polynomial up to a readily computable sign when all endpoints are sorted. For every internal vertex, require exponent one. Since \(w_{ij}\) appears only in its own pair of factors, extracting its exponent-one coefficient locally gives
\[
[w_{ij}](x_i-w_{ij})(w_{ij}-y_j)=x_i+y_j.
\tag{9}
\]
After this extraction for all such vertices, the graph polynomial coefficient is now the coefficient in
\[
\prod_{i,j:D_{ij}\ne0}(x_i+D_{ij}y_j).
\tag{10}
\]
Let \(d_i=|\{j:D_{ij}\ne0\}|\) be the original row degree. Require exponent \(d_i-1\) for every \(x_i\), and exponent one for every \(y_j\). These exponents are all nonnegative. The sum of the row and column exponents is exactly the number of nonzero matrix entries, which equals the degree of (10), and adding the number of positive entries for the internal exponents gives the edge count of the full graph. Hence Theorem 3 applies to the exact requested monomial.

To obtain the requested exponent from (10), exactly one incident factor in each row must contribute \(D_{ij}y_j\), and the other \(d_i-1\) must contribute \(x_i\). The column exponents force the chosen \(j\)'s to be a permutation. The weight of such a selection is precisely the product of the corresponding \(D_{ij}\)'s, and no other selections contribute. Therefore the coefficient is exactly \(\operatorname{per}(D)\). In combination with Section 2, this already proves an exact sign-preserving encoding of every signed unit permanent into a unary inverse Kostka coefficient.

## 4. Reduction of arbitrary binary integer entries to signed unit entries

For completeness we give a direct construction that eliminates any issue about the size or sign restrictions on the input to the known integer-permanent hardness theorem.

Interpret the integer permanent of an \(s\times s\) matrix \(A\) as the signed sum of directed cycle covers on its \(s\) labeled vertices, with edge \(i\to j\) of integer weight \(A_{ij}\) (including loops). This is precisely its permutation expansion. We construct a directed graph with weights in \(\{-1,1\}\), no repeated arcs, allowing loops, and with polynomially many vertices, whose signed cycle-cover sum is exactly \(\operatorname{per}(A)\).

For each nonzero \(a=A_{ij}\), replace its arc by a private finite directed acyclic network of new vertices, with entry from \(i\) and exit to \(j\), having \(|a|\) directed paths from its entry vertex to its exit vertex. Use a weight \(\operatorname{sgn}(a)\) on the arc from \(i\) into the network, and weight one on all other nonloop arcs. Give every new vertex a self-loop of weight one. The original vertices have no loops or other arcs except the specified entrances and exits of networks. In the case \(i=j\), the entrance and exit are at the same original vertex but the internal network remains acyclic.

Here is a network of \(O(1+\log|a|)\) new vertices realizing the exact path count with no parallel arcs. Take a private terminal \(t\), and a private node \(v_0\) with one arc \(v_0\to t\). Read the binary digits of \(|a|\) after its leading one. For every next bit \(b\in\{0,1\}\), create a new node \(v\) and two distinct new nodes \(r_1,r_2\), with arcs \(v\to r_1\to v_{\rm old}\) and \(v\to r_2\to v_{\rm old}\). If \(b=1\), add the arc \(v\to t\). Take \(v\) as the new \(v_{\rm old}\). The number of paths from the new node to \(t\) is twice the previous number plus \(b\), so after all bits it is exactly \(|a|\). All arcs go toward earlier stages or \(t\), giving a directed acyclic graph without repeated arcs. Use the last node as the entry and \(t\) as the exit, adding the aforementioned weighted original-vertex entrance and unit exit to \(j\). Self-loops used in cycle covers are not counted in this acyclic path computation.

In any cycle cover of the expanded graph, if an original vertex chooses its outgoing arc into the network for an original pair \((i,j)\), the chosen arcs must follow a single directed path in that network and leave at \(j\). Indeed any reached internal vertex has its indegree already satisfied by the preceding chosen arc and cannot use its self-loop; it must choose an outgoing nonloop arc. The internal directed graph is finite and acyclic and the only outlet to another part is at \(j\). The remaining internal vertices must use their self-loops: otherwise they would be part of an additional directed cycle, impossible within the acyclic network, or an additional entered path, impossible because its only entrance has already been used. If the network was not entered, every internal vertex must use its self-loop, by the same no-cycle argument. Thus each chosen original arc yields exactly \(|a|\) path choices, all with the same weight \(\operatorname{sgn}(a)\), while each unchosen network is covered uniquely at weight one. Projecting a cycle cover to the original vertices gives exactly a permutation; conversely each original permutation with nonzero entries expands in exactly these ways. Summing the weights over the independent paths gives the product of the original integer weights, and then summing the original permutations gives exactly \(\operatorname{per}(A)\).

The adjacency matrix \(D\) of this expanded graph has entries in \(\{-1,0,1\}\). The graph size is polynomial in the binary input length, because the total number of new vertices is \(O(\sum_{A_{ij}\ne0}(1+\log|A_{ij}|))\). We have proved \(\operatorname{per}(D)=\operatorname{per}(A)\), not merely a modular relation. Combining Sections 3 and 2 proves Theorem 4 including the claimed polynomial unary size.

## 5. Complexity consequences

The permanent of arbitrary integer matrices is GapP-hard under nonzero-factor product reductions by Saluja's established theorem. Theorem 4 followed by (1) gives an exact one-call, sign-only reduction from that integer permanent to the inverse Kostka entry of ordinary unary partitions. Hence the latter is GapP-hard in the same sense. Equivalently, each GapP function can be computed as an inverse Kostka oracle value divided by a known nonzero polynomial-time factor, with its sign accounted for. The #P-hardness asserted in the first part of Pak §13.4(7) follows immediately.

For membership in GapP, (2) gives two polynomial-time nondeterministic counting procedures, one counting even permutations and the other odd permutations whose homogeneous-index multiset agrees with the input partition, deleting zeros and excluding negative indices. Each permutation can be guessed as a unique fixed-length list of column indices and checked to be a permutation. Every comparison uses time polynomial in the unary input size; indeed the determinant dimension is at most the number of boxes. Subtract the two counts. This proves Theorem 1.

Recall that a language lies in C_=P exactly if its membership is equivalent to the vanishing of a GapP function. Since inverse Kostka entries belong to GapP, their vanishing test belongs to C_=P. For hardness, take any language in C_=P and its witnessing GapP function. Saluja's product reduction gives an integer matrix whose permanent is zero exactly when that function is zero, because the computable multiplier is nonzero. Our exact reduction from integer permanent to one unary inverse Kostka coefficient preserves zero, so the desired many-one reduction follows. This proves Theorem 2, without assuming cancellation-free witnesses for general inverse coefficients.

Both originally stated conjectures of Pak §13.4(7) are now answered. In particular it is not merely a #P-hard numerical evaluation problem whose zero test remains unknown: the graph polynomial construction expressly permits cancellation, and the signed permanent source provides the full counted-zero hardness.

## 6. Related work and scope

* The Jacobi–Trudi identity and the complete homogeneous basis of symmetric functions are classical. The signed special-rim-hook approach to inverse Kostka entries (Eğecioğlu–Remmel) is another classical representation; no first claim about signed combinatorics of these coefficients is made.
* N. Alon and M. Tarsi, *Colorings and orientations of graphs*, Combinatorica 12 (1992), 125–134, DOI 10.1007/BF01204715, established the orientation interpretation of graph polynomial coefficients. The elementary signed-edge gadget in (9) and coefficient identity (10) are spelled out here. The distinct new mechanism is the encoding of arbitrary such coefficients into a single ordinary inverse Kostka coefficient.
* S. Saluja, *A note on the permanent value problem*, Information Processing Letters 43 (1992), 1–5, DOI 10.1016/0020-0190(92)90021-M, is the established GapP-hardness and counted-vanishing antecedent for integer permanent. Section 4 handles the reduction to signed entries directly.
* Pak, *What is a combinatorial interpretation?*, §13.4(7), contains the two exact inverse Kostka conjectures proved here. Its current author updates and the independently screened recent and historical literature identify substantial adjacent ordinary Kostka complexity results but no matching inverse result.
* A separate numerical-three-dimensional-matching reduction establishes #P-hardness on an explicit sign-controlled family of inverse Kostka entries, where every contributing determinant term has the same sign. The present paper is stronger for unrestricted complexity, since the zero-test reduction allows oppositely signed terms to cancel.

All hardness statements use partitions measured in unary number-of-boxes size, as in the source. The product-reduction qualification in Theorem 1 is deliberate: we do not assert parsimonious GapP completeness or #P membership for the unrestricted signed coefficient. The decision result is ordinary polynomial-time many-one C_=P-completeness.
