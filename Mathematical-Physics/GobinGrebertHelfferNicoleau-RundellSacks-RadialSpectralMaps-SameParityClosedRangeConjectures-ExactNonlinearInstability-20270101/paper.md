# Same-parity radial Schrödinger spectral maps have nonclosed range and nonlinear instability

## Abstract

Gobin, Grébert, Helffer and Nicoleau establish injectivity of the linearized two-angular-momentum radial Schrödinger spectral map for $(0,2)$ and conjecture that it is an isomorphism. We prove that its range is not closed for the original spectral target norm. The obstruction applies to any finite collection of angular momenta of the same parity: restrict perturbations to a compact interior interval symmetric about the midpoint. All leading high-frequency squared modes have the same cosine parity, and an infinite-dimensional subspace annihilates them, leaving a Hilbert–Schmidt residual. This adapts the separately established December 2026 AKNS obstruction [6] to the scalar Schrödinger operator. We also prove a nonlinear scalar obstruction: in any arbitrarily small $L^2$ neighborhood of zero, a sequence of real bounded compact-interior potentials of fixed nonzero $L^2$ norm has entire same-parity renormalized spectral data converging in the original spectral norm to the zero-potential data. Thus no continuous inverse in these norms can exist on a neighborhood, even if set-theoretic uniqueness holds. We do not disprove the underlying Rundell–Sacks uniqueness conjecture.

## 1. Background and exact statements

For $\ell$ a nonnegative integer let $H_\ell(q)$ be the radial Dirichlet operator
$$
H_\ell(q)=-\partial_x^2+\ell(\ell+1)/x^2+q(x),\quad 0<x<1,
$$
with regular origin condition and Dirichlet condition at one, for real $q\in L^2(0,1)$. Let $\lambda_{\ell,n}(q)$ be its increasing simple Dirichlet eigenvalues, $n\ge1$. The free normalized eigenfunctions are
$$
g_{\ell,n}(x)=\frac{j_\ell(k_{\ell,n}x)}
{\|j_\ell(k_{\ell,n}\,\cdot)\|_{L^2(0,1)}},\quad
j_\ell(z)=\sqrt{\pi z/2}\,J_{\ell+1/2}(z),
$$
where $k_{\ell,n}$ is the $n$th positive zero of $J_{\ell+1/2}$, and $\lambda_{\ell,n}(0)=k_{\ell,n}^2$. This convention for $j_\ell$ is the Riccati spherical Bessel function, as in [1], not the spherical Bessel function divided by its argument.

For a finite nonempty angular set $\mathcal L$, define a spectral map equivalent to the one in [1], differing only by fixed translations in its coordinates:
$$
S_\mathcal L(q)=
\left(\int_0^1 q(x)\,dx,\
\left(\lambda_{\ell,n}(q)-\lambda_{\ell,n}(0)-\int_0^1q\right)_
{\ell\in\mathcal L,n\ge1}\right)
\in\mathbb R\times\prod_{\ell\in\mathcal L}\ell^2(\mathbb N).
                                                                        \tag{1}
$$
The same norm and coordinate differences are used in [1, Eq. (2.1)], where the free eigenvalue asymptotic reference rather than its exact value is subtracted. In particular, their real-analytic spectral map has differential at zero
$$
d_0 S_\mathcal L h=
\left(\langle h,1\rangle,\
(\langle h,g_{\ell,n}^2-1\rangle)_{\ell,n}\right).                        \tag{2}
$$
For pairs this is precisely [1, Prop. 2.1]. Finite products give the same assertion for our finite set.

**Theorem 1 (scalar derivative obstruction).** Suppose all elements of $\mathcal L$ have the same parity. For every $0<a<1/2$ there is an infinite-dimensional closed subspace $X_a$ of real $L^2(0,1)$ supported in $[a,1-a]$, whose image under (2) is given by a compact operator. In particular $d_0 S_\mathcal L$ is not bounded below. If its kernel is finite-dimensional then its range is not closed. Thus for $\mathcal L=\{0,2\}$ the range is not closed, since injectivity is established in [1, Thm. 2.2]. The isomorphism conjecture in [1, Remark 1.4] is false.

