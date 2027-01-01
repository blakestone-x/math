# A single photon in the environment: exact single-use quantum-capacity positivity at every positive input-energy budget

## Abstract

The finite-Fock pure environment positivity classification in the companion [1] used a two-use coherent-information witness for the fixed single-photon environment \(|1\rangle\) at arbitrary transmissivity below one half. We complete its single-use problem, including irrational transmissivities and arbitrarily small positive mean input energy. The key is to construct a pure signal whose receiver output has an exact kernel and whose complementary output is faithful. A compactly supported distribution, continued from the beta-integral density, produces an explicit Bargmann entire function. Its two output support equations differ by the irrational ratio of the beam-splitter intensities; the receiver equation has a degree-two entire solution, while the complement equation has no nonzero entire solution. A logarithmic rare-letter entropy formula, valid in infinite-dimensional output spaces, converts this support asymmetry into positive coherent information. At rational transmissivities an elementary finite-Fock support construction handles the same problem at arbitrarily low mean input energy. The irrational construction can itself be approximated by a finite Fock cutoff while preserving strict positivity and the energy constraint.

Consequently, for *every pure environment of finite Fock support* and every positive input-energy budget, strictly positive unassisted quantum capacity is equivalent to strictly positive single-use coherent information; the exact sign classification is the one in [1]. This is a bosonic continuous-variable counterpart, in the finite pure Fock class, of the single-use positivity result of Xiong–Kim–Zhao–Fei [3] for finite discrete quantum convolution. No claim of additivity, optimal rate, or a general infinite-Fock-environment theorem is made.

## 1. Model and exact result

With signal and pure fixed environment in single-mode Fock spaces, let \(N_{\tau,\psi}\) be the receiver channel of the beam splitter
\[
 a^\dagger\mapsto t b^\dagger+r e^\dagger,\qquad
 f^\dagger\mapsto r b^\dagger-t e^\dagger,\qquad
 t=\sqrt{\tau},\ r=\sqrt{1-\tau}.
 \tag{1}
\]
The complement \(M_{\tau,\psi}\) is the discarded output; each channel use has a fresh independent pure environmental state. Write \(H=a^\dagger a\). For \(E>0\), define
\[
 Q_E^{(1)}(N)=
 \sup_{\rho:\operatorname{Tr}(H\rho)\le E} I_c(\rho,N),
 \qquad I_c(\rho,N)=S(N(\rho))-S(M(\rho)).
\]
As usual \(Q_E(N)\ge Q_E^{(1)}(N)\); see the energy-constrained coding formula in [2, Eq. (5)–(6)].

**Theorem 1.** Let \(0<\tau<1\) and \(\psi=|1\rangle\). For every \(E>0\),
\[
 Q_E^{(1)}(N_{\tau,1})>0\quad\Longleftrightarrow\quad
 Q_E(N_{\tau,1})>0\quad\Longleftrightarrow\quad \tau\ne\tfrac12.
 \tag{2}
\]
The one-use positivity can be witnessed by a mixture of two pure signals in a common finite-dimensional Fock cutoff, with strictly smaller mean input energy than \(E\).

The previously established finite-support classification [1] now has the following strengthened form.

**Corollary 2.** Let \(\psi=\sum_{j=0}^n c_j|j\rangle\) be normalized, \(c_n\ne0\). For every \(E>0\) and \(0<\tau<1\), the positivity statements \(Q_E^{(1)}(N_{\tau,\psi})>0\) and \(Q_E(N_{\tau,\psi})>0\) are equivalent. Both hold exactly in the following cases:
- \(1/2<\tau<1\), irrespective of \(\psi\);
- \(0<\tau<1/2\) and \(n\ge1\);
- \(\tau=1/2\) and at least one even and one odd coefficient of \(\psi\) are nonzero.

Every one-use positive case admits a finite-Fock signal mixture with strict energy margin. At \(\tau=0\) the channel is constant; at \(\tau=1\) a nontrivial sufficiently rare two-number-state mixture gives positive coherent information at every \(E>0\). The zero statements remain the pure-loss and parity-symmetric antidegradability results already known [2, Theorem 1, Eq. (7)].

The proof of the new content is §§2–5; the other cases of the corollary use the elementary one-use constructions in [1]. We first establish an entropy lemma to avoid an unjustified finite-dimensional perturbation formula at an infinite-rank output.

