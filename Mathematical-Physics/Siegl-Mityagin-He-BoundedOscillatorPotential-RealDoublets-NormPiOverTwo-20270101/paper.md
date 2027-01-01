# A bounded odd imaginary oscillator potential with real simple eigenvalues and divergent spectral projections: lowering the counterexample norm to \(\pi/2\)

## Abstract

Petr Siegl asked whether every bounded multiplication perturbation of the harmonic oscillator has a Riesz eigensystem. An important antecedent of He answers this negatively by an imaginary sparse-annulus potential of norm at most four, using a high-energy Hermite reflection coupling. We refine rather than re-claim that result. A shifted reflection centered on two adjacent oscillator levels, together with the optimal bounded first cosine coefficient, gives a single purely imaginary odd multiplication potential with norm at most $\pi/2$ and infinitely many pairs of **real algebraically simple eigenvalues** whose individual Riesz projection norms diverge. The operator is PT symmetric. For every prescribed bound strictly larger than $\pi/2$ the construction also works with a smooth odd imaginary potential. No ordering or rescaling of individual root vectors can form a Schauder basis. In every spatial dimension the same norm bounds and individual spectral-projection divergence persist under tensor extension of the oscillator. We give the Hermite bulk approximation, averaging, and full-resolvent finite-window argument explicitly, crediting the common construction mechanism of He. The counterexample norm is lowered from four to $\pi/2$, as compared with the known sufficient norm bound strictly below one; no optimal universal norm threshold or obstruction to a basis with grouped spectral blocks is claimed.

## 1. Source and statement

Let $H_0=-d^2/dx^2+x^2$ be the self-adjoint harmonic oscillator on $L^2(\mathbb R)$, with its usual domain. Its real normalized Hermite eigenfunctions are denoted $h_n$, $n\ge0$, with eigenvalues $E_n=2n+1$. For bounded complex $V$ let $H=H_0+V$ on $\mathcal D(H_0)$, where $V$ is multiplication. This is a closed compact-resolvent operator: the bounded perturbation identity at a sufficiently high imaginary resolvent point gives compact resolvent.

At the 2015 AIM workshop on non-self-adjoint operators, Siegl posed the bounded-multiplication Riesz-basis question [1, Problem 15.1]. Small bounded operator perturbations of the oscillator and finite-integrability potentials have established positive results. The recent Mityagin–Siegl paper [2, p. 3] specifically recalls the Riesz property for $\|V\|_\infty<1$ and asks about bounded perturbations with norm at least one, among other ranges. A crucial prior is Zixuan He's manuscript [3, Theorem 1], which already disproves unrestricted bounded-multiplication Riesz basis with an imaginary potential of norm at most four. In that paper Hermite-phase oscillations yield the reflection $k\mapsto-k$ in the shifted high-energy matrix and near-defective levels separated by four. He explicitly leaves the optimal norm threshold and grouped bases open. We use that same annular high-energy mechanism, but a half-index shifted phase yields the adjacent reflection $k\mapsto1-k$ and imposes odd parity; maximizing the first cosine harmonic further reduces the norm.

**Theorem 1.** There exists a real odd measurable function $W$ with $\|W\|_\infty\le\pi/2$ such that for $H=H_0+iW$ there are pairwise distinct algebraically simple real eigenvalues
$$
\lambda_{j,-}<\lambda_{j,+},\qquad \lambda_{j,\pm}\longrightarrow+\infty ,
$$
whose individual Riesz projectors satisfy $\|P_{j,\pm}\|\to\infty$. These can be arranged to have pair separations tending to zero, and their minimum projection norm can exceed any prescribed positive sequence tending to infinity. The operator commutes with the antiunitary PT operation $u(x)\mapsto\overline{u(-x)}$.

For every $M>\pi/2$ there is also such an example with $W$ odd and $C^\infty(\mathbb R)$, $\|W\|_\infty<M$. Smoothness means ordinary global smoothness, not that all derivatives are bounded at infinity. No decay or uniform derivative bound is asserted.

