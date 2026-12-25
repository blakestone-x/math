# Superquadratic entrywise rank-one approximation is NP-hard on positive definite integer matrices

Internally reviewed research manuscript, 25 December 2026. A fresh independent skeptical mathematical audit and a separate convergent-derivation corroboration passed the exact predecessor; see Section 7. The corroboration is not represented as fully cold. No external or machine-formal review is claimed.

## Abstract

For each fixed real \(p>2\), approximating the optimum entrywise \(p\)-power loss over rank-at-most-one real matrices to polynomial-bit dyadic precision is NP-hard under a polynomial-time oracle reduction, even for positive definite integer matrices with a single common diagonal value and off-diagonal entries in \(\{0,-1\}\). The same conclusion holds if the fitted matrix must be positive semidefinite of rank at most one, and if the evaluator returns the entrywise \(p\)-norm instead of its \(p\)-th power. For fixed rational \(p>2\), a many-one reduction to an inverse-polynomial-gap rational threshold decision problem follows. This is not hardness of a constant-factor approximation, not an NP-membership claim for arbitrary real solutions, and not a claim on \(1<p<2\).

The central mechanism is exact and quantitative stability of the best rank-one approximation to the identity. If the dimension is sufficiently large depending only on \(p\), its minimizers are precisely \(q ss^\top\), with \(s\) a sign vector and \(q=(1+(m-1)^{1/(p-1)})^{-1}\). An infinitesimal rational perturbation in the direction of a graph adjacency matrix splits these minima according to MaxCut. We prove a uniform polynomial stability inequality, so the perturbation may actually be inverse polynomial rather than infinitesimal.

## 1. Source and scope

Gillis and Vavasis, *On the Complexity of Robust PCA and \(\ell_1\)-norm Low-Rank Matrix Approximation*, Mathematics of Operations Research 43(4) (2018), 1072–1084, DOI 10.1287/moor.2017.0895, arXiv:1509.09236v2, §6, discusses hardness of entrywise LRA for other exponents following its rank-one \(p=1\) theorem. They specifically propose the sublinear exponent direction, independently treated by our separate correlated-sign-rounding theorem. This note instead addresses superquadratic **rank one** as a distinct complexity direction; it is not a claim to resolve their separate rank-\((m-2)\) question.

Ban, Bhattiprolu, Bringmann, Kolev, Lee and Woodruff, *A PTAS for \(\ell_p\)-Low Rank Approximation*, SODA 2019, DOI 10.1137/1.9781611975482.47, arXiv:1807.06101, proves prior hardness for other target-rank regimes, including target rank one less than the full dimension for \(p>2\), and approximation algorithms for \(0<p<2\). Their high-rank hardness is expressly credited and not claimed here. Gillis–Shitov arXiv:1706.00078 proves rank-one hardness for the entrywise maximum norm. Anderson–Bakshi–Hopkins, *Entrywise Low-Rank Approximation and Matrix \(p\to q\) Norms via Global Correlation Rounding*, arXiv:2604.22699v3 (October 2026), gives approximation algorithms including PTAS results for fixed rank and even exponents above 2; inverse-polynomial additive accuracy is not a fixed-factor approximation and the present result is compatible with those algorithms. The standard NP-completeness of MaxCut (e.g. Garey, Johnson and Stockmeyer, *Some simplified NP-complete graph problems*, Theoretical Computer Science 1 (1976), 237–267) is our only combinatorial hardness input.

For each \(m\), real \(m\times m\) matrix \(M\), and fixed real \(p>2\), write
\[
 V(M)=\min_{\operatorname{rank}(X)\le1}\sum_{i,j}|M_{ij}-X_{ij}|^p,
 \quad
 V_+(M)=\min_{X=zz^\top,\ z\in\mathbb R^m}\sum_{i,j}|M_{ij}-X_{ij}|^p .
\]
Both minima exist: the domains are closed and sublevel sets of the objective are bounded in finite dimensions. The second domain includes zero. Its restriction to nonzero rank one will have the same minima on our hardness instances. No assertion that the two minima are exactly equal on all perturbed instances is needed or made.

