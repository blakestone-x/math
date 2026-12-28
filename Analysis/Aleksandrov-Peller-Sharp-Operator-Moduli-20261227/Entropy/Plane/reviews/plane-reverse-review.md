# From ordinary operator Lipschitzness to trace-class Lipschitzness

**Independent internal audit, 28 December 2026.** I find the proposed complete boundedness argument valid. There is a strengthening. A transpose symmetrization before passing to the trace class gives the **same constant** and all Ky Fan inequalities, including for complex-valued functions. The proof below avoids rounding errors in trace norm and does not need a cutoff. The reverse separation in the companion construction is consistent with this implication.

## Statement

Let $F\subset\mathbb C$ be closed. Suppose an ordinary operator-norm bound with constant $C$ holds for $f$ on all normal matrices of all finite sizes with spectra in $F$. For bounded normal $A,B$ on a common Hilbert space with spectra in $F$,
$$
\sum_{j=1}^k s_j(f(A)-f(B))\le C\sum_{j=1}^k s_j(A-B)\qquad(k\ge1).
$$
Here the indexing starts at one and the statement for general bounded operators uses approximation numbers, or one may assume $A-B$ compact. In particular $\|f\|_{\mathrm{OL}_{S_1}(F)}\le \|f\|_{\mathrm{OL}(F)}$ and the same bound holds in every Schatten norm. The factor one is attained by the identity on every set of at least two points. This is a one-sided comparison of the two seminorms.

## The two-input map

Write $Z=\operatorname{diag}(z_1,\ldots,z_n)$ with $z_i\in F$ and $\delta_Z(R)=ZR-RZ$. Differentiate the conjugation of $Z\oplus Z$ by the skew-adjoint block matrix with upper-right entry $R$ and lower-left entry $-R^*$. The operator norm of the input derivative is the maximum of $\|\delta_Z R\|$ and $\|\delta_{Z^*}R\|$. The upper-right output is $\delta_{f(Z)}R$ up to sign, enough even when $f$ is complex. This is differentiation of a unitary orbit and needs no scalar derivative. Consequently
$$
(\delta_ZR,\delta_{Z^*}R)\longmapsto\delta_{f(Z)}R
$$
is well-defined and complex linear on its range subspace of $M_n\oplus_\infty M_n$. Replacing $Z$ by $I_q\otimes Z$ and taking arbitrary $q$-by-$q$ blocks of preimages $R$ proves exactly the same bound at every amplification. The assumption of all sizes, including repeated eigenvalues, is important here.

Wittstock extension gives a map $\Phi:M_n\oplus_\infty M_n\to M_n$ of completely bounded norm at most $C$. For independent diagonal sign matrices $U,V$, average
$$
U^*\Phi(UXV,UYV)V^* .
$$
The original subspace is invariant and the average preserves its prescribed values. Independence kills all matrix entries except the output position equal to the input position. Thus $\Phi(X,Y)=a\circ X+b\circ Y$ and
$$
f(z_i)-f(z_j)=a_{ij}(z_i-z_j)+b_{ij}(\bar z_i-\bar z_j).
$$
For the proposed inclusion alone, each symbol separately has operator multiplier norm at most $C$ and the same trace multiplier bound by duality and conjugation. Applying these to the two inputs costs at most $2C$ in finite dimensions, already enough for the manuscript's finite-test transfer.

For the stronger estimate, replace $\Phi$ by the average of itself and $\Phi(X^\top,Y^\top)^\top$. This preserves the displayed identity by swapping the indices. It preserves the complete bound because at matrix level $q$ one may use **full transposition** on $M_q\otimes M_n$ both before and after the amplified map. The two transposes of the $q$-indices cancel. This does not invoke a complete bound for partial transposition. Both symbols can therefore be taken symmetric, without complex conjugation.

## Keeping the constant on trace class

For nonnegative vectors $r,t$ write $D_r,D_t$ for their diagonal matrices. Testing $\Phi$ with the rank-one functional $rt^*$ and using duality of the maximum and sum norms gives
$$
\|D_r a D_t\|_1+\|D_r b D_t\|_1\le C\|r\|_2\|t\|_2. \tag{1}
$$
The adjoint Schur symbols are the complex conjugates. Entrywise conjugation does not affect the trace norm and the weights are real.

Apply the multipliers to spectral blocks with arbitrary multiplicities, writing $M_a(T)=\sum a_{ij}P_i T P_j$, and likewise for $b$. The joint operator-norm bound holds by amplification, embedding the finitely many block spaces in equal-dimensional ones. For infinite multiplicities one can first compress the domain and range to finite-dimensional subspaces in each block and test against any two vectors. Put
$$
L(T)=M_a(T)+M_b(T^*).
$$
This real-linear map has operator norm at most $C$. For $T=uv^*$ let $r_i=\|P_i u\|$ and $t_i=\|P_i v\|$. The nonzero singular values of $M_a(T)$ are those of $D_r a D_t$ by using normalized block components as the two orthonormal families. The corresponding matrix for $M_b(T^*)$ is $D_t b D_r$. Its transpose is $D_r b D_t$ by symmetry. Equation (1) gives $\|L(uv^*)\|_1\le C\|u\|\|v\|$. A singular value decomposition uses positive real coefficients, so real linearity suffices for $\|L(T)\|_1\le C\|T\|_1$.

