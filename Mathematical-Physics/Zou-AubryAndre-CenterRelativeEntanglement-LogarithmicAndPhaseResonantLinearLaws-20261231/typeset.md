# Logarithmic and resonant-linear strong-coupling laws for center-of-mass--relative entanglement

**Abstract.** In Zou's two-particle quasiperiodic interaction model, the center-of-mass--relative-coordinate entropy is numerically compared against a quadratic strong-interaction reference. We obtain its exact finite-dimensional strong-coupling behavior in two different ensembles. At a fixed nondegenerate phase and a fixed positive physical observation window, the time-averaged von Neumann entropy has a quadratic-times-logarithmic asymptotic with coefficient given by the variance of the momentum-dependent hopping and the adjacent level gaps. In the explicit uniform phase ensemble, resonant adjacent pairs instead yield a linear asymptotic, expressed as a universal mixed two-level entropy integral. The integral is strictly positive for every positive physical time and every nontrivial hopping law. These are statements about the ideal momentum-resolved relative-chain model, not finite-particle-boundary or experimental validation claims.

## 1. Source and model

Yun Zou, *Aubry--André critical value in the interparticle distance with quasiperiodic long-range interaction*, arXiv:2612.47736v1 (2026), actual Eqs.(4)--(5), (9), and the reduced density expression in the Entanglement paragraph, https://arxiv.org/html/2612.47736v1, gives a center-of-mass momentum decomposition of the infinite translationally invariant two-particle model. At momentum $\kappa\in[-\pi,\pi]$ the relative chain has hopping $J_\kappa=2J\cos(\kappa/2)$ and diagonal $\Delta\cos(2\pi\beta i+\phi)$ on sites $1\le i\le R$ for a finite relative-chain approximation with open ends. Its source Eq.(5) concerns the critical coupling, and Fig.6 compares finite-time averaged entropy numerically to the quadratic reference $(4J/\Delta)^2$. We use the ideal momentum-fiber representation of the reduced density in the actual source Entanglement paragraph, but require a fixed finite relative dimension $R$ for the theorems below.

Fix $J>0$, let $\epsilon=J/\Delta\downarrow0$, and set
$$D(\phi)=\operatorname{diag}(d_1(\phi),\ldots,d_R(\phi)),\qquad d_i(\phi)=\cos(2\pi\beta i+\phi),\quad g(\kappa)=2\cos(\kappa/2).$$
Let $T_R$ be open-path adjacency; the sign of hopping can be removed by a common diagonal unitary and does not change entanglement. The physical Hamiltonian on the relative fiber is
$$H_g(\phi)=\Delta D(\phi)+Jg T_R.$$
A fixed momentum probability measure $\pi$ induces the probability law $\zeta$ of $g\in[0,2]$. The initial relative coordinate is site $i$ for every momentum, independently of the preparation amplitude. Write $\tau=Jt$ for scaled physical time, and define
$$u_{g}(t,\phi)=e^{-itH_g(\phi)}e_i,\qquad
\rho_i(t,\phi)=\int |u_g(t,\phi)\rangle\langle u_g(t,\phi)|\,\zeta(dg). \tag{1}$$
This is the source's reduced relative density (momentum law $\pi$ written through its hopping pushforward). For a pure preparation in the fiber representation its von Neumann entropy $S_i(t,\phi)=-\operatorname{Tr}\rho_i\log\rho_i$ is the center-of-mass--relative entanglement entropy. Formula (1) itself makes sense for any probability momentum/hopping law, including atoms, and all conclusions concern this explicitly specified mixture. Logs are natural.

## 2. Fixed nondegenerate phase law

**Theorem 1.** Assume the $R$ real numbers $d_i(\phi)$ are pairwise distinct, with fixed $R$ and $\phi$. Let $T_0>0$ be any fixed physical observation horizon, and denote $\operatorname{Var}_\zeta(g)$ by $V$. Then for every start site $i$,
$$\frac{1}{T_0}\int_0^{T_0} S_i(t,\phi)dt
=4V\left(\sum_{j:\,|j-i|=1}\frac{1}{(d_j-d_i)^2}\right)\epsilon^2\log(1/\epsilon)+o(\epsilon^2\log(1/\epsilon)). \tag{2}$$
In particular, for $V>0$ the asymptotic is strictly larger than a constant multiple of $\epsilon^2$ by the logarithmic factor. If $V=0$, all fibers have the same hopping and the entropy is identically zero.