Constants below depend only on the fixed \(p\); asymptotic inequalities always hold for every sufficiently large integer \(m\), uniformly over all simple graphs and all sign choices. A finite dimension threshold can be hardcoded into a reduction for that fixed exponent.

## 2. The exact identity baseline

Put \(r=2/p\in(0,1)\), and define
\[
 h(y)=(1-y^r)^p-y^2\quad(0\le y\le1),\qquad
 q=\frac1{1+(m-1)^{1/(p-1)}},\quad y_*=q^{p/2},\quad S_*=my_*.
\]
In particular \(q\le1/2\) for \(m\ge2\) and \(q\ge (2m^{1/(p-1)})^{-1}\). Thus \(y_*\to0\), whereas \(S_*\to\infty\) for \(p>2\).

**Lemma 1 (global supporting tangent).** For all sufficiently large \(m\) and all \(y\in[0,1]\),
\[
 h(y)-h(y_*)+2S_*(y-y_*)\ge (y-y_*)^2.
 \tag{1}
\]
Proof. At \(y_*\), using \(pr=2\) and the defining equation \((1-q)^{p-1}=(m-1)q^{p-1}\), we have
\[
 h'(y_*)=-2(1-q)^{p-1}q^{1-p/2}-2q^{p/2}=-2my_*.
\]
For \(0<y<1\),
\[
 h''(y)=pr(1-r)y^{r-2}(1-y^r)^{p-1}
       +p(p-1)r^2 y^{2r-2}(1-y^r)^{p-2}-2 .
\]
The first term tends to infinity at zero and the second is nonnegative. Fix \(\delta\in(0,1)\) so \(h''\ge2\) on \((0,\delta]\). For large \(m\), \(y_*<\delta/2\). Integrating twice establishes (1) on \((0,\delta]\), and continuity gives it at zero as well. On \([\delta,1]\), \(h\in[-1,1]\), so the left side of (1) is at least \(-2+2S_*(\delta-y_*)\), eventually at least 1. Since \(|y-y_*|\le1\), (1) follows everywhere. ∎

Write a rank-at-most-one matrix \(X=uv^\top\). Let \(x_i=|u_iv_i|\), \(a_i=|u_i|^{p/2}\), \(b_i=|v_i|^{p/2}\), \(y_i=a_ib_i=x_i^{p/2}\), and \(S=\sum_i y_i\). Its identity loss \(F_0(X)\) satisfies
\[
 \begin{split}
 F_0(X)&=\sum_i |1-u_i v_i|^p+\left(\sum_i a_i^2\right)\left(\sum_i b_i^2\right)-\sum_i y_i^2\\
 &\ge \sum_i (|1-x_i|^p-x_i^p)+ S^2=:G(x).
 \end{split}
 \tag{2}
\]
The two nonnegative deficits in (2) are the loss from negative diagonal entries, and the Cauchy–Schwarz gap \((\sum a_i^2)(\sum b_i^2)-S^2\). The latter formula holds including zero factors. We can rewrite \(G(x)=\sum_i |1-x_i|^p+\sum_{i\ne j}x_i^{p/2}x_j^{p/2}\). If \(x_i>1\), capping it at 1 can only decrease \(G\), because its own diagonal term decreases and every cross term is nonnegative and monotone in \(x_i\). Set \(\bar x_i=\min(x_i,1)\), \(\bar y_i=\bar x_i^{p/2}\), \(\bar S=\sum_i\bar y_i\). Applying (1) coordinatewise yields
\[
 F_0(X)\ge G(\bar x)=\sum_i h(\bar y_i)+\bar S^2
 \ge F_*+\sum_i(\bar y_i-y_*)^2+(\bar S-S_*)^2 ,
 \tag{3}
\]
where
\[
 F_*=m(1-q)^p+m(m-1)q^p=mh(y_*)+S_*^2 .
\]
The value \(F_*\) is attained by every \(X=qss^\top\), \(s_i=\pm1\); these belong to both approximation domains. It follows that \(V(I)=V_+(I)=F_*\). Moreover, equality forces \(\bar y_i=y_*<1\), so \(x_i=q\), all diagonal signs positive, and Cauchy–Schwarz equality \(a=c b\) for a positive scalar \(c\). Consequently all off-diagonal magnitudes are \(q\), and the row and column signs agree coordinate by coordinate: the only minimizers in either domain are precisely \(qss^\top\).

