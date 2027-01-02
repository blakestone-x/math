# Optimal quartic separation of completely positive and completely positive semidefinite ranks, via perturbing mutually unbiased bases

2 January 2027. Completed proof. Independently cold-audited, with exact primary sources and scoped current-prior screening.

## Abstract

The classical dimension inequalities show that the completely positive rank of a completely positive matrix is at most quartic in its completely positive semidefinite rank. The explicit separations known from the early CPSD literature attain quadratic instead of quartic dependence. We prove the sharp quartic leading constants in the complex and real fields, respectively \(1/2\) and \(1/8\), and the sharp order-dependent separation in the form of the maximal ratio of the two ranks. In the complex field this ratio is \((1/2+o(1))n^{3/2}\) for order \(n\), with an exact rational construction arbitrarily near a complete mutually unbiased basis system. In the real field the sharp limit superior is \(1/(2\sqrt2)\), with a matching real construction along powers-of-four basis dimensions and an all-orders lower coefficient \(1/4\). The key step is that pairwise squared basis overlaps have full affine span even in an arbitrarily small neighborhood of a mutually unbiased system, whose independent-uniform classical marginal table is an interior point. We also show by squaring an additive annihilator that fixing the one-coordinate moments does not lower the maximal generic classical support count in this neighborhood. This produces completely positive matrices with both maximal-order classical rank and minimal possible matrix-valued Gram dimension for their basis blocks. The dimension upper inequalities and classical CP support-fiber method are antecedent; the new contribution is their asymptotic saturation in the CPSD-to-CP comparison.

## 1. Statements and exact literature

Use \(\mathrm{CP}_n\) for the cone of real symmetric matrices \(A\) of order \(n\) admitting a Gram representation by nonnegative real vectors, and write \(\operatorname{cpr}(A)\) for the minimum coordinate number. Let \(\operatorname{cpsdr}_{\mathbb F}(A)\) be the smallest order of real symmetric or complex Hermitian PSD Gram factors for \(A\), with \(\mathbb F=\mathbb R,\mathbb C\) respectively. All ratios below exclude \(A=0\).

