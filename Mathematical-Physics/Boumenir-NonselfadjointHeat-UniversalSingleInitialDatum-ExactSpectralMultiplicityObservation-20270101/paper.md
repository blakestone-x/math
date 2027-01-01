# Universal one-datum spectral observation for one-dimensional non-self-adjoint heat equations

## Abstract

For every finite interval and every prescribed bound on the $L^1$ norm of an unknown complex potential, we give one explicit real positive initial condition, independent of the potential, such that the heat flux at one endpoint on any nonempty open time interval determines every eigenvalue of the Dirichlet Schrödinger operator, including its exact algebraic multiplicity. No Riesz basis expansion, eigenvalue simplicity, reality, or nonvanishing assumption on unknown spectral coefficients is required. The initial condition is a sufficiently steep exponential near the observed endpoint. A uniform Volterra estimate and a one-sided integration identity show that its pairing with every normalized eigenfunction is bounded away from zero after a simple spectral normalization. The endpoint derivative of the meromorphic resolvent gives every eigenvalue with its full pole order, and a positive-time Laplace transform of the analytic heat record makes this exact pole characterization independent of behavior at time zero. As a sharp distinction, no finite list of time samples can determine the spectrum uniformly, even for real smooth potentials in an arbitrarily small norm ball. The result answers the universal-data and exact spectral-extraction aspects of Boumenir's 2015 AIM inverse-evolution questions in this concrete complex one-dimensional setting, not the whole inverse-potential problem.

## 1. Model and theorem

Let $L>0$, $Q\ge0$, and let $q\in L^1(0,L;\mathbb C)$ with $\|q\|_1\le Q$. Write $H_q$ for the Dirichlet realization of $-d^2/dx^2+q$ on $L^2(0,L)$, defined by its closed sectorial form on $H_0^1(0,L)$:
$$
h_q[u,v]=\int_0^L u'\overline{v'}+\int_0^L q u\overline v.
$$
We consider
$$
u_t+H_q u=0,\qquad u(0,\cdot)=f,\qquad u(t,0)=u(t,L)=0,
$$
with the observed scalar record
$$
\omega_q(t)=\partial_x(e^{-tH_q}f)(0),\qquad t>0.
$$
The unknown potential may be complex, and eigenvalues are counted with algebraic multiplicity. No assumption about diagonalizability is imposed.

**Theorem 1.** There exists an explicit $a=a(L,Q)>0$ such that the *same* initial condition
$$
f(x)=e^{-ax}                                                        \tag{1}
$$
works for every potential in the stated $L^1$ ball. The exact function $\omega_q$ on any nonempty open subinterval of $(0,\infty)$ determines the entire multiset of eigenvalues of $H_q$, including every algebraic multiplicity. More precisely, if $s(x,z)$ denotes the unique solution of
$$
-s''+qs=zs,\qquad s(0,z)=0,\quad s'(0,z)=1,
$$
then for every eigenvalue $\lambda$,
$$
\left|(\lambda+a^2)\int_0^L e^{-ax}s(x,\lambda)\,dx\right|\ge\frac12.    \tag{2}
$$
Hence the scalar endpoint-derivative resolvent has a pole at every eigenvalue, of order precisely its algebraic multiplicity. A positive-time delayed Laplace transform of $\omega_q$ has the same pole orders.

One valid choice of constants, not optimized, is as follows:
$$
B=3Q,\quad
C_0=\max\{1,L\}e^{BL}\exp\big(L e^{BL}Q\big),\quad
C_1=e^{BL}(1+QC_0),\quad
a=1+L^{-1}\log(4C_1)+4QC_1.                                           \tag{3}
$$
In particular $a>0$ and $C_1\ge1$. The observation functional is not assumed bounded on $L^2$ itself, nor must the initial condition satisfy the homogeneous boundary condition at time zero. It is defined for every positive time by semigroup smoothing.

**Theorem 2 (finite samples cannot determine all eigenvalues).** Suppose $Q>0$. Fix any finite list of positive times $t_1,\dots,t_m$ and the initial condition (1) from Theorem 1. There exist two distinct real $C^\infty$ potentials of $L^1$ norm below $Q$ yielding identical $\omega_q(t_i)$ for all $i$ but different eigenvalue multisets. They can both be arbitrarily small in $C^k$ for any preassigned finite $k$. This divides exact continuous finite-window information from finite sampled information; no noisy stability claim follows from Theorem 1.

## 2. Uniform spectral localization and Volterra estimate

