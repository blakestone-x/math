# The missing spectral-instability threshold for weak intermediate triharmonic problems: exact 5/4 transition and second strange term

Blake Stone — 1 January 2027

## Abstract

Ferraresso's 2022 theorem on weak intermediate triharmonic problems with oscillating upper boundary leaves the range $1<\alpha\le3/2$ unresolved. We prove that a previously undetected critical exponent $5/4$ lies in this interval. Below it the limiting upper boundary has the Dirichlet form domain; above it and below $5/2$ the limiting upper boundary has the strong intermediate form domain. At $\alpha=5/4$ the limiting form has an additional positive quadratic energy of the second normal trace, with an exact Fourier coefficient given by the homogeneous $H^{5/2}$ distance of $b^2/2$ to the span of $b$ modulo constants. The lower bound uses oscillatory tests of the flat trace Taylor identity, with the critical one orthogonal to both the constant and linear profile. The recovery construction uses a shifted microscopic half-space layer rather than a pullback of the entire third-order field. We give a unified variational proof of all exponent regimes on the original cylinder, crediting Ferraresso's already proved regimes and first critical term. The compact resolvents and all ordered eigenvalues converge. No boundary regularity assertion about eigenfunctions of the limiting mixed problem is required.

## 1. Exact source problem and results

Let $d\ge1$ and $W\subset\mathbb R^d$ be a bounded smooth domain. Set $Y=(-1/2,1/2)^d$, and assume $b:\mathbb R^d\to(0,\infty)$ is a real $C^4$ periodic nonconstant function with period lattice $\mathbb Z^d$. Nonconstancy is essential, as a constant height perturbation does not oscillate. For $\alpha>0$, put

$$
 g_\epsilon(x)=\epsilon^\alpha b(x/\epsilon),\qquad
 \Omega_\epsilon=\{(x,z):x\in W,\ -1<z<g_\epsilon(x)\},\quad
 \Omega=W\times(-1,0).
 \tag{1}
$$

Write $\Gamma=W\times\{0\}$ for the upper flat boundary. Ferraresso [1, arXiv:2201.07636v1, (1.1),(1.2)] considers the eigenvalue problem induced by the positive quadratic form

$$
 \mathfrak a_\epsilon(u)
   =\int_{\Omega_\epsilon}(|D^3u|^2+|u|^2),\qquad
 \mathcal V_\epsilon=H^3(\Omega_\epsilon)\cap H_0^1(\Omega_\epsilon).
 \tag{2}
$$

The third derivative norm is the tensor Frobenius norm, namely the sum over all ordered triples of partial derivatives. The corresponding operator is $(-\Delta)^3+I$ with weak intermediate boundary conditions in the variational sense. This is the precise source form, including the same lower and lateral Dirichlet trace and no extra imposed normal traces at the oscillating roof.

Ferraresso's Theorem 1 proves spectral stability for $\alpha>5/2$, a first strange boundary term for $\alpha=5/2$, strong intermediate degeneration for $3/2<\alpha<5/2$, and Dirichlet degeneration for $\alpha\le1$ in arXiv v1. The published version also explicitly leaves $1<\alpha\le3/2$ untreated (see its discussion and Remark 2; there is a minor endpoint wording difference at $\alpha=1$ in the displayed published theorem). Remark 2 says the difficulty is the singular pullback extension preserving boundary constraints and that $\alpha=3/2$ is not expected to be a Dirichlet threshold. We prove the missing open interval has a new interior threshold $5/4$.

Define the spaces on the limiting domain

$$
 \begin{aligned}
 V_1&=H^3(\Omega)\cap H_0^1(\Omega),\\
 V_2&=\{u\in V_1:\partial_z u|_\Gamma=0\},\\
 V_3&=\{u\in V_2:\partial_z^2 u|_\Gamma=0\}.
 \end{aligned}
 \tag{3}
$$

The top boundary is respectively weak intermediate, strong intermediate, and Dirichlet in the form sense; the lateral and bottom conditions are unchanged. This agrees with the spaces appearing in [1, Theorem 1] since tangential traces of the vanishing top lower-order derivatives vanish automatically. We refer to these form domains rather than claiming that all natural boundary conditions hold classically at edges where the cylinder faces meet.

For a periodic real function $h$ write $h_k=\int_Y h(y)e^{-2\pi i k\cdot y}\,dy$ and

$$
 |h|_{5/2}^2=\sum_{k\in\mathbb Z^d\setminus\{0\}}
                 |2\pi k|^5|h_k|^2 .
 \tag{4}
$$

This seminorm ignores constants. Let

$$
 K_1=\frac{28}{15}|b|_{5/2}^2,\qquad
 K_2=\frac{28}{15}\min_{\beta\in\mathbb R}|b^2/2-\beta b|_{5/2}^2 .
 \tag{5}
$$

Both coefficients are finite and strictly positive. The first is immediate from nonconstancy. In the second, the minimum is the squared distance to a closed one-dimensional subspace in the quotient by constants, so a zero would mean $b(y)^2/2-\beta b(y)$ is constant on the connected torus. A continuous nonconstant function has an interval as its range, whereas a nonconstant quadratic polynomial cannot be constant on an interval. Thus the second distance is positive.

**Theorem 1 (complete spectral phase diagram).** The forms (2), regarded in a fixed containing $L^2$ space by zero extension, compactly Mosco-converge to the following forms:

$$
 \begin{array}{c|c|l}
 \alpha &\text{form domain}&\text{limiting quadratic form}\\ \hline
 \alpha>5/2 &V_1& \int_\Omega(|D^3u|^2+|u|^2)\\
 \alpha=5/2 &V_1& \int_\Omega(|D^3u|^2+|u|^2)+K_1\|\partial_z u|_\Gamma\|_{L^2(W)}^2\\
 5/4<\alpha<5/2&V_2&\int_\Omega(|D^3u|^2+|u|^2)\\
 \alpha=5/4&V_2&\int_\Omega(|D^3u|^2+|u|^2)+K_2\|\partial_z^2u|_\Gamma\|_{L^2(W)}^2\\
 0<\alpha<5/4&V_3&\int_\Omega(|D^3u|^2+|u|^2).
 \end{array}
 \tag{6}
$$

