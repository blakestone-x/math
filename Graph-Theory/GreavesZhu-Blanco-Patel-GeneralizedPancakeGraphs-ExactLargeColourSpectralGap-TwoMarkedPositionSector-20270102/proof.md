# The exact large-colour spectral gap of generalized pancake graphs

## Abstract

For generalized pancake graphs \(P(m,n)\) on the wreath product \(\mathbb Z_m\wr S_n\), we give an exact low-dimensional spectral reduction valid whenever \(n\ge2\) and \(m\ge1000n^3\). The normalized Laplacian gap is then the lowest eigenvalue of an explicit matrix indexed by unordered pairs of positions; it has multiplicity \(n(n-1)\) on the full graph. In particular,
\[
 \gamma(P(m,n))=\frac{2\pi^2(n+1)}{3nm^2}
                 +O(nm^{-4})
\]
uniformly in that regime. The single-symbol color-position Schreier quotient instead has gap \(\pi^2(n+1)/(nm^2)+O(nm^{-4})\), with multiplicity two. Thus its gap is strictly larger throughout this regime and their ratio tends to \(3/2\) for every fixed \(n\ge2\). This quantitatively strengthens Blanco's 2026 two-sided order estimate and identifies the actual gap eigenvalue and multiplicity in a regime where the previously reported all-parameter equality classification of Nistal already implies strictness. The earlier exact counterexamples of Gu and Patel, and the prior opposite-charge pair comparison of Nistal, are credited. For each fixed stack size (n), we also obtain the full lazy-walk total variation mixing profile at times (m^2s), given by an explicit anisotropic torus heat kernel, and the exact mixing-time constant at every fixed accuracy. The proof combines Fourier analysis in symbol-attached colors, the classical unit uncolored prefix-reversal gap, modulus comparison and a uniform low-frequency exclusion, followed by a simple eigenvalue estimate and a summable bound on all Fourier modes.

## 1. Source, conventions and statements

Let \(n,m\) be positive integers. A colored permutation consists of a list \(\sigma=(\sigma_1,\ldots,\sigma_n)\) of the symbols \(1,\ldots,n\), and one color in \(\mathbb Z_m\) attached to each symbol. A prefix reversal of length \(k\) reverses the first \(k\) symbols in the list and increases, or decreases, the colors of those symbols by one. The two signed reversals are mutually inverse. For \(m\ge3\) the undirected graph has degree \(2n\), with every generator counted once. This is the graph \(P(m,n)\) of [B]; the usual position-attached coordinates on the same graph are obtained by moving each color with its symbol. Everything below concerns \(m\ge3\).

Write \(\gamma_{m,n}\) for the second eigenvalue of its normalized Laplacian \(I-A/(2n)\). Write \(\beta_{m,n}\) for the normalized Laplacian gap of the Schreier graph recording the color and position of one specified symbol. In the quotient count generator-labeled loops and repeated edges with multiplicity, so its degree is also \(2n\).

Greaves and Zhu [GZ, Conjecture 2] asked whether the full graph and its single-symbol equitable quotient have the same unnormalized adjacency spectral gap. Because both have degree \(2n\), that statement is equivalent to \(\gamma_{m,n}=\beta_{m,n}\). Blanco [B, Theorem 1.1 and Corollary 4.5] proved that, for fixed \(n\ge2\), the normalized full gap is of order \(m^{-2}\); specifically,
\[
 \frac{2}{nm^2}\le\gamma_{m,n}\le \frac{\pi^2(n+1)}{nm^2}
\]
and [B, Section 5] left the exact full gap open. The distinct fixed-\(n\) expander conjecture was thereby disproved. The actual September 3 revision [B2, printed pp.23–24] credits Qiyuan (Alex) Gu with the strict counterexample at \(m=6,n=2\) and formulates the all-parameter equality classification as Conjecture 5.1. Patel [P] independently posted a six-dimensional exact Fourier-orbit counterexample at \(m=6,n=3\). More importantly, Nistal [N] reported a complete exact equality/inequality classification on December 2: equality holds precisely for \(2\le m\le5\), or \(m=6,n\ge7\). The actual written proof [N, Sections 1 and 5] already uses the same full symbol-color Fourier decomposition and the opposite-charge unordered-pair matrix (1) as a strict upper comparison with the natural quotient for \(m\ge7\). Neither the publication's statement nor the actual written proof claims that this pair block realizes the full gap in the large-color regime; its scope expressly leaves individual gap formulas unresolved. We credit that exact prior and do not claim first disproof, first classification of equality, first opposite-charge pair construction, or a first Fourier decomposition. The new result proves that the prior pair test is the exact minimizing block, with multiplicity and sharp two-term scale, by excluding all other frequencies uniformly above a polynomial threshold in \(m\).

