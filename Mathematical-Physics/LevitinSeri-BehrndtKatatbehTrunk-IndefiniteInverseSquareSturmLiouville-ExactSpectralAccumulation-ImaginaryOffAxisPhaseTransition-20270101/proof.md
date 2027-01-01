# Indefinite inverse-square Sturm–Liouville operators: exact geometric spectral accumulation and a sharp imaginary-axis to off-axis transition

## Abstract

We address the extension beyond shifted Coulomb potentials requested by Levitin in the 2015 AIM indefinite Sturm–Liouville problem. For the shifted attractive inverse-square family \(V(x)=-c/(1+|x|)^2\), we determine the exact subcritical nonreal spectrum and the complete accumulation geometry at zero in the supercritical regime \(c>1/4\). There is a second critical coupling \(c_*=\frac14+\nu_*^2\), where \(\nu_*>0\) uniquely solves \(\sinh(\pi\nu_*/2)=2\nu_*\). For \(1/4<c<c_*\), all sufficiently small nonreal eigenvalues lie exactly on the imaginary axis, in two simple geometric sequences in each half-plane. At \(c=c_*\), the two leading roots coalesce, but the next Bessel coefficient gives an explicit real splitting in logarithmic radius, again producing two distinct simple imaginary eigenvalues near each geometric radius. For \(c>c_*\), the small eigenvalues lie asymptotically on two distinct off-axis rays in the upper half-plane and their reflected rays below. The geometric factor is \(e^{-2\pi/\nu}\), \(\nu=\sqrt{c-1/4}\). The classification follows from the exact modified-Bessel matching determinant, a quadratic leading phase equation on the logarithmic strip, and a uniform Rouché argument including the double-root case. For \(0<c\leq1/4\) there is exactly one simple conjugate pair of nonreal eigenvalues, purely imaginary, and for \(c=0\) or repulsive \(c<0\) the spectrum has no nonreal points. The previous shifted-Coulomb theorem and general indefinite spectral theory are explicitly credited. We do not claim a classification of the finitely distant eigenvalues of the supercritical inverse-square operator.

## 1. Statement and prior setting

Let \(c\in\mathbb R\). On \(L^2(\mathbb R)\) define
\[
H_c=-\frac{d^2}{dx^2}-\frac{c}{(1+|x|)^2},\quad
\operatorname{dom}(H_c)=H^2(\mathbb R),\qquad
A_c=J H_c,\quad (Jf)(x)=\operatorname{sgn}(x)f(x).
\tag{1}
\]
The bounded real potential gives a selfadjoint \(H_c\), and \(J=J^*=J^{-1}\) is bounded; \(A_c\) is closed on the same domain and \(J\)-selfadjoint. We study its spectrum in the open upper and lower half-planes, including algebraic multiplicities. All spectral-asymptotic statements below concern eigenvalues, not resonances.

Levitin's 2015 AIM problem [1] asks to replace the shifted Coulomb potential in the indefinite problem \(H\psi=\lambda\operatorname{sgn}(x)\psi\) by more general functions. The preceding work of Behrndt–Katatbeh–Trunk [2] establishes general accumulation alternatives and treats numerical examples with attractive shifted Coulomb tails, while Levitin and Seri [3] derive precise Coulomb accumulation asymptotics using confluent hypergeometric functions. Here the inverse-square tail gives a different, geometric accumulation law, with a sharp secondary phase transition not present in the Coulomb formula.

For \(c>1/4\), set
\[
\nu=\sqrt{c-1/4},\quad r=e^{\pi\nu/2},\quad
a=\tfrac12-i\nu,\quad d=|a|,\quad
\vartheta=\arg\bar a\in(0,\pi/2),\quad
A=\tfrac12\Gamma(i\nu)2^{i\nu},\quad
C=\bar A/A .
\tag{2}
\]
Here \(A\) denotes a scalar in the determinant formula, not the operator \(A_c\); \(C\) is unimodular and \(A\neq0\). Put
\[
B_\nu=\frac{\cosh(\pi\nu/2)}{d}
=\frac{2\cosh(\pi\nu/2)}{\sqrt{1+4\nu^2}}.
\tag{3}
\]
Define \(\nu_*>0\) by
\[
\sinh(\pi\nu_*/2)=2\nu_*,
\qquad c_*=\tfrac14+\nu_*^2 .
\tag{4}
\]
Existence and uniqueness of the positive root follow because \(\sinh(t)/t\) is strictly increasing for \(t>0\), tends to 1 at zero and to infinity at infinity, while \(4/\pi>1\). Equivalently \(B_\nu<2\) for \(0<\nu<\nu_*\), \(B_{\nu_*}=2\), and \(B_\nu>2\) for \(\nu>\nu_*\).

