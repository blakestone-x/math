# Continuous periodic dilation systems can be Schauder bases without boundedly invertible coordinate maps

## Abstract

Boulton's 2015 AIM problem states that a periodic sine-dilation system is a Schauder basis if and only if its coordinate map from the standard sine basis is boundedly invertible. The bounded invertibility question is distinct from the ordinary Schauder basis question. We construct explicit continuous real odd symmetric periodic profiles whose dilations form Schauder bases in every \(L^p(0,1)\), \(1<p<\infty\), for a nonempty explicit range of fractional exponents, while the coordinate map is bounded, injective and has dense nonclosed range. In the Hilbert case the exact threshold for our profiles is \(0<\alpha<1/2\); for general \(p\) we prove the sufficient range \(0<\alpha<\min(1/p,1-1/p)\) and exclude \(\alpha\ge1/2\). The mechanism is the single-generator dilation shift, weighted one-variable Fourier partial projections on its Hilbert-space chains, bounded imaginary powers via discrete singular-integral transference, and analytic interpolation of the conjugated partial-basis projections. This corrects the claimed equivalence under the usual meaning of Schauder basis; it does not dispute the distinct bounded-inverse criterion or claim a complete characterization of arbitrary profiles.

## 1. Statement and exact source scope

Write \(e_n(x)=\sqrt2\sin(n\pi x)\), \(n\ge1\), on \((0,1)\). Fix an odd integer \(b\ge3\), for example \(b=3\). For real \(\alpha>0\) put
\[
 f_\alpha(x)=\sum_{j=0}^{\infty}c_j(\alpha)e_{b^j}(x),
 \qquad
 c_j(z)=(-1)^j\binom zj,\qquad
 (1-w)^z=\sum_{j\ge0}c_j(z)w^j\quad(|w|<1).
 \tag{1}
\]
All \(c_j\) are polynomials in \(z\), with \(c_0=1\). We use the analytic branch of the power on \(|w|<1\) equal to one at \(w=0\).

**Theorem 1.** Let \(1<p<\infty\).
   
(a) The function \(f_\alpha\) is real, continuous, odd, \(2\)-periodic, and satisfies \(f_\alpha(1/2+x)=f_\alpha(1/2-x)\). The coordinate map from sines to dilates,
\[
 A_\alpha e_n=f_\alpha(nx),\qquad n\ge1,
\]
extends to a bounded injective operator on \(L^p(0,1)\), with dense range, for every \(\alpha>0\). It is not boundedly invertible for any \(\alpha>0\).

(b) The naturally ordered sequence \(f_\alpha(nx)\), \(n=1,2,\ldots\), is a Schauder basis of \(L^p(0,1)\) for
\[
 0<\alpha<\min(1/p,\,1-1/p). \tag{2}
\]
It is not equivalent to the standard sine basis. In particular for every \(p\in(1,\infty)\), including non-Hilbert exponents, there is a continuous profile satisfying all the assumptions on Boulton's problem sheet whose dilates are a Schauder basis although \(0\in\sigma(A_\alpha)\).

(c) For every \(1<p<\infty\), these dilates are not a Schauder basis when \(\alpha\ge1/2\). Thus for \(p=2\) their basis threshold is exactly \(0<\alpha<1/2\). For \(p\ne2\) the interval between the sufficient endpoint in (2) and \(1/2\) is not classified here.

Boulton's original problem [1], the single-page 2015 AIM problem sheet, literally states the Schauder-basis property of the dilates as equivalent to bounded invertibility of their coordinate map \(A\), then asks for a coefficient criterion for \(0\notin\sigma(A)\) when \(p\ne2\). His specified function class is exactly the continuity and the three periodic/reflection conditions in (a). Under the ordinary definition of a Schauder basis (unique norm-convergent expansion in the indicated order), the two properties are not equivalent. They *would* be equivalent if the stronger requirement were that the dilated basis be equivalent to the sine basis. Theorem 1 gives explicit profiles exhibiting the distinction for all the requested exponents, not just in the Hilbert case.

The distinct coefficient problem of bounded invertibility has an earlier precise treatment in He [2], WRS-P000974: his Theorem 1 gives an exact criterion in terms of finite unweighted divisor matrices and their inverses. We do not dispute or reprove that invertibility criterion and do not claim a first solution of the bounded-inverse problem. The absolute-summability framework, Hilbert Dirichlet multiplier theory [3], Boulton–Lord and Boulton–Melkonian approaches [4,5], and the recent Billner–Schneider treatment [6] are explicitly credited. In particular Billner–Schneider's formulation carefully distinguishes a sufficient bounded-inverse construction of Schauder bases from its exact Hilbert Riesz-basis criterion. Nikolski's recent survey [10, §1.8(E)] also distinguishes the two basis notions, and recalls the classical product Muckenhoupt criterion for rectangular Bohr Fourier partial sums, including the earlier work of Nielsen and Treil–Volberg cited there. The one-generator Hilbert calculation below is an elementary special case of this weighted-basis mechanism: for a single prime, the natural integer cutoff restricts to a one-variable interval inside each orthogonal chain. The non-Hilbert physical-space interpolation is the additional ingredient here; we do not claim a first weighted Hilbert conditional-basis criterion.

