# Finite-to-asymptotic tiling amplification for planted rank-one recovery

Blake Stone — January 1, 2027

## Abstract

Dastidar, Weicht and Wein (2025) established generic success of the Johnston–Lovitz–Vijayaraghavan planted rank-one recovery algorithm for subspace dimension at most \((1-o(1))mn/2\); they conjectured success up to the dimension-counting threshold \((1+o(1))mn/\sqrt2\). We prove a new unconditional asymptotic success constant \(169/256=0.66015625\), simultaneously for every number of planted vectors. The proof amplifies a finite certified instance into arbitrarily large matrices by tiling. The coefficient system of all two-by-two minors splits into independent interaction blocks according to unordered row-band and column-band pairs; these are intra-tile, same-band, and diagonal-crossing blocks. Four self-contained exact binary rank certificates verify all interaction types at tile size 16, and an additional tile size 13 uses the source's rigorous finite theorem and two binary interaction certificates. The result is an infinite-dimensional-range theorem, not a finite numerical experiment or the full conjectured threshold.

## 1. Problem and statement

For positive integers \(m,n,R\) with \(m,n\ge2\) and \(0\le s\le R\), let \(V_1,\ldots,V_R\) be generically chosen real \(m\times n\) matrices, with precisely the first \(s\) constrained to have rank one (the other matrices have no constraint). "Generic" means outside a proper algebraic exceptional set of the entries and rank-one factors. Form the matrix of linear coefficients of the \(2\times2\) minors of \(\sum_i z_i V_i\) as quadratic polynomials in \(z\), using the columns indexed by
\[
\mathcal J=\{(i,j):1\le i<j\le R\}
 \cup\{(i,i):s<i\le R\}.
\]
The excluded diagonal columns are identically zero. We denote this rectangular coefficient matrix by \(M(V)\), with one row per unordered pair of distinct actual row indices and unordered pair of distinct actual column indices. Full column rank is equivalent to the span of the minors being all quadratics whose coefficients of the planted squares vanish.

This is exactly the algebraic condition in Dastidar–Weicht–Wein [1], Eq. (5), Conjecture 6.1, and the Open Problems in Numerical Linear Algebra catalogue [2], TR-34. The necessary inequality is
\[
\binom m2\binom n2\ge\binom{R+1}2-s.
\]
The positive proof of [1], Theorem 2.5 and Corollary 2.6, gives an asymptotic sufficient constant \(1/2\), whereas the conjectured one is \(1/\sqrt2\).

**Theorem 1.** Either pair
\[
             (d,r)=(16,169)\quad\hbox{or}\quad(13,109)
\]
may be used in the following sufficient condition. Put \(T_d=\lfloor m/d\rfloor\lfloor n/d\rfloor\). If
\[
\left\lceil\frac{s}{r}\right\rceil+
\left\lceil\frac{R-s}{r}\right\rceil\le T_d,             \tag{1}
\]
then \(M(V)\) generically has full column rank. In particular, for every \(s\le R\), the simple bound
\[
        R\le r(T_d-1)                                   \tag{2}
\]
suffices when \(T_d\ge1\). For \(s=0\) or \(s=R\), the stronger bound \(R\le rT_d\) holds. Thus, uniformly in \(s\), as \(\min(m,n)\to\infty\) the sufficient dimension range is
\[
       R\le(169/256-o(1))mn.
\]
Here the last notation means the explicit bound (2) with \((d,r)=(16,169)\), whose ratio to \(mn\) tends to \(169/256\); no uniformity for one dimension fixed is claimed. The size-13 certificate yields another valid bound for dimensions not efficiently divisible into 16-wide bands.

The resulting generic subspace dimension really is \(R\), since \(R\) linearly independent generic matrices can be chosen obeying the plant constraint, as witnessed by distinct elementary matrices. By the rank-to-recovery reduction established in [1], the conclusion yields success of the same polynomial-time planted rank-one recovery algorithm in this enlarged range. When \(s=0\), it certifies absence of rank-one matrices. We make no robustness/noise guarantee.

## 2. Tiling lemma

We give the structural amplification separately. For a fixed square tile size \(d\) and local capacity \(r\), consider the following three finite conditions.