**Theorem 1.**

1. If \(c\leq0\), \(A_c\) has no nonreal spectrum. If \(0<c\leq1/4\), its nonreal spectrum is exactly one conjugate pair \(i\rho,-i\rho\), \(\rho>0\), with both eigenvalues algebraically simple.

2. Suppose \(c>1/4\), \(c\ne c_*\). Let \(v_1,v_2\) be the two distinct roots of
\[
v^2+B_\nu v+1=0 .
\tag{5}
\]
Set \(u_j=r^{-1}e^{-i\vartheta}v_j\) and
\[
\theta_j=-\nu^{-1}\log |u_j|\in(0,\pi),\qquad
\phi_j=\arg(u_j/C),
\tag{6}
\]
where any fixed argument \(\phi_j\) is allowed and changes only the indexing. For all sufficiently large integers \(n\), there are precisely two simple upper-half-plane eigenvalue sequences
\[
z_{j,n}
=\exp\!\left(\frac{\phi_j-2\pi n}{\nu}+i\theta_j\right)
\left[1+O\!\left(\exp(-2\pi n/\nu)\right)\right],
\qquad j=1,2 .
\tag{7}
\]
Here "precisely" means that all sufficiently small upper-half-plane nonreal eigenvalues belong to these two sequences, each counted with algebraic multiplicity. The same classification below follows by conjugation.

If \(0<\nu<\nu_*\), both \(\theta_j=\pi/2\), and all sufficiently large \(n\) in (7) are exactly purely imaginary eigenvalues. If \(\nu>\nu_*\), define
\[
\eta_\nu=\operatorname{arcosh}\left(
\frac{\cosh(\pi\nu/2)}{\sqrt{1+4\nu^2}}
\right)>0.
\tag{8}
\]
The two asymptotic ray angles in the open upper half-plane are
\[
\frac\pi2-\frac{\eta_\nu}{\nu},\qquad
\frac\pi2+\frac{\eta_\nu}{\nu},
\tag{9}
\]
strictly on either side of the imaginary axis and strictly between 0 and \(\pi\). Corresponding roots with the same leading radius are related by \(z\mapsto-\bar z\).

3. At \(c=c_*\), the leading root of (5) is \(v=-1\). Define
\[
u_*=-r^{-1}e^{-i\vartheta},\quad
\phi_*=\arg(u_*/C),\quad
\rho_n=\exp((\phi_*-2\pi n)/\nu),
\tag{10}
\]
with \(\nu=\nu_*\). Then for all large \(n\) there are exactly two simple eigenvalues
\[
z_{\pm,n}=i\rho_n\exp\!\left[
\pm\sqrt{\frac{3\rho_n}{d(1+\nu^2)}}+o(\sqrt{\rho_n})
\right],
\tag{11}
\]
with the quantities inside the exponent real. These exhaust all sufficiently small upper-half-plane eigenvalues. In particular there is no unresolved leading double eigenvalue at the transition: each sufficiently small geometric radius contains two distinct algebraically simple purely imaginary eigenvalues.

For shifted potentials \(-c/(L+|x|)^2\) with arbitrary \(L>0\), all statements hold with the eigenvalues multiplied by \(L^{-2}\), by unitary dilation of \(x\), which commutes with the sign multiplier.

## 2. Half-line reduction and multiplicity

For \(z\) in the open upper half-plane take the principal logarithm \(t=\log z\) with \(0<\operatorname{Im}t<\pi\), and put \(w=e^{t/2}=\sqrt z\), so \(0<\arg w<\pi/2\). The square root of \(-z\) with positive real part is \(-iw\), with argument between \(-\pi/2\) and zero. Introduce \(\mu\) by \(\mu^2=1/4-c\), taking \(\mu\geq0\) for \(c\leq1/4\), and \(\mu=i\nu\) for \(c>1/4\).