## 2. The dilation shift and coefficient structure

Work on the odd subspace \(X_p\) of \(L^p(\mathbb R/(2\mathbb Z))\) with normalized measure. Odd extension identifies it isometrically with \(L^p(0,1)\). The \(e_n\)'s form a Schauder basis in their natural order for \(1<p<\infty\), since the ordinary Fourier partial-sum operators are uniformly bounded on these spaces. The sine coefficient of \(u\) will be denoted \(\widehat u(n)=\int_0^1 u(x)e_n(x)\,dx\); the sine functions are real.

Let \(M:X_p\to X_p\) be the isometry \(Mu(x)=u(bx)\). Multiplication by the integer \(b\) on the circle preserves Haar measure and oddness, hence also the norm. It sends \(e_n\) to \(e_{bn}\). In particular for every \(j\ge0\),
\[
 \widehat{M^ju}(n)=
 \begin{cases}\widehat u(n/b^j),& b^j\mid n,\\0,&b^j\nmid n.\end{cases} \tag{3}
\]
The identities extend from sine polynomials by density and boundedness of the coefficient functionals. Let \(S_N\) be the sine partial-sum projection onto \(e_1,\ldots,e_N\).

For \(\operatorname{Re}z>0\), the coefficients \(c_j(z)\) are absolutely summable. A simple elementary estimate follows from
\[
 c_j(z)=-\frac{z}{j}\prod_{k=1}^{j-1}(1-z/k)\quad(j\ge1).
\]
Using \(\log|1-z/k|\le-\operatorname{Re}z/k+|z|^2/(2k^2)\) whenever the factor is nonzero, and the harmonic-sum comparison with \(\log j\), one gets \(|c_j(z)|\le C_z j^{-1-\operatorname{Re}z}\) (a zero factor only makes the estimate easier). The constants can be chosen uniformly on compact subsets of the right half-plane. Thus
\[
 A_z=\sum_{j=0}^{\infty}c_j(z)M^j \tag{4}
\]
converges in operator norm on every \(X_p\) for \(\operatorname{Re}z>0\). For real \(\alpha>0\), the series defining \(f_\alpha\) in (1) is uniformly and absolutely convergent as a series of continuous bounded sine functions. The frequencies \(b^j\) are odd, so each term has exactly the stated oddness, periodicity, and symmetry about \(1/2\). Also \(A_\alpha e_n=f_\alpha(nx)\). This proves the regularity and boundedness assertions of (a).

For \(\operatorname{Re}z>0\), the coefficient formula
\[
 \widehat{A_z u}(n)=
  \sum_{\substack{j\ge0\\ b^j\mid n}} c_j(z)\widehat u(n/b^j) \tag{5}
\]
has only finitely many terms at each \(n\). The convolution inverse is therefore defined formally by the coefficients \(c_j(-z)\), since \((1-w)^z(1-w)^{-z}=1\). We do not assume that the corresponding inverse operator is bounded. The triangular formula (5), with \(c_0=1\), implies injectivity by induction on \(n\), using uniqueness of Fourier coefficients.

We will use the formal inverse only after applying the finite projection \(S_N\). Set
\[
 C_N(z)u=\sum_{n=1}^N
   \left(\sum_{b^j\mid n}c_j(-z)\widehat u(n/b^j)\right)e_n,\qquad
 T_N(z)=A_z C_N(z).
 \tag{6}
\]
Here \(C_N(z)\) is a well-defined finite rank operator for every complex \(z\), with polynomial coefficients in \(z\). For real \(\alpha>0\), the formal convolution identity proves
\[
 T_N(\alpha)A_\alpha e_n=
 \begin{cases} A_\alpha e_n,& n\le N,\\0,&n>N.\end{cases} \tag{7}
\]
Indeed \(C_N(\alpha)A_\alpha e_n\) is exactly \(S_N e_n\) by the finite triangular coefficient identity. Our central goal will be to bound \(T_N(\alpha)\) uniformly over \(N\). This is quite different from bounding \(A_\alpha^{-1}\) as an operator on the whole space.

## 3. Bounded imaginary powers on all odd \(L^p\) spaces