(A) Within a \(d\times d\) tile, \(r\) arbitrary matrices yield full column rank on all \(\binom{r+1}2\) quadratic columns for some real choices, and \(r\) rank-one matrices yield full column rank on their \(\binom r2\) off-diagonal columns for some choices.

(B) Take two \(d\times d\) tiles sharing one row band but lying in disjoint column bands. The coefficient system of their bilinear cross products has full rank \(r^2\) for some choice of \(r\) rank-one matrices in each tile.

(C) Take four \(d\times d\) tiles arranged as
\[
                    \begin{pmatrix}A&B\\C&D\end{pmatrix}.
\]
The coefficient rows using different row bands and different column bands yield full rank \(2r^2\) on the cross columns corresponding to the opposite-tile pairs \(A,D\) and \(B,C\), for some choice of \(r\) rank-one matrices in each tile.

**Lemma 2.** If (A), (B), (C) hold, then in any \(m\times n\) matrix the same full column rank holds generically whenever
\[
     \lceil s/r\rceil+\lceil(R-s)/r\rceil
       \le\lfloor m/d\rfloor\lfloor n/d\rfloor.        \tag{3}
\]

**Proof.** Partition the first \(d\lfloor m/d\rfloor\) actual rows into consecutive row bands of size \(d\), and similarly the columns. There are \(T_d=\lfloor m/d\rfloor\lfloor n/d\rfloor\) full tiles. Set entries outside these full tiles to zero. By (3) allocate the \(s\) planted variables to at most \(\lceil s/r\rceil\) tiles, each containing at most \(r\) planted variables and no unrestricted ones. Similarly allocate the \(R-s\) unrestricted variables to at most \(\lceil(R-s)/r\rceil\) different tiles. Empty groups require no tiles. Assign to every variable a matrix supported wholly in its own tile. Within a planted tile, a nonzero rank-one matrix on the tile remains rank one after padding by zero. Within an unrestricted tile every \(d\times d\) matrix is allowed. These are legitimate specializations of the original parameter family.

We organize the rows of the coefficient matrix by the unordered multiset of its two row bands and the unordered multiset of its two column bands. Either multiset can have a repeated band. Rows involving any unused actual row or column outside the tiled rectangle may be discarded. Every coefficient column belongs to exactly one such pair of multisets: take the row bands of the two variable tiles and their column bands, with repetition for a square column or for tiles in the same band. Moreover, its entries in every other row block vanish identically. Indeed the coefficient of \(z_i z_j\) in a \(2\times2\) determinant is a signed sum of products of one entry from each variable matrix; each nonzero product uses two distinct actual rows and two distinct actual columns, and so must use exactly those two row bands and those two column bands. The same observation for \(z_i^2\) uses two entries from the one tile. Coefficients where there is no possible nonzero product are zero and do not affect the assertion.

Thus the only possible types of column blocks are:

* Both band multisets repeated: exactly one tile can supply the columns; this is (A), with the square columns present precisely for unrestricted variables.
* The row multiset repeated and the column bands different: precisely one pair of distinct tiles in the same row band can contribute. This is (B). The transpose argument covers the repeated column multiset case.
* Both band pairs different: four tiles are involved; exactly their two opposite pairs \(A,D\) and \(B,C\) can contribute, as in (C). Adjacent-tile pairs belong to a repeated-band case, and within-tile pairs to the first case.

If some tiles contain fewer than \(r\) variables or none, delete the corresponding columns from a full rank witness of the appropriate type, retaining the same rows. The remaining columns are still independent. For (B) and (C), the all-rank-one witnesses also witness the required blocks when some of their tiles are unrestricted, since an unrestricted matrix is permitted to specialize to a rank-one matrix. Every requested block is therefore individually of full column rank for some choice obeying its actual tile parameter constraints. The same is true for each single-tile block by (A), including all smaller capacities by restriction.

