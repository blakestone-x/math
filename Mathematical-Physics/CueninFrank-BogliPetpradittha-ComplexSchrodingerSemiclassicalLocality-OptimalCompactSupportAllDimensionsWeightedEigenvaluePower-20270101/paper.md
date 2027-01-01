# Optimal semiclassical power and critical logarithm for bounded compactly supported complex Schrödinger potentials in all dimensions

Abstract. We resolve the optimal-power part of the 2024 Cuenin–Frank locality question for the class of bounded compactly supported complex potentials, in every dimension \(d\ge2\), with no symmetry or boundary regularity assumptions on the support. For \(H_\hbar=-\hbar^2\Delta+V\), \(\gamma>0\), \(\sigma\ge0\), write \(S_{\gamma,\sigma}=\sum_E |E|^{-\sigma}\operatorname{dist}(E,[0,\infty))^{\gamma+\sigma}\), counting algebraic multiplicity. As \(\hbar\downarrow0\) the uniform upper rates in this class are
\[
 S_{\gamma,\sigma}\lesssim
 \begin{cases}
 \hbar^{-2d+2\sigma},&0\le\sigma<d/2,\\
 \hbar^{-d}\log(1/\hbar),&\sigma=d/2,\\
 \hbar^{-d},&\sigma>d/2 .
 \end{cases}
\]
The recent explicit imaginary-ball lower bounds of Bögli–Petpradittha match the first exponent up to arbitrary positive powers of \(\hbar\) and match the critical logarithm exactly; a negative real well supplies the last matching lower rate. Thus the worst logarithmic power exponent and the sharp log-order endpoint are determined on this class. The new upper argument works on the physical sheet in every dimension, including even dimensions: a periodized local resolvent gives a Fourier-shell singular-value majorant; a finite angular-sheet continuation contributes an exponentially decaying singular-value sequence by spherical polynomial approximation; and a weighted complex Jensen count on a wide sector handles arbitrary near-zero eigenvalues without unproved threshold regularity. We credit Cuenin's effective odd-dimensional resonance theorem and the exact previous higher-dimensional lower results. No claim of an optimal multiplicative logarithmic correction below the endpoint, or of an extension to arbitrary \(L^{\gamma+d/2}\) potentials, is made.

## 1. Statement and prior scope

Let \(d\ge2\), \(V\in L^\infty(\mathbb R^d;\mathbb C)\) supported in the unit ball, \(\|V\|_\infty\le1\), and \(0<\hbar\le1/2\). The operator \(H_\hbar=-\hbar^2\Delta+V\) on \(H^2(\mathbb R^d)\) is closed; outside \([0,\infty)\) its eigenvalues are discrete with finite algebraic multiplicities, by compactness of the localized free resolvent and analytic Fredholm theory. Set \(\delta(E)=\operatorname{dist}(E,[0,\infty))\).

**Theorem 1 (uniform compact-support upper bound).** For \(\gamma>0\) and \(\sigma\ge0\), there is \(C=C(d,\gamma,\sigma)\) such that the preceding upper rates hold simultaneously for all these \(V,\hbar\). The same upper proof holds for \(-\gamma\le\sigma<0\) as well. In fact, if \(V\) is supported in any fixed ball of radius \(R>0\) with \(\|V\|_\infty\le M>0\), the bounds follow by multiplying the normalized estimate at \(\hbar'=\hbar/(R\sqrt M)\) by \(M^\gamma\), provided \(\hbar'\le1/2\).

**Corollary 2 (optimal powers).** Let \({\cal S}_{d,\gamma,\sigma}(\hbar)\) be the supremum over the unit support and norm class above. For \(0\le\sigma<d/2\) and every \(\epsilon>0\),
\[
 c_\epsilon\,\hbar^{-(2d-2\sigma)+\epsilon}
 \le {\cal S}_{d,\gamma,\sigma}(\hbar)
 \le C\,\hbar^{-(2d-2\sigma)}
\]
for all sufficiently small \(\hbar>0\). In particular
\[
 \lim_{\hbar\downarrow0}
 \frac{\log{\cal S}_{d,\gamma,\sigma}(\hbar)}{\log(1/\hbar)}
       =2d-2\sigma .
\]
The same limit holds for the single fixed potential \(V=i{\bf1}_{B_1}\). At \(\sigma=d/2\),
\({\cal S}_{d,\gamma,d/2}(\hbar)\asymp\hbar^{-d}\log(1/\hbar)\), again already attained in order by this same fixed imaginary ball. For \(\sigma>d/2\) the supremum is of exact order \(\hbar^{-d}\).

Thus the additional optimal-power question immediately after Question 2 in Cuenin–Frank [1, §2.1, p. 4] has a sharp answer for bounded compactly supported potentials. The original Question 2 (whether any fixed potential gives the divergence in higher dimensions) itself is not new: Bögli–Petpradittha–Štampach [2] and Bögli–Petpradittha [3] give explicit lower bounds for the imaginary ball, and [3, Corollaries 2.3, 2.5, 2.7 and Remarks 2.6, 2.8] directly answer Question 2 with logarithmic and power-like divergence. We employ these exact lower theorems; our new step is an upper bound in the bounded compact-support class valid even in even dimensions, including the low-energy weighted region for every \(\gamma>0\). In odd dimension \(d\ge3\), the upper statement is also an immediate dyadic consequence of Cuenin's effective resonance count [4, Theorem 1.1, (9) and §1.4], as recorded in §8. Cunningham's recent even-dimensional asymptotic integrated resonance count [5, Theorems 1.3, 2.3] concerns fixed potentials on nonphysical sheets with constants depending on the potential; that statement alone does not supply the uniform strong-coupling physical-sheet estimates below.

The result should not be confused with affirmatively answering Question 1 of [1] for arbitrary \(L^{\gamma+d/2}\) potentials with \(\gamma<1\) and a bound purely by their \(L^p\) norm. Our upper constant uses the fixed support and essential supremum. We determine a worst exponent on this spatially localized class, not on the full \(L^p\) class.

