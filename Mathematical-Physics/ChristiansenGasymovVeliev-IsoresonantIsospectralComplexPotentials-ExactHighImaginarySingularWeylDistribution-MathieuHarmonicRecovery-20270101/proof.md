# Singular-value Weyl invariants distinguish isoresonant complex Schrödinger potentials and isospectral Hill families

## Abstract

We develop global singular-spectrum and norm invariants for the spectral/pseudospectral discrimination problem posed by Christiansen at the 2015 AIM workshop. For a bounded compactly supported complex potential on \(\mathbb R^d\), the discrete singular spectrum of the resolvent at the high imaginary energies \(z=\pm iy\) encodes the entire value distribution of the imaginary part of the potential. Precisely, the number of squared singular values exceeding the threshold \((y^2-Ey)^{-1}\), for each \(E>0\), is asymptotic to a fourth-order semiclassical phase volume at scale \(y^{d/4}\). Abel inversion recovers the positive and negative value distributions, while the ordinary resolvent norm already recovers the two essential extrema of the imaginary part. The result applies to Christiansen's nontrivial resonance-free angular potentials: with transverse factor fixed, the invariant recovers the radial amplitude rearrangement, hence the full profile in the nonincreasing nonnegative radial subclass, and discriminates smooth amplitude/dilation families even when resonance data coincide. On the circle, the ordinary high-imaginary resolvent norm separates every isospectral Mathieu–Hill family with fixed Fourier-frequency pair modulo translation and reflection. A quartic-well correction to that norm further recovers the absolute frequency of every one-sided single-harmonic potential, despite their identically free periodic spectra. Along left oblique rays the singular counts additionally recover the entire negative spectra of the selfadjoint real-imaginary Schrödinger pencil, at each fixed real pencil parameter. He’s earlier solution [6] uses spatially labelled localized resolvent norms to recover the complete potential; our invariants use only global resolvent singular spectra or ordinary global norms. These are exact distinguishing invariants and not a general uniqueness theorem for arbitrary isoresonant potentials.

## 1. The singular-resolvent count

Let \(V\in L^\infty(\mathbb R^d)\) have compact essential support, and let \(H=-\Delta+V\) on \(L^2(\mathbb R^d)\), domain \(H^2(\mathbb R^d)\), with \(-\Delta\) nonnegative. Write \(J=\operatorname{Im}V\). For \(\sigma=\pm1\) and \(y>\|V\|_\infty\), \(H-\sigma i y\) is invertible by the free resolvent Neumann series. Denote
\[
R_\sigma(y)=(H-\sigma iy)^{-1}.
\]
For \(E>0\) and \(y>\max(E,\|V\|_\infty)\), define
\[
n_\sigma(y,E)
=\#\{\lambda\in\sigma_\mathrm{disc}(R_\sigma(y)R_\sigma(y)^*):
\lambda>(y^2-Ey)^{-1}\},
\tag{1}
\]
counting eigenvalues with multiplicity. The threshold is strictly above the top \(1/y^2\) of the essential spectrum of this positive operator: indeed \(R_\sigma-R_{0,\sigma}\) is compact by the local Rellich theorem and resolvent identity, and the free squared singular spectrum is the Fourier-multiplier range \([0,1/y^2]\). Thus \(n_\sigma(y,E)<\infty\). Equivalently this counts singular values of \(R_\sigma(y)\) above \((y^2-Ey)^{-1/2}\), including multiplicities. Let \(\gamma=d/4\) and let \(v_d\) denote the Euclidean unit ball volume.

**Theorem 1.** For every \(d\geq1\), bounded compactly supported \(V\), \(E>0\) and \(\sigma=\pm1\),
\[
\lim_{y\to\infty}y^{-d/4}n_\sigma(y,E)
=\frac{v_d}{(2\pi)^d}\int_{\mathbb R^d}(2\sigma J(x)-E)_+^{d/4}\,dx.
\tag{2}
\]
At the endpoint of the singular spectrum one has the separate exact norm asymptotic
\[
\lim_{y\to\infty}\left[y-\|R_\sigma(y)\|^{-1}\right]
=\operatorname*{ess\,sup}_{x\in\mathbb R^d}\sigma J(x).
\tag{3}
\]
The supremum in (3) is nonnegative because \(J\) vanishes outside a compact set.

The full family of limits (2), for both signs and all \(E>0\), determines the distributions
\[
\mu_\pm((t,\infty))=|\{x:\ \pm J(x)>t\}|,\qquad t>0,
\tag{4}
\]
and hence all finite positive-order moments of \(|J|\), as well as the separate positive/negative distributions. No information about the spatial location of level sets is claimed.

In the question sheet [1], Christiansen asked whether spectral or pseudospectral data can discriminate potentials in her explicitly isoresonant classes, including analogous isospectral families on the circle. We use the full singular-spectrum count in (1) for the distribution invariant, and the ordinary resolvent norm in (3) for several exact subfamily classifications. The count (1) is stronger data than the usual norm-defined pseudospectrum. Resonance and ordinary spectral coincidences alone do not imply equality of these invariants.

## 2. Reduction to a fourth-order positive form

Let \(B_\sigma=H-\sigma iy\). It is a closed densely defined bijection with bounded inverse for large \(y\). The positive selfadjoint operator \(B_\sigma^*B_\sigma\) is associated with the closed form \(\|B_\sigma u\|_2^2\) on \(H^2\). Polar decomposition, or direct inversion of both factors, gives
\[
(B_\sigma^*B_\sigma)^{-1}=R_\sigma(y)R_\sigma(y)^* .
\tag{5}
\]
The quadratic form identity
\[
\|B_\sigma u\|_2^2
=y^2\|u\|_2^2+\|Hu\|_2^2-2\sigma y\int J|u|^2
\tag{6}
\]
follows from expanding the square and the fact that the kinetic contribution to \(\langle u,Hu\rangle\) is real. Put \(h=y^{-1/4}\). The shifted and scaled operator \((B_\sigma^*B_\sigma-y^2I)/y\) is therefore associated with
\[
q_h[u]=h^4\|(-\Delta+V)u\|_2^2-\int W(x)|u(x)|^2\,dx,\qquad W=2\sigma J.
\tag{7}
\]
This is a lower bounded selfadjoint form on \(H^2\). By (5) the exact count (1) equals \(N(q_h<-E)\), the number of eigenvalues strictly below \(-E\) of the associated operator. This equality fixes all signs and the square-root singular-value threshold: eigenvalues \(\lambda\) of (5) larger than \((y^2-Ey)^{-1}\) correspond exactly to eigenvalues \(s\) of \(B_\sigma^*B_\sigma\) smaller than \(y^2-Ey\).