For the Ky Fan norm $\|\cdot\|_{(k)}$, write $T=T_1+T_\infty$. The output has Ky Fan norm at most $C(\|T_1\|_1+k\|T_\infty\|)$. Taking the infimum gives $C\|T\|_{(k)}$, by clipping the singular values at $s_k(T)$. This proof needs no complex interpolation of a real-linear operator.

## Passing to the original spectrum without loss

Let $Z$ now be any bounded normal operator with spectrum in $F$, let $R$ be bounded skew-adjoint and set $D=[Z,R]$. The sign of the adjoint is essential. One has $[Z^*,R]=D^*$. Round $Z$ in operator norm to finite-spectrum $Z_j$ inside its compact spectrum, and form the block maps $L_j$ above. Then
$$
L_j([Z_j,R])=[f(Z_j),R],\qquad
\|L_j(D)-[f(Z),R]\|\le 2\|R\|\big(C\|Z_j-Z\|+\|f(Z_j)-f(Z)\|\big)\longrightarrow0.
$$
Scalar continuity follows from the size-one hypothesis. The point of applying $L_j$ to the **fixed** $D$ is that $[Z_j,R]$ need not converge in any finite Schatten norm. For fixed $k$ the Ky Fan norm is continuous in operator norm with constant $k$, so the inequalities for $L_j(D)$ pass directly to the limit.

Take $Z=A\oplus B$ and $R$ the skew flip with off-diagonal blocks $I,-I$. The two off-diagonal blocks of $D$ are both $A-B$ and those of the output both $f(A)-f(B)$. Taking the $2k$-th Ky Fan norm cancels the doubling and proves the claim. In particular the reverse inclusion, together with a function from the separate construction, gives proper inclusion on the plane and disk.

## Check of the manuscript's self-contained extension proof

I subsequently compared the independent argument above with `reverse.tex`. Its finite-dimensional extension proof also checks out. In the two-by-two operator system, at each level the diagonal blocks are scalar matrices tensored with the respective identities. After a positive regularization the inverse square roots preserve the matrix space over the given subspace, so the off-diagonal contraction criterion proves complete positivity. For $k=2n$, the positive functional on $M_k(\mathcal S)$ is evaluation of the amplified positive matrix at $\sum_i e_i\otimes e_i$. Its real Hahn–Banach extension on the selfadjoint part has value at the identity equal to its norm. Testing the complement of each positive contraction proves positivity. The reconstruction $\widetilde\Phi(a)_{ij}=\Lambda(E_{ij}\otimes a)$ has the correct order of indices. For a test column of vectors $v_r$, the scalar matrix in the proof has entries $Z_{ri}=(v_r)_i$. This gives precisely the quadratic form claimed and proves complete positivity in all sizes. Taking the upper-right corner extends the given map.

In that version the post-symmetrization operator bound can be proved by compressing the two inputs separately between normalized components of two test vectors. This only needs the scalar joint bound for the symmetric symbols. It therefore also avoids any ambiguity about transposition on amplifications.

## Consequence for the two-symbol criterion