On $H_0^1(0,L)$ the elementary one-dimensional Sobolev inequality
$$
\|v\|_\infty^2\le 2\|v\|_2\|v'\|_2
$$
follows by integrating $(|v|^2)'$ from the left boundary and applying Cauchy–Schwarz. Consequently the potential form is infinitesimally form bounded relative to the Dirichlet energy, uniformly in the ball:
$$
\left|\int q|v|^2\right|\le 2Q\|v\|_2\|v'\|_2.
$$
Standard sectorial form theory gives a lower sectorial bound and a closed $m$-sectorial operator after a real shift; the compact embedding $H_0^1\hookrightarrow L^2$ gives compact resolvent. The shift can be chosen so that the sector opening is strictly below $\pi$, with semiangle below $\pi/2$, by absorbing an arbitrarily small fixed part of the Dirichlet energy. Thus $-H_q$ generates an analytic semigroup with some finite exponential growth bound.

For an eigenfunction $y\ne0$ and eigenvalue $\lambda$ put $r=\|y'\|_2/\|y\|_2$. Testing the eigenvalue equation against $y$ gives
$$
\operatorname{Re}\lambda\ge r^2-2Qr,\qquad
|\operatorname{Im}\lambda|\le 2Qr.                                     \tag{4}
$$
We claim that a square root $k$ of $\lambda$, with $\operatorname{Re}k\ge0$, satisfies $|\operatorname{Im}k|\le B=3Q$. If $Q=0$, (4) gives real nonnegative $\lambda$. Otherwise for $r\ge4Q$, the real part of $\lambda$ is at least $r^2/2$. With $k=h+ib$, $h^2-b^2=\operatorname{Re}\lambda$, $2hb=\operatorname{Im}\lambda$, so $h\ge r/\sqrt2$ and $|b|\le\sqrt2 Q$. When $r\le4Q$, we have $x=\operatorname{Re}\lambda\ge-Q^2$ and $|y|=|\operatorname{Im}\lambda|\le8Q^2$. The identity
$b^2=(\sqrt{x^2+y^2}-x)/2$ decreases with $x$ for fixed $|y|$, and increases with $|y|$, giving
$$
b^2\le\frac{\sqrt{65}+1}{2}Q^2<9Q^2.
$$
This proves the claimed uniform strip for the square roots of *all* eigenvalues, even multiple ones.

The normalized left solution $s$ satisfies the Volterra equations
$$
s(x,z)=\frac{\sin(kx)}{k}
+\int_0^x\frac{\sin(k(x-y))}{k}q(y)s(y,z)\,dy,\quad z=k^2,               \tag{5}
$$
$$
s'(x,z)=\cos(kx)+\int_0^x\cos(k(x-y))q(y)s(y,z)\,dy.
$$
Here the quotient at $k=0$ is interpreted by continuity. These integral equations give a unique $W^{2,1}$ solution for every complex $z$ (their Picard series converge absolutely by the ordered Volterra integral bound); the solutions are entire in $z$, also in $W^{2,1}$ on compact spectral sets. The identities are independent of the square-root sign. For $|\operatorname{Im}k|\le B$,
$$
|\cos(kt)|\le e^{Bt},\qquad
|\sin(kt)/k|=\left|\int_0^t\cos(ku)\,du\right|\le t e^{Bt}.
$$
Gronwall applied to (5) gives the uniform bounds $\|s(\cdot,\lambda)\|_\infty\le C_0$ and $\|s'(\cdot,\lambda)\|_\infty\le C_1$ of (3), for every eigenvalue and every allowed potential. As $s(0,\lambda)=0$, we also have
$$
|s(x,\lambda)|\le C_1 x.                                               \tag{6}
$$

## 3. Universal excitation

By definition of the form operator, an eigenfunction has weak second derivative $(q-\lambda)y\in L^1$ because $y\in H_0^1$ is continuous and bounded. It is therefore $W^{2,1}$ and obeys the ordinary differential equation with both zero endpoint values. Uniqueness of the initial value problem implies its derivative at the left end is nonzero; hence each Dirichlet eigenvalue has geometric multiplicity one and eigenfunction proportional to $s(\cdot,\lambda)$, with $s(L,\lambda)=0$.

