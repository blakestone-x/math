# Finite-image decision for weighted tree automata over all finitely generated fields

Blake Stone — December 31, 2026. Extension of the accompanying periodic-context finite-image criterion.

## 1. General theorem

Let \(k_0\) be a prime field, either \(\mathbb Q\) or \(\mathbb F_p\), and let \(K\) be an effectively presented finite extension of \(k_0(t_1,\ldots,t_s)\) of known finite degree \(e\), including \(s=0\). Suppose exact field arithmetic and equality testing in \(K\) are given. In particular this encompasses explicitly presented number fields, rational function fields, and finite algebraic function-field extensions. Every finitely generated field over its prime field has such a form after choosing a transcendence basis, although this formulation does not assert an algorithm to extract such a presentation from arbitrary black-box field names.

**Theorem.** The finite-image problem for weighted finite tree automata over \(K\) is decidable; in the finite case the entire set of output values is computable, as is an equivalent crisp-deterministic weighted tree automaton. The same holds for finiteness and exact enumeration of the finite matrix image \(\phi(L)\) of an arbitrary context-free language under a morphism into \(K^{m\times m}\), including singular letter matrices. In particular it is decidable whether its affine Zariski closure over an algebraic closure of \(K\) has dimension zero or is empty.

In the reachable/observable quotient of a weighted tree automaton, finite image is equivalent to periodicity of every one-hole context matrix. Here periodic means having finitely many positive powers. For quotient dimension \(d>0\), this is equivalent to the single universal matrix identity
\[
 C^{d+L}=C^d
 \quad\text{for all one-hole contexts }C,
 \tag{A1}
\]
where one can take
\[
 L=\begin{cases}
 \operatorname{lcm}(1,2,\ldots,2e^2d^2), & k_0=\mathbb Q,\\[1mm]
 p^a\operatorname{lcm}_{1\le m\le ed}(p^m-1), & k_0=\mathbb F_p,
 \end{cases}
 \qquad p^a\ge d\text{ in the second line}.
 \tag{A2}
\]
The case \(d=0\) is immediate.

The parent manuscript proves the result for number fields by a uniform subsequence-deletion lemma for periodic matrix semigroups. We give the precise extension of that argument to characteristic-zero function fields and a different finite-range argument in positive characteristic. The latter is essential: arbitrary periodic matrix semigroups in positive characteristic need not satisfy any dimension-only subsequence-deletion bound.

## 2. Common effective reduction and finite diagonal data

The reachable and observable quotient, true one-hole context operator monoid \(S\), and implication from finite image to finiteness of the reachable vector set to finiteness of \(S\) are exactly those in Sections 4–5 of the parent manuscript. Their linear algebra uses only field arithmetic and is valid in every characteristic. In particular reachable quotient vectors span the space and the context output forms span its dual. We use that reduction without any characteristic restriction.

Suppose conversely that every element of \(S\) is periodic. It remains to show the reachable vector set is finite.

For any eigenvalue \(\zeta\ne0\) of a periodic \(d\times d\) matrix over \(K\), \(\zeta\) is a root of unity, by an equality of two powers. Its algebraic degree over \(K\) is at most \(d\). Since \(\zeta\) is algebraic over the prime field \(k_0\) and \(t_1,\ldots,t_s\) are algebraically independent even over \(k_0(\zeta)\),
\[
 [k_0(\zeta):k_0]
 =[k_0(\zeta,t_1,\ldots,t_s):k_0(t_1,\ldots,t_s)]
 \le [K(\zeta):k_0(t_1,\ldots,t_s)]\le ed.
 \tag{A3}
\]
For characteristic zero, this bounds the order of \(\zeta\) by \(2e^2d^2\), using the elementary totient bound \(\varphi(n)\ge\sqrt{n/2}\). In characteristic \(p\), \(\zeta\) lies in the multiplicative group of some finite field \(\mathbb F_{p^m}\) with \(1\le m\le ed\). Thus the specified \(L\) in (A2) is a multiple of every possible nonzero eigenvalue order.