The elementary inequalities \(m(1-q)^p\le F_*\le m\) show \(F_*\asymp_p m\); the upper bound follows alternatively by taking \(X=0\). The strict inequality \(F_*<m\) follows from the stationarity equation, which gives \(F_*=m(1-q)^{p-1}\).

## 3. Quantitative stability

**Lemma 2.** There are constants \(C\), \(c>0\) and an integer \(R\), depending only on \(p\), with the following property. If \(X=uv^\top\) and
\[
 0\le \Delta=F_0(X)-F_*\le c\,m^{-R},
\]
then all diagonal entries are positive, and for some sign vector \(s\),
\[
 \max_{i,j}|X_{ij}-q s_i s_j|\le C\,m^R\sqrt\Delta .
 \tag{4}
\]
Proof. For sufficiently large \(m\), \(y_*<1/2\). If any \(x_i\ge1\), (3) gives \(\Delta\ge(1-y_*)^2>1/4\), impossible under the hypothesis after decreasing \(c\) if needed. Thus no cap is active. Equation (3) gives \(|y_i-y_*|\le\sqrt\Delta\). The bound \(q\ge(2m)^{-1}\) gives \(y_*\ge (2m)^{-p/2}\). Choosing \(R>p+4\) and making \(m\) large ensures \(\sqrt\Delta\le y_*/2\); then \(y_i\in[y_*/2,3y_*/2]\), whence \(x_i\ge 2^{-2/p}q\). A negative diagonal would contribute the additional deficit \((1+x_i)^p-(1-x_i)^p\ge p x_i\) in (2), because \((1+x)^p\ge1+px\) and \((1-x)^p\le1\) for \(0\le x<1\). This deficit exceeds \(\Delta\) for large \(m\), ruling out negative diagonal signs; zero is excluded by \(x_i>0\).

Use reciprocal scaling of \(u,v\) to arrange \(\sum_i a_i^2=\sum_i b_i^2=L>0\), which leaves \(X\) unchanged. Now the Cauchy–Schwarz deficit is
\[
 L^2-S^2=\frac{L+S}{2}\sum_i(a_i-b_i)^2\le\Delta.
 \tag{5}
\]
Because \(S\ge S_*/2\to\infty\), it is at least 1 for large \(m\); hence \(|a_i-b_i|\le\sqrt{2\Delta}\). Also \(L^2=\sum_{ij}|X_{ij}|^p\le F_0(X)+\sum_i x_i^p\le 2m+1\), so \(a_i,b_i\le(2m+1)^{1/4}\). Therefore
\[
 |a_i^2-y_*|,\ |b_i^2-y_*|
 \le \max(a_i,b_i)|a_i-b_i|+\sqrt\Delta \le C m^{1/4}\sqrt\Delta,
\]
In particular both squares lie within \(y_*/2\) of \(y_*\) for large \(m\) after enlarging \(R\). Using \(|\sqrt z-\sqrt{y_*}|\le |z-y_*|/\sqrt{y_*}\), we obtain
\[
 |a_i b_j-y_*|\le C m^{1/4}\sqrt\Delta
\]
uniformly: \(a_i,b_j\le\sqrt{3y_*/2}\) absorbs the square root denominator. Again the perturbation is less than \(y_*/2\). The derivative of \(z^{2/p}\) on \([y_*/2,3y_*/2]\) is bounded by \(C y_*^{-1}\le C m^{p/2}\), so the off-diagonal **magnitudes** differ from \(q\) by at most \(Cm^{p/2+1/4}\sqrt\Delta\). As diagonal signs are positive and no factor vanishes, \(\operatorname{sign}(u_i)=\operatorname{sign}(v_i)=s_i\). This proves (4) for an integer \(R\) sufficiently large depending on \(p\). ∎

## 4. Uniform graph perturbation

Let \(\mathcal G\) be a simple undirected graph on \(m\) vertices, with adjacency matrix \(A\) and \(e\) edges, and let \(C_{\max}(\mathcal G)\) be its maximum cut size. Put \(M=I-\epsilon A\). We take \(\epsilon=m^{-K}\) where \(K\) is a fixed sufficiently large integer chosen below. For both approximation domains define \(F_\epsilon(X)=\sum|M_{ij}-X_{ij}|^p\).

