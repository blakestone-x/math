# Exact dimensions and a rank-one-slice model for exceptional bond-two tensor-network squares

Blake Stone — January 1, 2027

## Abstract

Bernardi, De Lazzari and Gesmundo (2021–2023), Conjecture 5.4, identify bond-two cycle tensor-network formats with expected dimension and predict exceptions for squares having opposite two-dimensional physical spaces. Their Table 2 leaves a one-dimensional gap between upper and lower bounds for five exceptional small square formats. We determine all exceptional square dimensions exactly, for arbitrary remaining physical dimensions, by a geometric description: up to independent changes of basis in the two opposite binary spaces, the four remaining tensor slices are independent rank-one matrices. This yields the matching upper dimension directly. A finite exact Jacobian certificate and two simple rank-amplification lemmas give all lower dimensions, extend the verified length-five cycle case to every longer cycle, and provide a direct uniform proof of the entire bond-two cycle dimension formula for lengths at least four. The previously established all-binary square hypersurface, the nonexceptional square dimensions, the long-cycle consequence of the older normal-MPS fundamental theorem, and the triangle classification are explicitly credited. The new exact exceptional square upper bounds and geometric model are the principal results.

## 1. Statement and source

For a cycle of length \(d\ge3\) with all bond dimensions two and physical dimensions \(n_i\ge2\), write
\[
 \Phi_{d,\boldsymbol n}(A)_{j_1,\ldots,j_d}
     =\operatorname{tr}(A_{1,j_1}\cdots A_{d,j_d}),
     \qquad A_{i,j}\in\operatorname{Mat}_2(\mathbb C).
\]
Let \(X_{d,\boldsymbol n}\) be the affine complex Zariski closure of its image. This is precisely the site-dependent, periodic matrix-product-state tensor-network variety in [1], with dimensions as stated in that paper's affine convention. We do not use translation-invariant tensors with one repeated core, nor divide by overall scalar normalization.

The expected dimension in [1], Conjecture 5.4, is
\[
 \min\left\{\prod_i n_i,\ 4\left(\sum_i n_i-d\right)+1\right\}.        \tag{1}
\]
The source identifies triangle exceptions and square exceptions with opposite binary sites. For squares, its Table 2 gives the expected dimension in nonexceptional formats (and the associated supercritical extensions), but five exceptional rows besides the all-binary row have a one-dimensional gap. Theorem 5.3 of [1] resolves the all-binary row: its dimension is 15, a degree-six hypersurface. We establish the exact dimensions of all exceptional squares.

**Theorem 1 (complete exceptional square dimension and geometry).** Let \(b,c\ge2\). With the cyclic order of physical spaces \(2,b,2,c\), there is an exact geometric description
\[
 X_{4,(2,b,2,c)}
   =\overline{(\mathrm{GL}_2\times\mathrm{GL}_2)\cdot
                   (\Sigma_1^{b,c})^{\,4}},                         \tag{2}
\]
where \(\Sigma_1^{b,c}\) is the affine cone of \(b\times c\) matrices of rank at most one, the Cartesian product denotes four independently chosen slices in the remaining two physical spaces indexed by the two binary coordinates, and the two general linear groups act in those binary spaces. The closure in (2) is Zariski closure in the four-way tensor space. In particular
\[
 \dim X_{4,(2,b,2,c)}=
 \begin{cases}
                  15,&b=c=2,\\
                  4(b+c),&\max(b,c)\ge3 .
 \end{cases}                                                     \tag{3}
\]
The first line is the existing [1, Theorem 5.3] result, included for completeness. The second line resolves every remaining exceptional square format, including the five starred gaps in [1, Table 2].

We also prove the following direct dimension formulas by a unified elementary induction, to give a complete account of the remaining cycle conjecture:
\[
 \begin{aligned}
 &\dim X_{4,\boldsymbol n}
      =4\left(\sum_i n_i-4\right)+1
       &&\text{if no opposite pair has both physical dimensions two},\\
 &\dim X_{d,\boldsymbol n}
      =4\left(\sum_i n_i-d\right)+1
       &&\text{if }d\ge5,\quad n_i\ge2.                  
 \end{aligned}\tag{4}
\]
The first line is consistent with the already certified nonexceptional small square cases and their extensions in [1]. The second line follows as a consequence also of the older fundamental theorem of normal, site-dependent matrix-product states [2], as explained in Section 7; we give a separate finite-differential induction. Thus we do not claim first priority for the long-cycle identity.

