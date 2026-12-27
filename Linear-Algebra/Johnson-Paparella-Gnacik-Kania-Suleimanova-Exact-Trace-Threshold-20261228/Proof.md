# Every even-order normalized Suleĭmanova spectrum is symmetrically doubly stochastic; exact trace-only threshold in every dimension

Three independent mathematical and source audits passed. The stronger exact result supersedes our earlier uniform 1/3 approach using a real Fourier basis, orthogonal two-block split and classical Schur–Horn theorem. External peer review and priority remain provisional.

## 1. Main theorem and scope

For n>=2 define the dimension-specific universal trace threshold Delta_n as the smallest delta>=0 such that every real list (1,−a_1,...,−a_{n−1}) with all a_i>=0 and trace 1−S>=delta (S=sum_i a_i) is the spectrum of a real symmetric entrywise nonnegative doubly stochastic n×n matrix.

The exact answer is
  Delta_n=0 for n even,
  Delta_n=1/n for n odd (n>=3).
For n=1 the sole list (1) is realized, so Delta_1=0.

In particular every even-order normalized Suleĭmanova spectrum, including trace zero, is realizable; no Hadamard-order hypothesis. Odd-order sufficient trace>=1/n is sharp as a uniform trace-only criterion. Some odd-order lists of smaller trace may be realizable, and this is not their individual characterization. The dimension-independent sharp threshold is sup Delta_n=1/3. If the spectrum has trace strictly greater than Delta_n, our constructions yield entrywise positive A. No general SDIEP solution for lists having two or more positive eigenvalues, no fixed orthogonal coherence bound.

## 2. Primary source and exact prior

C. R. Johnson and P. Paparella, Perron spectratopes and the real nonnegative inverse eigenvalue problem, LAA493 (2016) 281–300, https://arxiv.org/pdf/1508.07400, **Problem 6.2 asks about every normalized Suleĭmanova list, not specifically trace zero**, and attributes that question to C. R. Johnson, C. Marijuán and M. Pisonero, 2015 personal communication (reference [14], PDF lines1362–1363). Theorem 6.3 realizes normalized spectra in every Hadamard order with symmetric doubly stochastic matrices; Corollary 6.5 gives trisymmetry in powers of two and Corollary 6.6 yields zero-padding to a Hadamard order. **Problem 6.8 separately asks the trace-zero variant** (PDF pp18 lines1314–1316). They themselves show the negative n=3 trace-zero obstruction for even nonsymmetric doubly stochastic matrices, and n=2,4 positive via Hadamard. Nader–Mourad–Bretto–Abbas (2019) later explicitly gives negative odd-order result for normalized spectra, credited. Our theorem gives affirmative complete even-order classification of both Problems 6.2 and 6.8, with symmetry and unchanged dimension; it does not claim first answer to their unqualified yes/no questions. Our all-order sharp **symmetric** trace thresholds (0 even, 1/n odd) answer Gnacik–Kania 2020 Problem1. Sarkhoni–Kermani–Rivaz 2025 rank-one odd obstruction is credited.

M. Gnacik and T. Kania, Inverse problems for symmetric doubly stochastic matrices whose Suleĭmanova spectra are bounded below by 1/2, LAA 592 (2020) 175–187, arXiv:1909.01291v3 https://arxiv.org/pdf/1909.01291, Definition 1 (source strict trace>δ) and Problem 1 p4 literally asks the uniform trace threshold. Their δ=1/2 sufficiency uses the real orthogonal Fourier basis. The newer T. Kania, Dimension-dependent bounds for the SDIEP via phase optimisation and Paley-type constructions, arXiv:2509.24079v1 https://arxiv.org/pdf/2509.24079 §6 p13 (lines1457–1484), records that its dimension-dependent phase method gives no uniform delta<1/2, and asks a stronger question whether a fixed orthogonal basis can have coherence uniformly <2. We do not claim to resolve this stronger question: the matrix construction here depends on the spectral weights, specifically Schur–Horn completion. We resolve the intrinsic realization question with exact dimension thresholds.

The lower bound for every odd order is entirely prior: Mohadese Raeisi Sarkhoni, Hossein Momenaee Kermani and Azim Rivaz, Symmetric doubly stochastic inverse eigenvalue problem for odd sizes, LAA 708 (2025) 594–607, https://doi.org/10.1016/j.laa.2024.12.020, direct publisher abstract https://www.sciencedirect.com/science/article/abs/pii/S0024379524004920 lines 47–51, states exactly that (1,0,...,0,−a) is impossible for odd n when a>(n−1)/n and realizable at equality. Their other sufficient conditions are not being claimed new. Full paper paywalled in this check; exact lower bound is visible. The broad older normalized-Suleimanova inverse problem and Hadamard-order positive cases are credited.

