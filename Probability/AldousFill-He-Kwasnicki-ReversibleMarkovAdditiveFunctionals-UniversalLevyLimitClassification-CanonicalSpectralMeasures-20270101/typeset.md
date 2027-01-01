# Universal Lévy limits of standardized additive functionals of reversible finite Markov chains

## An exact spectral classification with realization by balanced signs

Blake Stone — January 1, 2027

### Abstract

Let a sequence of stationary finite reversible continuous-time Markov chains be observed for a diverging number of its relaxation times; normalize each centered additive integral by its own true asymptotic standard deviation times the square root of observation time. Without any uniform lower bound on that variance, neither Gaussian convergence nor preservation of variance is guaranteed. We characterize *every* possible subsequential limit: exactly the centered finite-variance infinitely divisible laws of variance at most one whose Lévy densities are completely monotone on each half-line (allowing zero, Gaussian and variance-loss components). The entire finite-dimensional process limit is the corresponding Lévy process. A canonical probability measure of a self-adjoint compressed reward operator determines the limit and separates Gaussian mass, the two signed exponential jump mixtures and escaped variance. The proof uses an exact Feynman–Kac Schur resolvent, a relative normalization through the centered inverse generator, and an error of order the inverse number of relaxation times in its scalar Laplace transform; no uniform bound on matrix dimension, reward amplitude or condition number is needed. Conversely every law in this class is attainable even with balanced sign observables taking only the two values \(-1,1\), by an explicit reversible multi-rare-state construction. We also give a dimension- and amplitude-free uniform Wasserstein-1 approximation with error \(O((\gamma t)^{-1/6})\) to the row's canonical Lévy law. This is an exact non-Gaussian counterpart to uniform Markov-chain normal approximation, refining the already known negative solution to Aldous–Fill Open Problem 4.30.

## 1. Statement and conventions

For each \(n\), let \(X^{(n)}\) be a stationary irreducible continuous-time Markov chain on a finite set \(E_n\) with generator \(Q_n\), reversible under its stationary law \(\pi_n\), and gap \(\gamma_n>0\), the least positive eigenvalue of \(-Q_n\). Let \(g_n:E_n\to\mathbb R\) be nonzero and centered, \(\pi_n g_n=0\); by scalar normalization we may and do assume \(\pi_n(g_n^2)=1\). Let \(t_n>0\) be the observation time and suppose
\[
s_n=\gamma_n t_n\longrightarrow\infty .
\tag{1}
\]
Put
\[
 \sigma_n^2=2\langle g_n,(-Q_n)^{-1}g_n\rangle_{\pi_n}>0,\qquad
 Z_n(r)=\frac{\int_0^{r t_n}g_n(X^{(n)}_v)\,dv}{\sigma_n\sqrt{t_n}},
 \qquad r\ge0 .
\tag{2}
\]
The inverse acts on centered functions. The variance rate \(\sigma_n^2\) in (2) equals \(\lim_{T\to\infty}T^{-1}\operatorname{Var}(\int_0^Tg_n(X_v)\,dv)\) with the chain fixed, by the spectral covariance formula. This is the same normalization as the actual question in [AF, §4.4.1, Open Problem 4.30, printed p.137]. He [H] already disproved uniform Gaussian approximation under control of only \(s_n\) and \(\|g_n\|_\infty\); our companion [S] gave the sharp minimax corrected rate with the variance scale and a particular compound-Poisson/Gaussian crossover. The theorem here is a full classification for all sequences satisfying (1), without a uniform bound on \(\|g_n\|_\infty\). The converse nevertheless uses exactly bounded, unit-variance signs.

Let \(\overline{\mathbb R}=\mathbb R\cup\{\infty\}\) be the one-point compactification of the real line (both directions at infinity correspond to the same point). For any Borel probability measure \(\mu\) on \(\overline{\mathbb R}\) define
\[
 \Psi_\mu(u)=\frac{u^2}{2}\int_{\mathbb R}\frac{1}{1-iu\ell}\,\mu(d\ell),
 \qquad u\in\mathbb R,\quad \Psi_\mu(0)=0.
\tag{3}
\]
The integral excludes the point at infinity; equivalently set the integrand to zero there for \(u\ne0\). This gives a continuous function of \(u\), since \(|\Psi_\mu(u)|\le u^2/2\). Also \(\operatorname{Re}\Psi_\mu(u)\ge0\).

**Theorem 1 (limit class, necessity and sufficiency).**

(a) Every one-time subsequential weak limit of \(Z_n(1)\) under (1) has characteristic function \(e^{-\Psi_\mu(u)}\) for a unique probability \(\mu\) on \(\overline{\mathbb R}\). On that same subsequence all finite-dimensional distributions of \((Z_n(r))_{r\ge0}\) converge to those of a Lévy process \(L_\mu\) starting at zero, with characteristic function
\[
 E e^{iu L_\mu(r)}=e^{-r\Psi_\mu(u)} .
\tag{4}
\]

(b) Conversely every probability \(\mu\) on \(\overline{\mathbb R}\) occurs, with the full finite-dimensional convergence (4), along a sequence of finite irreducible reversible stationary chains satisfying (1), even with balanced signs \(g_n\in\{-1,1\}\) and \(\|g_n\|_\infty=1\). The state-space size is finite in every row and may grow for general \(\mu\).

(c) Intrinsically, this is exactly the class of centered infinitely divisible distributions with finite variance at most one and with completely monotone Lévy density on each half-line separately. Zero Lévy measure and zero Gaussian variance are allowed. Here complete monotonicity means that on the positive axis the density is a positive mixture of decaying exponentials, and on the negative axis it is such a mixture in the reflected coordinate. This class is familiar in Lévy theory (Rogers-type characteristic exponents); the new assertion is its exact equivalence with the limits of these stationary finite reversible Markov additive functionals under normalization (2) and condition (1).

The conclusion is not a statement of uniform or \(J_1\) path convergence: the antecedent additive paths are continuous whereas some limits have jumps. The claimed process convergence is finite-dimensional at all deterministic times.