## 2. Reduction, Birman–Schwinger determinant and its multiplicity

Write \(a=\hbar^{-2}\ge4\), and \(H_a=-\Delta+aV\). Its discrete eigenvalues \(\lambda=aE\) correspond to those of \(H_\hbar\) with identical algebraic multiplicity. In the square-root variable \(k\), use the physical sheet \(0<\arg k<\pi\) so that \(k^2=\lambda\), and initially let \(R_0(k)=(-\Delta-k^2)^{-1}\) there. Put
\[
 U=|V|^{1/2},\quad W=(V/|V|)|V|^{1/2},\quad
 K_a(k)=a\,UR_0(k)W ,
\]
with \(V/|V|=0\) at zeros. Then \(WU=V\) and the nonzero factors are supported in the unit ball, with norms at most one. Away from \(k=0\), \(U R_0(k)W\) has an analytic continuation on the logarithmic covering of the punctured complex plane, in local Schatten classes \(\mathfrak S_m\) for every integer \(m>d/2\). This will also follow from the explicit estimates in §§3–4. Fix such an integer \(m\ge2\) and set
\[
                   D_a(k)=\det(I-(-K_a(k))^m).
 \tag{2.1}
\]
This is an analytic Fredholm determinant on each finite sector of that covering, because the \(m\)-th power is trace-class analytic.

The zeros of (2.1) on the physical sheet contain all the discrete eigenvalues in the root variable, with algebraic multiplicity no smaller. Here is the standard analytic multiplicity argument, including the point that this powered determinant may have extra zeros. The block multiplication identity for analytic operator pencils identifies \(I+A B\) and \(I+B A\) after adding identity blocks, with analytic invertible factors, where \(A=a^{1/2}U R_0(k)\) and \(B=a^{1/2}W\) (or distribute the constant factors equivalently). The Birman–Schwinger pencil \(I+K_a(k)\) is thus analytically Fredholm-equivalent to \(I+aVR_0(k)=(H_a-k^2)(-\Delta-k^2)^{-1}\), with the choice of \(AB\) and \(BA\) interchanged if necessary. The unperturbed factor is invertible for physical \(k^2\notin[0,\infty)\). On the generalized eigenspace of \(H_a\), the finite-dimensional determinant of \(H_a-k^2\) vanishes to the algebraic multiplicity, since \(k\ne0\); on its spectral complement it is invertible locally. These analytic equivalences preserve characteristic multiplicity (equivalently use the usual finite-dimensional Schur complement of an analytic Fredholm pencil). To compare with (2.1), isolate the finite-dimensional spectral subspaces of the compact \(K_a(k_0)\) associated with roots of \(1-(-z)^m\). They continue analytically by Riesz projections locally in \(k\). On the complement the determinant in (2.1) is analytic and nonvanishing near \(k_0\); on the isolated subspaces it is the ordinary determinant of \(I-(-K)^m\), and factors into the factors \(I-\zeta K\) of the scalar polynomial. Its order on the \(K=-1\) subspace contains the characteristic multiplicity of \(I+K\). Other root factors can only increase the multiplicity, not subtract it.

For singular values \(s_j\) in nonincreasing order, the standard determinant estimate and multiplicative singular-value inequality give
\[
 \log|D_a(k)|\le \sum_{j\ge1}\log(1+s_j(K_a(k)^m))
      \le m\sum_{j\ge1}\log(1+s_j(K_a(k))^m).
 \tag{2.2}
\]
The last step groups successive \(m\) indices using \(s_{m(j-1)+1}(K^m)\le s_j(K)^m\). Also for \(K=P+Q\), the sum on the last right hand side, without its factor \(m\), is bounded by a constant times the corresponding sums of \(P,Q\) with singular values multiplied by \(2\), by \(s_{2j-1}(K)\le s_j(P)+s_j(Q)\) and
\[
 \log(1+(x+y)^m)\le \log(1+(2x)^m)+\log(1+(2y)^m),\qquad x,y\ge0 .
\]
These inequalities have no divergent additive constant. They will be used for the continued resolvent. At a reference point where \(\|K\|\le1/4\),
\[
 \log|\det(I-(-K)^m)|\ge -C_m\sum_j s_j(K)^m,
 \tag{2.3}
\]
using the convergent trace-log series and the same singular-value inequality. We always choose such reference points on the physical negative-energy axis. The determinant construction follows the one in [4, §1.5, 6], but the estimates and geometry of the Jensen domains below do not require the determinant to be entire in \(k\).

## 3. Physical-sheet resolvent: a localized Fourier-shell majorant

We first prove an elementary estimate, valid in all dimensions \(d\ge2\). Let \(G_k(x-y)\) denote the physical free resolvent kernel. Take a real even radial \(\varphi\in C_c^\infty(\mathbb R^d)\), identically one on \(B_2\), supported in \(B_3\). Periodize the distribution \(\varphi G_k\) on a flat torus of a fixed side length \(8\). For \(x,y\in B_1\), the resulting convolution kernel is exactly \(G_k(x-y)\): every nonzero period displacement has length greater than 3. Its Fourier multiplier at a frequency \(\xi\) in the torus reciprocal lattice is, up to a harmless fixed Fourier normalization,
\[
       m_\varphi(k;\xi)=\int_{\mathbb R^d}
            \frac{\widehat\varphi(\xi-\eta)}{|\eta|^2-k^2}\,d\eta. \tag{3.1}
\]
For physical \(k\) initially with \(\operatorname{Im}k>0\), \(k^2\notin[0,\infty)\), this is the ordinary Fourier multiplier formula; its limit at real nonzero \(k\) is taken as a distributional boundary value. Restricting or extending by zero between \(B_1\) and the torus and multiplying by \(U,W\), the singular values of \(K_a(k)\) are bounded by the decreasing rearrangement of \(a|m_\varphi(k;\xi)|\). All restriction, extension and multiplier norms are at most one. We will show, for \(t=|k|\ge1\) and \(s=|\xi|\),
\[
 |m_\varphi(k;\xi)|\le
              \frac{C}{(1+t+s)(1+|s-t|)}.
 \tag{3.2}
\]
The estimate is uniform on the closed upper half-plane away from zero, interpreting boundary values as above.