This theorem holds equally for any fixed finite Hermitian zero-diagonal hopping matrix $T$ in place of $T_R$, with the sum in (2) replaced by $\sum_{j\ne i}|T_{ji}|^2/(d_j-d_i)^2$.

### Proof

Put $K_g=D+\epsilon g T$, so $H_g=\Delta K_g$. All gaps of $D$ are bounded away from zero at this fixed phase. Ordinary finite-dimensional perturbation, uniformly for $g\in[0,2]$, assigns the perturbed eigenvalue $\omega_l(g)$ near $d_l$ with normalized eigenvector $v_l(g)$ phased so that its $l$th coordinate is positive. One has
$$\omega_l(g)=d_l+O(\epsilon^2),\qquad
v_l(g)=e_l+\epsilon g\sum_{j\ne l}\frac{T_{jl}}{d_l-d_j}e_j+O(\epsilon^2). \tag{3}$$
The first-order eigenvalue term vanishes because $T_{ll}=0$. These expansions may be derived directly by projecting the eigenvector equation off $e_l$: the complementary diagonal inverse is uniformly bounded, the complementary vector is $O(\epsilon)$, the $l$th coordinate is $1+O(\epsilon^2)$ by normalization, and the $l$th equation then gives the eigenvalue shift $O(\epsilon^2)$. A second substitution gives the displayed eigenvector expansion. Constants here depend on fixed $D,T$ only.

Multiply each evolved vector by the irrelevant scalar phase $e^{it\Delta\omega_i(g)}$. Denote the result by $\widetilde u_g(t)$. The leading contribution of the $i$th eigenvector has central coordinate $1+O(\epsilon^2)$ and off-coordinate vector $\epsilon g\sum_{j\ne i}T_{ji}/(d_i-d_j)e_j+O(\epsilon^2)$. The other eigenvectors have overlaps with $e_i$ of order $\epsilon$; their leading off-coordinate contribution at $j$ is the opposite first-order coefficient times $e^{-it\Delta(\omega_j(g)-\omega_i(g))}$. The central contributions from these eigenvectors are $O(\epsilon^2)$ because they involve squared overlap magnitudes. Since $\Delta=J/\epsilon$ and $t\in[0,T_0]$, replacing the perturbed eigenvalue differences in these first-order off-coordinate terms by $d_j-d_i$ changes the terms by $O(\epsilon^2)$ uniformly over $g,t$: the phase change is $O(T_0J\epsilon)$. Thus writing $a(t,\Delta)\perp e_i$ with entries
$$a_j(t,\Delta)=\frac{T_{ji}}{d_i-d_j}\left(1-e^{-it\Delta(d_j-d_i)}\right),\quad j\ne i,$$
we have the uniform expansion
$$\widetilde u_g(t)=\alpha_g(t)e_i+w_g(t),\quad
\alpha_g(t)=1+O(\epsilon^2),\quad w_g(t)=\epsilon g a(t,\Delta)+O(\epsilon^2). \tag{4}$$
The orthogonal vector $a$ is uniformly bounded though it rapidly oscillates as $\Delta\to\infty$.