Multiplying the equation for $s$ by $f=e^{-ax}$, integrating by parts twice (valid for $W^{2,1}$), and using the endpoint values gives the exact identity
$$
(\lambda+a^2)\int_0^L f(x)s(x,\lambda)\,dx
=1-e^{-aL}s'(L,\lambda)+\int_0^L f(x)q(x)s(x,\lambda)\,dx.                \tag{7}
$$
The two error terms on its right are bounded by
$$
C_1e^{-aL}\quad\hbox{and}\quad QC_1\sup_{x\ge0}(xe^{-ax})
=\frac{QC_1}{ea},
$$
respectively. The choice (3) makes each at most $1/4$. Thus (2) follows by the triangle inequality. In particular $\lambda+a^2$ cannot vanish for an eigenvalue, and
$$
\int_0^L f(x)s(x,\lambda)\,dx\ne0.                                    \tag{8}
$$
This is the relevant complex bilinear pairing: the formal adjoint potential is $\bar q$, and the adjoint eigenfunction for $\bar\lambda$ is $\overline{s(x,\lambda)}$, so the Hilbert pairing against it is the integral in (8). No self-adjoint orthogonality assumption is used.

The normalization $s'(0,\lambda)=1$ is essential. The overlap lower bound is not a uniform positive Hilbert-normalized overlap as $|\lambda|\to\infty$, which would be impossible for an orthonormal basis; the factor $\lambda+a^2$ and normalized derivative are exactly what make the statement uniform.

## 4. Exact pole orders

We give an ODE verification of the spectral multiplicity, to avoid any unproved basis expansion. Define $S(z)=s(L,z)$. The entire function $S$ is not identically zero because the lower sectorial bound places a sufficiently negative real number in the resolvent set. Its zeros are precisely the eigenvalues, by uniqueness of the normalized left solution and the Dirichlet condition.

Let $\lambda$ be a zero of order $d\ge1$ of $S(z)$, and write
$$
s_j(x)=\frac{1}{j!}\partial_z^j s(x,\lambda).
$$
By differentiating (5) or the differential equation, the functions satisfy
$$
(H_q-\lambda)s_j=s_{j-1}\quad (j\ge1),\qquad (H_q-\lambda)s_0=0,         \tag{9}
$$
as differential expressions. Each has left value zero, and $s_j'(0)=0$ unless $j=0$. For $0\le j<d$ its right value vanishes, whereas $s_d(L)\ne0$. Therefore $s_j$ for $j<d$ lies in the operator domain: it is $W^{2,1}\cap H_0^1$, and the differential expression equals a function in $L^2$. The operator domain of the form consists exactly of such functions, since weak integration by parts identifies the form with that differential expression. Equation (9) exhibits a Jordan chain of length $d$.

A longer chain cannot exist. In fact any Jordan chain with starting eigenvector $c s_0$, $c\ne0$, has at its $j$th position a function $c s_j$ plus a linear combination of $s_0,\ldots,s_{j-1}$: by induction subtract a particular inhomogeneous solution and use uniqueness of the homogeneous ODE with left value zero. If the chain reached position $d$, its value at $L$ would be $c s_d(L)\ne0$, a contradiction. Since the geometric eigenspace is one-dimensional and the algebraic eigenspace is finite-dimensional by compact resolvent, the longest chain has the full algebraic dimension. This establishes
$$
d=\operatorname{ord}_\lambda S
=\operatorname{algmult}_{H_q}(\lambda).                                 \tag{10}
$$

Let $r(x,z)$ now denote the right-normalized solution (a different use of the letter than the scalar ratio in §2), with $r(L,z)=0$, $r'(L,z)=-1$. Its Wronskian with $s$ is constant $-S(z)$. For $S(z)\ne0$, the Green kernel of $(H_q-z)^{-1}$ is
$$
G(x,y;z)=\frac{s(\min(x,y),z)\,r(\max(x,y),z)}{S(z)}.                     \tag{11}
$$
The derivative jump yields the point-source identity with sign appropriate to $-d^2/dx^2$: the right minus left derivative is $-1$. The Dirichlet values vanish and the solution belongs to the form operator domain for $L^2$ forcing, which verifies (11) rather than relying solely on formal Green-function notation. In particular
$$
\partial_x[(H_q-z)^{-1}f](0)=
\frac{\int_0^L r(y,z)f(y)\,dy}{S(z)}.                                  \tag{12}
$$
This can also be obtained by differentiating the two integrals split at $y=x$ in (11), whose moving-endpoint contributions cancel.

At any eigenvalue $\lambda$, the right-normalized solution $r(\cdot,\lambda)$ is a nonzero scalar multiple of $s(\cdot,\lambda)$, since both solve the same Dirichlet eigenproblem and the eigenspace is one-dimensional. The numerator in (12) is therefore nonzero by (8). Both numerator and denominator are entire in $z$, so (12) has a pole of order exactly $d$ at $\lambda$, and no poles elsewhere. This is the desired algebraic-order observation; it remains valid even at defective eigenvalues of arbitrary multiplicity.