## 2. Exact logarithmic Holevo coefficient on a separable output space

For density operators \(A,B\) with finite von Neumann entropies on a separable Hilbert space, put
\[
 \chi_\epsilon(A,B)=
 S((1-\epsilon)A+\epsilon B)-(1-\epsilon)S(A)-\epsilon S(B),
 \qquad 0<\epsilon<1.
\]
This is the Holevo information of a binary ensemble. In all applications below the output mean photon number is finite, so the displayed entropies are finite by the thermal maximum-entropy estimate. More generally the entropy of the mixture of two finite-entropy density operators is finite by the binary mixing bound.

The coefficient in the following lemma also follows directly from Audenaert's endpoint telescopic relative entropy formula [9, Theorem 1, Eq. (13)] and the binary Holevo relative-entropy identity. We include an independent finite-projection argument to make the infinite-dimensional step explicit; this is not a new entropy theorem.

**Lemma 3.** With \(P_0\) the projection onto \(\ker A\),
\[
 \lim_{\epsilon\downarrow0}
 \frac{\chi_\epsilon(A,B)}{\epsilon\log_2(1/\epsilon)}
   =\operatorname{Tr}(P_0 B). \tag{3}
\]
In particular the limit is zero when \(A\) is faithful, without any requirement that \(D(B\|A)\) be finite.

**Proof.** First suppose \(B\) is supported in a finite-dimensional subspace \(F\) invariant under \(A\). The decomposition \(F\oplus F^\perp\) block-diagonalizes both \(A\) and the average state, with outside block \((1-\epsilon)A_{F^\perp}\). On \(F\) the zero eigenvalues of \(A_F\) acquire first derivatives equal to the eigenvalues of \(P_{\ker A_F}B P_{\ker A_F}\), by finite-dimensional Hermitian perturbation theory. The corresponding contribution to the entropy is
\(\epsilon\log_2(1/\epsilon)\operatorname{Tr}(P_{\ker A_F}B)+O(\epsilon)\).
The old nonzero eigenvalues change by \(O(\epsilon)\). The outside subnormalized entropy changes by \(O(\epsilon)\) as well: for a positive trace-class \(C\) of finite entropy,
\[
 -\operatorname{Tr}((1-\epsilon)C\log_2((1-\epsilon)C))
 =-(1-\epsilon)\operatorname{Tr}(C\log_2 C)
 -(1-\epsilon)\log_2(1-\epsilon)\operatorname{Tr}C.
\]
Subtracting the two affine entropy terms proves (3) for this restricted \(B\), even if \(A_F\) has trace less than one or is zero.

For arbitrary \(B\), choose an increasing sequence of finite-rank spectral-basis projections \(Q_j\to I\) strongly for \(A\), including a basis of its possibly infinite-dimensional kernel. Such a sequence exists because \(A\) is positive compact on a separable Hilbert space. Each \(Q_j\) commutes with \(A\), and
\[
 B_j=Q_j B Q_j/\operatorname{Tr}(Q_j B),\qquad
 \delta_j=\tfrac12\|B-B_j\|_1\longrightarrow0
\]
for all sufficiently large \(j\) (when the denominator is positive). The binary classical-quantum states corresponding to \((A,B)\) and \((A,B_j)\) at the same probability \(\epsilon\) have trace distance \(\epsilon\delta_j\), with convention \(\tfrac12\|\cdot\|_1\). Since \(\chi=H(X)-S(X|Y)\) and the classical register \(X\) is of dimension two, Winter's finite-register conditional entropy continuity bound [4, Lemma 2] gives, for \(d_j=\epsilon\delta_j\),
\[
 |\chi_\epsilon(A,B)-\chi_\epsilon(A,B_j)|
 \le 2d_j\log_2 2+(1+d_j)h_2\left(\frac{d_j}{1+d_j}\right). \tag{4}
\]
This bound depends only on the dimension of \(X\), even when the conditioning output \(Y\) is infinite-dimensional. Equivalently one may obtain the version used here by applying the finite-dimensional bound to compressions of \(Y\) with a one-dimensional remainder flag and taking the limit of the binary mutual informations. For fixed \(j\), divide by \(\epsilon\log_2(1/\epsilon)\) and let \(\epsilon\) decrease to zero: the right-hand side has limit \(\delta_j\). The first step of the proof gives the exact limit for \(B_j\), and its kernel trace converges to that of \(B\). Then let \(j\to\infty\), proving (3). \(\square\)