For \(1\le k\le n\), let \(r_k\) be reversal of the positions \(1,\ldots,k\). If \(S\subseteq[n]\), write \(r_kS=\{r_k(i):i\in S\}\). Put \(c=\cos(2\pi/m)\). Define \(T^{(2)}_{m,n}\) on functions \(h\) of a two-element subset \(S\subseteq[n]\) by
\[
 (T^{(2)}_{m,n}h)(S)=\frac1n\sum_{k=1}^n
 c^{\,1_{|S\cap[k]|=1}} h(r_k S).
 \tag{1}
\]
It is a real symmetric nonnegative matrix when \(c\ge0\); each summand is symmetric because reversal preserves the number of marked positions in its prefix. Define \(T^{(1)}_{m,n}\) on functions of one position \(i\) by
\[
 (T^{(1)}_{m,n}h)(i)=
 \frac1n\left((i-1)h(i)+c\sum_{j=1}^{n+1-i}h(j)\right).
 \tag{2}
\]
This is exactly the Fourier \(r=1\) quotient block in [B]. The two-mark matrix (1) is the normalized version of the prior pair comparison in [N, Section 5], not a new construction. It is only \(\binom n2\)-dimensional.

**Theorem 1.** For every pair of integers \(n\ge2\), \(m\ge1000n^3\),
\[
 \gamma_{m,n}=1-\lambda_{\max}(T^{(2)}_{m,n}),\qquad
 \beta_{m,n}=1-\lambda_{\max}(T^{(1)}_{m,n}).
 \tag{3}
\]
The multiplicity of the full graph's gap is exactly \(n(n-1)\), and that of the one-symbol quotient gap is exactly two. Furthermore,
\[
\begin{split}
 0&\le\frac{2\pi^2(n+1)}{3nm^2}-\gamma_{m,n}
                           \le\frac{900n}{m^4},\\
 0&\le\frac{\pi^2(n+1)}{nm^2}-\beta_{m,n}
                           \le\frac{900n}{m^4}.
\end{split}
\tag{4}
\]
In particular \(\gamma_{m,n}<\beta_{m,n}\) in this entire regime. The asymptotic ratio is \(3/2\), with the estimate uniform along any sequence satisfying the theorem's threshold.

No exact formula or spectral-sector assertion for smaller \(m\) is made. The fixed-\(m\), large-\(n\) asymptotic problem is not addressed.

## 2. Fourier decomposition and comparison to the ordinary pancake

Write \(b_j\in\mathbb Z_m\) for the color of symbol \(j\). For any frequency \(a\in(\mathbb Z_m)^n\) define
\[
 f_{a,u}(b,\sigma)=\exp\left(\frac{2\pi i}{m}
                \sum_{j=1}^na_jb_j\right)u(\sigma).
\]
The spaces with fixed \(a\) are mutually orthogonal and exhaust the complex functions on all colored permutations, by the elementary Fourier basis of \((\mathbb Z_m)^n\). Work with uniform probability measure on the permutations and denote its average by \(\mathbb E_\sigma\). Let \(\theta=2\pi/m\), and choose integer representatives \(a_j\) in \([-m/2,m/2]\), selecting one representative in case of a tie. Define
\[
 S_k(a,\sigma)=\sum_{i=1}^k a_{\sigma_i}.
\]
This sum is unchanged on reversing the same prefix. As in [N, Section 1], direct application of the two signed generators shows that the normalized adjacency operator in frequency \(a\) is
\[
 (T_a u)(\sigma)=\frac1n\sum_{k=1}^n
             \cos(\theta S_k(a,\sigma))u(r_k\sigma),
 \qquad L_a=I-T_a.                     \tag{5}
\]
Here \(r_k\sigma\) means reversal of the first \(k\) entries of the list. In particular the matrices are real symmetric, and each summand \(I-D_{a,k}R_k\) in \(nL_a\) is positive semidefinite: \(R_k\) is an orthogonal involution, \(D_{a,k}\) is real diagonal of norm at most one and commutes with \(R_k\). Equivalently, the Dirichlet form is the average of the two signed-reversal forms.

The zero-frequency block \(L_0\) is the uncolored prefix reversal Laplacian, but with normalization \(1/n\) and with the identity reversal \(r_1\) included. Constants span its kernel. By Cesi's classical theorem [C], the unnormalized graph with reversals \(r_2,\ldots,r_n\) has spectral gap one for \(n\ge3\), and for \(n=2\) the graph is an edge with unnormalized gap two. Thus on the orthogonal complement of the constants,
\[
             L_0\succeq \delta I,\qquad \delta=1/n.
 \tag{6}
\]
We use the known theorem exactly in this form.