We need a uniform bound for the boundary operators \(A_{it}\) and their inverses in a suitable analytic strip. The proof is included to avoid any transfer assumption specific to the physical sine basis.

**Lemma 2.** For \(t\in\mathbb R\) and \(1<p<\infty\), the Abel operators
\[
 A_{it,r}=\sum_{j\ge0}c_j(it)r^j M^j,\qquad 0<r<1,
\]
satisfy
\[
 \|A_{it,r}\|_{X_p\to X_p}\le B_p\exp(B_p(1+t^2)) \tag{8}
\]
uniformly in \(r\). They have a weak operator limit \(A_{it}\) with the same bound, obeying (5) with \(z=it\), and \(A_{it}^{-1}=A_{-it}\).

*Proof.* We first treat convolution on the discrete group \(\mathbb Z\). Write \(K_r(j)=c_j(it)r^j\) for \(j\ge0\), and \(K_r(j)=0\) for \(j<0\). The case \(t=0\) is the identity kernel; otherwise the recurrence
\[
 c_{j+1}(it)=\frac{j-it}{j+1}\,c_j(it)
\]
shows, for \(j\ge1\),
\[
 |c_j(it)|=\frac{|t|}{j}
      \prod_{k=1}^{j-1}|1-it/k|
 \le\frac{|t|}{j}\exp\!\left(\frac{t^2}{2}\sum_{k=1}^{\infty}k^{-2}\right).
\]
Also \(c_{j+1}(it)-c_j(it)=-(1+it)c_j(it)/(j+1)\). It follows, uniformly in \(r\), that
\[
 |K_r(j)|\le D_t/j,\qquad
 |K_r(j+1)-K_r(j)|\le D_t/j^2\quad(j\ge1), \tag{9}
\]
where \(D_t\le C\exp(C(1+t^2))\). For the second estimate, split the difference into \(r^{j+1}(c_{j+1}-c_j)\) and \((r^{j+1}-r^j)c_j\), using \((1-r)r^j\le1/(j+1)\). On the negative integers the kernel is identically zero. Further \(|K_r(0)|=1\).

Its Fourier multiplier on the dual circle is exactly \((1-r e^{i\theta})^{it}\), up to the choice of Fourier sign. The argument of \(1-r e^{i\theta}\) lies between \(-\pi/2\) and \(\pi/2\); hence Parseval gives a uniform convolution bound on \(\ell^2(\mathbb Z)\) of at most \(e^{\pi|t|/2}\). Estimate (9) also gives the usual discrete Hörmander bound
\[
 \sum_{|n|>2|h|,\ n\in\mathbb Z}
 |K_r(n-h)-K_r(n)|\le C D_t
 \quad(h\in\mathbb Z\setminus\{0\}). \tag{10}
\]
For \(n>2|h|\), sum the consecutive differences in (9) between \(n-h\) and \(n\), each index comparable to \(n\), and then sum the resulting \(C D_t|h|/n^2\). For \(n<-2|h|\) both indices are negative and the difference is zero.

For clarity, these two facts imply the uniform strong \(\ell^p\) convolution bounds by the standard discrete Calderón–Zygmund argument, which can be proved as follows. For a finitely supported sequence \(x\) and threshold \(s>0\), choose maximal dyadic integer intervals with average \(|x|>s\). Their total cardinality is at most \(\|x\|_1/s\); their parent intervals have averages at most \(s\). Replace \(x\) within each selected interval by its mean to obtain \(g\); then \(\|g\|_\infty\le2s\), \(\|g\|_1\le\|x\|_1\). The remaining pieces \(b_I\) have mean zero, are supported on their respective intervals \(I\), and \(\sum_I\|b_I\|_1\le2\|x\|_1\). The \(\ell^2\) convolution bound and Chebyshev give an exceptional count at most \(C e^{\pi|t|}\|x\|_1/s\) for \(K_r*g\) exceeding \(s/2\). Enlarge each bad interval about one of its integer points \(a_I\) to include all \(n\) with \(|n-a_I|\le2\,|I|\); their union has total cardinality at most \(C\|x\|_1/s\). Outside this union the mean-zero identity
\[
 K_r*b_I(n)=\sum_{m\in I} b_I(m)\big(K_r(n-m)-K_r(n-a_I)\big)
\]
and (10) imply that the sum of absolute values of the result outside the enlarged interval is at most \(C D_t\|b_I\|_1\). Summing over \(I\) and using Markov proves the uniform weak-\((1,1)\) bound. Classical Marcinkiewicz interpolation with the strong \(\ell^2\) estimate yields strong \(\ell^p\) bounds for \(1<p<2\). By duality, applying the same argument to the adjoint kernel \(\overline{K_r(-j)}\), it yields the bounds for \(2<p<\infty\). These bounds have the form \(B_p\exp(B_p(1+t^2))\). For each \(r<1\) all series are absolutely convergent, so the argument and approximation apply directly to their bounded convolution operators.