In characteristic zero the equality of powers excludes all nontrivial Jordan blocks at nonzero eigenvalues, and in positive characteristic their sizes are at most \(d\) and are absorbed by the factor \(p^a\) in (A2): the polynomial \(X^{p^aL_0}-1=(X^{L_0}-1)^{p^a}\), \(L_0=\operatorname{lcm}_{m\le ed}(p^m-1)\). The zero-primary nilpotence index is at most \(d\) in both cases. Hence the minimal polynomial divides \(X^d(X^L-1)\), proving (A1). Conversely (A1) directly implies periodicity. The tensor-power identity decision in Section 6.1 of the parent applies unchanged to (A1), once the qualitative implication periodicity \(\Rightarrow\) finite image is established.

## 3. Characteristic-zero function fields

Use the exact proof of the parent's uniform subsequence-deletion lemma, with the following only modification to its trace bound. Take a common invariant composition flag over \(K\); each irreducible diagonal algebra is semisimple by the same faithful irreducible radical-annihilation argument. Since characteristic is zero, every finite-dimensional semisimple algebra over \(K\) is separable, and its trace pairing for the faithful irreducible representation remains nondegenerate. The proof given there by extending to an algebraic closure and using matrix-algebra simple summands is valid for this \(K\).

The trace \(\tau\in K\) of any periodic \(u\times u\) diagonal block, \(u\le d\), is a sum of zeros and roots of unity, so it is integral over \(\mathbb Z\) and algebraic over \(\mathbb Q\). Its degree over \(\mathbb Q\) is at most \(e\):
\[
[\mathbb Q(\tau):\mathbb Q]
=[\mathbb Q(\tau,t_1,\ldots,t_s):\mathbb Q(t_1,\ldots,t_s)]
\le e.
\]
For every \(\mathbb Q\)-embedding of \(\mathbb Q(\tau)\) into \(\overline{\mathbb Q}\), extend it by fixing the independent variables \(t_i\), then extend to an embedding of \(K\) into an algebraic closure of \(\mathbb Q(t_1,\ldots,t_s)\). This is the usual extension-of-embeddings property of finite algebraic extensions. The conjugated diagonal block matrix satisfies the same periodic power equation. Its eigenvalues are again zero or roots of unity, so the conjugate trace has ordinary complex modulus at most \(u\le d\). Therefore every possible trace has a monic integral minimal polynomial of degree \(\le e\) with coefficient bounds exactly those in the parent's formula (2). The same finite diagonal quotient bound \(B=T(e,d)^{d^2}\) applies.

The rest of the deletion lemma uses only characteristic zero, triangularity, an idempotent diagonal fiber, and finite quotient Simon–Kufleitner factorization forests. It is unchanged over this function field. Hence every reachable quotient vector is attained by a tree of height at most \(H=(2d)^{3B}\), precisely as in the parent.

This proves the full characteristic-zero finite-generation extension, with the same quantitative height bound. The special rational trace simplification \(T=2d+1\) is also valid for purely transcendental \(K=\mathbb Q(t_1,\ldots,t_s)\) because its algebraic constants are rational.

## 4. Positive characteristic: finite diagonal image by absolute irreducibility

Now let \(k_0=\mathbb F_p\). Extend scalars to an algebraic closure \(\overline K\), purely for the proof; the decision algorithm does not need to compute it. Choose a composition flag
\[
0=V_0\subset V_1\subset\cdots\subset V_b=\overline K^d
\]
for the action of the unital \(\overline K\)-algebra spanned by \(S\). An adapted basis gives block-upper-triangular matrices, with irreducible diagonal images on \(V_i/V_{i-1}\) of dimensions \(d_i\). Because the coefficient field is now algebraically closed, Burnside's theorem identifies the algebra spanned by each diagonal image with the full matrix algebra \(M_{d_i}(\overline K)\). Its trace pairing is nondegenerate in every characteristic: testing against the matrix units detects every entry.

