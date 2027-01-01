# Deciding finite image of algebraically weighted tree automata by uniform context deletion

Blake Stone — December 31, 2026.

## Abstract

Given a weighted finite tree automaton over a number field, it is decidable whether the set of weights of all finite input trees is finite. In the affirmative case its entire finite image and an equivalent crisp-deterministic weighted tree automaton can be computed. The key is a dimension-only subsequence-deletion bound for periodic semigroups of rational (more generally number-field) matrices, allowing singular matrices and arbitrarily many generators. In a reachable and observable representation, finite image is equivalent to periodicity of every one-hole context operator. Periodicity is tested by a single explicit polynomial identity using tensor-power tree automata and exact linear algebra. This also decides finiteness and computes every finite image of a context-free language under an arbitrary number-field matrix morphism, with no invertibility condition. We do not claim effective computation of a positive-dimensional matrix Zariski closure.

## 1. Problem and prior scope

A ranked alphabet \(\Sigma=\coprod_{k\ge0}\Sigma_k\) is finite, with a symbol in \(\Sigma_k\) having \(k\) ordered children. Let \(\mathcal T_\Sigma\) be the finite ground trees. A weighted tree automaton over a field \(K\) can be presented as a vector space \(V_0=K^n\), a multilinear transition \(F_a:V_0^k\to V_0\) for each \(a\in\Sigma_k\) (a fixed vector if \(k=0\)), and a linear output form \(\ell:V_0\to K\). Define the state \(v(t)\) by recursive application of the transitions and the scalar output \(f(t)=\ell(v(t))\).

The finite-image problem asks whether \(f(\mathcal T_\Sigma)\) is finite. The model is the ordinary run-sum semantics over a field: the coefficients of the multilinear maps are precisely the weights of transitions indexed by the child states and parent state. No positivity or absence of cancellation is assumed.