We transfer the bound to \(M\) using only its isometry property. If \(\sum_{j=0}^J a_j M^j\) is a finite polynomial, for fixed \(u\) form the sequence \(M^ku(x)\), \(0\le k\le L+J-1\), extended by zero outside this range. At indices \(0\le k\le L-1\), convolution by the finite kernel \((a_j)\) with the forward shift gives
\[
 M^k\sum_{j=0}^J a_j M^j u(x).
\]
Integrating the \(\ell^p\) convolution inequality over \(x\) and using isometry of every \(M^k\) gives
\[
 L\left\|\sum_{j=0}^J a_j M^j u\right\|_p^p
 \le (L+J)\,\|C_a\|_{\ell^p(\mathbb Z)\to\ell^p(\mathbb Z)}^p\,\|u\|_p^p.
\]
The forward-shift convolution norm equals the usual one by reflection of the integer index. Letting \(L\to\infty\) proves the desired one-sided isometric transference. Truncation in the absolutely convergent series for fixed \(r<1\), both on \(\ell^p\) and on \(X_p\), now proves (8).

The spaces \(X_p\) are reflexive. For each fixed \(u\), the bounded family \(A_{it,r}u\), \(r\uparrow1\), has weak cluster points, and at each fixed sine frequency its coefficient tends to the finite sum (5) with \(z=it\), by (3). Any weak cluster point is consequently unique by Fourier uniqueness. For instance, weak convergence of the whole family follows by testing against sine polynomials and then using their density in the dual and the uniform bound. Thus its weak limit defines a bounded linear operator \(A_{it}\) satisfying (5).

The same construction applies to \(-t\). Computing each individual Fourier coefficient in the composition \(A_{it}A_{-it}\) uses only finitely many terms, so the ordinary power-series product \((1-w)^{it}(1-w)^{-it}=1\) gives exactly the coefficient of \(u\). Fourier uniqueness proves \(A_{it}A_{-it}=I\) and likewise the opposite composition. This completes Lemma 2. \(\square\)

On the imaginary boundary of (6), define \(T_N(it)=A_{it}C_N(it)\). Since \(C_N(it)=S_N A_{-it}\) by (5), and the sine partial projections \(S_N\) are uniformly bounded on \(X_p\), we have established
\[
 \sup_N\|T_N(it)\|_{X_p\to X_p}
 \le B'_p\exp(B'_p(1+t^2)). \tag{11}
\]

## 4. The Hilbert boundary: weighted one-variable Hardy projections

Fix
\[
 0<\beta<1/2.
\]
We prove the other boundary estimate
\[
 \sup_N\|T_N(\beta+it)\|_{X_2\to X_2}
 \le B_\beta\exp(B_\beta(1+|t|)). \tag{12}
\]

In \(X_2\), split the orthonormal sine basis into the mutually orthogonal \(b\)-chains
\[
 {\cal H}_r=\overline{\operatorname{span}}\{e_{r b^k}:k\ge0\},
 \quad r\ge1,\quad b\nmid r. \tag{13}
\]
Every positive integer has a unique such expression, even when \(b\) is composite: repeatedly divide by \(b\) until further division is impossible. Thus these chains give an orthogonal direct sum of the Hilbert space. On each chain \(M\) is unitarily equivalent to multiplication by \(w\) on the standard one-variable Hardy space \(H^2(\mathbb D)\), sending \(e_{r b^k}\) to \(w^k\). Hence \(A_z\) is multiplication by \(F_z(w)=(1-w)^z\) there.

Consider a polynomial \(h\) in the Hardy-variable chain. For \(z=\beta+it\), \(F_z^{-1}h\) belongs to \(H^2\): its boundary magnitude is comparable, by factors depending on \(t\), to \(|1-e^{i\theta}|^{-\beta}|h(e^{i\theta})|\), square integrable because \(\beta<1/2\). Equivalently the radial \(H^2\) norms are uniformly bounded by the same power singularity estimates; the analytic function has the indicated boundary values. A finite truncated inverse in (6) is thus exactly the ordinary Taylor partial sum of \(F_z^{-1}h\). The sine cutoff \(N\) on chain \(r\) is the initial chain interval \(0\le k\le m\) with \(r b^k\le N\), or empty. Denote by \(P_m\) the singular-variable Fourier partial projection retaining the nonnegative powers \(0,\ldots,m\). Then the chain component of (6) is
\[
 h\longmapsto F_z P_m(F_z^{-1}h). \tag{14}
\]