In the half-line coordinate \(s=1+|x|\geq1\), the differential equation \(A_cf=zf\) becomes
\[
-f_{ss}-c s^{-2}f=z f\quad (x>0),\qquad
-f_{ss}-c s^{-2}f=-z f\quad(x<0).
\tag{12}
\]
The unique (up to scalar) square-integrable solutions at \(+\infty\) in \(s\) are
\[
f_R(s,z)=\sqrt{s}\,K_\mu(-iw s),\qquad
f_L(s,z)=\sqrt{s}\,K_\mu(w s),
\tag{13}
\]
where \(K_\mu\) is the modified Bessel function on its principal analytic branch. Substitution into the standard modified Bessel equation [4, §§10.25,10.27] verifies (12), and its large-argument asymptotics \(K_\mu(\kappa s)\sim\sqrt{\pi/(2\kappa s)}e^{-\kappa s}\) for the fixed parameters \(\operatorname{Re}\kappa>0\) give integrability. A second independent solution growing exponentially, or the standard limit-point argument, gives uniqueness. The asymptotics are used for each fixed nonreal \(z\); the later small-\(z\) estimates use different, uniform local power series.

Write
\[
f(\kappa)=K_\mu(\kappa),\qquad
g(\kappa)=\tfrac12 K_\mu(\kappa)+\kappa K_\mu'(\kappa).
\tag{14}
\]
These are the endpoint \(s=1\) value and outward \(s\)-derivative of the decaying solution. The actual \(x\)-derivative on the left is the negative of the outward derivative. Hence matching both value and first \(x\)-derivative at zero (the domain is \(H^2(\mathbb R)\)) gives the analytic determinant
\[
\mathcal F(z)=g(-iw) f(w)+g(w) f(-iw).
\tag{15}
\]
Neither endpoint value vanishes for \(z\) in the upper half-plane: otherwise the corresponding half-line selfadjoint Dirichlet operator with the real potential would have a nonreal eigenvalue \(z\) or \(-z\). Thus \(\mathcal F(z)=0\) is exactly the matching condition for a nonzero global \(H^2\) eigenfunction, whose geometric multiplicity is one.

To justify the spectrum and algebraic multiplicity assertions used below, one can decouple at zero. For an inhomogeneous equation \((A_c-z)u=h\), multiply by \(J\) and solve the two half-line Dirichlet equations with spectral parameters \(z,-z\), respectively. Their resolvents are bounded and analytic at the respective nonreal energies, map \(L^2\) into \(H^2\), and have bounded derivative traces at zero. Add to them multiples of the normalized decaying solutions (13), each with endpoint value 1. Value matching leaves one scalar parameter, and derivative matching determines it by division by
\[
m(-iw)+m(w),\qquad m(\kappa)=g(\kappa)/f(\kappa).
\tag{16}
\]
The normalized decaying solutions are holomorphic \(L^2\)-valued functions locally at any nonreal \(z\) by (13) and the uniform exponential decay on a small parameter neighborhood; the same is true in \(H^2\). Their endpoint values are nonzero as just proved. Thus if (15) is nonzero the constructed inverse is bounded. If it vanishes, the point is an eigenvalue, and the resolvent correction is an analytic rank-one numerator divided by (16) plus the analytic decoupled resolvent and the fixed bounded multiplier \(J\). The determinant is not identically zero: for large imaginary \(z=i\rho\), \(m(w)\sim-w\) and \(m(-iw)\sim iw\), so their sum is nonzero. Hence all nonreal spectrum consists of isolated eigenvalues. In particular a simple zero of (15) implies a simple resolvent pole with residue of rank at most one. It cannot be removable at a spectral point; its nonzero residue is the Riesz projection up to sign, so its rank is one and the eigenvalue is algebraically simple. Conversely for our Rouché analysis, counting simple determinant zeros therefore counts algebraic eigenvalues exactly; the double limiting zero will be shown to split into two simple actual zeros.

