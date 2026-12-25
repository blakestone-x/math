# Subquadratic entrywise rank-one approximation is NP-hard: a deterministic Hadamard-block reduction

Internally reviewed research manuscript, 25 December 2026. Separate proof for \(1<p<2\), filling the gap between the fractional and superquadratic companion theorems. Two independent skeptical mathematical reviews passed the exact predecessor; see Section 8. No external or formal review is claimed.

## Abstract

For every fixed real \(1<p<2\), the unweighted entrywise rank-one approximation problem is NP-hard at polynomial-bit dyadic precision, even for symmetric integer matrices with entries in a set of five values depending polynomially on the input order. This holds both for unrestricted real rank-one fitting and for positive semidefinite rank-one fitting, and for either the \(p\)-power loss or the \(p\)-norm. For fixed rational \(p\), the reduction also gives a many-one inverse-polynomial-gap rational threshold decision problem. Together with the previously established fractional and superquadratic results (the companion theorems) and the classical SVD at \(p=2\), it completes the finite-positive-exponent rank-one complexity split in this precise numerical evaluation model. No NP membership for arbitrary real fitted matrices, constant-relative-factor hardness, or positive-definite input restriction is asserted in the subquadratic regime.

The key is a superquadratic effective penalty on off-diagonal products, produced by averaging losses at opposite nonzero targets \(\pm3\), even though the actual exponent is subquadratic. Its positive even power series yields a strictly convex diagonal magnitude reduction and stable sign-degenerate minimizers. An infinitesimal graph perturbation encodes MaxCut. To implement the averaged loss with an actual single unweighted input matrix, replace each coarse off-diagonal entry by a huge but polynomial-size Sylvester Hadamard block. A dyadic staircase-rectangle discrepancy lemma controls the difference in objective **uniformly over all real rank-one matrices in relevant sublevel sets**, including arbitrary nonconstant factors and unbounded entries. This converts the hypothetical mixture to an ordinary, deterministic, polynomial-size matrix instance.

## 1. Prior and exact statement

Gillis and Vavasis, *On the Complexity of Robust PCA and \(\ell_1\)-norm Low-Rank Matrix Approximation*, Mathematics of Operations Research 43(4) (2018), 1072–1084, DOI10.1287/moor.2017.0895, arXiv:1509.09236v2, prove rank-one hardness for \(p=1\) and discuss other exponent/rank directions in §6. Their original fractional extension \(0<p<1\) is addressed by our separate correlated-sign-rounding result. The present paper instead closes the interval \(1<p<2\) at rank one. We do not claim to answer their unrelated rank-\((m-2)\) question.

Ban, Bhattiprolu, Bringmann, Kolev, Lee and Woodruff, *A PTAS for \(\ell_p\)-Low Rank Approximation*, SODA2019, DOI10.1137/1.9781611975482.47, arXiv:1807.06101, §3.2 Corollary 4 gives approximation algorithms for fixed \(k\) and \(1<p<2\); §5 proves hardness in this exponent range subject to Small Set Expansion for rank \(k=d-1\) in an \(n\times d\) matrix. These distinct higher-rank conditional and approximation results are expressly credited. Our inverse-polynomial additive refinement is not incompatible with a PTAS at fixed relative error. The corresponding \(p>2\) rank-one integer positive definite input construction is treated in a separate companion (identity perturbation, previously independently audited); no positive definite input claim for the different block matrices used below.

Fix \(p\in(1,2)\) once and for all. For any real square matrix \(B\) define
\[
 V(B)=\min_{\operatorname{rank}(X)\le1}\sum_{ij}|B_{ij}-X_{ij}|^p,\qquad
 V_+(B)=\min_{X=zz^\top,\ z\in\mathbb R^N}\sum_{ij}|B_{ij}-X_{ij}|^p .
\]
The minima exist on the respective closed sets because loss sublevels are bounded. Write \(W\) for either of these two optimum functions. The entrywise norm version is \(W(B)^{1/p}\).

**Theorem 1.** For each fixed rational \(1<p<2\), there is a deterministic polynomial-time reduction from MaxCut to a promise decision problem asking whether \(W(B)\) is at most a specified rational threshold or at least that threshold plus an inverse-polynomial gap, for symmetric integer \(B\). The same holds for \(W(B)^{1/p}\). For each fixed real \(1<p<2\), not necessarily computable, there is a polynomial-time oracle reduction to dyadic evaluation of either optimum: the oracle returns a dyadic of denominator \(2^J\) within \(2^{-J}\) of the value, precision \(J\) is part of the input in unary, all inputs and oracle outputs have polynomial bit length, and there are three oracle calls. The constants and fixed polynomial exponents in the reduction can depend on the fixed \(p\). The oracle statement makes no assumption about computing an arbitrary noncomputable exponent; it obtains all needed scale calibration from the oracle itself.