## 5. Determination from an exact finite time interval

Let $g(v)=v'(0)$ on $D(H_q)$. It is bounded for the graph norm. Indeed the sectorial form inequality gives
$$
\|v'\|_2^2\le C(Q)\big(\|H_q v\|_2\|v\|_2+\|v\|_2^2\big).
$$
Also $\|v''\|_1\le Q\|v\|_\infty+\sqrt L\|H_qv\|_2$. Since $v'\in W^{1,1}$, its value at the left endpoint is bounded by $L^{-1}\|v'\|_1+\|v''\|_1$, by integrating the difference $v'(0)-v'(x)$. These give the required graph norm bound, using the Sobolev inequality.

The analytic semigroup maps $L^2$ into $D(H_q)$ for positive times and is holomorphic into this graph norm in a complex sector around the positive axis (apply the generator identity $H_q e^{-tH_q}=-\partial_t e^{-tH_q}$). It follows that $\omega_q(t)=g(e^{-tH_q}f)$ is analytic on $(0,\infty)$. By the identity theorem its values on any nonempty open interval uniquely determine its values on all positive times.

Choose a positive $t_0$. From the uniquely determined full record define the absolutely convergent transform for sufficiently large $\operatorname{Re}\zeta$,
$$
\mathcal L_{t_0}(\zeta)
=\int_0^\infty e^{-\zeta t}\omega_q(t+t_0)\,dt
=g((\zeta+H_q)^{-1}e^{-t_0H_q}f).                                      \tag{13}
$$
The identity follows from the semigroup Laplace formula in the graph norm: the vector $e^{-t_0H_q}f$ is in $D(H_q)$, and the restricted semigroup has the same exponential bound there by commutation with $H_q$. Thus no singular time-zero flux integrability is needed. Compact resolvent makes (13) meromorphic on the plane.

For clarity, the positive delay has not lost any spectral information. Let $\lambda$ be a pole of order $d$ of (12), and $P_\lambda$ its finite-rank Riesz spectral projection. On its range $H_q=\lambda I+N$ with $N^d=0$. The coefficient of $(z-\lambda)^{-d}$ in $g((H_q-z)^{-1}f)$ is a nonzero scalar multiple of $g(N^{d-1}P_\lambda f)$, by finite-dimensional inversion of the Jordan block. Replacing $f$ by $e^{-t_0H_q}f$ multiplies this coefficient by $e^{-t_0\lambda}$: indeed
$$
N^{d-1}e^{-t_0H_q}P_\lambda f
=e^{-t_0\lambda}N^{d-1}P_\lambda f.
$$
It is still nonzero. Thus the poles of (13) occur exactly at $\zeta=-\lambda$, with the corresponding algebraic multiplicities unchanged. The analytic continuation of the transform from a right half-plane is unique. The pole set with orders is an exact determination of the required spectral multiset, proving Theorem 1.

This is an exact determination from continuum data on a finite nonzero time interval, not a stable analytic-continuation algorithm or a claim that finite noisy discrete samples recover all eigenvalues. The latter distinction is structural, as the next theorem shows.

## 6. Finite samples: exact impossibility

Fix $m\ge1$ sampling times and $Q>0$. In a real $(m+1)$-parameter neighborhood of the zero potential consider
$$
q_\theta(x)=\sum_{j=1}^{m+1}\theta_j\cos(2j\pi x/L),\qquad
\theta\in\mathbb R^{m+1}.                                               \tag{14}
$$
For a sufficiently small open parameter ball these potentials lie in the prescribed $L^1$ ball (or arbitrarily small $C^k$ ball). Their Dirichlet eigenvalues are real and simple, ordered increasingly, and perturb analytically near the simple unperturbed eigenvalues $(j\pi/L)^2$ by bounded-operator perturbation theory. For normalized unperturbed eigenfunctions $e_j(x)=\sqrt{2/L}\sin(j\pi x/L)$ the first derivative is
$$
\left.\partial_{\theta_k}\lambda_j(\theta)\right|_{\theta=0}
=\int_0^L e_j(x)^2\cos(2k\pi x/L)\,dx=-\frac12\delta_{jk}
\quad (1\le j,k\le m+1).
$$
This follows by differentiating the self-adjoint eigenvalue equation and using normalized eigenfunctions; the final identity is cosine orthogonality. Consequently the map from $\theta$ to its first $m+1$ eigenvalues is locally injective by the ordinary inverse function theorem. Shrink the parameter ball to have that property.