The direct source is M. Droste, Z. Fülöp, D. Kószó and H. Vogler, *Finite-image property of weighted tree automata over past-finite monotonic strong bimonoids*, Theoretical Computer Science 919 (2022), 118–143, DOI [10.1016/j.tcs.2022.03.036](https://doi.org/10.1016/j.tcs.2022.03.036), arXiv [2106.15867](https://arxiv.org/abs/2106.15867), especially the introduction (actual author PDF [here](https://publicatio.bibl.u-szeged.hu/36192/1/last.pdf)). The authors distinguish the finite-image and preimage problems, recall the finite-image decision for rational-weighted **string** automata, and recall that finite-image series over commutative rings have the preimage property, including the tree case. Their tree decision results concern past-finite monotonic weight algebras; rational and general number-field weights with cancellation are outside that premise. The result below extends the decision to these field-weighted trees, not the already known preimage conclusion or the classical string decision.

The matrix-language application is a distinct finite-image problem related to the broader matrix Zariski-closure question studied by R. Ait El Manssour, M. Naraghi, M. Shirmohammadi and J. Worrell, *Algebraic closure of matrix sets recognized by 1-VASS*, SODA 2026, DOI [10.1137/1.9781611978971.189](https://doi.org/10.1137/1.9781611978971.189), arXiv [2507.09373](https://arxiv.org/abs/2507.09373). We do not infer full closure computability from the finite-image decision. It also differs from the prior invertible-letter closure result in our Benso–Worrell manuscript, immutable [c3283c94642e4bcc6f1ded2f0fad1221f4cc178a](https://github.com/blakestone-x/math/blob/c3283c94642e4bcc6f1ded2f0fad1221f4cc178a/Theoretical-Computer-Science/BensoWorrell-ContextFreeMatrixZariskiClosure-InvertibleLetters-QuantumIntersectionDecidability-20261231/paper.md): the present result allows arbitrary singular letters but addresses finiteness only.

## 2. Main theorem

Let \(K\) be any explicitly given number field, with degree \(e=[K:\mathbb Q]\). A matrix or transformation is called periodic if its positive powers form a finite set; it need not be invertible. A semigroup is periodic if every element is periodic.

**Theorem 1.** For a finite weighted tree automaton over \(K\), the following are equivalent:

1. Its scalar output image is finite.
2. Its reachable and observable quotient has finite set of reachable vectors.
3. Every one-hole context operator on that quotient is periodic.
4. On the quotient of dimension \(d>0\), every one-hole context matrix \(C\) satisfies
   \[
   C^{d+L}=C^d,\qquad L=\operatorname{lcm}(1,2,\ldots,2e^2d^2).
   \tag{1}
   \]
   When \(d=0\), the image is contained in \(\{0\}\), and no test is needed.

These conditions are decidable by exact arithmetic in \(K\). If they hold, the set of reachable vectors, the exact finite image and an equivalent crisp-deterministic weighted finite tree automaton are computable.

There is also an explicit, coefficient-independent height bound. Let \(T(e,d)\) be the number
\[
T(e,d)=\sum_{m=1}^{e}m\prod_{j=1}^{m}\left(2\binom mj d^j+1\right),
\quad B=T(e,d)^{d^2}.
\tag{2}
\]
For \(K=\mathbb Q\), one may use \(T=2d+1\) in (2). If the image is finite, every reachable quotient vector, and therefore every output value, is attained by a tree of height at most
\[
H=(2d)^{3B}.
\tag{3}
\]
Height is the number of edges on a longest root-to-leaf path. These bounds are intentionally coarse; they establish uniform effective finiteness, not optimal complexity.

**Theorem 2.** Given a context-free grammar \(G\), a number field \(K\) and an arbitrary morphism \(\phi:\Sigma^*\to K^{m\times m}\), it is decidable whether \(\phi(L(G))\) is finite. If finite, its entire set of matrices is computable. In particular, its zero-dimensional affine Zariski closure in this case is effectively known. No invertibility assumption is imposed on the letter matrices.

The proof begins with a semigroup statement independent of automata.

## 3. Uniform deletion in periodic matrix semigroups

**Lemma 3 (bounded subsequence products).** Let \(S\subseteq K^{d\times d}\), \(d\ge1\), be a periodic multiplicative semigroup, not necessarily finitely generated. For every finite sequence \(A_1,\ldots,A_h\in S\), a subsequence in the original order of at most \(H\) factors has the same product, with \(H\) from (3). For a nonempty original sequence, one can choose a nonempty subsequence.

Two previous ingredients are classical: Simon–Kufleitner's factorization forest theorem for a homomorphism into a finite semigroup (height at most three times its cardinality), and elementary trace methods for finite/periodic matrix semigroups. Uniform diameter bounds for finite rational matrix semigroups with respect to arbitrary generating sets were studied by G. Bumpus, C. Haase, S. Kiefer, P. Stoienescu and J. Tanner, *On the size of finite rational matrix semigroups*, ICALP 2020, DOI [10.4230/LIPIcs.ICALP.2020.115](https://doi.org/10.4230/LIPIcs.ICALP.2020.115), arXiv [1909.04756](https://arxiv.org/abs/1909.04756). Their abstract bounds the length of a shortest product; the statement here specifically retains a subsequence of the supplied word, in its original order, which is the property needed for deletion of tree contexts. Further, R. Ait El Manssour, R. Guttenberg, N. Lhote, M. Shirmohammadi and J. Worrell, *Revisiting Finiteness of Matrix Monoids*, ICALP 2026, DOI [10.4230/LIPIcs.ICALP.2026.158](https://doi.org/10.4230/LIPIcs.ICALP.2026.158), Section 3.2 Theorem 5 uses finite-monoid Ramseyan forests, Lemma 8 chooses a subsequence preserving kernel and image, and Proposition 9 allows repetitions and rearrangements in obtaining a short product. Their Section 4 Lemma 10 and Theorem 11 use the same classical trace-range and semisimple trace-pairing mechanism. The present proof uses that classical core but gives exact equality by order-preserving factor deletion in an arbitrary periodic semigroup, which need not itself be finite. These are also closely related to the stable-matrix factorization trees in Section 3 of Ait El Manssour–Naraghi–Shirmohammadi–Worrell (SODA 2026, above). We give all algebraic steps of the particular deletion property used here.

### 3.1. A bounded finite diagonal quotient

Adjoin the identity to \(S\) if needed. Choose a composition flag
\[
0=V_0\subset V_1\subset\cdots\subset V_b=K^d
\]
of common invariant subspaces for the unital \(K\)-algebra spanned by \(S\). Each \(V_i/V_{i-1}\) is a nonzero irreducible module of dimension \(d_i\), with \(\sum_i d_i=d\). In an adapted basis every matrix is block upper triangular, and its diagonal blocks act on the irreducible quotients. Taking all diagonal blocks is a semigroup homomorphism.

Fix one diagonal block dimension \(u=d_i\) and let \(S_i\) be the diagonal image. It is still periodic. The unital algebra \(\mathcal A=\operatorname{span}_K S_i\subseteq \operatorname{End}_K(K^u)\) is finite dimensional and acts faithfully and irreducibly. Its Jacobson radical \(J\) is nilpotent. Since \(J K^u\) is invariant, it is zero or all of \(K^u\); the latter would imply \(J^qK^u=K^u\) for every positive \(q\), contradicting nilpotence. Thus \(J K^u=0\) and faithfulness implies \(J=0\).

The trace pairing \((X,Y)\mapsto\operatorname{tr}(XY)\) on \(\mathcal A\) is nondegenerate. Indeed a finite-dimensional semisimple algebra over a characteristic-zero field is separable. Over an algebraic closure it is a direct sum of full matrix algebras, and the extended faithful representation is the direct sum of ordinary simple modules with positive integer multiplicities, at least one copy of each simple module. The trace pairing is therefore the direct sum of the usual nondegenerate matrix trace pairings multiplied by positive integers, hence nondegenerate in characteristic zero. Nondegeneracy descends to \(K\).

Choose a \(K\)-basis \(D_1,\ldots,D_s\in S_i\) of \(\mathcal A\), \(s\le u^2\). Each \(D\in S_i\) is uniquely determined by the tuple
\[
(\operatorname{tr}(D D_1),\ldots,\operatorname{tr}(D D_s)).
\tag{4}
\]
For any periodic \(u\times u\) matrix, every eigenvalue is zero or a root of unity: equality of two positive powers gives an annihilating polynomial \(X^a(X^{b-a}-1)\). Therefore its trace is an algebraic integer in \(K\), and the absolute value of each of its number-field conjugates is at most \(u\); this applies to all conjugate matrices as well because the same power equality holds under every embedding. Such traces lie in a finite set of size at most \(T(e,d)\). To see (2), the minimal polynomial of a trace has degree \(m\le e\) and integral coefficients; since every conjugate has modulus at most \(d\), its coefficient of degree \(m-j\) has absolute value at most \(\binom mj d^j\). There are at most the product in (2) possible monic coefficient vectors, each with at most \(m\) roots. In the rational case the trace is an integer between \(-d\) and \(d\).

Every \(D D_j\) is in \(S_i\), so (4) proves \(|S_i|\le T(e,d)^{u^2}\). The combined diagonal image \(Q\) consequently has size at most
\[
\prod_i T(e,d)^{d_i^2}\le T(e,d)^{d^2}=B.
\tag{5}
\]
This argument bounds the diagonal quotient even if \(S\) itself is infinite (for example an infinite set of rank-one right-zero matrices).

### 3.2. Products in a single idempotent fiber

Fix an idempotent of \(Q\), represented by diagonal blocks \(E_1,\ldots,E_b\), each idempotent on its respective quotient. Let
\[
r=\sum_i\operatorname{rank}(E_i).
\]
Every factor in the inverse image of this idempotent has exactly these diagonal blocks, and every nonempty product of such factors lies in the same inverse image.

We claim that any product of at least \(d\) factors in this fiber has rank exactly \(r\). The lower bound is elementary block triangularity: for each \(E_i\), choose a nonzero minor of its rank, then combine these row and column positions to get a square block upper triangular minor of rank \(r\) with nonzero determinant.

For the upper bound, apply a sequence of \(d\) such matrices to an arbitrary column vector, in the actual application order (right to left in a written matrix product). Call the greatest index of a nonzero block of a vector its leading index. A block-upper-triangular matrix cannot increase this index. If the current leading block is \(j\) with value \(x\), its next value in that block is exactly \(E_jx\), because all higher blocks are zero. If \(E_jx\ne0\), that leading value is thereafter unchanged in every remaining step: it lies in \(\operatorname{im}E_j\) and each factor has the same \(E_j\). If \(E_jx=0\), the leading index strictly decreases or the vector becomes zero. There can be at most \(b\le d\) strict decreases before the vector vanishes. Hence after \(d\) steps every nonzero output vector has its leading block in the corresponding \(\operatorname{im}E_j\setminus\{0\}\). The linear projection which takes the \(E_i\)-component of each block is injective on the image of the product: a nonzero image vector has a nonzero projected leading block. Its target has dimension \(r\), so the image dimension is at most \(r\). The argument also applies to any greater number of steps.

A rank-\(r\) product in the fiber is an idempotent matrix. Its diagonal blocks show that its characteristic polynomial has precisely \(r\) roots 1 counted with multiplicity and \(d-r\) roots 0. Its periodicity excludes any Jordan block of size greater than one at eigenvalue 1, since in characteristic zero \(X^a(X^{b-a}-1)\) has a simple root there. Thus the 1-primary space has dimension \(r\) and the matrix is the identity on it. Its total rank is \(r\), so its restriction to the 0-primary space has rank zero. It acts there as zero. This proves idempotency, including the case \(r=0\).

Suppose \(C_1,\ldots,C_k\) are factors in this one fiber and \(k>2d\). Write
\[
P=C_1\cdots C_d,\qquad
R=C_{d+1}\cdots C_{k-d},\qquad
Q'=C_{k-d+1}\cdots C_k.
\]
Then \(P,Q',PRQ',PQ'\) all have rank \(r\). Both \(PRQ'\) and \(PQ'\) are idempotents. Their images are contained in \(\operatorname{im}P\) of dimension \(r\), so are equal to it. Their kernels contain \(\ker Q'\) of dimension \(d-r\), so are equal to it. An idempotent is uniquely determined by its image and kernel, as the projection onto the former along the latter. We conclude
\[
C_1\cdots C_k=PRQ'=PQ'.
\tag{6}
\]
Thus the middle factors can simply be deleted, preserving the original order and the exact product. This is the decisive distinction from an arbitrary short alternative product.

### 3.3. Factorization forest

Apply the Simon–Kufleitner factorization forest theorem to the nonempty word \(A_1\cdots A_h\) over the finite set of factors appearing in the word, under the homomorphism into \(Q\). We use its usual formulation: a rooted ordered tree of height at most \(3|Q|\) has the letters as leaves in order; every internal node has either two children or at least three children whose products all map to one common idempotent in \(Q\). See I. Simon, *Factorization forests of finite height*, Theoretical Computer Science 72 (1990), 65–94, DOI [10.1016/0304-3975(90)90047-L](https://doi.org/10.1016/0304-3975(90)90047-L), whose original bound was \(9|Q|\), and M. Kufleitner, *A Proof of the Factorization Forest Theorem*, arXiv [0710.5130](https://arxiv.org/abs/0710.5130), for the \(3|Q|\) bound used here. Only the finite diagonal quotient is used, not finiteness of \(S\).

At each idempotent node having more than \(2d\) children, equation (6) deletes all except its first \(d\) and last \(d\) children, preserving its matrix product. At binary nodes and smaller idempotent nodes retain all children. Recursively compress the retained children in exactly the same fashion. Node products are preserved by induction, and the retained leaves form a subsequence in the original order. The resulting tree has branching at most \(2d\), depth at most \(3|Q|\le3B\), and at least one leaf. It therefore has at most \(H=(2d)^{3B}\) leaves. This proves Lemma 3.

## 4. Minimal observable quotient and the context monoid

A one-hole context is a finite ranked tree with precisely one leaf position replaced by a distinguished hole; other leaves and subtrees are ordinary ground trees. Substitution at the hole defines a linear map on \(V_0\), because the transitions are multilinear and the hole occurs exactly once. Write \(M_c\) for this linear map. The empty context consisting only of the hole is the identity. Pasting contexts multiplies their matrices.

First compute the reachable space
\[
W=\operatorname{span}_K\{v(t):t\in\mathcal T_\Sigma\}\subseteq V_0.
\]
If there are no ground trees, output image is empty and the decision is immediate. Otherwise initialize a space with the nullary transition vectors and repeatedly adjoin each \(F_a(w_1,\ldots,w_k)\) applied to basis tuples of the current span, continuing until stable. The space can increase in dimension at most \(n\) times. By multilinearity it then contains the value of every ground tree. Conversely every added vector is a linear combination of reachable vectors, by expansion of the basis vectors and application of the root symbol to the resulting ground trees. This proves the equality and computability.

Let
\[
N=\{w\in W:\ell M_c w=0\text{ for every one-hole context }c\}.
\]
This subspace is also computable. For each transition and slot, substitute arbitrary basis vectors of \(W\) in the remaining slots, forming a finite list of elementary linear maps on \(W\). The row space generated by \(\ell|_W\) under repeated precomposition with these maps is the span of all \(\ell M_c|_W\). For one inclusion, every actual elementary context uses ground sibling vectors and is a linear combination of the listed maps. For the reverse inclusion, each listed elementary map is a linear combination of actual elementary contexts because those basis vectors lie in the reachable span. Expanding products gives both inclusions. Iterative row-space saturation terminates in dimension at most \(\dim W\), and \(N\) is its annihilator.

The transition maps descend to \(V=W/N\). To check well-definedness, if one argument changes by \(u\in N\) while the others lie in \(W\), multilinearity and the previous span argument express its output change as a linear combination of \(M_c u\) for elementary contexts. Every \(M_c\) preserves \(N\): pairing with an arbitrary later \(\ell M_{c'}\) gives zero by context composition. Thus the output change lies in \(N\), and repeated single-argument replacements settle all slots. Output descends by the identity context. Ground-tree evaluations and scalar weights are unchanged under passage to the quotient.

Henceforth use this effective representation of dimension \(d\); its reachable vectors span \(V\), and the context output forms span \(V^*\). Let
\[
S=\{M_c:c\text{ a one-hole context}\}\subseteq\operatorname{End}_K(V).
\]
It is a multiplicative monoid with identity, whose maps take each reachable vector to another reachable vector.

If the scalar output image \(F=f(\mathcal T_\Sigma)\) is finite, choose \(d\) context output forms \(\ell M_{c_1},\ldots,\ell M_{c_d}\) forming a basis of \(V^*\). Each reachable vector \(v\) is determined by the tuple \((\ell M_{c_i}v)_{i=1}^d\), whose entries all lie in \(F\). Thus there are at most \(|F|^d\) reachable quotient vectors. This proves (1)\(\Rightarrow\)(2) of Theorem 1 (the zero-dimensional case is immediate). The converse is immediate by taking their outputs.

If the reachable vector set is finite, every context permutes or maps this finite set into itself. The induced actions determine the context matrix on a spanning set, so the matrix monoid \(S\) is finite. It is therefore periodic. This proves (2)\(\Rightarrow\)(3); no invertibility of contexts is used.

## 5. Periodic contexts imply bounded tree height

Conversely assume every member of \(S\) is periodic. Fix any attainable vector \(v\in V\), and choose among its ground-tree representatives one with the least total number of nodes. Suppose it has a root-to-leaf path of length \(h>H\).

Along this path the tree evaluates as a product \(M_1\cdots M_h\) applied to the vector of the terminal leaf. Here each \(M_i\) is the elementary one-hole context given by the corresponding path vertex, its symbol and all its fixed off-path sibling subtrees. In the written product the outermost context is first. All \(M_i\) are in \(S\). By Lemma 3, one can delete some factors, retaining at most \(H<h\) of them in their original order and preserving the exact matrix product. Compose just the retained elementary contexts and fill with the same terminal leaf. This is a valid ranked ground tree, since each retained context is itself a tree with one hole. Its quotient evaluation is exactly \(v\). But at least one original path vertex and all its off-path sibling nodes have been deleted; no new node is inserted or duplicated. Its node count is strictly smaller. This contradicts minimality.

Therefore each reachable quotient vector is attained at height at most \(H\). Only finitely many ground trees over the finite ranked alphabet have that height bound, proving finiteness of the reachable set and (3)\(\Rightarrow\)(2). It proves the universal height bound as well. Notice why a bound on ordinary semigroup diameter would not by itself suffice: reordering or duplicating a context can enlarge the tree. The subsequence conclusion of Lemma 3 is what ensures a strict deletion.

## 6. Effective periodicity test and exact finite output

For a \(d\times d\) matrix over \(K\), periodicity is equivalent to (1). In fact, if it is periodic, its minimal polynomial divides \(X^d\) times a product of distinct cyclotomic-root factors for its nonzero eigenvalues. Each such eigenvalue is a root of unity of some order \(m\) with
\[
\varphi(m)=[\mathbb Q(\zeta_m):\mathbb Q]\le e d.
\]
The inequality follows since its degree over \(K\) is at most \(d\). The elementary bound \(\varphi(m)\ge\sqrt{m/2}\) follows from prime-power factorization: \(\varphi(p^a)=p^{a-1}(p-1)\ge p^{a/2}\) except for \(p=2,a=1\), which introduces at worst the factor \(1/\sqrt2\). Thus \(m\le2e^2d^2\), and every such order divides \(L\) in (1). The nilpotence index at zero is at most \(d\); the nonzero roots are simple because a power equality in characteristic zero has simple nonzero roots. Consequently \(C^{d+L}=C^d\). Conversely this equality directly implies a finite set of powers, by multiplying it repeatedly by \(C\). This proves equivalence of (3) and (4).

We give two exact decision procedures.

### 6.1. Direct context-identity procedure

A ranked tree automaton over \(\Sigma\cup\{\square\}\), adding one nullary hole symbol \(\square\), can compute both an ordinary tree vector and a one-hole matrix. Its vector space is
\[
U=V\oplus\operatorname{End}_K(V).
\]
For an ordinary nullary symbol \(a\), use \((F_a,0)\). For \(\square\), use \((0,I)\). At a \(k\)-ary symbol \(a\) with child pairs \((v_i,B_i)\), use the pair \((v,B)\) where
\[
 v=F_a(v_1,\ldots,v_k),\qquad
 B(z)=\sum_{i=1}^k F_a(v_1,\ldots,v_{i-1},B_i z,v_{i+1},\ldots,v_k).
\tag{7}
\]
This is multilinear in the pairs. By induction, a ground tree with zero holes evaluates to \((v(t),0)\); one with exactly one hole evaluates to \((0,M_c)\); and one with more than one hole evaluates to \((0,0)\). For the last assertion, if holes lie in different children, every summand in (7) has at least one other zero ordinary vector. If they lie in a single child with multiple holes, that child's two components are zero by induction. This also handles unary vertices, and the nullary cases initialize the induction.

Each entry of \(B^{d+L}-B^d\) is a polynomial in the coordinates on \(U\). Both terms have positive degree since \(d>0\), so this polynomial also vanishes on \(B=0\). Hence every context satisfies (1) if and only if every one of these entry-polynomials vanishes on the evaluations of all finite trees over the extended ranked alphabet.

For clarity, evaluating any scalar polynomial \(p\) of a vector tree automaton on all its tree values is effective. Let its total degree be at most \(r\). Take the direct sum of tensor spaces \(\bigoplus_{j=0}^r U^{\otimes j}\), with \(U^{\otimes0}=K\), and for each \(j\) use the \(j\)-fold tensor transition, rearranging the child tensor factors by the canonical permutations; on pure tensors of repeated vectors it outputs \(v(t)^{\otimes j}\). For \(j=0\) the transition is multiplication of child scalars and every nullary value is 1, so all trees evaluate to 1 in this block. The direct-sum transition uses each block separately and is multilinear in the full child vectors. A linear output form on this sum reads the polynomial \(p(v(t))\), since each monomial is a tensor coordinate and constants use degree zero. The reachable linear span of this enlarged tree automaton is computable by the saturation in Section 4. Its output is identically zero exactly when the linear form vanishes on the computed span. Apply this procedure to the finitely many entries of \(B^{d+L}-B^d\), or simultaneously check all their output forms.

This decides periodicity and therefore decides finite image, with no enumeration of all contexts or assumption of their effective Zariski closure.

If the answer is positive, enumerate all ground trees up to height \(H\) and compute their evaluations to obtain the whole finite reachable vector set. Alternatively, now knowing finiteness, iterate transitions on actual vectors until this finite set stabilizes; the result is the same. The scalar outputs are the desired finite image. Taking each reachable vector as a deterministic bottom-up state, the transition of a symbol on a tuple of states is its actual multilinear evaluation in the quotient. That vector belongs to the reachable set because representatives can be substituted under the symbol. Output weight of a state is its \(\ell\)-value. This produces the equivalent crisp-deterministic weighted tree automaton: transition weights are 0 or 1, and final state weights carry the scalar output. No prior claim is made that such deterministic representability follows first here; the new part is the decision/termination mechanism.

### 6.2. An alternative height-only decision

The uniform height theorem by itself already gives a decision, without computing context powers. Compute the finite list \(F_H\) of distinct outputs of all trees of height at most \(H\). Form the polynomial
\[
p(X)=\prod_{a\in F_H}(X-a).
\]
The product over the empty set is 1; the case of an empty ground-tree domain was already removed. A field has no zero divisors, so \(p(f(t))=0\) if and only if \(f(t)\in F_H\). Use the same tensor-power and span identity test. If the identity holds then the image is \(F_H\), hence finite. If the image is finite, Section 5 guarantees that identity. This yields the same decision and the exact output set even without the explicit power identity.

## 7. Context-free matrix images, including singular matrices

To prove Theorem 2, take a finite grammar with start nonterminal \(S_0\). Terminals evaluate through the given letter matrices, with the empty word mapped to the identity. Encode each production by a distinct ranked symbol whose number of children is the number of nonterminal occurrences on its right-hand side, in order. A valid complete derivation tree for that production has child derivations of exactly those required nonterminal types. The terminal strings between these children are fixed by the production.

On the direct sum
\[
V_0=\bigoplus_{A\in \mathcal N} K^{m\times m}
\]
define its symbol transition as follows. If the production is
\[
A\to u_0 B_1 u_1 \cdots B_k u_k,
\]
with each \(u_i\) a (possibly empty) terminal string, output zero in all summands except \(A\), where the value is
\[
\phi(u_0)X_{B_1}^{(1)}\phi(u_1)\cdots X_{B_k}^{(k)}\phi(u_k).
\tag{8}
\]
Here \(X_{B_i}^{(i)}\) is the \(B_i\)-component of the \(i\)-th child vector. In the nullary case the indicated constant is \(\phi(u_0)\). These maps are multilinear. Induction on the tree shows that for a well-typed derivation tree, it returns precisely the matrix of the yielded word in the summand of its root nonterminal; for an ill-typed tree it returns the zero vector. An actual zero matrix is indistinguishable from zero at this stage, which causes no problem: multiplying it in any slot makes all ancestor products zero, as required by the matrix morphism.

For every matrix coordinate \((i,j)\), choose the output as the \((i,j)\)-entry in the start summand. Over all ranked trees its scalar image is the set of that entry over \(\phi(L(G))\), possibly augmented by 0 from non-start or ill-typed trees. Thus Theorem 1 decides finiteness of each of these \(m^2\) coordinate sets. The entire matrix image is finite if and only if all its coordinate sets are finite. This proves the decision even with singular letter matrices.

If finite, we can recover the exact set, not merely a Cartesian-product superset. Compute the finite coordinate sets \(F_{ij}\), form their finite Cartesian product of matrix candidates \(D\), and test each \(X\in D\) for membership. The indicator of equality of one scalar coordinate with \(X_{ij}\), on the finite set \(F_{ij}\), is a univariate interpolation polynomial
\[
p_{ij}(z)=\prod_{a\in F_{ij}\setminus\{X_{ij}\}}\frac{z-a}{X_{ij}-a}.
\]
It is one at \(X_{ij}\) and zero at other values of that finite set. To remove spurious zero from invalid derivation trees, augment (8) with one extra typed scalar flag in each nonterminal summand. For each production, the parent flag in \(A\) is the product of its child flags of the required types (one for a nullary production), all other flags zero. The flag at \(S_0\) is one precisely for a valid start-rooted derivation tree and zero otherwise; it is independent of whether a valid matrix equals zero. This augmentation is still multilinear. On its outputs the scalar polynomial
\[
p_X=\text{start flag}\cdot\prod_{i,j}p_{ij}(z_{ij})
\]
equals 1 exactly on legitimate start derivations yielding \(X\), and equals zero otherwise. The universal-zero test from Section 6 decides whether such a tree exists: \(X\) belongs to the image exactly when the tested series is not identically zero. Thus the full finite matrix set is effectively recovered. If the grammar generates no words, the start flag is identically zero and the recovered set is empty.

Every finite set of \(K\)-points is an affine Zariski-closed set over \(K\) (also after base extension to an algebraic closure); it is the finite union of its singleton closed sets. Hence the finite case gives the actual zero-dimensional closure, apart from the conventional empty-set dimension. For an infinite matrix image over an algebraic closure, its Zariski closure cannot be zero dimensional, since an affine zero-dimensional algebraic set over an algebraically closed field is finite. We have therefore also decided whether the matrix-language closure is zero dimensional or empty. This does **not** provide equations of a positive-dimensional closure or decide arbitrary algebraic or semialgebraic intersection questions.

## 8. Consequences and scope

- Over the rational field, the proof directly answers finite image and crisp-deterministic representability for ordinary weighted tree automata with negative and fractional weights; it is not restricted to monotonic or positive semirings.
- Number-field weights give the same result, including algebraic real or complex coefficients in an explicitly given finite extension. Any finite list of algebraic coefficients can first be placed in a common effective number field.
- The proof permits all arities in a finite ranked alphabet and all singular context and letter transformations.
- It gives an exact local structural obstruction to finite image: there is an actual one-hole context whose matrix on the minimal observable quotient fails (1) whenever the image is infinite. The identity test is constructive in the sense that a failing evaluation of the extended tree automaton can be found by finite-tree enumeration, and it must be a one-hole context because any other hole count gives zero in (7).
- It preserves earlier classical results on rational weighted words, preimages of finite-image tree series, finite semigroup diameter, and the finite-dimensional linear-algebra identity test. The distinctive mechanism used here is the uniform **order-preserving deletion** for periodic matrix semigroups and its conversion into the bounded-height and periodic-context criteria for arbitrary algebraically weighted trees.

The source questions in the weighted tree language literature and the finite matrix-image decision are addressed precisely as stated above. We make no claim about fields of arbitrary characteristic, undecidable or open questions over general weight algebras, the general context-free matrix Zariski-closure problem, or a sharp numerical complexity bound.

\newpage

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