### 3.1 Angular envelope

In polar coordinates define
\[
 A_\xi(r)=r^{d-1}\int_{\mathbb S^{d-1}}\widehat\varphi(\xi-r\omega)\,d\omega,\qquad r\ge0.
\]
For any \(N\ge1\), the Schwartz bounds imply
\[
 |A_\xi(r)|+|A_\xi'(r)|\le C_N(1+|r-s|)^{-N},\qquad r\ge0,\ s=|\xi|\ge0,
 \tag{3.3}
\]
with the derivative interpreted one-sided at zero. To check uniformity, if \(r\ge1\) and \(r/2\le s\le2r\), use
\[
 |\xi-r\omega|^2=(r-s)^2+2rs(1-\cos\theta)
\]
where \(\theta\) is angle from \(\xi\). The angular integral of any bound \(C_L(1+|r-s|+r\theta)^{-L}\), against sphere area, is at most \(C_{L,d}r^{-(d-1)}(1+|r-s|)^{-L+d-1}\), splitting at \(\theta\sim1/r\) or integrating \(u=r\theta\). Multiplication by \(r^{d-1}\) proves the desired assertion with sufficiently large \(L\). The differentiated expression has the same structure with \(\nabla\widehat\varphi\), and a prefactor \((d-1)r^{d-2}\), bounded by \((d-1)r^{d-1}\). If \(r,s\) are not comparable, then \(|r-s|\) bounds the larger of them up to an absolute factor and absorbs the prefactor by choosing \(L\) bigger. For \(r\le1\), both prefactors are bounded since \(d\ge2\), and the Schwartz estimate directly suffices. This proves (3.3).

### 3.2 Pole cancellation

By complex conjugation and reflection of \(k\) it is enough to consider \(k=x+iy,\ x,y\ge0\). If \(y\ge t/4\), elementary geometry gives
\[
   |r^2-k^2|\ge c(r^2+t^2)
\]
for all \(r\ge0\). Indeed the angle of \(k^2\) from the nonnegative real axis is then bounded below; the ratio is a continuous positive function after normalizing by \(r^2+t^2\). Convolution of the bound \((|\eta|^2+t^2)^{-1}\) with the Schwartz function in (3.1) yields \(C/(s^2+t^2)\) for \(t\ge1\), by splitting \(|\eta-\xi|\le s/2\) and its complement (if \(s\le2t\) simply use \(t^{-2}\)). Since \((1+t+s)(1+|s-t|)\le C(s^2+t^2)\) at \(t\ge1\), this implies (3.2).