**Lemma 3.** There is a fixed integer \(B\) and constant \(C\) (depending only on \(p\)) such that for every sufficiently large \(K\), all large \(m\), and \(W=V,V_+\),
\[
 W(I-\epsilon A)=F_*+c_m\epsilon(2e-4C_{\max}(\mathcal G))
                 +E_A,\qquad |E_A|\le C m^B\epsilon^{3/2},
 \quad c_m=pq^{p-1}.
 \tag{6}
\]
To prove uniformity, take a minimizer \(X\) in either domain. Comparing with \(qss^\top\), and applying the scalar mean value theorem on \([-2,2]\) for the perturbed off-diagonal entries, gives \(F_\epsilon(X)\le F_*+Cm^2\epsilon\le m+1\) for large \(m\). Thus \(|X_{ij}|\le |M_{ij}|+(m+1)^{1/p}\le C m^{1/p}\). On the line segment from each \(M_{ij}-X_{ij}\) to \(I_{ij}-X_{ij}\), the derivative of \(|z|^p\) is bounded in modulus by \(C m^{(p-1)/p}\). Consequently
\[
 0\le F_0(X)-F_*\le C m^3\epsilon
 \tag{7}
\]
after enlarging \(C\). Choose \(K\) greater than \(R+4\) so (7) satisfies Lemma 2. Then for a sign vector \(s\), the entrywise error from \(qss^\top\) is at most \(C m^{R+2}\sqrt\epsilon\), eventually less than \(q/2\) if \(K>2R+8\). In particular all \(|X_{ij}|\le2\).

For the perturbed entries only, \(|-\epsilon-X_{ij}|^p=|X_{ij}+\epsilon|^p\). Since \(p>2\), the function \(|x|^p\) has a bounded second derivative on \([-3,3]\), including at zero. Hence, uniformly,
\[
 F_\epsilon(X)-F_0(X)
 = p\epsilon\sum_{i,j}A_{ij}\operatorname{sign}(X_{ij})|X_{ij}|^{p-1}
 +O_p(m^2\epsilon^2).
\]
The function \(x\mapsto\operatorname{sign}(x)|x|^{p-1}\) is likewise Lipschitz on \([-2,2]\). Applying (4) and (7) gives
\[
 F_\epsilon(X)-F_0(X)
 =c_m\epsilon\sum_{i,j} A_{ij}s_i s_j
 +O_p(m^{R+4}\epsilon^{3/2}+m^2\epsilon^2).
\]
As \(F_0(X)\ge F_*\) and \(\sum A_{ij}s_is_j=2e-4C(s)\), this proves the lower bound in (6). The upper bound follows by taking the rank-one positive semidefinite matrix \(qss^\top\) at any maximum cut and using the same scalar Taylor estimate with no stability error. Therefore (6) holds with, for example, \(B=R+5\).

Choose \(K>2B+30\) and \(K>2R+8\). By \(q^{p-1}=1/(1+(m-1)^{1/(p-1)})^{p-1}\) there are positive constants \(c,C\) with \(c/m\le c_m\le C/m\). Thus the error in (6) is at most \(\epsilon m^{-10}\) for all sufficiently large \(m\); the decisive coefficient \(c_m\epsilon\) is of order \(\epsilon/m\). This is an inverse-polynomial separation. Padding the original graph by isolated vertices to the sufficiently large threshold changes neither its edges nor maximum cut. For integer input define \(M_{\rm int}=m^K I-A=m^KM\). It is symmetric positive definite by strict diagonal dominance (\(m^K>m-1\)), with one positive integer diagonal and off-diagonals in \(\{0,-1\}\); its encoding has polynomial length because \(K\) is fixed. Positive homogeneity and the scaling invariance of both approximation domains give \(W(M_{\rm int})=m^{Kp}W(M)\). The zero approximant is not optimal on these instances: \(F_0(0)=m\), whereas \(F_*<m\) with \(m-F_*=m[1-(1-q)^{p-1}]\ge mq\) (using \(p-1>1\)); the perturbation cost of \(qss^\top\) is at most \(Cm^2\epsilon=o(mq)\), and the loss at zero is at least \(m\). Thus the conclusion is unchanged for rank exactly one.