Equations (3)–(4), with the triangle results already established in [1, Section 5.1] and developed further in [3], verify the entire expected-dimension/exception classification of Conjecture 5.4. In particular every exceptional square has strictly smaller dimension than (1): the all-binary square has dimension 15 instead of 16, while every other exceptional square has dimension \(4(b+c)\) instead of \(4(b+c)+1\). The NLA catalogue [4], TR-38, records the long-cycle part of the question. The new principal contribution is the exact exceptional-square classification and slice model, not an assertion that every line of (4) was previously unknown.

## 2. The general gauge upper bound

The parameter domain of \(\Phi_{d,\boldsymbol n}\) is an affine space of dimension \(4\sum_i n_i\). Its gauge transformations are
\[
           A_{i,j}\longmapsto G_{i-1}^{-1} A_{i,j}G_i,
          \quad G_i\in\mathrm{GL}_2,\quad G_0=G_d,
\]
which leave every trace product unchanged by cyclicity of trace. Their infinitesimal directions are
\[
           \delta A_{i,j}=-H_{i-1}A_{i,j}+A_{i,j}H_i,
           \quad H_i\in\operatorname{Mat}_2,\quad H_0=H_d.
\]
They belong to the kernel of the differential. The rank of the linear map from \((H_i)\) to these directions is at most \(4d-1\), since a common scalar tuple \(H_i=\lambda I\) is always in its kernel. It is exactly \(4d-1\) at generic parameters. To see this, choose at every site \(A_{i,1}=I\); this makes a zero gauge direction imply \(H_{i-1}=H_i\) for all \(i\). At two different sites choose their second matrices to be respectively \(\operatorname{diag}(0,1)\) and \(\left(\begin{smallmatrix}0&1\\1&0\end{smallmatrix}\right)\). The common \(H\) must commute with both, hence must be scalar. Further physical matrices are arbitrary. A maximal nonzero minor of this gauge direction map at the chosen parameters is a nonzero polynomial, so the same rank holds on a nonempty Zariski open subset of the parameter space.

Over characteristic zero the generic Jacobian rank of a polynomial map from an irreducible affine space equals the dimension of its Zariski-closed image. This follows, for example, from the equality of transcendence degree and rank of the differentials of the coordinate functions over the rational function field. Since the gauge differential has rank \(4d-1\) on a dense open subset, the generic Jacobian rank of \(\Phi\) is at most
\[
                 4\sum_i n_i-(4d-1)
                    =4\left(\sum_i n_i-d\right)+1.
\]
This proves the gauge upper bound in (1), in agreement with the general source [1]. The ambient dimension is \(\prod_i n_i\), giving the extra minimum there. No priority is claimed for gauge invariance or its dimension method.

## 3. Two rank-amplification lemmas

We first verify the matrix product spanning property needed by both inductions. At any specified ordered list of at least two sites, each having physical dimension at least two, the products obtained by choosing one physical matrix at each of those sites generically span \(\operatorname{Mat}_2(\mathbb C)\). Indeed specialize the first matrices at all listed sites to \(I\), and the second matrices at two selected sites (in their prescribed order) to \(E_{12},E_{21}\). Then the product list contains
\[
                       I,\ E_{12},\ E_{21},\ E_{11},
\]
a basis. The existence of a four-by-four nonzero vectorized-product minor proves that full spanning is a nonempty Zariski open condition. This holds for products of all sites and also for all remaining sites after omitting any one site, using their cyclic order, since \(d\ge3\). Each of these finitely many full-span conditions can coexist with any specified nonzero Jacobian minor condition: all are nonempty Zariski open subsets of the same irreducible affine parameter space, and their finite intersection is nonempty. Equivalently multiply their respective nonzero minor polynomials.

We record the two rank transfer principles for a general fixed bond dimension \(r\) when the requisite full matrix-product span holds, though we will apply them only at \(r=2\). Denote the generic differential rank of the trace-product map by \(D\).