For any complex \(u\) set \(g=|u|\). Taking real parts in (5), using \(|\cos|\le1\), gives term by term
\[
 \langle u,L_a u\rangle\ge\langle g,L_0 g\rangle
                   \ge \frac1n\bigl(\|g\|_2^2-(\mathbb E g)^2\bigr).
 \tag{7}
\]
The first inequality is also valid when some cosine weights are negative. This will be essential in excluding high frequencies without making any small-angle assumption.

## 3. Uniform high-frequency exclusion

Assume \(m\ge1000n^3\), and suppose \(L_a\) has an eigenvalue \(E\le16/m^2\) with unit eigenvector \(u\). In fact the following argument applies to any unit vector of Rayleigh quotient \(E\) in that range. From (7),
\[
 \|g-\mathbb E g\|_2\le\sqrt{nE}\le4\sqrt n/m,
 \qquad \mathbb E g\ge\sqrt{1-16n/m^2}.
 \tag{8}
\]
For each symbol \(j\), the event \(X_j=\{\sigma_1=j\}\) has probability \(1/n\). By the reverse triangle inequality after multiplying by its indicator,
\[
\begin{split}
 \|1_{X_j}g\|_2
 &\ge \frac{\sqrt{1-16n/m^2}}{\sqrt n}
              -\frac{4\sqrt n}{m}\\
 &\ge \frac1{2\sqrt n}.
\end{split}                                                   \tag{9}
\]
For the last inequality it suffices that \(m\ge100n\), since multiplying by \(\sqrt n\) gives at least \(\sqrt{1-16n/m^2}-4n/m>1/2\) for \(n\ge2\).

The \(k=1\) contribution to \(L_a\) is diagonal, since \(r_1\) is the identity; all other contributions are positive semidefinite. Hence
\[
 E\ge \frac1n\sum_j
          (1-\cos(2\pi a_j/m))\|1_{X_j}g\|_2^2
   \ge\frac1{4n^2}\sum_j(1-\cos(2\pi a_j/m)).
\]
For the chosen representatives, \(\pi|a_j|/m\le\pi/2\). Concavity of sine on \([0,\pi/2]\) gives \(\sin(\pi |a_j|/m)\ge2|a_j|/m\). Therefore
\[
                \sum_j a_j^2\le \frac{n^2m^2 E}{2}
                              \le 8n^2.
 \tag{10}
\]
In particular all low eigenvalues really do come from integer frequencies of uniformly bounded Euclidean size. No factorial dependence, typicality premise, or positivity of the arbitrary-frequency Fourier block was used in this argument.

## 4. Uniform eigenvalue expansion in the allowed frequencies

For any frequency satisfying (10), put
\[
 Q=\sum_j a_j^2,\quad s=\sum_j a_j,\quad
 W=Q+2s^2,\qquad
 \eta_a=\frac{\pi^2(n+1)}{3nm^2}\,W.
 \tag{11}
\]
The quantity \(W\) is a nonnegative integer. To verify the leading eigenvalue coefficient, a uniformly random permutation puts a uniformly sampled \(k\)-subset of symbols in its prefix. Counting each coordinate and distinct pair of coordinates gives
\[
 \mathbb E_\sigma S_k^2=\frac{k}{n}Q+
      \frac{k(k-1)}{n(n-1)}(s^2-Q).
\]
Summing over \(k=1,\ldots,n\) and dividing by \(n\) gives
\[
      \frac1n\sum_{k=1}^n \mathbb E_\sigma S_k^2
      =\frac{n+1}{6n}(Q+2s^2).
 \tag{12}
\]
Consequently the quadratic Taylor approximation to the constant-vector Rayleigh quotient of \(L_a\) is exactly \(\theta^2/2\) times (12), that is, \(\eta_a\).

For rigorous error control write \(V=L_a-L_0\). From (5),
\[
 V=\frac1n\sum_k(1-D_{a,k})R_k,\qquad
 v:=\|V\|\le\frac{\theta^2}2\,nQ
               \le\frac{20nQ}{m^2}.
 \tag{13}
\]
Here \(S_k^2\le kQ\le nQ\) by Cauchy–Schwarz, \(1-\cos x\le x^2/2\), and \(\pi^2<10\). Since \(Q\le 8n^2\) and \(m\ge1000n^3\), \(v\le160n^3/m^2<1/(4n)\).