This lemma is the infinite-dimensional version of the logarithmic leakage argument needed here; the entropy endpoint formula is credited to Audenaert [9], and the channel positivity applications to Siddhu [5] and Singh–Datta [6]. For two pure signals \(g,h\) of finite mean energy and a pure finite-energy environment, each of the two joint outputs is pure, so the receiver and discarded entropies coincide for each input letter. Therefore, without assuming that the two input vectors are orthogonal,
\[
 \begin{split}
 I_c((1-\epsilon)|g\rangle\langle g|+\epsilon|h\rangle\langle h|,N)
 &=\chi_\epsilon(N(g),N(h))-\chi_\epsilon(M(g),M(h)),\\
 \lim_{\epsilon\downarrow0}
 \frac{I_c}{\epsilon\log_2(1/\epsilon)}
 &=\operatorname{Tr}(P_{\ker N(g)}N(h))
      -\operatorname{Tr}(P_{\ker M(g)}M(h)).
 \end{split} \tag{5}
\]
Here writing \(N(g)\) means \(N(|g\rangle\langle g|)\), and likewise for the other terms. A strict support advantage is sufficient. In particular a nonzero kernel on the receiver intersecting the second receiver state and a faithful first complementary output suffice. No relative-entropy finiteness of the latter pair is needed.

## 3. Rational transmissivities below balance: small-energy finite-Fock witness

Let \(0<\tau<1/2\) be rational. Write \(\tau=k/(m+1)\) with integers \(m,k\) and, by multiplying numerator and denominator by a common integer if needed, choose \(2\le k<(m+1)/2\). For signal \(|m\rangle\) with one-photon environment the joint total is \(m+1\). The coefficient of normalized output \(|j,m+1-j\rangle\) comes from
\[
 \frac{(t b^\dagger+r e^\dagger)^m(r b^\dagger-t e^\dagger)}
 {\sqrt{m!}}|0,0\rangle .
\]
The two terms at an interior index have opposite signs and their positive amplitude ratio is \(j r^2/((m-j+1)t^2)\); they cancel exactly at \(j=(m+1)\tau=k\). The two endpoint coefficients are nonzero. Thus the anti-diagonal of the \((m+2)\times(m+2)\) coefficient matrix has exactly one missing entry, row \(k\), column \(m+1-k\).

To achieve arbitrarily small input energy use the pure reference
\[
 g_d=\frac{|0\rangle+d|m\rangle}{\sqrt{1+|d|^2}},\qquad d\ne0 .
 \tag{6}
\]
The vacuum signal term with environment \(|1\rangle\) contributes only at total photon number one: rows and columns zero and one. It touches neither row \(k\) nor column \(m+1-k\), which are at least two. The output coefficient matrix of (6) still has exactly these zero row and column. Delete them. Reversing the remaining column indices makes the surviving \((m+1)\times(m+1)\) matrix triangular with nonzero diagonal, since all nonzero highest-total anti-diagonal entries survive and all lower-total entries lie on the same strict side. Hence the receiver support is every number state from \(0\) through \(m+1\) except \(k\), and the discarded support is every such state except \(m+1-k\).

Take \(h=|k-1\rangle\). Its joint total with the environment is \(k\), and the coefficient of \(|k,0\rangle\) is \(\sqrt{k}\,t^{k-1}r\ne0\). Its receiver output therefore has positive mass outside the reference support; its discarded output has no mass outside the reference support because \(m+1-k>k\). Formula (5) (or the finite-dimensional special case) proves positive coherent information for sufficiently small \(\epsilon>0\).

For every energy budget \(E>0\), first choose \(d\ne0\) with \(m|d|^2/(1+|d|^2)<E/2\). Next choose \(\epsilon\) small enough both for strict positivity and for the energy
\[
 (1-\epsilon)\frac{m|d|^2}{1+|d|^2}+\epsilon(k-1)<E.
\]
This proves the required strict-energy one-use statement for every rational subhalf transmissivity, not merely an open dense set or a finite block with padding.

## 4. Irrational transmissivities: a distributional Bargmann support construction