For \(0<\epsilon<1\), the Cauchy-Schwarz/Young estimates give uniformly on the form domain
\[
(1-\epsilon)h^4\|\Delta u\|_2^2-\int W|u|^2
-C_\epsilon h^4\|u\|_2^2
\le q_h[u]\le
(1+\epsilon)h^4\|\Delta u\|_2^2-\int W|u|^2
+C_\epsilon h^4\|u\|_2^2,
\tag{8}
\]
with \(C_\epsilon\) depending only on \(\epsilon,\|V\|_\infty\). This only needs boundedness of \(V\), not derivatives. We first establish the auxiliary semiclassical law for the selfadjoint model
\[
T_h^c(W)=c h^4(-\Delta)^2-W,\qquad c>0,
\tag{9}
\]
with form domain \(H^2(\mathbb R^d)\). The model is nonnegative kinetic energy plus a relatively compact bounded addition, so it has only discrete spectrum below zero, with finitely many eigenvalues below each fixed negative threshold.

**Lemma 2 (fourth-order semiclassical count).** For real bounded compactly supported \(W\), every \(c>0\), and \(E>0\),
\[
\lim_{h\downarrow0}h^d N(T_h^c(W)<-E)
=\frac{v_d}{(2\pi)^d}c^{-d/4}\int(W-E)_+^{d/4}.
\tag{10}
\]

We give an elementary coherent-state proof in the continuous case and a trace-ideal approximation for bounded measurable potentials, so no regularity or threshold hypothesis is left implicit.

### 2.1. Coherent states and the Riesz mean for continuous \(W\)

It suffices first to take \(c=1\); general \(c\) follows by changing \(h\) to \(c^{1/4}h\). Let \(\phi\in C_c^\infty(\mathbb R^d;\mathbb R)\) be radial, with \(\|\phi\|_2=1\). Define the normalized coherent states
\[
\phi_{x,p}^h(u)=h^{-d/4}\phi((u-x)/\sqrt h)e^{ip\cdot u/h}.
\]
They have resolution of identity
\[
(2\pi h)^{-d}\int_{\mathbb R^{2d}}
|\phi_{x,p}^h\rangle\langle\phi_{x,p}^h|\,dx\,dp=I
\tag{11}
\]
in the weak sense; this follows by Plancherel in \(p\), then integration in \(x\). For scalar symbols \(a(x,p)\) let \(\mathcal A_h(a)\) be the anti-Wick operator or form defined by this coherent-state integral.

For the kinetic symbol \(|p|^4\), the anti-Wick operator is the Fourier multiplier obtained by convolving \(|\xi|^4\) against the momentum window of width \(\sqrt h\). More precisely,
\[
\mathcal A_h(|p|^4)=h^4(-\Delta)^2+\beta_2h\,h^2(-\Delta)+\beta_4h^2 I
\tag{12}
\]
for fixed nonnegative constants \(\beta_2,\beta_4\). To see this, take the Fourier transform of each window and integrate \(x\) first: the resulting multiplier at physical frequency \(\xi\) is \(\int|h\xi+\sqrt h\,q|^4|\widehat\phi(q)|^2dq\), with \(\widehat\phi\) unitary Fourier transform. The odd terms vanish by evenness, and radiality gives the claimed scalar quadratic correction. The expectation of \(h^4(-\Delta)^2\) in a coherent state with center \(p\) has the same polynomial \(|p|^4+\beta_2 h|p|^2+\beta_4 h^2\). If \(W\) depends only on position, then \(\mathcal A_h(W)=W_h\) acts by multiplication with \(W_h=W*|\phi_h|^2\), \(\phi_h(u)=h^{-d/4}\phi(u/\sqrt h)\); the coherent-state expectation of \(W\) equals \(W_h(x)\). If \(W\) is continuous compactly supported, \(\|W_h-W\|_\infty=o(1)\), and their supports remain in one compact enlargement.

The scalar Young inequality \(\beta_2 h t\leq\sqrt h\, t^2+C h^{3/2}\) for \(t\geq0\) in (12) shows
\[
T_h^1(W)\ \ge\
\mathcal A_h\left((1+\sqrt h)^{-1}|p|^4-W(x)-e_h\right)
\tag{13}
\]
as quadratic forms, for some \(e_h\downarrow0\) in magnitude (take it nonnegative). Here divide the preceding kinetic comparison by \(1+\sqrt h\), and use \(W_h\to W\) uniformly; constants in the symbol quantize to the same constants by (11).