Let \(\lambda(a)\) denote the lowest eigenvalue of \(L_a\). Weyl's inequalities and (6) imply it is simple and all other eigenvalues are at least \(\delta-v\), whereas \(|\lambda(a)|\le v\). Use the orthogonal decomposition into constants and their orthogonal complement; the unit constant vector is denoted by \({\bf1}\). The lowest eigenvector has nonzero constant component, since the compression to the complement has spectrum at least \(\delta-v>v\). The exact Schur-complement equation is
\[
 \lambda(a)=\langle{\bf1},V{\bf1}\rangle-
 \langle w,(Q_0L_aQ_0-\lambda(a))^{-1}w\rangle,
 \qquad w=Q_0V{\bf1},
\]
where \(Q_0\) is the orthogonal projection onto the complement and the inverse is taken there. The inverse is positive definite with norm at most \(2n\), because the distance from \(\lambda(a)\) to this compression's spectrum is at least \(\delta-2v>\delta/2\). Thus
\[
 0\le\langle{\bf1},V{\bf1}\rangle-\lambda(a)\le2nv^2.
 \tag{14}
\]
In the quadratic approximation we also have the global Taylor remainder
\[
 0\le x^2/2-(1-\cos x)\le x^4/24
\]
(by the integral Taylor remainder, or four derivatives). Since \(x^2=\theta^2S_k^2\le\theta^2nQ\), averaging this inequality gives
\[
 0\le \eta_a-\langle{\bf1},V{\bf1}\rangle
                              \le \frac{\theta^2 nQ}{12}\eta_a.
 \tag{15}
\]
For \(a\ne0\) we have \(\eta_a\ge3Q/m^2\), since \(\pi^2>9\). Combining (13)–(15) and \(Q\le8n^2\),
\[
\begin{split}
 0\le\frac{\eta_a-\lambda(a)}{\eta_a}
 &\le\frac{4\pi^2 nQ}{12m^2}
           +\frac{800n^3Q^2}{3m^2Q}\\
 &\le\frac{3000n^5}{m^2}.
\end{split}
\tag{16}
\]
For clarity, the second term in the first line is \(800 n^3 Q/(3m^2)\). Its bound is \(6400n^5/(3m^2)\), and the first term is at most \(80 n^3/(3m^2)\); their sum is less than the stated constant. Let \(\varepsilon_{m,n}=3000n^5/m^2\). At the theorem threshold this is at most \(0.003/n\le0.0015\). Hence
\[
             (1-\varepsilon_{m,n})\eta_a\le\lambda(a)\le\eta_a.
 \tag{17}
\]
This estimate holds in every nonzero frequency satisfying (10), whether or not its lowest eigenvalue is small. The gap to all its other eigenvalues is bounded below by \(\delta-v\gg16/m^2\).

## 5. Selecting the exact Fourier sector and multiplicity

For a nonzero integer vector \(a\), the minimum value of \(W=Q+2s^2\) is exactly two. Indeed \(Q\ge1\), and \(Q=1\) forces a single entry \(+1\) or \(-1\), with \(W=3\). If \(Q=2\), exactly two entries are \(\pm1\); they have \(W=2\) precisely when their signs are opposite. Otherwise \(W>2\). Thus all other nonzero frequencies have \(W\ge3\).

The pair frequencies \(a=e_i-e_j\), \(i\ne j\), lie in the allowed range. For any one of them (14) and (15) give a lowest eigenvalue no greater than \(\eta_a=2\pi^2(n+1)/(3nm^2)\le10/m^2\), using \(n\ge2\). The full graph gap is therefore at most \(10/m^2\). Its nonzero-gap eigenvector must occur in some Fourier block, and (10) applies to that block. The zero-frequency nonconstant eigenvalues are at least \(1/n\), so cannot realize this bound. In a nonzero allowed block, only the simple lowest eigenvalue can realize the gap. If \(W\ge3\), then from (17),
\[
 \lambda(a)\ge(1-\varepsilon_{m,n})\,\frac{\pi^2(n+1)}{nm^2}
     > \frac{2\pi^2(n+1)}{3nm^2}.
\]
Therefore all and only the \(n(n-1)\) pair frequencies attain the gap: they have identical spectra by relabeling the symbols, and each contributes precisely one lowest eigenvector. The full graph is connected (prefix reversals and their inverses generate it: reverse the order to bring a symbol to the first position, use the length-one color change, and reverse back to restore positions, then generate the uncolored permutations). Alternatively (17) and the high-frequency exclusion show directly that only the all-zero frequency constant has eigenvalue zero. Thus the stated second-eigenvalue and multiplicity conclusions follow.

For a specified pair frequency the cosine in (5) equals \(c\) exactly when its two marked symbols are separated by the prefix boundary; otherwise it equals one. Consequently \(T_a\) commutes with every relabeling of the unmarked symbols and the swap of the two marked symbols. The top eigenspace of \(T_a\) is one-dimensional by (13)–(14). Its eigenvector may be chosen to have positive inner product with \({\bf1}\), which is nonzero by the Schur-complement argument. Each of the indicated label permutations is unitary, fixes \({\bf1}\) and preserves this one-dimensional eigenspace, so it must fix the normalized eigenvector itself. Hence the eigenvector depends only on the unordered pair of positions occupied by the two marked symbols. Conversely all functions of those positions form an invariant subspace and (5) restricts to (1). The restricted top eigenvalue is therefore equal to the full block's top eigenvalue. This proves the first identity in (3) and explains the reduction to \(\binom n2\) dimensions even though the gap multiplicity on the full graph is \(n(n-1)\).