Write the reduced density in decomposition $\mathbb C e_i\oplus e_i^\perp$ as
$$\rho_i=\begin{pmatrix} A & B^*\\ B&C\end{pmatrix}.$$
Using unit norm of the individual vectors, (4) and the fact that the phase multiplication does not change (1), one obtains uniformly on the physical time interval
$$A=1-\epsilon^2\mathbb E(g^2)\|a\|^2+O(\epsilon^3),\quad
B=\epsilon\mathbb E(g) a+O(\epsilon^2),\quad
C=\epsilon^2\mathbb E(g^2)aa^*+O(\epsilon^3).$$
The largest eigenvalue $\ell$ satisfies $A\le\ell\le1$ and is separated from the remaining eigenvalues, since $A\to1$. Its eigenvector has nonzero central component since $\|C\|=O(\epsilon^2)$; the Schur complement gives
$$\ell=A+B^*(\ell I-C)^{-1}B=A+\|B\|^2+O(\epsilon^4).$$
Here $\ell-1=O(\epsilon^2)$ and $\|C\|=O(\epsilon^2)$. Consequently
$$1-\ell=\epsilon^2 V\|a\|^2+O(\epsilon^3). \tag{5}$$
All other eigenvalues are nonnegative and sum to $1-\ell=O(\epsilon^2)$. Write them as $\epsilon^2 \theta_l$, where $\theta_l\ge0$ are uniformly bounded; use $0\log0=0$. The function $-\theta\log\theta$ is bounded on any fixed bounded interval including zero. The entropy contribution from these small eigenvalues is therefore $2(1-\ell)\log(1/\epsilon)+O(\epsilon^2)$, and the contribution from $\ell$ itself is $O(\epsilon^2)$. By (5),
$$S_i(t,\phi)=2V\,\epsilon^2\log(1/\epsilon)\|a(t,\Delta)\|^2+O(\epsilon^2), \tag{6}$$
uniformly over $t\in[0,T_0]$; the $O(\epsilon^3\log(1/\epsilon))$ term is absorbed. Finally,
$$\frac1{T_0}\int_0^{T_0}\|a\|^2dt
=2\sum_{j\ne i}\frac{|T_{ji}|^2}{(d_j-d_i)^2}
\left[1-\frac{\sin(\Delta(d_j-d_i)T_0)}{\Delta(d_j-d_i)T_0}\right].$$
Because every gap is fixed nonzero and $T_0>0$, the bracket tends to one. Integrate (6) to obtain (2), including its general-hoppping version. If $V=0$ then $g$ is deterministic and all pure projectors in (1) coincide, so the entropy is exactly zero. This completes the proof.

## 3. Phase-ensemble linear entropy law

Now assume $\beta$ is irrational and fixed and $R\ge2$ is fixed. Consider the explicitly uniform phase distribution $d\phi/(2\pi)$, not the finite-chain site-ensemble identification. Use open-path adjacency $T_R$ and the same arbitrary fixed hopping law $\zeta$. For $x\in\mathbb R$ and $g\in[0,2]$ define the two-level traceless matrix
$$B_g(x)=\begin{pmatrix}x&g\\g&-x\end{pmatrix},$$
and the mixed two-level state and its entropy
$$\sigma_\zeta(x,\tau)=\int e^{-i\tau B_g(x)}|e_1\rangle\langle e_1|e^{i\tau B_g(x)}\,\zeta(dg),\qquad
\mathcal E_\zeta(x,\tau)=S(\sigma_\zeta(x,\tau)). \tag{7}$$
Here $e_1$ is the first basis vector in $\mathbb C^2$; it is unrelated to the site label of the original path. Let
$$\mathcal A_\zeta(\tau)=\int_{\mathbb R}\mathcal E_\zeta(x,\tau)dx. \tag{8}$$

**Theorem 2.** The function $\mathcal A_\zeta(\tau)$ is finite, continuous and nonnegative for $\tau\ge0$, and strictly positive for every $\tau>0$ when $V>0$. For each site $i$ and fixed $t\ge0$,
$$\lim_{\epsilon\downarrow0}\frac1\epsilon\int_0^{2\pi}S_i(t,\phi)\frac{d\phi}{2\pi}
=\frac{\deg(i)}{\pi|\sin(\pi\beta)|}\mathcal A_\zeta(Jt), \tag{9}$$
where $\deg(i)$ is the number of neighboring sites in the open chain. For uniform start-site average this reads
$$\lim_{\epsilon\downarrow0}\frac1\epsilon\frac1R\sum_{i=1}^R\int_0^{2\pi}S_i(t,\phi)\frac{d\phi}{2\pi}
=\frac{2(R-1)}{\pi R|\sin(\pi\beta)|}\mathcal A_\zeta(Jt). \tag{10}$$
The same limits hold after averaging physical time over $[0,T_0]$, replacing $\mathcal A_\zeta(Jt)$ on the right by $T_0^{-1}\int_0^{T_0}\mathcal A_\zeta(Jt)dt$. Thus for nontrivial hopping and any fixed positive observation window the explicit phase-averaged entropy is asymptotically linear in $J/\Delta$, in contrast to the fixed-generic-phase quadratic-times-log law. In (7) the coefficient is specified as a one-dimensional integral of binary-state entropy instead of a localization-envelope approximation.