Otherwise \(y<t/4,\ x\asymp t\) and \(x>\sqrt{15}/4>1/2\). Use
\[
 \frac1{r^2-k^2}=\frac1{2k}\left(\frac1{r-x-iy}-\frac1{r+x+iy}\right).
\]
If \(y\ge1\), integrate the first term absolutely using (3.3) to obtain \(C/(1+|s-x|+y)\) before the factor \(1/(2k)\). For example when \(|s-x|\le2y\) the denominator is at least \(y\); otherwise split at \(|r-s|=|s-x|/2\) and use the rapid tail. For \(0<y<1\), split the \(r\) integral into the symmetric interval \([x-1/2,x+1/2]\) and its complement. On that interval subtract \(A_\xi(x)\). Its constant part has integral \(\int_{-1/2}^{1/2}(u-iy)^{-1}du=2i\arctan(1/(2y))\), bounded by \(\pi\); the difference part is bounded by the supremum of \(|A_\xi'|\) there. Both are \(O((1+|s-x|)^{-N})\) by (3.3). On the complement absolute integration gives \(C/(1+|s-x|)\), again by the rapidly decaying envelope and the cutoff \(|r-x|\ge1/2\). This proves the same bound uniformly as \(y\downarrow0\). The second partial fraction has absolute integral at most \(C/(s+x)\), since \(r+x\ge x\asymp t\) and (3.3) localizes near \(s\). Thus
\[
 |m_\varphi(k;\xi)|\le C t^{-1}
       \left((1+|s-x|+y)^{-1}+(s+x)^{-1}\right).
\]
When \(s\le4t\), this proves (3.2), since \(t-x\le y\). For \(s>4t\), instead split the original polar integral at \(r=s/2\). For \(r\ge s/2\), \(|r^2-k^2|\ge c s^2\), and the integral is \(O(s^{-2})\) by (3.3). On \(r<s/2\) the cancellation interval about \(x\) lies entirely inside this subregion, and (3.3) is \(O(s^{-N})\) there throughout. The same subtraction near the pole plus the complement bound (using its length at most \(s/2\) and denominator bounded away from zero outside the cancellation interval) gives \(O(s^{-2})\) on choosing \(N\ge4\). This proves (3.2) also for \(s>4t\). In particular \(\|K_a(k)\|\le C a/t\) for all physical \(t\ge1\). Hence
\[
              \text{no physical eigenvalue root satisfies }|k|>C_0a
 \tag{3.4}
\]
after enlarging \(C_0\), by the Birman–Schwinger principle. This is the usual compact-support radius bound, here a direct consequence of the same shell computation.

### 3.3 Logarithmic singular sum

Fix the integer \(m>\max(1,d/2)\) of §2. Summing the majorant (3.2) over lattice frequencies in the region \(s\le4t\), use that a unit shell at radius at most \(4t\) has at most \(C_d(1+t)^{d-1}\) lattice points (cover each by its disjoint fixed-volume lattice cube and compare with a shell enlarged by its diameter). Thus this part of the sum is bounded by
\[
 Ct^{d-1}\sum_{j=0}^{\lfloor 3t\rfloor+2}
             \log\left(1+\left(\frac{Ca}{t(1+j)}\right)^m\right).
 \tag{3.5}
\]
For \(t\ge\sqrt a\), the sum enlarged to infinity is \(O(a/t)\). To see this, for \(A=a/t\le1\) use \(\log(1+u)\le u\) and \(m>1\). For \(A>1\), compare the monotone positive summands with their integral after scaling by \(A\), and use \(\int_0^\infty \log(1+u^{-m})\,du<\infty\); the first term \(\log(1+A^m)\) is also \(O(A)\). Hence (3.5) is \(O(a t^{d-2})\le O(t^d)\).

If \(1\le t\le\sqrt a\), use \(a/t^2\ge1\) and
\[
 \sum_{j\le 3t+2}\log\left(1+\left(\frac{Ca}{t(1+j)}\right)^m\right)
   \le C_m t\left(1+\log\frac{a}{t^2}\right).
\]
Indeed \(\log(1+x^m)\le C_m(1+\log_+ x)\), and separate \(\log(C'a/t^2)\) from \(\log(C't/(1+j))\), whose positive-part sum is \(O(t)\) by an integral comparison. Therefore (3.5) is \(O(t^d(1+\log(a/t^2)))=O(a^{d/2})\), because \(u^{d/2}(1+\log(1/u))\) is bounded for \(0<u\le1\).

For \(s>4t\), (3.2) gives \(C/(1+s^2)\). For \(a\ge1\),
\[
 \sum_{\xi}\log\left(1+\left(\frac{Ca}{1+|\xi|^2}\right)^m\right)
                       \le C a^{d/2}. \tag{3.6}
\]
This follows by grouping dyadic shells below and above \(\sqrt a\). Below, the number in the shell of radius \(2^{-j}\sqrt a\) is \(O(a^{d/2}2^{-jd})\) while the logarithm is \(O(1+j)\); the innermost finitely many frequencies cost \(O(\log(2+a))\). Above, use the summable series \(O(a^{d/2}\sum_{j\ge0}2^{j(d-2m)})\). Combining,
\[
 \sum_j\log(1+s_j(K_a(k))^m)\le
       \begin{cases}
       C a^{d/2},&1\le t\le\sqrt a,\\
       C t^d,&t\ge\sqrt a ,
       \end{cases}
 \qquad\operatorname{Im}k\ge0. \tag{3.7}
\]
The same estimates hold with singular values multiplied by any fixed constant, simply replacing \(a\) by a constant multiple in the estimates.

## 4. Logarithmic sheets and the zero-energy region

### 4.1 The continuation jump

On any fixed finite angular sector of the logarithmic cover, the continued free resolvent is the free physical resolvent at the same or opposite root, plus a fixed bounded multiple (depending on the sheet and \(d\)) of the kernel
\[
              J_d(k;x,y)= k^{d-2}
                  \int_{\mathbb S^{d-1}} e^{ik(x-y)\cdot\omega}\,d\omega.
 \tag{4.1}
\]
Only the absolute bound of that coefficient on each finite angular range is used here. One way to see this is the usual free outgoing Hankel kernel
\( c_d (k/|x-y|)^{(d-2)/2} H^{(1)}_{(d-2)/2}(k|x-y|)\).
Across the positive real \(k\) axis, the physical upper and lower energy limits differ by the Fourier transform of \(2\pi i\,\delta(|\xi|^2-k^2)\), which is a dimension-dependent constant times (4.1) by radial integration. The continued outgoing resolvent just across that line equals the physical one at \(-k\) plus this jump. This is an analytic kernel identity: (4.1) is holomorphic for \(k\ne0\) and local free Green functions continue across either nonzero real ray, by their Hankel expression. At the negative ray use the opposite sign and \(J_d(-k)=(-1)^{d-2}J_d(k)\), since the sphere integral is even in \(k\). Repeat across subsequent rays. Thus a finite angular range crosses finitely many rays and the continuation differs from a physical kernel by a sum of finitely many signed multiples of (4.1); the coefficient is bounded on that range. This argument also explains why no parity-dependent global entire extension is assumed.

For \(t=|k|\), the singular values of the operator with kernel (4.1) restricted to the unit ball satisfy, in \(d\ge2\),
\[
 s_j({\bf1}_{B_1}J_d(k){\bf1}_{B_1})
       \le C_d t^{d-2}\exp(C_d t-c_d j^{1/(d-1)}),\qquad j\ge1 .
 \tag{4.2}
\]
Here is a finite-rank proof. Replace \(e^{ik x\cdot\omega}\) by its Taylor polynomial of total degree \(N\) in \(k x\cdot\omega\), leaving \(e^{-ik y\cdot\omega}\) unchanged. This is an operator of rank at most the dimension of restrictions to \(\mathbb S^{d-1}\) of polynomials of degree at most \(N\), namely \(O_d((N+1)^{d-1})\). To verify the dimension bound, decompose homogeneous polynomials into harmonic polynomials plus \(|x|^2\) times lower-degree polynomials and sum the dimensions; the quotient by \(|x|^2=1\) has dimension at most \(\binom{N+d}{d}-\binom{N+d-2}{d}=O_d((N+1)^{d-1})\). The remainder of the exponential on \(|x|\le1\) is at most \(e^t t^{N+1}/(N+1)!\). The other exponential is bounded by \(e^t\). For \(N\ge C t\) with a sufficiently large fixed constant this gives an operator-norm error at most \(C_d t^{d-2}e^{C_dt-cN}\) by the elementary factorial lower bound, using the finite volume of the ball to pass from kernel sup norm to operator norm. For \(N<Ct\) the crude kernel bound suffices with a larger \(C_d\) in the exponent. The approximation-number characterization of singular values now gives (4.2).

Multiplying by the bounded potential factors and \(a\), the logarithmic singular sum of this jump on a fixed angular range is bounded by
\[
                C_{d,m,\mathrm{range}}\,(1+t+\log(2+a))^d .
 \tag{4.3}
\]
Indeed (4.2) yields at most \(O(L^{d-1})\) terms with \(c_d j^{1/(d-1)}\le2L\), where \(L=C(1+t+\log(2+a))\) absorbs \(t^{d-2}\) via \(\log_+ t\le t\). Each such logarithm is \(O(L)\), while the tail is bounded by the convergent exponential sum. The coefficient that depends on the angular range is absorbed into \(L\) and the constant. In particular this bound is \(O(a^{d/2})\) for \(t\le C_1\sqrt a\), or \(O(t^d)\) for \(t\ge\sqrt a\), where the constants can depend on the fixed \(C_1\) and the angular range.

### 4.2 Physical near zero

For \(0<t\le1\), the physical localized kernel in \(d\ge3\) is dominated on bounded \(x-y\) by \(C_d|x-y|^{2-d}\), uniformly in the physical root including its limiting rays. This follows from the fixed-order small-argument expansion of the Hankel function in the free kernel: the leading singularity for order \(\nu=(d-2)/2>0\) is \(z^{-\nu}\), and all logarithmic terms at integer \(\nu>0\) are milder; for \(|k(x-y)|\) bounded away from zero the kernel is uniformly continuous in the compact angular range. Thus Schur's test gives a uniform \(L^2\) operator bound with cutoff between any two fixed balls.

In \(d=2\), there is a scalar logarithmic term \(c\log k\) independent of \(x-y\). Subtract this constant kernel (a rank one operator after cutoffs). The remainder kernel on bounded \(x-y\) is bounded uniformly by \(C(1+|\log|x-y||)\): this follows from the fixed-order \(H_0^{(1)}(z)\) expansion with leading \(\log z\) and error \(O(|z|^2(1+|\log|z||))\), and \(t^2|\log t|\) is uniformly bounded. Again Schur's test gives a uniform local \(L^2\) bound for the remainder. These Hankel estimates are the standard local free Green kernel expansions [6, §§10.7–10.8]; fixed \(d\) and a compact physical angle range suffice.

For the regular piece in both cases, the distributional equation \((-\Delta-k^2)R_0(k)f=f\) implies a uniform local \(L^2\to H^2\) bound by the interior elliptic estimate on nested fixed balls: the right-hand side is \(f\) in \(d\ge3\), and in \(d=2\) differs from \(f\) by the constant \(k^2 c\log k\int f\), bounded in local \(L^2\). Combining with the uniform local \(L^2\) bound proves the \(H^2\) estimate. Insert a smooth spatial cutoff equal to one on the unit ball and put its image on a fixed torus; the \(H^2\hookrightarrow L^2\) embedding has singular values bounded by \(C j^{-2/d}\) by explicit torus Fourier modes. Multiplication by \(U,W\), which need not preserve \(H^2\), is done **after** the compact embedding (and before the resolvent on the input side), so only their \(L^\infty\) norms are used. It follows that the regular part of \(K_a(k)\) has \(s_j\le C a j^{-2/d}\), with logarithmic singular sum \(O(a^{d/2})\) by the same sum as (3.6). In \(d=2\) the rank one term contributes at most \(C_m\log(2+a(1+|\log t|))\). Thus for all \(d\ge2\),
\[
 \sum_j\log(1+s_j(K_a(k))^m)
       \le C a^{d/2}+C|\log t|,\qquad 0<t\le1
 \tag{4.4}
\]
on the physical sheet, and by (4.1)–(4.3) on any fixed finite angular range with adjusted constants. We have allowed a weaker logarithmic singularity than needed to simplify the weighted Jensen argument.

All analytic Schatten assertions of §2 follow from the local kernel representation and local elliptic regularity away from \(k=0\): on a compact subset of any fixed angular range the cutoff resolvent is holomorphic into bounded maps \(L^2\to H^2\). For example, kernel distribution analyticity follows from the outgoing Hankel expression, local bounds and the local elliptic equation give local \(H^2\) boundedness, and the Cauchy integral in the \(H^2\)-valued distribution identity gives strong analytic operator coefficients. The compact torus embedding then gives analyticity into \(\mathfrak S_m\) for \(m>d/2\). The jump is also holomorphic in these classes by its smooth analytic kernel and (4.2), or by the Taylor approximation in the sphere variable. This justifies (2.1) on the continued domains, not solely on the physical sheet.

Summarizing (2.2), (3.7), (4.3), (4.4), for any fixed angular range and any \(C_1\ge1\) there are constants \(C\) such that
\[
 \begin{array}{ll}
 \log|D_a(k)|\le C t^d, & t\ge\sqrt a,\\[2mm]
 \log|D_a(k)|\le C a^{d/2}, &1\le t\le C_1\sqrt a,\\[2mm]
 \log|D_a(k)|\le C a^{d/2}+C|\log t|,&0<t\le1 .
 \end{array} \tag{4.5}
\]
The first and second overlap consistently: if \(t\asymp \sqrt a\), either bound is \(O(a^{d/2})\).

## 5. Reference lower bound and two Jensen counts

A lower bound at a single negative energy controls all the counting domains. For \(r\ge\sqrt a\), take \(k=iA r\) with a fixed sufficiently large \(A\ge2\). On the physical sheet \(\|K_a(iAr)\|\le a/(A^2 r^2)\le A^{-2}\) by the free resolvent norm. Moreover (3.1) here has no pole and convolution of \((|\eta|^2+A^2r^2)^{-1}\) with the Schwartz cutoff gives the pointwise majorant
\[
              |m_\varphi(iAr;\xi)|\le C/(r^2+|\xi|^2).
\]
Therefore
\[
     \sum_j s_j(K_a(iAr))^m
        \le C a^m\sum_{\xi}(r^2+|\xi|^2)^{-m}
        \le C a^m r^{d-2m}\le C r^d .
\]
The middle inequality is a lattice integral comparison, since \(r\ge1\) and \(2m>d\). Using (2.3),
\[
                          \log|D_a(iAr)|\ge -C r^d .
 \tag{5.1}
\]

### 5.1 Annular counting at and above \(\sqrt a\)

For \(r\ge\sqrt a\), use the logarithmic coordinate
\[
                           k=iA r\, e^z
\]
with \(\arg k=\pi/2+\operatorname{Im}z\) on the log cover. Let \(\Omega\) be the fixed open rectangle
\[
            -\log(2A)<\operatorname{Re}z<1,\qquad
                            -\pi<\operatorname{Im}z<\pi.
\]
It contains \(0\) and the compact target rectangle
\[
 \log(1/A)\le\operatorname{Re}z\le\log(2/A),\qquad
           -\pi/2\le\operatorname{Im}z\le\pi/2,
\]
which parametrizes \(r\le|k|\le2r\) on the closed physical sheet. Throughout \(\Omega\) one has \(r/2<|k|<eAr\), in a fixed finite angular range. Hence (4.5) bounds \(\log|D_a(iAr e^z)|\) by \(C r^d\) there, including the portion where \(t<\sqrt a\) if present (then \(a^{d/2}\le r^d\)). At \(z=0\), (5.1) gives the matching lower bound \(-C r^d\). Choose a Riemann map of the unit disc to \(\Omega\) with zero sent to \(0\); the compact target rectangle maps into a disc of a fixed radius less than one. Jensen's formula on the unit disc now bounds the number of zeros in this compact subset, counted with multiplicity, by \(C r^d\). More explicitly, with a larger fixed radius strictly below one, each target zero contributes at least the logarithm of the ratio of the larger and smaller radii, a positive constant, and the mean boundary log modulus minus the center log modulus is at most \(C r^d\). By the multiplicity containment in §2, this proves the physical annular count
\[
 \#\{\lambda\in\sigma_d(H_a): r\le|\lambda|^{1/2}\le2r\}
                      \le C r^d,\qquad r\ge\sqrt a .
 \tag{5.2}
\]
The constant is independent of \(V,a,r\). No full disc around \(k=0\) on the complex plane was used, so the logarithmic sheet at zero in even dimensions causes no obstruction.

### 5.2 Weighted low-energy count on a wide fixed sector

To handle possibly very small physical roots without a uniform gap, fix any \(0<\eta<1/4\). (Later choose \(\eta\le2\gamma\).) Let \(\Omega_+=\{z:|z|<1,\ \operatorname{Re}z>0\}\) and choose the principal logarithm there. Define
\[
                     k(z)=iA\, 2^{1/\eta}\sqrt a\, z^{1/\eta}
 \tag{5.3}
\]
on the logarithmic covering, i.e. with angle \(\pi/2+(\arg z)/\eta\). This maps the positive real point \(z_0=1/2\) to \(iA\sqrt a\). The angular range of (5.3) is fixed and finite, although as wide as necessary depending on \(\eta\). For every target physical root \(0<|k|\le\sqrt a\), there is a unique inverse \(z\) in the sector
\[
     |z|\le \frac1{2 A^\eta}\le\frac12,\qquad
     |\arg z|\le\eta\pi/2,\qquad
     |z|=\frac1{2 A^\eta}(|k|/\sqrt a)^\eta . \tag{5.4}
\]
Throughout \(\Omega_+\) one has \(0<|k(z)|\le A2^{1/\eta}\sqrt a\). Equation (4.5) yields
\[
  \log|D_a(k(z))|\le C_\eta a^{d/2}+C_\eta|\log |z|| .
\]
Indeed if \(|k|\le1\) then \(|\log|k||\le C_\eta(1+\log a+|\log|z||)\); otherwise apply the second region of (4.5) with \(C_1=A2^{1/\eta}\). Multiply \(D_a(k(z))\) by \(z^M\) for a fixed integer \(M\ge C_\eta\). The result \(F(z)\) is analytic and bounded in \(\Omega_+\), with
\[
                 \log|F(z)|\le C_\eta a^{d/2},\qquad
                 \log|F(1/2)|\ge -C_\eta a^{d/2}
\]
by (5.1) and the fixed factor \(2^{-M}\). The additional factor introduces no zeros in \(\Omega_+\). Jensen's theorem after conformally mapping \(\Omega_+\) to the unit disc with \(z_0\) at its center gives
\[
                  \sum_{F(z_j)=0} G_{\Omega_+}(z_0,z_j)
                          \le C_\eta a^{d/2},
 \tag{5.5}
\]
where multiplicities are included and \(G\) is the positive Green function normalized as \(-\log|\phi(z)|\) for a conformal map \(\phi:\Omega_+\to\mathbb D\) with \(\phi(z_0)=0\). This follows directly by letting the Jensen radius increase to one for the bounded analytic composition. No boundary extension of \(F\) at zero is required.

For completeness the Green function in (5.5) has an explicit lower bound on the target sector. The map \(u=z-1/z\) is a conformal bijection from \(\Omega_+\) to the open left half-plane: its real part is \(\operatorname{Re}z(1-|z|^{-2})<0\), it is injective (if two distinct points had the same value their product would be \(-1\)), and solving the quadratic \(z^2-uz-1=0\) for \(\operatorname{Re}u<0\) gives one root inside the unit circle, with positive real part. The other root has reciprocal modulus greater than one; neither can lie on the unit circle or imaginary axis because those boundaries map into the imaginary axis. The derivative has no zero inside. The center \(z_0=1/2\) maps to \(u_0=-3/2\). Thus
\[
 G_{\Omega_+}(z_0,z)=
      \frac12\log\left(1+\frac{-6\operatorname{Re}u}{|u+3/2|^2}\right).
\]
For \(|z|\le1/2\), \(-\operatorname{Re}u\ge(3/4)\operatorname{Re}z/|z|^2\), and \(|u+3/2|^2\le C |z|^{-2}\); hence \(G_{\Omega_+}(z_0,z)\ge c\operatorname{Re}z\), allowing the infinite value at the center. By (5.4) this is at least \(c_\eta (|k|/\sqrt a)^\eta\). The map (5.3) is locally conformal with nonzero derivative on the entire half-disc, so root multiplicities remain unchanged. Combining the physical multiplicity containment and (5.5) yields
\[
 \sum_{\substack{\lambda\in\sigma_d(H_a)\\0<|\lambda|^{1/2}\le\sqrt a}}
          \left(\frac{|\lambda|^{1/2}}{\sqrt a}\right)^\eta
                 \le C_{d,\eta} a^{d/2},\qquad 0<\eta<1/4 .
 \tag{5.6}
\]
This weighted statement is all that is needed; in particular we made no unsupported assertion about the total number of eigenvalues arbitrarily close to zero in even dimensions. The wide angular range permits any strictly positive exponent \(\eta\), and the constants may depend on it.

## 6. Summing the eigenvalues

For any eigenvalue \(\lambda\) of \(H_a\), using a normalized eigenfunction in its ordinary eigenkernel gives
\[
                   \operatorname{Re}\lambda\ge -a,\qquad
                   |\operatorname{Im}\lambda|\le a
\]
by the numerical-range identity and \(\|V\|_\infty\le1\). Therefore for all such eigenvalues,
\[
                         \delta(\lambda)\le\sqrt2\,a .
 \tag{6.1}
\]
It also always holds \(\delta(\lambda)\le|\lambda|\). With \(\gamma+\sigma\ge0\), for \(|\lambda|\le a\),
\[
 |\lambda|^{-\sigma}\delta(\lambda)^{\gamma+\sigma}
                       \le |\lambda|^\gamma .
\]
Choose \(0<\eta<\min(1/4,2\gamma)\) in (5.6). Since \(|\lambda|^{1/2}/\sqrt a\le1\), we obtain
\[
 \sum_{0<|\lambda|\le a}|\lambda|^{-\sigma}\delta(\lambda)^{\gamma+\sigma}
                    \le C a^{\gamma+d/2}.
 \tag{6.2}
\]

For the remaining roots set \(r_j=2^j\sqrt a\), \(j=0,1,\ldots\). By (3.4), all eigenvalue roots satisfy \(|\lambda|^{1/2}\le C_0a\), so only \(O(\log(2+a))\) shells up to \(r_j\asymp a\) occur. On \(r_j\le|\lambda|^{1/2}\le2r_j\) the individual summand is at most \(C_{\gamma,\sigma} r_j^{-2\sigma} a^{\gamma+\sigma}\), by (6.1) (also valid if \(\sigma<0\), changing the constant for the upper shell endpoint). Equation (5.2) bounds the number in that shell by \(C r_j^d\). Thus the high-energy sum is at most
\[
                      C a^{\gamma+\sigma}
                    \sum_{j:\sqrt a\le r_j\le C_0 a}r_j^{d-2\sigma}. \tag{6.3}
\]
If \(\sigma<d/2\), the geometric sum is dominated by its last term \(C a^{d-2\sigma}\), giving \(C a^{\gamma+d-\sigma}\). If \(\sigma=d/2\), there are \(O(\log(2+a))\) unit summands, giving \(C a^{\gamma+d/2}\log(2+a)\). If \(\sigma>d/2\), it is dominated by its first term \(C a^{(d-2\sigma)/2}\), giving \(C a^{\gamma+d/2}\). Each bound includes (6.2). Because \(E=\lambda/a\), every corresponding weighted summand for \(H_\hbar\) is \(a^{-\gamma}\) times that for \(H_a\). Substituting \(a=\hbar^{-2}\) gives Theorem 1 and the stated upper phases. Translation and a unitary dilation \(x=Ry\) give the general \(R,M\) statement.

## 7. Matching optimal-power lower statements

These are imported from the exact recent source [3] as essential prior input, not newly reconstructed imaginary-ball eigenvalue asymptotics. Their potential is \(V_a=i a{\bf1}_{B_1}\) and the operator \(H_{V_a}=-\Delta+V_a\). Put \(p=\gamma+d/2\) and \(\xi=d/2-\sigma\). For all \(d\ge2,\gamma>0\) these \(p\)'s satisfy their \(L^p\) assumptions (greater than \(1\) if \(d=2\), at least \(d/2\) otherwise). The ratios in their §2 are normalized by \(\int |V_a|^p=|B_1|a^p\). For \(\xi>0\), their Corollary 2.5 and Remark 2.8 applied to \(f(t)=e^{\xi t}\) give, for every \(0<\theta<1\) and all sufficiently large \(a\),
\[
 \frac1{|B_1|a^p}
 \sum_{\lambda\in\sigma_d(H_{V_a})}
          \frac{\delta(\lambda)^{p-\xi}}{|\lambda|^{d/2-\xi}}
                   \ge c_{\theta,p,d,\xi}\,a^{\theta\xi}.
 \tag{7.1}
\]
Here the \(\xi\)-dependent constant may depend on \(\theta\); the fixed-\(f\) corollary is the one that removes the slowly diverging function from the uniform theorem. The condition that \(f(\log t^2)/t=t^{2\xi-1}\) is monotone is satisfied for every \(\xi>0\). For \(\xi=0\), use \(f\equiv1\) in Corollary 2.5 (or 2.3) and Remark 2.6 to get the right-hand lower bound \(c_{p,d}\log a\). These statements already prove the higher-dimensional counterexamples and are explicitly credited.

If \(\sigma<d/2\), \(p-\xi=\gamma+\sigma\) and \(d/2-\xi=\sigma\). Scaling according to §6 for the fixed potential \(V=i{\bf1}_{B_1}\) gives a lower bound
\[
              c\, a^{d/2+\theta(d/2-\sigma)}
                 =c\,\hbar^{-d-\theta(d-2\sigma)} .
\]
Taking \(\theta\) sufficiently close to one gives every lower exponent in Corollary 2. When \(\sigma=d/2\), the same scaling gives exactly \(c\hbar^{-d}\log(1/\hbar)\). Together with Theorem 1 these prove the asserted exponent limit and the sharp log endpoint, already for a single potential.

For \(\sigma>d/2\), use \(V=-{\bf1}_{B_1}\). Select a small Euclidean cube inside the unit ball, and take the first Dirichlet Laplace modes on that cube with Dirichlet eigenvalues at most \((2\hbar^2)^{-1}\). Their zero extensions are in the global form domain and the Rayleigh quotient of \(H_\hbar\) is at most \(-1/2\) on their span. There are at least \(c_d\hbar^{-d}\) such modes by counting integer vectors bounded componentwise by a constant times \(\hbar^{-1}\). The variational principle for this real self-adjoint potential gives at least that many eigenvalues below \(-1/2\). Every such eigenvalue has \(\delta(E)=|E|\), so contributes at least \(2^{-\gamma}\) regardless of \(\sigma\). This supplies the matching last lower phase and completes Corollary 2.

## 8. Exact relationship to earlier bounds; limitations

For odd \(d\ge3\), the stronger effective resonance upper estimate of Cuenin [4, Theorem 1.1 Eq. (9)] for bounded support in \(B_R\) gives \(n_{aV}(r)\le C r^d\) when \(R=1\), \(\|V\|_\infty\le1\), and \(r\ge C_2\sqrt a\). Indeed its logarithm argument has an exponential factor \(e^{2(1+\varepsilon)r}\) and only polynomial factors in \(r,a\), whose log is \(O(r)\) in that range. The count is for all resonances in the disc including physical ones. The upper-half-plane resolvent bound [4, §1.4, p. 4, citing [7] and (59)] confines eigenvalue roots to \(|k|\le C a\). These two precise existing results immediately give the proof of §6 in odd dimension: use \(r=C_2\sqrt a\) to bound the entire low disc count and then the same dyadic shell estimate. Thus we do not claim a new independent improvement on Cuenin's effective odd-dimensional count. The all-dimensional proof in §§3–5 is supplied because these explicit uniform estimates in [4] were stated for odd \(d\); it proves the annular and necessary weighted low count without an entire determinant across zero. The 2026 even-dimensional optimal integrated resonance density result [5] is a different statement as discussed in §1.

The exponent in the subcritical phase is optimal in the logarithmic-asymptotic sense explicitly stated, not a claim of a constant-order upper/lower asymptotic without logarithmic factors. The exact upper and lower logarithmic order at \(\sigma=d/2\) is fixed. The spatial support and essential supremum enter the constant by scaling, so nothing here proves an inequality controlled solely by \(\int|V|^{\gamma+d/2}\) for general unbounded or noncompact \(V\). All eigenvalue sums count algebraic multiplicity; the analytic powered determinant may contain extra zeros, which only strengthen the upper counting argument. The uniform near-zero result (5.6) is weighted, not an unweighted disc count in even dimensions.

Initial direct current/source/registry/own-title search found the exact previous lower source [3], the effective odd-dimensional result [4] and the even-dimensional asymptotic recent result [5] as above, but no matching uniform all-dimensional compact-support weighted upper theorem. The exact source proofs used from [3,4] are identified; the Fourier-shell, finite-sheet and weighted Jensen reconstruction is the additional argument here. Three independent cold mathematical reconstructions passed the torus multiplier, continued determinant, annular and weighted low-energy counting arguments and the scaling; the final broad independent live registry/current source review found no matching uniform all-dimensional compact-support upper theorem. The exact earlier lower results and the odd-dimensional upper antecedent are credited.

## References

[1] J.-C. Cuenin and R. L. Frank, Open problem: Violation of locality for Schrödinger operators with complex potentials, [arXiv:2409.11285v1](https://arxiv.org/abs/2409.11285v1), 2024 CIRM meeting, §2.1 Question 2 and following optimal-power question.

[2] S. Bögli, S. Petpradittha and F. Štampach, On Lieb–Thirring inequalities for multidimensional Schrödinger operators with complex potentials, [arXiv:2510.02192](https://arxiv.org/abs/2510.02192), Theorem 1. Exact higher-dimensional counterexamples to Demuth–Hansmann–Katriel, initially logarithmic power \((\log a)^\epsilon\).

[3] S. Bögli and S. Petpradittha, Optimal Lieb–Thirring type inequalities for Schrödinger and Jacobi operators with complex potentials, [arXiv:2510.02288](https://arxiv.org/abs/2510.02288), Corollaries 2.3, 2.5, 2.7 and Remarks 2.6, 2.8. Exact previous logarithm-order and polynomial lower bounds; explicit answer to [1, Question 2].

[4] J.-C. Cuenin, Effective upper bounds on the number of resonances in potential scattering, [arXiv:2209.06079v2](https://arxiv.org/abs/2209.06079v2), Mathematika, DOI [10.1112/mtk.70000](https://doi.org/10.1112/mtk.70000), Theorem 1.1 Eq. (9), §1.4 benchmark, §1.5 determinant, Prop. 5.6 and §6. Effective **odd-dimensional** resonance counts and physical-radius bound. 

[5] T. Cunningham, Schrödinger operators with generic potentials achieve maximal resonance density, [arXiv:2606.09358](https://arxiv.org/abs/2606.09358), 2026, Theorems 1.3, 2.3. Recent even-dimensional sharp asymptotic integrated nonphysical-sheet resonance counting; not a uniform strong-coupling physical-sheet bound.

[6] NIST Digital Library of Mathematical Functions, [Bessel and Hankel functions, §§10.7–10.8](https://dlmf.nist.gov/10). Standard small-argument fixed-order expansions.

[7] A. A. Abramov, A. Aslanyan and E. B. Davies, Bounds on complex eigenvalues and resonances, J. Phys. A 34 (2001), 57–72. Classical localization/radius antecedent as cited by [4].