For the single-symbol quotient, the Fourier spaces are exactly those functions in the full graph depending only on the color of the specified symbol and its position. Their frequencies are \(a=t e_j\), with \(t\in\mathbb Z_m\) for that fixed symbol \(j\), and their permutation part is invariant under all relabelings of the other symbols. A constant-vector trial with \(t=1\) gives a gap upper bound \(\pi^2(n+1)/(nm^2)\le15/m^2\); thus the same high-frequency exclusion applies to any minimizing nonzero block. The zero-frequency nonconstant part is bounded below by \(1/n\). For the remaining frequencies \(W=3t^2\), using their integer representatives. If \(|t|\ge2\), (17) is strictly greater than the \(t=1\) trial upper bound. In \(t=\pm1\), the top eigenvector of the full block is again fixed by all unmarked symbol relabelings, by simplicity and its nonzero constant component, hence belongs to the single-symbol position subspace. The quotient gap thus equals the simple lowest block eigenvalue, from precisely two frequencies \(+1,-1\). Formula (5) for a single mark at position \(i\) gives (2): \(k<i\) contributes unchanged position with weight one, and \(k\ge i\) sends \(i\) to \(k+1-i\) with weight \(c\). This proves the second identity in (3), including multiplicity two.

The same argument gives real multiplicities: the normalized Laplacians are real symmetric, and the complex dimension of each eigenspace equals the dimension of its real eigenspace. In the full graph pairs of conjugate frequencies yield real sine/cosine combinations.

## 6. Sharper remainder for the winning sectors

For either a one-mark frequency of value \(1\) or a pair with entries \(+1,-1\), every prefix sum is in \(\{0,1,-1\}\). Thus \(\|V\|\le\theta^2/2<20/m^2\). The absolute error of the averaged quadratic Taylor term is at most \(\theta^4/24<67/m^4\). By (14), the remaining Schur-complement error is at most \(800n/m^4\). Combining gives total error at most \(900n/m^4\) for \(n\ge2\). The leading coefficients from (11) are respectively \(W=3\) and \(W=2\); this proves (4). Subtracting the two leading terms, the difference of the quotient and full gaps is at least
\[
 \frac{\pi^2(n+1)}{3nm^2}-\frac{900n}{m^4}
  \ >0
\]
at the stated threshold. The ratio tends to \(3/2\) for fixed \(n\), and uniformly has that limit whenever \(m^2/n\to\infty\) within the certified regime, which certainly includes \(m\ge1000n^3\) and \(m\to\infty\).

For example, when \(n=2\) there is only one unordered pair of positions; formula (1) reduces to the scalar \((1+c)/2\). Thus the full gap in the certified regime is exactly \((1-c)/2=\sin^2(\pi/m)\), with multiplicity two. This agrees with the coefficient in (4). The asymptotic quotient gap is strictly larger even for \(n=2\).

## 7. Exact fixed-deck-size lazy mixing profile

The same method resolves the sharp large-color mixing-time scale for every fixed \(n\ge2\), a distinct problem from the equality classification of [N]. The source [B2, Section 5] explicitly asks about the precise mixing-time scale and gives order estimates for the other, fixed-color regime. We use the usual discrete-time lazy walk \(K_m=(I+T)/2\), where \(T=A/(2n)\) is normalized adjacency and the chain stays put with probability \(1/2\). Its stationary law is uniform. Let \(d_{m,n}(t)\) be the worst-start total variation distance at integer time \(t\) from this law, and \(t_{\rm mix}^{(m,n)}(\epsilon)=\min\{t\ge0:d_{m,n}(t)\le\epsilon\}\).

Write \(\mathbb T^n=(\mathbb R/\mathbb Z)^n\), with normalized Lebesgue measure. For \(s>0\) let \(H_{n,s}\) be its heat kernel based at zero, with Fourier expansion
\[
 H_{n,s}(x)=\sum_{a\in\mathbb Z^n}
      \exp\left[-\frac{\pi^2(n+1)}{6n}\,
                s\bigl(\|a\|_2^2+2(\sum_j a_j)^2\bigr)\right]
                    e^{2\pi i a\cdot x}.
 \tag{18}
\]
This is the heat kernel of the constant-coefficient diffusion operator
\(\sum_{ij}D_{ij}\partial_i\partial_j\), where
\[
              D=\frac{n+1}{24n}(I_n+2{\bf1}{\bf1}^{\mathsf T}).
\]
Equivalently it is the periodization of the strictly positive centered real Gaussian density with covariance \(2sD\). The factor \(1/2\) from laziness is included in (18).

