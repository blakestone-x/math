# Exact equality and a strict gap between best Nyström subsets and volume sampling for two-level spectra

Blake Stone, independent research note, January 1, 2027.

## Abstract

Problem 4.7 of the Simons workshop report by Amsel et al. asks how closely the optimal subset trace error for the worst orthogonal rotation of a prescribed spectrum matches the volume-sampling average. For a positive definite two-level spectrum, we prove an exact equality classification at every subset size and multiplicity. A particular rotation has all subset errors equal if and only if all principal minors of its high-eigenvalue projection of each order up to the minimum of the subset size, its complement size, the projection rank and its corank are constant. For real matrices, equality in the worst-rotation bound is attainable whenever that minimum is one, is equivalent to the existence of an equiangular tight frame when it is two, and is impossible when it is at least three. In this last regime we give a constructive, strictly positive spectral gap bound. The same harmonic decomposition yields a quantitative variance/stability formula; it works without change for complex Hermitian matrices. In the complex case, the higher-order equality classes reduce exactly to the known skew-conference-frame classification at order three, with impossibility at order four or above. The result addresses equality and strict nonattainment for all two-level spectra, not the full tightness problem for arbitrary spectra.

## 1. The question and statement

The primary source is N. Amsel et al., *Linear Systems and Eigenvalue Problems: Open Questions from a Simons Workshop*, arXiv:2602.05394v3, August 21, 2026, §4.2, Problem 4.7, displayed Eqs. (15)–(17), p. 36 (PDF page 36), attributed to Mark Fornace. https://arxiv.org/pdf/2602.05394v3. It defines for a positive spectrum \(\lambda\) and \(1\le k<n\)
\[
x_k(\lambda)=\max_{V\in O(n)}\min_{|I|=k}E_I(K),\quad
E_I(K)=\operatorname{Tr}\left(K-K_{:,I}K_{I,I}^{-1}K_{I,:}\right),\quad
K=V^\top\operatorname{diag}(\lambda)V.
\]
It asks for a tightness bound between \(x_k\) and
\[
y_k(\lambda)=(k+1)e_{k+1}(\lambda)/e_k(\lambda),
\]
the expected error under size-\(k\) determinant (volume) sampling, which depends only on the spectrum. The source establishes equality when \(k=n-1\) using Schur–Horn, and asks what happens at other cardinalities, noting limited experiments suggest closeness; it also asks about variance.

Take all \(K=aI+bP\), where \(a,b>0\), \(P=P^*=P^2\) has rank \(r\), \(1\le r<n\), and let
\[
d=\min(k,n-k,r,n-r),\qquad
d_s(J)=\det P_{J,J},\quad |J|=s,\quad d_0(\varnothing)=1.
\]
We write \(n,k,r,a,b\) as fixed parameters, and use the given spectrum in \(x_k,y_k\).

**Theorem 1.** For every such real or complex projection \(P\), the following are equivalent:

1. \(\min_{|I|=k}E_I(aI+bP)=y_k\).
2. All size-\(k\) errors are equal.
3. For every \(s=1,\ldots,d\), \(d_s(J)\) is constant over the \(s\)-subsets, necessarily \(\binom rs/\binom ns\).

In particular, for the real orthogonal problem in the source:

- If \(d=1\), \(x_k=y_k\), attained precisely by the projections with constant diagonal.
- If \(d=2\), \(x_k=y_k\) if and only if a real equiangular tight frame of \(n\) vectors spanning \(\mathbb R^r\) exists. The maximizing equality rotations are exactly their scaled projection Gram matrices.
- If \(d\ge3\), \(x_k<y_k\), with an explicit positive gap in Theorem 2 below.

For complex rotations, the same statements for \(d=1,2\) hold with complex frames. If \(d=3\), equality holds precisely when \(r=n/2\) and a real skew-conference matrix of order \(n\) exists (equivalently the known nontrivial complex three-uniform tight frame). If \(d\ge4\), equality is impossible. The equality projections in the complex third-order case are exactly diagonal unitary conjugates of \(P=(I+iA/\sqrt{n-1})/2\), where \(A\) is a real skew-conference matrix. The explicit gap estimate (2) is only for real projections.

