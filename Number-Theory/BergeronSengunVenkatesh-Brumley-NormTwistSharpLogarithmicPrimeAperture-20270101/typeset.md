# Sharp logarithmic prime aperture for resolving automorphic norm twists

Blake Stone — January 1, 2027. Conditional companion to the BSV–Brumley prime-only sparse trace frame.

## 1. Problem and statement

The centered prime frame theorem in the companion note requires distinct centered unitary cuspidals. Its uniform pairwise discrimination cannot hold for arbitrarily close imaginary norm twists on a fixed set of primes. Here we allow noncentered representations and identify the necessary and sufficient order of the logarithmic prime aperture for uniform stable separation of their norm frequencies, with a quantitative arithmetic error. The argument uses the actual family 389 source wave formula and classical separated-frequency Fourier estimates. It is a conditional arithmetic sampling theorem, not a first general Ingham theorem or a practical receiver design.

Fix a number field \(F\), rank bound \(n\), conductor bound \(Q\ge2\), and a finite catalogue of pairwise distinct unitary cuspidal representations \(\pi_i\), \(1\le i\le R\), of ranks at most \(n\) and analytic conductors at most \(Q\). Uniquely write
\[
 \pi_i=\sigma_i\otimes|\det|^{-it_i},\qquad t_i\in\mathbb R,
\]
with \(\sigma_i\) centered (trivial central character on positive common scalars at infinity). The sign of \(t_i\) is chosen so that at a prime unramified for \(\sigma_i\) the normalized standard Satake trace of \(\pi_i\) is \(q^{it_i}\) times that of \(\sigma_i\), \(q=N\mathfrak p\). Use the same individually masked first coefficients \(a_i(\mathfrak p)\) as the centered prime-frame note: standard normalized trace when unramified and zero when ramified. A norm twist preserves the ramified set. Thus
\[
 a_i(\mathfrak p)=q^{it_i}a_{\sigma_i}(\mathfrak p)
\]
at all primes, including the masked ones. The reported temperedness gives \(|a_i|\le n\).

The geometric and analytic inputs are OpenAI family 389, [Paper IV](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/IV/paper.pdf), Theorems 1.1 and 2.3, the signed wave (2.4), local power bounds and gamma list in §§2.2–2.3, and [Paper VIII](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VIII/paper.pdf), Theorems 1.1–1.3, especially norm twists corresponding exactly to multiplication of the compact parameter by a pure-time character. Brumley's standard pair conductor Eq. (8), [primary author PDF](https://webusers.imj-prg.fr/~farrell.brumley/Research_files/EffMult1.pdf), applies to the actual, possibly noncentered inputs. Distinct centered representations give distinct irreducible compact types by the reported global correspondence.

Fix a real nonnegative \(g\in C_c^\infty((0,1))\) with \(\int_0^1 g(v)\,dv=1\). Define its Fourier transform on the logarithmic coordinate by
\[
 \widehat g(u)=\int_0^1g(v)e^{iuv}\,dv .
\]
Let \(X\ge2\) and \(L\ge1\). We use nonnegative prime weights
\[
 w_{\mathfrak p}=\frac{\log q}{Lq}g\!\left(\frac{\log(q/X)}{L}\right),
 \qquad X<q<Xe^L ,
\]
zero outside. Define \(T_{X,L}\) with output coordinate \(\sqrt{w_{\mathfrak p}}\sum_i c_i a_i(\mathfrak p)\).

**Theorem 1 (arithmetic Fourier Gram matrix).** Conditional on the reported source inputs, uniformly in \(i,j,R,X,L,Q\) with the fixed \(F,n,g\),
\[
 \sum_{\mathfrak p}w_{\mathfrak p}a_i(\mathfrak p)\overline{a_j(\mathfrak p)}
 =1_{\{\sigma_i\simeq\sigma_j\}}
    e^{i(t_i-t_j)\log X}\widehat g(L(t_i-t_j))
     +O_{F,n,g}\!\left(\frac{\log(3Q)}{L\sqrt X}\right). \tag{1}
\]
Also \(W=\sum w_{\mathfrak p}=1+O_{F,g}((L\sqrt X)^{-1})\). This identifies the exact limiting cross-correlation of close norm twists and gives a uniform arithmetic remainder over the whole catalogue. In contrast to centered pairwise multiplicity-one, equivalent compact types with different time frequencies have a nontrivial Fourier kernel.

