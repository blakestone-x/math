# Compact-core tunability of the complex accumulation phase for indefinite inverse-square tails

## Abstract

For indefinite Sturm–Liouville operators \(J(-d^2/dx^2+V)\) with arbitrary bounded real even compact cores and a fixed attractive shifted inverse-square tail above the Hardy threshold, we give a complete near-zero phase classification. The two logarithmic accumulation phases depend solely on two complex endpoint coefficients of the zero-energy transfer from the inverse-square tail. A real scalar \(B\) computed from these coefficients yields two exactly imaginary geometric sequences if \(|B|<2\), and two distinct off-axis asymptotic rays if \(|B|>2\). The Wronskian strictly bounds \(|B|<2\cosh(\pi\nu/2)\), so all leading rays remain in the open half-plane. At a double leading phase \(|B|=2\), an explicit real-analytic two-variable determinant and Weierstrass discriminant decide the eventual splitting, including the possibility of an identically double branch and its algebraic multiplicity. For every fixed supercritical tail strength, smooth even compact-core perturbations can realize the imaginary regime, the off-axis regime, and the exact transition; the threshold of the unmodified shifted inverse-square potential is therefore not universal under core changes. This extends the accompanying explicit shifted-potential theorem while retaining its exact logarithmic scale. The result does not claim a finite elementary discriminant for the repeated-root case, where the analytic transfer data may have higher-order cancellations.

## 1. Setting and statement

Fix \(c>1/4\), \(L>0\) and \(R>0\), and set \(\nu=\sqrt{c-1/4}\), \(r=e^{\pi\nu/2}\) as before. Let \(V\in L^\infty(\mathbb R;\mathbb R)\) be even and satisfy
\[
V(x)=-\frac{c}{(L+|x|)^2}\qquad |x|\geq R .
\tag{1}
\]
On \(L^2(\mathbb R)\), let \(H=-d^2/dx^2+V\) with domain \(H^2\), \(A=JH\), \(J=\operatorname{sgn}(x)\). The core on \([-R,R]\) may be arbitrary bounded measurable and need not have a sign. Smooth cores and smooth matching to the tail are included. Realness and evenness give the same conjugation/reflection symmetries as in the shifted-potential proof.