The weight \(w_\beta(e^{i\theta})=|1-e^{i\theta}|^{2\beta}\) is a classical circle \(A_2\) weight for \(0<\beta<1/2\). One may check this directly: near \(\theta=0\) it is comparable to \(|\theta|^{2\beta}\); intervals approaching or meeting zero give averages of \(w_\beta\), \(w_\beta^{-1}\) whose product is bounded since the two powers lie in \((-1,1)\), and away from zero the weight is locally comparable to a positive constant. The classical weighted Hilbert-transform theorem of Hunt, Muckenhoupt and Wheeden [7] implies boundedness of the Riesz projection \(P_+\) on its weighted \(L^2\) space. Since
\[
 P_m g=P_+g-e^{i(m+1)\theta}P_+(e^{-i(m+1)\theta}g),
\]
all \(P_m\) have uniformly bounded norms on \(L^2(w_\beta)\). The multiplication by unit characters is isometric even for the weighted norm.

The actual weight for \(z=\beta+it\) is
\[
 w_z=|F_z(e^{i\theta})|^2=w_\beta
     \exp(-2t\,\arg(1-e^{i\theta})).
\]
The argument lies in \([-\pi/2,\pi/2]\) except at the measure-zero singular point, so \(w_z/w_\beta\) lies between \(e^{-\pi|t|}\) and \(e^{\pi|t|}\). The weighted projections therefore have norms bounded by \(C_\beta e^{\pi|t|}\) on \(L^2(w_z)\), simply comparing the two weighted norms. From (14) we obtain
\[
 \|F_z P_m(F_z^{-1}h)\|_2
 =\|P_m(F_z^{-1}h)\|_{L^2(w_z)}
 \le C_\beta e^{\pi|t|}\|F_z^{-1}h\|_{L^2(w_z)}
 =C_\beta e^{\pi|t|}\|h\|_2. \tag{15}
\]
This argument was for analytic polynomials, which are dense in the unweighted Hardy norm. The finite operator on the chain given by the finite coefficient formula and multiplication by the bounded \(F_z\) agrees with (14), so the inequality extends to the whole chain. Orthogonality of the direct sum (13) gives the same constant uniformly over all choices of the chain cutoff \(m\), hence over all natural sine cutoffs \(N\). This proves (12). It also proves uniformity directly for \(p=2\), \(\alpha\in(0,1/2)\).

## 5. Interpolation of the conjugated natural partial projections

We prove the sufficient \(L^p\) range (2). Let \(p\ne2\) and \(0<\alpha<\min(1/p,1-1/p)\). Choose \(p_0\in(1,\infty)\), \(0<\beta<1/2\), and \(0<\eta<1\) so that
\[
 \alpha=\eta\beta,\qquad \frac1p=\frac{1-\eta}{p_0}+\frac{\eta}{2}. \tag{16}
\]
For \(p<2\), choose \(2\alpha<\eta<2(1-1/p)\) and solve for \(p_0\in(1,p)\); for \(p>2\), choose \(2\alpha<\eta<2/p\) and solve for \(p_0>p\). These intervals are nonempty by (2), and the resulting \(\beta=\alpha/\eta\) lies in \((0,1/2)\).

In order to use an entirely explicit analytic interpolation family even at the boundary \(\operatorname{Re}z=0\), suppress all infinite series by two additional frequency cutoffs. For integers \(M_0,N\ge1\), consider the family
\[
 U_{M_0,N}(z)=S_{M_0}T_N(z)S_{M_0},
 \qquad 0\le\operatorname{Re}z\le\beta. \tag{17}
\]
Although \(T_N\) on the boundary was defined via Abel-limits, every Fourier coefficient of (17) is a finite convolution sum of the polynomials \(c_j(z),c_j(-z)\). Thus (17) is in fact an entire finite-rank operator family when interpreted by these matrix coefficients, agreeing with the bounded constructions on the strip. It is defined on every \(L^p\) via the same finite coefficient pairings and output polynomials. For application of interpolation on full \(L^p\) spaces one may compose with the contractive odd projection on the circle; its restrictions on \(X_p\) are unchanged, and the standard complex interpolation of \(L^p\) spaces then applies.