The one-level spectrum and endpoint cardinalities \(k=0,n\) are trivial: all rotations and all available subsets have the same error. They are not included in subsequent formulae.

Define the elementary weights
\[
W_s=a^{k-s}b^s\frac{\binom ks\binom rs}{\binom ns},
\quad 0\le s\le\min(k,r),\qquad
\bar s=\frac{\sum_s sW_s}{\sum_s W_s}.
\]
For \(1\le j\le d\) set
\[
\begin{aligned}
A_j={}&(a+b)\sum_{s=j}^{\min(k,r)}
(\bar s-s)a^{k-s}b^s
\binom{k-j}{s-j}\frac{\binom{r-j}{s-j}}{\binom{n-2j}{s-j}},\\
B_j={}&|A_j|\sqrt{\binom{n-2j}{k-j}}.
\end{aligned} \tag{1}
\]
All the \(A_j\) are strictly negative, so all \(B_j\) are positive. If \(d\ge3\), let
\[
c^2=\frac{r(n-r)}{n^2(n-1)},\quad
\eta_*=\min\left(\frac{c^2}{12},\frac{c^3}{64},\frac{c}{12n}\right),\quad
N=\binom nk.
\]

**Theorem 2.** For the real problem, if \(d\ge3\), then
\[
y_k-x_k\ \ge\ 
\frac{\eta_*\min(B_1,B_2,B_3)}
{\sqrt3\,n\sqrt{N(N-1)}(a+b)^k}>0. \tag{2}
\]
More generally, for every real or complex \(P\), a canonically defined family of real harmonic vectors \(h_j\), of dimension \(\binom nj-\binom n{j-1}\) at order \(j\), satisfies
\[
\frac{\sum_{j=1}^d B_j^2\|h_j\|_2^2}{(a+b)^k e_k(\lambda)}
\ \le\ {\rm Var}_{I\sim k\text{-DPP}(K)}E_I(K)\
\le\frac{\sum_{j=1}^d B_j^2\|h_j\|_2^2}{a^k e_k(\lambda)}. \tag{3}
\]
In particular the joint minors are quantitatively stable when the volume-sampling variance or the optimal-subset gap tends to zero at fixed spectral parameters. The constants in (2) are deliberately conservative; this is an explicit strict gap, not the optimal deficit value.

A simple lower benchmark valid for all \(r,k\) is
\[
x_k\ge \frac{n-k}{(1-r/n)/a+(r/n)/(a+b)}. \tag{4}
\]
It follows by choosing \(P\) with constant diagonal by Schur–Horn, applying Schur complements to \(K^{-1}\) on the unselected indices, and using \(\operatorname{Tr}(M^{-1})\ge (n-k)^2/\operatorname{Tr}M\). No optimality of (4) is asserted.

## 2. Reduction to an incidence equation

All principal minors \(w_I=\det K_{I,I}\) are positive. Schur complement expansion of the diagonal residual gives the exact identity
\[
w_IE_I(K)=\sum_{u\notin I}\det K_{I\cup\{u\},I\cup\{u\}}. \tag{5}
\]
Summation over \(I\) yields \(\sum_{|I|=k}w_I E_I=(k+1)e_{k+1}(\lambda)\), and \(\sum_Iw_I=e_k(\lambda)\). Thus \(y_k\) is the weighted average, and the minimum equals it exactly when every error equals it. The orthogonal and unitary orbits are compact and each error is continuous, so worst-rotation equality is equivalent to existence of such a projection.

For \(I\) of size \(k\), put \(p_s(I)=\sum_{J\subset I,|J|=s}d_s(J)\). The principal determinant expansion gives
\[
w_I=\sum_{s=0}^{\min(k,r)}a^{k-s}b^s p_s(I). \tag{6}
\]
The projection minors satisfy
\[
\sum_{u\notin J}d_{s}(J\cup\{u\})=(r-s+1)d_{s-1}(J),\quad |J|=s-1. \tag{7}
\]
Indeed write \(P=Q Q^*\), with \(Q^*Q=I_r\). The squared volume of the rows indexed by \(J\) is \(d_{s-1}(J)\). If this volume is zero, every extension is dependent. Otherwise the new squared volume is the old volume times the squared length of the orthogonal residual of row \(u\) against the span of rows \(J\). The sum of these squared residuals is the trace of the orthogonal projector onto the complementary \((r-s+1)\)-dimensional space, because the frame operator is \(I_r\). This proves (7), also for complex rows. It follows at once by summing minors, or by the eigenvalues of \(P\), that their mean at order \(s\) is \(\binom rs/\binom ns\).