**Theorem 2 (uniform sparse discrimination).** Suppose within every centered class, the distinct \(t_i\)'s are \(\Delta\)-separated, where \(\Delta>0\) is fixed for that catalogue (no separation between different centered classes is required). Let \(0<\epsilon<1\), \(1\le k\le R\). If
\[
 L\Delta\ge C_g\epsilon^{-1/2},\qquad
 X\ge\max\!\left(2,C_{F,n,g}\frac{k^2\log^2(3Q)}{\epsilon^2 L^2}\right),
 \tag{2}
\]
where the constants may be enlarged, then simultaneously on every \(k\)-sparse coefficient vector,
\[
 (1-\epsilon)\|c\|_2^2\le\|T_{X,L}c\|_2^2
 \le(1+\epsilon)\|c\|_2^2. \tag{3}
\]
Thus the prime range has logarithmic width \(L=O_g(\max(1,\epsilon^{-1/2}/\Delta))\), independent of catalogue size and the number of frequencies in each centered class. The lower endpoint is an explicit conductor/sparsity bound (the upper endpoint can be exponentially larger when \(\Delta\) is small).

Conversely let the catalogue contain two norm twists of the same centered representation separated by \(\Delta\). For any normalized weights on primes in a logarithmic aperture of width \(L\), the least singular value on those two columns is at most \(n\Delta L/\sqrt2\). More precisely for total nonnegative weight \(W\) it is at most \(n\Delta L\sqrt{W/2}\). Therefore a positive uniform lower singular bound cannot persist as \(L\Delta\to0\). In the sense of necessary/sufficient order for fixed target accuracy and bounded rank, the aperture requirement is sharp. No claim is made that the specific dependence on \(\epsilon\), sparsity, or conductor in (2) is optimal.

The same weighted random sampling argument as in the centered note then gives, under (2) with smaller arithmetic and aperture errors, a finite sampled catalogue matrix using \(O(n^4 k^2\epsilon^{-2}\log(R/\delta))\) independent primes from the normalized weight distribution, preserving \(k\)-sparse near-isometry with probability \(1-\delta\). As before one obtains stable comparison of two sparse mixtures and explicit error bounds for known weight erasures.

## 2. Proof of the uniform logarithmic-interval Gram formula

For the pair use the unitary coefficient \(V_{ij}=P_{\pi_i}^{\vee}\otimes P_{\pi_j}\) of source Paper IV, writing \(P_\pi\) for the direct parameter of a cuspidal in VIII Theorem 1.2. The source's local matching identifies its \(L\)-function with \(L(s,\pi_i\times\widetilde{\pi_j})\). Set
\[
 u=t_i-t_j,\quad d_{ij}=1_{\{\sigma_i\simeq\sigma_j\}}.
\]
On the compact group, Schur's lemma says the pair has the trivial type with multiplicity exactly \(d_{ij}\). On time, the pair acts by the single scalar \(e^{iux}\) relative to the centered tensor, by the sign convention just chosen. Thus the pair completion has the two possible simple poles at \(iu,1+iu\) exactly when \(d_{ij}=1\); all its zeros lie on the critical line by the reported IV Theorem 1.1.

