# The universal hard edge of rectangular random circulants: sharp stretched-exponential, not polynomial, decay

Blake Stone — January 1, 2027

## Abstract

Onatski and Kargin's 2025 preprint and their 2026 Electronic Journal of Probability paper study the smallest eigenvalue of the normalized covariance of a rectangular random circulant. They proved convergence to zero with a gap between a subpolynomial upper estimate and polynomial lower estimates; simulations led them to suggest a polynomial decay law. For every fixed aspect ratio \(p/n\to c\in(0,1)\) we identify the exact logarithmic-order scale: with probability tending to one,
\[
 \exp(-C_c\sqrt{\log n})\ \le\
 \lambda_{\min}(CC^{\mathsf T}/n)\
 \le\ \exp(-a_c\sqrt{\log n}),
 \qquad 0<a_c<C_c<\infty.
\]
In particular the proposed positive power of \(n\) is impossible. The lower bound uses a uniform finite-discrete uncertainty inequality for arbitrary sparse Fourier sets, proved by a bounded-root recurrence on arithmetic progressions. Random clusters of frequencies with tiny Fourier weights have size \(O(\sqrt{\log n})\), and a Schur bound controls the interactions between distant clusters. The upper bound uses a rare low-weight interval and powers of a normalized Dirichlet polynomial. The result answers the order and polynomial-rate parts of the precise numerical linear algebra problem SP-43. In Section 8, a dimension-growing relative Fourier small-ball lemma extends the exact scale to every fixed centered unit-variance real iid input law with a finite moment strictly above two, including lattice distributions. This also answers the non-Gaussian extension for the rectangular circulant model. Identifying a limiting constant at the new scale is not claimed.

## 1. Model and theorem

Let \(x_0,\dots,x_{n-1}\) be independent real standard normal variables. Let \(\mathcal C=(x_{(j-i)\bmod n})_{0\le i,j<n}\) and \(C\) its first \(p\) rows. Throughout \(p=p(n)\) is an integer, \(p/n\to c\) for a fixed \(0<c<1\). Define
\[
 L_n=\lambda_{\min}(CC^{\mathsf T}/n).
\]
The natural logarithm is denoted by \(\log\).

Onatski and Kargin [1] establish \(L_n\to0\), in probability and expectation. Their actual 2025 preprint §3, Eq. (16), and §5 conclusion discuss the empirical indication of a polynomial rate. Their final published version [2, Thm. 2.1 and following bounds] gives a stretched-exponential upper bound of order \(\exp(-\beta(\log p)^{1/3})\) on \(L_n\), together with polynomial lower estimates in the circulant case. In particular the earlier statement does not establish a positive polynomial exponent. SP-43 in [3] asks for the decay in probability, explicitly mentioning \(n^{-\alpha(c)+o_{\mathbb P}(1)}\) with a positive exponent.

**Theorem 1 (Gaussian core).** There are constants \(a_c,C_c>0\), depending only on \(c\), such that
\[
 \Pr\{e^{-C_c\sqrt{\log n}}\le L_n\le e^{-a_c\sqrt{\log n}}\}
 \longrightarrow1. \qquad \text{(1)}
\]
Consequently
\[
 \frac{\log(-\log L_n)}{\log\log n}\ \longrightarrow\
 \frac12 \quad\text{in probability},\qquad
 \frac{-\log L_n}{\log n}\longrightarrow0
 \quad\text{in probability}. \qquad \text{(2)}
\]
For the first ratio the exceptional event \(L_n\ge1\), if present at finite \(n\), can be given any finite convention; it has probability tending to zero. There is no positive decay exponent in powers of \(n\). The theorem is for the actual rectangular circulant, not the rectangular Toeplitz matrix, and for fixed aspect ratio strictly below one.

**Theorem 2 (universality).** The conclusions (1) and (2) remain valid for every fixed real iid generating law of mean zero, variance one and finite absolute moment of some order strictly greater than two. See Section 8 for proof.

## 2. Fourier projection formulation

Write \(F_{tj}=n^{-1/2}e^{2\pi itj/n}\) for the unitary Fourier matrix, and let \(P=F^* D_p F\) where \(D_p\) projects onto the first \(p\) time coordinates (indices \(0,\dots,p-1\)). Diagonalization of the circulant gives nonnegative Fourier weights
\[
 w_j=\left|n^{-1/2}\sum_{l=0}^{n-1}x_l e^{2\pi ilj/n}\right|^2.
\]
Changing the Fourier sign if necessary has no effect because \(w_{n-j}=w_j\). The compression \(CC^{\mathsf T}/n\) is unitarily equivalent to the quadratic form of \(\operatorname{diag}(w_j)\) on \(\operatorname{ran}P\). Thus
\[
 L_n=\min_{\|u\|_2=1,\,Pu=u}\sum_{j=0}^{n-1}w_j|u_j|^2. \qquad \text{(3)}
\]
We may use complex vectors in this variational formula: the original matrix is real symmetric, and its Rayleigh quotient at a complex vector is the norm-weighted average of those at its real and imaginary parts.