For fixed \(E>0\), let \(f_E(t)=(-E-t)_+\) and put
\[
\mathcal R_h(E)=\operatorname{Tr}f_E(T_h^1(W)).
\]
This is finite, since the count below \(-E\) is finite. We use scalar Jensen twice. First, for the lower bound, expand the expectation of \(T_h^1(W)\) in a coherent state using its spectral measure, so that
\[
\langle\phi_{x,p}^h,f_E(T_h^1(W))\phi_{x,p}^h\rangle
\geq f_E(|p|^4+\beta_2h|p|^2+\beta_4h^2-W_h(x)).
\]
Integrating and applying (11) gives the lower Riesz mean estimate. Second, for the upper bound, the right hand operator of (13) also has essential spectrum bounded away from \(-E\) for small \(h\), by (12) and compact support of \(W_h\). For each normalized eigenvector with eigenvalue below \(-E\) of that operator, its eigenvalue is the coherent-state average of the scalar symbol using the probability measure \((2\pi h)^{-d}|\langle\phi_{x,p}^h,u\rangle|^2dx\,dp\). Jensen bounds \(f_E\) of the eigenvalue by the integral of \(f_E\) of the symbol. Sum over these orthonormal eigenvectors and use Bessel's inequality to bound the sum of squared overlaps by one. Together with the form comparison (13) and minmax for the positive Riesz mean, this yields
\[
\begin{aligned}
\int f_E(|p|^4+\beta_2h|p|^2+\beta_4h^2-W_h(x))\,dx\,dp
&\leq (2\pi h)^d\mathcal R_h(E)\\
&\leq \int f_E((1+\sqrt h)^{-1}|p|^4-W(x)-e_h)\,dx\,dp.
\end{aligned}
\tag{14}
\]
There is no operator-convexity assertion here; only scalar Jensen on spectral or frame probability measures. Both integrals are over a fixed bounded phase-space region for small \(h\): outside the compact position supports, the symbol is at least \(-e_h>-E\), and the momentum must have bounded magnitude because the negative potentials are uniformly bounded. Dominated convergence gives
\[
\lim_{h\downarrow0}h^d\mathcal R_h(E)
=\frac{1}{(2\pi)^d}\int(W(x)-E-|p|^4)_+\,dx\,dp
=\frac{v_d}{(2\pi)^d(\gamma+1)}
\int(W-E)_+^{\gamma+1}.
\tag{15}
\]
The last equality follows by integrating the ball volume sublevels in \(p\), or by polar coordinates.

For any \(0<\eta<E\), the scalar eigenvalue contribution to the difference of Riesz means yields
\[
\frac{\mathcal R_h(E)-\mathcal R_h(E+\eta)}{\eta}
\leq N(T_h^1(W)<-E)
\leq
\frac{\mathcal R_h(E-\eta)-\mathcal R_h(E)}{\eta}.
\tag{16}
\]
The strict count is correct even for possible eigenvalues exactly at \(-E\), which contribute zero to the first difference and positive to the second. Multiply by \(h^d\), use (15) for the three thresholds and then send \(\eta\downarrow0\). The right side of (15) is differentiable for \(E>0\), including plateaus of \(W\), since \(\gamma>0\) and the power \(\gamma+1>1\); differentiation is dominated on compact support. This proves (10) for continuous compact \(W\).

### 2.2. Bounded measurable potentials

Let \(W_j\) be real smooth compactly supported approximants to bounded compact \(W\), all supported in one fixed compact enlargement, uniformly bounded, and converging in \(L^p\) for some \(p>\max(1,d/4)\). Such approximants are obtained by standard mollification. Set \(U_j=|W-W_j|\geq0\). For any \(\delta,\eta>0\) the Birman-Schwinger principle and the Kato-Seiler-Simon trace-ideal inequality give the following estimate:
\[
N(\delta h^4(-\Delta)^2-U_j<-\eta)
\leq C_{\delta,\eta,p,d}h^{-d}\|U_j\|_{L^p}^p.
\tag{17}
\]
For clarity the complete reduction is as follows. Put \(A=\delta h^4(-\Delta)^2+\eta I>0\). By the form Birman-Schwinger principle, the count on the left is the number of eigenvalues \(>1\) of \(A^{-1/2}U_j A^{-1/2}\), equivalently the number of squared singular values of \(U_j^{1/2}A^{-1/2}\) greater than one. It is thus bounded by the \(2p\)-Schatten norm to power \(2p\). The Kato-Seiler-Simon inequality \(\|f(x)g(-i\nabla)\|_{S_q}\leq(2\pi)^{-d/q}\|f\|_q\|g\|_q\) for \(q\geq2\), stated in [5], applies with \(q=2p\). Its resulting bound is exactly
\[
(2\pi)^{-d}h^{-d}\|U_j\|_p^p
\int_{\mathbb R^d}(\delta|\xi|^4+\eta)^{-p}\,d\xi,
\]
finite because \(4p>d\). This proves (17).

For \(0<\delta<1\), \(0<\eta<E\), the minmax inequality for a sum of lower bounded forms, using \(W-W_j\leq U_j\) and its reverse, gives
\[
\begin{aligned}
N(T_h^1(W)<-E)
&\leq N(T_h^{1-\delta}(W_j)<-(E-\eta))
+N(\delta h^4(-\Delta)^2-U_j<-\eta),\\
N(T_h^{1+\delta}(W_j)<-(E+\eta))
&\leq N(T_h^1(W)<-E)
+N(\delta h^4(-\Delta)^2-U_j<-\eta).
\end{aligned}
\tag{18}
\]
For the first write \(T_h^1(W)=T_h^{1-\delta}(W_j)+[\delta h^4(-\Delta)^2-(W-W_j)]\); for the second write \(T_h^{1+\delta}(W_j)=T_h^1(W)+[\delta h^4(-\Delta)^2-(W_j-W)]\). The common form domain is \(H^2\). The counting inequality follows by intersecting the subspaces orthogonal to the respective eigenvectors below their thresholds; on their intersection the sum form is above the sum threshold. Thus (18) does not require commuting operators.

Use the continuous-potential Weyl law and (17), take lower and upper limits of \(h^d\) times (18), then \(j\to\infty\) at fixed \(\delta,\eta\). The model phase integrals converge because \(W_j\to W\) in measure on a common finite-measure compact set and are uniformly bounded, and the powers of the positive part are continuous. The error term from (17) vanishes. Finally send \(\delta,\eta\downarrow0\), using continuity of the limiting phase integral. This proves (10) at \(c=1\) for the full bounded compact class. Rescaling \(h\) proves every \(c>0\) and completes Lemma 2. \(\square\)