For \(s\ge1\), summing minors contained in \(I\cup\{u\}\) but not contained in \(I\), over \(u\notin I\), yields
\[
\sum_{\substack{|J|=s-1\\J\subset I}}\sum_{u\notin I}d_s(J\cup\{u\})
=(r-s+1)p_{s-1}(I)-sp_s(I).
\]
Each size-\(s\) minor inside \(I\) was subtracted \(s\) times. Consequently, substituting (6) at size \(k+1\) and shifting the index,
\[
\sum_{u\notin I}w_{I\cup\{u\}}
=\sum_s a^{k-s}b^s[(n-k)a+rb-(a+b)s]p_s(I). \tag{8}
\]
The apparent term \(p_{k+1}(I)\) is zero, and \(d_s=0\) for \(s>r\); hence the sum has the same range as (6).

Define the centered numerator
\[
F_I=w_I(E_I-y_k)
=\sum_s a^{k-s}b^s[C-(a+b)s]p_s(I),\qquad
C=(n-k)a+rb-y_k. \tag{9}
\]
Its unweighted sum over all \(I\) is zero by (5). Since the mean of \(p_s(I)\) is \(\binom ks\binom rs/\binom ns\), summing (9) gives the scalar identity
\[
C=(a+b)\bar s. \tag{10}
\]

## 3. Elementary harmonic decomposition on subsets

Here is a self-contained account of the Boolean-lattice harmonic decomposition needed in the proof. Let \(V_s\) be the real inner product space of functions on size-\(s\) subsets, with counting inner product. Define the up operator \(U_s:V_s\to V_{s+1}\) and down adjoint \(D_{s+1}:V_{s+1}\to V_s\) by
\[
(U_sf)(I)=\sum_{\substack{J\subset I\\|J|=s}}f(J),
\qquad (D_{s+1}g)(J)=\sum_{I\supset J,|I|=s+1}g(I).
\]
Direct counting of the terms that change one element and those that change none gives
\[
D_{s+1}U_s-U_{s-1}D_s=(n-2s)\operatorname{id}_{V_s}, \tag{11}
\]
with the absent boundary maps zero. For \(0\le j\le\lfloor n/2\rfloor\), let \(H_j=\ker D_j\), and write \(L_{j,s}=U_{s-1}\cdots U_j/(s-j)!\) for \(s\ge j\). In coordinates \(L_{j,s}h(I)=\sum_{J\subset I,|J|=j}h(J)\); in particular the lift is the identity for \(s=j\).

From (11), for \(h\in H_j\),
\[
D_s L_{j,s}h=(n-s-j+1)L_{j,s-1}h\quad(s>j). \tag{12}
\]
For completeness, at \(s=j+1\) this is (11). For the induction, \(L_{j,s}=U_{s-1}L_{j,s-1}/(s-j)\). Apply (11) then (12) at \(s-1\) and \(U_{s-2}L_{j,s-2}=(s-j-1)L_{j,s-1}\). The resulting scalar numerator is
\((s-j-1)(n-s-j+2)+(n-2s+2)=(s-j)(n-s-j+1)\).
Since \(U,D\) are adjoint, (12) yields
\[
\|L_{j,s}h\|^2=\binom{n-2j}{s-j}\|h\|^2\quad(j\le s\le n-j). \tag{13}
\]
Indeed the ratio of successive squared norms is \((n-s-j+1)/(s-j)\). The next lift has zero norm and all further lifts vanish. Distinct harmonic orders at level \(s\) are orthogonal: for \(i<j\), move the up operators of the order-\(j\) lift onto the order-\(i\) lift by adjointness, reduce to level \(j\) by (12), and note that \(L_{i,j}H_i\subset\operatorname{im}U_{j-1}\), orthogonal to \(H_j\).