In particular the source open interval is completely resolved: for $1<\alpha<5/4$ it already has the strong Dirichlet degeneration; at $\alpha=5/4$ a second strange boundary term occurs; and for $5/4<\alpha\le3/2$ the strong intermediate regime persists. The coefficient $K_2$ is an exact positive number determined by the profile, not solely a sufficient bound. The first critical coefficient $K_1$ is the Fourier evaluation of the half-space cell variational coefficient already present in [1]; no first claim is made for that earlier critical regime or the other regimes proved there.

The zero-extended inverse operators converge in operator norm on a fixed containing $L^2$ space, and every fixed-index eigenvalue of (2) converges to the corresponding ordered eigenvalue of (6), counted with multiplicity.

The proof below is written for the exact cylinder (1) and does not assume a globally smooth boundary at its lateral edges, a shape diffeomorphism with uniformly bounded third derivatives, or a uniform extension from the oscillating domains. The compactness and recovery use only vertical Taylor estimates, fixed-domain horizontal trace estimates, and a localized oscillatory correction.

## 2. Uniform control and flat trace Taylor identity

Write $M=\|b\|_\infty$. Suppose $u_\epsilon\in\mathcal V_\epsilon$ has $\mathfrak a_\epsilon(u_\epsilon)\le C$. On the fixed cylinder $\Omega$, standard Sobolev norm equivalence gives

$$
 \|u_\epsilon|_\Omega\|_{H^3(\Omega)}
 \le C_\Omega(\|D^3u_\epsilon\|_{L^2(\Omega)}+\|u_\epsilon\|_{L^2(\Omega)})
 \le C'.
 \tag{7}
$$

For clarity this equivalence can be obtained on the product cylinder via bounded extensions in the horizontal and vertical factors separately and the ordinary derivative norm interpolation; it also follows from the compact Sobolev embedding and the standard lower-derivative estimate on a fixed Lipschitz cylinder with the cone property. The constants here concern only the fixed domain.

There is a simple uniform extension of this bound to the roof layer using vertical slices, not an extension operator. For any derivative $D^\gamma u_\epsilon$ of order two, for almost every $x$ its vertical one-dimensional Sobolev representative satisfies

$$
 \int_0^{g_\epsilon(x)}|D^\gamma u_\epsilon(x,z)|^2\,dz
 \le 2g_\epsilon(x)|D^\gamma u_\epsilon(x,0)|^2
       +g_\epsilon(x)^2\int_0^{g_\epsilon(x)}
                       |\partial_zD^\gamma u_\epsilon(x,z)|^2\,dz .
 \tag{8}
$$

By the trace theorem on the fixed cylinder, the flat trace at zero has bounded $L^2(W)$ norm. The vertical third derivative is controlled by the form. Hence the left side integrated in $x$ is $O(\epsilon^\alpha)$. Apply the same argument successively to order one and order zero derivatives, using the just bounded higher derivatives in the layer and the fixed flat traces. Thus the global $H^3(\Omega_\epsilon)$ norms remain bounded and, in particular,

$$
 \int_{\Omega_\epsilon\setminus\Omega}|u_\epsilon|^2=O(\epsilon^\alpha).
 \tag{9}
$$

These estimates are valid for every $\alpha>0$, even without a uniform bound on the roof slope.

Pass to a subsequence so that $u_\epsilon|_\Omega\rightharpoonup u$ in $H^3(\Omega)$ and strongly in $H^2(\Omega)$ and $L^2(\Omega)$. The fixed-cylinder compactness also gives strong $L^2$ convergence of the flat traces of derivatives of order at most two, for example by compactness into $H^{2+\delta}$ for any $1/2<\delta<1$ followed by the trace theorem. Write

$$
 a_\epsilon=u_\epsilon(\cdot,0),\quad
 d_\epsilon=\partial_z u_\epsilon(\cdot,0),\quad
 c_\epsilon=\partial_z^2u_\epsilon(\cdot,0).
$$

Uniformly these traces are bounded in $H^{5/2}(W),H^{3/2}(W),H^{1/2}(W)$ respectively, and converge strongly in $L^2(W)$ to the corresponding traces $a,d,c$ of $u$. We use the standard fixed-domain flat trace theorem on this cylinder; it follows in a particularly direct way by extending horizontally with a bounded Sobolev extension on $W$ and then applying the half-space trace theorem near $z=0$. This avoids any roof boundary trace constants depending on $\epsilon$.

For each fixed $\epsilon$ the domain is Lipschitz, with $C^4$ upper graph and fixed lateral faces. By its $H_0^1$ trace condition the vertical representative of $u_\epsilon$ at $z=g_\epsilon(x)$ equals zero for almost every $x$. One can verify the identification of the vertical endpoint and the surface trace by the usual local Lipschitz flattening for this fixed graph and approximation in $H^1$; we need no uniform bound on that flattening. Taylor's formula along the vertical segment gives exactly

$$
 a_\epsilon+\epsilon^\alpha b_\epsilon d_\epsilon
       +\tfrac12\epsilon^{2\alpha}b_\epsilon^2 c_\epsilon
       +r_\epsilon=0,\qquad b_\epsilon(x)=b(x/\epsilon),
 \tag{10}
$$

with

$$
 \|r_\epsilon\|_{L^2(W)}
 \le C\epsilon^{5\alpha/2}
       \|\partial_z^3u_\epsilon\|_{L^2(\Omega_\epsilon\setminus\Omega)}
 \le C'\epsilon^{5\alpha/2}.
 \tag{11}
$$

Indeed the integral remainder is $\int_0^g(g-z)^2\partial_z^3u_\epsilon(x,z)\,dz/2$ and Cauchy–Schwarz gives the $g^{5/2}$ factor.

Equation (10) first implies $a_\epsilon\to0$ in $L^2$, since the other traces are bounded and $\alpha>0$. Therefore $u$ has zero top trace. Its lower and lateral traces are zero by restriction to the fixed faces of $\Omega_\epsilon$ (on the lateral face segment $-1<z<0$), so $u\in V_1$. Together with (9) this establishes compactness of every bounded-energy sequence in the common zero-extended $L^2$ space.

## 3. Oscillatory testing and the two forced normal traces

We use the following elementary negative-Sobolev estimate. If $h\in L^2(Y)$ is periodic with mean zero, $\phi\in C_c^\infty(W)$ and $s\ge0$, then