Fix irrational \(T=\tau\in(0,1/2)\), \(R=1-T\), \(t=\sqrt T\), \(r=\sqrt R\). Put \(\gamma=-1/T\), which is irrational. We use the standard Bargmann representation of single-mode Fock space:
\[
 \mathcal F=\{g\text{ entire}:\|g\|_{\mathcal F}^2
   =\pi^{-1}\int_{\mathbb C}|g(z)|^2 e^{-|z|^2}\,d^2z<\infty\},
 \quad |m\rangle\leftrightarrow z^m/\sqrt{m!}.
\]
Creation is multiplication by \(z\); annihilation is differentiation. In this representation the two-mode isometry for a one-photon environment maps
\[
 g(z)\longmapsto
 G(b,e)=(r b-t e)\,g(t b+r e). \tag{7}
\]
This follows directly from (1); the linear transformation of \(b,e\) is an orthogonal change of the Gaussian Bargmann integration variables and hence unitary on the two-mode space.

### 4.1. Compact distribution and small-energy probe

Let \(\mu_\gamma\) be the compactly supported distribution on \([-1,1]\) obtained by meromorphic continuation of the locally integrable density \((1-s^2)^\gamma{\bf 1}_{(-1,1)}(s)\) from \(\operatorname{Re}\gamma>-1\). This continuation can be constructed by partitioning at the two endpoints and Taylor-subtracting the smooth test function times the nonvanishing factor \((1+s)^\gamma\) or \((1-s)^\gamma\) there. The integrals of the subtracted monomials have only simple poles at \(\gamma=-1,-2,\ldots\), and by subtracting enough terms one covers any fixed bounded left half-strip. This gives the usual meromorphic distributions \((1-s^2)_+^\gamma\), supported on the closed interval. Our \(\gamma\) is irrational, so it is not a pole. On every compact subinterval of \((-1,1)\) its density remains the nonzero smooth function \((1-s^2)^\gamma\).

For \(\operatorname{Re}\gamma>0\) elementary differentiation of the density gives
\[
 (1-s^2)\mu_\gamma'=-2\gamma s\mu_\gamma.
\]
The two sides extend meromorphically as distributions by the construction just given; the identity theorem extends their equality to every nonpole. With \(\gamma=-1/T\) we have the exact global distribution identity
\[
 (1-s^2)\mu_\gamma'=\frac{2s}{T}\mu_\gamma. \tag{8}
\]
In particular no endpoint boundary terms are discarded, which is essential since the naive integral of the continued density diverges for this \(\gamma\).

For any scale \(L>0\), let
\[
 g_L(z)=\langle\mu_\gamma(s),e^{Lsz}\rangle . \tag{9}
\]
The pairing of a compactly supported distribution with a smooth function is interpreted using any cutoff equal to one near its support. The resulting function is entire. Indeed a compact distribution has finite order \(p\), so on a compact neighborhood of its support its action is bounded by a fixed finite sum of sup norms of test derivatives; local uniform convergence of the exponential power series allows differentiation in \(z\). Consequently for every fixed \(L\le1\), every \(j\ge0\), and a sufficiently large fixed radius, say \(2\), enclosing that neighborhood, there are constants \(C_j\) depending on \(\mu_\gamma,j\) but not \(L\) such that
\[
 |g_L^{(j)}(z)|\le C_j L^j(1+|z|)^p e^{2|\operatorname{Re}z|}. \tag{10}
\]
This follows by differentiating \(j\) times in \(z\), obtaining \((Ls)^j e^{Lsz}\), then taking at most \(p\) derivatives in \(s\). Terms in those derivatives have at most polynomial degree \(p\) in \(z\), with all remaining bounded factors uniform for \(L\le1\). The Gaussian Bargmann integral of the squared right-hand side is finite. Thus \(g_L\) belongs to \(\mathcal F\), its derivative belongs to \(\mathcal F\), and indeed all number moments are finite by the same estimate with polynomial powers of \(z\) and derivatives.