For \(s<n/2\), (11) gives
\(\|U_sf\|^2=\|D_sf\|^2+(n-2s)\|f\|^2\), so \(U_s\) is injective. Thus \(\dim H_j=\binom nj-\binom n{j-1}\) for \(j\le n/2\), with the negative-index binomial zero. Summing these dimensions for \(0\le j\le\min(s,n-s)\) gives \(\binom ns\). Orthogonality and (13) prove the full decomposition
\[
V_s=\bigoplus_{j=0}^{\min(s,n-s)}L_{j,s}H_j. \tag{14}
\]
No representation theory is assumed.

Apply this to the functions \(d_s\). Relation (7) is \(D_sd_s=(r-s+1)d_{s-1}\). If \(h_j\) is the order-\(j\) harmonic part of \(d_j\), comparison of harmonic components using (12) shows that the order-\(j\) lift coefficient at level \(s\), for \(j\le s\le n-j,\ s\le r\), is
\[
\alpha_{s,j}=\frac{\binom{r-j}{s-j}}{\binom{n-2j}{s-j}},\qquad
d_s=\sum_j \alpha_{s,j}L_{j,s}h_j. \tag{15}
\]
Indeed the coefficient starts at one and each increase of \(s\) multiplies it by \((r-s+1)/(n-s-j+1)\). The summation can be restricted to \(j\le r,n-r\) as well as \(j\le s,n-s\): since \(D_{s+1}d_{s+1}=(r-s)d_s\) for \(s<r\), every \(d_s\) with \(s\le r\) is an iterated down image of \(d_r\), whose decomposition has no order exceeding \(\min(r,n-r)\); down maps only lower within the same order or annihilate. The order-zero vector \(h_0=1\). This also verifies that \(0<\alpha_{s,j}\le1\) whenever a term in (15) is present.

The lift composition satisfies
\[
L_{s,k}L_{j,s}=\binom{k-j}{s-j}L_{j,k} \tag{16}
\]
by counting the intermediate size-\(s\) subsets. Orders \(j>n-k\) vanish upon lifting to level \(k\). In particular \(p_s=L_{s,k}d_s\) has only the orders \(0\le j\le d\).

## 4. The decisive sign

Substitute (15) and (16) into (9), use (10), and group by harmonics. The result is exactly
\[
F=\sum_{j=1}^d A_jL_{j,k}h_j. \tag{17}
\]
The constant component vanishes by (10). For \(j\ge1\), the weight at \(s\) in the sum defining \(A_j/(a+b)\) is
\[
W_{s,j}=a^{k-s}b^s\binom{k-j}{s-j}
\frac{\binom{r-j}{s-j}}{\binom{n-2j}{s-j}}\quad(s\ge j),
\]
and zero for \(s<j\). Its ratio to \(W_s\) is a strictly positive scalar depending on \(n,k,r,j\), times
\[
\frac{(s)_j}{(n-s)_j}\quad(s\ge j),\qquad (z)_j=z(z-1)\cdots(z-j+1). \tag{18}
\]
Indeed divide each of the two numerator binomials by its order-zero counterpart and invert the analogous denominator ratio; the constant is \((n)_{2j}/[(k)_j(r)_j]\). Since \(s\le k\le n-j\), the denominators in (18) are positive. The ratio, defined as zero below \(j\), is nondecreasing throughout \(0\le s\le \min(k,r)\), strictly increasing where positive, and is nonconstant because there are points \(s=0,j\) of positive \(W_s\). Hence the mean of \(s\) under weights \(W_{s,j}\) is strictly larger than its mean \(\bar s\) under \(W_s\). Explicitly the covariance of \(s\) with the nonconstant increasing ratio equals the half sum of \((s-t)(R_s-R_t)\) under two independent \(W\)-distributed samples, positive from \(s=0,t=j\). This proves \(A_j<0\).

Orthogonality in (17) now implies \(F=0\) precisely when \(h_1=\cdots=h_d=0\). By (15), this is equivalent to \(d_s\) constant at every \(s\le d\): one direction is immediate; conversely the harmonic part of a constant function at positive order is zero. Together with (5) this proves Theorem 1's main equivalence. Also
\[
\|F\|^2=\sum_{j=1}^d B_j^2\|h_j\|^2. \tag{19}
\]
The volume-sampling variance is \(\sum_I F_I^2/w_I\) divided by \(e_k(\lambda)\). Every eigenvalue of \(K_{I,I}\) is between \(a,a+b\) by the quadratic-form bounds, hence \(a^k\le w_I\le(a+b)^k\); this proves (3).