There are two further exact symmetries. Complex conjugation commutes with the real expression in (1), so conjugate spectral points have equal algebraic multiplicities. Reflection \(Pf(x)=f(-x)\) satisfies \(PH_cP=H_c\) and \(PJP=-J\), hence \(P A_cP=-A_c\). Thus the spectrum is also invariant under \(z\mapsto-z\). In the upper half-plane it is invariant under \(z\mapsto-\bar z\) with preserved multiplicity. In the logarithmic strip \(0<\operatorname{Im}t<\pi\), this last transformation is \(t\mapsto\bar t+i\pi\).

## 3. Exact finite nonreal spectrum for \(c\leq1/4\)

For \(c\leq0\), \(H_c\geq0\) and \(\ker H_c=\{0\}\), by the kinetic/form identity. If \(A_c u=zu\) for nonreal \(z\), then
\(\langle H_cu,u\rangle=z\langle Ju,u\rangle\), with both the left side and \(\langle Ju,u\rangle\) real. Thus \(\langle H_cu,u\rangle=0\); positivity and the zero kernel force \(u=0\). By the previous section no other type of nonreal spectrum exists.

Assume \(0<c\leq1/4\). The restriction of the form of \(H_c\) to \(H^1\) vectors vanishing at zero is nonnegative. Indeed on each half-line put \(s=1+|x|\) and extend the zero-at-\(s=1\) function by zero to \((0,1)\). The classical one-dimensional Hardy inequality gives
\[
\int_1^\infty |u'(s)|^2ds\geq \tfrac14\int_1^\infty s^{-2}|u(s)|^2ds .
\tag{17}
\]
The trace condition at zero has codimension one in \(H^1(\mathbb R)\). Thus the negative spectral subspace of \(H_c\) has dimension at most one, by the form minmax principle. Also \(\ker H_c=0\): on either half-line the zero-energy solutions are powers \(s^{1/2+\mu},s^{1/2-\mu}\) with \(0\leq\mu<1/2\), or \(s^{1/2},s^{1/2}\log s\) when \(\mu=0\). No nonzero such solution is square integrable at infinity.

The algebraic root spaces of \(A_c\) belonging to nonreal eigenvalues in the open upper half-plane have combined dimension at most one. Here is the direct argument, to avoid an unstated Pontryagin-space hypothesis at the zero threshold. Put \([u,v]=\langle Ju,v\rangle\), with inner product linear in the first slot. The \(J\)-selfadjoint relation gives \([A_cu,v]=[u,A_cv]\) on the domain. For generalized eigenvectors in two chains with eigenvalues \(\lambda,\mu\) in the upper half-plane, induction on the sum of their chain lengths gives \([u,v]=0\): at the first level \((\lambda-\bar\mu)[u,v]=0\), and at higher levels its right hand side is a sum of pairings with one shorter chain vector, all zero by induction. The scalar \(\lambda-\bar\mu\) is always nonzero. Therefore on the span of all such finite collections of upper root vectors, \(\langle H_cu,v\rangle=[A_cu,v]=0\) as well. Orthogonal projection of this span onto the negative spectral subspace of \(H_c\) is injective: a vector with zero negative projection has \(\langle H_cu,u\rangle\geq0\), and equality forces it to lie in \(\ker H_c=0\) by the spectral theorem. The negative dimension is at most one, proving the assertion about the algebraic root spaces.