For \(\kappa\) near zero in the closed right half-plane with the principal power-log convention, let the half-line decaying solution be obtained by extending
\[
f_\kappa(x)=\sqrt{L+x}\,K_{i\nu}(\kappa(L+x)),\qquad x\geq R,
\]
through the core by the equation \(H f_\kappa=-\kappa^2 f_\kappa\). As shown in Section 2, its value and derivative at zero have expansions
\[
\begin{aligned}
f_\kappa(0)&=\kappa^{-i\nu}p(\kappa^2)+\kappa^{i\nu}p^\#(\kappa^2),\\
f'_\kappa(0)&=\kappa^{-i\nu}q(\kappa^2)+\kappa^{i\nu}q^\#(\kappa^2),
\end{aligned}
\tag{2}
\]
where \(p,q\) are scalar analytic functions near zero, \(p^\#(\zeta)=\overline{p(\bar\zeta)}\), and
\[
\operatorname{Im}(p_0\overline{q_0})>0,\qquad p_0=p(0),\quad q_0=q(0).
\tag{3}
\]
In particular \(p_0,q_0\neq0\). Put
\[
\alpha=\arg(p_0q_0),\qquad
B_{\rm core}
=\frac{(r+r^{-1})\operatorname{Re}(p_0\overline{q_0})}{|p_0q_0|}.
\tag{4}
\]
The argument \(\alpha\) is defined modulo \(2\pi\), which only reindexes the sequences.

**Theorem 1.**

(a) \(B_{\rm core}\) is real with \(|B_{\rm core}|<2\cosh(\pi\nu/2)\). If \(|B_{\rm core}|\ne2\), let \(v_1,v_2\) be the distinct roots of
\[
v^2+B_{\rm core}v+1=0.
\tag{5}
\]
Set \(\theta_j=\pi/2-\nu^{-1}\log |v_j|\in(0,\pi)\), \(\phi_j=\arg(v_j e^{i\alpha})\). The entire sufficiently small upper-half-plane nonreal spectrum consists of two sequences of algebraically simple eigenvalues
\[
z_{j,n}=\exp\left((\phi_j-2\pi n)/\nu+i\theta_j\right)
\left[1+O(e^{-2\pi n/\nu})\right],
\qquad j=1,2,\quad n\to\infty .
\tag{6}
\]
If \(|B_{\rm core}|<2\), both sequences lie exactly on the imaginary axis for all sufficiently large \(n\). If \(|B_{\rm core}|>2\), their asymptotic angles are
\[
\frac\pi2\pm\frac1{\nu}\operatorname{arcosh}(|B_{\rm core}|/2)
\]
and corresponding eigenvalues are symmetric about the imaginary axis.

(b) If \(|B_{\rm core}|=2\), let \(v_*=-B_{\rm core}/2\in\{-1,1\}\), \(\phi_*=\arg(v_*e^{i\alpha})\), \(\rho_n=\exp((\phi_*-2\pi n)/\nu)\). There exist real-analytic functions \(a_1(\rho),a_0(\rho)\) in a neighborhood of \(\rho=0\), vanishing at zero, specified by the explicit analytic determinant construction and Weierstrass preparation below; define \(D(\rho)=a_1(\rho)^2-4a_0(\rho)\). For all large \(n\) the two eigenvalues, counted with algebraic multiplicity, near \(i\rho_n\) are exactly
\[
z_{\pm,n}=i\rho_n\exp\left[-\tfrac12a_1(\rho_n)\pm\tfrac12\sqrt{D(\rho_n)}\right].
\tag{7}
\]
They exhaust the sufficiently small upper-half-plane nonreal spectrum. If \(D\) is not identically zero, its first nonzero real Taylor coefficient determines its sign for small positive \(\rho\): positive sign gives two distinct simple imaginary eigenvalues near each radius; negative sign gives a simple off-axis reflected pair tending to the imaginary direction. If \(D\equiv0\), each sufficiently small geometric radius gives a single imaginary eigenvalue of algebraic multiplicity two and geometric multiplicity one. This is an exact analytic classification, not a claim that a finite Taylor order always decides the identically-zero case.

All lower-half-plane eigenvalues follow by conjugation. No statement is made about other nonreal eigenvalues outside the sufficiently small region.

**Theorem 2 (core tunability).** For every fixed \(c>1/4\) and \(L>0\) there are smooth bounded real even compact cores with the fixed tail \(-c/(L+|x|)^2\) outside a compact interval realizing \(|B_{\rm core}|<2\) and \(|B_{\rm core}|>2\), respectively. A continuous smooth compact-core family joining such examples also realizes \(|B_{\rm core}|=2\). The imaginary/off-axis phase is thus not determined solely by the tail exponent or strength. This theorem does not assert a particular sign of the higher discriminant in the tuned double-leading case.

## 2. Analytic endpoint coefficients and Wronskian constraint

Write \(s=L+x\) on the positive tail. The standard convergent local Bessel expansion from the shifted proof gives
\[
\sqrt{s}\,K_{i\nu}(\kappa s)
=\kappa^{-i\nu}U_-(x,\kappa^2)+\kappa^{i\nu}U_+(x,\kappa^2),
\tag{8}
\]
where \(U_\pm\) and their first \(x\)-derivatives at \(R\) are analytic near zero in the second variable. For real \(x\geq R\),
\(U_+(x,\zeta)=\overline{U_-(x,\bar\zeta)}\); and at \(\zeta=0\)
\[
U_-(x,0)=A_0\,s^{1/2-i\nu},\qquad
U_+(x,0)=\bar A_0\,s^{1/2+i\nu},\qquad
A_0=\tfrac12\Gamma(i\nu)2^{i\nu}.
\tag{9}
\]
The equation on the compact interval \([0,R]\) at energy \(-\zeta\) is a first-order system for the vector \((f,f')\) with coefficient
\[
\begin{pmatrix}0&1\\ V(x)+\zeta&0\end{pmatrix}.
\tag{10}
\]
Its transfer from \(R\) to 0 is a \(2\times2\) matrix analytic in \(\zeta\) (indeed entire): its integral equation has an absolutely locally uniformly convergent iterated-integral series for bounded \(V\), and the same for the inverse transfer. Its determinant is exactly one because the coefficient trace is zero, and conjugating \(\zeta\) conjugates the transfer by realness of \(V\).

Applying this analytic transfer separately to the two analytic endpoint vectors of (8) gives exactly (2), with \(p,q\) the resulting value and derivative coefficients. At zero, the Wronskian of \(U_-(\cdot,0)\) and its conjugate is preserved through the core. Formula (9) yields
\[
p_0\overline{q_0}-q_0\overline{p_0}
=|A_0|^2\left[(\tfrac12+i\nu)-(\tfrac12-i\nu)\right]
=2i\nu |A_0|^2 .
\tag{11}
\]
This proves (3), with the displayed strict sign under the chosen convention for \(U_-\). In particular
\[
\left|\operatorname{Re}(p_0\bar q_0)\right|<|p_0q_0|,
\tag{12}
\]
so \(|B_{\rm core}|<r+r^{-1}=2\cosh(\pi\nu/2)\). This strict bound is essential for excluding accumulation on the real strip edges.

## 3. Matching determinant and logarithmic reduction

Let \(z\) lie in the open upper half-plane, use \(t=\log z\) on \(0<\operatorname{Im}t<\pi\), \(w=e^{t/2}\), and \(-iw=\sqrt{-z}\) with positive real part. The decaying left and right half-line solutions are the propagated solutions at \(\kappa=w,-iw\); equality of values and \(x\)-derivatives at zero is equivalent to
\[
F(z)=f'_{-iw}(0)f_w(0)+f'_w(0)f_{-iw}(0)=0.
\tag{13}
\]
As before neither endpoint value vanishes at nonreal \(z\) because that would give a nonreal eigenvalue of a real selfadjoint half-line Dirichlet operator. The decoupled resolvent construction then shows that any nonreal spectrum consists of these isolated determinant zeros (once nonidentity established below).

For use in the double-root case, we refine the multiplicity statement. Normalize the left/right decaying solutions to have endpoint value one and join their values at zero, producing a nonzero analytic \(L^2\)-valued function \(v(z)\), not required to match derivatives before imposing the eigenvalue condition. The resolvent correction to the decoupled Dirichlet inverse is
\[
\frac{v(z)\ell(z)}{m(-iw)+m(w)}
\tag{14}
\]
up to a fixed sign, with \(m(\kappa)=f'_\kappa(0)/f_\kappa(0)\) and \(\ell(z)\) the analytic bounded functional of the inhomogeneous data given by derivative mismatch of the particular Dirichlet solutions. At every nonreal \(z_0\), \(\ell(z_0)\neq0\): choose an \(H^2\) compactly supported half-line test function with zero boundary value and derivative 1 at zero, and take its inhomogeneous data under the corresponding invertible nonreal Dirichlet equation (including the fixed sign on the left if using the left test). With zero data on the opposite side, the particular Dirichlet solution is exactly this test and has nonzero mismatch. Also \(v(z_0)\neq0\) by its endpoint normalization. Thus the leading rank-one numerator at any determinant zero is nonzero. A zero of exact order \(j\) of \(F\) is also of exact order \(j\) of the denominator in (14), so the full resolvent has a pole of exact order \(j\), and the Riesz spectral subspace is finite-dimensional (its principal Laurent coefficients are finite sums of finite-rank derivatives). The eigenfunction geometric dimension is one by the two decaying endpoint match. Therefore this finite-dimensional spectral subspace has one Jordan block, whose size equals the pole order, so the algebraic multiplicity is exactly \(j\). This establishes the needed multiplicity also for true double eigenvalues.

Substitute (2) into (13). The factors \((-iw)^{-i\nu}=r^{-1}w^{-i\nu}\), \((-iw)^{i\nu}=r w^{i\nu}\) show that the determinant can be written *exactly*
\[
F(z)=r^{-1}z^{-i\nu}a(z)+b(z)+r z^{i\nu}c(z),
\tag{15}
\]
where \(a,b,c\) are analytic near zero. For example
\[
\begin{aligned}
a(z)&=q(-z)p(z)+q(z)p(-z),\\
c(z)&=q^\#(-z)p^\#(z)+q^\#(z)p^\#(-z),\\
b(z)&=r^{-1}[q(-z)p^\#(z)+q^\#(z)p(-z)]\\
&\quad +r[q^\#(-z)p(z)+q(z)p^\#(-z)].
\end{aligned}
\tag{16}
\]
In particular \(a(0)=2p_0q_0\neq0,\ c(0)=2\bar p_0\bar q_0,\ b(0)=(r+r^{-1})(p_0\bar q_0+\bar p_0 q_0)\). On the closed logarithmic strip all \(z^{\pm i\nu}\) have bounded moduli and inverses. By (15),(16), divide by the nonzero \(r^{-1}z^{-i\nu}a(0)\) and set
\[
v(t)=r e^{-i\alpha}e^{i\nu t},
\]
to obtain an analytic determinant with the same zeros
\[
v(t)^2+B_{\rm core}v(t)+1+O(e^{\operatorname{Re}t})
\tag{17}
\]
uniformly as \(\operatorname{Re}t\to-\infty\) on the closed strip. This also proves that \(F\) is not identically zero, as the periodic leading polynomial is not. The leading phase satisfies \(|v(t)|=\exp(\pi\nu/2-\nu\operatorname{Im}t)\). By (12), both leading roots of (5) are strictly in the annulus \(r^{-1}<|v|<r\): when \(|B|<2\) they are on the unit circle; when \(|B|>2\) their moduli are \(e^{\pm\eta}\) with \(\cosh\eta=|B|/2<\cosh(\pi\nu/2)\); when \(|B|=2\) their common modulus is one. This verifies all branch and strip constraints.

The precise exhaustive Rouché argument of the shifted-potential proof applies unchanged to (17): choose fixed disjoint small disks about the distinct periodic logarithmic centers (one per phase in a fundamental real period \(2\pi/\nu\)), away from the strip boundaries. The leading function is uniformly bounded away from zero on every disk boundary and on the closed strip outside their interiors, by periodicity and compactness of one period. The error tends uniformly to zero to the left. Thus all sufficiently far-left zeros lie in these disks, and each has exactly its leading multiplicity. For simple centers the shifts are \(O(e^{-2\pi n/\nu})\) in the logarithmic coordinate; exponentiation proves (6). All simple zeros are algebraically simple by (14). When the center is on the imaginary-log midline, the disk is invariant under \(t\mapsto\bar t+i\pi\); realness and evenness of the potential give spectral invariance under this reflection. The unique zero in each such disk is fixed, proving exact imaginary placement when \(|B|<2\). When \(|B|>2\) the two distinct leading rays are off-axis and symmetry pairs their roots. This proves part (a).

## 4. Exact analytic repeated-phase classification

Now \(|B_{\rm core}|=2\), with common root \(v_*\), and define \(\rho_n,\phi_*\) as in part (b). We construct the analytic local determinant with a small *independent real radial parameter* to apply preparation at the coalesced phase.

At \(z_n=i\rho_n\), the phase powers \(w^{i\nu}\) equal \((-1)^n\) times a fixed nonzero constant \(\omega_0\) (choose the \(n=0\) logarithmic center), with \(|\omega_0|=r^{-1/2}\). The reciprocal powers change by the same sign; these signs cancel from the quadratic determinant. At \(z=z_n e^\delta\) the phase powers are therefore represented by
\[
\omega(\delta)=\omega_0 e^{i\nu\delta/2},\qquad
\omega(\delta)^{-1}
\tag{18}
\]
up to the common harmless sign. Replace \(z\) in the analytic coefficients of (2) and (13) by \(i\rho e^\delta\), with \(\rho\) now an independent variable near zero, and the powers of \(w\) by (18), those of \(-iw\) by their respective factors \(r^{\pm1}\). This defines a holomorphic function \(G(\delta,\rho)\) near \((0,0)\), since \(p,q,p^\#,q^\#\) are analytic and the powers are represented by the nonzero exponential. At \(\rho=\rho_n\) it equals the actual determinant \(F(i\rho_n e^\delta)\) exactly (the common sign squares to 1). Equivalently one can perform this substitution in (15) with the constant central phase \(z_n^{i\nu}=\omega_0^2\).

The function \(G\) is real on real \(\delta,\rho\) near zero, not just at the discrete radii. To verify this, for real \(\delta\) the magnitude of \(\omega(\delta)\) is \(r^{-1/2}\), so \(\bar\omega=r^{-1}\omega^{-1}\) and \(\overline{\omega^{-1}}=r\omega\). For real \(\rho\), the two arguments \(\pm i\rho e^\delta\) in the analytic coefficients are conjugates. These identities, together with the definition of \(p^\#,q^\#\), show that the substituted right endpoint value/derivative in (13) are the conjugates of the left ones. Thus \(G\) is twice the real part of their derivative-value pairing, proving the real property. It follows, by analytic uniqueness on real intervals of both variables, that its Taylor coefficients at \((0,0)\) are real.

At \(\rho=0\), the leading normalized determinant of (17) is exactly \((v_*e^{i\nu\delta}-v_*)^2\), multiplied by a nonvanishing analytic prefactor. Hence
\[
G(0,0)=\partial_\delta G(0,0)=0,\qquad
\partial_\delta^2G(0,0)\neq0.
\tag{19}
\]
By the Weierstrass preparation theorem there is a unique factorization in a sufficiently small bidisk
\[
G(\delta,\rho)=U(\delta,\rho)\,[\delta^2+a_1(\rho)\delta+a_0(\rho)],
\quad U(0,0)\neq0,\quad a_1(0)=a_0(0)=0,
\tag{20}
\]
where all functions are holomorphic there; the one-variable coefficients \(a_1,a_0\) are real on the real axis by the reality and uniqueness of the monic prepared factor and reflection. This is an exact analytic prescription in terms of the compact transfer matrix and standard Bessel series; no finite numerical root isolation or stopping rule for detecting an identically zero analytic function is asserted.

Equation (20) gives exactly the two roots of (7) for \(\rho=\rho_n\), as both approach zero and lie inside the preparation bidisk for all large \(n\). The Rouché classification from Section 3 makes them exhaustive. If \(D\) is nonzero analytic, its first nonvanishing coefficient decides its sign for all sufficiently small positive \(\rho\). If that sign is positive, the two prepared roots are real distinct; if negative, they are nonreal complex conjugates. Under \(z=i\rho_n e^\delta\), conjugation of \(\delta\) gives \(z\mapsto-\bar z\), and real \(\delta\) gives exact imaginary eigenvalues. Distinct roots are simple and algebraically simple. If \(D\) vanishes identically, for every sufficiently small positive \(\rho_n\) the unique prepared root is real and of multiplicity exactly two (the factor \(U\) is nonzero); by the determinant multiplicity statement in Section 3 it is a geometric-one algebraic-two eigenvalue. This proves part (b).

For the specific unmodified shifted inverse-square potential, the previously derived explicit coefficient is strictly negative in the real-axis normalized determinant at the double threshold, and its leading quadratic curvature is positive. That proof yields a positive first discriminant coefficient and the exact splitting in (11) of the shifted-potential manuscript. The present theorem retains the general analytic discriminator because an arbitrary compact core changes the higher coefficients of its transfer matrix.

## 5. Tuning the phase by smooth compact-core perturbations

Choose any smooth real even base core smoothly matching the fixed tail outside a compact radius \(R\). The associated nonzero endpoint coefficients \(p_0,q_0\) obey (11). Observe that a real zero-energy transfer shear at the origin, formally \(p_0\mapsto p_0,\ q_0\mapsto q_0-s p_0\), gives phase ratio
\[
\frac{\operatorname{Re}(p_0\overline{(q_0-s p_0)})}{|p_0|\,|q_0-s p_0|}
=
\frac{\operatorname{Re}(p_0\bar q_0)-s|p_0|^2}
{\sqrt{(\operatorname{Re}(p_0\bar q_0)-s|p_0|^2)^2
+(\operatorname{Im}(p_0\bar q_0))^2}} .
\tag{21}
\]
The denominator is never zero by (11). As \(s\) runs through \(\mathbb R\) the ratio is continuous, equals zero for one finite \(s\), and tends to \(1\) and \(-1\) at the two ends. For every \(\nu>0\) the threshold \(2/(r+r^{-1})=1/\cosh(\pi\nu/2)\) lies strictly between zero and one. Thus suitable finite choices of \(s\) put the resulting \(|B_{\rm core}|\) strictly below and strictly above 2.

We realize such a shear to arbitrary accuracy by an honest smooth bounded compact-core potential, not a distributional point interaction. Fix nonnegative \(\chi\in C_c^\infty((0,1))\) of integral one and for \(\epsilon>0\) add
\[
\frac{s}{\epsilon}\chi(x/\epsilon)\quad(x\geq0)
\tag{22}
\]
near zero, extending evenly to the negative half-line. The bump vanishes in a neighborhood of zero and of \(\epsilon\), so the even extension is smooth. Each fixed pair \(s,\epsilon\) gives a bounded potential; no uniform bound as \(\epsilon\downarrow0\) is required. The tail outside the original compact radius is unchanged.

To check the transfer, rescale the zero-energy ODE \(u''=V u\) on \(0<x<\epsilon\) by \(\zeta=x/\epsilon\), keeping the vector \((u,u'_x)\). Its system coefficient becomes
\[
\begin{pmatrix}
0&\epsilon\\
\epsilon V(\epsilon\zeta)+s\chi(\zeta)&0
\end{pmatrix}.
\tag{23}
\]
On \(\zeta\in[0,1]\), for fixed \(s\) (or \(s\) in a compact interval), this coefficient converges in \(L^1\) to the matrix with only lower-left entry \(s\chi(\zeta)\). The fundamental matrix converges uniformly by the integral equation and Gronwall, so the transfer from \(0\) to \(\epsilon\) tends to \(\begin{pmatrix}1&0\\s&1\end{pmatrix}\). Thus the inverse transfer from \(\epsilon\) to zero tends to the shear \(\begin{pmatrix}1&0\\-s&1\end{pmatrix}\). The incoming tail coefficient vector at \(\epsilon\) in the unmodified core tends to the base vector \((p_0,q_0)\) as \(\epsilon\to0\). The new endpoint coefficients therefore tend exactly to \((p_0,q_0-s p_0)\). This proves realization of the limiting phase values in (21) to arbitrary accuracy.

Choose finite \(s_1,s_2\) giving strict inequalities below and above the threshold, and a single sufficiently small \(\epsilon\) so both actual compact cores retain the respective strict inequalities. For this fixed \(\epsilon\), continuously vary \(s\) between \(s_1,s_2\). The transfer depends continuously on \(s\) by its integral equation, and the Wronskian never vanishes, so \(B_{\rm core}\) is continuous. The intermediate value theorem gives at least one value with \(|B_{\rm core}|=2\). Each resulting smooth bounded even potential retains the same tail and hence the same supercritical exponent \(\nu\) and the geometric scaling factor. This proves Theorem 2. \(\square\)

## 6. Scope

This theorem classifies sufficiently small nonreal eigenvalue accumulation for every even bounded compact core with the specified inverse-square tail. It does not cover arbitrary non-even cores (which remove imaginary-axis reflection), arbitrary regularly varying tails, or all finite-distance eigenvalues. The repeated-root classification is an exact analytic one determined by the Weierstrass discriminant; it is not a finite elementary sign test for arbitrary measurable cores, and Theorem 2 establishes both leading regimes and a tuned leading transition, not both signs of the higher discriminant.

The underlying indefinite matching and Coulomb accumulation antecedents are the actual Levitin 2015 AIM problem sheet [1], Behrndt–Katatbeh–Trunk [2], and Levitin–Seri [3]. The explicit shifted inverse-square theorem is supplied by the independent accompanying manuscript [4]; its full threshold and concrete splitting are not claimed anew by this compact-core extension. The analytic transfer, Bessel standard formulas, and Weierstrass preparation are classical inputs; the new results are the exact endpoint-coefficient phase classification, full compact-core repeated-phase analytic discriminator, and core tunability at fixed tail strength.

[1] M. Levitin, *Indefinite Sturm–Liouville*, AIM 2015 problem sheet 2015-21, https://nsa.fjfi.cvut.cz/problems/04_AIM_2015/2015-21/2015-21_AIM_Levitin_2.pdf .

[2] J. Behrndt, Q. Katatbeh, C. Trunk, *Accumulation of complex eigenvalues of indefinite Sturm–Liouville operators*, J. Phys. A 41 (2008), 244003, https://www.numerik.math.tugraz.at/~behrndt/BehrndtKatatbehTrunk08.pdf .

[3] M. Levitin and M. Seri, *Accumulation of complex eigenvalues of an indefinite Sturm–Liouville operator with a shifted Coulomb potential*, Operators and Matrices 10 (2016), 223–245, https://arxiv.org/abs/1503.08615v2 .

[4] *Indefinite inverse-square Sturm–Liouville operators: exact spectral accumulation and an imaginary/off-axis phase transition*, accompanying explicit shifted inverse-square theorem, immutable repository snapshot https://github.com/blakestone-x/math/blob/f3996246662108031f954624f698d320aff7b683/Mathematical-Physics/LevitinSeri-BehrndtKatatbehTrunk-IndefiniteInverseSquareSturmLiouville-ExactSpectralAccumulation-ImaginaryOffAxisPhaseTransition-20270101/paper.pdf .

Two independent cold mathematical reconstructions checked the analytic compact-core transfer and Wronskian, nonzero determinant-resolvent numerator and eigenvalue multiplicity, exhaustive logarithmic-strip asymptotics, real two-variable Weierstrass discriminant including the identically zero case, and fixed-tail smooth shear tunability. The final scoped inverse-square prior check covered the WRS index (14,045 records) and AIRR index (5,295 records), with no matching indefinite inverse-square phase classification; direct current searches for the arbitrary compact-core tail case identified the distinct Coulomb papers and classical half-line inverse-square and Krein-space antecedents, not the exact phase/discriminant theorem. The independently published explicit base [4] is credited above. No priority is asserted for the classical analytic inputs or for arbitrary indefinite potentials.
