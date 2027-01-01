# Every fixed power of the random hyperplane projection product: a sharp trace-dominance phase

## 1. Main statement

Let \(v_1,v_2,\ldots\) be iid uniform real unit vectors in dimension \(n\), let \(A_0=I\), and put \(A_i=(I-v_i v_i^T)A_{i-1}\). Fix \(t>0\), and set \(A=A_{\lfloor nt\rfloor}\). For a fixed positive integer \(s\), write
\[
 p_{n,s}(t)=\Pr\{\operatorname{tr}(A^s)<\|A^s\|_F^2\}.
\]

**Theorem.** For every fixed \(t>0\),
\[
 \lim_{n\to\infty}p_{n,s}(t)=
 \begin{cases}\tfrac12,&s=1,\\0,&s\ge2,\end{cases}               \tag{1}
\]
where in the second line \(s\) is any fixed integer. More strongly, for each fixed \(t>0\) and integer \(s\ge2\), there exists a positive deterministic \(c_{t,s}\) such that, with probability tending to one,
\[
                 \operatorname{tr}(A^s)-\|A^s\|_F^2
                                \ge c_{t,s} n .               \tag{2}
\]
In addition the second-power gap has an exact normalized limit
\[
 \frac{\operatorname{tr}(A^2)-\|A^2\|_F^2}{n}
       \longrightarrow t e^{-3t}(e^t-1-t)
                  \quad\text{in probability}.                \tag{3}
\]

The \(s=1\) statement is explicitly imported from the companion joint functional central limit theorem [1]; the contribution here is the entire fixed-\(s\ge2\) phase and the order-\(n\) strict gap. At \(t=1\), this settles exactly the fixed-power interpretation of Bulatov's January 5, 2025 question [2]. Combined with [3] it also gives the iterated large-power limit with the opposite order of limits. We make no uniform claim for powers \(s=s_n\to\infty\) as \(n\to\infty\), and no assertion of a deterministic pointwise upper inequality. The lower inequality was already noted by N. Johnston in [2] to be the elementary Cauchy–Schwarz inequality.

A key distinction is that \(\|A^s\|_F^2=\operatorname{tr}(A^s(A^T)^s)\) is not the alternating trace \(\operatorname{tr}((AA^T)^s)\). The latter has global moment formulas in Beenakker [4], proved in the simultaneous matrix scaling by Lee [5], and the ordinary trace moments have formulas in adjacent source discussion [6]. We explicitly credit these global formulas. They do not provide the strict comparison of the former nonalternating trace in (2). Our mechanism computes the first strict nonalternating gap, then uses exterior-power log-majorization and Schatten Hölder to propagate it to every fixed integer power.

## 2. The two pure trace moment limits coincide