In either construction the individual root-vector system cannot be a Schauder basis in any ordering or normalization, and hence cannot be a Riesz basis. Here a root vector is an eigenvector or a generalized vector for one eigenvalue. This assertion concerns individual root vectors, not grouping nearby spectral spaces into blocks.

**Theorem 2.** In every integer dimension $d\ge1$, the oscillator $H_{0,d}=-\Delta+|x|^2$ admits bounded purely imaginary perturbations $iW(x_1)$ with the same respective measurable or smooth norm bounds for which individual spectral projections at an infinite sequence of real eigenvalues are unbounded. In particular the full individual spectral-space family does not have the Riesz property of bounded similarity to pairwise orthogonal projections. The root-vector system cannot form a Riesz basis of individual root vectors. The high-dimensional eigenvalues need not be algebraically simple; the simplicity assertion concerns the invariant one-dimensional oscillator sector.

The main distinct strengthening of the earlier bounded counterexample [3] is the adjacent-pair norm improvement and real simple spectrum along the obstructing sequence, with purely imaginary odd PT-symmetric potentials. The tensor consequence is elementary after the one-dimensional result.

## 2. An adjacent-level reflection model

On $\ell^2(\mathbb Z)$ define the self-adjoint diagonal operator
$$
D e_k=2k e_k,\qquad
\mathcal D(D)=\{u:\sum_k k^2|u_k|^2<\infty\}.
$$
The unitary self-adjoint reflection $J$ is
$$
J e_k=e_{1-k}.
\tag{1}
$$
For $0<\gamma<1$ consider $T_\gamma=D+i\gamma J$. The space spanned by $e_0,e_1$ is a reducing block (both the operator and its adjoint preserve it). There the matrix and its eigenvalues are
$$
\begin{pmatrix}0&i\gamma\\i\gamma&2\end{pmatrix},
\qquad \mu_\pm(\gamma)=1\pm\sqrt{1-\gamma^2}.
\tag{2}
$$
The other reducing blocks are indexed by unordered pairs $\{k,1-k\}$, with $|2k-1|\ge3$; their eigenvalues are
$$
1\pm\sqrt{(2k-1)^2-\gamma^2},
$$
hence lie outside the interval $[1-\sqrt8,1+\sqrt8]$ except possibly its equality endpoints (which cause no issue). In particular the eigenvalues (2) are distinct, algebraically simple and separated from all other model spectrum; compactness of its resolvent follows from that of $D$ and bounded perturbation. The model's spectral projections for (2) are supported on the central block, and there equal
$$
Q_\pm(\gamma)=
\frac12\left[I\pm\frac{
\begin{pmatrix}-1&i\gamma\\i\gamma&1\end{pmatrix}}
{\sqrt{1-\gamma^2}}
\right].
\tag{3}
$$
For example the magnitude of their off-diagonal entry is $\gamma/(2\sqrt{1-\gamma^2})$, so both norms diverge as $\gamma\uparrow1$. At $\gamma=1$ the limiting block is a nontrivial Jordan block; we use only separated simple eigenvalues with $\gamma<1$ to avoid any assumption about how a perturbation of an actual defective block splits.

For any sequence $L_j\to\infty$, we can choose $\gamma_j\uparrow1$ such that both model projection norms exceed $L_j+2$. For each $j$, select two disjoint circles $\Gamma_{j,\pm}$ with real centers $\mu_\pm(\gamma_j)$, radii less than $\sqrt{1-\gamma_j^2}/4$, and if necessary still smaller so that both lie inside $(0,2)$ in real projection. They enclose exactly one model eigenvalue each and are invariant under complex conjugation as sets. Their diameters and central separation tend to zero.

## 3. Full resolvent control from finite windows

We record a uniform lemma for bounded perturbations of the diagonal model. This finite-window principle is also central to He's earlier construction [3, Lemma 1]; it is reproduced so that its application to the new reflection and all unknown future parts of the potential is explicit.