For \(1\le j<n/2\), \(w_j\) are independent exponential variables of mean one. Their partners at \(n-j\) are the same variables; the remaining one or two weights \(j=0\) and \(j=n/2\) (the latter only for even \(n\)) have the \(\chi^2_1\) distribution and are independent of the representatives. These statements follow by taking the real and imaginary Fourier rows, multiplied by \(\sqrt2\) at nonreal modes, as an orthonormal real basis and applying exact standard-normal invariance under orthogonal transformations.

The entries of \(P\) are finite geometric sums:
\[
 P_{ij}=\frac1n\sum_{t=0}^{p-1}e^{2\pi it(j-i)/n}.
\]
For \(i\ne j\) write \(d_n(i,j)=\min(|i-j|,n-|i-j|)\). Then
\[
 |P_{ij}|\le\frac1{n|\sin(\pi d_n(i,j)/n)|}
 \le\frac1{2d_n(i,j)}. \qquad \text{(4)}
\]
The last inequality uses \(\sin(\pi r/n)\ge 2r/n\) for \(0\le r\le n/2\).

## 3. An elementary sparse discrete Fourier inequality

The following lemma is deterministic and does not require the frequencies to be separated. The point is that the constant depends exponentially only on their number, not on the largest frequency or their enclosing interval length.

**Lemma 2.** Fix \(0<\delta<1\). There exists a finite \(D_\delta>0\) such that if \(m\ge1\), \(m\le\delta n/4\), \(S\subset\{0,\dots,n-1\}\), \(|S|=m\), and \(g(t)=\sum_{j\in S}a_j e^{2\pi itj/n}\), then for every block \(I\) of at least \(\delta n\) consecutive indices on the cyclic group,
\[
 \sum_{t\in I}|g(t)|^2
 \ \ge\ e^{-D_\delta m}\sum_{t=0}^{n-1}|g(t)|^2. \qquad \text{(5)}
\]

**Proof.** A cyclic translation of the time origin multiplies each fixed Fourier coefficient by a unit phase and leaves the full sum unchanged. Thus we may take \(I\) to begin at zero and to include at least \(\lfloor\delta n\rfloor\) initial indices (indeed its integer cardinality is at least \(\delta n\)).

Let \(h=\lfloor\delta n/(2m)\rfloor\), which is at least two by the hypothesis. Also \(h\ge\delta n/(4m)\). Divide the ordinary indices \(0,\dots,n-1\) into their residue classes modulo \(h\). For each residue \(r=0,\dots,h-1\), the first \(m\) terms \(r,r+h,\dots,r+(m-1)h\) lie in \(I\), since their maximum is \(mh-1\le\delta n/2-1\). The last index in the whole residue class is reached in at most \(4m/\delta\) steps.

On this class the sequence \(g_r(k)=g(r+kh)\), \(k\ge0\), is an exponential sum with at most \(m\) roots \(\zeta_j=e^{2\pi ihj/n}\) on the unit circle, allowing repetitions. It obeys the recurrence with generating denominator
\[
 Q(z)=\prod_{j\in S}(1-\zeta_j z)=\sum_{\ell=0}^m q_\ell z^\ell,
 \qquad |q_\ell|\le\binom m\ell.
\]
For formal power series,
\[
 Q(z)\sum_{k\ge0}g_r(k)z^k=R_r(z)
\]
is a polynomial of degree at most \(m-1\): this follows either by summing each exponential series, or directly from the recurrence. Every coefficient of \(R_r\) has modulus at most
\(2^m M_r\), where \(M_r=\max_{0\le k<m}|g_r(k)|\). Indeed the coefficient at \(k<m\) is \(\sum_{\ell=0}^k q_\ell g_r(k-\ell)\).

Since all the \(\zeta_j\) have modulus one, the absolute value of the coefficient of \(z^k\) in \(Q(z)^{-1}\) is at most \(\binom{k+m-1}{m-1}\): multiply the \(m\) geometric series and bound the sum by its number of terms. It follows for \(0\le k\le4m/\delta\) that
\[
 |g_r(k)|\le m\,2^m\, M_r\binom{k+m}{m}
 \le m\,2^m\, M_r [e(1+4/\delta)]^m .
\qquad \text{(6)}
\]
Here the elementary binomial bound follows from \(m!\ge(m/e)^m\). The number of terms in each residue class is at most \(1+4m/\delta\). Squaring (6), using \(M_r^2\le\sum_{k=0}^{m-1}|g_r(k)|^2\), and absorbing the polynomial factors in \(m\) into \(e^{D_\delta m}\), we obtain
\[
 \sum_{k:\,r+kh<n}|g_r(k)|^2
 \le e^{D_\delta m}\sum_{k=0}^{m-1}|g_r(k)|^2 .
\]
Sum over residues; the first \(m\) sampled indices on each residue are disjoint and contained in \(I\). This proves (5). No condition on collisions among the roots \(\zeta_j\) was used. \(\square\)

