# A sharp product witness and a Banach spectral-radius characterization of regularized Hadamard magic robustness

**Scope.** The exact unrestricted regularized robustness of the qubit Hadamard state is the question in QIQCOP op_0d94cb670442ccdc (https://qiqc-op.com/problem/op_0d94cb670442ccdc/). The question is based on Howard and Campbell [HC17] and Heinrich and Gross [HG19]. The live record gives the known multiplicative lower bound \((1+\sqrt2)/2\) and the empirical extrapolation about 1.283, not a proof of that limit. We develop a universal quadratically-normalized Hilbert–Schmidt compression inequality for stabilizer codes, an exact asymptotic complex-product dual interpretation of the regularized robustness, and an exact asymptotic value of the product/single-qubit-and-Bell-block approximation of [HG19, §4.2, Eqs. (39)–(41)]. Together they give a rigorous narrow bracket for the unrestricted problem. **No claim is made to determine the exact unrestricted value.** External recent source gate and independent cold audits required before any novelty claim.

## 1. The state and main results

Let \(X,Y,Z\) be the usual Pauli matrices and \(T_H=(X+Z)/\sqrt2\) the Hermitian unitary Hadamard matrix, itself a Clifford. Write
\[
 H_+=|h_+\rangle\langle h_+|=\tfrac12(I+T_H),\quad
 H_-=I-H_+,\quad
 |h_+\rangle=\cos(\pi/8)|0\rangle+\sin(\pi/8)|1\rangle .
\]
The robustness of magic on n qubits is the least \(\sum_\sigma |c_\sigma|\) over real signed decompositions \(\rho=\sum_\sigma c_\sigma \sigma\) in pure n-qubit stabilizer projectors. Denote this by \(\mathcal{R}_n(\rho)\) and
\[
 r_\infty=\lim_{n\to\infty}\mathcal{R}_n(H_+^{\otimes n})^{1/n}
     =\inf_{n\ge1}\mathcal{R}_n(H_+^{\otimes n})^{1/n}.
\]
The limit exists by tensor-product submultiplicativity (Fekete on logarithms). The target is the stated Hadamard edge-center state, not the face-center orbit with different conventions in some papers.

**Theorem 1 (stabilizer-code product compression).** For any n one-qubit Hermitian matrices \(A_i=a_i I+b_{i,x}X+b_{i,y}Y+b_{i,z}Z\), let
\[
 C(A_i)=\max\!\left\{|a_i|+\max_j|b_{i,j}|,
          \sqrt{a_i^2+\sum_j b_{i,j}^2}\right\}.
 \tag{1}
\]
For every stabilizer code subspace of dimension \(2^k\) on n qubits and any isometry \(V:\mathbb{C}^{2^k}\to(\mathbb{C}^2)^{\otimes n}\) onto that subspace,
\[
 \frac{\|V^\dagger(\bigotimes_i A_i)V\|_2}{\sqrt{2^k}}
     \le \prod_i C(A_i). \tag{2}
\]
Here ||·||_2 is the unnormalized Hilbert–Schmidt norm. This is a norm estimate valid on every code, not a bound on unsigned Pauli weight enumerators. An immediate consequence is the absolute dual constraint on every pure stabilizer state (k=0).

For \(A=I+s(X+Z)\), \(s\ge0\), put
\(C_s=\max(1+s,\sqrt{1+2s^2})\). Then
\[
  \max_{\sigma\in\mathrm{Stab}_n}|\operatorname{Tr}(\sigma A^{\otimes n})|
       \le C_s^n,
\tag{3}
\]
with equality for every even n (and every n if \(s\le2\)). The optimizing tensor-product witness for the Hadamard state among these real symmetric \(A\)'s is at \(s=2\), giving
\[
 \mathcal{R}_n(H_+^{\otimes n})\ \ge\
       \left(\frac{1+2\sqrt2}{3}\right)^n\qquad(n\ge1).
 \tag{4}
\]
The same proof supplies a family of arbitrary single-qubit state product lower bounds by optimizing (1).

**Theorem 2 (exact asymptotic reduction to complex product witnesses).** For complex scalars u,v, set \(D(u,v)=uH_+ +vH_-\). Let
\[
 \mathcal{K}=\left\{(u,v)\in\mathbb{C}^2:
      |\operatorname{Tr}(\sigma D(u,v)^{\otimes m})|\le1\
        \text{ for all }m\ge1,\ \sigma\in\mathrm{Stab}_m\right\}.
\]
Then \(\mathcal{K}\) is compact and
\[
       r_\infty=\max_{(u,v)\in\mathcal{K}}|u| .
 \tag{5}
\]
Theorem 2a below extends the same exact complex-product-dual characterization to arbitrary finite local dimension and state for every finite-per-degree tensor/permutation-closed spanning free-state family. This is an exact dual characterization of the *regularized* quantity. It does not assert that finite-copy dual optimizers have product form, and the maximizing complex functional need not be a physical Hermitian observable. A complex product functional still gives a rigorous lower bound on the real signed-decomposition norm by taking absolute values.

**Theorem 3 (exact upper hierarchy limit and global bracket).** Let \(r_n^{\{1,2\}}\) be the restricted robustness using products of the two signs of one-qubit X-axis stabilizers and the two correlated/anticorrelated Bell stabilizers, with arbitrary local Hadamard twirls and permutations. This is exactly the single/Bell-block projected family of [HG19, Eq. (39)], in our equivalent coordinate convention. For \(p=(2+\sqrt2)/4,\ q=(2-\sqrt2)/4\), let \(U_*\) be the unique real root on \([1.64,1.66]\) of
\[
 U^2\left[\left(U-\frac1U\right)^2+
     64\left(1-p^2U-\frac{q^2}{U}\right)^2-4\right]=0 .
 \tag{6}
\]
This is a quartic polynomial equation after clearing the displayed denominators. Then
\[
 \lim_{n\to\infty}(r_n^{\{1,2\}})^{1/n}
       =\sqrt{U_*}.
 \tag{7}
\]
In particular the restricted problem is well-defined and feasible at every n, independently of numerical conditioning. The unrestricted robustness satisfies
\[
 \boxed{\quad
  1.2761423749\ldots=\frac{1+2\sqrt2}{3}
       \ \le r_\infty\ \le\
       \sqrt{U_*}=1.2836407269\ldots .
       \quad} \tag{8}
\]
The upper value is the exact asymptotic exponent of the restricted single/Bell family, not an asserted exact unrestricted upper equality. The lower bound is an unconditional all-n inequality. No numerical optimization is needed. The rational checker at the end certifies \(1.283640726<\sqrt{U_*}<1.283640727\).

[HG19, printed pp. 16–18] explicitly introduced the single/Bell projected polytope, reported an empirical restricted exponent \(1.2829\pm0.0017\), and noted numerical infeasibility for n>26. Equation (7) is an analytic value for their restricted regularization, not a claim to introduce the restricted polytope. The exact unrestricted exponent remains open in this work.

## 2. Proof of the stabilizer-code compression theorem

We prove (2) by induction on n, including arbitrary k and arbitrary code basis. A stabilizer code is the common +1 eigenspace for a group of commuting signed Pauli strings not containing −I. If the group has n−k independent binary labels, its order is \(2^{n-k}\) and the code dimension is \(2^k\) (the usual group average projector has that trace). Pure Clifford stabilizer states in the problem are included; no assumption that a specific computational basis of the code is used is needed because the Hilbert–Schmidt norm is invariant under code-basis changes. The empty system has dimension1 and the estimate is equality.

Isolate the first qubit with local matrix A. In any Pauli-eigenbasis, the magnitudes of the two diagonal entries of A are at most \(|a|+\|b\|_\infty\), while the two offdiagonal magnitudes are \(\sqrt{b_j^2+b_l^2}\le\|b\|_2\). Here j,l are the other two Bloch axes, and changing phases of the basis vectors does not change these magnitudes. Thus every entry in every Pauli basis has modulus at most C(A). Also \(\|A\|_2/\sqrt2=\sqrt{a^2+\|b\|_2^2}\le C(A)\). Local Clifford basis changes preserve C(A). Let \(B=\bigotimes_{i=2}^n A_i\).

Map the binary stabilizer labels to their first-qubit Pauli label in \(\mathbb{F}_2^2\). The image has dimension 0, 1 or 2. If there is a local signed stabilizer supported on the first qubit alone, it must be some nontrivial Hermitian Pauli up to sign (two anticommuting local stabilizers cannot coexist). Every other stabilizer either acts as identity there or has the same Pauli direction, since it commutes with that local generator. Multiply generators by the latter as needed to eliminate their first-qubit action. The code is then a tensor product of a Pauli eigenvector on the first qubit and a rest stabilizer code of dimension \(2^k\); compressed A is a scalar of modulus≤C(A) and induction proves the claim. We henceforth suppose no local stabilizer supported there exists.

**Image dimension zero.** All generators act trivially on the first qubit, so the code is the full first-qubit tensor a rest stabilizer code of dimension \(2^{k-1}\). The normalized Hilbert–Schmidt norm of a tensor product multiplies exactly, and the one-qubit normalized norm is at most C(A). Induction gives (2).

**Image dimension one.** After a local Clifford basis change on the first qubit, the nonzero image label is Z. The subgroup of generators acting as identity there gives a stabilizer code \(\mathcal{C}_0\) on the remaining n−1 qubits of dimension \(2^k\), since its binary rank is n−k−1. Choose a remaining independent generator \(Z\otimes L\), incorporating any sign into the signed Hermitian Pauli L. It commutes with the rest-code stabilizers, and its logical restriction to \(\mathcal{C}_0\) is a nontrivial Hermitian Pauli involution. To see it is nontrivial (not a scalar), one may use the standard binary stabilizer quotient: the normalizer labels commuting with the isotropic rest group, modulo that group, form a nondegenerate symplectic space; any nonzero class has an anticommuting class that acts on the rest code, so it cannot be scalar. A zero class, including its sign, would multiply by a rest stabilizer to give a local ±Z generator, which was excluded. Thus its + and − eigenspaces have equal dimensions (an anticommuting logical maps one to the other), though equality of dimensions is not needed for the norm calculation. Denote their orthogonal projections on \(\mathcal{C}_0\) by \(P_+,P_-\).

The full code is isometric to \(\mathcal{C}_0\) via \(w\mapsto |0\rangle P_+w+|1\rangle P_-w\). Let \(M\) be the compression of B to \(\mathcal{C}_0\). In the block decomposition by \(P_\pm\), the new compression has blocks
\[
    A_{ij} P_i M P_j\qquad(i,j\in\{+,-\}),
\]
where \(A_{ij}\) are entries in the first-qubit Z basis. Orthogonality of these matrix blocks for the Hilbert–Schmidt inner product shows the norm squared is \(\sum_{i,j}|A_{ij}|^2\|P_iMP_j\|_2^2\le C(A)^2\|M\|_2^2\). Both the initial code and \(\mathcal{C}_0\) have dimension \(2^k\); dividing by its square root and applying induction proves (2).

**Image dimension two.** Choose independent stabilizer generators \(X\otimes L_X\) and \(Z\otimes L_Z\), signs incorporated into L's, because both those first-qubit labels are in the image. The remaining kernel on n−1 qubits defines a stabilizer code \(\mathcal{C}_0\) of dimension \(2^{k+1}\), having binary stabilizer rank n−k−2. Both L's preserve this code because the full generators commute with the kernel. Their logical restrictions anticommute because X and Z anticommute locally and the full generators commute; they are Hermitian involutions (choose Hermitian tensor factors and signs). Hence there exists a unitary identification of \(\mathcal{C}_0\) with one logical qubit tensor a \(2^k\)-dimensional space, under which \(L_X=X\otimes I\) and \(L_Z=Z\otimes I\): diagonalize \(L_Z\), use \(L_X\) to map its positive eigenspace unitarily to its negative eigenspace, and take paired bases. No Clifford property of this identification is necessary because induction is invariant under arbitrary basis changes. In these coordinates the full code consists of the Bell vector
\[
 |\Phi_+\rangle=\frac{|00\rangle+|11\rangle}{\sqrt2}
\]
on the first physical and first logical rest qubit, tensor the remaining \(2^k\) space: it is the joint +1 space of \(X\otimes X\) and \(Z\otimes Z\). All signs were included so these equations are exact.

Write the compression M of B to \(\mathcal{C}_0\) in two-by-two matrix blocks \(M_{ij}\) of size \(2^k\). Compression onto the Bell pair is the matrix
\[
 N=\frac12\sum_{i,j=0}^1 A_{ij}M_{ij}.
\]
This follows by expanding the Bell vector; transposing a matrix convention would exchange i,j and leave the norms unchanged. Hilbert–Schmidt Cauchy–Schwarz (or the triangle bound followed by scalar Cauchy) gives
\[
 \|N\|_2\le\tfrac12 \|A\|_2
       \left(\sum_{i,j}\|M_{ij}\|_2^2\right)^{1/2}
       =\tfrac12\|A\|_2\|M\|_2 .
\]
Divide by \(\sqrt{2^k}\) to obtain the factor \(\|A\|_2/\sqrt2\le C(A)\) times \(\|M\|_2/\sqrt{2^{k+1}}\), to which the induction applies. This completes every case.

Equivalently the elementary stabilizer quotient fact used in the rank-one case follows directly from binary Pauli linear algebra: if W is the isotropic binary label space of the stabilizer, then W lies in \(W^\perp\), and the alternating nondegenerate form induces a nondegenerate alternating form on \(W^\perp/W\), since \((W^\perp)^\perp=W\). The sign of the Pauli lift merely changes the logical eigenspace sign and does not affect anticommutation or the rank count. Every stabilizer element is a signed Hermitian Pauli because a non-Hermitian Pauli has square −I and cannot belong to the group. These observations cover all degenerate cases k=0 and k=n (some image cases are then absent automatically).

## 3. Sharp real product-witness norm and improved lower bound

For \(A=I+s(X+Z)\), (1) becomes \(C_s=\max(1+s,\sqrt{1+2s^2})\). The two expressions cross at s=2 (and s=0), so the first dominates for 0≤s≤2, the second for s≥2. A product of one-qubit \(+X\) eigenstates has expectation \((1+s)^n\). For the Bell vector \(|\Phi_+\rangle\), since A is real symmetric,
\[
 \langle\Phi_+|A\otimes A|\Phi_+\rangle
     =\tfrac12\operatorname{Tr}(A^T A)=1+2s^2.
\]
Products of Bell pairs are stabilizer states, achieving \(C_s^n\) at every even n in the second range. Together with (2) this proves (3) and its stated equalities. For odd n in the second range (3) remains an upper bound; combining Bell pairs with one \(+X\) state shows the same exponential factor asymptotically. We do not assert the exact odd-n maximum for s>2.

Since \(\operatorname{Tr}(H_+ X)=\operatorname{Tr}(H_+ Z)=1/\sqrt2\), the normalized witness \(A^{\otimes n}/C_s^n\) evaluates on the target as \(((1+\sqrt2 s)/C_s)^n\). Dual feasibility follows from (3). In detail, for any signed decomposition into pure stabilizers the target evaluation in absolute value is at most \(\sum|c_\sigma|\), by the triangle inequality and the bound one on individual absolute witness evaluations. Thus
\[
 \mathcal{R}_n(H_+^{\otimes n})\ge ((1+\sqrt2 s)/C_s)^n.
\]
On [0,2], the ratio \((1+\sqrt2s)/(1+s)\) is strictly increasing. On [2,∞) its derivative has sign \(\sqrt2-2s<0\) (differentiate against \(\sqrt{1+2s²}\)); hence s=2 maximizes it. This proves (4). The value is strictly greater than the [HC17] multiplicative Pauli norm factor \( (1+\sqrt2)/2\): compare after multiplying denominators, since \(2(1+2\sqrt2)>3(1+\sqrt2)\) iff \(\sqrt2>1\).

For an arbitrary one-qubit density matrix \(\rho=(I+r\cdot\sigma)/2\), (2) also yields the all-n lower bound
\[
 \mathcal{R}_n(\rho^{\otimes n})^{1/n}
 \ge \max\{a+r\cdot b: a+\|b\|_\infty\le1,\ a^2+\|b\|_2^2\le1,\ a\ge0\}.
\tag{9}
\]
The compact feasible set follows from (1), and a≥0 may be imposed for maximizing the displayed real support functional (replacing any negative a by −a preserves C and improves the objective). No claim of optimality of (9) over all possible tensor-product witnesses outside the symmetric \(s\)-family or over all finite-copy witnesses is needed. Indeed the real symmetric witness parent result (4) is already enough for the lower endpoint of (8).

## 4. Twirled polynomials and a graded Banach algebra lemma

Let \(\mathcal{T}_n\) be the twirl averaging independently the conjugation by \(T_H\) on every qubit and then uniformly averaging all n-qubit coordinate permutations. All these unitaries are Clifford; \(\mathcal{T}_n\) fixes \(H_+^{\otimes n}\), maps a stabilizer projector to a finite convex combination of stabilizer projectors, and projects onto density operators diagonal in the H± product eigenbasis and invariant under permutations. This follows because the one-qubit average \(M\mapsto(M+T_H M T_H)/2\) kills precisely the offdiagonal H-eigenbasis entries.

For such a symmetric diagonal operator F, associate its homogeneous polynomial of degree n by
\[
 P_F(u,v)=\operatorname{Tr}\big(F D(u,v)^{\otimes n}\big)
  =\sum_{j=0}^n w_j u^{n-j}v^j,\qquad D(u,v)=uH_++vH_-,
 \tag{10}
\]
where \(w_j\) is the total diagonal weight of outcomes with j minus signs. This is an injective linear map on the symmetric diagonal operator space: every diagonal entry of weight j is \(w_j/\binom nj\). In particular the target maps to \(u^n\). The same polynomial for any not-yet-twirled state σ equals that for \(\mathcal{T}_n(\sigma)\), since \(D^{\otimes n}\) is invariant under these unitary conjugations. For a tensor product, the polynomial multiplies exactly, and final permutation twirling has no effect on it. In particular products of stabilizer polynomials are themselves projected stabilizer polynomials (the untwirled tensors are pure stabilizers).

The robustness equals the minimal real coefficient l¹ norm of linear combinations of the degree-n stabilizer polynomials representing \(u^n\). One direction follows by twirling an arbitrary original decomposition. Conversely any such polynomial identity is a density-operator identity after twirling, by injectivity of (10); expand every twirled projector as its finite stabilizer mixture. The l¹ norm does not increase, and the target is fixed. Hence the two optimal norms agree exactly. Complex coefficients do not reduce this norm: all polynomial coefficients of projectors are real, and taking real parts coefficientwise preserves the real target identity and decreases or preserves the l¹ cost.

Here is the precise algebraic mechanism for the limit. Suppose \(\mathscr G\) is any family of nonzero homogeneous polynomials in u,v, each with positive integer degree, finite at each degree, and containing two independent linear forms. Define \(\mathscr M\) to be the free commutative monoid of finite products of formal generators indexed by \(\mathscr G\), with identity the empty product and additive degree. Its complex ℓ¹ convolution algebra \(\ell^1(\mathscr M)\) (ordinary sums over the countable monoid) is a unital commutative Banach algebra, since the convolution l¹ estimate follows by summing pairs of monoid elements. The formal finite monomial sums embed as a dense polynomial subalgebra, and evaluation of each generator at its corresponding polynomial defines an algebra homomorphism on these finite sums into \(\mathbb{C}[u,v]\). Let \(\mathcal{I}\) be the norm closure of the kernel of this polynomial evaluation. It is a closed ideal in \(\ell^1(\mathscr M)\): the kernel is a homogeneous algebraic ideal, and multiplication is continuous, with finite sums dense. The map projecting onto a fixed degree is a contractive linear projection that preserves the algebraic kernel, because distinct homogeneous degrees are independent. It thus preserves \(\mathcal{I}\). Every fixed degree subspace of the monoid algebra is finite dimensional: each generator has positive degree, there are finitely many generators of degree ≤n, and each exponent is bounded by n. Consequently on degree n the part of \(\mathcal{I}\) equals exactly the finite-dimensional algebraic kernel of the polynomial evaluation (closure of that subspace is itself). To verify both inclusions, project approximating elements of the algebraic kernel onto degree n and take their limit, and note every degree-n kernel element is already in the algebraic kernel. In particular the degree-zero class of the unit does not vanish.

Let \(\mathcal{A}=\ell^1(\mathscr M)/\mathcal{I}\), a nonzero unital commutative Banach algebra. The classes \(\mathfrak{u},\mathfrak{v}\) corresponding to the two linear variables are well-defined by the invertible linear span of the two linear generators. Since polynomial evaluation respects relations, every generator class is its displayed polynomial in \(\mathfrak{u},\mathfrak{v}\). The quotient norm of the class of \(u^n\) is exactly the minimum l¹ norm of expressions using degree-n formal monomials evaluated as products of polynomials from \(\mathscr G\). To see this, representatives of the class may lie in the full algebra, but projecting each representative to degree n cannot increase the norm and does not change its class difference from a fixed degree-n representative (the ideal is preserved). Now minimize in the finite-dimensional degree n space; equality of its ideal with the algebraic kernel proves the claim. If all polynomial coefficients are real, complex and real minima for \(u^n\) agree by taking real parts, as above.

Every nonzero multiplicative complex character of \(\mathcal{A}\) is contractive (standard unital complex Banach algebra theory; its value lies in the element spectrum). In particular its values (u,v) on \(\mathfrak{u},\mathfrak{v}\) obey \(|G(u,v)|≤1\) for every \(G\in\mathscr G\), since the generator has a norm-one representative. Conversely any pair satisfying these inequalities defines a bounded multiplicative evaluation on \(\ell^1(\mathscr M)\): give each monomial the product of its generator evaluations, of modulus≤1, then extend by absolute summation. Multiplicativity follows by absolute convolution summation. It kills the algebraic kernel and hence its closure, so descends to a character on \(\mathcal{A}\), taking the identity to1. Thus the characters correspond exactly to the compact set
\[
 K_{\mathscr G}=\{(u,v)\in\mathbb{C}^2:\ |G(u,v)|≤1\ (G\in\mathscr G)\}.
\tag{11}
\]
Compactness follows because the two independent linear constraints bound u,v, all other constraints are closed, and the set is nonempty (e.g. (0,0)). There are no other characters: values on generators determine the values on the dense polynomial subalgebra and then on every element by continuity.

The standard spectral-radius formula and commutative character description of the spectrum now give
\[
 \lim_{n\to\infty}\|\mathfrak{u}^n\|_{\mathcal{A}}^{1/n}
   =r_{\mathcal{A}}(\mathfrak{u})
   =\max_{\chi\text{ character}}|\chi(\mathfrak{u})|
   =\max_{(u,v)\in K_{\mathscr G}}|u|.
 \tag{12}
\]
No semisimplicity or convergence of an infinite-degree numerical optimization is used. The formula applies to arbitrary complex commutative unital Banach algebras, including quotients with nonzero radical. Standard facts used are the spectral-radius formula \(r(a)=\lim\|a^n\|^{1/n}\) and the identification of spectrum of one element with the values of multiplicative characters (maximal ideals give complex scalars by Gelfand–Mazur). Both are classical normed-algebra theorems.

For the full Hadamard robustness take all pure stabilizer polynomials in all degrees as \(\mathscr G\) (finite at each degree; identical polynomials may be indexed separately or not). It contains two independent linear forms, obtained from ±X stabilizers. Products of elements from \(\mathscr G\) give other stabilizer polynomials, and every degree-n stabilizer polynomial is itself an available generator. Thus the degree-n quotient norm in (12) is exactly \(\mathcal{R}_n(H_+^{\otimes n})\), with no change in l¹ cost if a monomial is replaced by its corresponding single stabilizer polynomial. Applying (12) proves (5). This also proves that arbitrary finite-copy real dual witnesses cannot asymptotically beat the best globally feasible **complex scalar product witness** in the definition of \(\mathcal{K}\), even though proving that feasibility at a given pair still requires all blocks.

The same argument applies to any finite or countable restricted product-block family containing the two linear forms and finite at each degree. Its regularized restricted norm is exactly (12), with only its own generators' constraints. In particular finite-block approximate hierarchies reduce to compact finite polynomial character constraints. We do not interchange an infimum over block restrictions with a limit without proof; formula (12) separately treats the full and each restricted family.

## 4.1. General signed-resource tensor-dual theorem

The same principle has a formulation independent of the Hadamard symmetry. It applies to arbitrary fixed local dimension and arbitrary states, under the structural assumptions stated here. This is a specialized application of classical commutative Banach algebra spectral theory, not a new abstract spectral-radius theorem.

**Theorem 2a (general regularized signed robustness).** Fix a finite-dimensional local complex Hilbert space \(L\). For each \(n\ge1\), suppose \(\mathcal{F}_n\) is a finite family of trace-one Hermitian positive operators on \(L^{\otimes n}\) that spans the real vector space of Hermitian operators on that space. Suppose these families are closed under concatenated tensor product and coordinate permutation: if \(\sigma\in\mathcal{F}_m,\tau\in\mathcal{F}_n\), then \(\sigma\otimes\tau\in\mathcal{F}_{m+n}\), and conjugation by any coordinate-permutation unitary maps \(\mathcal{F}_n\) into itself. Define the signed atomic norm \(R_n\) by minimization of the coefficient l¹ cost of decompositions in \(\mathcal{F}_n\). For every single-system state \(\rho\),
\[
 \lim_{n\to\infty}R_n(\rho^{\otimes n})^{1/n}
   =\max\left\{ |\operatorname{Tr}(D\rho)|:
    D\in\operatorname{End}(L),\
    |\operatorname{Tr}( D^{\otimes n}\sigma)|\le1\
      \text{for all }\sigma\in\mathcal{F}_n,\ n\ge1\right\}.
 \tag{12a}
\]
No Hermiticity assumption on D is made. The maximizing domain is compact. The theorem includes pure-stabilizer atoms in every fixed prime local dimension with their conventional tensor-product Pauli model, and in particular the qubit case. It makes no assertion about resource monotones other than the signed atomic norm. Full positivity/trace-one assumptions here ensure \(R_n\ge1\) for states; the equality proof below is essentially an algebraic norm statement. No infinite-dimensional or non-spanning free family is included.

**Proof.** Let \(E=\operatorname{Herm}(L)\otimes_{\mathbb{R}}\mathbb{C}=\operatorname{End}(L)\), extending Hermitian coordinates complex-linearly. The tensor power \(E^{\otimes n}\) is the space of complex matrices on \(L^{\otimes n}\); products of a real Hermitian basis are a real Hermitian basis on the power. Let \(S_n\) denote the linear projection that averages over all coordinate permutations (conjugation by their permutation unitaries). Its image \(E_n=S_n(E^{\otimes n})\) is identified with the n-th symmetric tensor power \(\operatorname{Sym}^n(E)\), by this explicit invariant-tensor realization. Put \(E_0=\mathbb{C}\). On \(E_n\) define a complex norm by
\[
 \|X\|_n=\min\left\{\sum_{\sigma\in\mathcal{F}_n}|c_\sigma|:
             X=\sum_{\sigma\in\mathcal{F}_n}c_\sigma S_n(\sigma),\
             c_\sigma\in\mathbb{C}\right\},\quad
 \|X\|_0=|X|.
 \tag{12b}
\]
The symmetrized atoms span \(E_n\) over C by the assumption on \(\mathcal{F}_n\); since the set is finite this is a genuine finite-dimensional quotient norm, with the minimum attained. For example the map from the finite-dimensional complex l¹ coefficient space onto \(E_n\) has closed kernel, so its quotient norm is positive definite and complete. For Hermitian X the real and complex optima coincide, by taking real parts in a Hermitian basis of every complex decomposition. Further, for Hermitian symmetric \(X\) this norm agrees with the original signed atomic norm \(R_n(X)\): symmetrizing a decomposition gives one inequality, and expanding each \(S_n(\sigma)\) as its finite average of permutation-conjugate atoms from \(\mathcal{F}_n\) gives the reverse without increasing cost. In particular this is exact for the target \(\rho^{\otimes n}\).

For \(X\in E_m,Y\in E_n\), define the graded product
\[
       X\star Y=S_{m+n}(X\otimes Y).
\]
It is associative and commutative, with unit in \(E_0\): permutations within a tensor sub-block are absorbed by the final full permutation average, and swapping blocks is itself a coordinate permutation. To check contractivity, take atomic decompositions in (12b). The product of two symmetrized atoms is
\(S_{m+n}(S_m(\sigma)\otimes S_n(\tau))=S_{m+n}(\sigma\otimes\tau)\),
because the subgroup of block permutations is absorbed by the final average. By tensor closure this is one degree-(m+n) symmetrized atom, of norm≤1. Therefore
\(\|X\star Y\|_{m+n}\le\|X\|_m\|Y\|_n\).
Now form the algebra \(\mathfrak{A}=\bigoplus_{n\ge0}^{\ell^1} E_n\) of sequences with \(\sum_n\|X_n\|_n<\infty\), product the graded Cauchy sum. Completeness as an l¹ direct sum of complete spaces, absolute convolution norm estimate, and the graded product identities give a complex unital commutative Banach algebra. The finite homogeneous sequences are dense. Furthermore the degree-one space generates the algebraic finite sequences, since symmetrized decomposable tensors span each \(E_n\) and are exactly the \(\star\)-products of their degree-one factors.

Let \(\chi\) be a character of \(\mathfrak{A}\). Its restriction to \(E_1=E\) is a complex linear functional, uniquely \(\varphi_D(A)=\operatorname{Tr}(D A)\) with complex \(D\in\operatorname{End}(L)\) (nondegeneracy of the matrix trace pairing). By multiplication on decomposable symmetric tensors and linear extension, \(\chi(X)=\operatorname{Tr}(D^{\otimes n} X)\) for every \(X\in E_n\): \(D^{\otimes n}\) itself is permutation invariant, so the equality holds on symmetrized decomposable tensors. Contractivity of the character forces \(|\operatorname{Tr}(D^{\otimes n}\sigma)|\le1\) on all free atoms because \(\|S_n(\sigma)\|_n\le1\) and the same permutation invariance removes \(S_n\). Conversely any complex D satisfying those inequalities gives a bounded linear functional of norm at most1 on each homogeneous \(E_n\), by (12b) and the triangle inequality. It extends to the l¹ direct sum by absolutely convergent summation over degrees. On homogeneous products multiplicativity follows from the tensor trace product and permutation invariance; hence it is multiplicative on finite sequences and by continuity on the entire algebra, and maps the unit to1. Thus it is a character. The admissible D set is closed, and is bounded because the finitely many degree-one atoms span E and their complex evaluations are all bounded by1. It is therefore compact (nonempty, for instance \(D=I\)).

Regard \(\rho\) as degree one in the algebra. Its nth algebra power is exactly \(\rho^{\otimes n}\) in the symmetric tensor realization. The l¹ direct sum norm on that homogeneous element is its degree-n norm (12b), which equals the physical signed norm as proved above. The standard spectral-radius formula and commutative character description therefore yield exactly (12a), including attainment. The usual submultiplicativity and lower trace bound also ensure independently that the regularization limit exists; the algebra proof identifies its value. This completes the general theorem.

For pure stabilizer projectors the spanning assumption follows from the usual one-site pure Pauli eigenstates spanning all Hermitian operators (for qubits the six projectors on ±X, ±Y, ±Z suffice) and tensor products of them being included at every n. Finite families and Clifford permutation/tensor closure are immediate in the usual stabilizer model. In prime local dimension the Pauli eigenprojectors likewise span because every Weyl operator lies in a commuting line and is a complex linear combination of its spectral projectors; their Hermitian real span follows by taking real parts. For the displayed qubit problem this argument alone suffices. The extra H symmetry in Theorem 2 reduces the general D to two spectral values u,v: twirling any feasible D by one-site conjugation by \(T_H\) preserves feasibility (expand all tensor factors of the twirled D as the average over independent Clifford conjugations of D and use the triangle inequality); it preserves \(\operatorname{Tr}(D H_+)\), and the averaged D is diagonal in the H basis. Thus (12a) also gives (5) by a direct route. The polynomial proof in §4 remains useful for the restricted block family because its algebra is described by exactly four generators and yields the explicit restricted maximum.

## 5. Single-qubit/Bell-block family

Take single stabilizers \(|+\rangle,|-\rangle\) on X, whose H outcome probabilities are \(p,q\) and \(q,p\), respectively. Their polynomial forms are
\[
 L_+(u,v)=p u+q v,\qquad L_-(u,v)=q u+p v,\quad
 p=(2+\sqrt2)/4,\quad q=(2-\sqrt2)/4.
\]
They are linearly independent since \(p-q=1/\sqrt{2}\). In the H eigenbasis (a real orthonormal basis), the Bell vector \(|\Phi_+\rangle\) has identical outcomes ++ or -- each with probability 1/2; the singlet \(|\Psi_-\rangle\) has anti-correlated outcomes each with probability 1/2. Their polynomial forms are
\[
       B_+(u,v)=(u^2+v^2)/2,\qquad B_-(u,v)=uv .
 \tag{13}
\]
These are the correlated and anticorrelated Bell projected vertices used in [HG19, Eq. (39)] up to harmless Pauli convention. In particular if [HG19] use Ψ± in an equator-centered representation of H, the projections give exactly (13) after the corresponding one-qubit Clifford rotation to our H. The physical family we use is explicitly these four projectors; its inclusion in pure stabilizers is all that is needed for the unrestricted upper bound.

For clarity, all one-qubit stabilizer polynomial forms are in the convex hull of \(L_+,L_-\): Y-axis gives their average, X/Z-axis choices the endpoints. All maximally entangled two-qubit stabilizer states have each local marginal maximally mixed and a correlation \(c=\operatorname{Tr}(\sigma T_H\otimes T_H)\in[-1,1]\), so their two-outcome polynomial equals
\(\frac{1+c}{2}B_++\frac{1-c}{2}B_-\). The remaining pure two-qubit stabilizers are products of singles (by the usual rank-one-or-maximally-entangled stabilizer Schmidt decomposition, or simply the two-qubit generator classification). Thus allowing all one- and two-qubit stabilizer blocks gives exactly the same projected convex product family as (13), not a looser norm. Products/twirls of these blocks are physical stabilizer mixtures; the corresponding restricted norm \(r_n^{\{1,2\}}\) is an upper bound for full robustness at each n. It is finite for every n because powers/products of the two independent linear forms span the space of homogeneous degree-n polynomials (they are an invertible linear change of u,v). In particular the numerical infeasibility discussed by [HG19, p.18] cannot be an exact infeasibility of the full mathematical family; exact polynomial spanning is immediate. If the family is reduced by valid convex identities to the all-plus or all-minus types, the same feasibility follows because
\(L_+L_-=2pq B_++(p^2+q^2)B_-\), and \(2pq+p^2+q^2=1\).
Repeatedly replace a mixed pair of single signs by this convex combination to eliminate simultaneous plus and minus singles. This is the same restricted small-block scheme of [HG19], not an alternative asymptotic model.

By (12) its exact regularized exponent is
\[
 \max\{ |u|:\ |p u+qv|\le1,\ |qu+pv|\le1,\
              |u^2+v^2|\le2,\ |uv|\le1\}. \tag{14}
\]
Even though the original signed decompositions use real coefficients, the complex spectrum is essential for (14); the real feasible subset gives only the smaller value in (4) and does not compute the restricted exponent.

## 6. Exact algebraic evaluation of (14)

A simultaneous global phase rotation of u and v preserves the constraints and |u| because the forms are homogeneous. Assume u≥0 real and set \(U=u^2\), \(t=|v|^2\), \(x=\operatorname{Re}v\). For the maximum sought U>1: we will construct a feasible U in [1.64,1.66], so it suffices to rule out any larger value. The bilinear constraint gives \(t\le1/U\). For \(U\ge1.64\) the number \(1-p^2 U-q^2t\) is strictly negative (indeed \(p^2=(3+2\sqrt2)/8>0.72\)). The first linear constraint therefore implies
\[
 |p u+q v|^2=p^2U+q^2t+2pq\sqrt U\,x\le1,\qquad
 x\le\frac{4(1-p^2U-q^2t)}{\sqrt U}<0 ,
 \tag{15}
\]
since pq=1/8. The quadratic Bell constraint satisfies the exact identity
\[
 |u^2+v^2|^2=(U-t)^2+4U x^2 .
\]
Using (15), feasibility thus requires
\[
 F(U,t):=(U-t)^2+64(1-p^2U-q^2t)^2\le4 . \tag{16}
\]
The function in (16), for U≥1.64, is decreasing in \(t\in[0,1/U]\). In fact
\[
 \partial_tF= (-2+128p^2q^2)U+(2+128q^4)t-128q^2
          =(2+128q^4)(t-4/3)<0 . \tag{17}
\]
Here \(p^2q^2=1/64\) and \(128q^2/(2+128q^4)=4/3\), the latter since \(8q^2=3-2\sqrt2\) has \(z+z^{-1}=6\). Thus the necessary condition obtained by choosing the best possible t is
\[
           F(U,1/U)\le4 . \tag{18}
\]
This function is strictly increasing in U≥1.64. The first squared term \((U-1/U)^2\) increases; the second squared term increases because \(p^2 U+q^2/U-1>0\) and has positive derivative there. It crosses 4 exactly once in the certified bracket
\[
       1.647733515<U_*<1.647733516 . \tag{19}
\]
The sign and feasibility checks are elementary rational inequalities supplied below. Accordingly no candidate U>U_* can be feasible; anything with U<1.64 is already smaller. Equation (6) is exactly (18) at equality. In polynomial form it is
\[
   64(U-p^2U^2-q^2)^2+U^4+1-6U^2=0. \tag{20}
\]

To attain U_*, define
\[
   u_*=\sqrt{U_*},\quad t_*=1/U_*,
   x_*=\frac{4(1-p^2U_*-q^2/U_*)}{\sqrt{U_*}},\quad
   y_*=\sqrt{t_*-x_*^2},\quad v_*=x_*+i y_* .
\]
The same exact bounds below give \(-1< u_* x_*<0\), so \(x_*^2<1/U_*\) and the square root is real positive. At this pair the first linear constraint is equality by definition of x; the bilinear constraint is equality by t_*; the Bell quadratic constraint is equality by (18). For the second linear constraint, use the first equality to get
\[
  |q u_*+p v_*|^2
     =1-(p^2-q^2)(U_*-1/U_*)<1.
\]
The left side is nonnegative because the pair is explicitly defined. Thus every condition in (14) is satisfied. This proves the global maximum of the restricted complex character problem is exactly \(u_*\). Equation (12) gives (7) and the upper half of (8).

## 7. Exact rational diagnostic for the upper root

The proof uses only the sign at endpoints, monotonicity and simple bounds; the decimal values in (8) need not be taken as input. For reproducibility the following Python 3 program uses only integer fractions. It certifies the square-root-of-2 interval, the signs of equation (6), the strict x feasibility, and the claimed root enclosure in (7). The expression for the signed residual G is \(F(U,1/U)-4=(U-1/U)^2+[3(U+1/U)+2\sqrt2(U-1/U)-8]^2-4\). On the chosen bracket the inner square bracket is positive, so replacing \(\sqrt2\) by its endpoints gives valid monotone bounds.

```python
from fractions import Fraction as Q
sl = Q(1414213562373095,10**15)
sh = Q(1414213562373096,10**15)
assert sl*sl < 2 < sh*sh
L = Q(1647733515,10**9)
U = Q(1647733516,10**9)

def G(z,s):
    d = z-1/z
    b = 3*(z+1/z)+2*s*d-8
    assert b > 0
    return d*d+b*b-4

assert G(L,sh) < 0 < G(U,sl)
ul = Q(1283640726,10**9)
uh = Q(1283640727,10**9)
assert ul*ul < L < U < uh*uh
p2l,p2h = (3+2*sl)/8,(3+2*sh)/8
q2l,q2h = (3-2*sh)/8,(3-2*sl)/8
kl = 4*(1-p2h*U-q2h/L)
kh = 4*(1-p2l*L-q2l/U)
assert -1 < kl < kh < 0
assert Q(164,100) < L < U < Q(166,100)
assert p2l*Q(164,100) > 1
print("PASS: exact root and feasible complex character enclosure")
```

## 8. Further scope and antecedents

* [HC17] Mark Howard and Earl T. Campbell, *Application of a resource theory for magic states to fault-tolerant quantum computing*, Phys. Rev. Lett. 118, 090501 (2017), https://arxiv.org/abs/1609.07488. Multiplicative Pauli-norm lower bound explicitly credited.
* [HG19] M. Heinrich and D. Gross, *Robustness of Magic and Symmetries of the Stabiliser Polytope*, Quantum 3, 132 (2019), actual https://arxiv.org/pdf/1807.10296. Actual pp. 16–18 §4.2 equations (39)–(41) introduces the restricted single/Bell product polytope, empirical extrapolation (1.2829±0.0017) and notes numerical LP infeasibility past n=26. Our proof of (7) uses the exact same block family, resolves its regularized value analytically, and points out exact homogeneous spanning.
* QIQCOP op_0d94cb670442ccdc precise H-state problem and baseline bounds, actual live https://qiqc-op.com/problem/op_0d94cb670442ccdc/. 
* [HHY24] Hiroki Hamaguchi, Kou Hamada and Nobuyuki Yoshioka, *Handbook for Quantifying Robustness of Magic*, Quantum 8, 1461 (2024), https://arxiv.org/abs/2311.01362, finite-copy computational advances.
* The exact value of the unrestricted limit is not settled by (8). The complex optimizer for (14) need not satisfy the higher-block constraints in (5); proving or disproving that is a concrete remaining task. The compression theorem for real Hermitian local factors does not by itself certify that complex optimizer. Using it as if it did would be an error.
* The algebraic result is exact within the assumptions of local H twirling, permutation projection and robustness in signed stabilizer projectors. It does not conflate ordinary robustness with generalized robustness, stabilizer extent or stabilizer rank. No capacity or distillation threshold is claimed.
* The spectral-radius and character principles are classical functional analysis (Gelfand's formula, Gelfand–Mazur), and the abstract asymptotic-spectrum philosophy has classical antecedents; the claim is the specific signed-resource norm and stabilizer application, not a new abstract Banach algebra theorem.
* The new lower witness is based on **signed** Pauli evaluation and code compression. An attempted bound on absolute no-Y weight enumerators fails even on GHZ states in the Y basis: their stabilizer subgroup can contain \(2^{n-1}\) full-support X/Z labels, but signs cancel. This is why (2) is a Hilbert–Schmidt operator estimate rather than an unsigned count.

Current scoped gates: direct actual [HG19] pp.16–18 Eq.(39)–(41) same restricted product family, explicitly empirical; p.8 Eq.(11) uses X+Y edge state with Ψ± correlation ±1, mapped to our X+Z by local Clifford. Direct QIQCOP live original lower. Prior specialist 18:23/18:25 native dual AIRR 5,413 / WRS 14,045 records, no exact signed compression, regularized product dual or restricted asymptotic root. Nearest AIRR-07TSMME6JX9MR9QC signed atom clique cover relates different magic lower witnesses; AIRR-5K98PSN11S9CCTYE purity-weight enumerator squared Pauli sums; no claimed same result. General signed-resource spectral-radius characterization separately native dual 18:26 AIRR 5,413 / WRS 14,045 and current direct scoped GREEN, classical Gelfand/Strassen antecedents credited. Independent prior/discovery HARD 32,938-byte core, both reconstructing every stabilizer image-rank case, normalized Bell/Schur factors, polynomial quotient l¹ exact, complex spectral radius and quartic feasibility; both independently HARD integrated general §4.1 (41,593-byte version). Independent prior Fraction checker PASS all root signs/strict feasibility/enclosure, author replay PASS. Own partial current df2fc7fa6f557d78b9874e50183d2793e4a02303 complete Analysis4284, Algebra4789, Probability14453, Linear-Algebra871, Math-Physics162, Functional-Analysis351, Information-Theory247, Operator-Algebras42, Matrix-Theory14; no matching alias. Root exact tree-only local Git fetch at same actual main df2fc7fa6f557d78b9874e50183d2793e4a02303 completes Quantum-Information795 and Mathematical-Physics3772, including directory paths; no matching HowardCampbell/HG/Hadamard magic/regularized robustness/product witness/Banach spectral or tensor-dual aliases. Combined own gate GREEN. Root independently cold HARD full 43,160-byte proof, reconstructing all code image-rank cases, normalized Hilbert–Schmidt Bell/Schur, sharp s=2, exact twirl, quotient degree ideals, general symmetric tensor l¹ characters and twirl, HG four forms/convex equivalence, quartic t derivative and monotonic U, explicit complex optimizer. Frozen final after all prior and three cold audits. No exact unrestricted numerical value or first abstract spectral theorem claimed.