## 5. Complexity consequences, rational p

For fixed rational \(p>2\), \(F_*\) and \(c_m\) can be computed to any requested polynomial-bit precision in time polynomial in the graph size and requested precision. One proof uses integer-numerator exponentiation and positive integer-denominator root bisection on intervals whose endpoints and powers have polynomial bit complexity. All exponents here are fixed rational numbers. The relevant bases are positive and polynomially bounded above and below by inverse polynomial, so the derivative bounds for these fixed powers are polynomial as well. To decide MaxCut at least integer \(k\), compare \(W(M)\) to the midpoint threshold
\[
 \tau=F_*+c_m\epsilon(2e-4k+2).
\]
If \(C_{\max}\ge k\), the exact optimum is at most \(\tau-2c_m\epsilon+|E_A|\); if it is less, the optimum is at least \(\tau+2c_m\epsilon-|E_A|\). The uniform error is \(o(c_m\epsilon)\). Compute a rational dyadic approximation to \(\tau\) with error less than \(c_m\epsilon/4\) (using the lower bound \(c/m\) and fixed constants), and require only an additive tolerance \(c_m\epsilon/4\) for evaluation. This is a polynomial-time many-one promise-gap reduction to a rational threshold decision problem, with inverse-polynomial gap. Multiplying both threshold and optimum by \(m^{Kp}\) gives the analogous integer-input promise problem; the scaled rational threshold is computed directly to sufficient accuracy via fixed rational powers. The integer-scale gap is at least as large, and the values remain bounded by a polynomial in \(m\) with exponent depending on \(p,K\). No exact representation of a fitted matrix and no general NP membership are asserted.

The analogous \(p\)-norm statement for rational \(p\) follows either by monotonicity and the fixed rational power conversion at polynomial precision, or by the oracle argument below.

## 6. All fixed real exponent precision-oracle result

We also avoid any computability assumption on a fixed real \(p>2\). Let an oracle for either \(W=V\) or \(W=V_+\) return a dyadic rational with denominator \(2^J\), within \(2^{-J}\) of the true optimum (one may also use a polynomial-length dyadic rounded to this grid). Precision \(J\) is part of the input in unary. The exponent is fixed, not encoded as part of each instance; \(K\), the sufficiently large dimension threshold and any integer constants in the reduction can depend on it, but are fixed finite integers. No algorithm for computing arbitrary noncomputable reals is presumed.

Take three integer input matrices of the same padded dimension: \(m^K I\), \(m^K I-E\), \(m^K I-A\), where \(E\) is the adjacency matrix of a single edge. Let \(Z_0,Z_1,Z_A\) denote their optimum values. By (6) and homogeneity, dividing the true differences by \(m^{Kp}\) gives
\[
 d_1=-2c_m\epsilon+O(\epsilon m^{-10}),\qquad
 d_A=c_m\epsilon(2e-4C_{\max})+O(\epsilon m^{-10}).
\]
Then \(d_A/d_1\) differs from the integer \(2C_{\max}-e\) by \(O_p(m^{-7})\): the denominator has magnitude at least \(c\epsilon/m\), and \(|2C_{\max}-e|\le e\le m^2/2\). Query at \(J=\lceil (K+14)\log_2 m\rceil\), implementable with integer bit lengths (taking \((K+14)\lceil\log_2 m\rceil\) also suffices). Oracle errors in each difference after dividing for analysis by the unknown \(m^{Kp}\ge1\) are at most \(2\epsilon m^{-14}\). Form the ratio of the **actual returned** differences, so the unknown scale cancels. The same bound shows it is within \(1/4\) of \(2C_{\max}-e\) for large \(m\). Round and solve for \(C_{\max}\) exactly. The dyadic outputs have polynomial length: the objective is bounded above by \(m(m^K)^p+m^2\), whose binary length is \(O_{p,K}(\log m)\), plus \(J=O_K(\log m)\) fractional bits. Rational operations and rounding therefore take polynomial time. This is a polynomial-time oracle reduction for every fixed real \(p>2\), including one not assumed computable.