$$
 \|\phi(x)h(x/\epsilon)\|_{H^{-s}(\mathbb R^d)}
 \le C_{\phi,s,d}\epsilon^s\|h\|_{L^2(Y)},\qquad0<\epsilon\le1.
 \tag{12}
$$

To prove it adopt the unitary Fourier transform on $\mathbb R^d$. For a finite Fourier sum of $h$, the transform is $\sum_{k\ne0}h_k\widehat\phi(\xi-2\pi k/\epsilon)$. Put $K=2\pi/\epsilon$. The elementary inequality $\langle\xi\rangle^{-s}\le C\langle Kk\rangle^{-s}\langle\xi-Kk\rangle^s$ gives, for $k\ne0$, an upper factor $C\epsilon^s$ times a rapidly decaying function of $\xi-Kk$. For a nonnegative rapidly decaying majorant $G$ of $\langle\cdot\rangle^s|\widehat\phi|$, the square of $\sum_{k\ne0}|h_k|G(\xi-Kk)$ is bounded by
$(\sum|h_k|^2G(\xi-Kk))(\sum G(\xi-Kk))$. The second factor is uniformly bounded in $\xi$ and $K\ge2\pi$ by separated-lattice summation. Integration proves (12) using Parseval for the Fourier coefficients. For general $h\in L^2(Y)$ pass by periodic Fourier approximation; scaled local $L^2$ convergence follows by covering the fixed support by $O(\epsilon^{-d})$ period cells. The same estimate therefore holds for arbitrary dimensions without assuming absolute summability of Fourier coefficients.

In particular, if $v_\epsilon$ is bounded in $H^s(W)$, pairing with $\phi h_\epsilon$ has magnitude $O(\epsilon^s)$. Use a fixed bounded Sobolev extension from $W$ to $\mathbb R^d$, since $\phi$ is compactly supported. All traces in (10) have the required bounds.

We also use periodic averaging: for fixed compactly supported $f\in L^1(\mathbb R^d)$ and continuous periodic $h$, $\int f(x)h(x/\epsilon)\,dx\to \langle h\rangle\int f$, by approximating $h$ by trigonometric polynomials and using the Riemann–Lebesgue lemma. Strong $L^2$ convergence of the traces and bounded periodic factors allow the same use with their products against $\phi$. More generally the cell averaging of integrable periodic energies in the recovery proof below follows by the same statement and $L^1$ approximation on the torus.

### 3.1. First normal trace vanishes below $5/2$

Choose a real trigonometric polynomial $\psi$ of zero mean with $\langle b\psi\rangle\ne0$. Such a polynomial exists by nonconstancy of $b$. Pair (10) with $\phi(x)\psi(x/\epsilon)$ and divide by $\epsilon^\alpha$. For $\alpha<5/2$, (12) makes the first term $O(\epsilon^{5/2-\alpha})\to0$. The third term is $O(\epsilon^\alpha)$ and the remainder after division is $O(\epsilon^{3\alpha/2})$. The second term converges to $\langle b\psi\rangle\int_W d(x)\phi(x)\,dx$ by strong trace convergence and averaging. Therefore $d=0$ in $L^2(W)$, since this holds for all compactly supported smooth $\phi$. Hence every bounded-energy limit is in $V_2$ when $\alpha<5/2$.

### 3.2. Second normal trace vanishes below $5/4$

Choose a real trigonometric polynomial $\psi$ satisfying

$$
 \langle\psi\rangle=0,\quad \langle b\psi\rangle=0,\quad
 \langle b^2\psi\rangle\ne0 .
 \tag{13}
$$

Such a choice exists: if $b^2$ lay in the linear span of $1,b$ in $L^2(Y)$, continuity and the connected nonconstant range of $b$ would give the impossible constant polynomial relation discussed after (5). Thus it has a nonzero component on the orthogonal complement of that span. Approximate this component by real trigonometric polynomials, and impose the two exact zero conditions by subtracting its mean and a suitable multiple of one fixed mean-zero trigonometric polynomial having nonzero pairing with $b$. These corrections tend to zero; the third pairing remains nonzero.

Now pair (10) with $\phi\psi_\epsilon$ and divide by $\epsilon^{2\alpha}$. The first term is $O(\epsilon^{5/2-2\alpha})$ by (12). In the second term $b\psi$ is mean-zero, so (12) with $s=3/2$ bounds it by $O(\epsilon^{3/2-\alpha})$. Both tend to zero for $\alpha<5/4$. The divided remainder is $O(\epsilon^{\alpha/2})$. The third term therefore gives $\langle b^2\psi\rangle\int_W c\phi=0$, so $c=0$. Together with the first trace conclusion this forces $u\in V_3$ for every $0<\alpha<5/4$.

This argument is the reason the second threshold occurs at $5/4$, rather than the lower range known in the earlier theorem. Orthogonality in (13) removes the potentially large unknown scaled first normal trace without any assumed rate of convergence of $d_\epsilon$ to zero. No third derivative of a wavy trace or two-scale domain extension is needed.

## 4. The half-space Fourier energy and critical lower bounds

### 4.1. Exact trace coefficient

For $r>0$ consider on $(-\infty,0)$ the one-dimensional energy