## 5. Exact real equality classification

At \(d=1\), the condition is \(P_{ii}=p=r/n\). Such a real projection exists by the diagonal form of Schur–Horn (the constant vector is majorized by the eigenvalue vector). At \(d=2\) the additional condition is that \(P_{ii}P_{jj}-|P_{ij}|^2\) is constant over pairs, equivalent to all off-diagonal moduli being equal. With the same column-isometry \(Q\) as before, the scaled rows \(v_i=\sqrt{n/r}\,Q_{i,:}\), interpreted as vectors in \(\mathbb R^r\) or \(\mathbb C^r\), are unit vectors with \(\sum_i v_i^*v_i=(n/r)I_r\). Their pairwise absolute inner products are constant if and only if the pair minors are constant. Conversely any such equiangular tight frame yields the projection by rescaling its vectors. This proves the exact frame equivalence; existence of an ETF for specific \(n,r\) is a separate classical geometric question.

If \(d\ge3\) all constant pair minors force
\(P_{ii}=p\) and \(|P_{ij}|=c>0\) for distinct indices, where \(c\) is as above. The order-three determinant for a real symmetric projection is
\[
d_3(ijk)=P_{ii}P_{jj}P_{kk}
-P_{ii}P_{jk}^2-P_{jj}P_{ik}^2-P_{kk}P_{ij}^2
+2P_{ij}P_{jk}P_{ki}. \tag{20}
\]
Thus constant triple minors force all triangle sign products to equal \(\tau\in\{-1,1\}\). Conjugate by a diagonal matrix with signs \(s_1=1,\ s_j=\tau\,\operatorname{sign}(P_{1j})\) for \(j>1\). Every off-diagonal entry in the first row then has sign \(\tau\); for \(i,j>1\) the sign is \(\operatorname{sign}(P_{1i}P_{ij}P_{j1})=\tau\) as well. The switched projection is \(pI+\tau c(\mathbf 1\mathbf 1^\top-I)\), with an eigenvalue repeated \(n-1\) times. A projection with both rank and corank at least two cannot have such an eigenvalue. This is a contradiction. This last step uses real signs; for complex entries (20) instead has the real part of the product, so the obstruction does not follow. This frame-theoretic obstruction is classical: B. G. Bodmann and V. I. Paulsen, *Frames, graphs and erasures*, Linear Algebra and its Applications 404 (2005), 118–146, DOI 10.1016/j.laa.2005.02.016, arXiv:math/0406134v3, Corollary 5.7, https://arxiv.org/pdf/math/0406134v3, already excludes nontrivial real three-uniform frames by the same sign switching mechanism. The new assertion here is that equality of the Nyström trace errors forces precisely those constant minors.


### 5.1. The complex equality classification

We give the short deduction from the constant-minor criterion and credit the existing frame classification. T. Hoffman and J. Solazzo, *Complex Equiangular Tight Frames and Erasures*, arXiv:1107.2267, Theorems 3.8, 3.10 and 3.13, https://arxiv.org/pdf/1107.2267; Linear Algebra and its Applications 437 (2012). Their theorems characterize complex tight frames with uniform loss under three or four erasures. The principal-minor condition here implies the same uniformity since the characteristic polynomial of a size-\(s\) compression has coefficients equal to sums of its lower-order principal minors, all constant for \(s\le d\). Thus the frame classification already supplies the conclusion. The following independent argument in the minor language also proves it directly.

Let \(d\ge3\), assume the minors of orders one to three are constant, and put \(Q=(P-pI)/c\), with \(p=r/n\) and \(c\) as in §1. This is Hermitian, zero-diagonal, with off-diagonal moduli one. Idempotency gives
\[
Q^2=(n-1)I+\mu Q,\qquad \mu=(1-2p)/c\in\mathbb R.
\]
After a diagonal unitary conjugation normalize all entries in the first row and column to \(+1\) off the diagonal. The determinant formula (20), with the real part of the triangle product, implies that \(\operatorname{Re}(Q_{ij}Q_{jl}Q_{li})\) has a common value for every triple. For triples involving index 1 this gives \(Q_{ij}\in\{e^{i\theta},e^{-i\theta}\}\) for some fixed \(0\le\theta\le\pi\) and all \(i,j>1,\ i\ne j\). If \(\theta=0,\pi\), the normalized projection is real, contradicted by §5. Hence \(\sin\theta\ne0\).

