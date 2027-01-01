# A characteristic-free quadratic vertex bound for nondegenerate graphic product identities

## Abstract

We combine Saxena–Seshadhri's matching-nucleus theorem for depth-three arithmetic identities with Lovitz–Petrov's 2023 product-tensor splitting theorem to obtain a degree-independent vertex bound in every characteristic. A reduced nondegenerate identity of \(k\) products of graphic edge differences, allowing arbitrary parallel-edge multiplicities and arbitrary nonzero scalar coefficients, has at most \((k-2)(2k-1)\) active vertices. More strongly, its union support graph has independence number at most \(k-2\). The finite-term simple-graph finiteness result follows for every field; over characteristic zero the polynomial vanishing-sum theorem further bounds all multiplicities, while in positive characteristic Frobenius still gives unbounded multiplicities. The result is a graph-specific consequence of two distinct existing structural theorems, not a general degree-independent rank bound for arbitrary linear forms. The bounded vertex core also yields a deterministic fixed-parameter algorithm for testing these graph identities in any fixed positive characteristic, even when edge multiplicities are encoded in binary: an exact digit-carry automaton replaces expansion in the huge degree.

## 1. Statement

Let \(F\) be any field. For \(k\ge2\), consider a polynomial identity
\[
\sum_{j=1}^k T_j=0,\qquad
T_j=c_j\prod_{\{u,v\}}(x_u-x_v)^{m_{j,uv}},
\tag{1}
\]
where each \(c_j\in F\setminus\{0\}\), each \(m_{j,uv}\) is a nonnegative integer, and each unordered pair uses a single chosen reference orientation. An identity is called reduced if \(\min_j m_{j,uv}=0\) for every pair, and nondegenerate if no nonempty proper subset of its indexed terms vanishes in sum. Any identity can be reduced by canceling common factors; nondegeneracy is unchanged. Let \(J\) be the simple graph of all pairs that occur in at least one reduced term, with all isolated vertices deleted. Let \(N=|V(J)|\).

**Theorem.** Every such reduced nondegenerate identity satisfies
\[
\alpha(J)\le k-2,\qquad N\le (k-2)(2k-1).
\tag{2}
\]
Here the empty support has independence number zero. The bound is independent of both the degree and the field characteristic. In particular it holds in positive characteristic with arbitrarily large parallel-edge multiplicities. The bound \(N\) is not asserted optimal for \(k\ge4\).

This strengthens the vertex estimate in the companion study of Lovász's finite-term graph-identity question, in which the general rank theorem of Saxena–Seshadhri gives a degree-independent bound \(N<6k^2\) in characteristic zero and, for simple terms, an \(O(k^2\log k)\) bound over arbitrary fields by using the degree bound of a simple graph. We retain the natural reduction/nondegeneracy formulation and strengthen the all-characteristic result to repeated factors. Lovász originally discussed oriented graph products with signs rather than arbitrary scalar coefficients [L]; our vertex bound allows arbitrary coefficients. Finiteness of coefficient-labeled identities over an infinite field is not claimed.

## 2. Two exact prior structural results

**Matching nucleus.** Saxena–Seshadhri [SS, Theorem 8, printed pp. 6, 15–16] prove that for a minimal depth-three identity
\[
T_1+\cdots+T_k=0,
\]
in which every multiplication term is a product of the same number of homogeneous linear forms (with repetitions allowed), there is a subspace \(K\) of the space of linear forms, with rank less than \(k^2\), such that the lists of factors of \(T_1\) and each \(T_j\) have a \(K\)-matching. By their Definition 7, this is a bijection \(\pi\) between lists of factors, with each matched pair \(\ell,\pi(\ell)\) satisfying
\[
\pi(\ell)\in F^*\ell+K.
\tag{3}
\]
In particular, multiplicity of factors projecting to any given nonzero projective class in the quotient by \(K\) agrees between all the terms.