$$
 \mathcal E_r(v)=\int_{-\infty}^0\left(|v'''|^2+3r^2|v''|^2
                      +3r^4|v'|^2+r^6|v|^2\right)\,dz .
 \tag{14}
$$

The minimum for prescribed $v(0)=A$, with both other boundary derivatives free, is

$$
 \inf_{v(0)=A}\mathcal E_r(v)=\frac{28}{15}r^5|A|^2 .
 \tag{15}
$$

Scaling reduces to $r=1$. The minimizing decaying solution is

$$
 v_A(z)=A e^z(1-3z/5+2z^2/15).
 \tag{16}
$$

Indeed it satisfies $(\partial_z^2-1)^3v_A=0$, the given trace, and the natural conditions $v_A'''(0)=0$ and $-v_A''''(0)+3v_A''(0)=0$ obtained by integration by parts against variations of zero value at zero. Its derivatives at zero divided by $A$ are $1,2/5,1/15,0,1/5,2/3$ in orders zero through five. These verify the conditions. Integrating by parts against itself leaves the boundary term $[v_A'''''-3v_A'''+3v_A']\bar A$ (the other derivative pairings vanish by the natural conditions), which equals $(28/15)|A|^2$. Strict convexity of (14) and the vanishing mixed pairing with arbitrary zero-value variations prove minimization; the argument first for smooth variations and then by one-dimensional Sobolev density applies to the full energy space. Equivalently the finite integral of the explicit exponential polynomial evaluates to the same number.

Fourier transform tangentially on the half-space $\mathbb R^d\times(-\infty,0)$. The Frobenius third derivative energy of a mode with tangential frequency $\xi$ yields (14) with $r=|\xi|$: mixed derivatives have binomial multiplicities $1,3,3,1$. Integrating (15) gives for any $w\in H^3$ on this half-space

$$
 \int_{\mathbb R^d\times(-\infty,0)} |D^3w|^2
   \ge \frac{28}{15}\int_{\mathbb R^d}|\xi|^5
                                    |\widehat{w(\cdot,0)}(\xi)|^2\,d\xi.
 \tag{17}
$$

We use the inequality only for tangentially and vertically localized functions, so all traces and transforms are standard. The same coefficient for periodic tangential data of mean zero follows from the discrete Fourier sum. Formula (15) is the explicit Fourier evaluation of the first critical cell problem of Ferraresso [1, (2.10)] in this flat-tensor norm, and the same variational trace cost will give the new second threshold.

### 4.2. The oscillatory dual norm

For a real mean-zero trigonometric polynomial $\psi(y)=\sum_{k\ne0}\psi_k e^{2\pi i k\cdot y}$ define

$$
 J(\psi)=\sum_{k\ne0}|2\pi k|^{-5}|\psi_k|^2.
 \tag{18}
$$

For $\phi\in C_c^\infty(W)$, write $f_\epsilon(x)=\phi(x)\psi(x/\epsilon)$, extended on $\mathbb R^d$. The exact high-frequency dual asymptotic is

$$
 \epsilon^{-5}\int_{|\xi|\ge1}|\xi|^{-5}
                           |\widehat f_\epsilon(\xi)|^2\,d\xi
 \longrightarrow J(\psi)\|\phi\|_{L^2(W)}^2.
 \tag{19}
$$

Here the cutoff $|\xi|\ge1$ avoids the homogeneous negative norm singularity at zero in low dimensions. For each individual nonzero Fourier coefficient, change variable $\xi=2\pi k/\epsilon+\eta$. On this high-pass region the factor $\epsilon^{-5}|\xi|^{-5}$ is bounded by $C_k\langle\eta\rangle^5$, by the inequality $|2\pi k/\epsilon|\le|\xi|+|\eta|$ and $|\xi|\ge1$. It tends pointwise to $|2\pi k|^{-5}$. Dominated convergence and Plancherel give the diagonal terms. For distinct fixed $k,\ell$, the two shifted Fourier packets separate by a distance tending to infinity. The same square-integrable majorants in their respective shifted coordinates show their high-pass weighted cross terms tend to zero: restrict to a fixed ball about one center then the other factor tends to zero, with the tails uniformly small by Cauchy–Schwarz and rapid decay. There are only finitely many modes, so their sums give (19). On $|\xi|<1$, $\widehat f_\epsilon$ is $O(\epsilon^M)$ uniformly for every fixed power $M$, since all centers escape and $\phi$ is smooth compactly supported.

### 4.3. Extracting all additional boundary energy

Let $u_\epsilon$ be a bounded-energy sequence with limit $u$ as in §2. Define its third-order excess on $\Omega$ by

$$
 \mathcal D=\liminf_{\epsilon\to0}
       \|D^3(u_\epsilon|_\Omega-u)\|_{L^2(\Omega)}^2 .
 \tag{20}
$$

Pass along a subsequence realizing this liminf when needed. Weak $H^3$ convergence gives the usual squared-norm decomposition on $\Omega$; the layer energy outside $\Omega$ is nonnegative and the zero-order terms converge strongly by (9). Thus the liminf form energy is at least $\mathfrak a_0(u)+\mathcal D$, where $\mathfrak a_0$ is the bulk integral in (6).

For any $\phi\in C_c^\infty(W)$ choose a horizontal cutoff $\chi_0$ in $W$, equal to one on its support and bounded by one, and a vertical cutoff equal to one near zero, zero near the bottom, also bounded by one. Multiply $u_\epsilon|_\Omega-u$ by their product and extend by zero outside $W$ and below the bottom into the full half-space, calling the result $w_\epsilon$. Its trace at zero is $\chi_0 a_\epsilon$ since the limit $u$ has top trace zero. Strong $H^2(\Omega)$ convergence of the difference controls all derivative-cutoff terms of order less than three. Consequently

$$
 \liminf \|D^3w_\epsilon\|_2^2\le\mathcal D .
 \tag{21}
$$

More precisely along the subsequence in (20) the limsup is at most $\mathcal D$, because the main term is the weighted third derivative difference with cutoff modulus at most one and the rest is $o(1)$ in $L^2$. This suffices for all the following estimates on that subsequence.

By (17), (19), and Fourier Cauchy–Schwarz on $|\xi|\ge1$, for every such real $\phi,\psi$,

$$
 \limsup_{\epsilon\to0}
 \left|\epsilon^{-5/2}\int_W a_\epsilon(x)\phi(x)\psi(x/\epsilon)\,dx\right|^2
 \le \frac{15}{28}\mathcal D\,
              J(\psi)\|\phi\|_{L^2(W)}^2 .
 \tag{22}
$$

Indeed the pairing equals that with the trace of $w_\epsilon$ because the horizontal cutoff is one on the support of $\phi$. The high-pass part is bounded by the product of the trace energy from (17) and the dual factor (19). The low-frequency part vanishes after multiplication by $\epsilon^{-5/2}$ by the rapid-decay bound in §4.2 and bounded $L^2$ trace of $w_\epsilon$. This argument captures the excess over the weak bulk limit rather than double counting the energy of $u$.

At $\alpha=5/2$, divide (10) paired with $\phi\psi_\epsilon$ by $\epsilon^{5/2}$. All higher-order terms vanish by (11) and bounded traces, and the first-normal factor converges by averaging. Thus

$$
 \epsilon^{-5/2}\int a_\epsilon\phi\psi_\epsilon
     \longrightarrow -\langle b\psi\rangle\int_W d\phi .
 \tag{23}
$$

Put this into (22), take the supremum first over nonzero test $\phi$ (dense in $L^2(W)$) and then over mean-zero real trigonometric $\psi$. Fourier Hilbert-space duality gives
$\sup_\psi|\langle b\psi\rangle|^2/J(\psi)=|b|_{5/2}^2$.
Hence $\mathcal D\ge K_1\|d\|_2^2$. This rediscovers the already known first critical penalty with the explicit coefficient (5).

At $\alpha=5/4$, §3.1 already gives $u\in V_2$. Choose mean-zero real trigonometric $\psi$ with the additional exact condition $\langle b\psi\rangle=0$. Pair (10) and divide by $\epsilon^{5/2}=\epsilon^{2\alpha}$. The scaled first-normal term is bounded by $O(\epsilon^{3/2-\alpha})=O(\epsilon^{1/4})$ using (12), since $b\psi$ has zero mean; the scaled remainder vanishes by (11). The second-normal term converges by averaging. Thus

$$
 \epsilon^{-5/2}\int a_\epsilon\phi\psi_\epsilon
       \longrightarrow-\langle (b^2/2)\psi\rangle\int_W c\phi .
 \tag{24}
$$

By (22) and taking the supremum over $\phi$,

$$
 \mathcal D\ge\frac{28}{15}\|c\|_2^2
     \sup_{\substack{\psi\ \mathrm{real\ trigonometric},\
                      \langle\psi\rangle=0,\ \langle b\psi\rangle=0\\
                      \psi\not\equiv0}}
           \frac{|\langle (b^2/2)\psi\rangle|^2}{J(\psi)}
   =K_2\|c\|_2^2 .
 \tag{25}
$$

For the equality, use the real Hilbert space of periodic $H^{5/2}$ functions modulo constants with norm (4). Its continuous dual is the corresponding mean-zero homogeneous negative Sobolev space with squared norm (18). The supremum of the pairing with $b^2/2$ over unit dual vectors annihilating $b$ is the norm of the orthogonal projection onto the complement of the span of $b$, exactly the distance in (5). Mean-zero real trigonometric polynomials satisfying the additional annihilation are dense in that dual hyperplane: truncate Fourier modes and correct the residual pairing with $b$ by a multiple of a fixed mean-zero trigonometric polynomial with nonzero pairing with $b$, as in (13). The correction tends to zero by dual continuity. This verifies the equality including the class of tests actually used in (24).

This lower bound already identifies the correct optimized cell profile: the second-order shape $b^2/2$ is penalized only modulo the allowable slow first-normal correction proportional to $b$, not as the unprojected boundary trace.

For the other exponent ranges §3 gives the appropriate limiting constraint, and weak lower semicontinuity of the bulk energy supplies the corresponding liminf in (6). It remains to prove recovery, in particular matching (25).

## 5. Smooth test density on the fixed cylinder

For the recovery construction it suffices to use finite sums of separated smooth horizontal and vertical functions satisfying the limiting trace conditions; we justify their density in all form spaces (3).

For $j=1,2,3$ let

$$
 Z_j=\{f\in H^3(-1,0):
           f(-1)=0,\ f^{(k)}(0)=0\ (0\le k\le j-1)\}.
$$

On $L^2(-1,0)$ take the positive closed form with domain $Z_j$ and norm $\int(|f'''|^2+|f|^2)$. This is equivalent to the $H^3$ norm and dense in $L^2$, and its inverse is compact. Its spectral projections onto the first $M$ eigenfunctions converge strongly both in $L^2$ and in the form norm on $Z_j$, and are uniformly bounded there. Its eigenfunctions are smooth up to the interval endpoints: testing in the interior gives the constant-coefficient sixth-order ODE $-f^{(6)}+f=\lambda f$ in distributions, whose solutions on the interval extend smoothly to the closed finite interval by elementary constant-coefficient ODE theory. They satisfy the prescribed trace conditions by form membership. No natural condition on their other endpoint derivatives is needed.