A canonical measure can be computed directly in every finite row. On \(\mathcal H_n=L^2(\pi_n)\) use complex scalars for transforms, with constant unit vector \(\mathbf 1\), and let \(P_n\) be orthogonal projection onto its orthogonal complement \(\mathcal H_n^0\). Define
\[
 A_n=-Q_n/\gamma_n,\qquad
 C_n=A_n|_{\mathcal H_n^0}\ge I,\qquad
 B_n=\operatorname{mult}\!\left(\frac{g_n}{\gamma_n\sigma_n\sqrt{t_n}}\right),
\tag{5}
\]
\[
 v_n=P_n B_n\mathbf 1=B_n\mathbf 1,\quad
 D_n=P_nB_nP_n|_{\mathcal H_n^0},\quad
 K_n=C_n^{-1/2}D_n C_n^{-1/2},\quad
 w_n=\sqrt{2s_n}\,C_n^{-1/2}v_n .
\tag{6}
\]
The vector \(w_n\) is unit by (2), and \(K_n\) is self-adjoint. Let \(\mu_n\) be its scalar spectral probability at \(w_n\), namely
\[
 \int f(\ell)\,\mu_n(d\ell)=\langle w_n,f(K_n)w_n\rangle
\tag{7}
\]
for all scalar functions on its spectrum. Regard this as a probability on the compact space \(\overline{\mathbb R}\).

**Theorem 2 (canonical spectral limit and normal criterion).** Under (1), for any probability \(\mu\) on \(\overline{\mathbb R}\) the following are equivalent:
\[
 \mu_n\Rightarrow\mu,\qquad
 Z_n(1)\Rightarrow L_\mu(1),\qquad
 Z_n\ \overset{\rm f.d.d.}{\Longrightarrow}\ L_\mu.
\tag{8}
\]
In particular the exact necessary and sufficient condition for standard Gaussian convergence along such an array is \(\mu_n\Rightarrow\delta_0\). This may hold even when the minimax variance parameter \(h_n=\gamma_n\sigma_n\sqrt{t_n}/\|g_n\|_\infty\) does not diverge; its divergence is a sufficient condition because \(\|K_n\|\le\|B_n\|=1/h_n\).

The variance of the limiting distribution is \(\mu(\mathbb R)\); the lost variance \(1-\mu(\mathbb R)\) equals \(\mu(\{\infty\})\), even though the finite-row variances of \(Z_n(1)\) tend to one. A centered Gaussian of variance \(a\in[0,1]\) corresponds exactly to \(a\delta_0+(1-a)\delta_\infty\).

## 2. Identification of the law class and its uniqueness

For \(\ell\ne0\) let \(J_\ell\) be the law of \(\ell E\), where \(E\) is exponential of mean one. Define the Lévy measure
\[
 \nu_\mu(dx)=\int_{\mathbb R\setminus\{0\}}
                  \frac{1}{2\ell^2}\,J_\ell(dx)\,\mu(d\ell),
 \qquad x\ne0,
\tag{9}
\]
and Gaussian variance \(a=\mu(\{0\})\). Because \(\int x^2J_\ell(dx)=2\ell^2\), we have
\[
 \int_{\mathbb R\setminus\{0\}} x^2\,\nu_\mu(dx)
      =\mu(\mathbb R\setminus\{0\})<\infty .
\tag{10}
\]
In particular (9) is a Lévy measure: its \(\min(1,x^2)\)-integral is finite. The centered compensation convention with linear term \(iux\) throughout is valid, as large jumps have integrable first moment and the compensated small-jump integrand is \(O(x^2)\). By the elementary identity
\[
 \frac{1}{2\ell^2}\big(E e^{iu\ell E}-1-iu\ell\big)
       =-\frac{u^2}{2(1-iu\ell)}
\]
and Fubini, the Lévy–Khintchine exponent of the centered process of Gaussian variance \(a\) and Lévy measure (9) is precisely \(-\Psi_\mu\). This proves existence of \(L_\mu\) and
\(\operatorname{Var}(L_\mu(r))=r\mu(\mathbb R)\), \(E L_\mu(r)=0\). The point \(\infty\) contributes nothing to the law.

On the positive half-line the density in (9) is
\[
 \frac{\nu_\mu(dx)}{dx}=\int_{(0,\infty)}
                  \frac{e^{-x/\ell}}{2\ell^3}\,\mu(d\ell)\quad(x>0),
\tag{11}
\]
and the negative density is its analogous reflected mixture over \(\ell<0\). Thus each is completely monotone. Conversely, consider a centered infinitely divisible law of finite variance at most one whose Lévy density on \(x>0\) is \(\int_0^\infty e^{-a x}\,m_+(da)\) and whose reflected density on \(x<0\) has the corresponding representation \(m_-\). Such representations are exactly complete monotonicity by the classical Bernstein theorem. Finite second moment implies neither measure has mass at \(a=0\) and
\[
 \int_{x>0}x^2\nu(dx)=2\int_{(0,\infty)}a^{-3}m_+(da),
\]
with the same formula on the negative half-line. Assign to \(\mu\) on positive \(\ell=1/a\) the pushforward of \(2a^{-3}m_+(da)\), on negative \(\ell=-1/a\) the pushforward of \(2a^{-3}m_-(da)\), at zero the Gaussian variance, and at infinity the remainder needed to give total probability one. By the variance bound it is nonnegative. Equations (9)–(11) recover the original Lévy triplet, with its centered drift. This proves the intrinsic class assertion.

The law determines the measure \(\mu\) uniquely. The Lévy–Khintchine triplet is unique, and uniqueness of the Bernstein representation determines the two measures \(m_+,m_-\), hence their pushforwards on nonzero finite \(\ell\). The Gaussian variance determines \(\mu(\{0\})\), and probability normalization determines the mass at infinity. Equivalently uniqueness follows from inversion of the Cauchy transform of the finite real part of \(\mu\) in (3); no separate positive and negative mass at infinity could be detected, which is why the one-point compactification is appropriate.

This parameterization itself is a standard finite-variance specialization of the completely-monotone-jump Lévy class. The new work below is the exact canonical measure (5)–(7), Markov limit theorem, and converse realization, not discovery of that Lévy class.

## 3. Uniform second moments and time regularity