The value at zero is nonzero:
\[
 g_L(0)=\langle\mu_\gamma,1\rangle
 =\frac{\sqrt\pi\,\Gamma(\gamma+1)}{\Gamma(\gamma+3/2)}\ne0. \tag{11}
\]
The equality is the beta-integral for \(\operatorname{Re}\gamma>-1\), continued meromorphically; the gamma function has no zeros and neither argument is an integer pole because \(\gamma\) is irrational. Equivalently, after normalization to constant coefficient one, the entire function is explicitly
\[
 \frac{g_L(z)}{g_L(0)}
   =\sum_{j=0}^\infty
      \frac{(Lz)^{2j}}{4^j j!(\gamma+3/2)_j}, \tag{12}
\]
where \((a)_j=a(a+1)\cdots(a+j-1)\) is the rising factorial, \((a)_0=1\). This follows by the beta moment formula for \(s^{2j}\) and the vanishing of odd moments, using the same continuation. No denominator vanishes. Formula (12) is an alternative description of the explicitly specified signal state, not a numerical approximation.

Normalize \(g_L\) in \(\mathcal F\) to define \(\widehat g_L\). As \(L\downarrow0\), (9) converges pointwise to the nonzero constant (11), and (10) gives dominated convergence of the Gaussian norm. The derivative norm tends to zero by the \(j=1\) factor \(L\) in (10). Therefore the physical mean signal photon number obeys
\[
 \langle\widehat g_L,H\widehat g_L\rangle
    =\|g_L'\|_{\mathcal F}^2/\|g_L\|_{\mathcal F}^2\longrightarrow0. \tag{13}
\]
We may make the reference input energy arbitrarily small without changing the support argument below.

### 4.2. Pairing with a general Bargmann vector