We verify that the zero-count bound used in the centered theorem remains uniform in the twists. Let \(\Lambda_{ij}(s)\) be the completed pair, and set
\[
 \Xi(s)=[(s-iu)(s-1-iu)]^{d_{ij}}\Lambda_{ij}(s).
\]
This is entire of order at most one, with zero multiset \(1/2+i\gamma\), counting multiplicity, by the reported divisor. The factor clearing the possible poles is invariant under \(s\mapsto1-\overline s\) followed by complex conjugation: there are two negative signs canceling. The source dual functional equation and conjugate Euler/gamma factors give \(\Xi(1/2+z)=\varepsilon\overline{\Xi(1/2-\bar z)}\), \(|\varepsilon|=1\). The same canonical product reasoning as in the parent frame proof therefore shows
\[
 \operatorname{Re}\frac{\Xi'}{\Xi}(2)
 =\sum_{\gamma}\frac{3/2}{(3/2)^2+\gamma^2}.
\]
The logarithmic derivative of the pole-clearing polynomial at 2 is bounded uniformly in \(u\), because the real parts of \(2-iu,1-iu\) are positive and bounded away from zero. The ordinary Euler logarithmic derivative at \(2\) is uniformly bounded by the source's uniform \(|b_{\mathfrak p}(V_{ij},m)|\le n^2\). The gamma shifts have nonnegative real parts (IV §2.3), so their logarithmic derivatives at 2 are controlled by the logarithms of their modulus, by Stirling. Together with the conductor derivative this is \(O_{F,n}(\log(3{\cal C}_{ij}))\), where \({\cal C}_{ij}\) is the analytic pair conductor. Brumley's Eq. (8), applied to the full twisted conductors, bounds \(\log(3{\cal C}_{ij})\ll_{F,n}\log(3Q)\). We have proved, uniformly including arbitrary possible norm twists satisfying the conductor bound,
\[
 \sum_\gamma(1+\gamma^2)^{-1}\ll_{F,n}\log(3Q). \tag{4}
\]

Now apply the exact positive-time wave formula (IV Theorem 2.3) to
\[
 f_{X,L}(x)=\frac{e^{-x/2}}L
        g\!\left(\frac{x-\log X}{L}\right).
\]
It is smooth compactly supported in \((\log X,\log X+L)\subset(0,\infty)\). Its pairing with the Dirac atom \(q^{-m/2}\delta_{m\log q}\) is precisely \(L^{-1}q^{-m}g((m\log q-\log X)/L)\). Moreover
\[
 \|f_{X,L}\|_1+\|f''_{X,L}\|_1\ll_g (L\sqrt X)^{-1}.
\]
Indeed the derivatives of the argument of \(g\) bring factors \(L^{-1}\le1\), and \(\int_{\log X}^{\infty}e^{-x/2}dx=2X^{-1/2}\). Integration by parts twice in the Fourier transform therefore gives \(|\widehat f_{X,L}(\gamma)|\ll_g(L\sqrt X)^{-1}(1+\gamma^2)^{-1}\).

The two even wave terms have exactly the following contributions:
\[
 \begin{split}
 d_{ij}\int e^{x/2+iux}f_{X,L}(x)\,dx
 &=d_{ij}e^{iu\log X}\widehat g(Lu),\\
 \left|d_{ij}\int e^{-x/2+iux}f_{X,L}(x)\,dx\right|
 &\ll_g(L X)^{-1}.
 \end{split}
\]
The zero-frequency contribution in the signed wave is bounded in absolute value by \(O_{F,n,g}(\log(3Q)/(L\sqrt X))\) using (4). The archimedean density (IV equation (2.8)) has absolute value at most \(D_0e^{-x/2}/(1-e^{-2x})\) with \(D_0=[F:\mathbb Q]n^2\) and nonnegative real parts of the gamma shifts; its pairing with this \(f_{X,L}\) has absolute value \(O_{F,n,g}((L X)^{-1})\). The exact positive-time formula therefore reads
\[
 \frac1L\sum_{\mathfrak p,m\ge1}\frac{\log q}{q^m}
 b_{\mathfrak p}(V_{ij},m)
 g\!\left(\frac{m\log q-\log X}{L}\right)
 =
 d_{ij}e^{iu\log X}\widehat g(Lu)
 +O_{F,n,g}\!\left(\frac{\log(3Q)}{L\sqrt X}\right). \tag{5}
\]

To remove higher prime powers uniformly even when \(L\) is very large, use \(|b_{\mathfrak p}(V,m)|\le n^2\) and split all powers with \(q^m\ge X\) into dyadic blocks \([2^\ell X,2^{\ell+1}X]\). In each block the Chebyshev estimate from the parent proof yields
\(\sum_{m\ge2,q^m\le2^{\ell+1}X}\log q\ll_F (2^\ell X)^{1/2}\).
Divide by the lower value \(2^\ell X\) of \(q^m\) and sum the convergent geometric series. The total absolute higher-power term in (5) is \(O_{F,n,g}((L\sqrt X)^{-1})\), independent of the upper aperture endpoint. The prime term at jointly unramified primes equals \(a_i\overline{a_j}\) by local pair matching. At primes ramified for either individual representation the discrepancy is bounded by \(O(n^2)\) per prime, and the sum of their \(\log q\)'s is \(O(\log(3Q))\) from the finite conductors. Since \(q\ge X\), the weighted discrepancy is \(O_{F,n,g}(\log(3Q)/(LX))\). Combining with (5) proves (1). Applying exactly this argument to the trivial GL(1) coefficient of fixed conductor gives the assertion about \(W\).

## 3. Separation and sparse stability

We use the conjugate-transpose convention for the Gram matrix if desired; conjugating the displayed kernel does not change any norm bounds. The main term in (1) has diagonal one. Its off-diagonal entries vanish between distinct centered classes. Within a single class, homogeneous frequency separation implies that for any fixed row the \(j\)-th greater or lesser time difference, when present, has absolute value at least \(j\Delta\). Smoothness of \(g\) gives a fixed bound \(|\widehat g(v)|\le C_g'(1+v^2)^{-1}\) by integration by parts. Hence each row's sum of absolute off-diagonal main terms is at most
\[
 2C_g'\sum_{j\ge1}\frac1{1+(Lj\Delta)^2}
 \le C_g''(L\Delta)^{-2}. \tag{6}
\]
The main matrix is Hermitian; for each finite block its off-diagonal operator norm is bounded by its maximal absolute row sum (or by the elementary inequality \(2|c_i c_j|\le |c_i|^2+|c_j|^2\)). Thus (6) bounds the main Gram error from identity uniformly, even if a centered class contains very many frequencies. This is just classical separated Fourier sum conditioning; we claim no new generic harmonic-analysis bound.

The arithmetic error in (1) is uniformly bounded entrywise by \(C\log(3Q)/(L\sqrt X)\). On each \(k\)-sparse vector its quadratic form therefore has modulus at most \(C k\log(3Q)/(L\sqrt X)\|c\|_2^2\). The two conditions in (2) make the main and arithmetic errors each at most \(\epsilon/2\), proving (3). For the order-of-magnitude assertion one can choose the smallest \(L\ge1\) satisfying the first bound, which is \(O_g(\max(1,\epsilon^{-1/2}/\Delta))\). No assertion of a uniform prime cutoff independent of the frequency separation is made.

For necessity consider any two twists of one centered \(\sigma\) with \(t_2-t_1=\Delta\), and any nonnegative prime weights supported on \([X,Xe^L]\), with sum \(W\). Since their masked ramification sets coincide,
\[
 a_2(\mathfrak p)=q^{i\Delta}a_1(\mathfrak p).
\]
The unit coefficient vector \((1,-e^{-i\Delta\log X})/\sqrt2\) has squared measurement norm
\[
 \frac12\sum_{\mathfrak p} w_{\mathfrak p}|a_1(\mathfrak p)|^2
       |1-e^{i\Delta(\log q-\log X)}|^2
 \le \frac{n^2 W}2\,\Delta^2L^2.
\]
Here \(|1-e^{iv}|\le|v|\), \(|a_1|\le n\). This supplies the claimed upper bound on the least singular value, including normalized weights \(W=1\). Under our own weights \(W\) remains bounded by the previous estimate. Thus a uniform positive lower bound needs an aperture of order at least \(1/\Delta\); the sufficient aperture in (2) has the same order for any fixed conditioning target. This elementary obstruction is independent of GRH except insofar as the uniform trace bound is supplied.

## 4. Sample compression and noise robustness

Normalize the weight law by \(W\). Equation (1) and its trivial-coefficient version imply that its population Gram matrix has the same sparse conditioning as (3) after using sufficiently small errors in (2). For \(m\) independent samples the covariance entry is the mean of bounded complex variables \(\overline{a_i}a_j\) of modulus at most \(n^2\). Hoeffding's inequality for real and imaginary parts and a union bound over \(R^2\) entries give
\[
 \Pr\left(\max_{i,j}|G^{\rm sample}_{ij}-G^{\rm pop}_{ij}|>\epsilon/(4k)\right)
 \le 4R^2\exp(-c m\epsilon^2/(n^4k^2)).
\]
Together with the \(k\)-sparse quadratic-form estimate this proves the stated sample count. Erasing any primes of total weight at most \(\eta\) removes squared norm at most \(n^2k\eta\|c\|_2^2\) on a \(k\)-sparse vector. Two \(k\)-sparse vectors can therefore be compared via the \(2k\)-sparse version of (3) with the two error residuals and this erasure loss, exactly as in the parent theorem. We make no new claim about optimal random compressed-sensing sample counts.

## 5. Related works and exact scope

The companion centered result cites the primary historical BSV 2016 Lemma 6.12 (all-ideal matrix rank) and Brumley 2006 (classical GRH conditional logarithmic-squared exact pairwise multiplicity-one, explicitly centered normalization; conductor Eq. (8)). The present companion addresses the norm-twist obstruction to that centered frame. It is not an assertion of a new general theory of exponential frame conditioning. Classical separated-frequency estimates are associated with Ingham's inequalities and elementary Fourier decay as in (6).

A current adjacent antecedent is Brice Pouly, *When do global twists detect local Gowers norms?*, Hexagon 2612.02749v1 (December 2026), [actual manuscript](https://hexagonmath.org/pdf/2612.02749v1), §16.1, equation (16.1): from a Dirichlet-GRH pretentious-distance estimate, sufficiently close Dirichlet twists force equality of the primitive characters and \(|t-t'|\log z\ll1\). That is an antecedent for logarithmic prime frequency discrimination in a different pretentious norm. The present result concerns uniform bounded-rank automorphic sparse trace frames, a smooth logarithmic aperture beginning at \(X\), explicit all-catalogue pair Gram formula with conductor remainder, and matching aperture obstruction and stability; it does not claim first observation of log-prime resolution.

No actual arithmetic observations or physical measurement apparatus are asserted. All source-dependent spectral and reciprocity statements are used as reported inputs; the finite-data quantitative consequences are proved separately. The bound in log-aperture width is an order-of-magnitude necessary/sufficient statement at fixed conditioning, not an assertion of optimal arithmetic prime count or optimal Fourier-window constant.
