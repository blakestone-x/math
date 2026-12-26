# Critical-small unbalanced Pólya urns: all-moment Gaussian convergence at the exact logarithmic scale

Independently internally audited companion to *All-moment Gaussian convergence for strictly small irreducible unbalanced Pólya urns*, 26 December 2026. This completes the entire small (including critical) irreducible regime under all-finite-moment replacements and the tenability assumptions of the main manuscript. It is one research program, not a separate named-problem count. No external verification or priority claim.

## 1. Statement

Use the generalized finite urn model and notation of the main manuscript: positive activities \(a_i\), deterministic nonzero initial \(X_0\ge0\), fixed fresh replacement laws \(\xi_i\) with all positive moments finite and nonnegative off-diagonal coordinates, process tenable forever; irreducible Metzler intensity matrix \(A\) with positive Perron eigenvalue \(\lambda\), and positive left and right eigenvectors \(w,v\) normalized by \(a'v=w'v=1\). Now suppose
\[
\max_{\mu\in\operatorname{spec} A,\ \mu\ne\lambda}\Re\mu=\lambda/2.
\]
Let d be the largest Jordan block size minus one among eigenvalues with real part \(\lambda/2\). Let \(C_n\) count draws and set
\[
\begin{split}
\nu&=D_av,\quad Y_n=X_n-\lambda n v,\quad
\mathcal Y_n=(Y_n,C_n-n\nu),\\
M&=A-\lambda v a',\qquad
\mathcal M=\begin{pmatrix}M&0\\D_a-\nu a'&0\end{pmatrix},\qquad
D=\mathcal M/\lambda-I/2,\\
\mathcal B&=\operatorname{Cov}((\xi_I,e_I)),\quad \mathbb P(I=i)=\nu_i.
\end{split}
\]
For the complexification of D, let \(P_\tau\) be the spectral projection onto its generalized eigenspace of eigenvalue \(i\tau\), for each real \(\tau\) with \(i\tau\in\operatorname{spec}D\). Define \(L_\tau=(D-i\tau I)^dP_\tau\) (zero if that eigenvalue's Jordan degree is less than d). Ordinary transpose, not complex conjugate, is used below; matrices from conjugate frequencies are conjugates of each other.

**Theorem.** Write \(r_n=\sqrt{n(\log n)^{2d+1}}\) for n≥2. For every real \(p>0\),
\[
\|\mathcal Y_n\|_{L^p}=O_p(r_n),\qquad
r_n^{-1}\mathcal Y_n\Rightarrow\mathcal N(0,\mathcal\Sigma_c),
\]
with convergence of all positive absolute moments and mixed polynomial moments, where
\[
\mathcal\Sigma_c=
\frac{1}{(2d+1)(d!)^2}
\sum_{\tau:\,i\tau\in\operatorname{spec}D}
     L_\tau\mathcal B L_{-\tau}'.
\tag{1}
\]
In particular the centered mean is \(o(r_n)\), and the joint covariance divided by \(r_n^2\) converges to (1). The upper-left block gives the composition covariance. Degenerate covariance is allowed. This matches the known critical-small distributional normalization; the additional assertion is all-moment convergence without balance or expectation balance.

## 2. Crude near-critical moments by projective bootstrap

The main proof's estimates for Perron mass \(s_n=w'X_n\), total activity \(T_n=a'X_n\), projective residual \(R_n=(I-vw')X_n/s_n\), and the probability estimates for \(s_n<cn\) or \(T_n>Cn\) use only the positive Perron eigenvalue and irreducibility, not the strict-small spectral gap. Retain those estimates, equations (4)–(5) of the main proof. The projective drift and conditional Taylor bound in main (7)–(8) likewise apply with any \(\gamma<\lambda-\max_{\mu\ne\lambda}\Re\mu=\lambda/2\), \(\gamma>0\), in the Lyapunov quadratic norm obtained there. A first crude induction with \(0<\delta<\min(1,2\gamma/C)\) again gives \(\|R_n\|_p=O_p(n^{-\delta/2})\) in every finite Lp; in particular \(T_n=\lambda n+O_{L^p}(n^{1-\delta/2})\), and \(T_n>(1+\varepsilon)\lambda n\) has arbitrarily polynomially small probability, for every fixed \(\varepsilon>0\). These are exactly the first bootstrap steps (9)–(13) of the main proof.