By (A3), every nonzero eigenvalue of any original context matrix belongs to \(\bigcup_{m\le ed}\mathbb F_{p^m}^\times\), the finite union of the unique finite subfields of \(\overline K\) of those orders. Every diagonal-block eigenvalue is one of those full-matrix eigenvalues, since characteristic polynomials factor over block triangular matrices. Including zero and padding with zeros, every diagonal-block trace is a sum of \(d\) elements of the finite set
\[
 E=\{0\}\cup\bigcup_{1\le m\le ed}\mathbb F_{p^m}.
\]
Thus the number of possible trace values is at most
\[
 T_p=\left(1+\sum_{m=1}^{ed}p^m\right)^d .
\]
This deliberately overcounts. Fix one diagonal block of dimension \(u\), and choose a basis \(D_1,\ldots,D_{u^2}\) of the full matrix algebra from its diagonal image. Again a diagonal image element \(A\) is determined by the \(u^2\)-tuple of traces \(\operatorname{tr}(A D_j)\), all in the described finite trace set because each product is again a diagonal image of an actual context. Consequently the actual diagonal image monoid \(\mathcal D_i\) is finite, with
\[
|\mathcal D_i|\le T_p^{d_i^2}\le B_p:=T_p^{d^2}.
\tag{A4}
\]
This argument deliberately avoids assuming the trace pairing of an irreducible algebra over an imperfect field is nondegenerate. Passing to the algebraic closure and taking its own composition flag supplies full matrix algebras; the eigenvalue bound remains valid because it is inherited from the original \(K\)-matrices.

### Why the characteristic-zero deletion proof cannot be copied

For example, over \(\mathbb F_p(t)\), the matrices
\[
U_j=\begin{pmatrix}1&t^j\\0&1\end{pmatrix},\qquad j=1,2,\ldots
\]
generate a periodic semigroup: all products are unipotent of order dividing \(p\). But \(\prod_{j=1}^h U_j\) has upper-right entry \(\sum_{j=1}^h t^j\), and no proper subsequence gives that same entry. Thus the uniform deletion lemma for arbitrary periodic semigroups is false in this characteristic. We instead use the finite ranked transitions and finite generation of the reachable tree values.

## 5. Positive characteristic: periodic contexts imply finite reachable vectors

Keep the adapted block basis of Section 4, and write \(x_i\) for block \(i\) of a genuine reachable quotient vector \(x\). We induct downward on the blocks, proving that the set of tuples \((x_i,\ldots,x_b)\) is finite over all ground-tree values. For the first step the empty tuple of blocks above \(b\) is trivially a singleton. The argument below applies to that step as well.

Suppose the set of tuples of blocks strictly above \(i\) is finite, and denote it by \(A_{>i}\). For each \(\tau\in A_{>i}\), fix one **actual reachable vector** \(r_\tau\) with that tuple, and one representative ground tree. We use this non-effective choice only to prove finiteness. For any reachable vector \(x\), define \(r(x)=r_\tau\) with \(\tau=(x_{i+1},\ldots,x_b)\). Then \(x-r(x)\in V_i\).

For a symbol \(a\) of arity \(k\ge1\) and any actual child vectors \(x_1,\ldots,x_k\), put \(r_j=r(x_j)\). The multilinear telescoping identity gives
\[
F_a(x_1,\ldots,x_k)=F_a(r_1,\ldots,r_k)
 +\sum_{j=1}^k M_j(x_j-r_j),
\tag{A5}
\]
where
\[
M_j(z)=F_a(x_1,\ldots,x_{j-1},z,r_{j+1},\ldots,r_k).
\]
Every \(M_j\) is an actual one-hole context operator: all the fixed siblings, whether original vectors or chosen representatives, are actual reachable vectors attained by ground trees. This is essential, since the finite diagonal image conclusion concerns actual contexts, not arbitrary linear combinations of their matrices. Each \(M_j\) is block upper triangular. Its action on the \(i\)-block of an input in \(V_i\) is exactly \(D_j\) applied to that block, for some \(D_j\in\mathcal D_i\). Taking block \(i\) in (A5) gives
\[
(F_a(x_1,\ldots,x_k))_i
 =(F_a(r_1,\ldots,r_k))_i
 +\sum_{j=1}^k D_j(x_{j,i}-r_{j,i}).
\tag{A6}
\]

