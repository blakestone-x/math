# Independent audit of the planar consequences

28 December 2026. I read the introduction and the actual source of the sections on finite testing, compact normal operators, quantitative separation, Schatten distance budgets and perfect spectra. I checked their dependencies in the earlier multiplier, alternating-test, variation and global construction arguments. A fresh build from a copy of the sources produced the 32-page paper with resolved labels. This is a proof audit and a build check. It assumes the earlier finite-configuration lower theorem and the cited weak trace theorem. It is neither a proof-assistant verification nor a priority assessment.

**Verdict.** I found no mathematical gap in Sections 11–13 or in the claimed endpoint $\beta=1/6$. The current use of $R=P^{1/(4d)}$ in the distance proof resolves the truncation issue that arises if one first caps $P$ by $N$. The unbounded-operator observation in Section 11 is valid with its stated common-domain and bounded-function hypotheses.

## Logical dependencies and references

The numbering in the introduction matches the compiled document. The planar example is Theorem 11 in Section 10. Its support disks shrink to zero, so the proof indeed gives failure on every disk about zero, even though its formal statement mentions just the unit disk. The independent route through the loss estimate in Section 9 and then Section 10 needs no general lower theorem. The Fourier calculation at the beginning of Section 6 and the block argument of Section 11 suffice for Theorem 12. The final separation clause in Theorem 13 also uses the example in Theorem 11. Corollary 14 uses both the general upper multiplier estimate in Section 7 and the preceding cutoff argument. There is no circular use of the quantitative strengthening to prove the original example. Theorem 16 uses the single witness already constructed in Theorem 8, with its even and odd stages. Theorem 17 uses the estimates of Theorem 16 and only the variation lemma from the rotating-tree argument for its improved upper bound.