For a fixed row drop the index \(n\). On the centered function space the covariance function is
\[
 c(v)=\langle g,e^{vQ}g\rangle_\pi
       =\sum_j \omega_j e^{-\gamma_j v},\qquad v\ge0,
\]
with \(\omega_j\ge0,\ \sum_j\omega_j=1,\ \gamma_j\ge\gamma\). Then \(\sigma^2=2\sum_j\omega_j/\gamma_j\). For an interval of length \(T\),
\[
 \operatorname{Var}\left(\int_0^T g(X_u)\,du\right)
 =2\sum_j\omega_j\left(\frac T{\gamma_j}
              -\frac{1-e^{-\gamma_j T}}{\gamma_j^2}\right).
\]
This is at most \(\sigma^2 T\) and at least \(\sigma^2 T-\sigma^2/\gamma\). In particular, stationarity and (2) show
\[
 E|Z_n(r)-Z_n(r')|^2\le |r-r'|,
 \qquad 1-1/s_n\le E Z_n(1)^2\le1 .
\tag{12}
\]
Each increment has mean zero. These estimates are independent of the reward amplitude and use only the relative asymptotic variance normalization. They imply tightness of all fixed-time laws and of every finite-dimensional vector, and uniform equicontinuity of the characteristic functions of \(Z_n(r)\) as functions of \(r\) on compact intervals:
\[
 \left|E e^{iu Z_n(r)}-E e^{iu Z_n(r')}\right|
        \le |u|\sqrt{|r-r'|}.
\tag{13}
\]
This equicontinuity is the precise ingredient used in the Laplace-transform argument; it is not asserted to imply path tightness in the topology of continuous functions.

## 4. The exact Schur resolvent and the canonical scalar spectral measure

Everything in this section is finite-dimensional. Fix one row, with the normalization (5)–(6), and put \(s=\gamma t\). By changing time to the gap-one chain \(Y_v=X_{v/\gamma}\), the integral defining \(Z(r)\) is the integral of \(g/(\gamma\sigma\sqrt t)\) along \(Y\) up to time \(s r\). The finite-state Feynman–Kac equation yields, for real \(u\),
\[
 F(r;u):=E e^{iu Z(r)}
       =\langle \mathbf1,e^{-sr(A-iuB)}\mathbf1\rangle_\pi .
\tag{14}
\]
It follows directly by differentiating the conditional expectations over a short initial time, with the row-generator convention on column functions. Since \(A\) is nonnegative self-adjoint and \(iuB\) skew-adjoint, the matrix exponential is a contraction in \(L^2(\pi)\); equivalently this follows by differentiating its squared norm. The Laplace integral for \(q>0\) is therefore legitimate:
\[
 \int_0^\infty e^{-q r}F(r;u)\,dr
      =\frac1s\langle\mathbf1,(q/s+A-iuB)^{-1}\mathbf1\rangle_\pi.
\tag{15}
\]
The inverse exists since the real part of the quadratic form is at least \(q/s\).

Use the orthogonal decomposition into constants and centered functions. Since \(\pi g=0\), the scalar entry of \(B\) on constants is zero, and \(A\) annihilates constants. In this decomposition the matrix in (15) is
\[
 \begin{pmatrix}
 q/s & -iu v^*\\
 -iu v & C+q/s-iu D
 \end{pmatrix},
\]
where \(v,C,D\) are those in (6) and the identity is implicit in the \(q/s\) term. The bottom-right matrix is invertible by its strictly positive real part. Eliminating its centered row and column shows that (15) is exactly
\[
 \boxed{\quad
 \int_0^\infty e^{-q r}F(r;u)\,dr=
 \frac{1}{q+s u^2\langle v,(C+q/s-iuD)^{-1}v\rangle}.
 \quad}\tag{16}
\]
For real \(u\) the sign in the denominator is positive: the two off-diagonal \(-iu\) factors have product \(-u^2\), which is subtracted in the scalar Schur complement.

The crucial normalization is
\[
 \|C^{-1/2}v\|^2=\frac{1}{\gamma^2\sigma^2t}
                      \langle g,C^{-1}g\rangle_\pi
            =\frac{\gamma\sigma^2/2}{\gamma^2\sigma^2t}
            =\frac1{2s},
\tag{17}
\]
because \(C^{-1}\) is \(\gamma(-Q)^{-1}\) on centered functions. Factor the centered resolvent precisely:
\[
 C+q/s-iuD
      = C^{1/2}\big(I+(q/s)C^{-1}-iuK\big)C^{1/2}.
\]
Since \(C\ge I\), \(K\) is self-adjoint, and \(q/s>0\), both matrices
\(I+(q/s)C^{-1}-iuK\) and \(I-iuK\) have real part bounded below by \(I\). For a finite-dimensional matrix \(M\) with \(\operatorname{Re}\langle x,Mx\rangle\ge\|x\|^2\), Cauchy–Schwarz implies \(\|Mx\|\ge\|x\|\), and hence \(\|M^{-1}\|\le1\). By the resolvent identity,
\[
 \left\|\big(I+(q/s)C^{-1}-iuK\big)^{-1}
                       -(I-iuK)^{-1}\right\|
      \le (q/s)\|C^{-1}\|\le q/s .
\tag{18}
\]
There is no factor depending on \(\|D\|,\|C\|\), dimension, or \(u\); these might be unbounded over the array. Introduce the unit vector \(w=\sqrt{2s}\,C^{-1/2}v\) and its spectral measure \(\mu_n\) as in (6)–(7). Equations (17)–(18) give
\[
 \left|s u^2\langle v,(C+q/s-iuD)^{-1}v\rangle
      -\frac{u^2}2\int_{\mathbb R}\frac{\mu_n(d\ell)}{1-iu\ell}\right|
 \le \frac{u^2 q}{2s}.
\tag{19}
\]
Thus the error in the scalar Schur denominator is of order \(1/s\) for fixed \(q,u\), solely from the long observation ratio.

In fact the integrated characteristic functions themselves satisfy
\[
 \left|\int_0^\infty e^{-q r}F(r;u)\,dr
                -\frac1{q+\Psi_{\mu_n}(u)}\right|
 \le\frac{u^2}{2q s}.
\tag{20}
\]
Indeed both denominator terms besides \(q\) have nonnegative real part. For the exact one, this follows because for any accretive invertible \(G\) with \(\operatorname{Re}\langle x,Gx\rangle\ge0\), \(\operatorname{Re}\langle v,G^{-1}v\rangle=\operatorname{Re}\langle Gx,x\rangle\ge0\) with \(x=G^{-1}v\), respecting the real part regardless of complex inner-product convention. For the approximate one it follows immediately from the real part of \((1-iu\ell)^{-1}\). Each denominator has absolute value at least \(q\), and (19) proves (20). This is an exact quantitative resolvent statement, even where a direct small-tilt expansion of the Feynman–Kac eigenvalue is impossible. It is distinct from the usual Berry–Esseen perturbation estimates, because \(1/h=\|B\|\) need not be small.

### 4.1. A uniform direct-time rate and Wasserstein approximation

The same relative normalization gives an explicit error in physical macroscopic time. With \(s=\gamma t\ge1\), let \(F(r;u)\) be (14). For every \(r\ge0\) and real \(u\),
\[
 \boxed{\ 
 |F(r;u)-e^{-r\Psi_{\mu_n}(u)}|
 \le \left(1+\frac{u^2 r}{2}\right)
      \left(\frac{u^2}{s}+\frac{|u|^3}{4\sqrt2\,s^{3/2}}\right).
 \ }\tag{20a}
\]
As always the bound may be capped by two. To prove it, let \(a(r)\mathbf1+b(r)=e^{-sr(A-iuB)}\mathbf1\), with \(b\) centered, so \(a=F(r;u)\). Put \(N=C-iuD\). The block differential equations and initial values are
\[
 a'=siu\langle v,b\rangle,\quad
 b'=-sNb+siu v a,\quad a(0)=1,\quad b(0)=0 .
\]
The derivative of the full norm squared equals \(-2s\|C^{1/2}b(r)\|^2\) since the imaginary multiplication operator is skew-adjoint. Hence \(|a|\le1\) and, on every interval \([0,R]\),
\[
 \int_0^R\|C^{1/2}b(r)\|^2\,dr\le \frac1{2s},
 \qquad \|a'\|_{L^2[0,R]}\le |u|/2,
\tag{20b}
\]
where the latter follows by Cauchy–Schwarz in the \(C^{1/2}\)-weighted norm and (17).

Eliminate \(b\) by variation of constants, then integrate the scalar equation from zero to \(r\). Since \(N\) is invertible and commutes with its exponential, Fubini gives
\[
 a(r)=1-\Psi_{\mu_n}(u)\int_0^r a(q)\,dq + R(r),
\quad
 R(r)=s u^2\int_0^r
         \langle v,N^{-1}e^{-sN(r-q)}v\rangle a(q)\,dq .
\]
The scalar coefficient is exactly \(s u^2\langle v,N^{-1}v\rangle=\Psi_{\mu_n}(u)\) by the factorization at \(q=0\) in (17)–(19). For fixed \(r\) put \(L(q)=\langle v,N^{-2}e^{-sN(r-q)}v\rangle\). Its derivative is \(s\) times the kernel in \(R\). Integration by parts yields
\[
 R(r)=u^2\!\left[L(r)a(r)-L(0)a(0)-\int_0^r L(q)a'(q)\,dq\right].
\]
The accretive factorization \(N=C^{1/2}(I-iuK)C^{1/2}\) and (17) imply
\(\|N^{-1}v\|,\ \|(N^*)^{-1}v\|\le 1/\sqrt{2s}\). Since \(\operatorname{Re} N=C\ge I\), the operator norm of \(e^{-sN x}\) is at most \(e^{-sx}\) for \(x\ge0\), by differentiating its squared norm. Consequently
\[
 |L(q)|=|\langle (N^*)^{-1}v,e^{-sN(r-q)}N^{-1}v\rangle|
       \le e^{-s(r-q)}/(2s).
\]
By (20b) and Cauchy–Schwarz,
\(\sup_{q\le r}|R(q)|\le u^2/s+|u|^3/(4\sqrt2\,s^{3/2})\).
Solve the scalar Volterra equation for the error \(a(r)-e^{-r\Psi}\): it equals \(R(r)-\Psi\int_0^r e^{-(r-q)\Psi}R(q)\,dq\). This follows by substitution in the integral equation, or by solving the equation for the primitive of the error. Because \(\operatorname{Re}\Psi\ge0,\ |\Psi|\le u^2/2\), it gives (20a).

In particular there is an absolute uniform Wasserstein rate, for any fixed \(T<\infty\):
\[
 \sup_{0\le r\le T} d_{W_1}
   \big(\mathcal L(Z_n(r)),\mathcal L(L_{\mu_n}(r))\big)
       \le C_T s_n^{-1/6}\qquad(s_n\ge1).
 \tag{20c}
\]
Here \(d_{W_1}\) is the usual Wasserstein-1 distance, equivalently the supremum of expectation differences of 1-Lipschitz real functions. We give an elementary smoothing proof to avoid importing a rate theorem. Both random variables have mean zero and second moment at most \(T\), by (10),(12). For a 1-Lipschitz test \(f\), subtract its value at zero, so \(|f(x)|\le|x|\). For \(R\ge1\) multiply it by a Lipschitz cutoff that equals one on \([-R,R]\), vanishes outside \([-2R,2R]\), and has Lipschitz constant at most \(1/R\). The resulting \(f_R\) has Lipschitz constant at most three, compact support, and \(\|f_R'\|_1\le C R\). The error in expectation for either variable is at most \(C T/R\) by the second moment and \(|f_R(x)-f(x)|\le |x|\mathbf1_{\{|x|>R\}}\).

Convolve \(f_R\) with a centered normal density of standard deviation \(\delta\in(0,1]\). The additional expectation error for either variable is at most \(C\delta\) by the Lipschitz bound. The smoothed test has Fourier transform \(\widehat f_R(u)e^{-\delta^2u^2/2}\), which is integrable by boundedness of \(\widehat f_R\). For \(u\ne0\), integration by parts for the compact Lipschitz function gives \(|\widehat f_R(u)|\le C R/|u|\). Fourier inversion, Fubini and (20a), uniformly for \(r\le T\), thus bound the smoothed expectation difference by
\[
 C_T R\left[
 \frac{\delta^{-2}+\delta^{-4}}s
 + \frac{\delta^{-3}+\delta^{-5}}{s^{3/2}}\right].
\]
Indeed divide the polynomial bound in (20a) by \(|u|\) and integrate each remaining monomial against \(e^{-\delta^2u^2/2}\). This is finite also at zero. Set \(R=s^{1/6}\), \(\delta=s^{-1/6}\). The truncation and smoothing errors are \(O_T(s^{-1/6})\), the first integral term is \(O_T(s^{-1/6})\), and the second \(O_T(s^{-1/2})\). Taking the supremum over all Lipschitz tests proves (20c). The exponent \(1/6\) is a sufficient uniform rate and is not asserted optimal. This direct-time argument is an additional refinement of the Laplace-transform error and strengthens the non-effective compactness argument for a canonical approximant. It relies on the same relative resolvent normalization and not on a bound on \(\|B\|\).

## 5. From the resolvent to the one-time and finite-dimensional limits

The space \(\overline{\mathbb R}\) is compact metrizable; take any subsequence of \(\mu_n\), and a further subsequence with weak limit \(\mu\). For each fixed \(u\ne0\), the function of \(\ell\) in (3) is continuous on this compactification if assigned value zero at \(\infty\). Thus
\[
 \Psi_{\mu_n}(u)\longrightarrow\Psi_\mu(u).
\]
At \(u=0\) both exponents are zero. By (20) the Laplace transforms of \(F_n(\cdot;u)\) converge for every \(q>0\) to \((q+\Psi_\mu(u))^{-1}\), which is the transform of \(r\mapsto e^{-r\Psi_\mu(u)}\).

For completeness justify the inversion step without any implicit uniform bound on tilted rates. By (13) the functions \(F_n(\cdot;u)\) are equicontinuous on each compact real-time interval and bounded by one. From any subsequence extract a locally uniform continuous limit \(F(\cdot;u)\) by Arzelà–Ascoli and diagonal selection of compact intervals. Dominated convergence with the integrable weight \(e^{-q r}\) gives the stated Laplace transform for \(F\). The Laplace transform is injective on bounded continuous functions on \([0,\infty)\): one elementary justification is to subtract two such functions, set \(y=e^{-r}\), test all positive integer \(q\), and use the density of polynomials on \([0,1]\) to conclude that the resulting bounded measurable function is zero almost everywhere; continuity gives equality for all \(r\). Complex functions are handled by real and imaginary parts. Therefore every locally uniform limit is \(e^{-r\Psi_\mu(u)}\), so the full sequence with \(\mu_n\Rightarrow\mu\) converges to that function, locally uniformly in \(r\), for each fixed \(u\).

As shown in §2, \(e^{-r\Psi_\mu(u)}\) is continuous at zero and is the characteristic function of \(L_\mu(r)\). The characteristic-function convergence theorem now gives \(Z_n(r)\Rightarrow L_\mu(r)\) for each \(r\ge0\). We next prove the stronger finite-dimensional conclusion.

Let \(0=r_0<r_1<\cdots<r_k\) be fixed. We wish to factor the characteristic function of their successive increments in the limit. Set \(\varepsilon_n=s_n^{-1/2}\), which tends to zero and satisfies \(s_n\varepsilon_n\to\infty\). For late \(n\) each increment interval has length more than \(\varepsilon_n\). Discard a time window of macroscopic size \(\varepsilon_n\) at the start of every interval after the first; the trimmed intervals then have physical separation at least \(\varepsilon_n t_n\). By (12), the removed normalized increment has \(L^2\) norm at most \(\sqrt{\varepsilon_n}\). For fixed frequencies \(u_j\), replacing increments with their trimmed versions changes their joint characteristic function by at most \(\sum_j|u_j|\sqrt{\varepsilon_n}\), by the elementary exponential Lipschitz inequality.

The bounded functions of the trimmed path intervals are asymptotically independent. In detail, for two bounded path functions \(V,W\) supported respectively before and after a physical time separation \(\Delta\), the stationary Markov property gives
\[
 |E[VW]-EV\,EW|\le e^{-\gamma_n\Delta}\qquad
   \text{if }|V|,|W|\le1.
\tag{21}
\]
To see this, condition \(V\) on the state at its final allowed time and \(W\) on the state at its initial allowed time. After subtracting their means the two conditional functions have \(L^2(\pi_n)\) norm at most one, since conditional expectation is an orthogonal contraction and complex variance is at most the second absolute moment. The Markov property expresses the covariance as their bilinear pairing through \(e^{\Delta Q_n}\); the norm on centered functions is \(e^{-\gamma_n\Delta}\) by reversibility. Complex conjugation of the first vector if necessary does not change its norm. Iterating the estimate across the finitely many trimmed intervals, their product expectation differs from the product of marginal expectations by at most \((k-1)e^{-s_n\varepsilon_n}\). The word independence here is a limiting assertion, not exact independence of the original increments.

By stationarity each trimmed marginal is the law of \(Z_n\) at the interval's length, which differs from the untrimmed length by at most \(\varepsilon_n\). Applying (13) and the one-time convergence, its limiting characteristic function is \(\exp[-(r_j-r_{j-1})\Psi_\mu(u_j)]\). We conclude that the limiting joint characteristic function of the increments is
\[
 \prod_{j=1}^k \exp\big(-(r_j-r_{j-1})\Psi_\mu(u_j)\big).
\tag{22}
\]
This is exactly that of the independent stationary increments of \(L_\mu\). The multivariate characteristic-function theorem proves convergence of the increment vector, and hence of the position vector. Repeated times or time zero add no difficulty. This establishes the finite-dimensional implication in (8).

Now suppose only \(Z_n(1)\Rightarrow W\). Compactness of the measures \(\mu_n\) gives subsequential limits, and the preceding argument identifies the law on every such subsequence as \(L_\mu(1)\). All these laws equal \(W\), and uniqueness from §2 means there is only one possible canonical \(\mu\). Compactness then gives \(\mu_n\Rightarrow\mu\) along the entire sequence in question, and (22) yields finite-dimensional convergence on it. This proves Theorem 1(a), the equivalence (8), and the statement that one-time convergence alone determines the entire finite-dimensional asymptotic dynamics.

The standard Gaussian law corresponds by its unique triplet to \(\mu=\delta_0\), while Gaussian variance \(a\le1\) corresponds to \(a\delta_0+(1-a)\delta_\infty\). This establishes the normal criterion and the claimed exact lost variance, since (12) gives \(E Z_n(1)^2\to1\) whereas the limit has second moment \(\mu(\mathbb R)\). In particular along a convergent subsequence the squares are uniformly integrable exactly when \(\mu\) has no mass at infinity (the equivalence follows from weak convergence and convergence of their means for the nonnegative squares). Also \(\|K_n\|\le\|B_n\|\) in (6) since \(C_n\ge I\); this proves the sufficient criterion based on \(h_n\).

A useful byproduct, already strengthened quantitatively by (20c), is the uniform approximation by the row's own law: with \(d_{\rm BL}\) the bounded-Lipschitz metric of probability laws on \(\mathbb R\),
\[
 \lim_{S\to\infty}\ \sup_{\text{finite reversible stationary rows }\gamma t\ge S}
 d_{\rm BL}\big(\mathcal L(Z(1)),\,\mathcal L(L_{\mu_{\rm row}}(1))\big)=0 .
\tag{23}
\]
Otherwise choose a contradicting sequence with \(s_n\to\infty\), extract \(\mu_n\Rightarrow\mu\), and use the proven convergence of \(Z_n(1)\) and the continuity in (3) of the map \(\mu\mapsto\mathcal L(L_\mu(1))\) (the latter by the characteristic-function theorem). Both laws then converge to the same law in \(d_{\rm BL}\). This gives a canonical approximating distribution for any long observation ratio, even if its variance parameter makes a normal approximation impossible.

## 6. Realization of every finite atomic canonical measure by a balanced sign chain

We give the converse constructively. First take a probability measure \(\mu\) with finite support in \(\mathbb R\),
\[
 \mu=w_0\delta_0+\sum_{i=1}^k w_i\delta_{\ell_i},
 \quad w_0\ge0,\quad w_i>0,\quad \ell_i\ne0,\quad
 w_0+\sum_i w_i=1.
\]
Repeated nonzero locations may be combined. The pure Gaussian case \(k=0\) is realized by a fixed stationary symmetric two-state chain with balanced sign as \(t\to\infty\), by the usual CLT or (8) with its \(K\) equal to zero. Assume \(k\ge1\).

The law \(L_\mu(1)\) is the sum of an independent Gaussian of variance \(w_0\) and independent centered compound Poisson variables for each nonzero location, with arrival intensity
\[
 \lambda_i=\frac{w_i}{2\ell_i^2}
\]
and signed exponential marks of mean \(\ell_i\), by (9). Choose a positive constant \(c\) so small that \(c|\ell_i|\le1\) for all \(i\). Define
\[
 \rho_i=\frac{1}{c|\ell_i|}\ge1,\qquad
 e_i=\operatorname{sign}(\ell_i)\in\{-1,1\},\qquad
 q_i=\lambda_i/t .
\tag{24}
\]
As \(t\to\infty\) consider \(k+2\) states, rare states \(r_i\) and two common sign states \(+,-\). Let
\[
 \pi_0=\big(1+\sum_i q_i/\rho_i\big)^{-1},\qquad
 p_i=\pi_0 q_i/\rho_i,\qquad
 m=-\frac{\sum_i p_i e_i}{\pi_0}.
\tag{25}
\]
For late \(t\), \(|m|<1\). Set \(\alpha_\pm=(1\pm m)/2\), \(\pi_\pm=\pi_0\alpha_\pm\), \(\pi(r_i)=p_i\). The generator sends either common state to \(r_i\) at rate \(q_i\); from \(r_i\) it returns to the common class at rate \(\rho_i\), selecting \(+\) or \(-\) with probabilities \(\alpha_\pm\); within the common class it refreshes the sign by independent rate-\(M\) resampling from \(\alpha\). Choose
\[
 M=
 \begin{cases}
 2t/(c^2w_0),& w_0>0,\\
 t^2,&w_0=0.
 \end{cases}
\tag{26}
\]
For every sufficiently large \(t\) this finite chain is irreducible and reversible with the stated probabilities: detailed balance across each rare edge is \(p_i\rho_i\alpha_\pm=\pi_\pm q_i\), and inside the common class follows from the refresh rule. Define the sign observable by \(g(r_i)=e_i,\ g(\pm)=\pm1\). The choice of \(m\) ensures it is exactly centered:
\(\sum_i p_i e_i+\pi_0 m=0\), and its squared value is always one. Hence it meets the original balanced-sign unit variance and amplitude condition exactly, regardless of the number or scale of the desired exponent atoms.

The gap is uniformly bounded below by one for late \(t\). Let \(f_0=E_\alpha f\) denote the common conditional mean of any function \(f\), and \(V_0=\operatorname{Var}_\alpha(f)\). By the reversible conductances the Dirichlet form is
\[
 \langle f,(-Q)f\rangle_\pi
   =\sum_i p_i\rho_i\left(|f(r_i)-f_0|^2+V_0\right)
           + M\pi_0 V_0 .
\]
Here and below the real argument suffices for the gap; the complex version uses absolute squares. Since the variance is the minimal squared distance to a constant,
\[
 \operatorname{Var}_\pi(f)
 \le \pi_0 V_0+\sum_i p_i|f(r_i)-f_0|^2 .
\]
The form thus dominates \(\min(M,\min_i\rho_i)\operatorname{Var}_\pi(f)\ge\operatorname{Var}_\pi(f)\) for late \(t\), proving \(\gamma t\to\infty\).

We compute the asymptotic variance rate exactly, not by an approximation based only on rare probabilities. Decompose \(g=f+k\), where \(f(r_i)=e_i,\ f(\pm)=m\) is the conditional mean given the lumped rare/common chain, and \(k(r_i)=0,\ k(\pm)=\pm1-m\). These two components lie in orthogonal invariant subspaces. In the lumped chain solve the centered Poisson equation \((-Q)H=f\). At rare state \(r_i\), \(\rho_i(H(r_i)-H_0)=e_i\); the common equation follows automatically from detailed balance and centering, and choose the remaining additive constant to center H. Therefore
\[
 \langle f,H\rangle_\pi
 =\sum_i p_i e_i(H(r_i)-H_0)
 =\sum_i p_i/\rho_i .
\]
On the fast component \(k\), the eigenvalue of \(-Q\) is \(M+\sum_i q_i\), since the common-sign refresh has mean zero and every exit to a rare state removes \(k\); at rare states the return mean is zero. Its squared norm is \(\pi_0(1-m^2)\). Hence
\[
 \sigma^2=2\left(\sum_i\frac{p_i}{\rho_i}
               +\frac{\pi_0(1-m^2)}{M+\sum_i q_i}\right).
\tag{27}
\]
Since \(\pi_0\to1,\ m=O(1/t)\) and \(t p_i\to\lambda_i/\rho_i\), substitution of (24)–(26) gives
\[
 t\sigma^2\longrightarrow
    2\sum_i\frac{\lambda_i}{\rho_i^2}+c^2w_0
   =c^2\left(\sum_i w_i+w_0\right)=c^2.
\tag{28}
\]
This check is important: the denominator in (2) must be the full true asymptotic standard deviation rate of the actual triangular-array chain, not a variance freely assigned after constructing the limiting observations.

We prove convergence to the desired law. Generate independent Poisson proposals for each rare type \(i\) at rate \(q_i\), each with an independent exponential mark of rate \(\rho_i\). Accept a proposal if currently common; if accepted, enter \(r_i\) for that marked duration, then choose a fresh common sign from \(\alpha\). This gives the lumped-chain rates of (24). Its initial stationary rare probability is \(\sum_i p_i=O(1/t)\), so start common in the comparison at a vanishing error. Over \([0,t]\), the number of proposals of each type has independent Poisson law of mean \(\lambda_i\), exactly. The expected overlapping proposal pairs (an arrival within a previously proposed duration) are at most \(t(\sum_i q_i)^2/\min_i\rho_i=O(1/t)\), by the same integration as (14) of [S]; the expected proposals extending past time \(t\) are at most \(\sum_i q_i/\rho_i=O(1/t)\). Thus with probability tending to one all proposals are accepted and all finish before \(t\). The total time \(U_i\) spent in rare type \(i\) converges jointly to independent compound Poisson sums \(\sum_{j=1}^{N_i}E_{ij}\), with \(N_i\sim\mathrm{Pois}(\lambda_i)\) and rate-\(\rho_i\) exponential \(E_{ij}\), independent across all types. Total rare time is tight (its expectation is \(t\sum_i p_i=O(1)\)).

For the common sign fluctuations use an independent stationary rate-\(M\) refreshed sign process \(Y\) with mean \(m\), coupling its refreshes to the actual common sign as in [S]. The fast centered integral of the actual chain differs from
\[
 A_t=\int_0^t(Y_v-m)\,dv
\]
by a rare-time deletion term and a sign-reset term. Conditional on the entire lumped path, the deletion term has mean zero and variance at most \(2U/M\) with \(U=\sum_i U_i\), by the identity \(E[(Y_0-m)(Y_v-m)]=(1-m^2)e^{-M v}\). At each rare-to-common return the actual sign may initially differ from \(Y\), but they couple at the next shared refresh, so the mean absolute integrated reset error is bounded by \(2(1+\sum_i\lambda_i)/M\), using the independent refresh clock and the expected number of proposals. Since \(M\to\infty\), both errors tend to zero in probability, even before dividing by \(\sigma\sqrt t\to c>0\).

The common sign integral \(A_t\) is independent of the lumped path. If \(w_0>0\), its variance scale \(2(1-m^2)t/M\to c^2 w_0\), and the normalized integral tends to a standard normal by the continuous-time Berry–Esseen estimate [L, Theorem 3.1] for the rate-\(M\) two-state chain with \(Mt\to\infty\). If \(w_0=0\), \(\operatorname{Var}(A_t)\le2t/M\to0\). Thus the fast part divided by \(c\) converges to an independent centered Gaussian of variance \(w_0\), including the degenerate case.

The slow centered integral is \(m t+\sum_i(e_i-m)U_i\). By (25), \(m t=-\sum_i e_i\lambda_i/\rho_i\) exactly (since \(p_i/\pi_0=q_i/\rho_i\)), and \(m U_i\to0\) in probability. Combining the independent limits and (28),
\[
 Z(1)
 \Rightarrow
 \sqrt{w_0}\,G+\sum_i\left[
    \frac{e_i}{c}\sum_{j=1}^{N_i}E_{ij}
       -\frac{e_i\lambda_i}{c\rho_i}\right].
\tag{29}
\]
Because \(e_i/(c\rho_i)=\ell_i\), the marks are exactly \(\ell_i E\) for unit-rate exponential E, centered by mean \(\lambda_i\ell_i\). This is precisely \(L_\mu(1)\) from (9). By the already-proved Theorem 2 (one-time convergence determines the canonical measure and all finite-dimensional convergence), the construction realizes the full process \(L_\mu\). In particular the canonical measure of these explicit finite rows actually converges to the original specified atomic \(\mu\), even though we did not have to diagonalize their growing reward matrices.

## 7. General canonical measures, and finite variance loss

Finite atomic probabilities supported on \(\mathbb R\) approximate every probability on \(\overline{\mathbb R}\) weakly. For example approximate on increasing bounded intervals and replace mass outside the chosen interval, including at \(\infty\), by a sufficiently large finite positive or negative location; the one-point compactification makes either valid for escaping mass. By (3) their characteristic exponents converge pointwise, including at zero. Thus their laws converge weakly to \(L_\mu(1)\).

For each finite atomic approximant \(\mu^{(j)}\) choose a sufficiently late finite chain from §6 so that its observation ratio exceeds \(j\) and its one-time law is within \(1/j\) in bounded-Lipschitz distance of \(L_{\mu^{(j)}}(1)\). This is possible by (28)–(29) and the uniform gap lower bound for that family. The parameters \(c,k,\rho_i,\lambda_i\) can depend on the approximant; no fixed upper bound on state-space size or rates is required in the theorem. The sign observable still takes only the values \(-1,1\) and is exactly balanced in every row. The diagonal sequence then has \(Z_j(1)\Rightarrow L_\mu(1)\), and its \(\gamma_j t_j\to\infty\). By Theorem 2 it has the full finite-dimensional limit \(L_\mu\). This establishes Theorem 1(b) for arbitrary \(\mu\), including arbitrary mass at infinity and therefore arbitrary loss of variance between zero and one.

In particular variance loss is not an extra assumption in identifying the class: since every \(\mu\) is a probability, the finite part is exactly the Gaussian plus compensated-jump variance. For example purely escaped mass \(\delta_\infty\) realizes collapse to zero despite the normalized second moments tending to one. A single finite atom yields a centered compound Poisson law with signed exponential marks; a mixture with an atom at zero yields the compound Poisson/Gaussian crossover of [S]. General continuous \(\mu\) allows infinite activity of small jumps, not just finite compound Poisson superpositions. The finite-variance laws of the theorem include asymmetric positive and negative mixtures and arbitrary Gaussian fractions. On the other hand, a nontrivial compound Poisson law with deterministic nonzero jump size is *not* attainable under (1)–(2), because its atomic Lévy measure is not of the completely monotone density form (11). Nor is any non-infinitely-divisible limit.

Because the construction permits arbitrary rate magnitudes, it may also be uniformly rescaled in each row to have maximum exit rate at most one, with observation time inversely rescaled. This does not change \(s=\gamma t\), the standardized process, or the canonical measure (5)–(7). Thus the sufficiency also holds for chains that arise by rate-one continuization of finite discrete-time reversible transition matrices with holding. We make no assertion here about *discrete-time* additive sums without the Poisson holding-time integral; the spectral argument requires the continuous-time resolvent in (15).

## 8. Relation to prior theory and precise novelty

The ingredients—finite-state Feynman–Kac, positive self-adjoint resolvents, the spectral theorem, weak compactness, and Lévy–Khintchine theory—are classical. The stationary covariance complete monotonicity in §3 is already in [AF, §3.5]. Classical Markov-chain CLTs, including the fixed-process results of Kipnis–Varadhan and numerous later spectral-gap Berry–Esseen results, need not apply uniformly when the chain and its asymptotic variance change with the observation time. He [H] explicitly gave a counterexample to such uniformity, and Lezaud [L] supplied the classical correct variance-dependent upper bound. Our companion [S] established the matching minimax order and exact three-state crossover. We do not claim those prior results anew.

The Lévy class with completely monotone jumps is central in the work of Rogers and Kwaśnicki [K1, K2], in hyperexponential approximations [HK], and earlier Brownian/diffusion occupation-time representations [KW]. In particular [K2] gives a two-way realization as boundary traces of shift-invariant planar diffusions. Neither the completely-monotone density class, its Lévy representation, nor mixtures of exponentials are new here. The distinct assertion is that *this entire finite-variance class and no other law* occurs as standardized many-relaxation-time limits of arbitrary stationary finite reversible Markov additive functionals; that even balanced sign observables realize all of it; and that a canonical concrete self-adjoint compressed reward spectral measure fully determines those limits. The scalar Schur estimate (19)–(20) is uniform even for unbounded tilt across the rows, where ordinary eigenvalue Taylor series need not be applicable. General infinite-divisibility results for strongly mixing arrays or occupation-time laws do not by themselves impose the stronger two-sided completely-monotone Lévy density restriction. No claim is made about nonreversible chains, infinite state spaces without finite-row approximation, nonstationary starts, or path topologies beyond finite-dimensional distributions.

The accompanying standalone exact Gaussian-rational Python diagnostic checks 240 scalar Schur resolvent identities on reversible uniform weighted graphs and 80 balanced multi-rare-star cases, verifying exact stationary detailed balance and the variance-rate formula by direct Poisson-equation inversion. Its finite calculations are supplemental to the general convergence argument.

### References

[AF] D. Aldous and J. A. Fill, *Reversible Markov Chains and Random Walks on Graphs*, 2014 compilation, Chapter 3 §3.5 (classical complete monotonicity and spectral covariance), Chapter 4 §4.4.1 Open Problem 4.30 (printed p.137), https://www.stat.berkeley.edu/users/aldous/RWG/book.pdf. Literal source question: https://www.stat.berkeley.edu/users/aldous/RWG/Book_Ralph/Ch4.S4.html.

[H] Zixuan He, *No uniform normal approximation from relaxation time: Aldous–Fill Open Problem 4.30*, WRS-P008104 v1, December 2026, [actual paper](https://worldresearchstate.com/research/papers/WRS-P008104/v/1/paper.pdf), Theorem 1 and Corollary 2. Exact original negative answer.

[L] Pascal Lezaud, *Chernoff and Berry–Esséen inequalities for Markov processes*, ESAIM: Probability and Statistics 5 (2001), 183–201, [actual full PDF](https://www.numdam.org/item/PS_2001__5__183_0.pdf), Theorem 3.1. Continuous-time uniform normal approximation bound used in §6 for the common fast-sign chain.

[S] B. Stone, *The sharp missing scale in uniform normal approximation for reversible Markov chains*, January 1, 2027, [companion paper, immutable repository version](https://github.com/blakestone-x/math/blob/283a84e4b7ed348323c06114e384844cc388ced5/Probability/AldousFill-He-Lezaud-UniformMarkovNormalApproximation-SharpMinimaxVarianceScale-CompoundPoissonCrossover-20270101/paper.md). Exact minimax variance scale and rare-window CP/Gaussian laws. The multi-rare-state realization here extends its three-state construction.

[KW] Yuji Kasahara and Shinzo Watanabe, *Brownian representation of a class of Lévy processes and its application to occupation times of diffusion processes*, Illinois J. Math. 50 (2006), 515–539, [actual paper](https://projecteuclid.org/journals/illinois-journal-of-mathematics/volume-50/issue-1-4/Brownian-representation-of-a-class-of-L%C3%A9vy-processes-and-its/10.1215/ijm/1258059484.pdf), §6 completely monotone Lévy measures and the Brownian/diffusion occupation-time scope.

[K1] Mateusz Kwaśnicki, *Fluctuation theory for Lévy processes with completely monotone jumps*, arXiv:1811.06617, [primary](https://arxiv.org/abs/1811.06617); see also *Suprema of Lévy processes with completely monotone jumps: Spectral-theoretic approach*, J. Spectr. Theory 15 (2025), DOI 10.4171/JST/546, Theorem 3.2 for the known Rogers-function characterization.

[K2] Mateusz Kwaśnicki, *Boundary traces of shift-invariant diffusions in half-plane*, arXiv:1912.00072, [primary](https://arxiv.org/abs/1912.00072). The prior realization theorem is for boundary traces of shift-invariant continuous diffusions and their reformulations via Brownian occupation functionals, not the stationary finite reversible many-relaxation-time arrays of the present theorem.

[HK] Daniel Hackmann and Alexey Kuznetsov, *Approximating Lévy processes with completely monotone jumps*, Ann. Appl. Probab. 26 (2016), [arXiv:1404.0597](https://arxiv.org/abs/1404.0597). Positive mixture representation and hyperexponential approximation are prior.

Current scoped review: broad own-repository searches for reversible Markov additive infinitely divisible limits, Feynman–Kac Lévy limit, and signed exponential-mixture occupation limits returned catalogues and unrelated work, not the present theorem. Raw WRS14,045 and AIRR5,189 index searches for the source and joint relevant terms returned only He [H], whose actual complete four-page paper is explicitly credited, and no AIRR matching record. Historical and current targeted search located the diffusion/complete-monotonicity and recent Rogers-law antecedents cited above. No matching general stationary finite-array classification was found. This is not an exhaustive priority assertion.