We use an additional explicit feature of their construction, not merely an arbitrary subspace with the matching property: \(K\) can be taken to be spanned by a sublist of the linear factors occurring in the input terms. This follows directly from [SS, §3.3, proof of Theorem 8]. There the subspace \(U\) is maintained as the radical-span of a collection of paths from subcircuits, initially zero. The paths consist of lists of multiplication subterms, whose factors are sublists of the original factors by Definition 24. Each round adds the radical-span of a path of length at most \(k-2\), and the proof bounds its rank by less than \(k-1\) (thus at most \(k-2\)). Each round reduces the number of connected components of the matching relation on the \(k\) terms by at least one, so at most \(k-1\) rounds are performed. It follows as well from this construction that we may use the explicit bound
\[
\dim K\le(k-1)(k-2).
\tag{4}
\]
These conclusions work over any field and do not assume a characteristic-dependent degree bound. Only the matching nucleus, rather than the subsequently enlarged full nucleus, is needed here.

**Product-tensor splitting.** Lovitz–Petrov [LP, Definition 3 and Theorem 4, §1.2] prove the following over any field. Let
\[
E=\{w_{j,1}\otimes\cdots\otimes w_{j,h}:1\le j\le k\}
\]
be an indexed multiset of nonzero product tensors, where \(k,h\ge2\). Put \(d_\ell=\dim\operatorname{span}\{w_{j,\ell}:j\in[k]\}\) in the respective factor space. Call \(E\) connected if there is no nonempty proper subset of indices \(S\) with
\[
\operatorname{span}E=\operatorname{span}E_S\oplus\operatorname{span}E_{S^c}.
\tag{5}
\]
The theorem says that when \(\dim\operatorname{span}E\le\sum_{\ell=1}^h(d_\ell-1)\), the product tensors split as in (5). Thus if they are connected,
\[
\dim\operatorname{span}E\ge1+\sum_{\ell=1}^h(d_\ell-1).
\tag{6}
\]
The definition of connectedness here is precisely their multiset (matroid connectedness) definition; in particular it is weaker than requiring every proper subset linearly independent. We do not incorrectly impose that stronger hypothesis on (1).

## 3. The independent-set obstruction

We prove first that every independent set \(S\subseteq V(J)\) has \(|S|\le k-2\).

The case \(k=2\) follows directly from unique factorization: two terms cancel only if their exponent arrays coincide, and reduction then leaves no active edge. Henceforth assume \(k\ge3\). Sets \(S\) of size zero or one satisfy the desired bound already, so suppose \(h=|S|\ge2\).

Let \(C=V(J)\setminus S\) and use the coefficient field \(K_C=F(x_u:u\in C)\) of rational functions in the core variables. Because \(S\) is independent in the full union graph, no term has an edge with both endpoints in \(S\). After absorbing orientation signs into the scalar, each term therefore has a separable factorization
\[
T_j=a_j(x_C)\prod_{v\in S} p_{jv}(x_v),\qquad
p_{jv}(t)=\prod_{u\in C}(t-x_u)^{m_{j,uv}},
\tag{7}
\]
where every \(a_j\in K_C^*\) is nonzero. In fact \(a_j\) is the product of internal-core edge differences times a nonzero scalar; it is important that no variable of \(S\) occurs in it.

Over \(K_C\), the multivariate polynomial space of the \(h\) remaining variables identifies with the tensor product of their univariate polynomial spaces by identifying products of monomials with basis tensors. It suffices to take finite-dimensional univariate subspaces with degrees bounded by the largest corresponding degree in (7); this identification remains injective on their tensor product. Define \(w_j=\bigotimes_{v\in S}p_{jv}\). These are nonzero simple tensors. Equation (1) becomes
\[
\sum_j a_j w_j=0.
\tag{8}
\]
Their span has dimension at most \(k-1\) because (8) is a nonzero coefficient relation.

The multiset \(\{w_j\}\) is connected over \(K_C\) in the sense of (5). If it split along some nonempty proper subset \(I\), then (8) would give \(\sum_{j\in I}a_jw_j=-\sum_{j\notin I}a_jw_j\) in the intersection of the two spans; directness would force both sums zero. Under the polynomial identification these are the corresponding subsums of (1), which cannot vanish by nondegeneracy. Extension to the rational-function coefficient field does not hide a zero polynomial: the natural map \(F[x_C,x_S]\to K_C[x_S]\) is injective. This explains why one must use connectedness rather than assume that (8) is a minimal linear dependence over the larger field.