For future use let \(E_S\) be the coordinate projection in frequency space onto \(S\). Take \(I\) to be the time complement of \(\{0,\dots,p-1\}\), a consecutive block of length \(n-p\). If \(n-p\ge\delta n\), Lemma 2 says
\[
 \|E_S P E_S\|_{\mathrm{op}}\le1-e^{-D_\delta m}
 \quad (1\le m\le\delta n/4).
 \qquad \text{(7)}
\]
Indeed \(\langle v,(I-P)v\rangle=\|(I-D_p)Fv\|^2\) and \(\|v\|^2=\|Fv\|^2\) for a vector supported on \(S\). The compression \(E_S P E_S\) is positive, so the variational inequality is the operator norm bound on \(\operatorname{ran}E_S\).

## 4. Clustering tiny weights

Let \(\ell=\log n\). Fix positive constants \(A,B\) with \(B>2A\), to be selected depending on the aspect ratio. Put
\[
 R=\lceil e^{A\sqrt\ell}\rceil,\qquad
 \varepsilon=e^{-B\sqrt\ell},\qquad
 m=\left\lceil \frac{4\sqrt\ell}{B-2A}\right\rceil.
 \qquad \text{(8)}
\]
For sufficiently large \(n\), \(R<n/2\), \(m\ge1\). Define the bad frequency set \(S=\{j:w_j\le\varepsilon\}\). Join cyclically successive elements of \(S\) whenever their clockwise gap is at most \(R\). The connected components of this graph will be called clusters. They are understood as a single singleton when \(|S|=1\), and there are no clusters if \(S\) is empty.

**Lemma 3.** With probability tending to one, every cluster of \(S\) has fewer than \(m\) elements.

**Proof.** If some cluster has at least \(m\) elements, there is a clockwise ordered string of \(m\) distinct bad indices with successive gaps at most \(R\). This holds also for the cyclic cluster wrapping around zero; simply start at one element and follow the ordered cluster, or take its first \(m\) after the preceding gap. There are at most \(n R^{m-1}\) possible strings, specified by starting index and the integer clockwise gaps; strings with repeated indices can be discarded.

For any such distinct set \(J\) of size \(m\), the Gaussian Fourier law implies
\[
 \Pr\{w_j\le\varepsilon\ \forall j\in J\}\le C_0^m\varepsilon^{m/2}, \qquad \text{(9)}
\]
for some absolute \(C_0\). To see this, each nonreal conjugate class represented by one or two elements of \(J\) contributes one probability \(1-e^{-\varepsilon}\le\varepsilon\), and each real singleton contributes probability \(\Pr\{|N(0,1)|\le\sqrt\varepsilon\}\le C_0\sqrt\varepsilon\). Multiplying independent classes, the exponent is at least \(m/2\). This handles both parities of \(n\) and does not incorrectly assume independence at conjugate frequencies.

Union bound and \(\log R=A\sqrt\ell+o(1)\) give an upper probability
\[
 \exp\{\ell+(m-1)\log R+m\log C_0-\tfrac B2m\sqrt\ell\}
 \le \exp\{-\ell+O(\sqrt\ell)+o(\ell)\}
 \longrightarrow0.
\]
Indeed the definition of \(m\) ensures \(m(B/2-A)\sqrt\ell\ge2\ell\). \(\square\)

For the deterministic analysis on this event write \(P_S=E_SPE_S\) on \(\operatorname{ran}E_S\), and \(P_{\rm diag}\) for its block diagonal part along clusters. Each diagonal block has size at most \(m\). With \(m\le\delta n/4\) eventually, (7) implies
\[
 \|P_{\rm diag}\|\le1-e^{-D_\delta m}. \qquad \text{(10)}
\]
If \(i\) belongs to some cluster, any \(j\) in another cluster has circular distance \(>R\). Otherwise the shorter cyclic arc joining the two would have total length at most \(R\), and its successive bad points would all have gaps at most \(R\), joining the clusters. Similarly, every consecutive arc of \(R\) indices contains at most \(m\) bad indices, since all its bad indices belong to a common cluster. For off-cluster indices \(j\) at distances between \(kR\) and \((k+1)R\), \(k\ge1\), each of the two directional intervals of distances of that size contains at most \(m\) bad indices, ignoring any possible common antipodal endpoint (which only improves the count). Thus (4) bounds the sum of absolute off-cluster entries in row \(i\) by
\[
 \sum_{j\ {\rm other\ cluster}}|P_{ij}|
 \le \frac{m}{R}\sum_{k=1}^{\lceil n/R\rceil}k^{-1}
 \le \frac{m(1+\log n)}R. \qquad \text{(11)}
\]
The same bound holds for column sums by self-adjointness. The norm of \(P_S-P_{\rm diag}\) is at most the displayed quantity by the Schur test (or the induced norm inequality). This estimate does not sum over all possible bad points without using cluster separation; the dependence is on cluster size, not the total number of bad points.

## 5. The lower hard-edge bound