## 3. Distribution recovery and norm endpoint

Apply (10) to the two comparison operators in (8), fixing \(\epsilon>0\) first. For any sufficiently small \(\eta>0\), the extra constants \(C_\epsilon h^4\) are less than \(\eta\) for small \(h\), so their counts at the required shifted thresholds are squeezed by model counts with thresholds \(-E\pm\eta\). Use (10), send \(\eta\downarrow0\), then \(\epsilon\downarrow0\). This gives
\[
\lim_{h\downarrow0}h^d N(q_h<-E)
=\frac{v_d}{(2\pi)^d}\int(W-E)_+^\gamma,
\]
which, via \(h=y^{-1/4}\) and (5)–(7), is exactly (2).

For the norm endpoint one needs no Weyl law. Let \(\lambda_h=\inf_{\|u\|=1}q_h[u]\) on \(H^2\). Since the kinetic square is nonnegative, \(\lambda_h\geq-\operatorname{ess\,sup} W\). For every \(\eta>0\), choose a fixed unit vector \(f\in H^2\) with \(\int W|f|^2\geq\operatorname{ess\,sup} W-\eta\). Such vectors exist by the definition of essential supremum and density of \(C_c^\infty\) in \(L^2\), because \(W\) is bounded. Then \(h^4\|Hf\|^2\to0\), so \(\limsup\lambda_h\leq-\operatorname{ess\,sup} W+\eta\). Hence
\[
\lim_{h\downarrow0}\lambda_h=-\operatorname{ess\,sup} W.
\tag{19}
\]
The bottom of \(B_\sigma^*B_\sigma\) equals \(\|R_\sigma(y)\|^{-2}\), with no assumption that the bottom is an eigenvalue. By (7), (19) gives
\[
\|R_\sigma(y)\|^{-2}=y^2-2y\operatorname{ess\,sup}(\sigma J)+o(y).
\]
Taking positive square roots and expanding proves (3). The same endpoint argument applies verbatim on a compact torus or circle; the global free resolvent bound at sufficiently large imaginary energy still holds and the form test remains valid.

To recover the value distribution rigorously, define \(F(E)=\int(W-E)_+^\gamma\), for \(E>0\), known from (2). Choose an integer \(k>\gamma\). For \(E>0\) the beta integral and Tonelli give
\[
\begin{aligned}
G(E)&=\int_E^\infty (s-E)^{k-\gamma-1}F(s)\,ds\\
&=B(k-\gamma,\gamma+1)\int(W-E)_+^k\,dx .
\end{aligned}
\tag{20}
\]
Here \(F\) has bounded support in the positive \(E\) variable because \(W\) is bounded, and the exponents are integrable. The inner integral for each \(W(x)>E\) is obtained by substituting \(s=E+(W(x)-E)t\) for \(t\in[0,1]\). At points of continuity of the tail distribution \(M(E)=|\{W>E\}|\), the \(k\)-th derivative of the last integral in (20) is \((-1)^k k! M(E)\), by differentiation of the integrated positive-part power; equivalently this formula holds almost everywhere or in the weak derivative sense. This recovers \(M(E)\) at all continuity points, and its right-continuity determines it at every \(E>0\) by limits from above. Taking \(W=2J\) and \(W=-2J\), then rescaling thresholds, proves (4). Moments \(\int|J|^p\), \(p>0\), follow by the usual layer-cake formula from those distributions. This proves Theorem 1.

## 4. Application to Christiansen's resonance-free angular families