Every mode \(v\in S\) has span dimension at least two. Otherwise all \(p_{jv}\) would be scalar-proportional over \(K_C\). They are monic in \(t\) (including the constant one), so proportionality implies equality. All \(x_u,\ u\in C\), are distinct elements of \(K_C\), hence the polynomials \(t-x_u\) are pairwise distinct nonassociate monic irreducible factors there. Unique factorization would then make \(m_{j,uv}\) independent of \(j\) for every \(u\in C\). Since \(v\) is nonisolated in \(J\) and \(S\) is independent, at least one such multiplicity would be positive in all terms, contradicting reduction.

Thus (6), applied over the field \(K_C\) with \(d_v\ge2\), gives
\[
k-1\ \ge\ \dim_{K_C}\operatorname{span}\{w_j\}
\ \ge\ 1+\sum_{v\in S}(d_v-1)\ \ge\ 1+|S|.
\]
This proves \(\alpha(J)\le k-2\) over every characteristic, without any hypothesis on total degree or maximum edge multiplicity.

## 4. Contracting the matching nucleus

All terms of the nondegenerate identity (1) have equal degree: otherwise collecting terms by degree in the zero polynomial would exhibit a nonempty proper vanishing subsum. Degree zero is the empty support case. For positive degree, the matching-nucleus theorem of §2 applies to the lists of linear factors of these equal-degree products, because minimality in that theorem is exactly the no-vanishing-proper-subsum condition. Orientation and scalar coefficients are allowed independently of the linear factors.

Choose a matching nucleus \(K\) spanned by input edge forms and satisfying (4). Let \(H\) be the support subgraph on \(V(J)\) whose edges are the unordered pairs of a spanning list of those forms used to generate \(K\). Include vertices not incident to a spanning-list edge as singleton components of \(H\). Let \(C\) be the union of all nonsingleton components of \(H\), and \(S\) the set of its singleton components.

For a component of \(H\) on \(a\ge2\) vertices, its edge forms span the subspace of coefficient vectors summing to zero on that component, of dimension \(a-1\): differences between a fixed root and each other vertex are generated by telescoping along paths and are independent. Components are disjoint. Therefore
\[
|C|\le 2\dim K\le2(k-1)(k-2).
\tag{9}
\]
This uses \(a\le2(a-1)\) componentwise and is independent of characteristic.

More explicitly, write \(\mathcal L\) for the linear-form space with basis \(x_v,\ v\in V(J)\). The quotient \(\mathcal L/K\) identifies with the vector space having one basis vector \(y_B\) for each connected component \(B\) of \(H\): the quotient sends \(x_v\) to \(y_{B(v)}\), and its kernel is exactly the subspace just computed. This has the following important consequence in every characteristic. A form \(x_u-x_v\) with endpoints in different components projects to \(y_{B(u)}-y_{B(v)}\), a nonzero form whose projective class depends exactly on the unordered distinct pair of quotient components. No two such distinct component pairs are proportional because their nonzero coordinate supports differ; this remains true in characteristic two where minus becomes plus.

Suppose there were a pair \(uv\in E(J)\) with both \(u,v\in S\). Its quotient component pair consists of the singleton components \(\{u\},\{v\}\). Consequently this projective class is represented by precisely that original unordered edge, up to choice of orientation. By the \(K\)-matching, the multiplicity of the class is the same in every term. To justify this carefully, if a matched linear form is outside \(K\), (3) shows that its image is nonzero and proportional to the matched factor's image; inside-\(K\) forms match inside-\(K\) forms. The matching is a bijection of the full factor lists, including all repetitions. Thus the number of occurrences of the quotient projective class agrees for every term, not merely its presence. Since \(uv\in E(J)\), that common multiplicity is positive. This contradicts the reduction condition \(\min_jm_{j,uv}=0\).

It follows that \(S\) is independent in \(J\). By §3 we have \(|S|\le k-2\), and (9) gives
\[
N=|C|+|S|\le 2(k-1)(k-2)+(k-2)=(k-2)(2k-1).
\]
This proves the theorem. For \(k=2\) the already verified empty support exactly meets the formula.

## 5. Consequences, precise scope and prior

For graph-polynomial identities with \(\pm1\) as the allowed coefficients and simple graph terms, the theorem gives a finite list of possible support and incidence patterns for each \(k\), over every field, after cancellation of common edges, excluding vanishing proper subsums and ignoring common isolated vertices. It improves the direct general-purpose circuit rank estimate in the companion finite-core theorem, with a genuinely degree-independent quadratic estimate even for repeated edges in finite characteristic.