**Theorem 2 (nonlinear scalar instability).** Under the hypotheses of Theorem 1, for every $t>0$ there are real $q_j$ supported in a fixed interior interval, uniformly bounded in $L^\infty$, with $\|q_j\|_{L^2}=t$ and
$$
\|S_\mathcal L(q_j)-S_\mathcal L(0)\|_{\mathbb R\times\prod\ell^2}\to0.
                                                                        \tag{3}
$$
In particular there is no reconstruction function from the indicated spectral data to $L^2$ potentials which is continuous at the zero-potential data and correct for every potential in any $L^2$ neighborhood of zero. This conclusion holds whether or not the spectral map is injective there.

These assertions concern the unweighted $\ell^2$ spectral sequence topology of [1]. A different target norm might support stable recovery; the nonlinear scalar result does not settle local set-theoretic uniqueness. The analogous AKNS linearized and nonlinear obstructions were established separately in [6], which are credited and not re-proved here.

## 2. Uniform interior free-mode asymptotics

We first establish the precise estimate needed for the scalar case. For each fixed integer $\ell\ge0$ and $a\in(0,1/2)$,
$$
g_{\ell,n}(x)^2-1
=-\cos\big(2\pi(n+\ell/2)x-\ell\pi\big)+O_{\ell,a}(n^{-1})
\quad (a\le x\le1-a).                                                 \tag{4}
$$
The error is uniform in $x$ and can be enlarged to a bound of that form for all $n$ by absorbing finitely many small indices.

Here is a direct verification. The free Riccati function has the finite sine-cosine expansion, or follows by induction from the usual Bessel recurrence:
$$
j_\ell(z)=\sin(z-\ell\pi/2)+O_\ell(z^{-1}),\qquad
j_\ell'(z)=\cos(z-\ell\pi/2)+O_\ell(z^{-1})
$$
as positive real $z\to\infty$. The standard fixed-order positive Bessel zero asymptotics give
$$
k_{\ell,n}=\pi(n+\ell/2)+O_\ell(n^{-1}).                                \tag{5}
$$
For the norm one can use the exact boundary identity at a zero,
$$
\int_0^1 j_\ell(kx)^2\,dx=\tfrac12 j_\ell'(k)^2
\qquad (j_\ell(k)=0).                                                 \tag{6}
$$
For clarity, differentiating the regular free equation of $u(x,k)=j_\ell(kx)$,
$(-\partial_x^2+\ell(\ell+1)/x^2-k^2)\partial_k u=2ku$, and integrating its Lagrange identity against $u$ gives $2k\int u^2=u_x(1,k)\partial_k u(1,k)$ at a Dirichlet zero, with the origin boundary contribution zero by regularity. Both boundary derivatives are respectively $k j_\ell'(k)$ and $j_\ell'(k)$, yielding (6). At (5) the free derivative has absolute value $1+O(1/n)$, so the squared normalization is $1/2+O(1/n)$. On the fixed interior interval, the Bessel expansion is uniform because $kx\ge ak$, and the phase shift from $k$ to $\pi(n+\ell/2)$ is uniformly $O(1/n)$. Squaring gives $2\sin^2(\pi(n+\ell/2)x-\ell\pi/2)+O(1/n)$, which is precisely (4).

For a same-parity angular set, put $b\in\{0,1\}$ for the common parity and write any $\ell=2r+b$. The leading cosine in (4) is, up to the constant sign $(-1)^b$, one of
$$
\cos(2\pi m x)\quad (b=0),\qquad
\cos((2m+1)\pi x)\quad (b=1),
$$
as $m$ traverses an integer tail (some of its first elements may be omitted). Reflection $x\mapsto1-x$ makes these leading cosines respectively symmetric and antisymmetric. This fixed parity, independent of the angular shift, is the important point. Near the singular endpoint $x=0$ the estimate (4) is not uniform and no global Hilbert–Schmidt approximation of the full spectral map is being claimed here.

## 3. Compact restriction and the scalar range