The sampling map
$$
\theta\mapsto(\omega_{q_\theta}(t_1),\ldots,\omega_{q_\theta}(t_m))
\in\mathbb R^m
$$
is continuous there. One way to check this is to note that all the smooth bounded potentials in (14) define operators with the common domain $H^2(0,L)\cap H_0^1(0,L)$, equivalent graph norms locally uniformly in $\theta$, and bounded continuous operator perturbations. The semigroup Duhamel formula gives operator norm convergence on compact real time intervals, and the holomorphic extension/derivative Cauchy estimate on a smaller sector gives convergence into the common graph norm at each fixed positive time. Explicitly $H_{q_\theta}e^{-tH_{q_\theta}}$ is minus its time derivative, and $H_{q_0}=H_{q_\theta}-q_\theta$; thus the graph norm convergence follows. The endpoint derivative is continuous on this common graph domain. Since both potential and initial datum are real, the sample values are real.

There is no continuous injective map from an open subset of $\mathbb R^{m+1}$ into $\mathbb R^m$: otherwise append a zero last coordinate and apply invariance of domain in $\mathbb R^{m+1}$, contradicting that the image has empty interior. Hence the finite sampling map is not injective on the chosen ball. Two distinct parameters with the same sampled observations have different first $m+1$ eigenvalues by local injectivity of the spectral map, proving Theorem 2. The proof also handles a finite predetermined list of different real initial conditions, observations and times provided each scalar observation depends continuously on this smooth potential family (use one more parameter than the number of real reported numbers). It does not address adaptive measurements with discontinuous decision rules.

## 7. Scope and prior literature

Boumenir [1] asks how to choose an initial condition and observation so that all modes appear in a non-self-adjoint evolution signal, how to justify observation of the evolution, and how to extract complex eigenvalues and multiplicities from finite-time data. In the present one-dimensional separated Dirichlet model, (1) is a single *uniform* initial condition for a whole complex $L^1$ ball; the fixed endpoint derivative yields the full pole order and the analytic record makes the extraction exact. This bypasses a formal generalized-eigenfunction expansion rather than assuming all of its individual coefficients are nonzero. We do not answer the full unknown-potential inverse recovery question or the optimal noisy acquisition question.

Existing self-adjoint heat coefficient recovery from point observation and multiple initial states, including Boumenir's own results [2,3], is directly relevant and credited. Our data choice and result concern arbitrary complex potentials and defective eigenvalues, not a first use of point heat observations. The one-dimensional compact-resolvent sectorial form machinery and regular Sturm–Liouville Green kernel are standard tools. The new explicit step is the uniform noncancellation identity (7) using a boundary-localized positive exponential; it yields all poles and their multiplicities with no potential-dependent excitation assumption.

Targeted searches for Boumenir's nonselfadjoint inverse evolution problem, universal initial excitation, and exact one-datum spectral observation identified the cited original questions and related self-adjoint coefficient-recovery and inverse-source literature, not an exact matching all-complex-$L^1$ theorem. The cached own-tree and raw WRS/AIRR metadata searches under those aliases returned no matching entry. Independent cold mathematical reconstruction verified the uniform spectral strip, normalized Volterra estimates, integration-by-parts noncancellation, exact Jordan-chain length, meromorphic boundary derivative, delayed graph-domain Laplace transform and the finite-sample obstruction. Current direct source and registry/own-tree searches support the scoped all-complex-L¹ universal-excitation distinction, including the earlier non-self-adjoint inverse evolution literature which assumes nontrivial initial projections rather than supplies this uniform datum. No computer-assisted or formal-kernel verification is claimed.

## References

[1] A. Boumenir, Non-self-adjoint inverse problems, AIM meeting (2015). [Original problem, pp. 1–2](https://nsa.fjfi.cvut.cz/problems/04_AIM_2015/2015-05/2015-05_AIM_Boumenir.pdf), questions (i)–(v).

[2] A. Boumenir and collaborators, Inverse problems for multidimensional heat equations by measurements at a single point on the boundary, Numerical Functional Analysis and Optimization (2010), [DOI 10.1080/01630560903498979](https://doi.org/10.1080/01630560903498979).

[3] A. Boumenir and collaborators, The recovery of a parabolic equation from measurements at a single point, Evolution Equations and Control Theory (2018), [DOI 10.3934/eect.2018010](https://doi.org/10.3934/eect.2018010).

[4] T. Kato, Perturbation Theory for Linear Operators, Springer, chapters on sectorial forms, compact resolvents, and analytic perturbation of simple eigenvalues.