Fix \(\delta=(1-c)/2\), so that \(n-p\ge\delta n\) for sufficiently large \(n\). Choose \(A=1\), and then \(B>2+16D_\delta\). For the parameters (8), for large \(n\),
\[
 D_\delta m\le\frac14\sqrt\ell+D_\delta,\qquad
 \frac{m(1+\ell)}R\le\frac12e^{-D_\delta m}. \qquad \text{(12)}
\]
The first follows from \(m\le4\sqrt\ell/(B-2)+1\); the second follows because the left side is at most a fixed polynomial in \(\ell\) times \(e^{-\sqrt\ell}\), and the right side is bounded below by a constant times \(e^{-\sqrt\ell/4}\).

On the event from Lemma 3, (10) and (11) therefore imply
\[
 \|E_SPE_S\|\le1-\tfrac12e^{-D_\delta m}. \qquad \text{(13)}
\]
If \(S\) is empty this is valid as well for large \(n\). For any unit vector \(u\in\operatorname{ran}P\),
\[
 \|E_Su\|^2\le\|E_SP\|^2
 =\|E_SPE_S\|\le1-\tfrac12e^{-D_\delta m}.
\]
The positive semidefinite operator identity used in the middle is \((E_SP)(E_SP)^*=E_SPE_S\). Since all the weights outside \(S\) exceed \(\varepsilon\), (3) gives
\[
 L_n\ge\varepsilon\left(1-\|E_SPE_S\|\right)
 \ge\tfrac12 e^{-B\sqrt\ell-D_\delta m}
 \ge e^{-C_c\sqrt\ell} \qquad \text{(14)}
\]
for some finite \(C_c\) and all large \(n\) on this event. This is the first side of (1).

## 6. The upper hard-edge bound

We construct one localized polynomial supported on the allowed time indices. Let \(\underline c=c/2>0\); for large \(n\), \(p\ge\underline c n\). Set
\[
 r=\left\lfloor\frac{\underline c}{64}\sqrt{\ell}\right\rfloor,\quad
 q=\lfloor(p-1)/r\rfloor+1,\quad
 H=\left\lceil \frac{4r}{\underline c}\right\rceil,\quad
 \eta=e^{-\sqrt\ell}.
 \qquad \text{(15)}
\]
For all large \(n\), \(r\ge1\), \(q\ge2\), \(r(q-1)\le p-1\), and \(q\ge p/(2r)\ge \underline c n/(2r)\). Also \(2H+1\le\sqrt\ell/8+3\).

With probability tending to one there is a string of \(2H+1\) consecutive Fourier weights all at most \(\eta\), lying strictly inside \(\{1,\dots,\lfloor(n-1)/2\rfloor\}\), where weights are independent exponentials. In fact take disjoint consecutive blocks of that length in the independent half; there are \(K\ge n/[4(2H+1)]\) such blocks for large \(n\). Their success probabilities equal \((1-e^{-\eta})^{2H+1}\ge(\eta/2)^{2H+1}\). Thus
\[
 \log\big(K(\eta/2)^{2H+1}\big)
 \ge \ell-O(\log\ell)-(2H+1)(\sqrt\ell+\log2)
 \ge \ell/2
\]
for sufficiently large \(n\), and the probability that all independent blocks fail is at most \(\exp(-e^{\ell/2})\). Let \(j_0\) be the center of any successful block.

Independently of that choice, also with probability tending to one, \(\max_jw_j\le 8\ell\). This follows by union bound from \(\Pr\{\mathrm{Exp}(1)>8\ell\}=e^{-8\ell}\) and for real modes \(\Pr\{N(0,1)^2>8\ell\}\le2e^{-4\ell}\). We work on the intersection of these two events.

Consider the degree \(r(q-1)\) polynomial
\[
 f(z)=\left(q^{-1}\sum_{t=0}^{q-1}
             (ze^{-2\pi i j_0/n})^t\right)^r .
\]
It satisfies \(f(e^{2\pi i j_0/n})=1\). Its grid Fourier vector \(v_j=f(e^{2\pi ij/n})\) belongs to \(\operatorname{ran}P\), after reversing all time signs if required by the chosen \(F^*D_pF\) convention. More explicitly for \(P=F^*D_pF\) use \(v_j=f(e^{-2\pi ij/n})\) with the polynomial centered at \(e^{-2\pi i j_0/n}\); this has the same modulus estimates below. Its span of Fourier time exponents is exactly within the first \(p\) coordinates. The vector norm is at least one by the central value.

For \(d=d_n(j,j_0)\ge1\), the finite geometric sum and the same sine bound as (4) give
\[
 |v_j|\le\min\left(1,\frac{n}{2qd}\right)^r
 \le\min\left(1,\frac{r}{\underline c\,d}\right)^r.
 \qquad \text{(16)}
\]
In particular outside the block \(d>H\) this is at most \((H/(4d))^r\), by (15). The mass outside the block is bounded by two directions and an integral:
\[
 \sum_{d_n(j,j_0)>H}|v_j|^2
 \le 2\left(\frac H4\right)^{2r}\sum_{d=H+1}^{\infty}d^{-2r}
 \le \frac{2H}{2r-1}\,4^{-2r}. \qquad \text{(17)}
\]
This holds for every integer \(r\ge1\). The factor \(H/r\) is bounded by a constant depending only on \(c\). The block itself is exactly the interval of indices within circular distance \(H\) of \(j_0\), since it was chosen interior to the independent half, so every weight there is at most \(\eta\).