**Lemma 2 (insert one binary site).** Suppose the product matrices of all old sites span \(\operatorname{Mat}_r\) at a point where the old Jacobian has rank \(D\). Inserting a new site with two physical labels increases the generic differential rank by at least \(r^2\).

*Proof.* Insert the new site at the end of the cyclic list (any other position reduces to this by cyclic relabeling). At the first new physical matrix take the identity \(I_r\), and at the second take any \(r\times r\) matrix \(B\). Restrict the output tensor coordinates to those whose new label is the first label. The derivatives in the old parameters then give precisely the old Jacobian. Choose \(D\) of their derivative vectors whose restriction is linearly independent. Next vary only the \(r^2\) entries of the second new physical matrix \(B\); these derivatives vanish identically on that first-label slice. Their second-label slice is the linear map
\[
                  C\longmapsto
              \big(\operatorname{tr}(A_{1,j_1}\cdots A_{d,j_d}C)\big)_{\boldsymbol j}.
\]
It is injective by the matrix-product span condition and the nondegeneracy of the trace bilinear form on \(\operatorname{Mat}_r\). Consequently these \(r^2\) new derivatives are independent. They are also independent of the chosen old derivatives, since the latter are already independent after restriction to the first-label slice. Thus the new Jacobian has rank at least \(D+r^2\) at this parameter point. We do not need to analyze the derivatives of the first matrix \(I_r\); the displayed independent column family suffices. \(\square\)

**Lemma 3 (enlarge one physical dimension).** Suppose the products of the other sites of the cycle, in cyclic order after a specified site \(i\), span \(\operatorname{Mat}_r\) at an old rank-\(D\) Jacobian point. Increasing \(n_i\) by one increases the generic differential rank by at least \(r^2\).

*Proof.* Keep all old matrices and add a new matrix \(B\) at site \(i\). On coordinates whose label at this site is old, the old derivatives are unchanged. The derivatives in the new matrix vanish there. On the new-label slice the latter form the linear map
\[
    C\longmapsto
       \big(\operatorname{tr}(C A_{i+1,j_{i+1}}\cdots
                                A_{d,j_d} A_{1,j_1}\cdots
                                A_{i-1,j_{i-1}})\big).
\]
Again cyclicity of trace gives this formula and full span plus the trace pairing gives injectivity. The same independent-column argument proves the result. \(\square\)

The spanning observation preceding Lemma 2 ensures that both lemmas apply at each step of our bond-two inductions, even if a particular displayed rank witness lacks some additional spanning property. We are making an existence statement at a generic parameter point: the simultaneous nonzero-minor conditions are justified before every application. This is why no special witness needs to be chosen recursively to preserve all products.

## 4. Four small exact Jacobian certificates

The companion standalone Python verifier [5] supplies explicit binary matrices and performs four exact modular rank computations. The parameter count in each case is \(4\sum n_i\) and the output count is \(\prod n_i\). For the output row indexed by \((j_1,\ldots,j_d)\), the derivative in entry \((p,q)\) of matrix \(A_{i,k}\) is zero unless \(k=j_i\). In that case it is the \((q,p)\)-entry of the ordered cyclic matrix product of all matrices at the other sites:
\[
        \frac{\partial \Phi_{\boldsymbol j}}
                           {\partial (A_{i,j_i})_{p,q}}
       =(A_{i+1,j_{i+1}}\cdots A_{d,j_d}
                         A_{1,j_1}\cdots A_{i-1,j_{i-1}})_{q,p}.
\]
This follows from differentiation and cyclicity of trace, and is the actual coefficient used in the code.

The verifier stores the binary matrices explicitly; no random seed, external numerical optimizer, or floating-point rank calculation is needed. Matrix products are computed over \(\mathbb F_2\), each differential row is packed into an arbitrary-precision binary integer, and ordinary Gaussian elimination uses XOR to eliminate the highest occupied bit when a matching pivot is present. Distinct pivot indices give an independent row set by the triangular leading-bit property. Each discarded zero row lies in the span of previous rows. The pivot count is thus exactly the rank over \(\mathbb F_2\). Since the matrices themselves have integer entries, every differential matrix is integer-valued before reduction; a nonzero modular minor proves a nonzero integer minor and hence at least the same rank over \(\mathbb C\).

The verifier has been executed successfully and prints:

```
long_binary (2, 2, 2, 2, 2) 32 40 21
square_nonexceptional (2, 2, 3, 3) 36 40 25
square_exceptional (2, 3, 2, 2) 24 36 20
square_all_binary (2, 2, 2, 2) 16 32 15
ALL EXACT F2 CERTIFICATES PASS
```

The final three integers on each line are differential rows, columns and rank. The source [1] already contains numerical differential lower bounds for these base cases, and indeed gives the exact all-binary square dimension by its invariant theorem. Our certificates are small independently reproducible proofs of the respective Jacobian lower bounds, used to make the present argument self-contained at its finite bases. The new scope is not the isolated base ranks.

## 5. Exact generic and exceptional square/cycle dimensions

### 5.1. Long cycles

In length five with all physical dimensions two, the exact lower rank 21 of Section 4 meets the gauge upper bound \(4(10-5)+1=21\). By Lemma 2, inserting a binary site increases the rank by at least four, while the gauge bound also increases by exactly four. Iteration proves equality \(4d+1\) when every physical dimension is two and \(d\ge5\). At fixed length, Lemma 3 then proves equality \(4(\sum n_i-d)+1\) for every larger physical dimension, since each one-unit increase raises both lower bound and upper bound by four.

The minimum with the ambient dimension does not change these results. At the binary base for any \(d\ge5\), \(2^d\ge4d+1\). Increasing any physical dimension by one increases the ambient dimension by at least \(2^{d-1}>4\), whereas the gauge bound grows by four. This proves the long-cycle line of (4) for every specified format. It is a direct Jacobian proof using a single length-five base, not by searching all lengths or physical dimensions.

### 5.2. Nonexceptional squares

If no opposite pair of physical dimensions is both two, then each of the two opposite pairs contains at least one dimension at least three. A choice of one such vertex from each opposite pair selects two adjacent vertices. By a cyclic rotation, the format therefore componentwise dominates \((2,2,3,3)\). The exact lower rank 25 there meets the gauge upper bound \(4(10-4)+1=25\). Applying Lemma 3 repeatedly at any site yields the first line of (4), with the ambient comparison automatic as it holds at the base and every enlargement adds at least eight ambient coordinates. This gives a short uniform argument for the nonexceptional square cases, which agree with the source's known Table 2 cases and their supercritical extensions.

### 5.3. Exceptional squares: the exact slice model

Write the physical dimensions in their cyclic order as \((2,b,2,c)\). Denote the two matrices at site 1 by \(A_0,A_1\), those at site 3 by \(C_0,C_1\), and the arbitrary matrices at sites 2 and 4 by \(B_j,D_l\). We exhibit a normal form on a nonempty Zariski open subset of the entire affine parameter space: \(A_0,C_0\) are invertible, and both \(A_1A_0^{-1}, C_1C_0^{-1}\) have distinct eigenvalues. These are open algebraic conditions after clearing the nonzero determinant denominators; they are nonempty by taking identities and diagonal matrices with distinct eigenvalues.

Use the four independent bond gauges \(G_0,G_1,G_2,G_3\) (with \(G_4=G_0\)). Choose \(G_0\) to diagonalize \(A_1A_0^{-1}\), and set \(G_1=A_0^{-1}G_0\), so the transformed \(A_0\) is \(I\) and the transformed \(A_1\) is diagonal with distinct entries. Independently choose \(G_2\) to diagonalize \(C_1C_0^{-1}\), and set \(G_3=C_0^{-1}G_2\); this makes the transformed \(C_0=I\) and \(C_1\) diagonal distinct. This is simultaneous precisely because sites 1 and 3 are opposite: their two gauge pairs are disjoint. The gauge transformations change \(B_j,D_l\) but leave the tensor unchanged and impose no additional conditions on these matrices. Each normalized opposite binary pair spans the full two-dimensional diagonal matrix space.