We include a short proof of the convergence needed here, with the known common formula, rather than making an empirical moment assumption. Put \(B_i=A_iA_i^T\). Both \(A_i,B_i\) have operator norm at most 1. If \(P=I-vv^T\) is the next independent projection, then \(A'=PA,\ B'=PBP\). Because \(P^2=P\) and trace is cyclic,
\[
 \operatorname{tr}((B')^j)=\operatorname{tr}((PB)^j)
                         \quad(j\ge1).                       \tag{4}
\]
The identical recurrence structure holds for \(\operatorname{tr}((A')^j)=\operatorname{tr}((PA)^j)\).

For any real \(n\times n\) contraction \(C\), deterministic conditional on the past, let \(b_j(C)=\operatorname{tr}(C^j)/n\). Expand the \(j\) projection slots of
\(\operatorname{tr}((PC)^j)\) as \(P=I-vv^T\). A nonempty subset of \(k\) selected slots, in cyclic order, leaves \(k\) positive segment lengths \(\ell_1,\ldots,\ell_k\) of \(C\)-powers, with sum \(j\). Its exact term before sign is
\[
               \prod_{a=1}^k(v^TC^{\ell_a}v).
\]
This follows by multiplying the rank-one factors \(v v^T\) and taking the trace around the cycle. Its sign is \((-1)^k\). The empty subset contributes \(\operatorname{tr}C^j\).

For fixed \(j\), each of the remaining quadratic forms has absolute value at most 1, conditional mean \(b_{\ell_a}(C)\), and conditional variance at most \(2/(n+2)\), by the sphere second moment (4),(5) in [1], applied to its symmetric part. Telescoping a product of numbers in \([-1,1]\) shows that the conditional expectation of the product differs from \(\prod_a b_{\ell_a}(C)\) by at most \(k\sqrt{2/(n+2)}\): insert the mean one factor at a time and take absolute expectations by Cauchy–Schwarz. This does not claim independence of forms using the same \(v\).

For clarity, the sum over cyclic subsets can be expressed by rooted cuts. A subset of \(k\) identified selected slots has \(k\) choices of starting selected slot. Conversely a starting slot (one of \(j\)) and an ordered composition \(\ell_1+\cdots+\ell_k=j,\ \ell_a\ge1\), uniquely determine the rooted set via cyclic successive lengths. The product is unchanged under cyclic rotation, so exact summation of the leading terms gives
\[
 \mathbb E[b_j(PC)-b_j(C)\mid C]
  =\frac{1}{n}F_j(b_1(C),\ldots,b_j(C))+O_j(n^{-3/2}),          \tag{5}
\]
where
\[
 F_j(b)=
  \sum_{k=1}^j(-1)^k\frac{j}{k}
         \sum_{\substack{\ell_1+\cdots+\ell_k=j\\\ell_a\ge1}}
                       \prod_{a=1}^k b_{\ell_a}.              \tag{6}
\]
The errors in (5) are uniform over all contractions. Also each pathwise normalized one-step difference is bounded by \((2^j-1)/n\), by the same exact finite expansion.

Fix a maximum moment order \(J\) and finite time horizon \(T\). For either \(C=A_i\) or \(C=B_i\), (4),(5) are identical leading conditional drift on the vector of its first \(J\) normalized traces. Center the one-step increments; their conditional variances have sum \(O_{J,T}(1/n)\) through step \(\lfloor nT\rfloor\). Doob's inequality bounds the maximum of their partial sums by \(o_{\Pr}(1)\). The sum of deterministic conditional drift errors in (5) is \(O_{J,T}(n^{-1/2})\). On the compact coordinate cube \([-1,1]^J\) the drift vector is Lipschitz, being polynomial, and the initial vector is all ones in both cases. Therefore the discrete Gronwall argument of [1, §2] yields uniform-in-probability convergence on the fixed horizon to the common solution of the triangular ordinary differential system
\[
 f_j'(t)=F_j(f_1,\ldots,f_j),\qquad f_j(0)=1.                   \tag{7}
\]
Existence and uniqueness on finite time intervals are immediate by induction in \(j\): the \(k=1\) term is \(-j f_j\), and for \(k\ge2\) all segment lengths are below \(j\), so each equation is inhomogeneous linear once earlier moments have been solved. To apply the Lipschitz estimate along the deterministic solution, take any compact cube containing both its finite-horizon continuous trajectory and the normalized random coordinates. The same discrete estimate then proves the desired convergence on the entire horizon.

Thus for every fixed \(j\ge1,\ t>0\),
\[
 \frac{\operatorname{tr}(A_{\lfloor nt\rfloor}^j)}n
  \longrightarrow f_j(t),\qquad
 \frac{\operatorname{tr}(B_{\lfloor nt\rfloor}^j)}n
  \longrightarrow f_j(t).                                     \tag{8}
\]
The common number satisfies \(e^{-jt}\le f_j(t)\le1\), by Jensen on the spectrum of the positive contraction \(B_i\), and the first-moment limit \(f_1(t)=e^{-t}\). In particular it is strictly positive, although the matrices \(A_i\) need not have positive real eigenvalues.

### 2.1. Explicit common formula (credited antecedent)

For optional clarity the moment system gives the known explicit formula
\[
 f_j(t)=e^{-jt}\sum_{b=0}^{j-1}
                         \frac{j-b}{j}\frac{(jt)^b}{b!},
 \qquad f_j(1)=\frac{j^j e^{-j}}{j!}.                          \tag{9}
\]
This formula agrees with [4–6]; it is not a new global density claim. One formal-series derivation is short. Write \(U(t,z)=1+\sum_{j\ge1} f_j(t)z^j\). Equations (6)–(7) say \(\partial_t U=-z\,\partial_z\log U\), with \(U(0,z)=(1-z)^{-1}\). Let \(x=z e^{-t}e^{tx}\) be the unique formal implicit solution with zero constant term. The series \(U=(1-x)^{-1}\) has the required initial condition and satisfies the equation: implicit differentiation gives \(x_t=-x(1-x)/(1-tx)\), \(z x_z=x/(1-tx)\). Formal series uniqueness follows from the triangular coefficient ODE (7). Lagrange inversion then gives
\[
 [z^j](1-x)^{-1}
   =\frac{e^{-jt}}j[x^{j-1}]\frac{e^{jt x}}{(1-x)^2},
\]
which is (9). At \(t=1\), the sum telescopes, or rewrite as \(j^{-1}\sum_{b=0}^{j-1}(j-b)j^b/b!\) to get \(j^{j-1}/(j-1)!\).

## 3. Exact first nonalternating squared-norm gap

We now compute the statistic actually needed for the strict upper trace bound. Set
\[
 h_i=\frac1n\operatorname{tr}(A_i^2(A_i^T)^2)
                              =\frac1n\|A_i^2\|_F^2.
\]
Write \(A=A_i,\ B=AA^T\), \(P=I-vv^T\). By cyclicity and \(P^2=P\),
\[
 \operatorname{tr}(A'^2(A'^T)^2)
   =\operatorname{tr}(P A P A A^T P A^T P)
   =\operatorname{tr}(P A P B P A^T).
\]
There are exactly three projection slots. The cyclic segments between them are \(A,B,A^T\). The three single cuts all have trace loss with conditional mean \(h_i\) before division by \(n\). The three double cuts give respectively
\[
  (v^TAv)(v^TBA^Tv),\quad
  (v^TBv)(v^TA^TAv),\quad
  (v^TA^Tv)(v^TABv).
\]
The triple cut is \(-(v^TAv)(v^TBv)(v^TA^Tv)\). Thus, using the same conditional product estimate as before, with the bounded normalized traces
\(p_i=\operatorname{tr}A_i/n,\ q_i=\operatorname{tr}B_i/n,\ u_i=\operatorname{tr}(A_iB_i)/n\),
\[
 \mathbb E[h_{i+1}-h_i\mid\mathcal F_i]
   =\frac{-3h_i+2p_i u_i+q_i^2-p_i^2q_i}{n}+O(n^{-3/2}).
                                                                    \tag{10}
\]
In particular \(\operatorname{tr}(BA^T)=\operatorname{tr}(AB)\) by symmetry of \(B\) and transpose/invariance of trace, and \(\operatorname{tr}(A^TA)=\operatorname{tr}B\). Each quadratic form is a real scalar regardless of matrix symmetry.

The five-coordinate trace argument proved in [1, §§2–3] gives, uniformly on fixed horizons,
\[
 p_i,q_i\to e^{-t},\qquad u_i\to (1+t)e^{-2t}
 \quad (t=i/n)
\]
in probability; this mixed third moment calculation is also elementary: \(\operatorname{tr}(A'B')=\operatorname{tr}(P A P B)\), whose two-slot drift is \((-2u_i+p_iq_i)/n+O(n^{-2})\). It follows by the same bounded-increment martingale and Gronwall argument used for (7) that \(h_i\) converges uniformly in probability to the solution
\[
 h'=-3h+e^{-2t}+(1+2t)e^{-3t},\quad h(0)=1,                  \tag{11}
\]
because \(2p_i u_i+q_i^2-p_i^2q_i\to 2(1+t)e^{-3t}+e^{-2t}-e^{-3t}\).
Integration gives exactly
\[
 h(t)=e^{-3t}(e^t+t+t^2).                                      \tag{13}
\]
In particular the strict gap is
\[
 f_2(t)-h(t)
 =(1+t)e^{-2t}-e^{-3t}(e^t+t+t^2)
 =t e^{-3t}(e^t-1-t)>0\quad(t>0).                            \tag{14}
\]
The positivity is strict because \(e^t>1+t\). Equations (8), (13) and (14) prove (3).

## 4. Strict total gap propagates through every larger fixed power

Here we prove the needed majorization estimate explicitly. For a real matrix \(A\) of operator norm at most one put
\[
 a_j=\sigma_j(A^2)^2,\qquad b_j=\sigma_j(A)^4,
\]
both arrays in decreasing order and in \([0,1]\). For each \(k\le n\), exterior powers and the submultiplicativity of the operator norm give
\[
 \prod_{j=1}^k \sigma_j(A^2)
      =\|\wedge^k(A^2)\|=\|(\wedge^k A)^2\|
      \le \|\wedge^k A\|^2
      =\prod_{j=1}^k\sigma_j(A)^2.
\]
The equalities for exterior powers follow from the singular value decomposition (the singular values of the induced exterior action are all \(k\)-fold products). Thus \(\prod_{j\le k}a_j\le\prod_{j\le k}b_j\), or, interpreting \(\log0=-\infty\), a weak prefix-sum inequality for their logarithms. For any real threshold \(u\), sortedness yields
\[
 \sum_j(\log a_j-u)_+=\max_{k\ge0}\sum_{j\le k}(\log a_j-u)
       \le\max_{k\ge0}\sum_{j\le k}(\log b_j-u)
       =\sum_j(\log b_j-u)_+.
\]
A prefix that contains a zero contributes \(-\infty\), and the empty prefix contributes zero, so this formula remains meaningful for rank deficiency.

For any \(x>0\) and any \(r\ge0\), the identity
\[
 (r-x)_+=x(\log r-\log x)_+
       +\int_{\log x}^{\infty}e^u(\log r-u)_+\,du
\]
holds (with both sides zero at \(r=0\)); it follows by direct integration on \(r>x\). Applying the preceding log-prefix inequality gives
\[
                 \sum_j(a_j-x)_+\le\sum_j(b_j-x)_+             \tag{15}
\]
for all \(x>0\), and by continuity for \(x=0\). This proves the required ordinary weak majorization in positive-part form, including zero singular values, without needing strictly positive determinants.

Let \(\Delta=\sum_j b_j-\sum_j a_j\). If \(\Delta\ge c n\) for some \(0<c\le1\), then for all \(x\in[0,c/2]\),
\[
 \sum_j(b_j-x)_+-\sum_j(a_j-x)_+\ge cn-nx\ge cn/2,
\]
since each \(b_j\) can decrease by at most \(x\), and each \(a_j\) does not increase. For \(r>1\), applying (15) and the exact integral identity
\[
 y^r=r(r-1)\int_0^1 x^{r-2}(y-x)_+\,dx\qquad(0\le y\le1)
\]
gives
\[
 \sum_j b_j^r-\sum_j a_j^r\ge r(c/2)^r n.                     \tag{16}
\]
For \(r=1\) the gap is at least \(cn\) directly. Thus for every fixed \(r\ge1\) there is a strictly positive uniform normalized gap on this event.

For our random \(A=A_{\lfloor nt\rfloor}\), \(\sum b_j=\operatorname{tr}B^2\), \(\sum a_j=\|A^2\|_F^2\). Hence by (8), (13)–(14) we may fix \(c>0\) depending on \(t\) such that \(\Delta\ge cn\) with probability tending to one. Now for any fixed integer \(s\ge2\) set \(r=s/2\). We obtain a positive \(d=d_{t,s}\) such that, with probability tending to one,
\[
   \operatorname{tr}|A^2|^s/n
           \ \le\operatorname{tr}|A|^{2s}/n-d                \tag{17}
\]
where \(|C|=(C^TC)^{1/2}\). Here \(\operatorname{tr}|A|^{2s}=\operatorname{tr}B^s\). Write \(b=\operatorname{tr}B^s/n\) and \(a=\operatorname{tr}|A^2|^s/n\) for this paragraph.

For \(s=2\), (17) already is the desired strict gap relative to \(\operatorname{tr}B^2\). For \(s>2\), apply ordinary Schatten Hölder to \(A^s=A^2 A\cdots A\) with one norm exponent \(s\) and \(s-2\) norm exponents \(2s\), since \(1/s+(s-2)/(2s)=1/2\). Squaring yields
\[
 \frac{\|A^s\|_F^2}{n}
 \le a^{2/s} b^{(s-2)/s}.
\]
On (17) we have \(0\le a\le b-d\), \(d\le b\le1\). For \(p=2/s\in(0,1]\), concavity of \(y^p\) gives \((1-x)^p\le1-px\) for \(0\le x\le1\). Thus the right side is at most \(b(1-d/b)^p\le b-p d\). This bound also holds when \(s=2\) with \(p=1\). Consequently with probability tending to one,
\[
   \operatorname{tr}B^s-\|A^s\|_F^2\ge (2d/s)n .              \tag{18}
\]
By (8) the difference \(\operatorname{tr}(A^s)/n-\operatorname{tr}B^s/n\) converges to zero in probability. Combining with (18) proves (2) with \(c_{t,s}=d/s\), and hence \(p_{n,s}(t)\to0\) for all fixed \(s\ge2\). The first phase in (1) is imported from [1]. Equation (14) also identifies the exact normalized gap for \(s=2\). This concludes the proof.

## References

[1] Companion, *The trace and squared Frobenius norm of a random projection product: exact joint Gaussian fluctuations and half-probability failure*, 2027. Imported exact power-one limiting probability and mixed low-order trace law; [immutable source](https://github.com/blakestone-x/math/blob/538e590e79310721a56b9e812a8cdb4d129b4590/Random-Matrix-Theory/BulatovXu-RandomProjectionProducts-ExactJointTraceFrobeniusFunctionalCLT-HalfFailure-20270101/paper.pdf).

[2] Y. Bulatov, *Trace inequality involving random projections*, MathOverflow, January 5, 2025, https://mathoverflow.net/questions/485413/trace-inequality-involving-random-projections . The question explicitly compares \(\operatorname{tr}(A^s)\) with \(\|A^s\|_F^2\). N. Johnston's lower-inequality comment is credited. The adjacent December 29, 2024 second-moment answer of X. Xu at https://math.stackexchange.com/questions/5015734/why-is-the-trace-of-this-matrix-equal-to-the-squared-frobenius-norm/5017119 derives several exact scalar trace recursions and pure second-moment limits; these are antecedents.

[3] Companion, *Random hyperplane projection products have asymptotically real leading spectra: the hard-edge limit*, 2027, [immutable source](https://github.com/blakestone-x/math/blob/79d7f3b5c76bbebbad78d37da36e31093af6c80b/Random-Matrix-Theory/Bulatov-RamirezRider-RandomProjectionProducts-ExactRealDominantEdge-HardEdgeUniversality-20270101/paper.pdf). Distinct iterated large-power then dimension trace limit, signed spectral law.

[4] C. W. J. Beenakker, *Entropy and singular-value moments of products of truncated random unitary matrices*, https://arxiv.org/abs/2501.11085 , 2025, Sections II.B, IV, V. Fixed-order global singular moments and critical density; pertains to the alternating positive trace, not its nonalternating counterpart in the target inequality.

[5] J. H. Lee, *Double-Scaling Limits for Monitored Haar Products*, https://arxiv.org/abs/2607.05693v3 , 2026, Theorems 4 and 18, rigorous global empirical squared-singular law, including the real projection model. The normalized common formula is explicitly credited.

[6] Y. Bulatov, *Spectrum of the product of random hyperplane projections for isotropic directions*, MathOverflow, July 21, 2024, https://mathoverflow.net/questions/475439/spectrum-of-prod-id-lefti-x-ix-it-right-for-isotropic-x-i . Actual answer and discussion include the explicit ordinary-trace moment formula (9). It is repeated here only to identify the common law and not claimed as novel.


[7] C. W. J. Beenakker, answer dated December 27, 2024 to Bulatov's separate [question on ordinary and singular trace moments](https://mathoverflow.net/questions/484873/why-is-operatornametrap-approx-sum-i-sigma-i2p-for-this-random-matr), explicitly gives the matching leading recursions for ordinary and alternating moments. We credit those common recursions and their formula; the new result is the strict nonalternating Frobenius gap and its propagation to every fixed power.

## Review and prior-scope receipt

Independent cold mathematical reviews by three separate research agents reconstructed the complete argument, including the exact cyclic cut multiplicities, three-slot mixed trace expansion, strict log-majorization gap and Schatten interpolation. An exact integer-arithmetic diagnostic independently checked the three-slot expansion in 64 cases; this is supplementary, not a premise of the proof. Current primary-source checks include the direct MathOverflow question and the adjacent Beenakker/Xu answers, along with recent rigorous global empirical laws. The source and broad exact aliases were screened against WRS (14,045 records), AIRR (5,264 records) and the own repository snapshot 959c24faa93e297088cbd266c52a02c5987d80af; only the distinguishable projection eigenvalue companion appeared. The subsequently published power-one companion is explicitly imported in [1]. The search found no matching fixed-power nonalternating strict-gap theorem. No claim is made about powers depending on dimension.