To justify simultaneous choices, parameterize each planted variable by two independent \(d\)-vectors on its tile, and every unrestricted variable by \(d^2\) unconstrained entries. This gives one real affine space of parameters for the entire finite grid. For each nonempty column block, choose a maximal square minor which is nonzero at one of its permissible witnesses; that determinant is thus a nonzero polynomial in this common space (it ignores irrelevant variables). The product of these finitely many nonzero polynomials is nonzero, since the polynomial ring over \(\mathbb R\) is an integral domain. The nonvanishing conditions can therefore hold simultaneously at some real point. To ensure every plant is nonzero, include for each plant the polynomial \(\sum_i u_i^2\sum_j v_j^2\), which is nonzero as a polynomial. To ensure actual linear independence one may include a nonzero full-column minor of the matrix of variable vectors: such a minor exists in this tile parameter space by selecting distinct elementary matrices within each tile, provided \(r\le d^2\), as will hold below. Alternatively one may add independence as a separate generic condition on the full unrestricted ambient parameters.

Permute rows and columns by the band blocks. The matrix consists of disjoint rectangular blocks with independent columns (plus possibly zero or surplus rows), hence its full column set is independent. We have found one allowed real specialization of the original problem with full column rank. Finally parameterize the original, unpadded \(m\times n\) matrices by all ambient entries and planted rank-one factors. The nonzero maximal minor at the tiled witness is a nonzero polynomial in these original parameters, proving the generic assertion. This establishes the lemma. \(\square\)

## 3. Exact certificates for \(d=13,r=109\)

### 3.1 The single-tile block is a prior finite theorem

For \(d=13\),
\[
             d^2/\sqrt2=169/\sqrt2<120,\qquad
             \binom{13}{2}^2=6084,\qquad
             \binom{110}{2}=5995\le6084.
\]
Theorem 6.3 of [1] explicitly proves Conjecture 6.1 for every \(m,n\ge2\) with \(mn/\sqrt2\le120\), at \(s=0\) and \(s=R\), when their inequality (5) holds, using rigorous modular determinants with recorded witnesses. This verifies (A) at both endpoints. We do not use the starred Theorems 6.4 or 6.5, whose larger parameter checks are only floating point. Nor do we assert a new finite intra-tile result: it is exactly the existing Theorem 6.3. The pure-tile allocation is what lets us use the two endpoint cases for every global plant count, without requiring the finite mixed case.

### 3.2 Same-band interaction

Index actual rows inside the common row band by \(i,j\), \(1\le i<j\le d\), and actual columns inside their respective column bands by \(p,q\), \(1\le p,q\le d\). Let one tile contain rank-one matrices \(u_h v_h^{\mathsf T}\), \(1\le h\le r\), and the other contain \(z_l w_l^{\mathsf T}\), \(1\le l\le r\). The coefficient of the cross monomial of variables \(h,l\) in the row \((i,j,p,q)\) is
\[
             (u_{h,i}z_{l,j}-u_{h,j}z_{l,i})\,
                        v_{h,p}w_{l,q}.                 \tag{4}
\]
Indeed the first tile occupies the first column band and the second occupies the second, with both determinant terms possible only in this order of the tile factors. The row block contains \(\binom d2 d^2 =13182\) rows and \(r^2=11881\) columns.

The companion exact verifier [3] supplies explicit binary vectors \(u_h,v_h,z_l,w_l\) whose coefficient matrix (4), reduced modulo 2, has rank 11881. It stores the transposed coefficient matrix implicitly as one row per variable pair, with the vectorized entries (4), reducing by ordinary XOR elimination over \(\mathbb F_2\). The number of independent rows equals the number of columns of the original coefficient matrix. Every entry of the original real coefficient matrix is an integer for these choices. Full rank modulo 2 proves that a maximal determinant is odd and nonzero over \(\mathbb Z\), hence over \(\mathbb R\). This proves (B), and its transpose covers the same-column case.

### 3.3 Diagonal-crossing interaction

For four tiles arranged as in (C), let \(A_h,B_h,C_h,D_h\) denote the matrices of the corresponding variables in those tiles, not the full variable sums. The two distinct row bands and column bands determine actual indices \(i,k\) from the first and second row bands and \(p,q\) from the first and second column bands. The row has one entry for each opposite pair:
\[
 \begin{array}{ll}
 \text{pair }(A_h,D_l): & A_h(i,p)D_l(k,q),\\
 \text{pair }(B_h,C_l): & -B_h(i,q)C_l(k,p).
 \end{array}                                             \tag{5}
\]
The coefficient does not have a second product in the same monomial, because the two opposite tiles have disjoint rows and columns. Both kinds of columns occupy the same row block; the rank certificate therefore tests their **joint** independence, not merely the two ranks separately.