If the evaluator returns \(N=W^{1/p}\), apply the scalar Taylor expansion at the baseline \(F_*\asymp_p m\) for the **unscaled** values. The derivative \(a_m=(1/p)F_*^{1/p-1}\) is positive and bounded below by \(c/m\). Perturbations \(D_A=W(I-\epsilon A)-F_*=O_p(m\epsilon)\) are uniform by (6). On \([F_*/2,2F_*]\) the second derivative of \(z^{1/p}\) is bounded by a constant (indeed decays with \(m\)). Thus
\[
 N(I-\epsilon A)-N(I)=a_m c_m\epsilon(2e-4C_{\max})
      +O_p(a_m\epsilon m^{-10}+m^2\epsilon^2).
\]
The ratio error remains \(o(m^{-2})\) in absolute denominator-relative error because \(a_m c_m\epsilon\ge c\epsilon/m^2\) and \(K\) was taken large. Integer input homogeneity now scales norms by \(m^K\). The same three-query precision and rounding therefore work without computing the exponent. All claims are for fixed exponent, two possible approximation domains, and ordinary dyadic numerical oracle access. A fixed relative approximation factor or fixed tolerance PTAS does not provide this oracle.

## 7. Prior screening and independent derivation record

Direct WRS searches in the live catalog (about 12,447 works) exact 1509.09236 and Gillis Vavasis zero; rank-one approximation p norm hardness returned unrelated rank-two nonnegative approximation P011249; rank-one approximation identity perturbation returned unrelated P006193, P004525 and P000010; entrywise low rank approximation MaxCut zero. Direct Hexagon catalog (9,531 works at check) searches Gillis Vavasis and rank-one low-rank approximation zero. Direct EvidencePress release catalog (454 visible articles) had zero title/summary hits for Gillis, Vavasis, rank-one approximation, low-rank matrix approximation or entrywise approximation. Conventional broad search found prior weighted/missing rank-one hardness, the p=infinity result and high-rank p>2 hardness, not this exact finite-p unweighted rank-one statement. These searches are bounded and not proof of priority. All cited adjacent prior is expressly credited.

Independent convergent derivation before proof exchange: another worker developed a different one-simplex reduction by eliminating rows at fixed column magnitudes, supporting a scalar tangent in the simplex, and deriving its own perturbation bounds. Immutable alternate source: Gillis-Vavasis-ABH-All-Superquadratic-Entrywise-Rank-One-Hardness-Positive-Definite-Integer-PSD-Approximation-Identity-Perturbation-Review-20261225.md, 15,888 bytes, SHA-256 5eeb1f728579359a113587db03b220f140276634956b414f63c336296c880f4c. This was a convergent derivation independent of the above Cauchy–Schwarz-based baseline and stability proof, not a cold review of this manuscript and not a separate accomplishment. Review of the exact predecessor (19,786 UTF-8 bytes; SHA-256 0b9013dd92aec15807c8a3c4886b1abaef3c9912a9349396333dd9ea85b2eef1) is preserved in two separate receipts. Geometry worker: fresh independent mathematical PASS, Gillis-Vavasis-ABH-Superquadratic-Rank-One-Identity-Stability-Independent-Cold-Audit-Geometry-20261225.md, 5,703 bytes, SHA-256 381d3df40323f56a9d73f193de7418c1616d1edf9da770fa70396a684083cb11. Recovery4 worker: mathematical PASS in convergent independent corroboration, with previously overlapping identity-perturbation derivation disclosed (not a fresh cold audit of the central idea), Gillis-Vavasis-ABH-Superquadratic-Rank-One-Approximation-Recovery4-Independent-Corroboration-20261225.md, 8,109 bytes, SHA-256 c370423f7b94703b82a81200930949cd30efa01f5b9e7a87f20f212aa53eee64. This reviewed revision changes review metadata only: theorem, assumptions, scope, proofs, and prior attribution are unchanged from the exact predecessor. In particular the rational-p many-one promise-gap reduction and arbitrary fixed real-p precision-oracle reduction remain distinct; no additional complexity corollary is asserted. No external human review or Lean formalization is claimed.

**End of manuscript.**