For $u\in V_j$, almost every vertical slice lies in $Z_j$, with its $L^2(W;H^3(-1,0))$ norm finite. Apply the vertical spectral projections slice by slice. They converge to $u$ both in this norm and in $H^3(W;L^2(-1,0))$: for the latter use their $L^2$ contraction and apply to each horizontal weak derivative of order at most three, which commutes with a bounded operator acting only in the vertical variable. The two pure-direction third-order norms together control the mixed $H^3$ norm on the product cylinder: extend horizontally in $W$ and vertically in the interval with bounded Sobolev extension operators acting separately in each factor (the usual scalar extension also applies to Hilbert-valued functions, or by finite orthogonal component approximation). In the resulting full Euclidean space the Fourier inequality
$(1+|\xi|^2+|\eta|^2)^3\le C[(1+|\xi|^2)^3+(1+|\eta|^2)^3]$
controls all mixed derivatives. Restriction gives the desired norm equivalence on the product. Consequently the vertical projections converge in the full $H^3(\Omega)$ norm.

Each finite vertical projection is a finite sum $u_M(x,z)=\sum_{\ell=1}^M f_\ell(x)\varphi_\ell(z)$ with $f_\ell\in H^3(W)$ and zero horizontal boundary trace, since the original lateral trace of $u$ is zero and taking a vertical $L^2$ coefficient commutes with the fixed horizontal trace. This can be checked first on smooth functions and then by the horizontal $H^3$ trace theorem and density; the lateral trace is zero as an $L^2$-valued function. In a smooth bounded $W$, smooth functions on $\bar W$ with zero boundary value are dense in $H^3(W)\cap H_0^1(W)$: approximate by smooth functions in $H^3$, then subtract a bounded smooth-preserving right inverse of their value trace in $H^{5/2}(\partial W)$, which tends to zero. This is the usual Sobolev trace extension on a smooth boundary, with no constraints on higher normal traces. Applying this to the finitely many coefficients yields the required separated smooth approximants.

These approximants extend smoothly across the top by extending their vertical factors to a fixed thin upper slab, and have lateral trace zero throughout that extension. Their lower and desired top constraints remain exact on $\Omega$. Since the limiting forms (6) and their trace penalties are continuous in $H^3(\Omega)$, proving recovery for these smooth finite sums and taking a diagonal sequence suffices.