There is a separate implication worth recording. [Aleksandrov and Peller, arXiv:1611.01593v1](https://arxiv.org/pdf/1611.01593v1#page=56), §3.4, introduce Theorem 3.4.1 as a sufficient condition and discuss the missing description for non-Fuglede sets. The finite argument above supplies necessity for their **discrete** Schur multipliers. For all $(z,w)\in F^2$ take variables $a(z,w),b(z,w)$ in the compact complex disks of radius $C$. Require the two-symbol identity, symmetry, and the joint operator bound on every finite restriction. These are closed conditions. Any finite family is satisfied by the argument on the union of the points involved. Compactness gives simultaneous kernels. The finite-restriction characterization in §2.1 then gives $a,b\in\mathfrak M(F\times F)$ with individual norms at most $C$. Conversely the identity with individual bounded symbols implies the usual operator estimate by finite spectral approximation. With a joint bound the same argument gives the exact constant. This compactness argument alone does not give Borel measurability of kernels.

If Borel representatives are wanted, one can start on a countable dense subset $D$ of $F$ and factor both discrete kernels there into scalar products of bounded Hilbert space vectors using Theorem 2.2.2 of that survey. The spans are separable. Send $z\in F$ to a sequence of points in $D$ converging to it by Borel choices, constant when $z\in D$. Take, simultaneously for the four vector functions, a Borel choice of weak cluster point. To do this, partition the compact metrizable product of the four weak balls into nested finite Borel partitions of diameters tending to zero and successively choose the first subcell visited infinitely often. The tests for infinitely many visits are Borel, and the limiting point is Borel. The extended scalar products are Borel by a countable coordinate expansion. The identity extends first with one point in $D$ by weak convergence and then with both points arbitrary by a second weak limit. This preserves the individual multiplier bounds and suffices for the discrete criterion. Neither this optional refinement nor a measurable Schur decomposition is needed for the Ky Fan proof.

## Sources and scope of the search

* A precise citation for the extension step is V. Paulsen, *Completely Bounded Maps and Operator Algebras*, Cambridge Studies in Advanced Mathematics **78**, Cambridge University Press, [Chapter 8, Theorem 8.2](https://doi.org/10.1017/CBO9780511546631.009), pp. 97–119 for the chapter. Crossref lists the chapter in 2003. I verified the theorem number and exact formulation in [G. Knese, arXiv:2502.01999v2, Theorem 2.2 and the preceding paragraph](https://arxiv.org/pdf/2502.01999v2), where the unital $C^*$-algebra, arbitrary operator subspace and unchanged complete bound are explicit. [Johnston, Kribs and Paulsen, arXiv:0711.3636v1, Theorems 13 and 14](https://arxiv.org/pdf/0711.3636v1) give the operator-system corner argument and extension statement. The relevant original literature includes [G. Wittstock, *Ein operatorwertiger Hahn-Banach Satz*, J. Funct. Anal. **40** (1981), 127–150](https://doi.org/10.1016/0022-1236(81)90064-1). I checked the latter's metadata only.
* [Aleksandrov and Peller, *Functions of compact operators under trace class perturbations*, §4, p. 7](https://arxiv.org/pdf/2402.09843v1#page=7), [English publication in 2025](https://doi.org/10.1090/spmj/1843), ask about coincidence of the ordinary classes and finite-size testing. The question is cited from the arXiv text. Their [survey, §§3.1, 3.4, 3.6](https://arxiv.org/abs/1611.01593) distinguishes ordinary estimates with both direct and adjoint inputs from unrestricted commutator estimates with just the direct input. Theorem 3.6.3 identifies the latter two classes. It does not supply the two-symbol necessity argument.
* [Kissin and Shulman, *Classes of operator-smooth functions I* (2005)](https://doi.org/10.1017/S0013091503000178), Theorem 3.5, already state a finite-test reduction including $S_b=B(H)$, with their conventions in Remark 2.1. This is a material precedent for finite operator-norm testing. Their $J$-Lipschitz definition (1.4) tests individual members of $J$, which is different for the trace class from testing all bounded normal operators whose difference is trace class. Their Corollary 5.4(ii) compares **commutator-bounded** classes across the endpoint ideals. It uses one divided difference. It does not yield the two-input ordinary statement on the plane.
* [Kissin, Potapov, Shulman and Sukochev, *Operator–Lipschitz functions on symmetrically normed ideals with nontrivial Boyd indices* (2025)](https://doi.org/10.1112/jlms.70218), [author manuscript](https://repository.londonmet.ac.uk/10510/1/Operator%20Lipsch%20Func%20Revision%20of%20Submission%20NEWVAR%20without%20showkeys.pdf), Theorem 2.1(ii), uses both inputs within one ideal. Theorem 4.6 and Corollary 4.8 concern nontrivial Boyd indices. Corollary 5.9 identifies commutator classes on planar sets and the ordinary class on real sets. Example 6.6(i) separates ordinary trace Lipschitzness from trace commutator boundedness. None gives the claimed ordinary comparison between the two endpoints. Their Problem 5.10 asks about $J$-Lip versus $J$-pLip. For closed sets with $0\in F$ the finite-to-all trace theorem in `compact.tex` directly addresses the $J=S_1$ case, because finite matrices pad by zero to members of $J$. For $0\notin F$ one must state the convention for finite spaces before drawing this consequence.
* [McDonald, Sukochev and Zanin, arXiv:2605.07564v2](https://arxiv.org/pdf/2605.07564v2), §2.1 and Appendix A, treat submajorization and operator Lipschitz functions on the real line. Their operators in this application are selfadjoint. [arXiv:2512.14006](https://arxiv.org/pdf/2512.14006), Theorems 6–7, addresses the Fuglede property of ideals, controlling an adjoint commutator by a direct one. That is a separate hypothesis. The [recent Aleksandrov–Peller paper on commuting pairs](https://arxiv.org/abs/2603.21351) treats relative perturbations and weighted sufficient conditions.

I searched OpenAlex and Crossref for operator Lipschitzness with normal operators, trace-class Lipschitzness, submajorization, Schur multipliers, completely bounded maps, Wittstock extension, Ky Fan bounds, and related titles, including recent records and citing work. I located no prior proof of the general ordinary two-input implication or the exact planar Ky Fan estimate in the sources inspected. Some requests were rate-limited, the arXiv search endpoint timed out, and I could not inspect every full text, including Kissin and Shulman's 2007 [*On fully operator Lipschitz functions*](https://doi.org/10.1016/j.jfa.2007.08.007) and its [corrigendum](https://doi.org/10.1016/j.jfa.2008.04.010). I make no priority claim.