Apply (3) to \(v/\|v\|\). Combining block and exterior terms, and \(\|v\|^2\ge1\), yields
\[
 L_n\le \eta+8\ell\,\frac{2H}{2r-1}\,4^{-2r}
 \le e^{-a_c\sqrt\ell} \qquad \text{(18)}
\]
for any sufficiently small fixed \(a_c>0\) depending on \(c\), once \(n\) is large. For example the floors satisfy \(r\ge(\underline c/128)\sqrt\ell\) eventually; take \(a_c\) less than both \(1/2\) and \(\underline c\log4/128\), and absorb the polynomial factor. This proves the second side of (1). The two limits (2) then follow by elementary logarithms on the probability-one-asymptotic event (1). \(\square\)

## 7. Scope and mechanism

The lower and upper arguments identify the same logarithmic exponent \(1/2\), uniformly for every limiting aspect ratio strictly between zero and one. The lower argument handles not merely bad intervals but arbitrary bad sets, with occasional small clusters of widely varying spacings. The sparse recurrence estimate is independent of the span of a cluster. This matters because controlling only consecutive bad intervals does not by itself control the spectrum of the compression on all rare low-weight frequencies. The choice of \(R\) and \(\varepsilon\) permits a cluster size that is small enough for its exponential uncertainty deficit to dominate the distant interactions. The upper construction then balances a low-weight block of order \(\sqrt{\log n}\) and exponential Fourier leakage at the same scale.

We establish the order of \(-\log L_n\) in probability, not a sharp coefficient or limiting fluctuation at that scale. The question of a deterministic \(a(c)=\lim(-\log L_n)/\sqrt{\log n}\), and its potential exact value, remains open here. No analogous result for an unperiodized rectangular Toeplitz matrix follows automatically, because the Fourier projection compression (3) is exact specifically for a row submatrix of a circulant. The square case \(p/n\to1\) with no fixed surplus is likewise excluded; if \(p=n\), the smallest weight on the full Fourier grid has a different, polynomial scale.

## 8. Universality under any finite moment strictly above two

We now prove the same theorem for every fixed real iid input law with
\[
 \mathbb E x_0=0,\quad \mathbb E x_0^2=1,\quad
 \mathbb E|x_0|^{2+\delta_0}<\infty
 \quad\text{for some }\delta_0>0.
 \qquad \text{(19)}
\]
The constants in the final two-sided exponent can still be chosen depending only on \(c\); the convergence thresholds and rates may depend on the input law. This includes bounded lattice laws such as Rademacher and requires no density or optimal subgaussian assumption. It answers, for the rectangular circulant model, the non-Gaussian extension explicitly mentioned alongside the rate question in [1, §5] and [2, §5]. We do not assume independent Fourier weights in this extension.

The deterministic parts of the preceding proof, notably (3)–(7), (10)–(14), and the trial polynomial (15)–(18), apply to any real \(x_l\). By real-valuedness the conjugate weights still agree. What must be replaced are the random estimates on cluster sizes, successful blocks, and the largest weight. We give a uniform relative, not merely additive, small-ball lemma adequate even for events of polynomially small probability.

### 8.1 A uniform relative Fourier small-ball lemma

Let \(U\) be an \(n\times D\) real matrix whose columns are orthonormal and whose entries have absolute value at most \(\sqrt{2/n}\). Suppose \(1\le D\le K\sqrt{\log n}\) for a fixed constant \(K>0\); the matrix may otherwise vary arbitrarily with \(n\). Write \(Z=U^{\mathsf T}x\) with independent inputs as in (19), and let \(G_D\) be a standard Gaussian in \(\mathbb R^D\).

Fix \(B>0\), and put \(s_n=\exp(-B\sqrt{\log n}/2)\). Partition the \(D\) coordinates into singleton or pair groups. Let \(\mathcal B\) be the Cartesian product of centered intervals \([-s_n,s_n]\) on singleton groups and centered Euclidean disks of radius \(\sqrt2s_n\) on pair groups.

**Lemma 4.** Uniformly over all such matrices, dimensions and coordinate groupings,
\[
 \Pr\{Z\in\mathcal B\}=(1+o(1))\Pr\{G_D\in\mathcal B\}. \qquad \text{(20)}
\]
Here \(B,K\) and the input law are fixed, and the \(o(1)\) does not depend on the grouping or on \(U\).

**Proof.** Set \(\alpha=\min(\delta_0,1)>0\). The one-dimensional characteristic function \(\phi(u)=\mathbb E e^{iux_0}\) satisfies, for \(|u|\) sufficiently small,
\[
 \phi(u)=1-u^2/2+O(|u|^{2+\alpha}),\qquad
 \log\phi(u)=-u^2/2+O(|u|^{2+\alpha}). \qquad \text{(21)}
\]
For the first equality, the elementary Taylor remainder bound
\(|e^{iv}-1-iv+v^2/2|\le C_\alpha|v|^{2+\alpha}\)
holds by the third-order bound for \(|v|\le1\) and a quadratic bound for \(|v|>1\); take expectation and use (19). For the second, use the analytic logarithm in a disk at 1, where \(\log(1+z)=z+O(|z|^2)\). All error constants may depend on the law. The logarithm is well defined for small enough \(u\).