## 6. Recovery sequences: noncritical exponents

Fix a separated smooth test $u$ in the appropriate $V_j$ and write $\widetilde u$ for its smooth extension to a thin slab above zero, retaining the lateral zero value. For $j=1,2$, its boundary value at the graph satisfies

$$
 |\partial_x^\gamma \widetilde u(x,g_\epsilon(x))|
       \le C_u\epsilon^{j\alpha-|\gamma|},\qquad |\gamma|\le3.
 \tag{26}
$$

This follows by factoring the vertical Taylor expansion as $z^j a(x,z)$ with a smooth $a$, using the prescribed first $j$ vertical vanishing traces of $u$, and applying the chain rule and $|\partial^\ell g_\epsilon|\le C\epsilon^{\alpha-\ell}$ up to order three. The estimate is uniform on $\bar W$; constants may depend on the fixed smooth test and $b$. These boundary values vanish on $\partial W$, since the extension does.

Take a smooth cutoff $\chi$ on the negative half-line equal to one at zero and zero for arguments $\le-1$. For any such boundary function $r(x)$, its lift to a roof strip of thickness $\epsilon$ is

$$
 \mathcal C_\epsilon r(x,z)
 =\chi((z-g_\epsilon(x))/\epsilon)r(x).
 \tag{27}
$$

When $\alpha>1$, the derivatives of its cutoff factor through order three have bounds $C\epsilon^{-|\gamma|}$, including mixed vertical derivatives: in rescaled coordinates derivatives of the roof shift $g_\epsilon/\epsilon$ carry the factor $\epsilon^{\alpha-1}$; the chain rule gives the stated bound. Thus if $|\partial_x^\gamma r|\le C\epsilon^{p-|\gamma|}$ for $|\gamma|\le3$, then, by strip thickness $\epsilon$,

$$
 \|\mathcal C_\epsilon r\|_{H^3(\Omega_\epsilon)}
        \le C'\epsilon^{p-5/2}.
 \tag{28}
$$

The lift has top value exactly $r$, lateral value zero if $r$ has lateral value zero, and vanishes at the bottom for small $\epsilon$.

For $\alpha>5/2$, with $j=1$ and $u\in V_1$, set $u_\epsilon=\widetilde u-\mathcal C_\epsilon[\widetilde u(\cdot,g_\epsilon)]$. It belongs to $H^3(\Omega_\epsilon)\cap H_0^1(\Omega_\epsilon)$, since its roof trace is zero and its lower/lateral traces are unchanged. Equations (26),(28) give correction norm $O(\epsilon^{\alpha-5/2})\to0$. The extension has the same limiting bulk energy, because its added layer volume vanishes and its derivatives are smooth and bounded. This is recovery in the stable regime.

For $5/4<\alpha<5/2$, use $j=2$, $u\in V_2$ and exactly the same construction. The correction norm is $O(\epsilon^{2\alpha-5/2})\to0$. This includes the previously missing interval $5/4<\alpha\le3/2$, including its endpoint $3/2$, and does not require balancing singular derivatives of a whole-domain pullback.

If $0<\alpha<5/4$ and $u\in V_3$, extend $u$ by zero above $z=0$. Since its value and first two vertical traces vanish on the open flat top, this extension belongs to $H^3$ across the flat interface: the jumps of all derivatives of order below three vanish, including tangential derivatives of the zero lower-order traces. This is the standard Sobolev gluing property for a flat interface, also immediate for the dense smooth tests. It has the prescribed lower/lateral/top zero values, since $g_\epsilon>0$, hence is in $\mathcal V_\epsilon$. Its form energy is exactly the bulk energy. This proves recovery for the new Dirichlet range $1<\alpha<5/4$ as well as the already established stronger oscillation cases.

Together with the liminf argument these constructions prove every noncritical regime in (6).

## 7. Recovery for both critical exponents: optimized cell value

We prove matching recovery at $\alpha=j^{-1}(5/2)$ for $j=1,2$. Write the top free trace $c(x)=\partial_z^j u(x,0)$ of a fixed smooth $u\in V_j$. (For $j=1$ this is the first normal trace; for $j=2$ it is the second.) In all cases $c$ vanishes on the lateral boundary $\partial W$, by differentiating the smooth lateral zero values in $z$.

For $j=1$ put $\bar h=\langle b\rangle$ and $h(y)=b(y)-\bar h$. For $j=2$ let $\beta$ minimize the seminorm in (5), put $\bar h=\langle b^2/2-\beta b\rangle$, and $h(y)=b(y)^2/2-\beta b(y)-\bar h$. Thus $h$ is real, mean-zero, periodic $C^4$, and $\frac{28}{15}|h|_{5/2}^2=K_j$ in either notation.

Choose a fixed smooth vertical cutoff $\chi_1(z)$ equal to one near zero, zero near the bottom. Modify the smooth base extension by small slow polynomial corrections:

$$
 U_\epsilon(x,z)=
 \begin{cases}
 \widetilde u(x,z)-\epsilon^{5/2}c(x)\bar h\,\chi_1(z),& j=1,\\
 \widetilde u(x,z)-c(x)\chi_1(z)
        [\,\epsilon^\alpha\beta z+\epsilon^{5/2}\bar h\,],& j=2 .
 \end{cases}
 \tag{29}
$$

In either case these corrections converge to zero in $H^3$ on a fixed larger cylinder and preserve the lateral and bottom zero traces. Taylor at the roof and $\epsilon^{j\alpha}=\epsilon^{5/2}$ give

$$
 U_\epsilon(x,g_\epsilon(x))
        =\epsilon^{5/2}c(x)h(x/\epsilon)+r_\epsilon(x),
 \qquad
 |\partial_x^\gamma r_\epsilon|\le C\epsilon^{(j+1)\alpha-|\gamma|}
 \quad (|\gamma|\le3).
 \tag{30}
$$

Here the cutoff is one at the roof for small $\epsilon$. For $j=2$, the slow linear correction is exactly what replaces the quadratic trace datum $b^2/2$ by its optimal distance from the span of $b$. This correction is small in the macroscopic $H^3$ norm, although taking its value at the oscillating roof changes the critical microscopic boundary datum. Formula (30) is the recovery counterpart of the annihilation condition $\langle b\psi\rangle=0$ in (24). The derivatives of $r_\epsilon$ are controlled as in (26) after factoring the Taylor remainder, for the fixed smooth test; it vanishes on the side by the same lateral trace property.