For the fixed interior interval $I=[a,1-a]$ define a closed subspace
$$
X_a=\begin{cases}
\{h\in L^2(0,1;\mathbb R):\operatorname{supp}h\subset I,\
h(1-x)=-h(x)\},&b=0,\\
\{h\in L^2(0,1;\mathbb R):\operatorname{supp}h\subset I,\
h(1-x)=h(x),\ \langle h,1\rangle=0\},&b=1.
\end{cases}
$$
Both are infinite-dimensional: for example they contain respectively the sine or zero-mean cosine harmonics on $I$ extended by zero to $(0,1)$. Their mean is zero and every leading cosine of (4) pairs to zero. Hence for $h\in X_a$,
$$
d_0S_\mathcal L h=(0,(\langle h,e_{\ell,n}\rangle)_{\ell,n}),\qquad
\|e_{\ell,n}\|_{L^2(I)}\le C_{\ell,a}/n,
$$
where $e_{\ell,n}$ denotes the error in (4), restricted to $I$.

The analysis operator from $L^2(I)$ with rows $e_{\ell,n}$ is Hilbert–Schmidt: its squared Hilbert–Schmidt norm is precisely the sum of their squared $L^2$ norms, finite by $\sum n^{-2}<\infty$ and finiteness of the angular set. This follows from Parseval applied to each row using any orthonormal basis of $L^2(I)$, followed by Tonelli. Its restriction to $X_a$ is therefore compact. In particular for any orthonormal sequence $h_j\in X_a$ we have $d_0S_\mathcal L h_j\to0$ in the target norm, proving the failure of a lower bound.

If the kernel of the full differential is finite-dimensional, let $P$ be orthogonal projection onto it. Then $Ph_j\to0$ in norm for every orthonormal sequence $h_j$, since finite-rank operators map weakly convergent sequences to norm convergent sequences. The vectors $h_j-Ph_j$ lie in the kernel orthogonal complement, have norms tending to one, and have the same differential images tending to zero. If a bounded operator has closed range, its restriction to the kernel orthogonal complement has a bounded inverse onto its range by the bounded inverse theorem. This would give a lower bound, contradiction. Thus its range is not closed. For $(0,2)$ the source establishes injectivity, so the conclusion is unconditional and exactly refutes [1, Remark 1.4].

## 4. Nonlinear instability on every small ball

Choose a particular orthonormal sequence uniformly bounded in $L^\infty$ as follows. Let $d=1-2a$ and for $j\ge1$ set
$$
h_j(x)=\begin{cases}
\sqrt{2/d}\sin(2\pi j (x-1/2)/d),&b=0,\quad x\in I,\\
\sqrt{2/d}\cos(2\pi j (x-1/2)/d),&b=1,\quad x\in I,\\
0,&x\notin I .
\end{cases}
$$
These functions have zero integral, are orthonormal by the trigonometric integral identities, and lie in $X_a$. They converge weak-$*$ to zero in $L^\infty(0,1)$, by the Riemann–Lebesgue lemma paired against an arbitrary $L^1$ function on $I$. Fix $t>0$ and put $q_j=t h_j$. Their norms in $L^2$ are exactly $t$ and $\|q_j\|_\infty\le R=t\sqrt{2/d}$.

We prove a uniform high-index eigenvalue estimate for a fixed scalar angular momentum and any bounded real perturbation $\|q\|_\infty\le R$:
$$
\lambda_{\ell,n}(q)-\lambda_{\ell,n}(0)
=\langle q,g_{\ell,n}^2\rangle+O_{\ell,R}(R^2/n),\qquad n\ge N_{\ell,R}.
                                                                        \tag{7}