### Proof of integrability and first-order reduction

We use the simple avoided-crossing analysis of the companion *Resonant-pair return laws*, which proves that for finite $R$ the set of degenerate phases consists of transverse crossings of disjoint pairs. All coincident pairs at a given phase have fixed index sum, and the distinct-level clusters are separated. Adjacent pairs alone have direct hopping; the magnitude of their slope difference is $a_*=2|\sin(\pi\beta)|$. The return estimate there implies uniformly in time and $g\in[0,2]$ that the deviation of the $i$th survival probability from one is at most $\min(1,C\epsilon^2/\gamma(\phi)^2)$, where $\gamma(\phi)$ is the smallest pairwise diagonal gap at a noncrossing phase. The constants are fixed finite-chain constants; zero hopping gives zero deviation exactly.

For any density matrix on $\mathbb C^R$, if its population at $e_i$ is at least $1-q$, its largest eigenvalue is also at least $1-q$ by the Rayleigh bound. When $q\le1/2$, its entropy is consequently at most $h_2(q)+q\log(R-1)$, with $h_2$ the binary entropy: at fixed mass $r\le q$ outside the largest eigenvalue, the other $R-1$ eigenvalues have maximal entropy when equal, by concavity, and $h_2(r)+r\log(R-1)$ increases for $0\le r\le1/2$. In general entropy is at most $\log R$. Apply this to (1), using the uniform survival bound for each fiber. Outside disjoint fixed neighborhoods of crossing phases, this yields
$$S_i(t,\phi)=O(\epsilon^2\log(1/\epsilon))$$
uniformly in physical time and hence negligible after dividing the phase integral by $\epsilon$. Within a neighborhood write $\phi=\phi_*+\epsilon u$. The transversality bound for $\gamma(\phi)$ gives the common integrable domination
$$S_i(t,\phi_*+\epsilon u)\le C_R\min\left(1,\frac{1+\log(2+|u|)}{u^2}\right) \tag{11}$$
after adjustment at bounded $u$. This follows from the preceding entropy inequality and $q\le C/u^2$ at large $|u|$. The same reasoning with a fixed two-level matrix shows $\mathcal E_\zeta(x,\tau)$ has such an integrable bound uniformly in $\tau$: for large $|x|$ the population deviation for either initial site in each $B_g(x)$ is at most $g^2/(x^2+g^2)\le4/x^2$, independently of time. This proves integrability in (8); continuity of the two-level state in $\tau$ and continuity of finite-dimensional entropy, followed by dominated convergence, proves continuity of $\mathcal A_\zeta$.