Classical Schur–Horn theorem (Schur 1923; Horn, Doubly stochastic matrices and the diagonal of a rotation matrix, Amer. J. Math. 76 (1954), 620–630) is mandatory prior: a real diagonal vector is realized by an orthogonal conjugate of real diagonal eigenvalues iff it is majorized by those eigenvalues. All matrix decompositions and finite Fourier orthogonality are standard; the contribution is the exact even-order all-spectrum balance and its odd-order extension. Current conventional queries about even normalized Suleimanova spectra, Schur–Horn, all even orders and trace thresholds found the primary sources above, not the exact complete even-order result. Prior search is limited and provisional.

## 3. Auxiliary majorization lemma

Let b_1>=...>=b_m be any real numbers, m>=2, μ=(sum b_i)/m and R=b_1−b_m. Every real vector x with sum_i x_i=m μ and all |x_i−μ|<=R/m is majorized by b.

Proof: if R=0 then x=b=μ1. Assume R>0, subtract b_m and divide by R to normalize b_1=1,b_m=0. For any k=1,...,m−1, put t equal to the mean of its m−2 interior numbers (if m=2 the argument is the obvious k=1 bound; choose arbitrary t∈[0,1]). The sum of the k−1 largest interior numbers is at least (k−1)t, since they are the largest. Therefore the top-k excess over k times the mean is at least
  1+(k−1)t−(k/m)(1+(m−2)t)
   = (m−k)/m + (2k−m)t/m
   >= min(k,m−k)/m,
the last inequality by t∈[0,1]. Undoing normalization gives top-k excess of b at least R min(k,m−k)/m. For x having each deviation |x_i−μ|<=R/m and total deviation zero, any top-k sum deviation is <=kR/m and also <=(m−k)R/m by summing the negative deviations in its complement. Thus every top-k sum of x is at most the corresponding sum of b; total sums agree. This proves the lemma. No sign restriction on b or x needed; if b>=0 then majorization implies x>=0.

## 4. Fourier diagonal near-constancy lemma

For m>=2 and any real list c_1>=...>=c_{m−1}, there is real symmetric C with eigenvalues 0 on u_m=(1,...,1)/sqrt(m) and c_i on u_m^⊥ such that, writing S_C=sum_i c_i and r_C=c_1−c_{m−1} (zero for one-element list),
  |C_{jj}−S_C/m| <= r_C/m for every j.

Use the real Fourier orthonormal basis of R^m: constant u_m, sine/cosine pairs for frequencies k=1,...,floor((m−1)/2), and when m is even a Nyquist singleton (−1)^j/sqrt(m). Pair entries are sqrt(2/m) cos(2πkj/m) and sqrt(2/m) sin(2πkj/m). Orthogonality is immediate from discrete complex Fourier basis and real pairing. Assign adjacent sorted c weights to the pairs and in the even-m case assign c_{m−1} to Nyquist. For weights a>=b assigned to a pair, weighted squared row entries contribute
  (a+b)/m + (a−b) cos(4πkj/m)/m.
Thus every row's deviation from S_C/m is bounded in absolute value by (1/m) times the sum of paired differences. Because c sorted, disjoint adjacent gaps sum to at most the total telescoping gap c_1−c_{m−1}. Nyquist is flat and contributes no deviation. The constant direction eigenvalue is zero. This proves the lemma, including m=2 with no paired frequencies (exact constant diagonal). When all c_i>=0 C is PSD.

## 5. All even orders: exact constant diagonal completion

Let n=2m. For m=1, B=a_1 vv^T with v=(1,−1)/sqrt2 has B u_2=0 and diagonal S/2; done. Assume m>=2. Partition the multiset of n−1=2m−1 weights into a list c of m−1 and list b of m, choosing b to contain at least one maximum and one minimum of the whole multiset (distinct indices even if values equal). This is always possible. Then r_C=max c−min c <= R=max b−min b. Let S_C,S_D be their sums, S=S_C+S_D.

Construct PSD C as in the Fourier lemma, so C u_m=0 and |C_{jj}−S_C/m|<=R/m.

We want a real symmetric PSD D with eigenvalues b and diagonal
  x_j=S/m−C_{jj}.
The sum of these diagonal entries equals S−S_C=S_D. Also
  |x_j−S_D/m|=|S_C/m−C_{jj}|<=R/m.