By (11) and uniform boundedness of the sine partial-sum operators, the operator norms of (17) from \(X_{p_0}\) to itself on the imaginary boundary are bounded by \(B\exp(B(1+t^2))\), uniformly in \(M_0,N\). By (12) its \(X_2\) norm on \(\operatorname{Re}z=\beta\) is bounded by \(B'\exp(B'(1+|t|))\), again uniformly. These vertical growth factors are harmless in the complex interpolation theorem: for a fixed sufficiently large real \(d>0\), replace \(U_{M_0,N}(z)\) by \(e^{d z^2}U_{M_0,N}(z)\), whose boundary norms are uniformly bounded in \(t,M_0,N\), since \(|e^{d(\xi+it)^2}|=e^{d\xi^2-dt^2}\). At each fixed pair of cutoffs the matrix entries of \(U_{M_0,N}\) are polynomials in \(z\), so the damped analytic family satisfies the strip growth requirements in the usual Stein interpolation theorem (rescale the strip horizontally by \(\beta\)). Applying it at \(z=\eta\beta=\alpha\), using (16), yields
\[
 \|U_{M_0,N}(\alpha)\|_{X_p\to X_p}\le C_{\alpha,p} \tag{18}
\]
independently of \(M_0,N\), after undoing the harmless scalar damping factor at the real interpolation point.

For each sine polynomial \(u\) and each fixed \(N\), as \(M_0\to\infty\) the right cutoff eventually acts as the identity; the left cutoff tends in \(X_p\) to the identity on \(T_N(\alpha)u\), since the sine system is a Schauder basis. The operator \(T_N(\alpha)\) is bounded for each fixed \(N\), by (4) and (6). Passing to the limit in (18) first on these polynomials, then using their density, proves
\[
 \sup_{N\ge1}\|T_N(\alpha)\|_{X_p\to X_p}<\infty. \tag{19}
\]
This argument establishes the uniform boundedness of the actual **natural-order sine cutoff conjugates** (6), rather than a collection of differently ordered fiberwise bases. This ordering issue is important outside the Hilbert case, where the orthogonality of the chains is not available directly.

## 6. Density, noninvertibility, and the basis conclusion

We prove the necessary density and noninvertibility before using (19).