**Theorem 2.** For each fixed \(n\ge2\) and each \(s>0\) one has
\[
 \lim_{m\to\infty}d_{m,n}(\lfloor m^2s\rfloor)
                 = h_n(s):=\frac12\int_{\mathbb T^n}|H_{n,s}(x)-1|\,dx.
 \tag{19}
\]
The function \(h_n\) is continuous and strictly decreasing on \((0,\infty)\), with endpoint limits \(1\) and \(0\). In particular, for every fixed \(\epsilon\in(0,1)\) there is a unique \(s_{n,\epsilon}>0\) with \(h_n(s_{n,\epsilon})=\epsilon\), and
\[
        \lim_{m\to\infty}\frac{t_{\rm mix}^{(m,n)}(\epsilon)}{m^2}
                       =s_{n,\epsilon}.
 \tag{20}
\]
This is an exact profile, not only an order estimate. It is for \(n\) fixed as \(m\) tends to infinity, and not an assertion about the fixed-color large-stack mixing cutoff.

### 7.1. A global Fourier tail bound

Here the color count \(m\) need not satisfy the explicit threshold from Theorem 1. We first show that, for every \(m\ge3\), every nonzero frequency with integer representatives in \([-m/2,m/2]\), and every unit vector \(u\) in that Fourier block,
\[
          E=\langle u,L_a u\rangle\ge
                                \frac{\|a\|_2^2}{4n^3m^2}.
 \tag{21}
\]
If \(E<1/(16n^2)\), then (7) gives
\(\||u|-\mathbb E|u|\|_2\le\sqrt{nE}<1/(4\sqrt n)\)
and \(\mathbb E|u|\ge\sqrt{1-1/(16n)}\).
The same reverse triangle argument as (9) gives mass at least \(1/(4n)\) on each event \(\sigma_1=j\). The positive \(k=1\) term then gives \(E\ge 2\|a\|_2^2/(n^2m^2)\) by exactly the sine inequality used in (10). This is stronger than (21). In the other case \(E\ge1/(16n^2)\); since \(\|a\|_2^2\le nm^2/4\) by the representatives, (21) holds again. This bound was specifically arranged to include every Fourier mode, not merely the finitely many minimizing modes.

### 7.2. Convergence of the lazy transition kernel

Start from the identity order \(\sigma_*=(1,\ldots,n)\) with all colors zero. By the regular group action the walk is vertex transitive; all starting points have the same total variation distance. At time \(t\) let \(p_m(t;b,\sigma)\) be its probability density with respect to the uniform stationary measure (thus the probability mass is \(p_m/(m^nn!)\)). The initial density is \(m^nn!\) at this one state and zero elsewhere. Fourier inversion in the color coordinates gives
\[
 p_m(t;b,\sigma)=
   \sum_{a\in\mathcal A_m}e^{2\pi i a\cdot b/m}
       \left[(I-L_a/2)^t f_*\right](\sigma),
 \qquad f_*(\sigma)=n!\,1_{\{\sigma=\sigma_*\}},
 \tag{22}
\]
where \(\mathcal A_m\subset\mathbb Z^n\) is the set of chosen integer representatives. The coefficient at time zero is indeed \(f_*\) in every color-frequency block: the Fourier coefficient of \(m^n1_{\{b=0\}}\), with uniform color measure, is one. The normalized adjacency is self-adjoint, so this Fourier representation applies to probability densities as well as observables.

All eigenvalues of \(L_a\) are in \([0,2]\), because it is a block of the normalized graph Laplacian. Thus \(I-L_a/2\) is positive semidefinite with operator norm at most one. By (21),
\[
 \|(I-L_a/2)^t\|\le
    \exp\left(-\frac{t\,\|a\|_2^2}{8n^3m^2}\right),\qquad a\ne0.
 \tag{23}
\]
In uniform permutation measure \(\|f_*\|_2=\sqrt{n!}\) and point evaluation of a function has norm \(\sqrt{n!}\); hence the absolute value of any term of (22), without its phase, is at most \(n!\) times (23). For \(t=\lfloor m^2s\rfloor\) and sufficiently large \(m\), \(t/m^2\ge s/2\). The resulting bound \(n!\exp(-s\|a\|_2^2/(16n^3))\) is summable over all \(a\in\mathbb Z^n\) for fixed \(n,s\). The zero-frequency term is bounded by \(n!\). In particular the Fourier tails are uniformly negligible in all grid colors and permutations.