By invertible physical changes of basis in each binary space, replace those two pairs by their diagonal projector basis \(E_{11},E_{22}\). In these basis coordinates the tensor has entries
\[
             T'_{\alpha,j,\gamma,l}
                =\operatorname{tr}(E_{\alpha\alpha}B_j
                                     E_{\gamma\gamma}D_l)
                = (B_j)_{\alpha,\gamma}(D_l)_{\gamma,\alpha},
                 \qquad \alpha,\gamma\in\{1,2\}.          \tag{5}
\]
Thus each fixed \((\alpha,\gamma)\) slice as a \(b\times c\) matrix in \(j,l\) has rank at most one. Conversely, given any four independently chosen such rank-one-or-zero matrices, factor each into two vectors of lengths \(b,c\); assign the first vector to the indicated \((\alpha,\gamma)\) entry across the \(B_j\)'s, and the second to the \((\gamma,\alpha)\) entry across the \(D_l\)'s. These assignments are independent for the four entries and recover exactly the specified slices in (5). This proves that the projector-basis tensors are precisely the Cartesian product of four rank-one cones. Arbitrary invertible physical transformations in the two binary spaces are themselves admissible in the trace-product parameterization, as they merely replace the local matrices by their linear combinations.

We have shown that a generic parameter point has image in the two-physical-group saturation on the right side of (2), and conversely every point of that saturation is a trace-product tensor. The image of a dense parameter open set is dense in the full image closure (continuity in the Zariski topology suffices). Taking closures proves the exact geometric identity (2). This statement is an orbit-saturation closure description; it does not assert that every boundary tensor has an invertible projector-basis normalization without limits.

### 5.4. Sharp upper bound from the slice model

The dimension of the rank-one-or-zero affine matrix cone \(\Sigma_1^{b,c}\) is \(b+c-1\), as witnessed by the nonzero-factor map \((u,v)\mapsto uv^{\mathsf T}\) with a one-dimensional scaling fiber. Consequently the dimension of the four-slice product is \(4(b+c-1)\). To count the effect of the two physical \(\mathrm{GL}_2\) actions on it, we must not simply add eight parameters; four of those can be absorbed in the slices themselves.

Specifically, in each acting \(\mathrm{GL}_2\) matrix normalize each of its two columns by its first selected nonzero entry, choosing one of the two coordinates according to which is nonzero. On each of these finitely many patches write the matrix as a normalized two-column matrix times a nonsingular diagonal column-scaling matrix. The normalized matrices have at most two free complex scalar coordinates each (one per column), subject only to nonvanishing determinants. The two diagonal column scalings act on the four slice coordinates by multiplying each slice by a nonzero scalar, which preserves the Cartesian product \((\Sigma_1^{b,c})^4\). Thus in the saturation all column scalings can be absorbed into the arbitrary slice inputs. The saturation is covered by finitely many images of parameter spaces of dimension at most
\[
                      4(b+c-1)+2+2=4(b+c).
\]
Taking closures cannot increase this dimension bound. This argument explicitly accounts for the redundant four scalars and proves the desired sharp exceptional upper bound when \(\max(b,c)\ge3\).

### 5.5. Exceptional lower bounds and completion

At \((2,3,2,2)\), the exact Jacobian rank in Section 4 is 20, meeting the upper bound \(4(3+2)=20\). By cyclic symmetry the same is true for \((2,2,2,3)\). Every exceptional format \((2,b,2,c)\) with at least one of \(b,c\) at least three dominates one of these two bases after the allowed cyclic rotation. Each increase of \(b\) or \(c\) raises the lower bound by four via Lemma 3. It also raises the upper bound in Section 5.4 by four. Thus the exact dimension is \(4(b+c)\) in all these cases.

For the remaining binary square \((2,2,2,2)\), [1, Theorem 5.3] explicitly proves exact dimension 15 by its degree-six invariant. We use that upper bound as a prior theorem and do not rederive its invariant; the fourth exact rank witness of Section 4 also confirms the matching lower bound without relying on floating-point computation.

This completes the claimed classification of every bond-two square and every longer cycle. For an exceptional square other than the all-binary case, the ambient dimension \(4bc\) is at least \(4(b+c)+4\) (because \(b,c\ge2\) and \(b+c\ge5\)). Thus (1) is \(4(b+c)+1\), exactly one more than (3). The five starred gaps beside the all-binary case in [1, Table 2] are now equalities at their recorded lower bounds, namely \(20,24,24,28,32\), and the formula settles every larger exceptional format as well.

## 6. Interpretation and scope