Let $B_*$ be a bounded operator on $\ell^2(\mathbb Z)$, and suppose $\Gamma$ is a compact finite union of resolvent contours for $D+B_*$. Fix $M\ge\|B_*\|$ and a positive tolerance $\eta$. Then there are an integer $K$ and $\epsilon>0$ such that whenever $\|\widetilde B\|\le M$ and
$$
|\langle e_k,(\widetilde B-B_*)e_l\rangle|<\epsilon
\quad(|k|,|l|\le K),
\tag{4}
$$
all of $\Gamma$ remains in the resolvent set of $D+\widetilde B$, and the resolvents differ uniformly on $\Gamma$ by less than $\eta$ in norm.

To see this, choose $z_0=iR$ with $R>2M+1$ and $R_0=(D-z_0)^{-1}$. Neumann inverses of $I+R_0\widetilde B$ and $I+B_*R_0$ have norms at most two. The resolvent identity gives
$$
(D+\widetilde B-z_0)^{-1}-(D+B_*-z_0)^{-1}
=-(I+R_0\widetilde B)^{-1}
R_0(\widetilde B-B_*)R_0
(I+B_*R_0)^{-1}.
\tag{5}
$$
Let $P_K$ project onto the indices $|k|\le K$. The difference between the sandwiched operator in (5) and its doubly truncated version has norm bounded by
$$
4 M\|R_0\|\|(I-P_K)R_0\|,
$$
which tends to zero as $K\to\infty$. The finite version has norm at most $\|R_0\|^2(2K+1)\epsilon$ by (4). Thus the resolvent difference at $z_0$ can be made arbitrarily small uniformly over the entire allowed class of $\widetilde B$. If $G_*= (D+B_*-z_0)^{-1}$, then
$$
(D+B_*-z)^{-1}=G_*\big[I-(z-z_0)G_*\big]^{-1}
$$
and the analogous identity holds for $\widetilde B$ whenever the bracket is invertible. Over the fixed compact $\Gamma$ the inverse bracket of the model is uniformly bounded. For sufficiently small norm perturbation of $G_*$ the perturbed bracket is invertible throughout $\Gamma$ with a uniform bound and its inverse converges uniformly in norm. This proves the lemma.

Taking the tolerance small enough that the contour projection differences (bounded by contour length times the uniform resolvent error divided by $2\pi$) have norm less than $1/2$, the two perturbed projection ranks equal the model ranks. In fact two finite-rank projections within norm less than one have the same rank: each is injective on the other's range after application there, since a nonzero vector killed by the other projection would contradict the norm inequality. Thus each of our contours still encloses exactly one algebraically simple eigenvalue, and its projection norm exceeds the model norm minus $1/2$.

For a bounded multiplication potential $V$, identify $h_{N+k}$ with $e_k$ for $k\ge-N$, and extend its matrix by zero on indices below $-N$. Denote this bounded matrix $\widetilde B_N(V)$; its norm is at most $\|V\|_\infty$. Under this unitary identification, $D+\widetilde B_N(V)$ is the orthogonal direct sum of the shifted physical operator $H_0+V-E_N$ and the extra diagonal $2k$ for $k<-N$. The latter has no spectrum near the contours in §2. Consequently the ranks and norms of the contour projections there are exactly the physical ones. The lemma controls them via (4) using only a finite Hermite window, regardless of any other entries.

## 4. Uniform bulk approximation for Hermite functions