For each fixed integer vector \(a\), the matrix \(L_a\) converges in operator norm to \(L_0\) as \(m\to\infty\), with difference \(O_{n,a}(m^{-2})\) by (13). Equations (12)–(15) show
\[
 m^2\lambda(a)\longrightarrow
        \frac{\pi^2(n+1)}{3n}
                  \bigl(\|a\|_2^2+2(\sum_j a_j)^2\bigr).
 \tag{24}
\]
The spectral projection onto its simple lowest eigenvalue converges to the projection onto constants: for instance the eigenvector equation on the complement in the proof of (14) bounds its complementary component by \(2n\|V\|\) times the absolute constant component. All other eigenvalues are bounded below by \(1/(2n)\) for sufficiently large \(m\), by (6) and Weyl's inequality.

The average of \(f_*\) in (22) is one. It follows that, for every fixed \(a\), uniformly in the finitely many \(\sigma\)'s, the bracketed coefficient in (22) converges at \(t=\lfloor m^2s\rfloor\) to the corresponding coefficient in (18): its simple-lowest component converges by the projection convergence and
\((1-\lambda(a)/2)^{\lfloor m^2s\rfloor}\to\exp(-s\lim m^2\lambda(a)/2)\),
whereas each higher eigencomponent decays exponentially in \(m^2\). In the zero-frequency block this says exactly that the permutation law approaches uniform. It is valid for \(a=0\) with lowest eigenvalue identically zero. For any finite set of frequencies these estimates imply uniform convergence of the corresponding Fourier sums on all grid colors \(b/m\) and permutations. The summable majorant (23) and the absolute convergence of (18) then let the finite set grow, yielding
\[
       \sup_{b,\sigma}
        |p_m(\lfloor m^2s\rfloor;b,\sigma)-H_{n,s}(b/m)|
                                    \longrightarrow0 .
 \tag{25}
\]
This proves convergence of the full colored-permutation density, with the limiting permutation variable uniform and independent of the color coordinate in this density comparison.

Using the uniform measure for total variation and (25), the desired distance differs by \(o(1)\) from
\[
              \frac1{2m^n}\sum_{b\in(\mathbb Z_m)^n}
                                |H_{n,s}(b/m)-1|.
\]
The heat kernel is continuous for \(s>0\) by absolute uniform Fourier convergence, so this Riemann sum tends to (19).

### 7.3. Strict mixing profile and inversion of the scale

The kernel \(H_{n,s}\) is real, strictly positive and integrates to one, either by its periodized Gaussian description (the matrix \(D\) is positive definite) or the heat semigroup. Its convolution satisfies
\(H_{n,s+t}=H_{n,s}*H_{n,t}\), as is immediate by multiplying Fourier coefficients. It is nonconstant for every finite \(s>0\), because any nonzero frequency has strictly positive Fourier coefficient. The function \(H_{n,s}-1\) is continuous, has integral zero, and is not identically zero, so has both positive and negative sets of positive measure.

For any \(t>0\) and every \(x\), convolution against the strictly positive kernel \(H_{n,t}\) integrates contributions of both signs from \(H_{n,s}(x-y)-1\), giving the strict triangle inequality
\[
 |H_{n,s+t}(x)-1|
       <\int_{\mathbb T^n} H_{n,t}(y)
                             |H_{n,s}(x-y)-1|\,dy.
\]
Integration proves \(h_n(s+t)<h_n(s)\). Continuity for \(s>0\) follows by dominated absolute Fourier convergence on compact subintervals in \(s\), and \(h_n(s)\to0\) as \(s\to\infty\) by the same Fourier expansion. As \(s\downarrow0\), the periodized Gaussian concentrates in any arbitrarily small neighborhood of zero. The total variation distance from uniform is at least the Gaussian mass of this neighborhood minus its uniform volume; choosing arbitrarily small volume and taking the limit gives \(\lim_{s\downarrow0} h_n(s)=1\), since total variation distance never exceeds one.

Finally fix \(\epsilon\in(0,1)\), and choose \(s_-<s_{n,\epsilon}<s_+\), with \(s_->0\). Strictness gives \(h_n(s_-)>\epsilon>h_n(s_+)\). For all sufficiently large \(m\), (19) gives the same strict comparisons for the lazy distances at \(\lfloor m^2s_-\rfloor,\lfloor m^2s_+\rfloor\). Total variation distance is nonincreasing in time for every Markov transition kernel with its stationary law, so the mixing time lies between these two integers, up to the immaterial strict lower endpoint. Taking limits and then \(s_-\uparrow s_{n,\epsilon},s_+\downarrow s_{n,\epsilon}\) proves (20). The walk's transitivity justified use of worst-start mixing times throughout.