Let $V(y,\zeta)$ for $\zeta\le0$ be the periodic half-space minimizer of Frobenius third-derivative energy with boundary trace $h$, without a mean mode:

$$
 V(y,\zeta)=\sum_{k\ne0}h_k e^{2\pi i k\cdot y}e^{r_k\zeta}
          \left(1-\frac35 r_k\zeta+\frac{2}{15}(r_k\zeta)^2\right),
 \quad r_k=|2\pi k| .
 \tag{31}
$$

By (15), Parseval and the positive smallest frequency, this belongs to $H^3(Y\times(-\infty,0))$ with periodic tangential variables; its lower derivatives and its $L^2$ norm are finite as well. Its top trace is $h$, and

$$
 \int_{Y\times(-\infty,0)}|D^3V|^2
            =\frac{28}{15}|h|_{5/2}^2=K_j.
 \tag{32}
$$

The Fourier series is understood in that Sobolev space, so no pointwise convergence of all third derivatives is needed, even in high dimensions.

Now form the shifted microscopic correction

$$
 v_\epsilon(x,z)=\epsilon^{5/2}c(x)\chi_1(z)
      V\left(\frac{x}{\epsilon},
             \frac{z-g_\epsilon(x)}{\epsilon}\right)
           \quad ((x,z)\in\Omega_\epsilon).
 \tag{33}
$$

The shifted vertical argument is never positive, so no extension of $V$ past its top is needed. At the actual wavy roof its trace equals $\epsilon^{5/2}c(x)h(x/\epsilon)$ by (31). It preserves zero side and bottom values because of $c$ and the cutoff. For a fixed $\epsilon$ the interior composition is a smooth-coordinate change in its arguments with bounded derivatives on bounded regions; the Sobolev chain rule through third order follows by approximation of periodic $H^3$ functions by smooth ones (or local Sobolev composition on the one-to-one shifted coordinates). The estimates below are uniform and also justify this construction directly by such approximation.

We verify its energy precisely. In the rescaled variables $(y,\zeta)=(x/\epsilon,z/\epsilon-\epsilon^{\alpha-1}b(x/\epsilon))$, the derivatives of the shift through order three are bounded by $C\epsilon^{\alpha-1}$ and tend to zero because both critical exponents exceed one. For any physical derivative of total order three, the term in which all differentiations hit $V$ and the shift is not differentiated is the corresponding unshifted third partial derivative multiplied by $\epsilon^{-1/2}c\chi_1$, evaluated at $(y,\zeta)$. Every shift-differentiation term is bounded by $C\epsilon^{-1/2}\epsilon^{\alpha-1}$ times a sum of derivatives of $V$ of orders at most three, with the same bounded slow factors. Terms in which a derivative hits a slow factor carry at least an additional $\epsilon$ relative to $\epsilon^{-1/2}$. Change variable in the vertical integral for each $x$: $dz=\epsilon\,d\zeta$, upper endpoint zero, lower endpoint $(-1-g_\epsilon)/\epsilon$. Since $V$ and all its derivatives of order at most three are square integrable over the periodic half-space, the $L^2$ energies of all these error terms tend to zero. In the tangential integral one uses the simple estimate that the integral of a nonnegative periodic integrable function over bounded $W$ scaled by $1/\epsilon$ is bounded, after rescaling back, by a fixed constant times its cell integral (cover $W$ by $O(\epsilon^{-d})$ cells, including partial cells).

For the main term, for each fixed $\zeta<0$ the cutoff $\chi_1(g_\epsilon(x)+\epsilon\zeta)$ tends uniformly in $x$ to one, and the lower endpoint of integration tends uniformly to $-\infty$. Tangential periodic $L^1$ averaging with the weight $|c(x)|^2$ and dominated convergence in $\zeta$, using the same cell bound, give

$$
 \int_{\Omega_\epsilon}|D^3v_\epsilon|^2
 \longrightarrow
 \|c\|_{L^2(W)}^2\int_{Y\times(-\infty,0)}|D^3V|^2
       =K_j\|c\|_2^2 .
 \tag{34}
$$

This argument with derivatives of order $k\le2$ has scale $\epsilon^{5/2-k}$, whose squared integral gains another factor $\epsilon$, hence those derivative norms tend to zero. The third derivative energy concentrates arbitrarily close to the top: for any fixed $a>0$, on $z<-a$ the rescaled vertical argument is below $-a/\epsilon$, and the square-integrable tail of all microscopic derivatives tends to zero by the same estimates. Thus its third derivatives, extended by zero for considering integrals, converge weakly to zero in the common ambient $L^2$ space; use their uniform bound and the fact that a test vector has arbitrarily small $L^2$ norm near the top layer. In particular their pairing with the smooth base derivatives tends to zero. The argument is independent of rates of exponential decay of the cell function, although (31) has such decay.

Finally set

$$
 u_\epsilon=U_\epsilon-v_\epsilon-\mathcal C_\epsilon r_\epsilon.
 \tag{35}
$$

By (30),(33),(27), all three terms cancel the roof trace exactly; lateral and lower traces are zero. Thus $u_\epsilon\in\mathcal V_\epsilon$. The final residual correction has vanishing $H^3$ norm by (28),(30), since $(j+1)\alpha-5/2=\alpha>0$. All lower-order terms and slow corrections converge as described. In (35) the cross term between the smooth extension and the third derivatives of $v_\epsilon$ tends to zero, and the third-derivative energy from $v_\epsilon$ is precisely (34). The base extension has the limiting bulk energy, since the added layer shrinks and it is smooth. Therefore

$$
 \lim_{\epsilon\to0}\mathfrak a_\epsilon(u_\epsilon)
  =\int_\Omega(|D^3u|^2+|u|^2)+K_j\|\partial_z^j u|_\Gamma\|_2^2 .
 \tag{36}
$$

The zero extensions converge in $L^2$ by the lower-order correction estimates and the negligible added-layer volume. This gives the matching critical recovery for smooth dense tests. Section 5 and a standard diagonal choice extend it to every $u$ in the corresponding $V_j$: choose approximants converging in the $H^3$ norm (hence in the trace penalty as well), and for each choose $\epsilon$ small enough for (35),(36) with its own fixed constants, letting the approximation index tend slowly to infinity. There is no need for a uniform smooth-test derivative bound.