We give a self-contained normalization of the asymptotic needed for the selection rule. Let
$$
p_n(x)=\sqrt{E_n-x^2},\qquad
\Phi_n(x)=\int_0^x p_n(u)\,du-\frac{n\pi}{2}
$$
on the classically allowed interval. For each fixed $0<\delta<1$,
$$
h_n(x)=\sqrt{\frac2\pi}\,p_n(x)^{-1/2}
\big[\cos\Phi_n(x)+o(1)\big],\qquad
|x|\le(1-\delta)\sqrt{E_n},
\tag{6}
$$
with a uniform error as $n\to\infty$. A direct ODE proof uses $h_n''+p_n^2 h_n=0$. Set $s=\int_0^x p_n(u)\,du$ and $y(s)=p_n(x)^{1/2}h_n(x)$. Then
$$
y_{ss}+y=q_n(s)y,\qquad
q_n(s)=\frac{p_n''(x)}{2p_n(x)^3}
-\frac{3p_n'(x)^2}{4p_n(x)^4}.
\tag{7}
$$
On the indicated bulk region $p_n\asymp_\delta E_n^{1/2}$, $p_n'=O_\delta(1)$ and $p_n''=O_\delta(E_n^{-1/2})$. Therefore $q_n=O_\delta(E_n^{-2})$ and the bulk phase interval has length $O(E_n)$, so its absolute integrated error is $O_\delta(E_n^{-1})$.

The exact Hermite zero data are
$$
h_{2r}(0)=(-1)^r\pi^{-1/4}\frac{\sqrt{(2r)!}}{2^r r!},
\quad h'_{2r}(0)=0,\qquad
h_{2r+1}(0)=0,\quad h'_{2r+1}(0)=\sqrt{2(2r+1)}\,h_{2r}(0).
$$
Stirling's formula gives $E_{2r}^{1/4}h_{2r}(0)=(-1)^r\sqrt{2/\pi}(1+o(1))$ and $E_{2r+1}^{-1/4}h'_{2r+1}(0)=(-1)^r\sqrt{2/\pi}(1+o(1))$. Because $p_n'(0)=0$, these are precisely the initial data of $y$ and $y_s$ after the transformation. The integral equation of (7) is the free sinusoidal solution plus $\int_0^s\sin(s-t)q_n(t)y(t)\,dt$ (also on negative phases with reversed integration). The $L^1$ bound for $q_n$ and Gronwall, or a direct supremum estimate with a small coefficient, show the difference from the free solution is $o(1)$ uniformly. Its leading phase is $\sqrt{2/\pi}\cos(s-n\pi/2)$, proving (6).

Fix a finite set of offsets $k$, and write $E=E_N$, $t=x/\sqrt E$, $\theta(t)=\arccos t\in[0,\pi]$. On any fixed compact subset of $-1<t<1$, differentiation of $\int_0^x\sqrt{E-u^2}\,du$ with respect to $E$ gives $\tfrac12\arcsin(x/\sqrt E)$. Its second derivative is $O_\delta(E^{-1})$ there. Consequently, for fixed $k$,
$$
\Phi_{N+k}(\sqrt E\,t)
=\Phi_N(\sqrt E\,t)+k(\arcsin t-\pi/2)+O_\delta(E^{-1})
=\Phi_N(\sqrt E\,t)-k\theta(t)+O_\delta(E^{-1}),
\tag{8}
$$
and $p_{N+k}(\sqrt E\,t)^{-1/2}=E^{-1/4}(1-t^2)^{-1/4}(1+O_\delta(E^{-1}))$. Combining (6)–(8), for any fixed $k,l$ the product in scaled coordinates is
$$
\sqrt E\,h_{N+k}(\sqrt E\,t)h_{N+l}(\sqrt E\,t)
=
\frac{\cos((k-l)\theta(t))+
\cos(2\Phi_N(\sqrt E\,t)-(k+l)\theta(t))}
{\pi\sqrt{1-t^2}}+o(1)
\tag{9}
$$
uniformly on such compacts.

We also need control of all omitted regions, without presuming turning-point estimates. Taking $k=l$ in (9) and integrating over any fixed interior interval, the second oscillatory term tends to zero by integration by parts: the derivative in $t$ of $2\Phi_N(\sqrt E t)$ equals $2E\sqrt{1-t^2}$, has magnitude comparable to $E$ and its derivative is $O_\delta(E)$ on the compact interval. The leading mass is $\int dt/(\pi\sqrt{1-t^2})$. Thus for every fixed interior finite union of intervals $\Omega$,
$$
\int_{\{x/\sqrt E\in\Omega\}}|h_{N+k}(x)|^2\,dx
\longrightarrow \frac1\pi\int_\Omega \frac{dt}{\sqrt{1-t^2}} .
\tag{10}
$$
This uses only bulk behavior; the full Hermite mass is one and the arcsine density on $[-1,1]$ integrates to one. In particular masses outside the symmetric bulk annulus
$$
\Omega_\delta=\{t:\delta<|t|<1-\delta\},\quad0<\delta<1/2,
$$
have limsup tending to zero as $\delta\downarrow0$. Cauchy–Schwarz then bounds the absolute product integral of any pair of fixed offsets outside this annulus by the square root of the corresponding two small masses. For a bounded potential with norm at most $M$, the magnitude of its entire contribution from the omitted region is at most $M$ times that bound. This applies to every potential outside the annulus, even if it is unknown at the time its central block is chosen.

## 5. Adjacent reflection, odd parity, and the optimized first harmonic

Let $F$ be a real, bounded, even $2\pi$-periodic function with $F(\phi+\pi)=-F(\phi)$ and $\|F\|_\infty\le1$. We use either $F(\phi)=\operatorname{sgn}(\cos\phi)$, with zero at cosine zeros, or the smooth $F_\beta(\phi)=\tanh(\beta\cos\phi)$ for $\beta>0$. Put
$$
\mu_F=\frac1{2\pi}\int_0^{2\pi}F(\phi)\cos\phi\,d\phi>0 .
\tag{11}
$$
Its mean is zero and its sine first coefficient integral is zero. For the sign choice $\mu_F=2/\pi$ exactly; this maximizes (11) among functions of absolute value at most one by pointwise domination. For the smooth choices, dominated convergence gives $\mu_{F_\beta}\to2/\pi$ from below. Given $\gamma\in(0,1)$, prescribe the local potential
$$
V_N(x)=\frac{i\gamma}{\mu_F}F\big(2\Phi_N(x)-\theta(x/\sqrt E)\big)
\quad\text{on }x/\sqrt E\in\Omega_\delta .
\tag{12}
$$
This is the shifted fast phase: subtracting one angular coordinate rather than using the unshifted phase from [3] selects adjacent pairs instead of pairs about an integer index. The size is at most $\gamma/\mu_F$. Moreover $\Phi_N(-x)=-\Phi_N(x)-N\pi$ and $\theta(-t)=\pi-\theta(t)$. Consequently the argument of $F$ at $-x$ equals the negative of its argument at $x$ minus $(2N+1)\pi$, and evenness and antiperiodicity of $F$ give $V_N(-x)=-V_N(x)$. It is purely imaginary and odd on the symmetric annulus. The same holds on multiplying by any real even cutoff.

We justify the averaging including the discontinuous sign case. On a fixed compact interval in $-1<t<1$, the phase
$$
\Psi_N(t)=2\Phi_N(\sqrt E\,t)-\theta(t)
$$
has derivative $2E\sqrt{1-t^2}+(1-t^2)^{-1/2}$ comparable to $E$ and second derivative $O_\delta(E)$. For any fixed nonzero integer $r$, integration by parts shows $\int w(t)e^{ir\Psi_N(t)}dt\to0$ for a piecewise $C^1$ weight on finitely many compact subintervals (endpoints and derivative terms are $O(E^{-1})$ for each such fixed weight and $r$). Fourier polynomial approximation extends this to averaging any continuous periodic function of $\Psi_N$ against such weights, with limiting constant its mean times the weight integral. The sign function, its product with $\cos\phi$, and its product with $\sin\phi$ have finitely many jumps per period and are bounded. To extend averaging to them, sandwich the error of continuous approximation by a bounded continuous positive envelope supported in arbitrarily small angular neighborhoods of the jumps, and use the proved continuous averaging for this envelope against the absolute weight. The envelope's mean can be arbitrarily small. Equivalently, these are bounded periodic Riemann-integrable functions and their weighted averages follow from the continuous averaging result. This argument also applies to the smooth functions without the sandwich.

Multiplying (9) by (12), the term $\cos((k-l)\theta)$ vanishes under averaging by the zero mean of $F$. The other term is
$$
F(\Psi_N)\cos\big(\Psi_N+(1-k-l)\theta\big).
$$
Its two components have limits $\mu_F\cos((1-k-l)\theta)$ and zero from the sine part, by (11) and the averaging. Consequently, for fixed $\delta$ and fixed offsets,
$$
\int_{\{x/\sqrt E\in\Omega_\delta\}}
h_{N+k}(x)V_N(x)h_{N+l}(x)\,dx
\longrightarrow
\frac{i\gamma}{\pi}\int_{\Omega_\delta}
\frac{\cos((1-k-l)\theta(t))}{\sqrt{1-t^2}}\,dt .
\tag{13}
$$
The full angular integral, as $\delta\downarrow0$, is
$$
\frac{i\gamma}{\pi}\int_0^\pi \cos((1-k-l)\theta)\,d\theta
=i\gamma\,\mathbf1_{\{k+l=1\}},
\tag{14}
$$
by exact cosine orthogonality. Thus the selected matrix is $i\gamma J$ with the reflection (1), not a Toeplitz matrix. The factors in (11) and (13) are why the norm can be reduced to $\pi/2$ while selecting adjacent levels.

For the smooth construction multiply (12) by a smooth even cutoff $\chi_\delta(t)$ with $0\le\chi_\delta\le1$, compactly supported in $\Omega_\delta$, identically one on $\Omega_{2\delta}$ (take $\delta<1/4$). Then (13) holds with $\chi_\delta$ in the limiting integral, by the same averaging. As $\delta\downarrow0$ this integral tends to (14), with error bounded by the arcsine mass of the omitted part. In particular for any fixed $\gamma$ and finite window $|k|,|l|\le K$, any prescribed $\epsilon>0$ can be achieved as follows. First choose $\delta$ sufficiently small to make the angular integral and the omitted mass errors small, and then choose $N$ sufficiently large for all finitely many asymptotic comparisons in (9)–(13). If the eventual potential outside $\Omega_\delta$ has any values of modulus at most $M$, equation (10) bounds its contribution uniformly. With a cutoff, the same control applies to the cutoff block with its integral (13) and to all future potential outside its open annulus; no other block is superposed on that annulus. This gives
$$
|\langle h_{N+k},V h_{N+l}\rangle-i\gamma\mathbf1_{\{k+l=1\}}|<\epsilon
\quad (|k|,|l|\le K)
\tag{15}
$$
for all sufficiently large $N$ in the construction, with arbitrary bounded values off the designated annulus.

## 6. One potential, infinitely many large real simple eigenprojections

For the measurable example take the sign function and $M=\pi/2$ in the preceding arguments; for a prescribed larger smooth bound $M>\pi/2$, choose $\beta$ such that $1/\mu_{F_\beta}<M$ and use the smooth cutoff. In both cases choose $\gamma_j\uparrow1$ as in §2 to make the model projection norms exceed $L_j+2$. Apply §3 with $B_*=i\gamma_j J$ and both contours $\Gamma_{j,\pm}$, obtaining one finite window $K_j$ and entry tolerance $\epsilon_j$ that ensure the actual projectors have rank one and norm greater than $L_j+1$ whenever (15) holds. Their tolerances may shrink arbitrarily fast; the construction does not require a uniform lower bound.

Proceed inductively to construct the annuli and the potential. At stage $j$, first choose $\delta_j$ small enough for the finite-window target (15) with tolerance $\epsilon_j$, using the conclusions of §5. Next choose an integer $N_j>K_j$ sufficiently large for all corresponding uniform estimates and so that the inner radius $\delta_j\sqrt{E_{N_j}}$ is strictly larger than the outer radius of every previous annulus plus one, and also larger than $j$. This is possible since $\delta_j>0$ is fixed before choosing $N_j$. Require also $N_j>N_{j-1}+10$ for spectral separation. On the annulus
$$
A_j=\{x:\delta_j\sqrt{E_{N_j}}<|x|<(1-\delta_j)\sqrt{E_{N_j}}\}
$$
define $V$ by (12) with $\gamma_j,N_j$, or by its smooth cutoff version. The annuli are symmetric and pairwise disjoint and escape every compact set. Define $V=0$ elsewhere. This is one well-defined bounded multiplication potential, imaginary and odd. In the measurable case $\|V\|_\infty\le\pi/2$; in the smooth case the disjoint compactly supported smooth blocks and absence of finite accumulation give $V\in C^\infty$, with $\|V\|_\infty\le1/\mu_{F_\beta}<M$.

For each earlier stage its approximation (15) was established uniformly over **all** values of the potential of the allowed norm outside its own annulus. In particular adding all later annuli or previous blocks does not invalidate it. Thus the completed single potential has, at every $j$, physical shifted contour projections at $\Gamma_{j,\pm}$ of rank one and norm exceeding $L_j+1$. The actual operator has isolated algebraically simple eigenvalues in the two translated disjoint circles $E_{N_j}+\Gamma_{j,\pm}$. Their heights diverge to $+\infty$ in real part; the pair disks have radii and separation tending to zero.

They are in fact real. For the antiunitary $\mathcal C u(x)=\overline{u(-x)}$, the oscillator's domain is invariant, $H_0\mathcal C=\mathcal C H_0$, and imaginary oddness gives $\overline{V(-x)}=V(x)$, so $V\mathcal C=\mathcal C V$. Hence any eigenvalue has its conjugate also as an eigenvalue, including preservation of algebraic multiplicity (apply $\mathcal C$ to every equation of a Jordan chain). Each of our two disks is conjugation-invariant and contains precisely one algebraically simple eigenvalue; it must therefore be real. Their real ordering follows from the disjoint ordered disks, and all pairs are distinct across stages by the energy spacing. Only these particular real eigenvalues are claimed; other parts of the spectrum might be nonreal or defective. This proves the construction and spectral conclusions of Theorem 1.

## 7. Failure of any individual Schauder basis

Suppose a sequence of individual root vectors of $H$, ordered and normalized in any way, were a Schauder basis of the Hilbert space. Its partial-sum projections are uniformly bounded by the uniform boundedness principle, since each vector is the norm limit of its partial sums. Each single-coordinate projection is a difference of two partial-sum projections, hence uniformly bounded too.

Let $P$ be one of the diverging spectral projections of §6. Its range is a one-dimensional simple eigenline. It acts as identity on every root vector for that eigenvalue and vanishes on every root vector for every other eigenvalue: this follows either by the resolvent contour integral on each finite-dimensional invariant cyclic Jordan space or by the disjoint spectral projections. Completeness of the supposed basis implies at least one basis vector has the eigenvalue of $P$ (otherwise $P$ would vanish on the dense span), and since this line is one-dimensional linear independence permits exactly one. On every basis vector $P$ is therefore equal to the corresponding single-coordinate projection. Both operators are bounded and the span is dense, so equality holds on the whole space. Uniform boundedness of coordinate projections contradicts $\|P_{j,\pm}\|\to\infty$. This argument excludes any individual root-vector Schauder basis, not merely a boundedly invertible image of an orthonormal basis. It is independent of how eigenvectors might be normalized or ordered.

No contradiction is implied for bases with parentheses: grouping each near-collision pair may produce a bounded projection even though its individual projections are large. We do not assert a universal sharp norm threshold for multiplication potentials. The only optimality stated here concerns the elementary first harmonic maximization (11) used within this particular reflection profile. The true minimal obstruction norm may be lower.

## 8. Tensor extension to higher dimensions

For integer $d\ge2$, set $H_d=H_{0,d}+iW(x_1)$ where $H_{0,d}=-\Delta+|x|^2$ on its usual domain. Bounded perturbation again gives compact resolvent. The closed subspace
$$
\mathcal H_*=\{u(x_1)h_0(x_2)\cdots h_0(x_d):u\in L^2(\mathbb R)\}
$$
is reducing for $H_d$ and its adjoint, because the transverse oscillator ground-state projections commute with the full operator and domain. The restriction is unitarily equivalent to $H+(d-1)I$. Every real simple eigenvalue $\lambda_{j,\pm}$ of §6 therefore gives a real eigenvalue $\lambda_{j,\pm}+d-1$ of the full operator. It remains isolated (with finite algebraic multiplicity) because the full operator has compact resolvent. Choose any sufficiently small contour around it avoiding other full eigenvalues. The corresponding full resolvent restricts to the resolvent of the restriction, since the decomposition by the transverse spectral projection reduces the operator and the full resolvent. Thus its contour projection restricted to $\mathcal H_*$ is precisely the shifted one-dimensional individual projection. Even if the full eigenvalue has contributions from other transverse levels, its projection norm is at least that of this restriction. In particular the individual full spectral projections are unbounded. This contradicts the Riesz property of these individual spectral spaces in the precise sense of a single boundedly invertible similarity to a pairwise orthogonal projection family.

For clarity, one cannot infer the one-dimensional individual Schauder basis conclusion automatically in higher dimensions, since the full eigenvalues need not be simple. Suppose such a basis existed. Its uniformly bounded partial-sum projections need not by themselves imply uniform bounds on the sums of an arbitrary subset of coordinates. Here the reducing subspace makes the stronger conclusion possible only if one controls how many root vectors for each full eigenvalue appear in the basis, or their placement; we make no such general assumption. Thus the higher-dimensional assertion is restricted to the absence of the individual spectral-space Riesz property, and consequently to absence of a Riesz **basis** of individual root vectors (an unconditional basis would give a uniform bound on every finite-coordinate subset projection). It does not assert absence of all conditional Schauder bases in higher dimensions without additional multiplicity information. The one-dimensional Schauder conclusion above is exact.

## 9. Scope and attribution

Actual [3] gives precisely a norm-four bounded multiplication counterexample, rather than just an abstract perturbation. Its construction uses the same sparse annulus, Hermite product asymptotic, fast phase averaging, norm-resolvent finite-window mechanism, and paired defective reflection. We explicitly credit all of these ingredients. The shift by one angular frequency and the optimal bounded harmonic replace its reflection $k+l=0$ and norm-four cosine amplitude by $k+l=1$ and norm at most $\pi/2$, while forcing odd imaginary PT symmetry and real simple obstructing eigenvalues. The new construction also admits a smooth potential within any strictly larger bound. There is no claim to first answer Siegl's original question. Adduci and Mityagin's abstract norm-one bounded operator counterexample [4] is also an antecedent; it is not a bounded multiplication potential, as [3] already explains.

The high-dimensional transfer and distinction between individual spectral spaces and grouped blocks are made explicit. The current Mityagin–Siegl open statement [2, p. 3] is directly consulted; the bounded norm below one is an existing theorem. We do not infer anything about optimal universality for norms between one and $\pi/2$, or about general Landau perturbations, or about a grouped Riesz basis. The actual source and He full primary manuscript were read. Broad normalized own/registry/current source checks found He as the exact obstruction antecedent and no corresponding adjacent PT-symmetric norm-$\pi/2$ result. Independent cold reconstruction of the entire mathematical proof by two reviewers passed.

## References

[1] P. Siegl, Riesz basis for Schrödinger operator with complex potential, Problem 15.1, *AIM Workshop: Mathematical Aspects of Physics with Non-Self-Adjoint Operators*, June 2015, [actual problem list p. 6](https://aimath.org/pastworkshops/nonselfadjointproblems.pdf#page=6).

[2] B. Mityagin and P. Siegl, Riesz property in the case of multiple eigenvalues, [arXiv:2605.04659](https://arxiv.org/abs/2605.04659), especially p. 3 and (1.14)–(1.16), published [Letters in Mathematical Physics (2026), DOI:10.1007/s11005-026-02190-5](https://link.springer.com/article/10.1007/s11005-026-02190-5).

[3] Z. He, A bounded multiplication potential without an oscillator Riesz basis, [WRS-P000976-v1 actual manuscript](https://worldresearchstate.com/research/papers/WRS-P000976/v/1/paper.pdf), 2026. Theorem 1, Lemma 1, Sections 3–5 and Appendix A. Exact prior norm-four sparse-annulus obstruction; no first bounded counterexample claim here.

[4] J. Adduci and B. Mityagin, Eigensystem of an $L^2$-perturbed harmonic oscillator is an unconditional basis, [arXiv:0912.2722v2](https://arxiv.org/abs/0912.2722v2), DOI:10.2478/s11533-011-0139-3, Theorem 12 and §6.4 Proposition 16, as cited in [3, §1]. Abstract bounded operator nearly defective blocks (not the same bounded multiplication problem).