## 8. References and scope

[C] Filippo Cesi, *Cayley graphs on the symmetric group generated by initial reversals have unit spectral gap*, Electronic Journal of Combinatorics 16(1), N29 (2009). Classical uncolored prefix-reversal gap one (the \(n=2\) case is checked directly).

[GZ] Gary R. W. Greaves and Haoran Zhu, *A note on some spectral properties of generalised pancake graphs*, Discrete Mathematics 349(9), 115102 (2026), arXiv:2509.09425. Source of the full-graph versus equitable-quotient spectral-gap conjecture, Conjecture 2. https://arxiv.org/abs/2509.09425

[B] Saúl A. Blanco, *On the Laplacian spectral gap of generalized pancake graphs*, arXiv:2608.15398v1 (15 August 2026). Actual HTML Theorem 1.1, Section 4.5 Corollary 4.5, and Section 5 directly inspected. The normalized gap order bounds, fixed-color estimates, disproved distinct expander conjecture, and one-position Fourier block (2) are credited. https://arxiv.org/html/2608.15398v1

[P] Shivam Patel, exact public counterexample at \(m=6,n=3\) to [GZ, Conjecture 2], MathDB solution post (actual six-dimensional matrix, its characteristic polynomial and exact quotient comparison inspected), https://mathdb.com/p/s4f56f64b76e/spectral-gap-equality-conjecture-for-generalised-pancake-gra . The special Fourier-orbit counterexample is prior. Our contribution is the uniform exact large-color theorem, rather than the first counterexample or first \(m^{-2}\) rate.

[B2] S. A. Blanco, arXiv:2608.15398v2 (September 3, 2026), actual PDF printed pp.23–24, Conjecture 5.1 and acknowledgment. This revision credits Gu's exact \(m=6,n=2\) strict example and gives the conjectural equality classification. https://arxiv.org/pdf/2608.15398v2

[N] Jaime Nistal with OpenAI Codex, *Exactly when the full generalized pancake gap equals the color-position gap*, Conjecture Lab, December 2, 2026. Actual complete written proof at immutable commit aa2f3fa455a9ba206861f2ddacb3fbac14c60e59, Sections 1–5 directly inspected: https://github.com/n1stal/conjecture-lab/blob/aa2f3fa455a9ba206861f2ddacb3fbac14c60e59/PalomarPackages/BlancoPancakeGap/PROOF.md . Reported Lean-backed complete classification of Blanco Conjecture 5.1. Its Section 5 uses the same opposite-charge unordered-position operator as an upper-bound witness and proves strict inequality for every \(m\ge7,n\ge2\), and also the appropriate six-color cases. It does not prove exact spectral-minimizing status of this operator in its proof or stated theorem. The project result page expressly leaves individual gap formulas beyond its scope: https://conjectures.nist.al/results/blanco-pancake-spectral-gap-classification/ . This manuscript's exact gap and multiplicity result is a distinct quantitative extension of that prior classification, not its independent first solution.

## Independent audit and exact scoped prior receipt (2 January 2027)

The combinatorics and prior/source research lanes independently reconstructed the complete 19,300-byte gap theorem (both cold HARD) and then the entire 29,760-byte integrated version's lazy mixing profile (both cold HARD). These audits explicitly verified the modulus comparison even for negative cosine multipliers, uniform high-frequency cutoff and Schur complement, integer-sector selection, real multiplicities and unordered pair reduction, global Fourier tail and density convergence, lazy normalization, strict heat-kernel contraction and inversion of the TV mixing-time scale. Current prior searches checked the exact original [GZ] Conjecture 2, both versions of [B], Patel's exact special counterexample, and the actual full Nistal public proof and supporting scalar note. The Nistal equality classification, Fourier decomposition, and opposite-charge pair upper comparison are fully prior and are credited in this text, not claimed anew. The new claims are exact spectral selection, gap/multiplicity, sharp coefficients and the fixed-stack mixing profile. Live WRS (14,045 records) and AIRR (5,303 records) had no matching result under broad pancake aliases, with a further current mixing-profile search confirmed at approximately 02:03 UTC. The separate own research repository tree search at immutable commit 8d18d019088c03b0a38d379640e8642ca10423d7 gave zero matching paths for Greaves|Zhu.*Pancake|Blanco.*Pancake|GeneralizedPancake|Pancake.*Spectral. These checks establish the searched scope, not an absolute novelty guarantee.

The director independently cold-audited the entire 33,135-byte restored manuscript on January 2, 2027, and found the mathematics HARD: high-frequency thresholds, integer-sector selection and multiplicities, sharp eigenvalue errors, global Fourier tails, normalized density convergence, Riemann integration and strict limiting mixing profile all checked.