Let \(C_i\) consist of all the finitely many \(i\)-block vectors of the chosen representatives, and all
\((F_a(r_{\tau_1},\ldots,r_{\tau_k}))_i\) for symbols \(a\) and tuples of high-block types; include the nullary constants (the same expression with zero arguments). Let
\[
W_i=\operatorname{span}_{\mathbb F_p}
 \{D c: D\in\mathcal D_i,\ c\in C_i\}.
\tag{A7}
\]
This is a vector space over the finite prime field, spanned by a finite list of vectors in \(\overline K^{d_i}\), so it is a finite additive group. It contains \(C_i\) because \(\mathcal D_i\) contains the identity; it is preserved by every member of \(\mathcal D_i\) because that set is a monoid of diagonal images of composed contexts. Equation (A6) now proves by induction on the size of a ground tree that its \(i\)-block belongs to \(W_i\). The nullary case follows by construction. At an internal vertex, the child \(i\)-blocks lie in \(W_i\), each \(r_{j,i}\) lies there, each \(D_j\) preserves \(W_i\), and the base term is in \(W_i\). Thus all terms sum to a member of \(W_i\); subtraction is legitimate in the prime-field additive group.

We conclude the actual attainable \(i\)-block values are finite; combined with the induction hypothesis, the attainable tuples of blocks \(i,\ldots,b\) are finite. Descending through all \(b\) blocks proves the full reachable quotient vector set is finite (and change of basis and scalar extension do not identify distinct vectors). Therefore periodicity of all actual contexts implies finite scalar image.

There is also a crude uniform reachable-cardinality bound if desired. Let \(s_0=|\Sigma|\ge1\), \(k_*=\max_{a\in\Sigma}\operatorname{arity}(a)\), and set \(N_0=1\),
\[
N_{j+1}=N_j\,p^{\,B_p(N_j+s_0 N_j^{k_*})},\qquad 0\le j<d.
\tag{A8}
\]
If the high-block tuples have at most \(N_j\) possible values, then the number of representative \(i\)-blocks is at most \(N_j\), and the number of base vectors for the symbols is at most \(s_0 N_j^{k_*}\). Equation (A7) has at most \(B_p(N_j+s_0N_j^{k_*})\) generators, hence at most \(p\) to that power elements. Multiplying by the number of high tuples gives (A8). If there are fewer than \(d\) composition blocks, stop sooner; the bound \(N_d\) is still valid. Every actual vector has a minimal-node representative of height at most \(N_d\): otherwise a root-to-leaf path repeats a reachable subtree vector at two distinct vertices, and replacing the higher subtree by the lower one preserves every ancestor's value and reduces total nodes. This is not the matrix-subsequence bound of characteristic zero; it uses the proved finite vector count.

## 6. Algorithms and exact scope

All implications of Theorem 1 of the parent now extend to this \(K\): finite scalar image implies finite reachable vectors and hence finite context monoid, so all contexts periodic; the converse is proved in Sections 3 or 5 according to characteristic. The explicit polynomial test (A1)–(A2), computed on the one-hole vector-plus-matrix tree automaton, reduces the decision to finite-dimensional tensor powers and linear-span saturation. These constructions use only exact arithmetic in the given \(K\), and no effective composition flag or algebraic closure algorithm is needed.

If the answer is finite, iterate actual ground-tree transitions to generate the quotient vector set. It terminates by the proof, and gives all outputs and the equivalent crisp-deterministic tree automaton. The height bounds in Sections 3 and 5 alternatively allow a bounded enumeration. The typed derivation-tree construction with a separate valid-start flag, scalar coordinate decision, and interpolation filter for exact matrix candidates from Section 7 of the parent uses only field arithmetic; distinct values have invertible differences in any field, including finite characteristic. Thus the arbitrary-matrix context-free image result holds without change.

A finite field itself has the classical trivial finiteness property for finite-dimensional state vectors; the substantive positive-characteristic scope here includes transcendental function weights. In particular the result applies to arbitrary finite input collections of rational function entries over prime fields and their explicitly presented finite algebraic extensions. The theorem is not a claim of a new finite-field result, an exact bound on minimal deterministic-state size, a decision for unspecified non-effective weight algebras, or computability of positive-dimensional matrix Zariski closures.

The related source and classical attribution are as in the parent manuscript: Droste–Fülöp–Kószó–Vogler (TCS 919, 2022) for the finite-image tree problem and its past-finite monotonic cases, known rational-word and finite-weight preimage results, Simon–Kufleitner factorization forests, and the finite rational matrix monoid literature. The new positive-characteristic argument uses finite prime-field additive span of attainable block corrections, not any assertion that arbitrary infinite periodic matrix semigroups are finite or uniformly compressible.