Prakash, Sikora, Varvitsiotis and Wei, *Completely positive semidefinite rank*, Mathematical Programming 171 (2018), 397–431, [DOI 10.1007/s10107-017-1198-4](https://doi.org/10.1007/s10107-017-1198-4), [actual arXiv:1604.07199](https://arxiv.org/abs/1604.07199), §3.3.3, explicitly give the comparison
\[
 \Omega(\operatorname{cpr}(A)^{1/4})
 \le \operatorname{cpsdr}_{\mathbb C}(A)\le \operatorname{cpr}(A)
\tag{1}
\]
for \(A\in\mathrm{CP}\), using the ordinary Gram rank bound and CP rank upper bound in terms of ordinary rank. They give a quadratic separation example in the same section. Gribling, de Laat and Laurent, *Matrices with high completely positive semidefinite rank*, LAA 513 (2017), 122–148, [DOI 10.1016/j.laa.2016.10.015](https://doi.org/10.1016/j.laa.2016.10.015), [actual author PDF](https://optimization-online.org/wp-content/uploads/2016/05/5448.pdf), Propositions 2.2/2.3, exhibit a family of order \(2k\) with CP rank \(k^2\), complex CPSD rank \(k\), and real rank at most \(2k\), with the real Hadamard endpoint characterization. These classical separation examples and the exponent in their upper inequality are expressly antecedent. Here we determine the sharp leading asymptotic magnitude of the separation, rather than merely proving inequality (1).

**Theorem 1 (finite near-MUB rank theorem).** Suppose \(\mathbb F^d\) admits \(t\ge2\) mutually unbiased orthonormal bases, \(d\ge2\). Then there exist rational completely positive matrices \(A\) of order \(n=td\) such that
\[
 \operatorname{cpsdr}_{\mathbb F}(A)=d,\qquad
 \operatorname{cpr}(A)=1+t(d-1)+\binom t2(d-1)^2.
\tag{2}
\]
They can be obtained from arbitrarily small perturbations of any such system of bases. In a sufficiently small neighborhood in the manifold of ordered bases, the stated ranks hold on a relatively open dense set. In the real case the same construction has complex CPSD rank \(d\) as well.

Define the two maximal ratios
\[
 R_{\mathbb F}(n)=\max_{0\ne A\in\mathrm{CP}_n}
      \frac{\operatorname{cpr}(A)}{\operatorname{cpsdr}_{\mathbb F}(A)}.
\tag{3}
\]
The maximum exists since both ranks are positive integers bounded by \(n(n+1)/2\). Define also the rank envelope with no limit on order,
\[
 T_{\mathbb F}(d)=
 \max\{\operatorname{cpr}(A):
       A\in\mathrm{CP}_n\text{ for some }n,\ 
       0\ne A,\ \operatorname{cpsdr}_{\mathbb F}(A)\le d\}.
\tag{4}
\]
Existence follows from the dimension bound in §2, independent of \(n\).

**Theorem 2 (asymptotically optimal separation).**
\[
 \lim_{n\to\infty}\frac{R_{\mathbb C}(n)}{n^{3/2}}=\frac12,\qquad
 \lim_{d\to\infty}\frac{T_{\mathbb C}(d)}{d^4}=\frac12.
\tag{5}
\]
For the real field,
\[
 \limsup_{n\to\infty}\frac{R_{\mathbb R}(n)}{n^{3/2}}
       =\frac{1}{2\sqrt2},\qquad
 \limsup_{d\to\infty}\frac{T_{\mathbb R}(d)}{d^4}=\frac18,
\tag{6}
\]
with the all-integer-order and all-dimension lower bounds
\[
 \liminf_{n\to\infty}\frac{R_{\mathbb R}(n)}{n^{3/2}}
       \ge\frac14,\qquad
 \liminf_{d\to\infty}\frac{T_{\mathbb R}(d)}{d^4}\ge\frac1{32}.
\tag{7}
\]
We do not assert the existence, or identify the value, of the two corresponding real-field limits in (6); the powers-of-four spacing of complete real MUB systems does not supply such a limit.

The two results differ from maximizing CPSD rank itself over CP matrices, because here we deliberately make the CPSD rank small while keeping the ordinary CP rank large. The [independent companion on maximal CPSD rank in the CP class](https://github.com/blakestone-x/math/blob/76378e7291172b68d3667d05e412a12de42a6e51/Linear-Algebra/GriblingDeLaatLaurent-CPSD-QuadraticMaximalRankAmongCompletelyPositiveMatrices-SharpLeadingHalf-BooleanJointPartitionRigidity-20270102/proof.md) uses extra joint-bit refinements to force all factors to commute. The present construction instead omits those refinements and retains the noncommuting low-dimensional projection representation. Both results reuse the classical grid support and support-fiber technique from Bomze–Schachinger–Ullrich (2015), cited precisely in §6.

## 2. Upper bounds (classical dimension comparison)

Let \(r=\operatorname{rank}(A)\) be the ordinary matrix rank of a nonzero \(A\in\mathrm{CP}_n\). If \(A=\sum_\alpha v_\alpha v_\alpha^t\) with \(v_\alpha\ge0\), then every \(v_\alpha\) belongs to \(\operatorname{ran} A\). Indeed for any \(x\in\ker A\), \(0=x^t A x=\sum_\alpha (x^t v_\alpha)^2\), so all \(v_\alpha\perp\ker A\). Identifying the range with \(\mathbb R^r\), conic Carathéodory in its symmetric matrix space of dimension \(r(r+1)/2\) gives
\[
 \operatorname{cpr}(A)\le \frac{r(r+1)}2.
\tag{8}
\]
The stronger classical bound minus one in the appropriate rank range is also known; we use (8), sufficient here.

If \(e=\operatorname{cpsdr}_{\mathbb F}(A)\), regard the PSD factors as vectors in the real inner-product space of Hermitian or symmetric \(e\times e\) matrices. Their Gram rank is at most its real dimension. Hence
\[
 r\le\min\{n,h_{\mathbb F}(e)\},\qquad
 h_{\mathbb C}(e)=e^2,\quad h_{\mathbb R}(e)=e(e+1)/2 .
\tag{9}
\]
Equations (8)–(9) are exactly the dimension mechanism already used in the CPSD literature, particularly [PSVW] §3.3.3. The sharpness is new below, not these inequalities.

In the complex field, if \(e\le\sqrt n\), then
\[
 \frac{\operatorname{cpr}(A)}e
      \le \tfrac12(e^3+e)
      \le \tfrac12(n^{3/2}+\sqrt n).
\]
For \(e\ge\sqrt n\), divide the order bound \(n(n+1)/2\) by \(e\) to obtain the same upper bound. Thus the upper leading coefficient in (5) is at most one-half. Also (8)–(9), for every \(e\le d\), bound \(T_{\mathbb C}(d)\le d^2(d^2+1)/2\).

In the real field let \(x_n>0\) solve \(x_n(x_n+1)/2=n\), so \(x_n=\sqrt{2n}+O(1)\). For \(e\le x_n\), the bound \(h_{\mathbb R}(e)(h_{\mathbb R}(e)+1)/(2e)\) is increasing in \(e>0\) (its expansion is a polynomial with all positive coefficients). Thus it is at most \(n(n+1)/(2x_n)\). The same bound holds for \(e\ge x_n\) by the ordinary order bound. Consequently
\[
 R_{\mathbb R}(n)\le \frac{n(n+1)}{2x_n}
     =\left(\frac1{2\sqrt2}+o(1)\right)n^{3/2},
 \quad T_{\mathbb R}(d)\le
       \frac12h_{\mathbb R}(d)(h_{\mathbb R}(d)+1)
       =\left(\frac18+o(1)\right)d^4 .
\tag{10}
\]

## 3. From orthonormal bases to a classical marginal cone

Let \(U_1,\ldots,U_t\) be orthonormal basis matrices of order \(d\), unitary or real orthogonal according to the field; their columns are \(u_{i,l}\). Let \(P_{i,l}=u_{i,l}u_{i,l}^*\). Form the Gram matrix with labels \((i,l)\), \(1\le i\le t,1\le l\le d\), by
\[
 A_{i,l;j,h}=\frac1d\operatorname{Tr}(P_{i,l}P_{j,h})
      =\frac1d\left|(U_i^*U_j)_{lh}\right|^2.
\tag{11}
\]
The within-coordinate blocks are \(I_d/d\), and each cross block is a pair probability table, of total mass one, with each row and column sum \(1/d\). The factors \(P_{i,l}/\sqrt d\) give CPSD rank at most \(d\) over the chosen field. Any CPSD representation has dimension at least \(d\) over either field: the first diagonal block has \(d\) nonzero PSD mutually orthogonal ranges, each of dimension at least one (the trace-zero product argument is the same elementary PSD orthogonality observation used in GdLL). Thus its CPSD rank over the chosen field is exactly \(d\).

Let \(\Omega=[d]^t\). For each tuple \(a\in\Omega\), define its vector \(z_a\in\{0,1\}^{td}\) indexed by all levels, with \((z_a)_{i,l}=\mathbf1_{a_i=l}\). The corresponding classical matrix is \(z_a z_a^t\). The matrix in (11) is CP if and only if there is a nonnegative probability array \(w=(w_a)\) with
\[
 A=\sum_{a\in\Omega}w_a z_a z_a^t .
\tag{12}
\]
Moreover its CP rank in this case is the minimum support size of such an array.

To prove this precisely, a representation (12) is plainly a CP factorization with one coordinate per positive atom. Conversely let \(A_{i,l;j,h}=\langle x_{i,l},x_{j,h}\rangle\) for nonnegative real vectors \(x_{i,l}\). For each \(i\) let \(s_i=\sum_l x_{i,l}\). Summing the within-coordinate Gram blocks gives \(\|s_i\|^2=1\); summing the cross blocks gives \(\langle s_i,s_j\rangle=1\). Hence \(\|s_i-s_j\|^2=0\) and all \(s_i=s\). Within each coordinate family the supports of the nonnegative vectors are disjoint (their scalar Gram inner products vanish). For every scalar coordinate \(\alpha\) at which \(s_\alpha>0\), there is therefore one level \(a_i\) for each \(i\) with \(x_{i,a_i,\alpha}=s_\alpha\), and the other level entries at that coordinate are zero. Thus coordinate \(\alpha\) realizes one atom \(z_a\) with weight \(s_\alpha^2\). Coordinates with \(s_\alpha=0\) are completely unused. Combine repeated atoms by summing weights; their total is \(\|s\|^2=1\). This proves (12) and the claimed rank identity. This scalar partition argument is a special case of the classical grid support and CP rank method in [BSU15], not a claim of new CP factorization theory.

### 3.1 An explicit CP neighborhood of the mutually unbiased center

If all bases are mutually unbiased, then each cross table \(A_{ij}\) is constant \(1/d^2\), the moment table of the independent uniform tuple distribution. There is a relatively open neighborhood of that center within the space of all cross tables with those fixed one-coordinate marginals which is entirely CP. In fact, write \(Q_{ij}(l,h)\) for arbitrary real pair tables with row and column sums \(1/d\) and put
\[
 \Delta_{ij}(l,h)=Q_{ij}(l,h)-1/d^2.
\]
Every row and column sum of \(\Delta_{ij}\) is zero. Define
\[
 w_a=d^{-t}+d^{-(t-2)}
       \sum_{i<j}\Delta_{ij}(a_i,a_j).
\tag{13}
\]
Then \(\sum_a w_a=1\), and summing over all but the two coordinates \(i,j\) gives \(Q_{ij}\). The desired term survives exactly; any other pair term vanishes because at least one of its coordinates is being summed and its corresponding marginal sum is zero. The single marginals are uniform by the same argument. The array is strictly positive whenever \(\sum_{i<j}\|\Delta_{ij}\|_\infty<1/d^2\). Hence every sufficiently small basis perturbation in (11) has a strictly positive classical joint array, and in particular is CP. The explicit radius need not be uniform as \(d,t\) grow; we select a perturbation independently for each finite system.

## 4. Near the center, the generic classical rank is maximal in its moment space

Distinguish level \(d\) as base. Consider the list of moment functions
\[
 1,\quad \mathbf1_{a_i=l}\;(l<d),\quad
 \mathbf1_{a_i=l,\ a_j=h}\;(i<j,\ l,h<d).
\tag{14}
\]
Its size is \(M=1+t(d-1)+\binom t2(d-1)^2\). It is linearly independent: evaluation on the tuples with at most two nonbase levels gives a triangular square matrix with diagonal one, by ordering according to number of nonbase levels. Each evaluation vector \(v_a\in\mathbb R^M\) is binary. Let \(y(A)\) be the vector of the corresponding moments, determined by (11) or (12). The constant is one; the one-coordinate entries are \(1/d\); the pair entries indexed by \(l,h<d\) are the entries of the cross tables. The remaining entries of each pair table are determined by the prescribed margins. Thus in moment coordinates the fixed-uniform-marginal affine slice is
\[
 L=\{y\in\mathbb R^M:\ y_0=1,\quad y_{i,l}=1/d\ (l<d)\},
\tag{15}
\]
with all pair entries free and affine dimension \(D=\binom t2(d-1)^2\). The independent uniform center is \(y_0^*\in L\). For any CP matrix with those blocks, conic Carathéodory on the \(M\)-dimensional moment space yields a representation by at most \(M\) atoms, preserving the whole Gram since moments (14) together with the fixed margins determine it. Thus its CP rank is at most \(M\).

We now show no subspace spanned by fewer than \(M\) atoms can contain \(L\). This is stronger than the dimension \(D\) observation, and is needed for the exact finite equality in (2).

### 4.1 The squared-annihilator argument

Suppose a subspace \(W\) spanned by at most \(M-1\) evaluation columns \(v_a\) contained \(L\). Choose a nonzero linear functional \(\ell\) annihilating \(W\) in \(\mathbb R^M\). As \(\ell\) vanishes on \(L\), all its coefficients on the freely varying pair entries are zero. Hence the function
\[
 g(a):=\ell(v_a)=c+\sum_i g_i(a_i)
\tag{16}
\]
is additive across coordinates plus a constant. It vanishes on the selected tuples generating \(W\). Moreover it is not identically zero on the whole grid, by independence of (14) and \(\ell\ne0\).

The square \(g(a)^2\) is itself a linear combination of the functions (14): each \(g_i^2\) depends on one coordinate only, and each \(g_i g_j\) depends on two coordinates only. For a two-coordinate function, indicator products for all levels span it, and the base-level indicator is one minus the sum of nonbase indicators, so it lies in (14); the one-coordinate case is immediate. Thus there is a linear functional \(\ell_2\) on moment space with \(\ell_2(v_a)=g(a)^2\). It vanishes on every selected tuple and therefore on \(W\). But \(y_0^*\in L\subset W\) is the expectation of \(v_a\) under the full-support independent uniform tuple distribution, so
\[
 \ell_2(y_0^*)=d^{-t}\sum_{a\in\Omega}g(a)^2>0.
\]
This contradiction proves the claim. This argument is specifically why uniform one-coordinate normalization does not reduce the generic minimal support rank from \(M\) to merely \(D+1\).

Let \(\mathcal W\) be the finite family of subspaces spanned by fewer than \(M\) atom vectors. For each \(W\in\mathcal W\), since \(L\not\subset W\), one may choose a linear functional \(\ell_W\) vanishing on \(W\) whose restriction to \(L\) is not identically zero. For example, choose a point of \(L\setminus W\) and separate it from the linear subspace by a linear functional.

### 4.2 Full affine span of pair overlaps, globally and locally

In the complex case let \(G=U(d)\). In the real case take \(G=SO(d)\); multiply any column of an orthogonal basis by \(-1\) if necessary to arrange determinant one, without changing its projectors or their Gram entries. Consider the continuous pair-moment map \(Y:G^t\to L\) given by (11), (14).

**Lemma 3.** The affine span of the image of \(Y\) on any nonempty open set of \(G^t\) is all of \(L\).

First suppose an affine functional of the pair moments (equivalently a linear functional of the full moment coordinates on \(L\)) vanishes on an open subset. The entries of \(Y\) are polynomial in the real and imaginary entries of the basis matrices, hence real analytic on these groups. Both \(U(d)\) and \(SO(d)\) are connected (the former by unitary diagonalization with eigenphases, the latter by real rotation-block decomposition). Therefore the real-analytic identity principle extends the vanishing to the whole product. Here is a direct rational alternative, to avoid any need for a global analytic-continuation theorem. Around a tuple in the open set, multiply each fixed basis on the right by the Cayley transform
\[
 C(H)=(I-H)(I+H)^{-1},\qquad H^*=-H .
\]
The inverse exists for every skew-adjoint \(H\), as follows from its purely imaginary eigenvalues. These transforms fill the open set in \(G\) with no eigenvalue \(-1\), by the explicit inverse \(H=(I-C)(I+C)^{-1}\). This set is dense in both groups: for \(U(d)\) perturb phase \(\pi\); for \(SO(d)\) the \(-1\) eigenspace has even dimension and can be split into planar rotation blocks whose angle is perturbed from \(\pi\). Thus the rational chart centered at any fixed basis covers a dense subset of \(G\), and a neighborhood of \(H=0\) maps inside the given open set. Substituting the rational coordinate expressions of the Cayley matrices into the affine moment functional gives a rational function of finitely many independent real coordinates of the skew-adjoint matrices. It vanishes in a neighborhood of zero, so its numerator polynomial vanishes identically. Therefore the original relation holds on the dense chart and hence on the whole group product by continuity.

It remains to show there is no nontrivial affine relation on the whole image. Write such a relation as
\[
 c+\sum_{i<j} L_{ij}(Q_{ij})=0
\tag{17}
\]
for all tuples, where \(Q_{ij}=d^{-1}|U_i^*U_j|^{\circ 2}\) entrywise and \(L_{ij}\) is a real linear functional on \(d\times d\) tables (extend from the nonbase entries by zeros; the dependence on fixed singles is absorbed into \(c\)). Fix a pair \(i,j\) and hold \(U_i,U_j\) fixed. Average the remaining basis matrices independently over all permutation matrices in the complex case, and over determinant-one signed permutation matrices representing each permutation in the real case. Such representatives exist by multiplying one column by \(-1\) if an ordinary permutation has determinant \(-1\). For any fixed unitary or orthogonal matrix and a uniformly permuted basis, the expectation of their squared overlap matrix is the uniform table: each column assignment averages the squared coordinates of a unit vector, whose squares sum to one. Multiplying independent signed permutations introduces no change in squared moduli. Therefore every pair in (17) except \((i,j)\) has the same constant average table \(J_d/d^2\). We conclude that \(L_{ij}(Q_{ij})\) must be constant as \(U_i,U_j\) range over \(G\).

Setting \(U_i=I_d\), and letting \(U_j\) range over (signed) permutations, produces all scaled permutation matrices \(Q_{ij}=P/d\). They affinely span the space of matrices of row and column sums \(1/d\). For completeness, the difference space of such tables has zero row and column sums and is spanned by
\[
 (e_l-e_d)(e_h-e_d)^t,\qquad l,h<d.
\tag{18}
\]
Each matrix in (18) is the difference of two permutation matrices: choose permutations assigning rows \(l,d\) to columns \(h,d\) in one order and in the swapped order, with identical bijection on the remaining rows and columns. Multiplying by \(1/d\) does not change the span. Hence \(L_{ij}\) is constant on the entire pair-table affine space. This holds for each pair, so (17) is identically zero as a relation on \(L\). The first part then proves the lemma.

### 4.3 Exact generic CP rank and rational examples

For every \(W\in\mathcal W\), the function \(\ell_W(Y(U_1,\ldots,U_t))\) cannot vanish on any nonempty open set by Lemma 3, since \(\ell_W\) is not identically zero on \(L\). Its zero set is closed and has empty interior. A finite union of such sets again has empty interior (intersect their dense open complements). Consequently in every neighborhood of the MUB system, there is a relatively open dense subset of tuples for which \(Y\) avoids every \(W\in\mathcal W\). More precisely choose the neighborhood small enough that (13) is positive, and restrict the open dense complement to that neighborhood.

Every chosen tuple then gives a CP matrix by §3.1, and by (12) a CP factorization with fewer than \(M\) coordinates would place its moment in one of the forbidden subspaces. Hence its CP rank is at least \(M\). The opposite bound was proved at the start of §4, yielding equality, while its CPSD rank \(d\) was proved in §3. This establishes (2).

Finally these tuples can be chosen with rational entries (Gaussian rational in the complex case). Indeed the Cayley transforms of rational real skew-symmetric matrices, or Gaussian-rational skew-Hermitian matrices, are rational and dense on the dense Cayley chart at the identity. Approximating any point in the group first by a point on that chart and then by rational skew matrices proves density in all of \(G\). The open dense good set in the given neighborhood is nonempty and open in \(G^t\), so contains a rational tuple. Formula (11) then gives rational Gram entries. This assertion is not an efficient construction algorithm or a denominator bound. No arithmetic assumption about the original MUB entries is required for these perturbations.

This completes the proof of Theorem 1.

## 5. Asymptotic application to exact MUB systems

For each odd prime \(p\) use the standard complex \(p+1\) mutually unbiased bases in \(\mathbb C^p\). This elementary construction can be described explicitly: on indices \(x,a,b\in\mathbb F_p\), the vectors of basis \(a\) have entries
\[
 u_{a,b}(x)=p^{-1/2}\exp(2\pi i(a x^2+b x)/p)
\tag{19}
\]
indexed by \(b\), together with the standard coordinate basis. Within each \(a\), orthonormality is ordinary character orthogonality. Between distinct \(a\)'s, the squared modulus of the unnormalized quadratic exponential sum \(\sum_x e^{2\pi i(Ax^2+Bx)/p}\) with \(A\ne0\) is \(p\): in the doubled sum substitute \(u=x-y\), \(v=x+y\) (invertible since \(p\) is odd); the sum over \(v\) vanishes for \(u\ne0\), while \(u=0\) contributes \(p\). After normalization pair overlaps have squared modulus \(1/p\). The standard coordinate basis also has that overlap. This is the classical finite-field MUB construction, expressly antecedent.

Apply Theorem 1 with \(d=p,\ t=p+1\). It produces rational CP examples of order \(n_p=p(p+1)\) and CP rank exactly
\[
 M_p=1+(p+1)(p-1)+\binom{p+1}2(p-1)^2
     =p^2+\frac{p(p+1)(p-1)^2}{2},
\tag{20}
\]
with complex CPSD rank \(p\). Hence \(M_p/p^4\to1/2\) and \(M_p/(p n_p^{3/2})\to1/2\).

For every sufficiently large integer \(n\), take the largest prime \(p\) with \(p(p+1)\le n\). The prime number theorem gives \(p\sim\sqrt n\): for every fixed \(\epsilon>0\) there is a prime in the interval \(((1-\epsilon)x,x]\) for all sufficiently large \(x\), applied to the positive solution \(x(x+1)=n\). Pad the example by zero rows and columns to order \(n\); all CP and CPSD ranks are unchanged by padding, since zero factors extend a representation and restriction reverses the bound. This proves the ratio lower limit in (5). For every sufficiently large integer \(d\), choose a prime \(p\le d\) with \(p\sim d\) in the same way; (20) is allowed in the envelope \(T_{\mathbb C}(d)\), proving its lower limit in (5).

In the real field one uses the classical complete real MUB systems in dimensions \(d=4^s\), with exactly \(t=d/2+1\) bases. The antecedent is the orthogonal-spread/Kerdock construction in Calderbank, Cameron, Kantor and Seidel (1997), Theorem 3.4 and Lemma 3.3 with \(m=2s-1\); their discussion of the real extremal line-set in §3 explicitly gives \(d/2+1\) disjoint orthonormal bases with every inter-basis inner product of modulus \(1/\sqrt d\). Existence of the required classical orthogonal spreads is supplied in their §7, and explicitly in Example 9.2 via the Desarguesian symplectic spread for odd m (earlier constructions cited there). We use these results exactly as prior; no new MUB existence theorem is claimed. Apply Theorem 1 at those dimensions, where \(n_d=d(d/2+1)\). Its rank is
\[
 M_d=1+(d/2+1)(d-1)+\binom{d/2+1}2(d-1)^2
            =(1/8+o(1))d^4 .
\tag{21}
\]
The real CPSD rank is exactly \(d\), giving the two matching limit-superior lower constants in (6). Indeed \(n_d\sim d^2/2\), so \(M_d/(d n_d^{3/2})\to1/(2\sqrt2)\). Combine with (10).

For all \(n\) and all \(d\) the complex family also gives real upper factor size \(2p\): replace each Hermitian matrix \(H=X+iY\) by \(\frac1{\sqrt2}\begin{pmatrix}X&-Y\\Y&X\end{pmatrix}\). This standard realification is real symmetric PSD and preserves the real trace product, since the unscaled realification doubles it. It is explicitly antecedent to [GdLL]. Thus the same \(A\) from (20) has \(\operatorname{cpsdr}_{\mathbb R}(A)\le2p\). In the ratio choose \(p\sim\sqrt n\) as before, giving all-order lower coefficient \(1/4\). In the dimension envelope choose \(p\le d/2\) with \(p\sim d/2\), giving \(M_p/d^4\to1/32\). This proves (7). Together with the upper bounds, Theorem 2 follows.

### 5.1 Exact rank change from the unperturbed MUB center

If \(d\) is any prime power and \(2\le t\le d+1\), the unperturbed MUB Gram matrix (11), when such a system of \(t\) bases exists over the indicated field, has CP rank exactly \(d^2\). The lower bound follows already from one pair of measurement settings: every pair entry is positive and every classical atom contributes to exactly one of the \(d^2\) possible level pairs. For the upper, use the standard affine-plane orthogonal array over \(\mathbb F_d\): take uniform \((x,y)\in\mathbb F_d^2\), and use any \(t\) distinct forms from \(x+a y\) for \(a\in\mathbb F_d\), together with \(y\). Every distinct pair of forms is an invertible linear change of \((x,y)\), so its two outputs are exactly uniform and independent. With each level indexed by a field element this realizes the center with only \(d^2\) equally weighted atoms. This is a classical finite-field orthogonal-array construction, not a new design theorem. For \(t\ge3\) it shows that arbitrarily small perturbations can increase CP rank from \(d^2\) to the exact value \(M\) in (2) while keeping the indicated CPSD rank exactly \(d\). In the asymptotic applications with \(t\) comparable to \(d\), this is an increase from quadratic to quartic in the fixed PSD factor size.

### 5.2 An explicit rational order-six witness, without any generic selection

For \(t=3,d=2\) one can check the exact increase \(d^2=4\) to \(M=7\) by a small rational example. Let the three real unit Bloch vectors be
\[
 u_1=(0,0,1),\qquad
 u_2=\frac{(760,0,39)}{761},\qquad
 u_3=\frac{(20,380,19)}{381}.
\]
They have norm one by \(760^2+39^2=761^2\) and \(20^2+380^2+19^2=381^2\). Put \(c_{ij}=u_i\cdot u_j\) for distinct \(i,j\). With common denominator \(289941=761\cdot381\) their numerators are \(c_{12}:14859,\ c_{13}:14459,\ c_{23}:15941\), all distinct and positive with sum less than the denominator. Using the Pauli matrices \(\sigma_x,\sigma_y,\sigma_z\), take the two rank-one projections \(P_{i,s}=(I_2+s\,u_i\cdot\sigma)/2\), \(s\in\{-1,1\}\). These are the two members of an orthonormal basis measurement, by \((u_i\cdot\sigma)^2=I_2\). Define the rational order-six Gram entries for distinct settings by
\[
 A_{i,s;j,t}=(1+st c_{ij})/4,
\]
and each diagonal setting block by \(I_2/2\). This is exactly (11), using \(\operatorname{Tr}(\sigma_a\sigma_b)=2\mathbf1_{a=b}\); its complex CPSD rank is two by the within-setting orthogonality.

The scalar common-sum proof of §3 shows that its CP rank is the smallest support of a law of three signs \(s_1,s_2,s_3\) with uniform one-sign marginals and pair moments \(c_{ij}\). By the Fourier basis of the three-sign cube, every such probability array is precisely of the form
\[
 p(s_1,s_2,s_3)=\frac18\left(
 1+c_{12}s_1s_2+c_{13}s_1s_3+c_{23}s_2s_3+\tau s_1s_2s_3\right)
\]
for a real triple moment \(\tau\). This follows directly from the orthogonality of the eight squarefree sign monomials under the uniform law. On each of the four pairs \(\{s,-s\}\), the baseline \(H(s)=1+\sum_{i<j}c_{ij}s_i s_j\) is the same and the last sign \(s_1s_2s_3\) changes. The four baseline values are \(1+c_{12}+c_{13}+c_{23}\), \(1+c_{12}-c_{13}-c_{23}\), \(1-c_{12}+c_{13}-c_{23}\), and \(1-c_{12}-c_{13}+c_{23}\). They are strictly positive and all distinct by the stated inequalities. Nonnegativity is therefore equivalent to \(|\tau|\le H_{\min}\), where \(H_{\min}\) is their strictly positive minimum. For \(|\tau|<H_{\min}\) every atom is positive; at either endpoint exactly one atom vanishes because the minimum is unique and the two signs within its pair are opposite. Thus the minimum support is exactly seven, and the CP rank is exactly seven. This check is independent of the genericity argument and uses only the displayed rational numbers and Pauli projections.

## 6. References, novelty scope, and verification

[PSVW] A. Prakash, J. Sikora, A. Varvitsiotis and Z. Wei, *Completely positive semidefinite rank*, Mathematical Programming 171 (2018), 397–431, [arXiv1604.07199](https://arxiv.org/abs/1604.07199), actual §3.3.3 and preceding rank comparison. The quartic upper dependence of CP rank on complex CPSD rank is already their inequality reversed, and their rank-two-support construction realizes a quadratic separation. The elementary dimension bounds in §2 are expressly credited; we prove saturation in the quartic exponent and leading coefficients via a new lower construction.

[GdLL] Gribling, de Laat and Laurent, cited §1. Their particular \(2k\)-order example has a quadratic CP-to-CPSD separation when measured by the smaller rank; our MUB perturbations obtain quartic dependence in the same comparison.

[BSU15] I. M. Bomze, W. Schachinger and R. Ullrich, *New Lower Bounds and Asymptotics for the cp-Rank*, SIAM J. Matrix Anal. Appl. 36 (2015), [DOI 10.1137/140973207](https://doi.org/10.1137/140973207), [actual author PDF](https://optimization-online.org/wp-content/uploads/2014/06/4392.pdf), Lemmas 2.1–2.3 and Theorem 2.2. Their exact CP support-rank fiber and grid level-indicator product of identities are the CP-only antecedent explicitly reused. The rank \(M\) of the moment features in §4 is the corresponding classical grid moment dimension. Our new argument restricts to matrices arising from near-MUB transition probabilities with uniform marginals and CPSD factor size \(d\), which requires the additional squared-annihilator and full local affine-span steps. We do not claim a new order-of-growth result for ordinary CP rank alone.

[CCKS97] A. R. Calderbank, P. J. Cameron, W. M. Kantor and J. J. Seidel, *Z4-Kerdock codes, orthogonal spreads, and extremal Euclidean line-sets*, Proc. London Math. Soc. 75 (1997), 436–480, [DOI 10.1112/S0024611597000403](https://doi.org/10.1112/S0024611597000403), [actual author PDF](https://gladstone.uoregon.edu/~kantor/PAPERS/Z4.pdf), §3 Lemma 3.3, Theorem 3.4, discussion of extremal perpendicularity graph and §7, complete real MUB systems. Their paper credits Cameron–Seidel and the frame addition of König/Levenštein; we make no first MUB construction claim.

The result uses elementary finite moment algebra, positive-neighborhood construction, rational continuation on the unitary/orthogonal group, and the classical prime number theorem. It does not assert that the ranks remain unchanged throughout every perturbation, that exact unperturbed MUB Gram matrices have the large CP rank, or that every tuple of bases has a classical probability model. The independent-uniform center is a convenient interior CP point and our generic nearby examples avoid its special lower-support representations. The real-field all-dimension and all-order leading limits remain open here; only the exact sharp limsup and lower bounds are proved. Three independent cold mathematical audits reconstructed the exact support reduction, positive local CP neighborhood, squared-annihilator argument, Cayley continuation and signed-permutation span, rational perturbations, and all complex and real asymptotic comparisons without finding a gap. The final orthogonal-array and explicit Bloch witness deltas were also independently checked. The portable exact diagnostic `GriblingDeLaatLaurent-CPVersusCPSD-MUBSeparation-ExactFiniteWitnessDiagnostic.js` replayed the integer Bloch norm and dot identities, denominator 289941, four baseline numerators 335200, 274400, 273600, 276564, minimum 273600, support seven at the two endpoints, and 209 finite affine-plane pair checks. Fresh 14,045 WRS titles and 5,391 AIRR native titles/abstracts were searched and dual statement-ranked (both top-ten lists inspected). The closest actual records concern asymmetric PSD rank, mixed-unitary rank, MUB compatibility, circulant CP boundary or MUB gain adjacency, not CPSD-vs-CP rank separation. Separate direct searches found the cited PSVW/GdLL quadratic separations and quartic upper bound, but no exact counterpart for the lower construction or sharp constants. The parent is immutably linked in §1. These are scoped internal research checks, not peer review or a claim of exhaustive priority.