$$
The exact large-index gap bound follows from (5): the distance between the $n$th free eigenvalue and the others is at least $c_\ell n$ for sufficiently large $n$. The bounded multiplication perturbation shifts each eigenvalue by at most $R$ by the self-adjoint min-max principle. Let $A=H_\ell(0)$, $M$ be multiplication by $q$, $e=g_{\ell,n}$ be the normalized free eigenfunction, $P=e\otimes e^*$ its rank-one orthogonal projection, $Q_e=I-P$ and $\mu=\lambda_{\ell,n}(q)$. On the free complement the operator
$$
Q_e(A+M-\mu)Q_e
$$
is invertible for sufficiently large $n$: the resolvent of $Q_e(A-\mu)Q_e$ has norm at most $(c_\ell n-R)^{-1}$ there, and a Neumann series for the bounded perturbation $Q_e M Q_e$ gives inverse norm at most $(c_\ell n-2R)^{-1}$. These inverses are on the free complementary domain, since $P$ is the free spectral projection and multiplication by bounded $q$ does not change the operator domain.

Write a perturbed eigenvector as $\alpha e+w$ with $w\perp e$. The complementary equation gives
$$
w=-\alpha (Q_e(A+M-\mu)Q_e)^{-1}Q_e M e.
$$
Necessarily $\alpha\ne0$, since otherwise invertibility would imply the eigenvector is zero. The first component of the eigenvalue equation now yields
$$
\mu-\lambda_{\ell,n}(0)=\langle e,Me\rangle-
\langle e,M Q_e(Q_e(A+M-\mu)Q_e)^{-1}Q_e M e\rangle .
$$
The second term has absolute value at most $R^2/(c_\ell n-2R)$, proving (7). No second-order analytic eigenvalue series or smoothness of the potentials has been assumed.

For the low eigenvalues, $q_j\to0$ weak-$*$ and uniformly bounded in $L^\infty$ implies convergence of multiplication operators in the weak operator topology: matrix coefficients pair with products of two $L^2$ functions, in $L^1$. Choose a shift $c>R+1$ and put $K=(H_\ell(0)+c)^{-1/2}$, a compact bounded operator since the free radial resolvent is compact. Then
$$
\|K M_{q_j} K\|\to0.                                                   \tag{8}
$$
To see this without any appeal to strong convergence of multiplication, approximate $K$ in operator norm by finite-rank operators. For these approximants the doubly sandwiched matrices converge entrywise by weak operator convergence, hence in norm. The operator norm approximation errors are uniformly small because the multiplication norms are bounded. The form resolvent factorization
$$
(H_\ell(q_j)+c)^{-1}=K(I+K M_{q_j}K)^{-1}K
$$
now yields norm-resolvent convergence to the free operator. In fact the factorization here is also valid directly for the bounded multiplier and positive shifted free operator, and $I+K M K$ is invertible by the shift. The compact positive resolvents have convergent ordered eigenvalues by min-max; inversion gives $\lambda_{\ell,n}(q_j)\to\lambda_{\ell,n}(0)$ for every fixed $n$.

The mean coordinate of (1) is identically zero along this sequence. The first-order spectral variations $(\langle q_j,g_{\ell,n}^2-1\rangle)_{\ell,n}$ converge to zero in the full target norm by §3. The nonlinear remainder in (7) has uniformly small $\ell^2$ tail:
$$
\sum_{n\ge N}|\lambda_{\ell,n}(q_j)-\lambda_{\ell,n}(0)-
                    \langle q_j,g_{\ell,n}^2\rangle|^2
\le C_{\ell,R}R^4\sum_{n\ge N}n^{-2}
$$
for large $N$, uniformly in $j$. Finally all finitely many low-index spectral coordinates converge to zero by (8). Splitting at $N$ and then increasing $N$ proves (3), since the angular set is finite.

For any open $L^2$ neighborhood of zero pick $t>0$ smaller than its contained ball radius. The full spectral data of $q_j$ converge to those of zero while the potentials do not converge to zero, so no exact continuous reconstruction function on the image of that neighborhood can exist. In particular one cannot circumvent the failed local isomorphism by claiming mere continuity of an inverse in the same data norms. This does not show that two distinct potentials have identical full spectra; it is a stability obstruction, not a disproof of Rundell–Sacks uniqueness.

## 5. Scope and references