Orient the edge \(i\to j\) of the complete graph on \(2,\ldots,n\) when \(Q_{ij}=e^{i\theta}\). The identity \((Q^2)_{1j}=\mu Q_{1j}=\mu\) says that the off-diagonal entries of each such column other than the first-row entry have real sum. Their phases are \(e^{\pm i\theta}\), so their two counts are equal. The tournament is regular. Since its size is at least three, it contains a directed triangle: a tournament with no directed triangle is transitive, because the orientation is then a transitive strict total order, and cannot be regular unless it has one vertex. The product on a directed triangle is \(e^{3i\theta}\); triangle products involving vertex 1 have real part \(\cos\theta\). Therefore \(\cos 3\theta=\cos\theta\), which for \(0<\theta<\pi\) implies \(\theta=\pi/2\). The same column-sum identity now gives \(\mu=0\), hence \(p=1/2\) and \(r=n/2\).

Multiply the first coordinate by \(i\) through another diagonal unitary conjugation, leaving all other coordinates fixed. Now \(Q=iA\), where \(A\) is real skew-symmetric with zero diagonal, entries \(\pm1\) off-diagonal, and \(AA^\top=(n-1)I\). This is a real skew-conference matrix. Conversely any such matrix gives a projection \(P=(I+iA/\sqrt{n-1})/2\), rank \(n/2\), with constant diagonal and pair minors; all triangle products are purely imaginary, so the third-order minors are constant too. This proves the exact order-three equivalence.

If \(d\ge4\) then \(n\ge8\). In the above normalized regular tournament of size \(n-1\), there are both directed triangles and transitive triangles: any vertex has at least two out-neighbors and forms a transitive triangle with them. After changing the first coordinate by \(i\), \(a_{1j}=1\) for every \(j>1\). For a triple \(i,j,l>1\), the Pfaffian of the corresponding four-by-four skew principal matrix on indices \(1,i,j,l\) is
\[
a_{1i}a_{jl}-a_{1j}a_{il}+a_{1l}a_{ij}=a_{jl}+a_{li}+a_{ij}.
\]
Its absolute value is three for a directed triangle and one for a transitive triangle. Determinants of these skew principal matrices are their squared Pfaffians, hence are nine and one respectively. Since \(iA_J\) has eigenvalues in opposite pairs, the four-by-four determinant of \(pI+c\,iA_J\) is \(p^4-6p^2c^2+c^4\det A_J\): the odd characteristic coefficients vanish and the second coefficient follows from its six unit-modulus pairs. Thus the fourth-order projection minors cannot be constant. Compactness and the main criterion imply the strict worst-rotation gap for \(d\ge4\), though the explicit real bound (2) is not claimed for this complex case.

## 6. Uniform explicit gap for the impossible case

We first prove that for every real rank-\(r\) projection with \(r,n-r\ge3\), there exist \(j\le3\) and \(J\) of size \(j\) with
\[
\left|d_j(J)-\frac{\binom rj}{\binom nj}\right|>\eta_*. \tag{21}
\]
Suppose all deviations are at most \(\eta=\eta_*\). In particular \(|P_{ii}-p|\le\eta\). Since the diagonals lie in \([0,1]\), the pair condition gives
\(\big||P_{ij}|^2-c^2\big|\le3\eta\).
As \(\eta\le c^2/12\), \(|P_{ij}|\ge c/\sqrt2\) and all off-diagonal entries are nonzero. In (20), replacing the diagonal product by \(p^3\) incurs at most \(3\eta\). Replacing each term \(P_{ii}P_{jk}^2\) by \(pc^2\) incurs at most \(4\eta\), since squared entries and \(p\) are at most one. Therefore the real numbers \(2P_{ij}P_{jk}P_{ki}\), over all distinct triples, lie within \(16\eta\) of the common number \(\binom r3/\binom n3-p^3+3pc^2\). If two products have opposite signs, their doubled difference is at least \(4(c/\sqrt2)^3=\sqrt2\,c^3\), but also at most \(32\eta\le c^3/2\), an impossibility. Consequently the same sign switch as in §5 makes all off-diagonal entries have sign \(\tau\). Its resulting matrix \(\widetilde P\) differs from \(Q_0=pI+\tau c(\mathbf 1\mathbf 1^\top-I)\) in each diagonal by at most \(\eta\) and in each off-diagonal by at most \(3\eta/c\), since the difference of squared moduli divides by a sum at least \(c\). Using \(c\le1\), the symmetric operator norm difference is at most \(3n\eta/c\le1/4\). By the ordered eigenvalue perturbation inequality, the ordered eigenvalues of \(Q_0\) differ from those of \(\widetilde P\) by at most \(1/4\). The repeated eigenvalue of \(Q_0\) occupies \(n-1\) consecutive slots, which include both a zero and a one in the projection spectrum because rank and corank are at least two. No real number can be within \(1/4\) of both. This contradiction proves (21).