Under the ordinary \(L^p\)-\(L^{p'}\) dual pairing, the adjoint \(M^*\) on \(X_{p'}\) is a contraction and sends \(e_n\) to \(e_{n/b}\) if \(b\mid n\), and to zero otherwise. This follows directly from (3) or the usual transfer averaging over the \(b\) preimages of the multiplication map. Consequently \((M^*)^j\to0\) strongly on the odd subspace \(X_{p'}\): it is eventually zero on each sine polynomial, and extends to all vectors by density and the contraction bound.

For \(0<\delta<1\) the powers \(A_\delta^*=(I-M^*)^\delta\) and \(A_{1-\delta}^*=(I-M^*)^{1-\delta}\) are defined by absolutely summable real coefficient series. Their product is \(I-M^*\), since their scalar power series multiply to \(1-w\), and absolute convergence permits multiplication of the operator series. If \(A_\delta^*v=0\), then \((I-M^*)v=0\), forcing \(v=0\) by strong convergence of the adjoint powers. Thus \(\ker A_\delta^*=0\). For general \(\alpha>0\), choose a positive integer \(m>\alpha\) and put \(\delta=\alpha/m\in(0,1)\). The absolutely convergent operator products give \(A_\alpha=A_\delta^m\), so \(A_\alpha^*\) is injective too. Hahn–Banach proves that \(A_\alpha\) has dense range for all \(\alpha>0\).

On the other hand, for every \(0<r<1\) the absolutely convergent sine series
\[
 \psi_r=\sum_{j=0}^{\infty}r^j e_{b^j}
\]
is a nonzero vector in every \(X_{p'}\), and satisfies \(M^*\psi_r=r\psi_r\). Using the real absolutely summable coefficients \(c_j(\alpha)\) and the adjoint formula gives
\[
 A_\alpha^*\psi_r=(1-r)^\alpha\psi_r. \tag{20}
\]
As \(r\uparrow1\), the scalars in (20) tend to zero. Normalizing the dual vectors shows that \(A_\alpha^*\) is not bounded below. In particular \(A_\alpha\) cannot be boundedly invertible. Its dense range is not closed, since an injective bounded map with dense closed range would be a bounded isomorphism. This proves the remaining assertions of (a).

Let \(f_n=A_\alpha e_n\). For \(\alpha\) in (2), the partial projections \(T_N(\alpha)\) are uniformly bounded by (19) and (15), and their action on the \(f_n\)'s is (7). Their span is dense: for any \(u\) approximate \(u\) by sine polynomials, apply the bounded \(A_\alpha\), and use its dense range. The \(f_n\)'s are linearly independent by the triangular leading sine coefficient \(c_0=1\), or the injectivity of \(A_\alpha\).

Uniform boundedness and (7) imply \(T_N(\alpha)u\to u\) for every \(u\in X_p\): use density of the span on which equality eventually holds and pass by the uniform bound. The explicit formula (6) writes these partial sums as
\[
 T_N(\alpha)u=\sum_{n=1}^N a_n(u) f_n,\qquad
 a_n(u)=\sum_{b^j\mid n}c_j(-\alpha)\widehat u(n/b^j),
 \tag{21}
\]
where each \(a_n\) is a bounded linear functional, a finite sum of sine coefficient evaluations. Its biorthogonality to \(f_k\) is the coefficient convolution identity used in (7). Any convergent expansion in the \(f_n\)'s has uniquely these coefficients, by applying the continuous functionals \(a_n\) to the expansion. Thus (21) is precisely a Schauder basis in the usual sense.

If this basis were equivalent to the sine basis, the unique map between the two bases would be a bounded isomorphism taking \(e_n\) to \(f_n\). On sine polynomials it is \(A_\alpha\) and hence, by density, is \(A_\alpha\) everywhere. This is impossible by (20). Theorem 1(b) follows. In the Hilbert case equivalence to an orthonormal basis is exactly the Riesz-basis condition, so these bases are non-Riesz.

## 7. A necessary bound on the exponent for every \(p\)

It remains to prove Theorem 1(c). Suppose for contradiction that \(\alpha\ge1/2\) and the sequence \(f_n=A_\alpha e_n\) is a Schauder basis. Its coefficient functionals must still be the formula (21), since it follows on the dense finite span by triangular convolution and extends continuously. In particular for \(n=b^J\),
\[
 a_{b^J}(u)=\sum_{j=0}^J c_j(-\alpha)\widehat u(b^{J-j}). \tag{22}
\]
All the \(f_n\)'s have the same positive \(L^p\) norm as \(f_\alpha\) (dilations by every positive integer are isometries on the odd circle). The coordinate projections of a Schauder basis are uniformly bounded, since they are differences of consecutive uniformly bounded basis partial projections. Their individual norms are exactly \(\|f_n\|_p\|a_n\|_{(L^p)^*}\). Thus all coefficient functional norms must be uniformly bounded.

The norm of the functional (22) is the \(L^{p'}(0,1)\) norm of
\[
 \sum_{j=0}^J c_j(-\alpha)e_{b^{J-j}} .
\]
By the classical lacunary trigonometric series theorem of Paley and Zygmund [8], for each \(1<p'<\infty\) the \(L^{p'}\) norm of a sine polynomial with Hadamard-lacunary frequencies \(b^k\), \(b\ge3\), is comparable, with a constant independent of the number of terms and their coefficients, to the Euclidean norm of those coefficients. This applies on the odd period-two circle and hence on \((0,1)\) by the isometric odd identification. In particular
\[
 \|a_{b^J}\|\ge C_{p',b}^{-1}
     \left(\sum_{j=0}^J |c_j(-\alpha)|^2\right)^{1/2}. \tag{23}
\]
For real \(\alpha>0\),
\[
 c_j(-\alpha)=\frac{\alpha(\alpha+1)\cdots(\alpha+j-1)}{j!}
       =\frac{\Gamma(j+\alpha)}{\Gamma(\alpha)\Gamma(j+1)}
       \sim \frac{j^{\alpha-1}}{\Gamma(\alpha)} .
\]
The sum of squares in (23) diverges with \(J\) whenever \(2\alpha-2\ge-1\), i.e., \(\alpha\ge1/2\) (including logarithmic divergence at equality). This contradicts the uniform coordinate-functional bound. Thus Theorem 1(c) holds.

Optionally, in the positive range (2) these bases are in fact conditional for every \(p\), not just for \(p=2\). Indeed if the whole basis were unconditional, its subsequence \(f_{b^j}\) would be an unconditional basis for its closed span. That span is precisely the closed span of \(e_{b^j}\): inclusion follows from the series (1), and density within the chain follows by transporting the dense range of multiplication by \((1-w)^\alpha\) on \(H^2\) (or the strongly stable backward shift argument in §6 in that single chain). The same lacunary norm equivalence identifies this closed sine span in \(L^p\) with a Hilbert space. A normalized unconditional basis in a Hilbert space is Riesz (by averaging independent random signs in the unconditional inequality and using the Hilbert norm). But on this chain the multiplier \((1-w)^\alpha\) is not bounded below on \(H^2\), as follows from the chain version of the dual eigenvectors (20). The contradiction proves conditionality. This is consistent with the distinction already established without this additional observation.

## 8. Limitations and references

The answer (2) is a sufficient interval for the non-Hilbert exponents; (23) is a necessary upper bound. No assertion is made about the intermediate interval for \(p\ne2\), or a general Schauder-basis characterization for arbitrary periodic profiles. The exact operator invertibility problem is separate. In particular, He [2] solves that distinct problem with an exact coefficient criterion and is not contradicted by the present example. The distinction is instead with the literal iff statement in [1] and similar formulations if the word Schauder is taken in its ordinary, weaker sense.

[1] L. Boulton, *Schauder bases of periodic functions and multipliers*, 2015 AIM Workshop, one-page problem sheet, lines 3–27, exact profile assumptions and stated equivalence with bounded invertibility. https://nsa.fjfi.cvut.cz/problems/04_AIM_2015/2015-03/2015-03_AIM_Boulton_1.pdf

[2] Z. He, *Exact divisor-matrix norms for dilation inverses on odd \(L^p\)*, WRS-P000974/v/1 (2026), Theorem 1, pp. 1–2. Exact distinct bounded-invertibility criterion for the continuous profile class. https://worldresearchstate.com/research/papers/WRS-P000974/v/1/paper.pdf

[3] H. Hedenmalm, P. Lindqvist, K. Seip, *A Hilbert space of Dirichlet series and systems of dilated functions in \(L^2(0,1)\)*, Duke Math. J. 86 (1997), 1–37, arXiv:math/9512211. The classical Hilbert Riesz and completeness multiplier theory. https://arxiv.org/abs/math/9512211

[4] L. Boulton, G. J. Lord, *Basis properties of the p,q-sine functions*, Proc. R. Soc. A 471 (2015), 20140221. Scalar dilation shift decomposition and invertibility estimates; the orthogonal-chain Hilbert mechanism is classical here. https://pmc.ncbi.nlm.nih.gov/articles/PMC4309129/

[5] L. Boulton, H. Melkonian, *A multi-term basis criterion for families of dilated periodic functions*, Z. Anal. Anwend. 38 (2019), arXiv:1708.08545. Criteria for Hilbert Riesz bases. https://arxiv.org/abs/1708.08545

[6] Billner and Schneider, *Schauder and Riesz Bases for Higher-Dimensional Lebesgue Spaces Inspired by ReLU Neural Networks*, actual arXiv:2610.14266v1, especially Proposition 2.13 on coefficient convolution, Lemmas 2.14–2.15, and Proposition 2.17 on Hilbert Riesz bases. https://arxiv.org/html/2610.14266v1 . This paper explicitly uses bounded invertibility as a sufficient condition for general Schauder bases and an exact condition for Hilbert Riesz bases; we do not attribute to it the unconditional iff claim of [1].

[7] R. Hunt, B. Muckenhoupt, R. Wheeden, *Weighted norm inequalities for the conjugate function and Hilbert transform*, Trans. Amer. Math. Soc. 176 (1973), 227–251. Classical \(A_2\) weighted Fourier projection theorem used in §4.

[8] A. Zygmund, *Trigonometric Series*, 3rd edition, Cambridge University Press (2002), classical Hadamard-lacunary series \(L^p\) equivalence theorem (Paley's inequalities).

[9] E. M. Stein, G. Weiss, *Introduction to Fourier Analysis on Euclidean Spaces*, Princeton University Press (1971). Classical interpolation tools; §3 supplies the discrete weak-type decomposition and one-sided isometric transference in the exact form needed rather than presupposing a specialized dilation-multiplier theorem.

[10] N. Nikolski, *Dilated function systems: history, status report, and completeness via free polynomials*, arXiv:2612.00373v1, dated 30 November 2026, §1.8(E). https://arxiv.org/html/2612.00373v1 . The author gives both the natural integer cutoff difficulty and the product Muckenhoupt rectangular cutoff criterion with attribution to [Nie2013] and [TrV1997]; the one-generator Hilbert chain here specializes their weighted criterion.

Source scope: direct examination of the 2015 problem sheet, He [2], Billner–Schneider [6] and Nikolski [10], plus current targeted literature searches and independent fresh raw registry screening (WRS 14,045 and AIRR 5,302 records, 2 January 2027 00:35 UTC) found the credited exact invertibility and weighted Hilbert antecedents, but no matching all-non-Hilbert natural-order example. The root and two independent proof specialists reconstructed the 30,902-byte mathematical core without finding a gap; the root independently checked the finite-cutoff interpolation, one-sided transference and A2 chain argument. The complete own repository scan at b66d2640 found no matching broad Boulton/conditional Schauder aliases. The editorial attribution above avoids any claim of a new one-variable Hilbert A2 theorem. The general non-equivalence of arbitrary conditional bases is of course classical; the specific contribution is the explicit periodic dilated sine family in the class of [1], the natural-order basis proof for all non-Hilbert \(L^p\) exponents in (2), and the necessary upper bound in (c).