The proof works for rank at most one. Our instances also have nonzero optimal approximants for large dimensions, as shown below. MaxCut is the usual NP-complete decision problem (Garey, Johnson and Stockmeyer, *Some simplified NP-complete graph problems*, Theoretical Computer Science 1 (1976), 237–267).

## 2. The averaged coarse problem: exact baseline

Fix \(R=3\) and define the even convex function
\[
 \phi(x)=\tfrac12\bigl(|R-x|^p+|R+x|^p\bigr),\qquad g(x)=\phi(x)-R^p.
\]
Thus \(g(0)=0\), \(g\) is nonnegative, strictly convex, and strictly increasing on \(x>0\). On \([-1,1]\) its power series is
\[
 g(x)=\sum_{h\ge1}b_h x^{2h},\qquad b_h=R^{p-2h}\binom{p}{2h}>0.
 \tag{1}
\]
Indeed both signs cancel odd powers, and for \(1<p<2\) the \(2h-2\) negative factors in the numerator of the binomial coefficient have even count. The series converges absolutely uniformly together with every derivative on \([-1,1]\), since the radius in \(x\) is \(R>1\). In particular \(g'(x)\asymp_p x\) and \(g''(x)\) is bounded above and below by positive constants on \([0,1]\). More specifically for \(0\le x\le1\),
\[
 g''(x)=\tfrac12p(p-1)\bigl((R-x)^{p-2}+(R+x)^{p-2}\bigr)
 \le p(p-1)2^{p-2}.
 \tag{2}
\]

For an \(m\times m\) signed real rank-at-most-one \(X=uv^\top\) define a coarse baseline loss, with off-diagonal constants subtracted,
\[
 F_0(X)=\sum_i|1-X_{ii}|^p+\sum_{i\ne j}g(X_{ij}).
\]
Let \(x_i=|X_{ii}|\). For each pair \(i\ne j\), the magnitudes \(a=|X_{ij}|\), \(b=|X_{ji}|\) satisfy \(ab=x_i x_j\). Since \(g\) is increasing and convex on \([0,\infty)\), arithmetic mean followed by Jensen gives
\[
 g(a)+g(b)\ge 2g((a+b)/2)\ge2g(\sqrt{ab}).
 \tag{3}
\]
It follows that
\[
 F_0(X)\ge F(x):=\sum_i |1-x_i|^p+2\sum_{i<j} g(\sqrt{x_i x_j}).
\]
If some \(x_i>1\), capping it at 1 decreases its own diagonal loss term and can only decrease cross terms, by monotonicity of \(g\). Let \(\bar x_i=\min(x_i,1)\), so \(F(x)\ge F(\bar x)\). On the cube \([0,1]^m\), use (1) to obtain the exact equality
\[
 F(x)=\sum_i\bigl((1-x_i)^p-g(x_i)\bigr)+\sum_{h\ge1}b_h\left(\sum_i x_i^h\right)^2.
 \tag{4}
\]
Every term in the second sum is convex on the nonnegative orthant: the map \(x\mapsto\sum_i x_i^h\ge0\) is convex and squaring is nondecreasing convex on nonnegative inputs. The uniform series of convex terms in (4) is convex on the cube (or pass to the convexity inequality of partial sums). The scalar function in the first sum has second derivative on \(0<x<1\) bounded below by
\[
 p(p-1)\bigl((1-x)^{p-2}-2^{p-2}\bigr)
 \ge a_p:=p(p-1)(1-2^{p-2})>0.
\]
Integrating gives \(a_p\)-strong convexity on the open coordinate interval and extension by continuity to endpoints. Thus \(F\) is \(a_p\)-strongly convex, symmetric in coordinates, with a unique minimizing point. Invariance under all coordinate permutations forces it to be \((q,\ldots,q)\). For \(m\ge2\) the stationary equation is
\[
 p(1-q)^{p-1}=(m-1)g'(q),\qquad 0<q<1.
 \tag{5}
\]
It has exactly one solution, since the left side decreases strictly from \(p\) to 0 and the right side increases strictly from 0 to a positive number. Equation (5) together with \(g'(q)\asymp_p q\) on \([0,1]\) gives \(q\asymp_p m^{-1}\): first \(q\le C/m\) gives \(q\le1/2\) for large \(m\), and then the left side of (5) is bounded below by a positive constant. The value
\[
 F_* = m(1-q)^p +m(m-1)g(q)
\]
is attained by every \(qss^\top\) with \(s_i=\pm1\), including in the PSD-restricted domain. It is the global coarse optimum in both domains by (3)–(4). Strong convexity gives the global bound
\[
 F_0(X)-F_*\ge \tfrac12 a_p\sum_i(\bar x_i-q)^2.
 \tag{6}
\]
Moreover the nonnegative deficits from negative diagonal signs and from pair inequalities (3) can be added on the right of (6), because the subsequent capping and strong-convexity steps do not use those deficits.

**Quantitative stability.** There exist constants \(c,C>0\) depending only on \(p\) such that if \(0\le \Delta=F_0(X)-F_*\le c m^{-4}\), then for some sign vector \(s\),
\[
 \max_{i,j}|X_{ij}-q s_i s_j|\le C\sqrt\Delta .
 \tag{7}
\]
Proof. By (6), \(|\bar x_i-q|\le C\sqrt\Delta\). For large \(m\), since \(q\asymp1/m\), it follows that \(\bar x_i<1/2\), no cap is active, and \(x_i\in[q/2,2q]\). If \(X_{ii}<0\), the extra deficit compared with a positive diagonal is \((1+x_i)^p-(1-x_i)^p\ge p x_i\), using \((1+x_i)^p\ge1+p x_i\) and \((1-x_i)^p\le1\). This is larger than \(\Delta\) for large \(m\), so all diagonals are positive and factors nonzero. Then row and column factor signs coincide coordinatewise.

For any pair \(a,b\) from (3), \(c_0=\sqrt{ab}=\sqrt{x_i x_j}\in[q/2,2q]\). If \(a\ge1\) or \(b\ge1\), the pair deficit is at least \(g(1)-2g(2q)\), bounded below by a positive constant for large \(m\); impossible under the small-\(\Delta\) hypothesis. Thus \(a,b<1\). There is \(\kappa_p>0\) with \(g''\ge\kappa_p\) on \([0,1]\); strong Jensen in (3) gives
\[
 g(a)+g(b)-2g(\sqrt{ab})\ge \tfrac14\kappa_p(a-b)^2.
\]
Therefore \(|a-b|\le C\sqrt\Delta\). The geometric mean lies between \(a,b\), so \(|a-\sqrt{ab}|\le |a-b|\). Finally \(\sqrt{x_i x_j}\) lies between \(x_i,x_j\), both already within \(C\sqrt\Delta\) of \(q\). This proves (7), with signs as noted. In particular the only exact minimizers are \(qss^\top\). ∎

We also record a strict baseline improvement over zero by a polynomial amount. The cube strong-convexity inequality at the uniform minimizer gives \(F_0(0)-F_*\ge (a_p/2)m q^2\ge c/m\). Here \(F_0(0)=m\). This bound is sufficient to rule out zero fits after the forthcoming perturbation and realization errors.

## 3. MaxCut perturbation of the coarse optimum

Let \(A\) be the adjacency matrix of a simple graph on \(m\) vertices, \(e\) its number of edges, and \(C_{\max}\) its maximum cut size. For \(\epsilon=m^{-K}\) with fixed large integer \(K\), define
\[
 F_\epsilon(X)=\sum_i |1-X_{ii}|^p +\sum_{i\ne j}g(X_{ij}+\epsilon A_{ij}).
\]
This is exactly the off-diagonal loss averaged between targets \(+R-\epsilon A_{ij}\) and \(-R-\epsilon A_{ij}\), after subtraction of \(R^p\) per off-diagonal. For either fitting domain let \(U_A\) be the minimum of \(F_\epsilon\).

Since \(g(z)\ge |z|^p-R^p\) by Jensen, and \(g\ge0\), its sublevels are bounded. At a sign optimum \(X=qss^\top\), scalar mean value on a fixed bounded interval yields \(F_\epsilon(X)\le F_*+Cm^2\epsilon\le m+1\). A minimizer, in either fitting domain, thus satisfies \(|X_{ij}|\le C m^{1/p}\) uniformly, by the diagonal term and the above lower bound on each individual off-diagonal loss. For \(p>1\), the derivative of \(g\) on this range has absolute value at most \(Cm^{(p-1)/p}\) (from the explicit two-power formula). Consequently
\[
 0\le F_0(X)-F_*\le C m^3\epsilon.
 \tag{8}
\]
Choose \(K\) large so Lemma (7) applies at a minimizer. Its entries differ from those of \(qss^\top\) by at most \(C m^{3/2}\sqrt\epsilon\), which tends to zero and is \(o(q)\) with large \(K\). On the fixed interval \([-2,2]\) the function \(g\) has bounded second derivative (since \(R=3\) and singular powers occur only at \(\pm R\)). Taylor expansion at the minimizer thus gives
\[
 F_\epsilon(X)-F_0(X)=\epsilon\sum_{ij}A_{ij}g'(X_{ij})+O_p(m^2\epsilon^2)
 =\epsilon g'(q)\sum_{ij}A_{ij}s_i s_j+O_p(m^{7/2}\epsilon^{3/2}+m^2\epsilon^2).
\]
The last step uses the Lipschitz bound for \(g'\) on \([-2,2]\) and oddness of \(g'\). The ordered adjacency sum equals \(2e-4C(s)\). Since \(F_0(X)\ge F_*\), this proves a lower bound on \(U_A\); taking \(qss^\top\) from a maximum cut proves the upper bound, with no stability error. Thus, for \(K\) large enough and all sufficiently large \(m\), uniformly over graphs and both domains,
\[
 U_A=F_*+c_m\epsilon(2e-4C_{\max})+O_p(m^4\epsilon^{3/2}),\qquad
 c_m=g'(q)\asymp_p m^{-1}.
 \tag{9}
\]
For definiteness take a fixed integer \(K\ge40\), enlarged if necessary to handle the constants uniformly for sufficiently large \(m\). The error in (9) is then \(O_p(\epsilon m^{-16})\), hence at most \(\epsilon m^{-12}\) for all sufficiently large \(m\). This is much smaller than the decisive gap \(c_m\epsilon\asymp\epsilon/m\). The coarse true loss including all constants has optimum
\[
 B_*+c_m\epsilon(2e-4C_{\max})+E_A,\qquad B_*=F_*+m(m-1)R^p,
 \tag{10}
\]
with \(|E_A|\le\epsilon m^{-12}\). Note \(B_*\asymp_p m^2>0\). The missing step is to realize this averaged loss using an actual unweighted matrix, addressed next.

## 4. Hadamard discrepancy on rank-one product thresholds

Let \(L=2^\ell\) be a positive power of two. Let \(H_L\) be the Sylvester matrix with rows and columns labeled by binary \(\ell\)-tuples and entries \((-1)^{i\cdot j}\) (dot product mod two). It is symmetric, entries \(\pm1\), and \(H_L H_L^\top=L I\) from character orthogonality. Consequently for all row and column subsets \(S,T\),
\[
 \left|\sum_{i\in S,j\in T}H_{ij}\right|\le \sqrt L\,\sqrt{|S||T|},
 \tag{11}
\]
by the Euclidean operator norm.

**Lemma 2 (uniform Ferrers discrepancy).** For every real \(u,v\in\mathbb R^L\) and every real threshold \(t\),
\[
 \left|\sum_{i,j}H_{ij}\mathbf1\{u_i v_j\ge t\}\right|
 \le 4 L^{3/2}(1+\log_2 L).
 \tag{12}
\]
The same bound holds for strict inequality. Proof. Partition rows by \(u_i\ge0\) or \(u_i<0\), and columns by \(v_j\ge0\) or \(v_j<0\). In each of the four quadrants, order columns by decreasing magnitude for products of nonnegative sign and increasing magnitude for negative sign. Every row's threshold set is then a prefix of the ordered columns, including empty/full prefixes. Zero coordinates cause no problem: their products are identically zero on those rows or columns, and the ordering still works. For any such prefix use its canonical disjoint dyadic decomposition: at each available length \(2^h\), the binary expansion of the prefix length selects at most one aligned dyadic interval of that length. If fewer than \(L\) columns are present, view them as an initial segment of a list padded to length \(L\); no selected intervals exceed the actual prefix. Group all rows selecting the same interval \(T\) of length \(2^h\) into a row set \(S_T\). At fixed length the column intervals are disjoint, and the row sets are disjoint since each row selects at most one at that length. The total sum over those rectangles is bounded by (11) and Cauchy–Schwarz:
\[
 \sum_T\sqrt L\sqrt{|S_T||T|}
 \le\sqrt L(\sum_T|S_T|)^{1/2}(\sum_T|T|)^{1/2}
 \le L^{3/2}.
\]
There are \(1+\log_2 L\) scales, and four quadrants. This gives (12). Sorting rows is not needed, and any repeated magnitude can be kept in arbitrary order because the entire tie is included or excluded. ∎

If \(f:\mathbb R\to\mathbb R\) is any bounded nondecreasing continuous function with total variation \(V_f\), then its Stieltjes layer-cake representation is a constant plus \(\int \mathbf1\{x\ge t\}\,d\nu(t)\), where \(\nu\) is a finite nonnegative measure of mass \(V_f\). Equality at isolated thresholds is harmless since \(f\) is continuous. Equation (12), the full rectangle version of (11), and Fubini give
\[
 \left|\sum_{ij}H_{ij}f(u_i v_j)\right|
 \le (\sup|f|+4V_f(1+\log_2 L))L^{3/2}.
 \tag{13}
\]
A bounded nonincreasing function obeys the same result after negation. This is uniform in the real factors, without entrywise bounds.

## 5. Realizing the averaged loss by an ordinary matrix

Build an \(N\times N\) symmetric matrix \(B_A\), with \(N=mL\), using \(m\times m\) blocks of size \(L\times L\). Its diagonal blocks have every entry 1. Its off-diagonal block \((i,j)\) is
\[
 R H_L-\epsilon A_{ij}\mathbf1\mathbf1^\top .
 \tag{14}
\]
This is symmetric as \(H_L\) and \(A\) are symmetric. Let \(\mathcal F_A(X)\) be the ordinary entrywise \(p\)-power loss divided by \(L^2\) at a rank-one \(N\times N\) fit \(X=uv^\top\). Define \(\widetilde{\mathcal F}_A(X)\) by replacing each loss in an off-diagonal block by the average over the ± target in that block:
\[
 \widetilde{\mathcal F}_A(X)=\frac1{L^2}
 \left[\sum_{i=1}^m\sum_{\alpha,\beta=1}^L|1-X_{i\alpha,i\beta}|^p
       +\sum_{i\ne j}\sum_{\alpha,\beta=1}^L\phi(X_{i\alpha,j\beta}+\epsilon A_{ij})\right].
 \tag{15}
\]

**Exact minimum of the averaged objective.** For any rank-one \(X=uv^\top\), replace each row-factor block \(u_{i,1},\ldots,u_{i,L}\) by their mean, keeping \(v\) unchanged. Because each summand in (15) is convex in its scalar matrix entry and targets/mixture functions are constant across any block, Jensen lowers or preserves the objective. Then replace column-factor blocks \(v\) by their means, again lowering or preserving. The resulting matrix is block-constant and rank at most one. Conversely every coarse rank-at-most-one matrix yields a block-constant fit of the same rank bound and exactly its coarse loss plus the constants \(m(m-1)R^p\). Thus the unrestricted minimum of (15) is exactly the coarse unrestricted optimum in (10). We do not assert that the two successive averaging operations preserve the PSD domain. Instead the PSD constrained minimum is at least the unrestricted one, and testing the block-constant \(qss^\top\) candidate from a maximum cut gives an upper bound of the same form (10). This is all that is needed.

**Uniform discrepancy estimate.** For real \(z\), let
\[
 \psi(z)=\tfrac12\bigl(|R+z|^p-|R-z|^p\bigr).
\]
This is odd and nondecreasing on the real line: its derivative on \(z\ge0\) is \(p/2[(R+z)^{p-1}+\operatorname{sign}(R-z)|R-z|^{p-1}]\ge0\), including by continuity at \(z=R\); symmetry treats negative \(z\). Its growth is bounded by
\[
 |\psi(z)|\le pR(|z|+R)^{p-1}
\]
by applying the mean value theorem to \(|z+\cdot|^p\) on \([-R,R]\). For \(T\ge R+1\), clip \(\psi\) outside \([-T,T]\) to the endpoint values, obtaining a bounded continuous monotone function \(\psi_T\) of variation \(2\psi(T)=O_p(T^p)\). When \(|z|>T\), oddness and monotonicity show
\[
 |\psi(z)-\psi_T(z)|\le|\psi(z)|\le C_p |z|^p/T
 \tag{16}
\]
since \(R=3\) is fixed. The difference of the actual loss in an off-diagonal block and the averaged loss is exactly \(-H_{\alpha\beta}\psi(X_{i\alpha,j\beta}+\epsilon A_{ij})\): evaluate separately \(H=1\) and \(H=-1\). The sign is irrelevant for absolute bounds but the equality is exact. Apply (13) to the function \(x\mapsto\psi_T(x+\epsilon A_{ij})\) and the factor vectors within that block. Its range and variation are unchanged by translation. Summing over at most \(m^2\) blocks, dividing by \(L^2\), and using (16), gives the uniform bound
\[
 |\mathcal F_A(X)-\widetilde{\mathcal F}_A(X)|
 \le C_p m^2 T^p L^{-1/2}(1+\log L)
       + \frac{C_p}{T L^2}\sum_{i\ne j,\alpha,\beta}|X_{i\alpha,j\beta}+\epsilon A_{ij}|^p.
 \tag{17}
\]
It applies to every real rank-at-most-one matrix, without requiring any diagonal or near-optimal structure.

For an actual optimizer in either fitting domain, the unnormalized objective is at most the value at zero, at most \(C_p m^2L^2\), since the targets are uniformly bounded by 4. By the inequality \(|x|^p\le 2^{p-1}(|b-x|^p+|b|^p)\), its total \(\sum|X_{ij}|^p\) is at most \(C_p m^2L^2\). Since \(\epsilon\le1\), the shifted off-diagonal sum in (17) is bounded by the same order. This bound also holds on the block-constant \(qss^\top\) candidate by inspection. Thus on both required classes
\[
 |\mathcal F_A(X)-\widetilde{\mathcal F}_A(X)|
 \le C_p\left[m^2T^p L^{-1/2}(1+\log L)+m^2/T\right].
 \tag{18}
\]
There is no silent a priori bound on individual factors or products, and the tail estimate is independent of the clipping size.

Choose the fixed \(K\) as in §3, \(T=m^{K+20}\), and \(L\) the least power of two at least \(m^{B}\) for an integer \(B>2p(K+20)+2K+40\) (a fixed integer depending on \(p\)). Then \(L\le2m^B\); the second term in (18) is \(m^{-K-18}\), and the first is at most \(C_p m^{-K-18}(1+B\log m)\). Thus (18) is at most \(\epsilon m^{-12}\) for sufficiently large \(m\). These choices are polynomial in the original graph order, even though the exponent is large. There is no randomized input generation: every Hadamard entry is computed by a binary dot product.

For an actual optimizer in either fitting domain, (18) bounds its value below by the unrestricted coarse averaged minimum minus that error; for the block-constant \(qss^\top\) test at a maximum cut, (18) provides an upper bound of the same precision. Combining with (9)–(10) proves
\[
 L^{-2}W(B_A)=B_*+c_m\epsilon(2e-4C_{\max})+\mathcal E_A,
 \qquad |\mathcal E_A|\le C_p\epsilon m^{-12},
 \quad c_m\asymp_p m^{-1}.
 \tag{19}
\]
The exact constant and uniformity are independent of the graph and of the fitting domain. This realizes the coarse MaxCut signal on actual ordinary matrices, not on a loss table or weighted matrix.

The actual zero fit is not optimal for large \(m\). Applying (17) to zero also gives the same tiny discrepancy from its averaged coarse value, which is at least \(m+m(m-1)R^p\) because \(g\ge0\). The maximum-cut rank-one candidate has averaged value at most \(B_*+Cm^2\epsilon\). The baseline gain \(m-F_*\ge c/m\) dominates those perturbation and discrepancy errors. Thus rank one exactly may also be required.

## 6. Reductions, finite input and output

Multiply the matrix in (14) and its diagonal blocks by \(m^K=\epsilon^{-1}\) to obtain an integer matrix \(D_A=m^K B_A\). Entries belong to the fixed five-value family
\[
 \{\,m^K,\ Rm^K,\ -Rm^K,\ Rm^K-1,\ -Rm^K-1\,\}.
\]
The dimension is \(N=mL=\operatorname{poly}_p(m)\), each integer entry has \(O_p(\log m)\) bits, and the matrix is symmetric. We do not claim it is PSD or SPD. Positive homogeneity of each fitting domain gives \(W(D_A)=m^{Kp}W(B_A)\); hence (19) describes its optimum after division by the positive scale \(m^{Kp}L^2\). All values and scales are bounded by powers of \(m\) with exponents depending only on \(p\). Pad the original graph by isolated vertices to meet the sufficiently large dimension threshold; edge counts and maximum cut are unchanged.

For a fixed rational \(p\), compute \(q\) from (5) to sufficiently many polynomial-bit dyadic digits by bisection. Positive fixed rational powers are evaluated by integer powers and positive-root bisection; negative powers needed in derivative bounds can be avoided as inputs to the reduction. The equation has a strictly increasing residual \(r(q)=(m-1)g'(q)-p(1-q)^{p-1}\) with derivative bounded below by a positive constant on \((0,1)\) (recall \(g''>0\)). If a sign evaluation near zero is inconclusive at the chosen tolerance, the residual bound itself localizes the root within the desired error by the derivative lower bound. This gives polynomial complexity for the necessary precision without a transcendental equality oracle. Compute \(B_*,c_m\) from \(q\) to sufficiently high precision using the same fixed rational power evaluations. The inputs lie in bounded intervals and the desired accuracy is inverse polynomial after accounting for polynomial scales; the powers of \(q\) in the formulas have positive bases bounded away from zero or at least inverse polynomial as appropriate. Equivalently an explicit monotonic interval method gives certified enclosures.

Given MaxCut question \(C_{\max}\ge k\), the unscaled threshold
\[
 \tau=B_*+c_m\epsilon(2e-4k+2)
\]
separates YES and NO by at least \(2c_m\epsilon-C_p\epsilon m^{-12}\) on either side by (19). Multiplying by \(m^{Kp}L^2\) gives the actual integer-matrix threshold. Compute a rational approximation to this scaled value with error at most one quarter of the scaled \(c_m\epsilon\), using the lower bound \(c_m\ge c_p/m\) and polynomial precision. The remaining promise gap is at least an inverse polynomial in the graph order and hence at least an inverse polynomial in the constructed input length. This is a many-one reduction. For the norm-valued decision version, apply fixed rational increasing power \(1/p\) to the separated intervals with certified rational threshold rounding; the derivative on the polynomially bounded positive range has a polynomial lower bound. Thus an inverse-polynomial gap remains. No exact real certificate or NP membership is needed.

For arbitrary fixed real \(1<p<2\), define the oracle input as an integer symmetric matrix and requested precision \(J\) (unary), and output a dyadic rational of denominator \(2^J\) within \(2^{-J}\) of the relevant value. The oracle has fixed exponent; it is not supposed to reveal any infinite-precision representation. For the same padded \(m\), take the adjacency matrices \(A_0=0\), \(A_1\) of a single edge, and the input graph \(A\). Construct \(D_{A_0},D_{A_1},D_A\) with exactly the same \(T,L,m^K\). After dividing by the **unknown for analysis only** common scale \(m^{Kp}L^2\), the true differences of \(W\) are, by (19),
\[
 d_1=-2c_m\epsilon+O_p(\epsilon m^{-12}),\qquad
 d_A=c_m\epsilon(2e-4C_{\max})+O_p(\epsilon m^{-12}).
\]
The ratio \(d_A/d_1\) differs from the integer \(2C_{\max}-e\) by \(O_p(m^{-9})\), because the denominator has order \(\epsilon/m\) and \(|2C_{\max}-e|\le m^2/2\). Query each value at precision \(J=(K+16)\lceil\log_2 m\rceil\). Normalized oracle errors are no larger than \(2\epsilon m^{-16}\) since the actual common scale is at least one. Form the ratio of the *returned* differences using dyadic arithmetic, so the unknown scale cancels. The approximation remains within \(1/4\) of the desired integer for large \(m\); round to the nearest integer and solve for the exact \(C_{\max}\). Output bit lengths are polynomial since the value has a polynomial bound in \(m\) and \(J=O_p(\log m)\). This uses only integer construction, dyadic arithmetic, and a fixed sufficiently large dimension padding bound; no evaluation of the arbitrary real \(p\) is needed by the reduction.

For an oracle returning the norm \(W^{1/p}\), the common scale now is \(m^K L^{2/p}\ge1\). On the normalized values, Taylor expand \(z^{1/p}\) about \(B_*\asymp_p m^2\). Its derivative \(a_m=(1/p)B_*^{1/p-1}\ge c_p/m^2\), and its second derivative on \([B_*/2,2B_*]\) is bounded by a constant. The changes in (19) are \(O_p(m\epsilon)\). Thus the normalized norm differences have the analogous leading terms \(a_m c_m\epsilon(2e-4C_{\max})\) and \(-2a_m c_m\epsilon\), with errors \(O_p(a_m\epsilon m^{-12}+m^2\epsilon^2)\). Relative to the common leading scalar \(a_m c_m\epsilon\), the errors are \(O_p(m^{-11}+m^5\epsilon)\); even multiplying by \(O(m^2)\) in a ratio tends to zero. The same oracle precision gives errors after normalization \(O(\epsilon m^{-16})\), again negligible relative to \(a_m c_m\epsilon\ge c_p\epsilon/m^3\). The same calibration and rounding proves the norm oracle theorem. This finishes Theorem 1.

## 7. Scope of the exponent dichotomy

For every fixed real \(p>0\), the unweighted entrywise rank-one approximation optimum is polynomial-time evaluable at polynomial precision for \(p=2\) by singular-value decomposition. For \(0<p<1\) the separate audited correlated-sign theorem gives exact optimum \(2^p\) times the minimum bipartite sign mismatch on sign input matrices and hardness under a precise power-loss oracle (for rational \(p\) also the corresponding exact normalized decision). At \(p=1\) Gillis–Vavasis already proved rank-one hardness. For \(p>2\) the separate identity-stability theorem gives the stronger SPD integer input promise; the present result supplies the previously untreated \(1<p<2\) interval. Thus in the standard fixed rational positive exponent setting these results give a dichotomy: \(p=2\) tractable, every other finite positive \(p\) NP-hard in inverse-polynomial precision. The arbitrary real \(p\) oracle statements are interpreted individually as specified; the fractional companion's noncomputable-\(p\) oracle was stated for power loss, not automatically its \(p\)-norm. We do not assert any theorem about \(p=\infty\) as new (already known rank-one hardness), or about approximability at a fixed relative error.

A 2,432-byte exact-integer checker Gillis-Vavasis-Subquadratic-Hadamard-Ferrers-Decomposition-Exact-Checker-20261225.js, SHA-256 7e2cde0e5eebc52c52f51f3b7755d60f8457f29f908ef5e1e3a40af673677ae2, checks 900 seeded cases with \(L=2,4,8,16,32,64\), positive/negative/zero integer factors and positive/negative thresholds. It independently verifies every cell of the canonical dyadic rectangle partition, disjointness at each scale, exact Hadamard sums, and the spectral cut bound by integer-squared comparison: 7,041 rectangles checked, all PASS. This is a regression of the combinatorial discrepancy lemma, not an independent proof of the whole hardness reduction.

## 8. Priority and validation status

Direct WRS exact source 1509.09236 and Gillis Vavasis searches previously yielded zero; direct supplemental "entrywise rank one subquadratic hardness" and "rank one approximation Hadamard hardness" also zero, in the live approximately 12,447-work catalog. Conventional exact queries for unweighted rank-one \(1<p<2\) hardness returned prior \(p=1\), weighted/missing-data hardness and Ban et al. high-rank results (see §1), not this unweighted rank-one reduction. Direct EvidencePress catalog for the overall Gillis–Vavasis LRA program had 454 visible releases with zero matching title/summary terms; direct supplemental other catalogs for this particular new Hadamard mechanism are pending. The source and all identified adjacent results are expressly credited. Direct searches are bounded and not proof of priority. The internal mathematical checker is as described. Two independent skeptical mathematical reviews passed the exact predecessor (30,507 UTF-8 bytes, SHA-256 3a0363f10806833ef82323de4d0be71aaa174252ec21043b0d36b5cd97704326): Director audit, Gillis-Vavasis-Subquadratic-Hadamard-Director-Independent-Cold-Audit-20261225.md, 2,961 bytes, SHA-256 6ee14e324adc0934ebea1d59a4e5e562f8d70639e170d2489b6df15c3c25b1fc; Taran3 audit, Gillis-Vavasis-Subquadratic-Rank-One-Hadamard-Independent-Cold-Audit-20261225.md, 6,469 bytes, SHA-256 b22cbdccdd4bfffd5f83a1706995ac65975b0fdde8b610ec56f5400888069e7c. This revision changes only the review status and review references; all mathematics and scope of Theorem 1 are unchanged. In particular no SPD input strengthening is asserted here and the rational versus arbitrary-real precision models remain distinct. No human peer review, Lean formal verification, or external publication is claimed.

**End of manuscript.**