The majorization lemma shows x is majorized by b. By the real Schur–Horn theorem there is real orthogonal U with D=U diag(b) U^T having exactly this diagonal. Since b>=0 it is automatically PSD; no additional sign assumption on x is needed.

Define the real orthogonal 2m×2m matrix
  T=(1/sqrt2) [ I I ; I −I ]
and set B=T diag(C,D) T^T, i.e.
  B=(1/2) [ C+D  C−D ; C−D  C+D ].
It is PSD with eigenvalues (0,c,b), and u_n=T(u_m,0)^T, so B u_n=0. Every diagonal entry of B equals (C_{jj}+D_{jj})/2=S/(2m)=S/n. Thus all eigenvalues and the desired constant diagonal are realized. This proof works for all finite even n without a Hadamard matrix or parity subcases. Crucially, T is fixed, C constructed by Fourier pairing, and D chosen for the spectral weights. It does not imply a universal fixed orthogonal basis attaining same bound.

Now A=u_n u_n^T−B has row sums1, symmetric, eigenvalues (1,−a_i). By PSD Cauchy–Schwarz, B_ij<=|B_ij|<=sqrt(B_ii B_jj)=S/n. Therefore A_ij>= (1−S)/n>=0 whenever S<=1, and positive if S<1. This gives all even orders and all possible normalized Suleimanova lists. Nonnegative trace is a necessary condition for any entrywise nonnegative realization, so 0 is exact.

## 6. All odd orders: sharp trace-only threshold

Let n=2m+1>=3, N=n−1=2m even. Sort weights, let a=a_{n−1} be smallest. By the preceding theorem's PSD construction (which itself did not require S<=1), on first N coordinates construct PSD C with eigenvalues 0,c where c are all remaining n−2 weights, kernel u_N, and every diagonal entry (S−a)/N. Embed C in R^n by adjoining zero final row and column. Add a vv^T with
  v=(1,...,1,−N)/sqrt(N n).
This v is unit, orthogonal to u_n and to the embedded u_N^⊥. Consequently B=diag(C,0)+a vv^T is PSD, B u_n=0 and its eigenvalues are the required weights plus zero. Its first N diagonal entries equal
  (S−a)/N + a/(N n) = S/N−a/n <= S/N;
its final diagonal equals a N/n <= S/n since a is minimum and N a<=S. Thus max Bdiag <= S/N. If S<=N/n, i.e. trace>=1/n, all Bdiag<=1/n, and A=u_n u_n^T−B is symmetric entrywise nonnegative doubly stochastic with the required eigenvalues by the same PSD Cauchy–Schwarz argument. Strict inequality gives positive A.

For sharpness, take a list (1,−a,0,...,0) with (n−1)/n<a<=1. Were it realized, spectral theorem and the simple eigenvalue 1 with known stochastic eigenvector would give A=u_n u_n^T−a vv^T for a real unit zero-sum v. Let t=max |v_i|. The positive and negative sums of scaled coordinates v_i/t are equal in magnitude; because each magnitude<=1, each sum is at most min(number positive, number negative)<= (n−1)/2. Hence
  1/t² = sum_i (v_i/t)^2 <= sum_i |v_i/t| <= n−1.
So t²>=1/(n−1). Some diagonal A_ii<=1/n−a/(n−1)<0, impossible. This is exactly the prior Sarkhoni–Kermani–Rivaz odd-order rank-one obstruction, rederived here. For every delta<1/n choose trace strictly between max(0,delta) and 1/n to disprove a universal sufficient threshold even under source strict trace condition. Hence Delta_n=1/n. The boundary case a=(n−1)/n is realizable also by the prior theorem, and ours covers every list at that trace.

Taking the maximum over n>=2 gives 1/3 from n=3; the original Gnacik–Kania Problem 1 is fully answered, with the stronger individual thresholds and source strict/closed distinction.

## 7. Priority and verification limitations

Repository exact IDs 1909.01291 and broad term Suleimanova previously returned no math files. New queries exact even normalized list, even-order symmetric doubly stochastic and Schur–Horn inspected current conventional results, no matching exact full even-order theorem found. Current newer Kania 2509.24079v1 §6 explicitly does not reach uniform threshold via its basis strategy. Earlier Nader 2019 abstract credits odd negative answer and only sufficient conditions; original 2016 Thm6.3 Hadamard case explicit; 2025 odd-size paper abstract exact rank-one lower, full text not accessible, so its other conditions require eventual comparison before first-priority claim. The proof is short enough for independent mathematical reconstruction; no numerical certificate or external review relied on. Current registry searches remain limited and priority provisional. No first claim for lower bound, Hadamard cases, any individual odd-spectrum classification below threshold, or general fixed basis problem.