For \(t\in\mathbb R^D\) write \(u_l=(Ut)_l\). By orthonormality and the entry bound,
\[
 \sum_l u_l^2=\|t\|^2,\qquad
 \max_l|u_l|\le\sqrt{2D/n}\,\|t\|.
\]
For \(\|t\|\le T=n^{1/4}\) the maximum tends uniformly to zero. Independence and (21) therefore give
\[
 \widehat\mu_Z(t)=
 \exp\left(-\|t\|^2/2+\mathcal R(t)\right),\qquad
 |\mathcal R(t)|\le C(2D/n)^{\alpha/2}\|t\|^{2+\alpha}.
 \qquad \text{(22)}
\]
In particular on the same ball \(|\mathcal R(t)|\le \|t\|^2/4\) eventually, since the coefficient relative to \(\|t\|^2\) is at most \(C(2D/n)^{\alpha/2}n^{\alpha/4}=o(1)\). From \(|e^z-1|\le |z| e^{|z|}\) we obtain
\[
 |\widehat\mu_Z(t)-e^{-\|t\|^2/2}|
 \le C(2D/n)^{\alpha/2}
       \|t\|^{2+\alpha}e^{-\|t\|^2/4}.
 \qquad \text{(23)}
\]

Independently add a Gaussian noise \(\sigma G_D'\) with \(\sigma=n^{-1/8}\). Its convolution has a continuous density \(g_{D,\sigma}\). By Fourier inversion we compare to the standard Gaussian density \(\varphi_D\), whose value at zero is \((2\pi)^{-D/2}\). For \(\|t\|\le T\), use (23) multiplied by the smoothing factor of modulus at most one, and bound the remaining difference between \(e^{-(1+\sigma^2)\|t\|^2/2}\) and \(e^{-\|t\|^2/2}\) by \(\sigma^2\|t\|^2 e^{-\|t\|^2/2}/2\). Integrating the first term over all of \(\mathbb R^D\), normalized by the Fourier factor \((2\pi)^D\varphi_D(0)=(2\pi)^{D/2}\), is bounded by
\[
 C(2D/n)^{\alpha/2}\,
       2^{D/2}\,\mathbb E\|\sqrt2 G_D\|^{2+\alpha}.
 \qquad \text{(24)}
\]
This tends to zero uniformly because \(D=O(\sqrt{\log n})\) and
\(\mathbb E\|G_D\|^{2+\alpha}\le C_\alpha D^{1+\alpha/2}\), for example by Jensen between the second and fourth moments. The corresponding second-term bound is \(\sigma^2D/2=o(1)\).

On the complementary region \(\|t\|>T\), we need no pointwise bound on the unsmoothed characteristic function except its modulus at most one. The integral of \(e^{-\sigma^2\|t\|^2/2}\) there is at most
\[
 e^{-\sigma^2 T^2/4}(4\pi/\sigma^2)^{D/2};
\]
divide by \((2\pi)^{D/2}\) to compare to \(\varphi_D(0)\). Since \(\sigma^2T^2=n^{1/4}\) and \(D\log n=O((\log n)^{3/2})\), this bound tends to zero. The standard Gaussian characteristic tail is smaller by the same argument with \(\sigma=1\). Fourier inversion is justified by integrability of the Gaussian-convolved characteristic function, regardless of whether the original law is discrete. We conclude the uniform density estimate
\[
 \sup_{z\in\mathbb R^D}
 |g_{D,\sigma}(z)-\varphi_D(z)|
 =o(1)(2\pi)^{-D/2}. \qquad \text{(25)}
\]

We must transfer (25) back to the original possibly lattice law at shrinking scales. Put \(\rho=n^{-1/16}\). With probability at least
\[
 1-2D\exp\!\left(-\frac{\rho^2 s_n^2}{8\sigma^2}\right),
\]
the added Gaussian noise has absolute value at most \(\rho s_n/2\) in every coordinate, by the scalar Gaussian tail bound and union bound. The probability of the exceptional event is smaller than every negative power of \(n\), because \(\rho^2/\sigma^2=n^{1/8}\) and \(s_n^2=e^{-B\sqrt{\log n}}\). In a singleton group the noise norm is at most \(\rho s_n/2\); in a pair group it is at most \(\rho s_n/\sqrt2\). Both are less than \(\rho\) times that group's specified radius. Let \((1\pm\rho)\mathcal B\) denote the product of groups with all radii scaled by \(1\pm\rho\). The triangle inequality and its reverse imply the probability sandwich
\[
 \begin{split}
 \Pr\{Z+\sigma G_D'\in(1-\rho)\mathcal B\}-o(n^{-M})
 &\le \Pr\{Z\in\mathcal B\}\\
 &\le \Pr\{Z+\sigma G_D'\in(1+\rho)\mathcal B\}+o(n^{-M})
 \end{split} \qquad \text{(26)}
\]
for every fixed \(M>0\).

Every point of either enlarged/shrunken product has norm squared at most \(2D s_n^2(1+\rho)^2=o(1)\); on those sets the Gaussian density is uniformly \((1+o(1))\varphi_D(0)\). By (25), the smoothed density has the same uniform estimate. Also their volumes are \((1\pm\rho)^D|\mathcal B|=(1+o(1))|\mathcal B|\), since \(D\rho=o(1)\). Thus both smoothed probabilities in (26) are \((1+o(1))\varphi_D(0)|\mathcal B|\), and the same estimate holds for \(\Pr\{G_D\in\mathcal B\}\). To check that the errors in (26) are relative errors, note that \(|\mathcal B|\) is the product of \(2s_n\) for singletons and \(2\pi s_n^2\) for pairs, so its logarithm is \(D\log s_n+O(D)\). Multiplying by \(\varphi_D(0)\) retains the order \(\exp(-O(D\sqrt{\log n}))\ge n^{-C_{B,K}}\) for some fixed constant. Choosing \(M>C_{B,K}\) makes both additive remainders negligible relative to that probability. This proves (20). \(\square\)

To apply Lemma 4 to a set \(J\) of Fourier indices, take one coordinate for each real Fourier singleton and the normalized cosine and sine coordinates for each distinct nonreal conjugate class represented in \(J\). These columns are orthonormal for the real Fourier basis, independently of the input law. Their entry bound is \(\sqrt{2/n}\). For a nonreal class its weight equals half the sum of squares of the two real coordinates, while each real singleton weight is the square of its coordinate. If \(|J|\le K_0\sqrt{\log n}\), then \(D\le2|J|\) and the event that all weights in \(J\) are at most \(e^{-B\sqrt{\log n}}\) is exactly the product event in Lemma 4. It follows that for every such fixed \(B,K_0\), uniformly over the sets \(J\),
\[
 \Pr_{x}\{w_j\le e^{-B\sqrt{\log n}}\ \forall j\in J\}
 =(1+o(1))
 \Pr_{\rm Gaussian}\{w_j\le e^{-B\sqrt{\log n}}\ \forall j\in J\}.
 \qquad \text{(27)}
\]
The target distribution on the right refers to standard normal generating entries. This is an actual relative estimate for the full joint small-ball event, not an invocation of marginal central limit theorems to assert independence.

### 8.2 Cluster and block probability transfers

For the lower bound use the same \(A,B,R,\varepsilon,m\) as in (8),(12). The cardinality \(m=O(\sqrt{\log n})\). By (27), uniformly for every candidate cluster string of size \(m\), its all-bad probability is at most \(2C_0^m\varepsilon^{m/2}\) for all sufficiently large \(n\). Therefore the union bound of Lemma 3, with the harmless prefactor 2, still tends to zero. The deterministic proof in §§4–5 then establishes (14) for every law (19), with the identical \(C_c\).

For the upper bound use \(r,q,H,\eta\) from (15), and the same family of \(K_n\ge n/[4(2H+1)]\) disjoint blocks in the nonreal representative half of the frequencies. Let \(A_i\) be the event that all weights in block \(i\) are at most \(\eta\), and \(Y_n=\sum_i{\bf1}_{A_i}\). Put \(a_n=(1-e^{-\eta})^{2H+1}\). The Gaussian estimate already used shows \(K_n a_n\to\infty\), at least \(e^{\ell/2}\) for large \(n\). The events \(A_i\) and their pair intersections use at most \(2(2H+1)=O(\sqrt{\log n})\) Fourier indices. Distinct blocks in the chosen half contain distinct nonreal conjugate classes. Applying (27) with \(B=1\) gives uniformly
\[
 \Pr_x(A_i)=(1+o(1))a_n,\qquad
 \Pr_x(A_i\cap A_j)=(1+o(1))a_n^2\quad(i\ne j).
\]
Summing the first and second moments, we find \(\mathbb E Y_n=(1+o(1))K_na_n\) and \(\mathbb E[Y_n(Y_n-1)]=(1+o(1))K_n(K_n-1)a_n^2\). Consequently \(\operatorname{Var}(Y_n)/(\mathbb EY_n)^2=o(1)+O((K_na_n)^{-1})\to0\). Chebyshev's inequality gives \(\Pr(Y_n=0)\to0\). This replaces exact Gaussian independence by relative rare-event control and needs no independence between different Fourier blocks in the original non-Gaussian model.

### 8.3 Uniform largest-weight control with finite \(2+\delta_0\) moment

Choose a fixed \(\kappa\) with \(1/(2+\delta_0)<\kappa<1/2\), and put \(M_n=n^\kappa\). The probability that any of the \(n\) input variables exceeds \(M_n\) in absolute value tends to zero by the union bound and Markov's inequality:
\[
 n\,\Pr(|x_0|>M_n)\le nM_n^{-2-\delta_0}\mathbb E |x_0|^{2+\delta_0}=o(1).
\]
Truncate and center the iid variables, writing
\(\widetilde x_l=x_l{\bf1}_{|x_l|\le M_n}-\mathbb E[x_l{\bf1}_{|x_l|\le M_n}]\).
Their variances are at most one and absolute values at most \(2M_n\). For any unit column \(u\) of the real Fourier basis, \(\sum u_l\widetilde x_l\) is a sum of independent centered variables, with total variance at most one and each summand bounded by \(2\sqrt2 n^{\kappa-1/2}\). Bernstein's scalar inequality gives for any fixed \(t_0>0\)
\[
 \Pr\!\left(\left|\sum_lu_l\widetilde x_l\right|>t_0\sqrt{\ell}\right)
 \le 2\exp\!\left(-\frac{t_0^2\ell}{2(1+ (2\sqrt2/3)t_0\sqrt\ell\, n^{\kappa-1/2})}\right).
\qquad \text{(28)}
\]
For example take \(t_0=4\); since \(\kappa<1/2\), the right-hand side is \(O(n^{-4})\) eventually, and union bound over the \(n\) orthonormal real Fourier columns applies.

On the event of no truncations, the difference between the original scalar Fourier projection and the centered truncated projection is a deterministic bias bounded by
\[
 \sqrt n\,|\mathbb E[x_0{\bf1}_{|x_0|\le M_n}]|
 =\sqrt n\,|\mathbb E[x_0{\bf1}_{|x_0|>M_n}]|
 \le \mathbb E|x_0|^{2+\delta_0}\,
       n^{1/2-\kappa(1+\delta_0)}=o(1).
\]
The last exponent is negative by \(\kappa>1/(2+\delta_0)\) and \((1+\delta_0)/(2+\delta_0)>1/2\). The inequality \(\sum |u_l|\le\sqrt n\) is by Cauchy–Schwarz. Therefore with probability tending to one all real Fourier coordinates of \(x\) have absolute value at most \(5\sqrt\ell\). Each weight, whether a real square or half the sum of two real squares, is at most \(25\ell\) on this event.

Combining this with the successful block established in Section 8.2, the trial-polynomial argument (16)–(18) remains valid with 25 in place of 8. The change does not affect the choice of a sufficiently small \(a_c\) in the final exponential, and the upper bound follows. Thus both (1) and (2) hold for the full iid moment class (19).

## References and prior scope

[1] A. Onatski and V. Kargin, *The smallest singular value of large random rectangular Toeplitz and circulant matrices*, arXiv:2412.17091, actual January 22, 2025 version, https://arxiv.org/pdf/2412.17091 . The precise circulant model and Fourier variational expression are in §2; §3 p. 8, Eq. (16), and §5 p. 21 discuss the simulation-based polynomial-rate suggestion. Their prior lower/upper rate terminology is stated in terms of the rate of convergence, rather than the numerical value of the eigenvalue. We use the more unambiguous "upper/lower bound on the eigenvalue" formulation here.

[2] A. Onatski and V. Kargin, same title, *Electronic Journal of Probability* 31 (2026), paper 2, 1–30, DOI 10.1214/25-EJP1462. Published author-repository primary text https://api.repository.cam.ac.uk/server/api/core/bitstreams/9601bbb9-c56f-4cf6-9b7d-afefa51a950e/content . Theorem 2.1 gives \(\lambda_p=o_{\mathbb P}(\exp(-\beta(\log p)^{1/3}))\), in both Toeplitz and circulant cases. The actual published §5, p. 23 repeats both the polynomial-rate suggestion and the non-Gaussian extension question. We credit that subpolynomial construction and the circulant Fourier representation; our exact stretched-exponential exponent for the circulant is a different, stronger conclusion.

[3] A. Townsend, *Open Problems in Numerical Linear Algebra*, SP-43, exact canonical statement and December 30, 2026 status check: https://raw.githubusercontent.com/ajt60gaibb/OpenProblemsInNLA/main/eigenvalues-and-inverse-problems/SP-43/README.md .

The exact primary model, earlier results, original polynomial-rate suggestion and current listed question were directly checked. Targeted current source searches found the original papers and adjacent random-matrix work, but no identical stretched-exponential order theorem; this is a bounded search, not a priority guarantee. Independent mathematical cold reviews of the Gaussian core and of the finite-moment extension separately reconstructed the sparse recurrence, conjugate-aware cluster estimates, Dirichlet leakage, uniform characteristic-function smoothing and lattice sandwich, rare-block second moment and truncation bound without finding a gap. Independent scoped current-source and whole-record WRS (14,045) and AIRR (5,212) checks found no exact matching hard-edge exponent. A fresh full own repository tree at immutable snapshot de6ead9eaa08cfed9aea1f753a0e714053c2cc86 (86,784 paths) likewise returned no exact match for the source authors and rectangular random circulant hard-edge aliases. The published source's previous estimates and exact open questions are explicitly attributed. No formal verification or external referee review is asserted.