There are \(d^4=28561\) rows and \(2r^2=23762\) columns. The verifier [3] stores rank-one binary factorizations of each of the four tile families and constructs all columns of (5) in the common row-coordinate order \((i,p,k,q)\). For the stored third array the verifier's axes are \((p,k)\), so its actual matrix \(C_l\) is the transpose of that stored rank-one array (equivalently, interchange its two free factors). This produces exactly (5) in the stated common row order and does not alter the admissibility of the witness. Their joint rank over \(\mathbb F_2\) is 23762. The same nonzero-integer-minor argument proves their real independence, including the indicated minus sign, which disappears only upon reduction modulo 2. This establishes (C).

### 3.4 Reproducibility and exactness

The supplied verifier is self-contained apart from NumPy's exact unsigned-integer array operations. Its 2616 input bytes store all \(12r=1308\) binary-factor vectors as little-endian 16-bit integers, the lower 13 bits of each giving its coordinates. The input SHA-256 is
\[
\texttt{8ab2d81f08e4f5bdc6ec3a5b6823d06a578a6b192d4eaf1f05d30435c7f578e1}.
\]
The embedded base64 literal makes the witness independent of random-generator choices or library seed implementation. The rank routine packs each binary row into an arbitrary-precision Python integer; its leading bit is a pivot index, and XOR with a previously stored pivot row eliminates that bit. Every stored pivot is distinct, and a discarded zero vector is exactly a linear dependency. Induction over the processed rows proves that the pivot count is the rank. There are no floating-point operations, numerical tolerances, or Monte Carlo in the verification. The witness generation was exploratory; only the exact successful certificate is used in the proof.

The output is

```
same-band (11881, 11881) rows 13182
diagonal (23762, 23762) rows 28561
ALL EXACT F2 CERTIFICATES PASS
```

We need just these two finite cross-interaction checks, together with the already established intra-tile theorem. The amplification lemma then applies to arbitrarily many bands, including unequal numbers of row and column bands and unused border rows and columns.

## 4. A larger self-contained exact tile certificate: \(d=16,r=169\)

The previous section uses the source's rigorous finite theorem for the two intra-tile cases at size 13. We now increase the density through an independent **four-block** certificate at size 16, beyond the range of that finite theorem. No finite mixed-plant computation is needed, by Lemma 2.

Here \(\binom {16}2=120\), so an intra-tile block has \(120^2=14400\) rows. The unrestricted block includes \(r(r+1)/2=14365\) columns and the all-planted case has \(r(r-1)/2=14196\) columns.

For an intra-tile matrix family \(A_h\), the diagonal column of variable \(h\) (if unrestricted) in the row \((i,j,p,q)\), \(i<j,p<q\), is
\[
 A_h(i,p)A_h(j,q)-A_h(i,q)A_h(j,p).
\]
The off-diagonal column of variables \(h,l\) is
\[
 \begin{split}
 A_h(i,p)A_l(j,q)+A_l(i,p)A_h(j,q)
 -A_h(i,q)A_l(j,p)-A_l(i,q)A_h(j,p).
 \end{split}
\]
These formulas are the actual coefficients in the minor of the formal linear combination; in particular the diagonal is not obtained by doubling a polarized term, which would incorrectly vanish in characteristic two. The supplied verifier [4] uses these exact signed formulas reduced modulo 2. For the unrestricted intra-tile case it supplies 169 binary \(16\times16\) matrices. For the all-planted intra-tile case it supplies 169 matrices factored as outer products of two nonzero binary \(16\)-vectors. The two exact ranks are respectively 14365 and 14196. The modulo-2 maximal minors therefore also give full ranks over the reals. This proves (A) at size 16 without relying on any source floating-point computation or conjecture.