For repeated edge differences in characteristic zero, the previous degree bound from the polynomial vanishing-sums theorem of Brownawell–Masser/Vaserstein–Wheland gives a finite enumeration as well: its generic line proof now uses the smaller vertex bound (2). Over positive characteristic, the quadratic vertex estimate is consistent with Frobenius powers of the three-term triangle identity, which keep three vertices and grow the degree without bound. Thus it is not a bounded-degree theorem in positive characteristic or a first result on ordinary univariate \(S\)-unit finiteness.

The argument also gives structural information beyond the bound on \(N\): the support graph of a reduced nondegenerate identity must have small independence number, irrespective of the chosen representation of the matching nucleus. The theorem on independent sets uses the Lovitz–Petrov splitting theorem in its full connected-multiset generality.

## 6. Fixed-characteristic FPT verification with binary multiplicities

The characteristic-free vertex bound gives an algorithmic consequence not available from the preceding simple-graph core reduction. We prove the following in the signed graph-polynomial model of Lovász; unlike the vertex theorem, the bit-complexity claim does not require representing arbitrary scalars of arbitrary fields.

**Theorem 2.** For each fixed prime \(p\), there is a deterministic algorithm that tests identities consisting of \(k\) signed graph-polynomial terms over \(\mathbb F_p\), allowing arbitrary nonnegative binary-encoded edge multiplicities, in bit time \(f(k,p)L^{O(1)}\), where \(L\) is the input bit length and \(f\) is an explicit computable function. Thus it is fixed-parameter tractable in \(k\) at every fixed characteristic, including for arbitrarily large binary multiplicities. Equivalently one can parameterize by the pair \((k,p)\), with numeric \(p\) as a parameter. There is no claim that \(p\) may vary in binary while keeping \(f\) independent of \(p\). Signed terms over an arbitrary characteristic-\(p\) extension field vanish exactly when they vanish over its prime field, so the same conclusion applies to those identities.

First reduce each candidate subfamily of terms by subtracting their componentwise common minimum multiplicities, and remove common isolated vertices. These steps use binary arithmetic on the original exponent lists and never expand their powers. For any nonempty subfamily of \(r\) terms, discard it from possible minimal zero subsums if its reduced vertex count exceeds \((r-2)(2r-1)\); handle \(r=1\) directly as nonzero and \(r=2\) by canceling common factors and comparing signs and exponent lists. A discarded subfamily cannot be nondegenerate with zero sum by the vertex theorem; it may be a decomposable zero sum and need not be evaluated directly.

We need to verify each remaining small-vertex subfamily regardless of its huge total degree. We now give an algorithm for that task, with \(N\) vertices bounded only in terms of \(r\).

### 6.1. Exact Frobenius product and carry states

Write the positive or zero edge multiplicities of the \(j\)-th reduced term in base \(p\), uniformly padded by zeros:
\[
m_{j,e}=\sum_{\ell=0}^{J-1} a_{j,e,\ell}p^\ell,\quad
0\le a_{j,e,\ell}<p.
\]
Take \(J\ge1\) large enough that all the multiplicities are less than \(p^J\). Repeated division of binary integers by the fixed prime computes these digits in polynomial bit time in input length. For shorthand put \(q=N-1\) when \(N\ge1\). The case \(N=0\) is simply summing the signs and is omitted below. The case \(N=1\) has no edges and is equally trivial.

The local polynomial at digit position \(\ell<J\) is
\[
P_{j,\ell}(x)=\prod_{u<v}(x_u-x_v)^{a_{j,uv,\ell}}
          =\sum_{e} b_{j,\ell}(e)\,x_1^{e_1}\cdots x_N^{e_N}
          \quad\text{in }\mathbb F_p[x_1,\ldots,x_N].
\tag{10}
\]
Each coordinate exponent \(e_i\) in this polynomial is at most \(q(p-1)\), since a vertex is incident to at most \(q\) pairs. Its full coefficient array is bounded in size by \((q(p-1)+1)^N\) and can be expanded exactly using a number of operations depending only on \(N,p\), irrespective of the original multiplicities. For positions \(\ell\ge J\) put \(P_{j,\ell}=1\) and use its single constant monomial.