The slice model (2) gives geometric information beyond a dimension bound: in suitable generic bases of the opposite two-dimensional spaces, the remaining four matrix slices have rank one independently. It is a useful elementary normal form for the exceptional square geometry. We do not assert uniqueness of those bases, a defining ideal of the Zariski closure, or membership of every boundary tensor without closure. The trace-product induction also clarifies why enlarging physical dimensions and inserting binary sites can transfer finite exact Jacobian certificates without requiring any genericity of the original tensor itself.

We state the general rank-transfer principles with their span assumptions for arbitrary fixed bond dimension \(r\), but no unconditional full dimension theorem is claimed for every \(r>2\). Other graph types, periodic tensors with tied site cores, and tensor-network membership/identifiability outside the cited assumptions are not addressed.

## 7. Priority and references

[1] A. Bernardi, C. De Lazzari and F. Gesmundo, *Dimension of Tensor Network Varieties*, arXiv:2101.03148, https://arxiv.org/abs/2101.03148 . Theorem 1.1, Corollary 1.2, Section 5, especially Table 2 (p. 24), Theorem 5.3 (p. 23, hypersurface degree six) and Conjecture 5.4 (p. 25). Their small-format rank calculations, nonexceptional cases, supercritical extensions, gauge upper bounds and triangular results are prior and credited. The exceptional-square entries besides the all-binary row are left as strict lower/upper gaps in their Table 2.

[2] A. Molnár, J. Garre-Rubio, D. Pérez-García, N. Schuch and J. I. Cirac, *Normal projected entangled pair states generating the same state*, New J. Phys. **20** (2018), 113017, DOI:10.1088/1367-2630/aae9fa, arXiv:1804.04964, https://arxiv.org/abs/1804.04964 . Corollary 2 explicitly gives finite-size **site-dependent** normal MPS gauge uniqueness when every length-\(L\) consecutive block is injective and the cycle length is at least \(3L\); its following sentence states the strengthened \(2L+1\) result in Appendix A. For bond two and physical dimensions at least two, every consecutive two-site product span is generically \(\operatorname{Mat}_2\) by the spanning argument of Section 3, so \(L=2\). Thus the expected long-cycle dimension already follows from this fundamental theorem: restrict the parameterization to that dense open normal domain, whose equal-image normal parameters constitute a gauge orbit of dimension \(4d-1\), and apply the fiber dimension theorem. Even using just the main \(3L\) result covers \(d\ge6\), while the length-five base was already checked in [1]. We explicitly credit this prior implication, and present Section 5.1 as a separate direct Jacobian proof, not as a first long-cycle solution.

[3] A. Bernardi and F. Gesmundo, *Triangular tensor networks, pencils of matrices and beyond*, arXiv:2602.15114, https://arxiv.org/abs/2602.15114 . This recent paper classifies the triangular matrix-pencil formats and their dimensions, particularly those with one physical dimension two. The triangle cases are not new claims of our paper.

[4] *Open Problems in Numerical Linear Algebra*, TR-38, “Dimension of the bond-two periodic tensor train,” status checked December 30, 2026, https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/tensor-computations/TR-38/README.md . The catalogue presents the long-cycle formula as partially resolved. As explained above, the older normal-MPS theorem already provides an indirect general implication. Our principal new exact classification is the exceptional square regime of its original Conjecture 5.4.

[5] Companion exact verifier, `BondTwoCycleTensorNetworkJacobianCertificate.py`.

[6] *Quotient geometry of tensor ring decomposition*, arXiv:2601.21874, https://arxiv.org/abs/2601.21874 , actual Theorem 3.1 gives uniqueness up to local gauge under each single site's full-rank/injectivity condition \(n_k\ge r_kr_{k+1}\), citing [2]. In particular this does not cover the opposite-binary exceptional squares. Related quotient geometry and generic uniqueness are not claimed new here.

Targeted current and historical searches for the exact Conjecture 5.4, exceptional square dimension, and bond-two cycle tensor-network dimensions recovered these exact antecedents. No matching sharp exceptional-square upper dimension or full four-slice generic normal-form result was located. Raw WRS (14,045) and AIRR (5,021) exact source and semantic searches had one adjacent WRS hit, *Dimension-independent testing of tensor-network states on the original graph*, WRS-P006480-v1, whose actual record concerns sampling complexity of membership testing, not algebraic dimension.