Rundell–Sacks [3] proposed reconstruction from two distinct angular momentum spectra. The scalar [1] proves local uniqueness for the opposite-parity pairs $(0,1),(1,2),(0,3)$ and linearized injectivity for $(0,2)$. Its current version 3, [1, Remark 1.4], explicitly conjectures that the latter differential is an isomorphism and leaves this as an open problem. Their Appendix B establishes closed range for the listed opposite-parity pairs; our obstruction concerns same-parity pairs and is consistent with those results. The related radial AKNS paper [2] leaves the analogous closed-range question open in its source text, but the December 28, 2026 repository result [6] already answers that separate question using the same parity/interior Hilbert–Schmidt mechanism and proves a nonlinear AKNS discontinuity result via norming deformation. The present article explicitly adapts the linear obstruction to scalar Bessel squares and proves the distinct scalar nonlinear fixed-norm instability using large scalar eigenvalue gaps. Only the scalar results are claimed here, not a new AKNS result or a disproof of set-theoretic uniqueness. The weaker linearized obstruction and the stronger scalar nonlinear result are stated separately.

Standard fixed-order Bessel asymptotics, compact operator theory, elementary self-adjoint gap perturbation and compactness under weak multiplier convergence are the main tools. We do not assert improved stability in any modified sequence topology here, nor any failure of stable recovery under stronger a priori smoothness constraints on the potentials. Targeted current and refreshed own/raw searches found the direct AKNS antecedent [6], now explicitly credited, but no matching scalar theorem in the retrieved sources; the current scalar v3 explicitly retains the isomorphism conjecture. Independent cold mathematical reconstruction checked the fixed-order free Bessel estimates, midpoint parity, Hilbert–Schmidt restriction, complementary gap resolvent, compact-sandwich weak multiplier convergence and full square-summable data limit. Refreshed raw WRS (14,045 records), live AIRR (5,249 records), and own tree identified the exact own AKNS antecedent [6], explicitly credited; no matching scalar result was identified in the other retrieved records. The current scalar v3 source retains Remark 1.4. No proof claim is made for AKNS or set-theoretic nonuniqueness.

[1] D. Gobin, B. Grébert, B. Helffer and F. Nicoleau, On uniqueness of radial potentials for given Dirichlet spectra with distinct angular momenta, [arXiv:2509.26485v3](https://arxiv.org/abs/2509.26485v3). Actual Remark 1.4, Proposition 2.1, Theorems 2.2 and 2.5 inspected.

[2] D. Gobin, B. Grébert, B. Helffer and F. Nicoleau, Inverse spectral analysis of singular radial AKNS operators, [arXiv:2603.21961v1](https://arxiv.org/abs/2603.21961v1). Actual abstract, Theorem 1.2, §3.3 Eqs. (3.3)–(3.8), and Theorem 6.2 inspected.

[3] W. Rundell and P. Sacks, Reconstruction of a radially symmetric potential from two spectral sequences, Journal of Mathematical Analysis and Applications (2001), [primary journal abstract](https://www.sciencedirect.com/science/article/pii/S0022247X01976644).

[4] G. N. Watson, A Treatise on the Theory of Bessel Functions, Cambridge University Press, classical fixed-order Bessel and zero asymptotics (also see the [DLMF Chapter 10](https://dlmf.nist.gov/10)).

[5] T. Kato, Perturbation Theory for Linear Operators, Springer, self-adjoint bounded perturbation and compact resolvents.

[6] Earlier repository result, *Radial AKNS nonclosed range*, December 28, 2026. [Immutable Proof.md](https://github.com/blakestone-x/math/blob/694616f30fe7daa67ebfdb1335bc465a38ed5cc0/Mathematical-Physics/Gobin-Grebert-Helffer-Nicoleau-Radial-AKNS-Nonclosed-Range-20261228/Proof.md), §§1–3 (exact same-parity interior Hilbert–Schmidt and nonclosed injective pair); [Pointwise-Inverse-Discontinuity.md](https://github.com/blakestone-x/math/blob/694616f30fe7daa67ebfdb1335bc465a38ed5cc0/Mathematical-Physics/Gobin-Grebert-Helffer-Nicoleau-Radial-AKNS-Nonclosed-Range-20261228/Pointwise-Inverse-Discontinuity.md) (nonlinear AKNS obstruction). These exact prior results are credited; no AKNS priority claim is made.