Frobenius in \(\mathbb F_p[x]\) gives the exact identity for the original reduced term without its sign:
\[
\prod_{u<v}(x_u-x_v)^{m_{j,uv}}
=\prod_{\ell=0}^{J-1} P_{j,\ell}(x_1^{p^\ell},\ldots,x_N^{p^\ell}).
\tag{11}
\]
Indeed \((x_u-x_v)^{p^\ell}=x_u^{p^\ell}-x_v^{p^\ell}\), with the same equality in characteristic two, and the local coefficients lie in the prime field. Thus an expansion term chooses a digit monomial exponent vector \(e_\ell\) with coefficient \(b_{j,\ell}(e_\ell)\) at each position, giving final multi-degree \(\sum_\ell p^\ell e_\ell\) and coefficient equal to the product of local coefficients.

The target coefficient index is read in base \(p\) as a word of digit vectors \(z_\ell\in\{0,\ldots,p-1\}^N\), from least significant to most significant. We use a carry vector \(c\in\{0,\ldots,q\}^N\). The initial carry is zero. For a chosen \(e_\ell\) and target digit \(z_\ell\), an allowable transition is
\[
c+e_\ell=z_\ell+p c',\qquad c'\in\{0,\ldots,q\}^N,
\tag{12}
\]
with weight \(b_{j,\ell}(e_\ell)\). For fixed \(c,c',z_\ell\) the exponent vector \(e_\ell\) is determined, so this weight is zero whenever that exponent vector is not present in (10).

To see correctness, starting at carry zero, summing (12) successively after multiplying by \(p^\ell\) gives
\[
\sum_{\ell=0}^{d-1}p^\ell(e_\ell-z_\ell)=p^d c_d
\tag{13}
\]
at every step \(d\). If a chosen sequence of digit monomials yields the desired full multi-degree, at each prefix the difference is divisible by \(p^d\), since the higher-position terms are multiples of \(p^d\). Moreover the processed target coordinate exponent lies in \([0,p^d-1]\), and the chosen processed exponent is nonnegative. Their difference, being a multiple of \(p^d\), cannot be negative. The carries are therefore nonnegative. Inductively from \(c\le q\mathbf1\), \(e_\ell\le q(p-1)\mathbf1\), and \(z_\ell\ge0\), (12) gives \(c'\le q\mathbf1\). Thus every actual contributing sequence follows the state space, not just some contributing sequences. Conversely (13) shows that any such path ending at carry zero has exactly the desired index. Products of transition weights therefore sum to precisely its coefficient.

All input term degrees in each individual variable are at most \(q(p^J-1)\). Let \(H=\lceil\log_p(q+1)\rceil\). Using a total of \(J+H\) digit positions, with the extra \(H\) local polynomials equal to one, covers every possible exponent coordinate, since \(p^{J+H}>q(p^J-1)\). A valid path representing the target coefficient ends at zero at this length by (13), including any carry from the final nontrivial local factor. Conversely there are no monomials with an exponent coordinate outside this range. This verifies both the terminal carry condition and exhaustiveness.

### 6.2. Testing all target digits without enumerating all exponent vectors

For each position \(\ell\) and each target digit vector \(z\in\{0,\ldots,p-1\}^N\), form a matrix \(M_{\ell,z}\) over \(\mathbb F_p\), with block diagonal structure indexed by terms \(j=1,\ldots,r\); the block states are the carry vectors just described. Its entry from state \(c\) to state \(c'\) in block \(j\) is exactly the weight of (12). Take an initial row vector \(u\) with the \(j\)-th term's sign at its zero carry and zero at every other carry. Take a final column vector \(v\) equal to one at the zero carry of every term and zero at other states. From (10)–(13), for a target word \(z_0,\ldots,z_{J+H-1}\), the coefficient in the sum of signed terms is exactly
\[
u M_{0,z_0}M_{1,z_1}\cdots M_{J+H-1,z_{J+H-1}}v .
\tag{14}
\]
The matrices may depend on position; no stationarity or equality of original term degrees is required for this subroutine.

Rather than enumerate the exponentially many target words, compute vector spaces of reachable rows. Start with \(U_0=\operatorname{span}\{u\}\), and recursively set
\[
U_{\ell+1}
=\operatorname{span}\{w M_{\ell,z}:w\in U_\ell,\ 
z\in\{0,\ldots,p-1\}^N\}.
\tag{15}
\]
At each stage it suffices to apply the matrices to a basis and perform finite-field Gaussian elimination. Induction on \(\ell\) shows that the resulting space is exactly the span of all rows obtainable from digit-word prefixes of length \(\ell\), because multiplying by a fixed matrix is linear. Thus every possible coefficient in (14) vanishes if and only if the final space \(U_{J+H}\) annihilates \(v\), which is checked on a basis. This is exact, deterministic, and avoids polynomial expansion of degree comparable to \(p^J\).

The number of states is \(r(q+1)^N\), the alphabet size is \(p^N\), the local polynomial expansions and matrix sizes are functions only of \(r,N,p\), and the number of positions \(J+H\) is \(O(L)+O(\log(q+1))\). Every arithmetic operation over \(\mathbb F_p\) has bit complexity polynomial in \(\log p\). Therefore the subroutine runs in \(f_0(r,N,p)L^{O(1)}\), also when the binary exponents are much larger than the expanded representation.

### 6.3. Remove the nondegeneracy promise

For each of the at most \(2^k\) nonempty index subfamilies first perform their common-factor cancellation and vertex threshold check already described. For the small cores run the carry subroutine and mark exactly those that are zero. Every marked subset is a true zero subsum, and every nondegenerate zero subsum survives the vertex bound and is marked.

The full identity holds if and only if the entire index set can be partitioned into marked subsets: one direction adds their zero sums; for the other, recursively remove inclusion-minimal nonempty zero subsums from a zero sum until the indices are exhausted. The vertices used by each minimal zero subsum, after its own independent common-factor division, obey the theorem. A standard subset dynamic program chooses a marked subset containing the least unassigned index, with at most \(3^k\) iterations. Since the size threshold for every small core is only a function of \(k\), the total bit time is \(f(k,p)L^{O(1)}\). This proves Theorem 2.

This argument does not rely on bounding multiplicity in finite characteristic (which is false by the Frobenius triangle example), nor on replacing the binary encoding by expanded parallel edges. The algorithmic contribution is based on the combination of the degree-independent graphic vertex bound, exact Frobenius-local polynomial decomposition and the bounded-state linear span computation.

## References

[L] L. Lovász, *Stable sets and polynomials*, Discrete Mathematics 124 (1994), 137–153, actual author's June 1990 manuscript, Section 2, printed p. 5, https://lovasz.web.elte.hu//morepapers/malta#page=5. The underlying graph identities and finite-term question are historical. The preceding two-term certificate examples and exponential certificate-size question are separate.

[SS] N. Saxena and C. Seshadhri, *From Sylvester–Gallai configurations to rank bounds: Improved black-box identity test for depth-3 circuits*, arXiv:1002.0145v2, https://arxiv.org/pdf/1002.0145. Actual Definition 7 and Theorem 8 (matching nucleus), Definition 24 (paths), and §3.3 proof of Theorem 8, printed pp. 15–16, directly checked. Both the matching and construction by radical-spans of factor sublists are used.

[LP] B. Lovitz and F. Petrov, *A generalization of Kruskal's theorem on tensor decomposition*, Forum of Mathematics, Sigma 11 (2023), e27, https://doi.org/10.1017/fms.2023.20. Actual full primary text https://www.cambridge.org/core/journals/forum-of-mathematics-sigma/article/generalization-of-kruskals-theorem-on-tensor-decomposition/515357D904DD4AD1042F37BBCBC95B35 , §1.2 Definition 3 and Theorem 4. The connected-multiset and arbitrary-field formulation are used exactly; their tensor rank theory is a prior theorem, not reasserted as new.

Status: both main structural inputs opened directly at statements and, for the nucleus construction, proof. Independent root and prior cold proof audits HARD on the exact 25,366-byte mathematical draft. The separately written exact arithmetic diagnostic `Lovasz-GraphicProductIdentities-ExactFrobeniusCarryDiagnostic-20270101.js` tested the carry-span algorithm against full polynomial expansion in 105 finite cases over characteristics 2, 3 and 5, including Frobenius triangle powers, with all cases passing. Fresh own recursive tree eb5c316 and live 18:57 UTC raw WRS 14,045/AIRR 5,252 records gave no exact matching theorem; unrelated S-unit and matroid intersection entries were screened out. Current targeted searches retrieved the historical graph question and general structural antecedents only. Scoped GREEN; no absolute priority claim is made.