For a vector \(v=\sum_{j\ge0}v_j|j\rangle\), define its conjugate-coefficient entire function
\[
 F_v(w)=\sum_{j\ge0}\bar v_j\,w^j/\sqrt{j!}.
\]
Thus \(\langle v,e^{wz}\rangle_{\mathcal F}=F_v(w)\), and
\(\langle v,z e^{wz}\rangle_{\mathcal F}=F_v'(w)\) using the inner product conjugate linear in \(v\). Both identities follow in norm by the Fock expansion of the unnormalized coherent vector, and by differentiation of that vector in \(w\). On any compact set of \(w\) this expansion and its derivatives converge in \(\mathcal F\); equivalently the elementary Bargmann bound is \(|F_v(w)|\le\|v\|e^{|w|^2/2}\). Therefore pairing against the compact distribution in (9) legitimate on all relevant coherent vectors and their derivatives (one can use the vector-valued differentiated power series, uniformly in a compact real \(s\)-interval). In particular it is legitimate for every Hilbert-space vector \(v\), not just polynomials.

A receiver kernel vector is precisely a \(v\) for which the partial inner product \(\langle v|_B G\rangle\) is zero on the discarded Fock space. This is the standard identity
\(\langle v|N(\widehat g_L)|v\rangle=\|\langle v|_B G_{\rm normalized}\rangle\|^2\).
The analogous assertion holds for complement kernel vectors. Multiplying \(G\) by the nonzero scalar used to normalize \(g_L\) does not affect either kernel.

Let \(w(s)=F_v(Lts)\) for the receiver pairing. Substituting (7) and (9) gives the entire discarded-coordinate function
\[
 \langle v|_B G\rangle(e)
 =\left\langle\mu_\gamma,\,
     [r F_v'(Lts)-t e F_v(Lts)]e^{Lrse}\right\rangle .
\]
Since \(F_v'(Lts)=w'(s)/(Lt)\) and
\(\partial_s e^{Lrse}=Lre\,e^{Lrse}\), distributional integration by parts yields
\[
 \langle v|_B G\rangle(e)
 =\frac1{Lrt}
    \left\langle w'\mu_\gamma+T w\mu_\gamma',
                       e^{Lrse}\right\rangle. \tag{14}
\]
In detail the term \(-te\,w\mu_\gamma\) becomes the derivative of the distribution \(w\mu_\gamma\) with factor \(t/(Lr)\); the coefficient of \(w'\mu_\gamma\) is then \(r/(Lt)+t/(Lr)=1/(Lrt)\). This is the exact global distribution identity, including endpoints.

Similarly for the complement pairing let \(w(s)=F_v(Lrs)\). The terms \(r b F_v(Lrs)-t F_v'(Lrs)\) give
\[
 \langle v|_E G\rangle(b)
 =-\frac1{Lrt}
    \left\langle w'\mu_\gamma+R w\mu_\gamma',
                       e^{Ltsb}\right\rangle. \tag{15}
\]
All distributions here have compact support. Their Laplace transforms vanish identically exactly when the distributions vanish, because evaluating on the imaginary axis gives the Fourier transform of a compact distribution and Fourier transformation is injective. Bargmann entire functions are the exact representatives of the paired output vectors, so vanishing of the function is vanishing of that vector. Formulas (14)–(15) therefore identify the full support kernels:
\[
 \begin{array}{ll}
 v\in\ker N(\widehat g_L) &\Longleftrightarrow\
       w'\mu_\gamma+T w\mu_\gamma'=0,\quad w(s)=F_v(Lts),\\
 v\in\ker M(\widehat g_L) &\Longleftrightarrow\
       w'\mu_\gamma+R w\mu_\gamma'=0,\quad w(s)=F_v(Lrs).
 \end{array} \tag{16}
\]

### 4.3. Receiver kernel but faithful complement

The receiver polynomial choice
\[
 w(s)=1-s^2,\qquad F_v(z)=1-\frac{z^2}{L^2T}
\]
solves its full distribution equation in (16), by (8):
\[
 (-2s)\mu_\gamma+T(1-s^2)\mu_\gamma'=0.
\]
It is the Bargmann conjugate of the nonzero finite-Fock vector
\[
 v_B=|0\rangle-\frac{\sqrt2}{L^2T}|2\rangle. \tag{17}
\]
Hence the receiver output support misses this exact direction for every \(L>0\). In fact its kernel is one-dimensional, although only nontriviality is needed: restrict any receiver solution of (16) to the open interval \((-1,1)\), where \(\mu_\gamma\) is a nonzero smooth density, to obtain \(w'= -2s w/(1-s^2)\); the solutions are exactly multiples of \(1-s^2\), and an entire function is uniquely determined by its restriction to that interval.

For the complement, restriction of its equation in (16) to that same interval yields
\[
 (1-s^2)w'(s)+\frac{2R}{T}s\,w(s)=0.
\]
Since the coefficient is smooth throughout the open interval, every solution there is
\(w(s)=C(1-s^2)^{R/T}\). If \(C\ne0\), this function does not extend analytically through \(s=1\), because its finite positive exponent \(R/T=1/T-1\) is not an integer. More explicitly an entire nonzero function vanishing at \(s=1\) must have a positive integer order there, whereas the displayed real-interval function has order exactly \(R/T\) since \((1-s^2)^{R/T}=(1-s)^{R/T}(1+s)^{R/T}\); dividing by any integer power shows the discrepancy. The function \(w(s)=F_v(Lrs)\) is entire, so \(C=0\), and its vanishing on an interval forces \(v=0\). Thus
\[
 \ker N(\widehat g_L)=\mathbb C v_B,\qquad
 \ker M(\widehat g_L)=\{0\}. \tag{18}
\]
This is a support statement about positive trace-class outputs on Fock space, not a uniform spectral lower bound for the faithful complementary density. Its eigenvalues can and do approach zero; Lemma 3 precisely addresses that situation.

## 5. Positive coherent information and finite-Fock approximation

For irrational transmissivity take the reference \(g=\widehat g_L\) just constructed and the second pure signal \(h=|0\rangle\). At vacuum with one-photon environment the receiver output is \(T|0\rangle\langle0|+R|1\rangle\langle1|\), by (1). Its mass in the normalized kernel direction (17) is
\[
 p_B
 =\frac{T}{1+2/(L^4T^2)}
 =\frac{L^4 T^3}{L^4T^2+2}>0. \tag{19}
\]
The complementary kernel is zero. Both first output entropies and both second output entropies are finite since the signals and environment have finite mean photon number under the number-preserving beam splitter. Formula (5) gives
\[
 \lim_{\epsilon\downarrow0}
 \frac{I_c((1-\epsilon)|\widehat g_L\rangle\langle\widehat g_L|
                  +\epsilon|0\rangle\langle0|,N_{\tau,1})}
      {\epsilon\log_2(1/\epsilon)}
 = p_B>0. \tag{20}
\]
Thus positive coherent information follows for sufficiently small \(\epsilon>0\), even though the reference and complementary outputs are infinite rank.

For any prescribed \(E>0\), choose \(L>0\) sufficiently small by (13) so that the mean energy of \(\widehat g_L\) is below \(E/2\); mixing with vacuum only decreases its energy. Fix such an \(L\) and then a sufficiently small positive \(\epsilon\) so that (20) is strictly positive. At this stage the parameters are finite and fixed; no exchange of the limits in \(L,\epsilon\) is required.

Although the analytic reference is generally not of finite Fock cutoff, it can be replaced by one without losing positivity. Let \(g_{L,J}=P_J\widehat g_L/\|P_J\widehat g_L\|\), where \(P_J=\sum_{j=0}^J|j\rangle\langle j|\). As \(J\to\infty\), these vectors converge in norm to \(\widehat g_L\), and their mean photon numbers converge to that of \(\widehat g_L\) by convergence of the finite weighted coefficient sums and of the normalization. Use the two-dimensional purifying reference
\[
 |\zeta_J\rangle
   =\sqrt{1-\epsilon}\,|0\rangle_R\otimes g_{L,J}
       +\sqrt{\epsilon}\,|1\rangle_R\otimes|0\rangle
\]
and its norm limit \(|\zeta\rangle\). Orthogonality of the *reference* labels gives norm one and makes the reduced signal precisely the desired mixture; the signal letters themselves need not be orthogonal. Since the physical channel is trace-norm contractive, the joint reference-receiver output states converge in trace norm. Coherent information equals \(-S(R|B)\) for these states, and (4) with finite reference dimension two gives convergence of the coherent informations. Thus a sufficiently large finite \(J\) maintains a strictly positive value and satisfies the strict energy budget. This proves the complete finite-Fock one-use witness statement without a continuity claim for unconditioned infinite-dimensional entropy.

Together §3 and §§4–5 cover every subhalf transmissivity, rational or irrational. The superhalf one-use positive witness and the balanced zero-capacity statement for \(|1\rangle\) follow from [1, §7 and §6], or directly from the displaced finite-support comparison and swap symmetry. The coherent signal used in that superhalf proof can also be approximated by finite-Fock truncation with strict energy margin using exactly the same finite-reference argument. This establishes Theorem 1. The remaining environments in Corollary 2 already have one-use finite-energy rare-vacuum-mixture proofs in [1, §§3–4,6–7] which fit every \(E>0\) by shrinking the mixing weight; the superhalf coherent letter can again be truncated as above. The known zero-capacity cases give \(Q_E^{(1)}=0\) because a pure input yields zero coherent information. This completes the corollary.

## 6. Consequence: robust and dense positivity for unrestricted pure environments

As a separate topological corollary, fix a strictly positive energy budget and \(0<\tau<1\). For every finite pure Fock environment in the positive region of Corollary 2, the positive one-use witness remains positive in an open trace-norm neighborhood of that environmental density among all normal finite-energy environmental states, including mixed ones. Indeed keep the finite-dimensional-reference input purification fixed; the joint reference-receiver output trace distance is bounded by the trace distance between the two environmental density operators, by unitary invariance, partial trace contraction and multiplication by the fixed pure input. The conditional entropy difference is bounded by (4). For these finite-energy environmental states the finite-reference expression agrees with the usual entropy difference, using a purifying system in the full complement.

It follows in particular that the subset of *pure finite-energy environmental states*, endowed with the topology induced by trace norm, for which \(Q_E^{(1)}>0\) is open and dense: finite-Fock states are norm dense by truncation; they can be perturbed arbitrarily slightly to be nonvacuum below half and mixed-parity at half. Above half every finite-Fock pure environment works. All these perturbed finite-Fock states are finite-energy. This is not a classification of all infinite-Fock pure states; in particular some displaced or squeezed vacuum environments have zero quantum capacity below balance. Nor does it assert density in the set of *mixed* environmental states.

## 7. Exact scope, relation to prior results, and checks

The companion [1] already established exact finite pure environment capacity positivity using a two-use, fully finite-Fock single-photon witness at every subhalf transmissivity. We preserve that elementary and robust proof. The present extension is the previously missing exact single-use criterion at all energies, with a separate distributional construction for irrational transmissivities and support-rank control for arbitrarily small rational-reference energies. The Hermitian entropy singularity mechanism is explicitly prior [5,6,9], including the related mixed two-level bosonic use in He [7]. Our new use is the exact receiver-only support kernel (18) for a family of explicit entire signal vectors, combined with the infinite-dimensional control (3).

The prior work of Lami–Plenio–Giovannetti–Holevo [2] proves a uniform-rate positive transmission theorem using a transmissivity-dependent environment and a broad balanced symmetry zero theorem; we neither claim a uniform rate nor alter their zero result. Xiong–Kim–Zhao–Fei [3, Dec. 31, 2026 v2] prove a full single-use positivity result for pure discrete convolution environments on odd-prime-dimensional qudits. That paper does not establish the bosonic theorem above. Voss–Li–Wang–Jiang [8] study Fock and GKP environment-assisted code rates for various parameters, not this all-transmissivity exact support theorem. No claim is made that the identified finite-Fock environment class exhausts the one-use-positivity cases.

The original primary sources and Winter's exact conditional entropy inequality were directly read. Independent cold mathematical reconstructions passed, including the rational small-energy support argument, global compact-distribution identities, arbitrary-vector Bargmann pairings, noninteger entire-function obstruction, entropy leakage and finite-Fock cutoff. Fresh scoped current primary-source searches, live raw registries (World Research State 14,045 entries; AIRR 5,275 entries) and repository path screening found no exact matching fixed-single-photon all-transmissivity, arbitrary-energy single-use result or Bargmann support construction beyond the explicitly credited adjacent results.

## References

[1] *Exact quantum-capacity positivity for every finite-Fock pure environment of a bosonic attenuator*, [immutable companion manuscript](https://github.com/blakestone-x/math/blob/80aa3d6fa914b7c1d6d46d159529da81cba53186/Quantum-Information/LamiPlenioGiovannettiHolevo-XiongKimZhaoFei-He-BosonicFiniteFockPureEnvironments-ExactQuantumCapacityPositivityClassification-TwoUseSinglePhoton-20270101/paper.pdf), 2027. In particular §§3–7 include the finite-Fock support theorem, the single-photon two-use proof, the balanced parity classification and the superhalf displacement proof.

[2] L. Lami, M. B. Plenio, V. Giovannetti, A. S. Holevo, *Bosonic quantum communication across arbitrarily high loss channels*, Phys. Rev. Lett. 125, 110504 (2020), [arXiv:2003.08895](https://arxiv.org/abs/2003.08895). Theorems 1 and 2 and Eq. (5)–(7).

[3] C. Xiong, S. Kim, H. Zhao, S.-M. Fei, *A single-use criterion for positive quantum capacity in discrete quantum convolution with pure environments*, [arXiv:2612.30073v2](https://arxiv.org/abs/2612.30073v2), 31 December 2026, Theorem 1 (discrete convolution, odd-prime-dimensional qudits).

[4] A. Winter, *Tight uniform continuity bounds for quantum entropies: conditional entropy, relative entropy distance and energy constraints*, Commun. Math. Phys. 347, 291–313 (2016), [arXiv:1507.07775](https://arxiv.org/abs/1507.07775), Lemma 2, finite-dimensional conditioned register with conditioning system arbitrary.

[5] V. Siddhu, *Entropic singularities give rise to quantum transmission*, Nature Communications 12, 5750 (2021), [doi:10.1038/s41467-021-25954-0](https://doi.org/10.1038/s41467-021-25954-0).

[6] S. Singh, N. Datta, *Detecting positive quantum capacities of quantum channels*, npj Quantum Information 8, 50 (2022), [doi:10.1038/s41534-022-00550-2](https://doi.org/10.1038/s41534-022-00550-2).

[7] Z. He, *Quantum communication through a balanced beam splitter with strictly Wigner-positive environments*, [WRS-P001511-v1](https://worldresearchstate.com/research/papers/WRS-P001511/v/1/paper.pdf), 2026; mixed two-level environmental leakage mechanism and coherent input tests.

[8] E. Voss, B. Li, Z. Wang, L. Jiang, *Passive Environment-Assisted Quantum Communication*, [arXiv:2602.21549](https://arxiv.org/abs/2602.21549), §IV.

[9] K. M. R. Audenaert, *Telescopic Relative Entropy*, [arXiv:1102.3040v2](https://arxiv.org/abs/1102.3040v2), Theorem 1, Eq. (13), endpoint relative entropy formula; TQC 2011 revised selected papers, Lecture Notes in Computer Science 6745, 39–52. Its exact support-projection limit directly implies our auxiliary entropy coefficient via the standard binary Holevo relative-entropy identity.