The cited Aleksandrov–Peller preprint [arXiv:2402.09843v1, §4, p. 7](https://arxiv.org/pdf/2402.09843v1#page=7) raises all three issues identified in the introduction. The coincidence result in [arXiv:1611.01593v1, §3.6](https://arxiv.org/pdf/1611.01593v1) is for the stronger commutator classes on arbitrary closed planar sets, or ordinary classes on real sets. It does not contradict the claims here. Corollary 15 supplies the reverse inclusion by a distinct completely bounded extension argument.

## Theorems 12 and 13

* The skew block with entries $R,-R^*$ yields an upper input involving both $AR-RB$ and $A^*R-RB^*$. The combined singular values give the maximum of their norms for operator norm and the sum for trace norm. Dropping the second output is legitimate even for complex $f$. The resulting trace estimate (22) follows with the printed factor $2C$.
* In the finite-spectrum operator case the two reducing spans need not have equal dimension. They contain the test vectors and the compressed intertwiner between them is exactly $PQ$. The input compressions are bounded by $\|A-B\|$, preserving the best constant. In the trace case the first approximation argument applies to fixed $R\in S_1$ by the ideal inequality.
* For general bounded $R$, $\sum_j z_j b_j(z)=1-\chi(z)$ holds at zero too. The dyadic sum in Section 6 converges in Fourier density norm since the dilates of each smooth annular function have equal Fourier $L^1$ norms and the scalar weights sum. Establish the cutoff identity first in operator norm at fixed $\epsilon$. Trace membership follows from its first expression and the uniform trace control of the inputs follows from the second. This avoids assuming that ordinary rounding gives trace-norm control of an unrestricted intertwiner.
* For the small-scale error, a nonzero square pair has points at distance at most $\epsilon$, so the union has diameter at most $(1+2\sqrt 2)\epsilon<5\epsilon$. Subtract a value at a point in one square. Each block costs at most $2\omega_f(5\epsilon)\|\widehat\chi\|_1\|R\|$. The number of offsets is absolute, and at a fixed offset the block norm is the supremum. Rounding in the original compact union preserves the modulus used in this estimate. Operator convergence of the outputs plus trace lower semicontinuity suffices.
* For the unbounded observation write $A=B+H$ on the common domain, with $H\in S_1$. Then $A^*=B^*+H^*$ there, by bounded perturbation and normality. Each bounded spectral truncation maps into the common domain. For the indicated projections $P,Q$ the input on their ranges is therefore $P\operatorname{Re}(H)Q$ or $P\operatorname{Im}(H)Q$. The output is $P(f(A)-f(B))Q$, which converges strongly for bounded $f$ as both projections tend strongly to the identity. Finite-rank dual tests give the trace bound.
* In the compact criterion, the block rotation multiplies both trace differences by $2|\sin\alpha|$ for arbitrary complex $f$. After reducing the output to $v\in(0,1]$, taking $\lceil1/v\rceil$ copies gives total output in $[1,2]$ and input below $2^{-j-1}$. Each finite block has norm at most $2^{-j}$, making the direct sums compact regardless of their dimensions. Removing the finitely many spectral values outside the smaller disk is a finite-rank change also after applying a continuous function. The scalar criterion on a countable dense set works by continuity of both sides in each fixed size and the unitary change of basis between eigenbases. It requires one constant uniform over the finite tests.

## Corollary 14, including the endpoint

For the individual $f_h$, set $m=\lceil h^{1/6}\rceil$. If $p'\ge h^{5/6}$,
\[
 \frac hm m^{1/p'}+m^2\sqrt h
 \le h^{5/6}\exp\!\left(\frac{\log(2h^{1/6})}{h^{5/6}}\right)
       +4h^{5/6}\le C h^{5/6}.
\]
For smaller $p'$ the general multiplier upper bound is at most $C p'\le C h^{5/6}$. This uses an estimate on common coordinate commutators, valid for arbitrary bounded intertwiners by the cutoff argument. The extension works uniformly in $p$: the Fourier integrals give the same bound in every Schatten norm by the ideal property, and lower semicontinuity uses finite-rank dual tests in $S_{p'}$. Thus the unscaled bound is $Ch^{5/6}$ on the entire interval $1\le p\le2$.

Write $g_j$ for the $j$th scaled summand, $P_j$ for its disk projection and $Q_j=I-P_j$. For a finite partial sum, the local input in disk $j$ is $(I_2\otimes P_j)T P_j$, where $T$ is the column of coordinate commutators. It is also the column with generator $P_j K P_j$ in the restricted spectrum. Consequently
\[
 \left(\sum_j\|P_j[g_j(X),K]P_j\|_p^p\right)^{1/p}
 \le C\sup_j h_j^{\beta-1/6}
       \left(\sum_j\|(I_2\otimes P_j)TP_j\|_p^p\right)^{1/p}
 \le C\|T\|_p .
\]
The second inequality is column pinching with the complementary projection added. At $\beta=1/6$ this is a supremum of ones, which is essential.

For a smooth cutoff $\phi_j$ as in the manuscript, $g_j\phi_j=g_j$ and $\phi_j(X)Q_j=0$. Hence
\[
 P_j[g_j(X),K]Q_j=g_j(X)[\phi_j(X),K]Q_j .
\]
The reverse rectangle is the adjoint. The support margin follows from $\rho\le10^{-4}$ and $\sum_i r_i+1/4<3/2$. The factor $a_j$ in the summand cancels the $a_j^{-1}$ cost in (21). The remaining costs are bounded by $C\|T\|_p\sum_{j\ge1}2^{-5j/6}$ even at the endpoint. For two distinct disks a cross block has one contribution from each of its two endpoint functions, both already counted in the triangle bound. Uniform convergence and lower semicontinuity pass the estimates to the full series, whose gradients also converge uniformly. Ordinary normal differences follow by skew block dilation.

For $p\ge2$, the individual $Ch$ estimate uses only the level output estimate and final diagonal pinching after (21). Neither requires a restriction to $p\le2$. Each level costs at most $C\|D_iT\|_p\le 2C\|T\|_p$. The independent $CL$ bound, $L=\min(p,1+\log N)$, follows from the rank and exponent bounds in Section 7 on the direct sum. The dyadic sums of $h_j^\beta$ below $L$ and $L h_j^{\beta-1}$ above $L$ are $O_\beta(L^\beta)$. The largest $2^j\le\min(p,\log_2N)$ is comparable to $L$ when $N\ge4$. The input rank price is then at most two. The output survives scaling with gain $c h_j^\beta$ because only one summand occurs on the test disk. For $N=2,3$ there are distinct values on the first disk, for example at leaves differing only in the first bit. Padding unchanged entries does not affect either Schatten difference. These tests are unitarily equivalent and supported in the unit disk.

## Corollary 15

The final introduction correctly refers to the added reverse inclusion. I checked its extension proof separately. At each amplification size $m$, any block array of elements in the original domain can be represented by a single $R=[R_{ab}]$ against $I_m\otimes A$ and $I_m\otimes B$. Reordering the two summands of $M_m(M_n\oplus M_n)$ produces exactly the maximum of the two amplified input norms. The original operator estimate is uniform in multiplicity, hence yields the required completely bounded estimate. The case of constant zero seminorm is trivial before rescaling.

In the unital block construction, normalizing a positive matrix at level $m$ on its two diagonal blocks uses scalar matrices tensored with identities. The two-sided action preserves $M_m(V)$. The complete contraction therefore preserves positivity of the normalized block. A scalar regularization handles singular diagonals. The functional $\sum_{i,j}\Phi(a_{ij})_{ij}$ is the quadratic form at the vector with components the standard basis vectors. The real norm-preserving Hahn–Banach extension on the selfadjoint part is positive by the positive-contraction argument, and its complexification agrees on the whole original system. To confirm the index convention, for vectors $z_r$ with entries $Z_{ri}$, the quadratic form after extending equals
\[
 \sum_{r,s,i,j}\overline{Z_{ri}}Z_{sj}\Lambda(E_{ij}\otimes a_{rs})
 =\Lambda(Z^*[a_{rs}]Z)\ge0 .
\]
Thus the printed extension is unital and completely positive. Its upper-right corner gives a complete contraction on the full ambient matrix space.

The left and right actions by independent diagonal unitaries preserve the original constraint because the data matrices are diagonal. Averaging preserves the bound and the extension property. Distinct matrix positions have distinct characters even if eigenvalues repeat. The resulting two coefficient multipliers each have norm at most $C$ on operator norm, hence on trace norm by duality and complex conjugation, and by interpolation on every Schatten norm. On a change-of-basis input the two coordinate expressions $AR-RB$ and $A^*R-RB^*$ are an ordinary difference and its adjoint in the same bases, so their singular values agree. This yields the finite $2C$ estimate. The cutoff argument gives a uniform absolute factor beyond that in infinite dimension. Strictness follows on the disk and the plane from Theorem 11. This checks the mathematical implication and does not address historical priority of the extension method.

## Theorem 16

The rounding error is at most $2s\|X\|_p\le4h$, valid for both the identity and $U-I$ in the respective models. The direct sum skew dilation has rank at most $2N$ and the net has cardinality at most $P$, which gives the stated logarithms up to an absolute factor. For lower tests $R=P^{1/(4d)}$ guarantees $h_j\ge sR$ for large $P$ and $n_j\le R$. In the odd case, $b_j\le e^{L_j}\le N$ and $b_j^{1/p'}\le e$, even when $n_j$ is much larger than $N$. Restricting $n_j$ itself by $N$ would lose the result in that regime. The actual proof uses the correct truncation. The even case uses $q^{1/p}\le e$.

The norm of a repeated block is multiplied by $a^{1/p}$, and $a\ge N/(2q)$ guarantees $t\le2c h_j$ as printed. The quadratic unitary orbit remainder has only one extra factor $\|K\|_\infty$. The bounded-target pair has sine at most $3/4$, including odd $N$ at $p=1$. On a full prescribed spectrum infinite rank of each neighborhood permits the repeated vectors, and the input slack absorbs the transfer error as $\epsilon/s$ tends to zero. The stated multiplicity caveat is necessary for finite $p$ without a bound on $N$ relative to the ambient dimension.

## Theorem 17

The step ratio $r_{i+1}/r_i=q^i$ gives the stated tails, with $4d\sum_i\tau_i\le 4dq/(1-q)^2<1/2$. Matching digit strings gives a common two-sided Lipschitz ratio at most $(1+\tau_1)/(1-\tau_1)$, whose square also tends to one. The packing argument gives $2^{k-1}\le P\le2^{k+1}$, including the convention for $s>1$. Rounding to $k$ bits moves points by at most $r_{k+1}/(1-q)\le2s$.

For a partial final block, the local labels may discard all earlier bits and pad unused bits by zeros. This retains the support condition of the variation lemma because global first difference inside the block implies local first difference. The actual column on the block is the difference of global pinchings, regardless of this local relabeling. The argument uses the finite-dimensional reduction of Theorem 16 for the rounded tuple when the prescribed space has infinite multiplicity.

The integer $m_L$ is admissible even when $b_5(L)<1$, since then both ceilings equal one for $0\le\theta\le1$. In all dimensions $m_L\asymp_d b_d(L)^\theta$ uniformly in $\theta$, since $b_5$ has positive infimum and the cap at $L$ only affects bounded sizes. The power of $L$ in $G$ is at least $2/3$, and its possible logarithmic factor is increasing. This gives the uniform geometric sum. For smaller $p'$ the universal exponent bound is enough since $p'\le C_dG(k)$. The improved estimate is combined with the universal rank and exponent bounds, retaining both caps.

For large $k$ take the largest dyadic $L\le k/2$. Its full block fits in the required positions and $L>k/4$. At least $\lfloor L/m_L\rfloor\ge L/(2m_L)$ digits there carry $e_1$. The line's coordinate distance agrees with scalar distance. The other half retains at least half the packing number, since the halves are translates. For small $k$ the same sine as in Theorem 16 gives output at least $h/(8D)$ from the cross gap, and $D\le1+\tau_1$. This is a uniform constant multiple of $h$. At $s=r_k$, $N=2^k$ and $p=1$ all sizes and budgets agree across the examples. The factor $G(k)$ is comparable to the capped factor there, and distinct parameters give ratios tending to infinity in one direction.

## Optional clarifications

For readers using only the numbered statements, Theorem 11 could explicitly say that the lower tests lie in every disk about zero. Its proof already gives this. In the opening definition in Section 11 one could write the trace condition $A-B\in S_1$ explicitly. In the profile statement one could repeat that $A$ is arbitrary with full joint spectrum $E$, as already fixed by the inherited notation. I found no need for a changed exponent, additional multiplicity assumption, or weakened conclusion.