At criticality we cannot choose the improved coefficient \(2\gamma/((1+\varepsilon)\lambda)>1\). However it can be made arbitrarily close to 1 from below, taking \(\gamma\uparrow\lambda/2\) and then \(\varepsilon\downarrow0\). Thus for each fixed \(\eta\in(0,1/4)\), choose \(\gamma,\varepsilon\) with that coefficient strictly greater than \(1-2\eta\). Repeat the same moment induction (9) with exponent \(\delta'=1-2\eta\) and the improved coefficient. This gives
\[
\|R_n\|_p=O_{p,\eta}(n^{-1/2+\eta})
\quad\text{for every finite }p>0.
\]
Exactly the same mass decomposition and Hölder argument as in main §3 then imply
\[
\|X_n-\lambda nv\|_p+\|T_n-\lambda n\|_p=O_{p,\eta}(n^{1/2+\eta}).\tag{2}
\]
For draw counts, the conditional drift of \(\Delta C-\nu\) is \((D_a-\nu a')Y_n/T_n\). On \(T_n\ge c'n\) its norm in Lp is \(O_{p,\eta}(n^{-1/2+\eta})\) by (2), and on the complement its contribution is arbitrarily polynomially small by boundedness of the drift and main (5). Summing and adding the count martingale yields
\(\|C_n-n\nu\|_p=O_{p,\eta}(n^{1/2+\eta})\).
All assertions for p<1 follow from a higher exponent.

## 3. Linearized error and deterministic critical products

The exact martingale decomposition main (15)–(17) still holds:
\[
\mathcal Y_{n+1}=\left(I+\frac{\mathcal M}{\lambda n}\right)\mathcal Y_n
+\mathcal D_{n+1}+\mathcal E_n,\qquad
\mathcal E_n=\mathcal M\mathcal Y_n(1/T_n-1/(\lambda n)).
\tag{3}
\]
The joint martingale differences have uniformly bounded moments of every finite order, and their conditional covariance \(\mathcal B_n\) converges to \(\mathcal B\) in L1 by (2) and the lower-mass estimate, just as in main (16). The same denominator error argument now yields
\[
\|\mathcal E_n\|_p=O_{p,\eta}(n^{-1+2\eta}),\tag{4}
\]
because on \(T_n\ge c'n\) the error is bounded pointwise by \(C\|Y_n\||T_n-\lambda n|/n^2\), and on the complement the true drift is bounded and the deterministic-denominator term has uniformly bounded higher Lp norms by (2). No inverse moments are needed.

The critical Jordan degrees of \(\mathcal M/\lambda\) coincide with those of \(A/\lambda\). Indeed M induces A on the quotient by the span of v, and acts as zero on v; the removed eigenvalue of A is the Perron eigenvalue, which is simple. The count enlargement is block triangular with a zero diagonal block. At any nonzero eigenvalue, quotient/projection onto the upper block induces an isomorphism of generalized eigenspaces with the same Jordan structure: the kernel lies in the added zero-eigenvalue block, and the two generalized eigenspaces have equal dimension by the factored characteristic polynomial. Thus eigenvalues of real part \(1/2\) and their Jordan blocks are unchanged. All other eigenvalues of \(\mathcal M/\lambda\) have real part strictly smaller than 1/2.

For n≥j≥1 define \(P(n,j)=\prod_{k=j}^{n-1}(I+\mathcal M/(\lambda k))\) as in main. Jordan exponential bounds give
\[
\|e^{u\mathcal M/\lambda}\|\le C e^{u/2}(1+u)^d \quad(u\ge0).
\]
For j≥J fixed sufficiently large the commuting logarithm expansion now gives
\[
P(n,j)=e^{(\mathcal M/\lambda)\log(n/j)} e^{E_{n,j}},
\quad \|E_{n,j}\|\le C/j
\quad(n\ge j\ge J),
\tag{5}
\]
where all matrices commute. This follows by summing the second-order logarithm remainders and harmonic-sum error as in main §4. The finite earlier factors are harmless. Consequently
\[
\begin{split}
\|P(n,j)\|&\le C(n/j)^{1/2}(1+\log(n/j))^d\quad(j\ge1),\\
\|P(n,j)-e^{(\mathcal M/\lambda)\log(n/j)}\|
&\le \frac Cj(n/j)^{1/2}(1+\log(n/j))^d\quad(j\ge J).
\end{split}\tag{6}
\]

Iterate (3) from n=1. Initial term \(P(n,1)\mathcal Y_1\) has Lp norm \(O_p(\sqrt n(1+\log n)^d)=o(r_n)\). By (4)–(6), the total accumulated error has Lp norm at most
\[
C_{p,\eta}\sqrt n(1+\log n)^d
\sum_{k=1}^\infty (k+1)^{-1/2} k^{-1+2\eta}
=O_{p,\eta}(\sqrt n(1+\log n)^d)=o(r_n),
\]
because \(\eta<1/4\). Hence, for each p≥1, it remains to analyze the deterministic-product martingale sum
\[
W_n=r_n^{-1}\sum_{k=1}^{n-1}P(n,k+1)\mathcal D_{k+1}.
\tag{7}
\]
By (6),
\[
\sum_{k=1}^{n-1}\|P(n,k+1)\|^2\le
Cn\sum_{j=2}^{n}j^{-1}(1+\log(n/j))^{2d}
=O(n(1+\log n)^{2d+1})=O(r_n^2).
\tag{8}
\]
The middle estimate follows, for example, by bounding the decreasing summand by its integral plus one endpoint term. The same martingale square-function inequality as in the main paper, applied to the deterministic matrix coefficients, shows \(\sup_n\|W_n\|_p<\infty\) for every p≥2. Together with the initial and error terms this proves the claimed optimal moment bound for \(\mathcal Y_n\) for every p>0.

## 4. Exact covariance and martingale Lindeberg condition

For the martingale sum (7) the conditional covariance is
\[
V_n=r_n^{-2}\sum_{k=1}^{n-1}P(n,k+1)\mathcal B_kP(n,k+1)'.
\]
The deterministic weights in (8) are summably bounded after renormalization. Moreover for each fixed finite set of k the total normalized weight is O(1/\(\log n\)), by (6). Since \(\mathcal B_k\to\mathcal B\) in L1 and their norms are uniformly bounded, replacing all \(\mathcal B_k\) by \(\mathcal B\) changes V_n by o(1) in L1: discard a fixed finite prefix, then bound the remainder by the supremum of L1 errors over the tail times the bounded total weight, and let the prefix length increase.

Next replace \(P(n,j)\) by \(Q(n,j)=e^{(\mathcal M/\lambda)\log(n/j)}\). For \(j<J\) both matrices' normalized squared weight is O(1/\(\log n\)). For \(j\ge J\), (6) and \(\|\mathcal B\|\) bounded give
\[
\|P(n,j)\mathcal BP(n,j)'-Q(n,j)\mathcal BQ(n,j)'\|
\le Cn\,j^{-2}(1+\log(n/j))^{2d}.
\]
Dividing by \(r_n^2\) and summing gives O(1/\(\log n\)) since \(\sum j^{-2}<\infty\). The conditional covariance thus has the same limit as the deterministic quantity
\[
\frac1{(\log n)^{2d+1}}\sum_{j=2}^{n}\frac1j
  e^{D\log(n/j)}\mathcal B e^{D'\log(n/j)}.
\tag{9}
\]
Here the factor \(n/j\) from the pair of scalar \(e^{u/2}\) factors was canceled against n in \(r_n^2\).

The sum differs by o(1) from
\[
\frac1{(\log n)^{2d+1}}
\int_1^n \frac1x e^{D\log(n/x)}\mathcal B e^{D'\log(n/x)}dx
=\frac1{L^{2d+1}}\int_0^L e^{uD}\mathcal B e^{uD'}du,\quad L=\log n.
\tag{10}
\]
Indeed \(\|e^{uD}\|\le C(1+u)^d\) for u≥0 because D has stable and imaginary-axis eigenvalues only. The derivative in x of the unnormalized summand's continuous version has norm at most \(Cx^{-2}(1+\log(n/x))^{2d}\) by the chain rule and the same exponential norm bound. The sum/integral discrepancy is at most the integral of this derivative norm plus one endpoint term, bounded by \(C(1+\log n)^{2d}\); dividing gives o(1).

Write the complex spectral expansion in the critical generalized eigenspaces:
\[
e^{uD}=
\sum_\tau e^{i\tau u}\sum_{j=0}^{d_\tau}
 \frac{u^j}{j!}(D-i\tau I)^jP_\tau + S(u),
\]
where \(d_\tau\le d\), and the remaining stable contribution S(u) is exponentially decreasing up to a fixed polynomial in u. In (10) terms with S(u) in either factor are negligible after division by \(L^{2d+1}\). Terms of total polynomial power less than 2d are also negligible. At highest degree 2d only the j=d part in each factor survives, with coefficient matrices \(L_\tau,L_\eta\). For \(\tau+\eta\ne0\), integration by parts gives \(\int_0^L u^{2d}e^{i(\tau+\eta)u}du=O((1+L)^{2d})\), including d=0. For \(\tau+\eta=0\) the integral equals \(L^{2d+1}/(2d+1)\). Inserting the two factors \(1/d!\) now proves (1). Since it is a limit of real positive semidefinite covariance matrices, (1) is real symmetric positive semidefinite as required. There are no unproved nonoscillation assumptions.

Finally (6) gives
\[
\max_{1\le k<n}\frac{\|P(n,k+1)\|}{r_n}\le C/\sqrt{\log n}\longrightarrow0.
\]
Together with the bounded sum of squared normalized coefficients (8) and bounded conditional (2+δ)-moments of \(\mathcal D_{k+1}\), this proves the conditional Lindeberg condition exactly as in main §4. Conditional covariances converge in L1 to (1), as just shown. The standard multivariate martingale CLT yields the asserted critical Gaussian limit for (7), and (3)–(4) transfer it to \(\mathcal Y_n/r_n\). Optimal moment bounds at arbitrarily high powers already proved imply uniform integrability for every fixed positive power and every polynomial, so all moments converge, including mean and covariance. This completes the proof.

## 5. Exact scope and prior

The distributional critical-small normal limit for generalized urns is classical: Janson (2004), *Functional limit theorems for multitype branching processes and generalized Pólya urns*, https://doi.org/10.1016/j.spa.2003.12.002 , Theorem 3.21 gives the joint composition and counts CLT at precisely this logarithmic normalization. The result above supplies all-moment convergence without balance. Small balanced all-moment results of Janson–Pouyanne arXiv:1606.07022, Janson arXiv:1602.06203 Problem 1.2 and arXiv:2505.14198, Desmarais arXiv:2603.17804 for expectation-balanced extensions, and known nonbalanced diagonal triangular counterexamples remain credited exactly as in the main paper.

The combined strict/critical manuscripts address every irreducible small finite urn with positive activities and all-finite-moment replacement laws under the precise tenability and positive-Perron conditions. The linked large companion addresses the same irreducible all-finite-moment setting; the combined small results do not resolve the unrestricted problem for reducible urns or finite-second-moment-only replacements. In particular, the result is not claimed as a full answer to every interpretation of Janson's Problem 1.2. Conventional source and prior screening is as in the main manuscript; external priority remains provisional.