The same-band block, equation (4), has \(120\cdot16^2=30720\) rows and \(169^2=28561\) columns. The diagonal-crossing joint block, equation (5), has \(16^4=65536\) rows and \(2\cdot169^2=57122\) columns. The verifier supplies all-rank-one binary witnesses for these two blocks, with ranks 28561 and 57122 respectively. As for size 13, the stored third array of the diagonal block has row-coordinate order \((p,k)\), so the actual tile is its transpose. All four certificates are exact integer computations.

For reproducibility, the embedded input contains \(10140\) bytes: the first \(169\cdot16^2/8=5408\) are the packed bits of the unrestricted intra-tile matrices, and the remaining \(14\cdot169\cdot2=4732\) encode the rank-one factor vectors for the other three blocks as little-endian 16-bit integers, with the bits giving coordinates. The input SHA-256 is

\[
\texttt{ac12b533c928dcd57305e1d6adcbee5fb556d2c46958c29d6c79450e67812270}.
\]

The verifier [4] uses the same bit-packed exact Gaussian elimination as [3], but streams the transposed coefficient rows in small blocks to keep memory finite. Expanding the input and all products uses binary unsigned integer operations only. Each asserted rank is the number of distinct pivots in the row elimination. The four exact ranks were computed successfully from the witness generator, and the standalone verifier was then replayed on the explicitly stored, checksum-checked binary input, completing with exit status zero. The verifier printed:

```
inner unrestricted (14365, 14365) rows 14400
inner planted (14196, 14196) rows 14400
same-band (28561, 28561) rows 30720
diagonal (57122, 57122) rows 65536
ALL EXACT F2 CERTIFICATES PASS
```

In particular the size-16 theorem rests only on this explicit finite certificate and the tiling lemma; its proof is independent of the source's earlier finite numerical boundary results. The larger diagonal rank computation is dense and may take several minutes on a conventional machine.

## 5. Conclusion, asymptotics, and scope

Theorem 1 follows by applying Lemma 2 with either verified tile parameter pair. For arbitrary \(s\le R\),
\[
\lceil s/r\rceil+\lceil(R-s)/r\rceil
       \le\lceil R/r\rceil+1;
\]
this follows by writing the two quantities as integer plus fractional parts, and holds even when one is zero. Thus (2) implies (1). In the two endpoint cases (1) is exactly \(R\le rT_d\). As both ambient dimensions grow, \(T_d=(1/d^2-o(1))mn\).

The finite source checks alone give no positive asymptotic constant larger than the earlier \(1/2\) proof in [1]; tiling makes finite cases usable at arbitrary scale. The size-13 constant \(109/169\) and the stronger size-16 constant \(169/256\) both improve the asymptotic range, with the latter covering about 32% more dimensions than the old asymptotic sufficient bound and reaching about 93% of the conjectured dimension-counting constant. The conjecture at the full \(1/\sqrt2\) threshold remains open, as does this paper's ability to approach that constant using arbitrarily large local tiles. We make no claim about optimality of the tile choices or asymptotic one-dimension-fixed regimes. This is an exact generic rank theorem; it neither claims numerical conditioning nor a stable recovery theorem for approximate/noisy data.

## References

[1] J. Dastidar, T. Weicht and A. S. Wein, *Improving the Threshold for Finding Rank-1 Matrices in a Subspace*, arXiv:2504.17947, April 24, 2025, https://arxiv.org/abs/2504.17947 . In particular Theorems 2.5, 2.7, Corollary 2.6, Conjecture 6.1, and the rigorous finite Theorem 6.3 (p. 24). Their exact witnesses and modular methodology are credited, not claimed new.

[2] *Open Problems in Numerical Linear Algebra*, TR-34, "Exact threshold for finding rank-one matrices in a subspace," status checked December 30, 2026, https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/tensor-computations/TR-34/README.md . It records the rigorous finite range and the asymptotic gap. Our theorem improves the positive asymptotic range without claiming the full conjecture.

[3] Companion exact checker for size 13, `PlantedRankOneTileInteractionCertificate.py`.

[4] Companion exact checker for size 16, `PlantedRankOneTileInteractionCertificate16.py`.

Targeted direct primary and current exact-title/source searches found [1] and related planted-subspace algorithms but no matching tiled amplification theorem. The raw WRS 14,045-record and AIRR 5,021-record indexes had no hits for the source ID, Dastidar–Weicht, or planted-rank-one titles.