It remains to show existence. For \(z=i\rho\) with \(\rho>0\), \(w=\sqrt\rho\,e^{i\pi/4}\) and \(-iw=\bar w\), so by the Bessel conjugation symmetry the matching condition (16) becomes \(2\operatorname{Re}m(w)=0\). The denominator is nonzero throughout this ray. For \(0<\mu<1/2\), the standard small-argument asymptotic \(K_\mu(w)\sim 2^{\mu-1}\Gamma(\mu)w^{-\mu}\), differentiated by the convergent local series, gives \(m(w)\to1/2-\mu>0\) as \(\rho\downarrow0\). At the Hardy endpoint \(\mu=0\), \(K_0(w)=-\log(w/2)+O(1)\), \(wK_0'(w)=-1+o(1)\), so \(m(w)\to1/2>0\). For \(\rho\to\infty\) the standard decaying Bessel expansion gives \(m(w)=-w+O(1/w)\), whose real part is negative. These statements follow from [4, §§10.30,10.31,10.40], or the series/large-argument formulas of the next section. Continuity on the ray and the intermediate value theorem therefore give a positive \(\rho\) where (16) vanishes. This is an upper imaginary eigenvalue, and the upper algebraic count just proved makes it unique and simple. Conjugation gives the sole lower eigenvalue. This proves part 1 of Theorem 1.

## 4. Supercritical determinant and logarithmic phase equation

Assume \(c>1/4\), so \(\mu=i\nu\) and (2) applies. From the exact connection formula \(K_\mu=\pi(I_{-\mu}-I_\mu)/(2\sin(\pi\mu))\) and convergent power series for \(I_{\pm\mu}\) [4, §§10.25.2,10.27.2], using the gamma reflection formula, one obtains
\[
K_{i\nu}(\kappa)=
A \kappa^{-i\nu}(1+c_-\kappa^2+O(\kappa^4))+
\bar A \kappa^{i\nu}(1+c_+\kappa^2+O(\kappa^4)),
\quad c_\mp=\frac1{4(1\mp i\nu)}.
\tag{18}
\]
Here the powers use the principal logarithm and the remainders inside the parentheses are holomorphic series in \(\kappa^2\) near zero, so termwise differentiated expansions hold as well. Since the two arguments \(w,-iw\) have arguments between \(-\pi/2\) and \(\pi/2\), all powers \(\kappa^{\pm i\nu}\) have moduli bounded above and below uniformly in these sectors (for fixed \(\nu\)), independent of small \(|\kappa|\). This gives uniform error estimates up to the two closed strip edges in \(t\). The same series are valid in a slightly enlarged sector if needed for analytic disk comparisons.

At zero radius \(s=1\), (14) and (18) give
\[
g(\kappa)=
A \kappa^{-i\nu}(a+(a+2)c_-\kappa^2+O(\kappa^4))+
\bar A\kappa^{i\nu}(\bar a+(\bar a+2)c_+\kappa^2+O(\kappa^4)).
\tag{19}
\]
Let \(X=A w^{-i\nu}\), \(Y=\bar A w^{i\nu}\), and \(u=Y/X=C z^{i\nu}\). The argument \(-iw\) contributes factors \((-i)^{-i\nu}=r^{-1}\), \((-i)^{i\nu}=r\), with \(r=e^{\pi\nu/2}\). In particular the leading endpoint values/derivatives at the two sides are
\[
\begin{array}{c|cc}
& f & g\\\hline
w & X+Y & aX+\bar a Y\\
-iw & r^{-1}X+rY & a r^{-1}X+\bar a rY .
\end{array}
\]
Substitute in the determinant (15). Since \(a+\bar a=1\), its leading expression, with uniform remainder, is
\[
\mathcal F(z)=r^{-1}X^2
\left[2a+(r^2+1)u+2\bar a r^2u^2+O(|z|)\right].
\tag{20}
\]
Indeed each correction in (18),(19) has factor \(w^2=z\) or \((-iw)^2=-z\), and both \(X,Y\) and the inverse of \(X\) are bounded in the closed strip; hence the normalized error in (20) is uniformly \(O(|z|)\). The normalization factor never vanishes.

Set \(v=r e^{i\vartheta}u\), with \(\vartheta=\arg\bar a\). Dividing the polynomial in (20) by \(2a=2d e^{-i\vartheta}\) reduces it to
\[
1+B_\nu v+v^2,
\]
where \(B_\nu=(r+r^{-1})/(2d)=\cosh(\pi\nu/2)/d\), exactly (3). For \(t=\log z\) in the strip,
\[
v(t)=r e^{i\vartheta} C e^{i\nu t},\qquad
|v(t)|=\exp(\pi\nu/2-\nu\operatorname{Im}t).
\tag{21}
\]
Thus the allowed range is \(r^{-1}<|v|<r\). If \(B_\nu<2\), the two roots of (5) have unit modulus and are distinct; if \(B_\nu=2\), they coincide at \(-1\); if \(B_\nu>2\), they are \(-e^{\eta_\nu},-e^{-\eta_\nu}\), with \(\cosh\eta_\nu=B_\nu/2\). Since \(d>1/2\), \(\cosh\eta_\nu=\cosh(\pi\nu/2)/(2d)<\cosh(\pi\nu/2)\), so \(0<\eta_\nu<\pi\nu/2\). Therefore every leading root lies strictly inside the allowed range, in all three regimes. This controls both strip edges and gives (6),(9). The threshold is the elementary equivalence \(B_\nu^2\lessgtr4\) iff \(\sinh^2(\pi\nu/2)\lessgtr4\nu^2\), yielding (4).

## 5. Uniform Rouché in the logarithmic strip

We give the exhaustive root argument rather than simply locating some zeros. After the nonvanishing normalization in (20) and division by \(2a\), define
\[
\mathcal D(t)=1+B_\nu v(t)+v(t)^2+\mathcal E(t),
\qquad
|\mathcal E(t)|\leq C_\nu e^{\operatorname{Re}t},
\tag{22}
\]
on the strip for sufficiently negative \(\operatorname{Re}t\), uniformly up to its two edges. It is analytic in the open strip by the branch choice and (18),(19); the leading function \(P(t)=1+B_\nu v(t)+v(t)^2\) is periodic in the real direction with period \(2\pi/\nu\). Its zeros in the strip are exactly:
\[
t_{j,n}=(\phi_j-2\pi n)/\nu+i\theta_j
\tag{23}
\]
with (6), or the single repeated center per period at the threshold. This follows by solving \(u=C e^{i\nu t}\) for complex \(t\), using fixed arguments of \(u_j/C\); \(\theta_j=-\nu^{-1}\log|u_j|\). All centers lie a fixed positive distance from the horizontal edges at each fixed coupling.

Choose small fixed radii for disks around the centers, less than half their mutual separation (among distinct centers modulo horizontal period), and less than their distance to the strip edges. On their boundaries \(P\) has a strictly positive uniform minimum of modulus by periodicity. On the remainder of the closed strip, excluding the interiors of all these disks, it has another strictly positive uniform minimum by compactness of a fundamental real-period strip. For sufficiently negative \(\operatorname{Re}t\), the error in (22) is smaller than these minima. Therefore no zeros can occur outside the disks, including arbitrarily close to the two horizontal edges. Rouché's theorem inside each sufficiently far-left disk gives one zero if its center is simple, or two counted with multiplicity at the repeated-center threshold. Any disks meeting a chosen finite real cutoff can be discarded by making the cutoff more negative; this only omits finitely many centers and leaves exactly the asserted classification of sufficiently small eigenvalues.

For a simple center, the leading derivative is nonzero and the same constant recurs periodically. The unique zero therefore differs from its center by \(O(e^{\operatorname{Re}t_{j,n}})\): one may first apply Rouché on arbitrarily smaller fixed disks to obtain convergence to the center (uniform modulo the period), then use \(|P(t)|\geq c|t-t_{j,n}|\) there and (22). Exponentiation gives (7), with algebraic simplicity from Section 2. In the case \(B_\nu<2\) the centers have imaginary part \(\pi/2\), and each disk can be made invariant under \(t\mapsto\bar t+i\pi\). The spectral symmetry and uniqueness of the zero in each disk then force that zero to be fixed by this reflection, so its imaginary part is exactly \(\pi/2\), not just asymptotic. Equivalently the eigenvalue is purely imaginary. If \(B_\nu>2\), both angles are strictly off the axis; the leading roots in \(v\) have common argument \(\pi\), so their corresponding logarithmic centers have common real part modulo period, and opposite-reflected imaginary parts. Reflection maps the corresponding disks and hence their unique zeros. This proves part 2.

## 6. The double-root threshold: exact imaginary splitting

Now assume \(\nu=\nu_*\). Put \(r=e^{\pi\nu/2}\) and \(d=|a|\) as before. At threshold
\[
r-r^{-1}=4\nu,\qquad r+r^{-1}=4d.
\tag{24}
\]
Let \(\rho_n\) be the radii of (10). We analyze the actual real-valued determinant on \(z=i\rho\) with \(\rho=\rho_n e^\delta\), \(\delta\in\mathbb R\) small. In this setting \(w=\sqrt\rho\,e^{i\pi/4}\), \(-iw=\bar w\), and \(K_{i\nu}(\bar w)=\overline{K_{i\nu}(w)}\): conjugation switches order \(i\nu\) to \(-i\nu\), and \(K_{-i\nu}=K_{i\nu}\). The same holds for the derivative. Therefore
\[
\mathcal F(i\rho)=2\operatorname{Re}[g(w)\overline{f(w)}].
\tag{25}
\]
Use \(X=A w^{-i\nu}\) and \(u=Y/X=C(i\rho)^{i\nu}\). Its magnitude is \(r^{-1}\) on this ray and, by the center definition,
\[
u=u_*e^{i\nu\delta},\qquad
u_*=-\frac{a}{rd}.
\tag{26}
\]
From (18),(19), with \(w^2=i\rho\), write
\[
\begin{aligned}
f(w)/X &=1+u+i\rho L(u)+O(\rho^2),&
L(u)&=c_-+c_+u,\\
g(w)/X &=a+\bar a u+i\rho M(u)+O(\rho^2),&
M(u)&=(a+2)c_-+(\bar a+2)c_+u .
\end{aligned}
\tag{27}
\]
All error constants are uniform on this ray near zero, since \(|u|=r^{-1}\). By (25),
\[
\frac{\mathcal F(i\rho)}{2|X|^2}
=\operatorname{Re}\big[(a+\bar a u)(1+\bar u)\big]
-\rho\,\operatorname{Im}\big[M(u)(1+\bar u)-(a+\bar a u)\overline{L(u)}\big]
+O(\rho^2).
\tag{28}
\]

The two displayed coefficients simplify exactly. For the first, use \(\operatorname{Re}a=1/2\), (26), and (24):
\[
\operatorname{Re}\big[(a+\bar a u)(1+\bar u)\big]
=\tfrac12(1+r^{-2})-2d r^{-1}\cos(\nu\delta)
=\frac{2d}{r}(1-\cos(\nu\delta)).
\tag{29}
\]
For the second, set \(T=(a+2)c_--a c_+\), expand the brackets in (28), and use \(c_+=\bar c_-\). The bracket equals
\[
T+\bar T |u|^2+2c_+u+2c_-\bar u.
\tag{30}
\]
The final two terms are conjugates, so its imaginary part is \((1-|u|^2)\operatorname{Im}T\). Since \(c_-=(1+i\nu)/(4(1+\nu^2))\) and \(a=1/2-i\nu\), direct subtraction gives
\[
\operatorname{Im}T=\frac{3\nu}{4(1+\nu^2)}.
\]
Using \(|u|=r^{-1}\) and \(r-r^{-1}=4\nu\), the coefficient of \(\rho\) in (28) is the strictly negative constant \(-3\nu^2/[r(1+\nu^2)]\), independent of \(\delta\).

Combining (28)–(30), uniformly for real \(\delta\) in a fixed small neighborhood, yields
\[
\frac{\mathcal F(i\rho_ne^\delta)}{2|X|^2}
=\frac{d\nu^2}{r}\delta^2-\frac{3\nu^2}{r(1+\nu^2)}\rho_n
+O(\delta^4+\rho_n|\delta|+\rho_n^2).
\tag{31}
\]
This is the decisive sign at the repeated-root threshold. In particular the determinant is strictly negative at \(\delta=0\) for all large \(n\). Choose a constant \(b>\sqrt{3/[d(1+\nu^2)]}\). At both \(\delta=b\sqrt{\rho_n}\) and \(\delta=-b\sqrt{\rho_n}\) the right side of (31) is strictly positive for large \(n\). Since the factors and normalized determinant are continuous and real on the imaginary axis, the intermediate value theorem gives one real \(\delta\) on each side of zero with \(|\delta|\leq b\sqrt{\rho_n}\) at which the original determinant vanishes. These points are distinct, lie in the same fixed logarithmic disk at \(t_n=\log\rho_n+i\pi/2\), and are both purely imaginary eigenvalues. Section 5 gives exactly two determinant zeros counted with multiplicity in this disk. Thus both just-found zeros are simple, exhaust the disk, and correspond to algebraically simple eigenvalues. Finally divide (31) by \(\rho_n\) along each root; the error tends to zero because \(|\delta|=O(\sqrt{\rho_n})\). It follows that
\[
\delta_{\pm,n}
=\pm\sqrt{\frac{3\rho_n}{d(1+\nu^2)}}+o(\sqrt{\rho_n}),
\]
as asserted in (11). The exhaustive argument of Section 5 proves no other sufficiently small nonreal points in the upper half-plane. This completes Theorem 1.

## 7. Interpretation and limitations

The first threshold \(c=1/4\) is the half-line Hardy threshold and separates a single simple imaginary pair from infinitely many accumulating pairs. The second threshold \(c_*\), defined exactly by the unique positive solution in (4), further separates accumulation *exactly on* the imaginary axis from two genuinely off-axis limiting rays in each half-plane. At the threshold itself the leading double phase is resolved by the explicit negative next-order term (31), rather than leaving a double-root ambiguity. The multiplicative accumulation factor \(e^{-2\pi/\nu}\) is a consequence of the scale-invariant inverse-square tail and differs from the polynomial Coulomb accumulation in [3]. The small-eigenvalue results hold uniformly for each fixed coupling within the stated cases, not uniformly as \(c\) tends to either critical coupling. No claim is made about the finitely many supercritical nonreal eigenvalues outside the sufficiently small asymptotic region, nor the distribution of real spectral points.

The extension is to a specific new exactly solvable long-range inverse-square class, not to arbitrary potentials in Levitin's general invitation. General Krein-space matching and accumulation alternatives are classical, and the special-function formulas are standard; the new exact statements are the phase threshold, exhaustive geometric sequences, and explicit threshold splitting for this family.

## References

[1] M. Levitin, *Indefinite Sturm–Liouville*, 2015 AIM problem sheet, author problem 2015-21, https://nsa.fjfi.cvut.cz/problems/04_AIM_2015/2015-21/2015-21_AIM_Levitin_2.pdf . It asks to replace the shifted Coulomb potential by a more general function.

[2] J. Behrndt, Q. Katatbeh, C. Trunk, *Accumulation of complex eigenvalues of indefinite Sturm–Liouville operators*, J. Phys. A 41 (2008), 244003, https://www.numerik.math.tugraz.at/~behrndt/BehrndtKatatbehTrunk08.pdf . General accumulation alternatives and numerical shifted-Coulomb examples (Eq. (7), (10), (11)).

[3] M. Levitin and M. Seri, *Accumulation of complex eigenvalues of an indefinite Sturm–Liouville operator with a shifted Coulomb potential*, Operators and Matrices 10 (2016), 223–245, https://arxiv.org/abs/1503.08615 . Exact shifted-Coulomb accumulation asymptotics, distinct from the inverse-square geometric phase transition.

[4] NIST Digital Library of Mathematical Functions, §§10.25.2, 10.27.2–3, 10.30–31, 10.40.2–4, https://dlmf.nist.gov/10 . The connection and power-series formulas, principal-branch conventions and large-argument expansions used in (13), (18)–(19) are standard. The determinant and threshold computations are derived in the text.

## Review scope

Direct primary searches retrieved the AIM source and the actual preceding Coulomb papers, whose exact scope is credited. Current and cached raw checks found no matching inverse-square indefinite phase classification. Two independent cold mathematical reviews reconstructed the entire determinant, Hardy-index argument, logarithmic-strip exhaustion and double-root splitting, with no identified gap. The final live prior scan covered the WRS index (14,045 records) and AIRR index (5,295 records); no matching inverse-square indefinite phase theorem was found. The actual shifted-Coulomb primary antecedents are credited above. The exact symbolic diagnostic `Levitin-IndefiniteInverseSquare-ExactMatchingThresholdSymbolicDiagnostic-20270101.py` verifies the leading phase polynomial and the critical correction algebra; its recorded output is in the corresponding `.txt` file. This diagnostic is an algebraic cross-check, not a substitute for the analytical proof.