At fixed $\phi_*$, fixed nonzero $u$ and fixed $g$, expand the physical Hamiltonian:
$$H_g(\phi_*+\epsilon u)
=\Delta D(\phi_*)+J[uD'(\phi_*)+gT_R]+O(J\epsilon u^2).$$
For the initial coordinate's equal-level class, the first-order cluster argument of the companion gives the effective Hermitian block $uD'+gT_R$ compressed to that class, with an irrelevant common phase from the unperturbed energy; outside-class components tend to zero. More explicitly, subtract that common phase from the evolved vector. Projective spectral weights concentrate in the class, and the eigenvalue shifts, divided by $\epsilon$ in the normalized Hamiltonian, converge to its compressed eigenvalues. If the class is a pair these are simple whenever $g>0$ and it is adjacent, and whenever $u\ne0$ and it is nonadjacent (or $g=0$). This suffices for almost every fixed $u$; the singleton case is immediate. Multiplying the first-order shifts by the fixed scaled time $Jt$ gives convergence of the evolved vectors within the class up to the canceled scalar phase. Thus their rank-one projectors converge. They are bounded, so integrating them against the fixed law $\zeta$ gives convergence of the reduced density in finite-dimensional norm. Its entropy converges by continuity.

For a singleton or nonadjacent pair, the compressed dynamics is diagonal, so the limiting entropy is zero: the coordinate's fiber states differ only by scalar phase. For an adjacent pair whose starting site is the first in that pair, remove the scalar trace of its compressed matrix as well, and put $x=au/2$ where $a$ is the derivative difference. The resulting two-level matrix is $B_g(x)$ up to a common hopping sign gauge. The limiting entropy is exactly $\mathcal E_\zeta(x,Jt)$. For the other endpoint the limiting entropy is the same profile with $x$ replaced by $-x$: interchanging the site basis interchanges the two diagonal entries. Thus integration over $u\in\mathbb R$ yields for either endpoint the identical coefficient $(2/|a|)\mathcal A_\zeta(Jt)$. Equation (11) justifies this integral limit by dominated convergence across every crossing window. Multiplying by the uniform phase density, each incident neighbor contributes twice because its two crossing phases are distinct, and $|a|=a_*$. We obtain $\deg(i)(2/(2\pi))(2/a_*)\mathcal A_\zeta(Jt)=\deg(i)\mathcal A_\zeta(Jt)/(\pi|\sin(\pi\beta)|)$, proving (9). Uniform start-site averaging gives (10). The same domination (11), independent of time, permits integration over any fixed finite physical observation window and yields the time-averaged assertion.

### Proof of positivity

If $V=0$, the law of $g$ is a point mass, (7) is pure, and $\mathcal A_\zeta=0$ at all times. If $\tau=0$ the same conclusion holds regardless of $\zeta$. Suppose now $V>0$ and $\tau>0$. The support of $\zeta$ contains two distinct values $g_1,g_2$ in $[0,2]$. The pure vector appearing in (7), with $\omega_g=\sqrt{x^2+g^2}$, is
$$\chi_g(x,\tau)=\begin{pmatrix}
\cos(\tau\omega_g)-i(x/\omega_g)\sin(\tau\omega_g)\\
-i(g/\omega_g)\sin(\tau\omega_g)
\end{pmatrix}.$$
At $x=\omega_g=0$ it is defined by continuity as $e_1$. Choose positive $x_n=(\pi/2+2\pi n)/\tau\to\infty$. For fixed $g$, $\omega_g-x_n=O(x_n^{-1})$, so $\chi_{g,1}(x_n,\tau)\to-i$ and $x_n\chi_{g,2}(x_n,\tau)\to-ig$. Therefore
$$x_n\frac{\chi_{g,2}(x_n,\tau)}{\chi_{g,1}(x_n,\tau)}\to g.$$
For sufficiently large $n$, the vectors for $g_1$ and $g_2$ lie on different rays. Continuity in $g$ and positive probability of neighborhoods of support points implies the mixture at that $x_n$ has rank two: a rank-one positive mixture would require all its support rays to coincide. Its entropy is positive. Continuity in $x$ then gives an open positive-measure interval of positive entropy, so $\mathcal A_\zeta(\tau)>0$. (The explicit formula above also makes evaluation of the two-level entropy integral straightforward.) This proves the positivity claim and completes Theorem 2.

## 4. Scope and antecedents

Zou's relative-coordinate reduction, momentum-dependent hopping and reduced-density formula are antecedents. The two-state resonant crossing limit is established in our preceding finite phase-ensemble return theorem and is used explicitly; ordinary finite-dimensional eigenperturbation, the entropy behavior near a pure state ($-x\log x$), and the two-state matrix exponential formula are standard tools. The new results are the exact hopping-variance/gap coefficient of the fixed-phase time-averaged logarithmic law and the finite phase-ensemble linear entropy limit with its strict-positive binary-entropy integral. This defines the phase and momentum ensembles separately and compares their distinct strong-coupling behavior without identifying the fixed finite-chain site average with a phase average. No claim is made about infinite-volume-first entropy convergence, growing chain entropy rates, exact finite-boundary motion of the original two-particle system, arbitrary Rényi orders, or experimental observability.