Equations (25) and (36) prove the equality of the lower and upper critical second-order surface energy, including the linear profile optimization in (5). Similarly (23) and (36) reproduce the first critical formula. All cases of (6) now follow.

## 8. Compact resolvents and eigenvalues

We spell out the spectral conclusion on varying domains. Embed every $L^2(\Omega_\epsilon)$ and $L^2(\Omega)$ by zero extension into $L^2(U)$ with $U=W\times(-1,M+1)$. A form value is $+\infty$ outside the zero-extension image of its form domain. Its quadratic minimization for a forcing $f\in L^2(U)$ is equivalent to solving the original form equation on its domain with the restricted forcing. Let $R_\epsilon$ be this inverse followed by zero extension to $U$. It is bounded, self-adjoint and positive on $L^2(U)$, with operator norm at most one, since the form contains the squared $L^2$ norm. It is compact for fixed $\epsilon$, as the graph domain is bounded and Lipschitz for that fixed $\epsilon$; the form controls $H^3$ and the embedding into $L^2$ is compact. The limit forms in (6) are also closed and densely defined on $L^2(\Omega)$ because their trace restrictions are closed in $H^3$, their energy controls that norm, and the trace penalty is continuous there. They all contain $C_c^\infty(\Omega)$.

If $f_\epsilon$ is bounded and converges weakly to $f$ in the common $L^2(U)$, the unique minimizers $R_\epsilon f_\epsilon$ of $\mathfrak a_\epsilon(v)-2\operatorname{Re}\langle f_\epsilon,v\rangle$ have uniformly bounded energy by coercivity and the Euler–Lagrange identity. Sections 2–3 give strong $L^2(U)$ subsequential compactness (including the vanishing roof mass) and the correct limiting domain. The bulk and critical liminf inequalities and recovery of each limiting competitor give that every such subsequential limit minimizes the corresponding limit functional with forcing $f$. Pairings of weak forcing with strong vectors converge, so the usual minimization comparison applies directly. Strict positivity of the limit quadratic form makes that minimizer unique, namely $Rf$, where $R$ is its zero-extended inverse. Therefore $R_\epsilon f_\epsilon\to Rf$ strongly for every bounded weakly convergent forcing sequence. This is compact variational resolvent convergence, and implies operator norm convergence on the common space: otherwise choose unit vectors $f_\epsilon$ witnessing a fixed positive norm difference, extract a weakly convergent subsequence, use the just proved strong limit for $R_\epsilon f_\epsilon$ and compactness of $R$ for $Rf_\epsilon$, obtaining a contradiction.

The compact positive operators $R_\epsilon$ and $R$ have the nonzero eigenvalues of the original inverses, with the artificial zero spectrum from the containing space irrelevant to any fixed positive ordered eigenvalue. By the minmax bound for compact self-adjoint operators, their fixed-index positive eigenvalues converge under operator norm convergence. Taking reciprocals yields the claimed convergence of all fixed-index eigenvalues of the original positive form operators. This proves Theorem 1 in the spectral sense of the source, in addition to the precise limiting energy and form domains.

## References and scope

[1] F. Ferraresso, On the spectral instability for weak intermediate triharmonic problems, Mathematical Methods in the Applied Sciences 45 (2022), 5864–5891, DOI:10.1002/mma.8144, arXiv:2201.07636v1, https://arxiv.org/abs/2201.07636. Direct source (1.1),(1.2), Theorem 1 and Remark 2 leave the intermediate exponent interval unresolved. The published author version is indexed at https://orca.cardiff.ac.uk/id/eprint/148122/1/triharmonic%20weak%20v3.pdf (Theorem 1 and Remark 2). The known stable, first-critical, upper strong-intermediate and already treated Dirichlet regimes are all prior. The new threshold $5/4$, full remaining phase interval, and optimized second strange coefficient are the contributions. The first critical cell coefficient is evaluated by the explicit Fourier calculation in §4.1, not claimed as a new first boundary-homogenization result.

[2] J. M. Arrieta, F. Ferraresso, P. D. Lamberti, Boundary homogenization for a triharmonic intermediate problem, Mathematical Methods in the Applied Sciences 41 (2018), 979–985, arXiv:1606.02961, https://arxiv.org/abs/1606.02961. This prior work on the strong intermediate problem establishes its own critical first derivative-type homogenization and is credited by [1]; it differs from the weak-intermediate form whose second normal trace is analyzed at the new exponent here.

[3] J. M. Arrieta and P. D. Lamberti, Higher order elliptic operators on variable domains. Stability results and boundary oscillations for intermediate problems, Journal of Differential Equations 263 (2017), 4222–4266. The broader variable-domain form and boundary-oscillation theory is prior. The present direct fixed-cylinder trace method supplies the missing weak triharmonic interval without using an unverified higher-order global pullback.

Our result is a theorem for the stated positive periodic roof, bounded smooth $W$, tensor Frobenius third derivative energy, and exactly the weak intermediate form domain of [1]. We make no claim for arbitrary signed or vanishing-period profiles outside that geometry, arbitrary curved domains without local flattening analysis, or general mixed high-order operators other than the specified form.


## Exact diagnostic and independent audits

The trace Taylor identities, exact critical dual/recovery matching, smooth separated density and compact resolvent theorem were independently reconstructed in two mathematical reviews. The current source check found the original 2022 weak-triharmonic paper and explicitly credited earlier strong-intermediate work, but no matching missing 5/4 threshold result. The exact symbolic diagnostic `FerraressoTriharmonicCellDiagnostic-20270101.py` verifies (15), its two free-trace natural conditions, and the profile example $b(y)=2+\cos(2\pi y)$, for which the minimizing coefficient is $\beta=2$, $K_1=448\pi^5/15$ and $K_2=896\pi^5/15$. Its output is `FerraressoTriharmonicCellDiagnostic-20270101.txt`. The diagnostic is not needed in the proof. Source SHA-256 `40cb1f1ea1b109eece97799bb27ba9f93081bdba5dde5f511adb23dc24b1af04`, output SHA-256 `c5c1270b52ad69767c1a95c0ce8e285db42d0649f3b3692eae775e30bfafc336`.