The exact resonance antecedent is Christiansen's Theorem 1 in [2]. In cylindrical coordinates \((r,\theta,x')\) on \(\mathbb R^d\), with \(x'\in\mathbb R^{d-2}\) omitted for \(d=2\), it gives
\[
V(r,\theta,x')=e^{im\theta}a(r)b(x'),\qquad m\in\mathbb Z\setminus\{0\},
\tag{21}
\]
with bounded compactly supported factors. For \(d\geq3\) the corresponding potentials have no resonances (in the meromorphic continuation convention of [2], and no nonreal eigenvalues); for \(d=2\) they have no resonances away from the origin, whose exceptional status is explicitly retained. The factors can be chosen smooth with joint potential smooth, for example by support away from the axis. We do not re-prove the resonance theorem. The new point is exact discrimination within these known families by additional resolvent singular data.

Write \(b=1\) with its omitted integral interpreted as 1 in \(d=2\). Allow complex factors \(a,b\). For every \(p>0\),
\[
\int_{\mathbb R^d}|\operatorname{Im}V|^p
=C_p\left(\int_0^\infty |a(r)|^p r\,dr\right)
\left(\int_{\mathbb R^{d-2}}|b(x')|^p\,dx'\right),
\quad
C_p=\int_0^{2\pi}|\sin\theta|^p\,d\theta>0.
\tag{22}
\]
At fixed \(r,x'\) the phase of \(a(r)b(x')\) merely translates the angular sinusoid, and the integer \(m\neq0\) gives complete periods with the same angular integral. This proves (22) by ordinary polar change of variables, also for measurable factors.

If the transverse factor \(b\) is fixed, known and nonzero in \(L^\infty\), then its positive moments in (22) are finite and strictly positive. Hence the singular-value limits of Theorem 1 determine every \(\int |a(r)|^p r\,dr\). These moments determine the positive-value distribution of \(|a(r)|\) under measure \(r\,dr\). For example push forward the finite measure \(|a(r)|r\,dr\) to the bounded amplitude interval \([0,\|a\|_\infty]\); its polynomial moments of orders \(0,1,\ldots\) are exactly the original moments of orders \(1,2,\ldots\). The compact moment problem (polynomial density among continuous functions) determines this finite measure. Dividing by the amplitude on every compact subinterval of \((0,\|a\|_\infty]\) and exhausting that positive interval recovers the original amplitude measure there. This is also a direct reconstruction of its radial decreasing rearrangement. If \(a\) is nonnegative and nonincreasing in \(r\) (as an almost-everywhere representative of a bounded compactly supported radial factor), each superlevel set is an initial interval up to null sets, so
\[
\int_{\{a(r)>t\}}r\,dr=\tfrac12 r_t^2,\qquad t>0,
\]
and the distribution determines \(r_t\), hence \(a\) almost everywhere. This subclass is in the bounded measurable class of [2]; a nontrivial nonincreasing factor all the way to the axis is generally not smooth as an angular potential, and we make no implicit smoothness claim for it. Smooth annular factors remain within the distribution/rearrangement conclusion.

Even for smooth potentials, (2) discriminates resonant-indistinguishable changes that an ordinary norm extremum cannot detect. Fix nonzero smooth nonnegative \(a_0(r)\) supported in an interior annulus and nonzero smooth real compact \(b(x')\) (or omit \(b\) in \(d=2\)). Let \(a(r)=t\,a_0(r/\ell)\), \(t,\ell>0\), in (21). The resulting nonzero potentials satisfy [2] for every \(t,\ell\); their imaginary-part essential supremum is exactly \(t\|a_0\|_\infty\|b\|_\infty\) because the angular phase fills the circle. Thus (3) recovers \(t\). Equation (22) then recovers the radial dilation \(\ell\) from any one positive amplitude moment, which scales as \(t^p\ell^2\). All members with fixed \(t\) have the same high-imaginary norm endpoint, but different \(\ell\) have different full singular count limits. In \(d\geq3\) this is discrimination inside an exactly resonance-free smooth two-parameter family; in \(d=2\) it is discrimination despite equality of the empty resonance sets away from the possible origin.

A global common complex phase is not recoverable in (21) from any unitary-invariant data, since multiplication by \(e^{i\varphi}\) is realized by rotating \(\theta\) by \(\varphi/m\). Similarly, phase rearrangements or other isoresonant pairs with identical imaginary value distributions may remain indistinguishable by (2). This section proves an exact positive answer in natural subfamilies to the discrimination problem, not injective determination of arbitrary \(V\) from its singular data.

## 5. Circle problem: exact separation of a fixed-frequency Mathieu family

On the circle of length \(2\pi\), denote the periodic Hill operator
\[
H_{a,b,m}=-\partial_x^2+a e^{imx}+b e^{-imx},
\qquad a,b\in\mathbb C,\quad m\in\mathbb Z\setminus\{0\},
\tag{23}
\]
on the domain \(H_\mathrm{per}^2\). For fixed \(m=1\), Veliev [3], Theorem 3, proves after rescaling from his unit-period convention that the spectrum (indeed the fixed Floquet fiber spectrum, including the periodic one) is determined by the product \(ab\), and conversely equality of spectra gives equality of this product. The same fixed-frequency statement holds for other positive integer \(m\) by the shorter cell decomposition: the period \(2\pi/|m|\) divides \(2\pi\), the periodic operator on the large circle is a direct sum of its short-cell Floquet fibers with phases \(2\pi j/|m|\), and after dilation each such fiber is a scaled copy of Veliev's pair. In what follows we only need the forward fixed-product isospectral assertion for all \(m\), and the product is regarded as known.

The norm endpoint (3) remains valid on the circle by the proof of (19). For \(V(x)=a e^{imx}+b e^{-imx}\) its imaginary part is a real sinusoid of amplitude
\[
A=|a-\overline b|.
\]
Hence knowing the function \(\|R_+(y)\|\) for large \(y\), even just the limit in (3), gives \(A\). If \(P=ab\) is fixed, then
\[
|a|^2+|b|^2=A^2+2\operatorname{Re}P,\qquad |a||b|=|P|.
\tag{24}
\]
These two numbers determine the unordered pair \(\{|a|,|b|\}\): the squared magnitudes are the two nonnegative roots with that given sum and product \(|P|^2\). If \(P\neq0\), and we have ordered the magnitudes, their phases have fixed sum modulo \(2\pi\); a rotation of the circle \(x\mapsto x+x_0\) changes \(a\) to \(ae^{imx_0}\), \(b\) to \(be^{-imx_0}\), allowing any such phase difference. Interchange of the two magnitudes is achieved by the reflection \(x\mapsto-x\). If \(P=0\), at least one coefficient vanishes; rotation fixes the phase of the nonzero coefficient and reflection interchanges the two placements, with both vanishing exactly at \(A=0\). These transformations are unitary equivalences of the corresponding periodic operators and preserve their full resolvent norms.

Thus for each fixed nonzero \(m\) and fixed product \(ab\), the ordinary large-imaginary pseudospectral norm invariant separates the entire known isospectral Mathieu family up to the unavoidable translations and reflections. For \(m=1\), or equivalently the fundamental cell with a known \(m\), [3] also ensures that this product is spectral data. This is a precise full distinguishing result for that family, without using singular multiplicities.

## 6. Circle problem across harmonic frequencies: the quartic-well correction

The leading norm invariant in Section 5 cannot distinguish the integer frequency \(m\) of a single one-sided harmonic \(V(x)=a e^{imx}\): its imaginary-part value distribution and endpoint depend only on \(|a|\), not \(m\). All such single harmonic potentials, for all \(m\neq0\), have the same spectrum with algebraic multiplicities as the free operator on the period-\(2\pi\) circle. This is a particular classical Gasymov phenomenon [3,4]; here is a short direct justification. In the Fourier basis \(e^{inx}\), \(H_0=-\partial_x^2\) is diagonal with eigenvalues \(n^2\) and \(e^{imx}\) acts as a shift by \(m\). For \(z\notin\{n^2:n\in\mathbb Z\}\), the operator \(K_z=e^{imx}(H_0-z)^{-1}\) is trace class (the free diagonal resolvent entries are absolutely summable), and every positive power of \(K_z\) shifts by a nonzero integer multiple of \(m\), so its trace is zero. From the trace-log expansion for small \(a\), \(\det(I+a K_z)=1\); the entire dependence on \(a\) extends this to all \(a\). The factorization \(H_{a,0,m}-z=(I+aK_z)(H_0-z)\) excludes any spectrum outside the free eigenvalues. For a small contour about any free eigenvalue, all points of the contour remain resolvent points along the homotopy from zero to \(a\); compact resolvent and norm-continuity of the corresponding Riesz projection imply constant finite rank. Hence every free eigenvalue persists with exactly its free algebraic multiplicity, as asserted.

We now show that the ordinary resolvent norm does distinguish both amplitude and absolute frequency, by computing its next term.

Let \(A=|a-\overline b|>0\) be the imaginary-part amplitude of (23), a non-real potential. The positive quantity
\[
\kappa=A m^2
\tag{25}
\]
is the quadratic well coefficient of \(U=2A-2\operatorname{Im}V\) at every maximum point of \(\operatorname{Im}V\): in a local coordinate \(s=x-x_j\),
\[
U(x_j+s)=\kappa s^2+O(s^4).
\tag{26}
\]
Denote by \(\nu_0>0\) the bottom eigenvalue of \(D^4+x^2\) on \(L^2(\mathbb R)\) (form \(\|u''\|_2^2+\|xu\|_2^2\)); its strictly positive minimum exists by coercivity and compactness of the weighted form embedding. For clarity, bounded form-energy sequences are compact in \(L^2\) by local \(H^2\) compactness and the position-moment tail bound; the infimum on the unit sphere is attained. A zero value would force \(xu=0\) almost everywhere and hence \(u=0\), impossible. Compact smooth test functions are form dense by cutoff and mollification, with the weighted norm controlled by compact support after cutoff.

**Theorem 3.** For every non-real potential (23) with \(A>0\),
\[
\|(H_{a,b,m}-iy)^{-1}\|^{-1}
=y-A+\tfrac12\nu_0 (A m^2)^{2/3}y^{-1/3}+o(y^{-1/3})
\quad(y\to+\infty).
\tag{27}
\]
Consequently for the one-sided single-harmonic family \(b=0,a\neq0\), the ordinary resolvent norm at large positive imaginary energies recovers both \(|a|\) and \(|m|\), precisely classifying this free-isospectral family modulo unitary translations and reflection. The same statement holds for \(a=0,b\neq0\). Moreover (27) recovers \(|m|\) from the norm of any non-real pair (23), independent of its spectral product.

**Proof.** Let \(h=y^{-1/4}\) and use (7) on the circle, with \(\sigma=+1\) and \(W=2\operatorname{Im}V\). If \(\lambda_h\) is the bottom of the scaled shifted squared-singular operator, then
\[
\lambda_h+2A=\inf_{\|u\|_2=1}
\left[h^4\|Hu\|_2^2+\int U|u|^2\right].
\tag{28}
\]
By (8) with \(\epsilon=h\), the form in (28) lies between
\[
(1\pm h)h^4\|u''\|_2^2+\int U|u|^2\ \pm C h^3\|u\|_2^2
\tag{29}
\]
for \(h\) small; the \(h^3\) error is \(o(h^{4/3})\). We show
\[
\inf_{\|u\|_2=1}\left[h^4\|u''\|_2^2+\int U|u|^2\right]
=\nu_0\kappa^{2/3}h^{4/3}+o(h^{4/3}),
\tag{30}
\]
and the same asymptotic with the kinetic factor \(1\pm h\), either by absorbing it into \(h\) or by the identical proof. Then (29) proves (30) for (28).

For the upper bound in (30), fix a maximum point \(x_j\) and a compact smooth unit test function \(g\) on \(\mathbb R\). Localize it on the circle at scale \(h^{2/3}\kappa^{-1/6}\), using the normalized dilation \(u_h(x_j+s)=(h^{2/3}\kappa^{-1/6})^{-1/2}g(s/(h^{2/3}\kappa^{-1/6}))\) supported in the chart for small \(h\). Then
\[
h^4\|u_h''\|^2+\int U|u_h|^2
=h^{4/3}\kappa^{2/3}
\left(\|g''\|^2+\int t^2|g(t)|^2dt\right)+o(h^{4/3})
\tag{31}
\]
by the scaling and Taylor expansion (26). Choose \(g\) arbitrarily near the form bottom \(\nu_0\) to obtain the upper limit.

For the lower bound, let \(u_h\) be unit approximate minimizers with form energy \(O(h^{4/3})\), possible by (31). In particular \(\|u_h''\|=O(h^{-4/3})\) and by periodic integration by parts \(\|u_h'\|^2\leq\|u_h''\|\|u_h\|=O(h^{-4/3})\). Fix a small radius \(r>0\) so the maximum-point neighborhoods are disjoint and in local charts. Use a smooth real finite partition with squared sum one, \(\sum_j\chi_j^2+\chi_0^2=1\), such that each \(\chi_j\) for \(j\geq1\) is supported in its well of radius \(r\), and \(\chi_0\) is supported away from all maxima. For that fixed partition,
\[
\left|\sum_{j\geq0}\|(\chi_j u_h)''\|^2-\|u_h''\|^2\right|
\leq C_r\big(\|u_h'\|^2+\|u_h''\|\|u_h\|+\|u_h'\|\|u_h\|+\|u_h\|^2\big).
\tag{32}
\]
Indeed expand \((\chi_j u)''=\chi_j u''+2\chi_j'u'+\chi_j''u\), use \(\sum\chi_j^2=1,\ \sum\chi_j\chi_j'=0\) to cancel the mixed \(u''u'\) term, and bound all remaining cross terms. Multiplying by \(h^4\), the right side is \(O_r(h^{8/3})=o(h^{4/3})\). The potential form splits exactly. Since \(U\) is strictly positive on the support of \(\chi_0\), \(\|\chi_0u_h\|^2=O_r(h^{4/3})\). In each well, (26) gives \(U(x_j+s)\geq(\kappa-\varepsilon_r)s^2\), where \(\varepsilon_r\to0\) as \(r\downarrow0\) and may be taken \(<\kappa\). Extend \(\chi_j u_h\) by zero to \(\mathbb R\), which is an \(H^2\) function because the cutoff is compactly supported inside the chart. Scaling the variational characterization of \(\nu_0\) yields for each well
\[
h^4\|(\chi_j u_h)''\|^2+\int U|\chi_j u_h|^2
\geq h^{4/3}(\kappa-\varepsilon_r)^{2/3}\nu_0\|\chi_j u_h\|^2 .
\tag{33}
\]
The exterior term is nonnegative. Sum (33), apply (32), and use \(\sum_{j\geq1}\|\chi_j u_h\|^2=1-o(1)\) for fixed \(r\). The lower limit is at least \((\kappa-\varepsilon_r)^{2/3}\nu_0\); send \(r\downarrow0\). This proves (30), hence
\[
\lambda_h=-2A+\nu_0 \kappa^{2/3} h^{4/3}+o(h^{4/3}).
\tag{34}
\]
Finally, by (7) and (5),
\[
\|(H-iy)^{-1}\|^{-2}=y^2+y\lambda_h
=y^2-2Ay+\nu_0\kappa^{2/3}y^{2/3}+o(y^{2/3}).
\]
The positive square root expands as \(y-A+\tfrac12\nu_0\kappa^{2/3}y^{-1/3}+o(y^{-1/3})\); the usual quadratic correction from the linear term is \(O(y^{-1})\), smaller than \(y^{-1/3}\). This proves (27).

The leading coefficient gives \(A\) and the next coefficient gives \(\kappa=A m^2\), so \(|m|\) is determined because \(A>0,\nu_0>0\). For a single harmonic \(A=|a|\) or \(|b|\), and all remaining phases and the sign of \(m\) are realized by translations and reflection. When both coefficients vanish, the operator is simply free. No frequency assertion of (27) is made for real-valued mixed harmonics (\(A=0\)). \(\square\)

## 7. Exact eventual singular counts on left oblique rays

Let \(H=-\Delta+V\) on \(L^2(\mathbb R^d)\), domain \(H^2\), where \(V\in L^\infty\) is compactly supported. Set \(V_R=\operatorname{Re}V,V_I=\operatorname{Im}V\). Fix \(a>0\), \(b\in\mathbb R\), and
\[
z_r=r(-a+ib),\quad \lambda=b/a,\quad
T_\lambda=-\Delta+V_R-\lambda V_I .
\tag{A1}
\]
For sufficiently large \(r\), \(H-z_r\) is invertible, since the free resolvent norm is at most \(1/(ar)\). Denote \(R_r=(H-z_r)^{-1}\). Define, for each \(E>0\) and \(r\) large enough that the denominator is positive,
\[
N_{a,b}(r,E)=
\#\left\{\xi\in\sigma_\mathrm{disc}(R_r R_r^*):
\xi>(|z_r|^2-2arE)^{-1}\right\}.
\tag{A2}
\]
This is again a squared singular-value count, with algebraic multiplicity for the positive selfadjoint operator (equal to its geometric multiplicity). The top of the free squared singular essential spectrum is \(1/|z_r|^2\): for \(s=|\xi|^2\geq0\), \(|s-z_r|^2=(s+ar)^2+(br)^2\) is minimized at \(s=0\). The resolvent compact-difference argument of the main proof shows that (A2) is a finite discrete count above that essential endpoint.

**Theorem 4.** For every fixed \(a,b,E\) as above,
\[
N_{a,b}(r,E)=N(T_\lambda<-E)
\quad\text{for all sufficiently large }r.
\tag{A3}
\]
Moreover the ordinary norm has the limit
\[
\lim_{r\to\infty}\frac{\|R_r\|^{-2}-|z_r|^2}{2ar}
=\inf\sigma(T_\lambda).
\tag{A4}
\]
Thus left oblique high-energy resolvent singular spectra recover the entire negative discrete spectrum (including multiplicities) of every real Schrödinger operator \(T_\lambda\), \(\lambda\in\mathbb R\). The ordinary norm recovers the bottom spectral energy of every one of them. These are invariants of the single fixed complex potential \(V\); no rescaling or modification of the potential is required.

**Proof.** As in the main proof, the positive squared resolvent operator is the inverse of \((H-z_r)^*(H-z_r)\). On the common form domain \(H^2\), expanding the square yields
\[
\frac{\|(H-z_r)u\|^2-|z_r|^2\|u\|^2}{2ar}
=\frac{\|Hu\|^2}{2ar}+
\|\nabla u\|^2+\int(V_R-\lambda V_I)|u|^2
=:q_r[u].
\tag{A5}
\]
Indeed the cross term equals \(2ar\,\operatorname{Re}\langle u,Hu\rangle-2br\,\operatorname{Im}\langle u,Hu\rangle\); the kinetic energy is real. Thus the count (A2) is exactly \(N(q_r<-E)\), and the quotient in (A4) is \(\inf_{\|u\|=1}q_r[u]\).

The form of \(T_\lambda\), denoted \(t_\lambda\), has domain \(H^1\), is closed and lower bounded, and has essential spectrum \([0,\infty)\) by compactness of the potential perturbation. Since \(q_r[u]\geq t_\lambda[u]\) on \(H^2\), the minmax characterization gives \(N(q_r<-E)\leq N(T_\lambda<-E)\). The latter number \(n\) is finite. If \(n=0\) the count equality is already proved. Otherwise take the \(n\)-dimensional spectral subspace of \(T_\lambda\) below \(-E\). Its maximum Rayleigh quotient is strictly less than \(-E\). Approximate an orthonormal basis of this subspace by vectors in \(C_c^\infty\) in the \(H^1\) form norm (the potential is bounded, so \(H^1\) density suffices). For sufficiently close approximants their span has dimension \(n\), their Gram matrix is close to the identity, and their \(t_\lambda\)-form matrix is close to the original one. Hence the approximating span \(L\subset H^2\) has maximum Rayleigh quotient \(\leq-E-\epsilon\) for some fixed \(\epsilon>0\). On this fixed finite-dimensional span \(\|Hu\|^2\leq C_L\|u\|^2\); the first term of (A5) is at most \(\epsilon/2\) for all sufficiently large \(r\). Therefore \(q_r[u]<-E\|u\|^2\) on nonzero \(u\in L\), proving the reverse inequality by minmax. This proof works with the strict threshold even if \(-E\) itself happens to be a model eigenvalue, since the below-threshold subspace is the one used and the comparison \(q_r\geq t_\lambda\) excludes the level equality from the upper bound. Equation (A3) follows.

For (A4), \(\inf q_r\geq\inf\sigma(T_\lambda)\). Given any \(\epsilon>0\), use \(C_c^\infty\) form density to take a fixed smooth unit vector with \(t_\lambda[u]\leq\inf\sigma(T_\lambda)+\epsilon\). Its first term in (A5) tends to zero, giving the reverse upper limit as \(\epsilon\to0\). This includes the case of no negative discrete eigenvalues, where the model bottom is zero. The exact inverse identity for the positive squared resolvent then gives (A4). Finally knowing (A3) for every \(E>0\) determines the strict negative eigenvalue counting function of \(T_\lambda\) and hence all its negative eigenvalues and multiplicities, even if infinitely many accumulate at zero. \(\square\)


## 8. Exact scope and significance

He [6], Theorem 1, already gives a broad reconstruction answer to the original Christiansen question: ambient resolvent norms compressed on both sides to the same *labelled spatial window* at two fixed left complex rays determine the potential almost everywhere by a local Dirichlet ground-energy limit and shrinking windows, on both Euclidean space and the circle. That stronger spatially labelled prior is explicitly credited. In contrast, our invariants do not choose or label spatial windows: Theorems 1 and 4 use the global singular spectrum and Theorems 1 and 3 the ordinary global norm, and their conclusions are distributions, exact pencil spectra and specified family parameters rather than general potential uniqueness. We do not claim a first answer to arbitrary discrimination, nor novelty for the numerical-range interpretation of the global norm endpoint alone.

The additional data in Theorem 1 genuinely act on isoresonant classes that can have identically free scattering resonance data, rather than recovering already-known spectral multiplicities by a reformulation. They recover the imaginary potential's distribution but not its spatial arrangement or the real part. Within Christiansen's separated cylindrical class with known transverse factor they recover the radial amplitude distribution, and fully the nonincreasing nonnegative radial profile in the bounded class. Smooth amplitude-dilation families give explicit nontrivial discrimination preserving resonance freedom; \(d=2\) is scoped away from the possible origin exactly as in [2].

For periodic potentials the ordinary resolvent norm, without all singular eigenvalues, already suffices for the complete fixed-product Mathieu family modulo its exact unitary symmetries. For one-sided harmonics of varying absolute frequency, the next high-imaginary term resolves the degeneracy of both the free periodic spectrum and the leading imaginary-value distribution. We credit the known isospectral constructions and the classical coherent-state and trace-ideal inputs. We do not assert that every isoresonant or isospectral family is separated by these data.

## References

[1] T. J. Christiansen, *Isoresonant potentials*, 2015 AIM non-self-adjoint spectral theory problem sheet, https://nsa.fjfi.cvut.cz/problems/04_AIM_2015/2015-06/2015-06_AIM_Christiansen.pdf . The problem explicitly asks for spectral or pseudospectral discriminating data, also in analogous circle settings.

[2] T. Christiansen, *Schrödinger operators with complex-valued potentials and no resonances*, Duke Math. J. 133 (2006), 313–323, https://arxiv.org/abs/math-ph/0408052 . Theorem 1 gives the angular separated family (21); the \(d=2\) origin exception is retained.

[3] O. A. Veliev, *Isospectral Mathieu-Hill Operators*, arXiv:1202.6048v3, https://arxiv.org/abs/1202.6048v3 . Theorems 1–3 give the product-isospectral criterion, including fixed Floquet fibers.

[4] M. G. Gasymov, *Spectral analysis of a class of second-order non-self-adjoint differential operators*, Functional Analysis and Its Applications 14 (1980), 11–15. See also the direct elementary proof for the half-line of the spectrum in arXiv:math-ph/0308032, https://arxiv.org/abs/math-ph/0308032 . The circle single-harmonic isospectral assertion is proved directly here by the trace-class determinant and credited to the classical one-sided Fourier phenomenon.

[5] B. Simon, *Trace Ideals and Their Applications*, 2nd ed., Mathematical Surveys and Monographs 120, AMS (2005), Theorem 4.1, Kato-Seiler-Simon inequality. This classical trace-ideal estimate supplies the sole rough-potential approximation input to the elementary Weyl proof.

[6] Z. He, *Recovering complex potentials from local resolvent norms on two rays*, WRS-P002923 v1, https://worldresearchstate.com/research/papers/WRS-P002923/v/1/paper.pdf . Theorem 1 identifies the localized compressed resolvent norm limit, yielding complete reconstruction from labelled windows; this prior answer to the broader Christiansen question is expressly distinguished from our global invariants.

## Review scope

The actual Christiansen AIM sheet, the explicit 2004 resonance theorem, Veliev's fixed-product spectral criterion, and He’s localized two-ray reconstruction were retrieved directly. Independent cold mathematical reviews reconstructed the full imaginary-axis singular Weyl proof, Abel inversion, radial distribution and periodic parameter recovery; the oblique strict-threshold pencil theorem was separately audited. The scoped live registry and current searches located He’s prior labelled-window uniqueness and standard spectral/semiclassical methods, all credited, but not the exact global singular count and global harmonic-frequency recovery. No first broad discrimination or general inverse uniqueness is claimed.