For the order \(j\le3\) witnessing (21), counting norm dominates any coordinate, so \(\|d_j-\binom rj/\binom nj\|>\eta_*\). The nonconstant part in (15) and (13), using \(\alpha_{j,l}\le1\), gives
\[
\eta_*^2 < \sum_{l=1}^j \alpha_{j,l}^2\binom{n-2l}{j-l}\|h_l\|^2
\le 3n^2\max_{1\le l\le3}\|h_l\|^2. \tag{22}
\]
Here \(r,n-r\ge3\) ensures every relevant denominator is defined, and \(j-l\le2\). Combining (19) and (22) bounds \(\|F\|\) below by \(\min(B_1,B_2,B_3)\eta_*/(\sqrt3 n)\).

Finally put \(g=y_k-\min E_I\ge0\), \(M=(a+b)^k\), \(N=\binom nk\). Each \(F_I\ge-gw_I\ge-gM\). The unweighted sum of \(F_I\) is zero, so their positive sum equals the magnitude of their negative sum, at most \((N-1)gM\) unless all are zero. Their negative squared sum is at most \((N-1)g^2M^2\) and positive squared sum at most the square of their positive sum. Thus \(\|F\|\le\sqrt{N(N-1)}gM\). This proves (2) uniformly over rotations, and also proves quantitative stability for fixed parameters from (19). For example any \(g\to0\) forces every \(h_j\to0\), which in turn forces all minors through order \(d\) to their constants. The variance analogue follows directly from (3).

## 7. Scope and classical ingredients

A directly relevant recent stochastic study is Zixuan He, *The exact law and sharp variance of the volume-sampling trace residual*, December 10, 2026, WRS-P006681 v1, https://worldresearchstate.com/research/papers/WRS-P006681/v/1/paper.pdf. It treats stochastic variance/convex order of the volume-sampling residual, including its conditional-mean identity, not this deterministic worst-orientation equality problem. We do not claim first stochastic variance or mean formula; (3) is a two-level spectral harmonic decomposition of the particular rotation's variance. The subset trace identity (5), spectrum-only volume mean, and the edge case \(k=n-1\) are credited to the source and its cited determinant-sampling literature. The Boolean-lattice harmonic decomposition used here is classical; (11)–(16) give a complete proof of the needed form. Schur–Horn and the equivalence between equal-diagonal projections with constant pairwise off-diagonal modulus and tight equiangular frames are also classical. The new point is the conversion of constant Nyström errors to the full hierarchy of constant projection minors for *every* two-level spectrum, through the exact strictly negative harmonic multipliers (1), and resulting real equality obstruction and explicit gap. The unrestricted spectrum-dependent optimum posed by Problem 4.7, optimal quantitative deficit bounds, and optimal complex quantitative gap estimates remain separate questions. The ordinary ETF and skew-conference existence questions are not claimed solved. The proof is independent of empirical numerical optimization and employs no unproved mathematical input. A standalone exact rational diagnostic (AmselFornace-NystromTwoLevelDiagnostic.js, with supplied JSON output) checks 49,949 identities across 1,425 test cases of projections in dimensions 2 through 8, all nontrivial ranks and subset cardinalities, and three positive spectral parameter pairs. It independently tests the down recursion, harmonic decomposition, multiplier signs, centered numerator, norm identity, and equality criterion.