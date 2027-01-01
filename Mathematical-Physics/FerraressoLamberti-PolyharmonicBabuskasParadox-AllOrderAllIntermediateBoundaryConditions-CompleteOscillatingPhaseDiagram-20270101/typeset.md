# The complete oscillating-boundary phase diagram for polyharmonic operators with arbitrary intermediate conditions

Blake Stone — 1 January 2027

## Abstract

Ferraresso and Lamberti (2019) identify a spectral trichotomy for the strong intermediate polyharmonic problem but leave the degeneration problem for arbitrary order and intermediate boundary condition open; their subsequent weak triharmonic case (2022) itself leaves an exponent gap. For the exact flat-cylinder oscillatory perturbation, we give the full diagram for all orders $m\ge2$ and all initial intermediate indices $1\le k<m$. There are $m-k$ distinct critical exponents
$$
\alpha_j=\frac{m-k+1/2}{j-k+1},\qquad k\le j\le m-1.
$$
At each a further normal derivative is forced to vanish when the oscillation grows stronger, with a positive critical surface energy at the transition. That energy is the squared distance of the corresponding power of the roof profile to all lower powers, in a specific fractional periodic Sobolev seminorm, multiplied by an explicitly computable rational half-space constant. The lower bound uses a triangular trace Taylor system and a vector Fourier dual test; the recovery uses slow polynomial adjustments and a shifted microscopic layer. The compact resolvents and all fixed-index eigenvalues converge. We credit the known strong-intermediate and stable regimes, and the separate triharmonic antecedent; the new theorem addresses the arbitrary intermediate index and all thresholds in the source's flat oscillating geometry.

## 1. Source problem and theorem

Fix $m\ge2$, $1\le k\le m-1$, $d\ge1$. Let $W\subset\mathbb R^d$ be a bounded smooth domain, $Y=(-1/2,1/2)^d$, and $b:\mathbb R^d\to(0,\infty)$ positive, nonconstant, $C^{m+1}$ and $\mathbb Z^d$-periodic. For $\alpha>0$, set
$$
g_\epsilon(x)=\epsilon^\alpha b(x/\epsilon),\quad
\Omega_\epsilon=\{(x,z):x\in W,-1<z<g_\epsilon(x)\},\quad
\Omega=W\times(-1,0).
$$
Consider
$$
 a_\epsilon(u)=\int_{\Omega_\epsilon}(|D^mu|^2+|u|^2),\qquad
 V_\epsilon=H^m(\Omega_\epsilon)\cap H_0^k(\Omega_\epsilon).       \tag{1}
$$
Here $D^m$ is the ordered tensor of all $m$-fold partial derivatives. This is the constant-coefficient model of Ferraresso–Lamberti [1, Eq. (1.4), (G2), §5]. Their general stability theorem [1, Theorems 2 and 4] proves stability for $\alpha>m-k+1/2$. Their Theorem 7 gives the full strong-intermediate $k=m-1$ trichotomy with exponent $3/2$, but immediately afterward in the introduction (p.5, lines 412–417 of the arXiv PDF) the authors explain that their degeneration argument is restricted to strong intermediate conditions and the many general $m,k$ cases are substantially harder. The 2022 sequel [2, Theorem 1 and Remark 2] treats $m=3,k=1$ but leaves $1<\alpha\le3/2$ unresolved; its exact $5/4$ threshold and second strange term are obtained separately in our triharmonic manuscript [3]. Here we prove the arbitrary $m,k$ phase diagram.

Write $n=k-1$, $S=m-n-1/2=m-k+1/2$, and $\Gamma=W\times\{0\}$. For $k\le j\le m$, let
$$
 V_{k,j}=\{u\in H^m(\Omega)\cap H_0^k(\Omega):
             \partial_z^\ell u|_\Gamma=0,\ k\le \ell<j\}.         \tag{2}
$$
The side and bottom initial $H_0^k$ traces are retained in every regime; only the top gains additional constraints. Equivalently at the flat top the vertical traces of orders $0,\ldots,j-1$ vanish. Interpret these as Sobolev form domains, not classical natural boundary equations at corners.

For a periodic real $h$, put $|h|_S^2=\sum_{\nu\ne0}|2\pi\nu|^{2S}|h_\nu|^2$ with the usual normalized Fourier coefficients on $Y$. Define $C_{m,k}$ by
$$
 C_{m,k}=\min\left\{\int_{-\infty}^{0}\sum_{\ell=0}^m
 \binom m\ell|v^{(\ell)}|^2\,dz:
 v^{(\ell)}(0)=0\ (0\le \ell<n),\quad v^{(n)}(0)=1\right\}.      \tag{3}
$$
The minimization is over $H^m(-\infty,0)$; higher traces are free. It is positive and finite, and §3 gives an exact rational formula. For $j=k,\ldots,m-1$, put $p=j-n$ and
$$
 \alpha_j=S/p,\qquad
 K_{m,k,j}=C_{m,k}
  \min_{\beta_1,\ldots,\beta_{p-1}\in\mathbb R}
 \left|\frac{b^p}{p!}-\sum_{q=1}^{p-1}\beta_q\frac{b^q}{q!}\right|_S^2.       \tag{4}
$$
The empty sum is zero. Constants in the profile are irrelevant to this seminorm. The distance is positive: a polynomial with a genuinely highest-degree term cannot be constant on the interval range of a continuous nonconstant $b$.

**Theorem 1.** Denote $\alpha_{k-1}=+\infty$, $\alpha_m=0$, and use the strictly decreasing exponents (4) for the other indices. On a fixed containing $L^2$ space via zero extension, the forms (1) compactly Mosco-converge as follows:
* For $\alpha_j<\alpha<\alpha_{j-1}$, $k\le j\le m$, the limiting domain is $V_{k,j}$ and the form is exactly the bulk integral $\int_\Omega(|D^mu|^2+|u|^2)$.
* At $\alpha=\alpha_j$, $k\le j\le m-1$, the limiting domain is $V_{k,j}$, and the form is
$$
 \int_\Omega(|D^mu|^2+|u|^2)
    + K_{m,k,j}\|\partial_z^j u|_\Gamma\|_{L^2(W)}^2.             \tag{5}
$$
The zero-extended inverse operators converge in norm and every fixed-index ordered eigenvalue converges, with multiplicity.

All critical exponents exceed one. The first is $m-k+1/2$, in agreement with the stability criterion [1]. At $k=m-1$ the only exponent is $3/2$, and (3) is the Fourier cell evaluation of the strong-intermediate surface term already proved in [1]; no first claim is made for that trichotomy. At $m=3,k=1$ the exponents are $5/2,5/4$; $C_{3,1}=28/15$ and the second optimized coefficient is exactly our recent triharmonic formula [3]. For example, $m=4,k=1$ gives $7/2,7/4,7/6$, while $m=4,k=2$ gives $5/2,5/4$ with a different cell constant $C_{4,2}=95/11$. The proof below works for every fixed $m,k$; it neither requires uniform estimates in $m$ nor claims general variable-coefficient or curved-boundary results.

## 2. Compactness, trace Taylor identities and all forced traces

The arguments are first for real functions, with the complex case by real/imaginary splitting. Bounded form energy controls $H^m$ on the fixed cylinder by its standard Sobolev norm equivalence. On the added layer, for every derivative $D^\gamma u_\epsilon$ of order at most $m-1$, vertical slicing gives
$$
 \int_0^{g_\epsilon(x)}|D^\gamma u_\epsilon|^2\,dz
 \le 2g_\epsilon(x)|D^\gamma u_\epsilon(x,0)|^2
 + g_\epsilon(x)^2\int_0^{g_\epsilon(x)}|\partial_zD^\gamma u_\epsilon|^2\,dz .
$$
Apply this successively from order $m-1$ to zero and use the fixed flat trace bounds. Each layer integral after integration in $x$ is $O(\epsilon^\alpha)$. Thus the global $H^m$ norms are bounded, and the added-layer $L^2$ mass vanishes. Extract weak $H^m(\Omega)$, strong $H^{m-1}(\Omega)$, and strong zero-extended $L^2$ convergence to $u$. Flat traces
$$
 a_{\ell,\epsilon}=\partial_z^\ell u_\epsilon(x,0),\qquad
 s_\ell=m-\ell-\tfrac12,\qquad 0\le\ell\le m-1
$$
are bounded in $H^{s_\ell}(W)$ and strongly converge in $L^2(W)$ to $a_\ell=\partial_z^\ell u(x,0)$ by compactness into $H^{m-\delta}(\Omega)$ for $0<\delta<1/2$. A fixed-cylinder flat trace bound follows by first extending in the horizontal factor and applying the flat trace theorem. All these estimates concern only the fixed cylinder and vertical sections, never a uniform oscillatory extension.

For each fixed $\epsilon$, the domain is Lipschitz, and the trace condition $H_0^k$ implies the vertical endpoint traces of orders $0,\ldots,n=k-1$ vanish at $z=g_\epsilon(x)$. This follows locally on the Lipschitz graph from approximation in $H^k$, or from the trace theorem for each derivative of order at most $k-1$ and the vertical Sobolev representative. Repeated one-dimensional Taylor formula gives, for $0\le\ell\le n$,
$$
 \sum_{r=\ell}^{m-1}\frac{g_\epsilon^{r-\ell}}{(r-\ell)!}a_{r,\epsilon}
       +e_{\ell,\epsilon}=0,\qquad
 \|e_{\ell,\epsilon}\|_2\le C\epsilon^{\alpha s_\ell}.          \tag{6}
$$
Indeed the integral remainder is a convolution of $\partial_z^m u_\epsilon$ with a power of $g_\epsilon-z$ of degree $m-1-\ell$, and its $L^2$ norm along the vertical segment is $O(g_\epsilon^{s_\ell})$. In particular every $a_\ell$, $\ell\le n$, is zero. The bottom and side traces of orders $<k$ are zero by restricting the original traces to those fixed faces. On the cylinder this is exactly $u\in H_0^k(\Omega)$: for a Lipschitz product domain, if all partial derivatives of orders $<k$ have zero traces, zero extension belongs to $H^k(\mathbb R^{d+1})$ by iterated weak differentiation without boundary terms, and one obtains approximation by compactly supported smooth functions by local inward translations in finitely many Lipschitz boundary charts and mollification. At the top the mixed traces vanish by tangential differentiation of the vertical traces, and the traces on faces identify all partial derivatives a.e. on the boundary; edges have surface measure zero.

We use the elementary estimate for any mean-zero periodic $h\in L^2(Y)$, $\phi\in C_c^\infty(W)$, $s\ge0$:
$$
 \|\phi h(\cdot/\epsilon)\|_{H^{-s}(\mathbb R^d)}
     \le C_{\phi,s}\epsilon^s\|h\|_{L^2(Y)}.                    \tag{7}
$$
Indeed in the unitary Fourier transform the packets are $h_\nu\widehat\phi(\xi-2\pi\nu/\epsilon)$, $\nu\ne0$. Bounding $\langle\xi\rangle^{-s}\le C\epsilon^s\langle\xi-2\pi\nu/\epsilon\rangle^s$ and using Cauchy–Schwarz with a rapidly decaying packet majorant and the uniformly bounded sum of its separated translates proves (7) by Parseval; finite Fourier sums approximate general $h$. Thus a scaled pairing with $a_{r,\epsilon}$ against mean-zero $\phi h_\epsilon$ is $O(\epsilon^{s_r})$, after the usual fixed-domain local extension of the trace.

Take any $k\le j\le m-1$, $p=j-n$. Choose a real trigonometric polynomial $\psi$ with
$$
 \int_Y b^q\psi=0\quad(0\le q<p),\qquad \int_Y b^p\psi\ne0 .   \tag{8}
$$
Such polynomials exist since the continuous $1,b,\ldots,b^p$ are linearly independent on $Y$; finite Fourier approximation to them produces a full-rank finite pairing matrix and linear algebra gives (8). Pair the highest identity (6), $\ell=n$, with $\phi\psi_\epsilon$, and divide by $\epsilon^{p\alpha}$. If $\alpha<\alpha_j=S/p$, the terms $n\le r<j$ tend to zero by (7), since with $q=r-n$,
$$
 s_r-(j-r)\alpha\ge S-q-(p-q)S/p=q(\alpha_j-1)\ge0,
$$
with strict positivity also for $q=0$ when $\alpha<\alpha_j$. The terms $r>j$ vanish by their positive extra powers of $\epsilon^\alpha$. The scaled remainder is $O(\epsilon^{\alpha(S-p)})\to0$. By strong $L^2$ convergence and periodic averaging the surviving $r=j$ term tends to $\int_Y b^p\psi/p!\int_W a_j\phi$. Hence $a_j=0$. This argument applies independently to every $j$, and proves exactly all additional constraints needed in the liminf side of Theorem 1, at critical $\alpha_j$ as well. There is no restriction here to $\alpha>1$; for the strongest instability all traces through $m-1$ vanish.

## 3. Exact vector half-space trace cost

For unit tangential frequency the scalar energy is
$$
 E_m(v)=\int_{-\infty}^0\sum_{r=0}^m\binom mr |v^{(r)}|^2 .
$$
For a prescribed vector $A=(v(0),\ldots,v^{(n)}(0))$, minimization over $H^m$ is coercive and the affine class nonempty (use a smooth cutoff polynomial near zero). Its minimum is $A^*GA$ for a real symmetric positive definite $k\times k$ matrix $G=G_{m,k}$: the unique minimizer depends linearly on $A$, by the Hilbert-space projection onto the affine constraint, and nonzero trace cannot have zero minimum. In particular $G_{nn}=C_{m,k}$.

For explicit rational computation, put $v=e^z\sum_{t=0}^{m-1}c_t z^t$. Write for $\ell=0,\ldots,2m-1$
$$
 D_\ell=\sum_{t=0}^{\min(\ell,m-1)}\binom{\ell}{t}t!c_t .
$$
Set the first $k$ equations $D_\ell=\mathbf1_{\ell=n}$ for $0\le\ell\le n$, and the other equations $B_\ell=0$ for $n<\ell\le m-1$, where
$$
 B_\ell=\sum_{r=\ell+1}^m (-1)^{r-1-\ell}\binom mr D_{2r-1-\ell}. \tag{9}
$$
The Euler equation is $(\partial_z^2-1)^m v=0$, and every decaying $H^m$ solution has exactly the indicated exponential-polynomial form. Integration by parts against a variation gives $B_\ell$ as the boundary coefficient of its $\ell$-th derivative. These are precisely the free-trace natural conditions; the solution is the unique minimizing function. Conversely the homogeneous system has only the zero solution by integration by parts against itself and positivity of the energy, so its rational coefficient matrix is invertible. The desired rational positive constant is
$$
 C_{m,k}=B_n.                                                  \tag{10}
$$
For $m=2$ this gives $3/2$; $m=3$ gives $28/15,5$ for $k=1,2$; $m=4$ gives $165/76,95/11,11$ for $k=1,2,3$. One may evaluate the whole matrix $G$ by replacing the required trace vector in the first equations by each coordinate unit vector and using the $B_\ell$, $\ell\le n$. The explicit calculation is not needed for existence or positivity.

If $\rho=|\xi|>0$, scaling $z\mapsto\rho z$ shows that the energy of the tangential Fourier mode is at least $\rho^{2m-1}U^*GU$ with $U_\ell=\rho^{-\ell}\widehat{\partial_z^\ell w}(\xi,0)$. The binomial weights come exactly from the ordered Frobenius tensor $D^m$. Hence
$$
 \int_{\mathbb R^d\times(-\infty,0)} |D^mw|^2
   \ge\int_{\mathbb R^d}|\xi|^{2m-1}U(\xi)^*G U(\xi)\,d\xi.    \tag{11}
$$

We record the dual packet calculation needed below. For any finite mean-zero Fourier polynomial $\psi$, $L^2$-normalized Fourier transform, $\phi$ smooth compactly supported, and any real power $t$, the integral on $|\xi|\ge1$ of a product of two shifted $\widehat\phi$ packets, weighted by $\epsilon^t|\xi|^t$, converges to zero for distinct fixed nonzero centers $2\pi\nu/\epsilon$ and to $|2\pi\nu|^t\|\phi\|_2^2$ for the same center. For negative powers use $|\xi|\ge1$ and the packet-coordinate inequality $(\epsilon|\xi|)^{-1}\le C_\nu(1+|\xi-2\pi\nu/\epsilon|)$; for positive powers use the triangle inequality. Rapid decay is an integrable majorant. The cross terms tend to zero by separating fixed-radius balls around the centers and using Cauchy–Schwarz on their tails. Also on $|\xi|<1$ every packet is $O(\epsilon^M)$ for each fixed $M$. This proves all finite-mode asymptotics without needing a homogeneous negative norm at zero frequency.

## 4. Critical trace suppression, vector dual lower bound and profile projection

Fix $j\in\{k,\ldots,m-1\}$ and now $\alpha=\alpha_j=S/p>1$, $p=j-n$. For clarity all asymptotic pairings below are with fixed $\phi\in C_c^\infty(W)$. Set
$$
 Q_r=S-(r-n)\alpha\qquad(n\le r\le m-1).
$$
We first show
$$
 \epsilon^{-Q_r}\int_W a_{r,\epsilon}\phi=O(1)
       \qquad(n\le r\le m-1).                                \tag{12}
$$
For $r>j$ this follows from $Q_r<0$; for $r=j$ it follows from $Q_j=0$. To prove it for $n<r<j$ (or all $n<r\le j$ at once), divide the highest equation (6) by $\epsilon^S$, pair with a mean-zero trigonometric $\psi_\epsilon\phi$, and split each $b^q\psi$ into its mean and its mean-zero part. The highest-trace $r=n$ pairing is bounded by (7). For $r>n$, the contribution of the mean-zero part is $O(\epsilon^{(r-n)(\alpha-1)})$, since $s_r-Q_r=(r-n)(\alpha-1)>0$. The remainder is $O(\epsilon^{S(\alpha-1)})$. Thus
$$
 \sum_{q=1}^p \left\langle b^q\psi/q!\right\rangle
     \epsilon^{-Q_{n+q}}\int a_{n+q,\epsilon}\phi=O(1).
$$
Choose $p$ mean-zero finite polynomials with invertible pairing matrix, using independence of powers modulo constants and Fourier approximation as in (8). This proves (12) for $r=n+1,\ldots,j$. Finally use (6) with the nonoscillating test $\phi$; all mean parts with $r>n$ are bounded by (12), mean-zero parts vanish by (7), and the same remainder is small, proving (12) also for $r=n$.

Next show that every lower trace $0\le l<n$ has vanishing normalized oscillatory pairing:
$$
 \epsilon^{-s_l}\int a_{l,\epsilon}\phi\psi_\epsilon\longrightarrow0
      \quad\text{for every mean-zero trigonometric }\psi.    \tag{13}
$$
Solve the triangular equations (6) of orders $l,\ldots,n-1$ for $a_l$ in terms of all $a_r,\ r\ge n$. The diagonal coefficients are one. Back substitution gives the exact representation
$$
 a_{l,\epsilon}=\sum_{r=n}^{m-1}c_{lr} g_\epsilon^{r-l}
                         a_{r,\epsilon}+\widetilde e_{l,\epsilon},
 \qquad \|\widetilde e_{l,\epsilon}\|_2=O(\epsilon^{\alpha s_l}),               \tag{14}
$$
with fixed real constants $c_{lr}$. This is immediate by induction down from $n-1$: powers multiply to $g^{r-l}$, and whenever a previous remainder of order $r'$ is multiplied by $g^{r'-l}$ its exponent is $\alpha(s_{r'}+r'-l)=\alpha s_l$. Split $b^{r-l}\psi$ into mean and mean-zero. The latter is $O(\epsilon^{(r-l)(\alpha-1)})$ after normalization by (7). For the former (12) gives $O(\epsilon^{(n-l)(\alpha-1)})$, since $(r-l)\alpha+Q_r-s_l=(n-l)(\alpha-1)$. The remainder vanishes by $\alpha>1$. This proves (13). Importantly it uses bounded distributional mean coefficients, not an unproved $L^2$ smallness rate for lower traces.

On the highest trace $\ell=n$, impose $\langle b^q\psi\rangle=0$ for $0\le q<p$. Exactly as in §2 but now at equality, the lower terms with $q>0$ vanish by $q(\alpha-1)>0$, higher terms vanish, and the remainder vanishes. Therefore
$$
 \epsilon^{-S}\int a_{n,\epsilon}\phi\psi_\epsilon
      \longrightarrow-\left\langle b^p\psi/p!\right\rangle
                       \int_W a_j\phi.                     \tag{15}
$$

We extract excess energy from bounded-energy sequences. Let
$\mathcal D=\liminf\|D^m(u_\epsilon|_\Omega-u)\|_2^2$ along the subsequence under consideration. By weak convergence the total energy liminf is at least the bulk plus $\mathcal D$. Take a subsequence realizing $\mathcal D$. Localize $u_\epsilon|_\Omega-u$ by horizontal and vertical cutoffs of modulus at most one equal to one on a neighborhood of $\operatorname{supp}\phi$ and $z=0$, vanishing near the other faces, and extend by zero into the full half-space. Call it $w_\epsilon$. All derivative-cutoff errors of order less than $m$ vanish by strong $H^{m-1}$. Hence $\limsup\|D^m w_\epsilon\|_2^2\le\mathcal D$. Its boundary traces of order at most $n$ on the support of $\phi$ equal $a_{l,\epsilon}$, as the limiting traces vanish there.

Write $L=Ge_n/G_{nn}$; thus $L_n=1$, $L^*G^{-1}L=1/C_{m,k}$. For a real mean-zero polynomial $\psi=\sum\psi_\nu e^{2\pi i\nu\cdot y}$, define $\psi^{[l]}_\nu=|2\pi\nu|^{n-l}\psi_\nu$. Consider
$$
 F_\epsilon=\sum_{l=0}^n L_l\epsilon^{-s_l}
          \int a_{l,\epsilon}\phi\psi^{[l]}_\epsilon .
$$
By (13), all $l<n$ contributions vanish, and by (15) the $l=n$ contribution tends to the right side of (15). On the other hand (11) and Fourier Cauchy–Schwarz with $G$ and $G^{-1}$ give, on $|\xi|\ge1$, $|F_\epsilon|^2\le\|D^mw_\epsilon\|_2^2$ times the dual squared norm whose vector is
$$
 v_l(\xi)=L_l\epsilon^{-s_l}|\xi|^l\,
                 \widehat{\phi\psi^{[l]}_\epsilon}(\xi),
 \qquad \int_{|\xi|\ge1}|\xi|^{-(2m-1)}v^*G^{-1}v .          \tag{16}
$$
The omitted low-frequency contribution tends to zero by bounded trace norms and rapid packet decay. Near frequency $2\pi\nu/\epsilon$ the vector $v$, multiplied by $\epsilon^{m-1/2}$, tends to $L|2\pi\nu|^n\psi_\nu\widehat\phi$ in the packet calculation of §3. Thus the integral in (16) tends to
$$
 \frac{\|\phi\|_2^2}{C_{m,k}}
             \sum_{\nu\ne0}|2\pi\nu|^{-2S}|\psi_\nu|^2.
$$
This identity accounts for the lower-jet constraint in (3): ignoring lower traces in (11) would give the wrong coefficient for $k>1$. Combining with (15), taking the supremum over $\phi$, and then over $\psi$ satisfying the $p$ annihilations yields
$$
 \mathcal D\ge C_{m,k}\|a_j\|_2^2
 \sup_\psi\frac{|\langle b^p\psi/p!\rangle|^2}
                  {\sum_{\nu\ne0}|2\pi\nu|^{-2S}|\psi_\nu|^2}
     =K_{m,k,j}\|a_j\|_2^2.                                  \tag{17}
$$
The equality is Hilbert duality on periodic $H^S$ modulo constants, with the dual subspace annihilating the lower powers. Its finite trigonometric test subspace is dense: truncate modes and correct the finitely many residual pairings by a fixed full-rank matrix of finite Fourier polynomials. The corrections go to zero by continuity since $b^q\in H^S$. This proves the exact lower bound including all critical regimes.

## 5. Smooth density and strip lifts

We give recovery without assuming a globally smooth test at cylinder corners. Define the vertical one-dimensional form domain
$$
 Z_{k,j}=\{f\in H^m(-1,0):
       f^{(l)}(-1)=0\ (0\le l<k),\
       f^{(l)}(0)=0\ (0\le l<j)\}.
$$
The positive form $\int(|f^{(m)}|^2+|f|^2)$ is equivalent to the $H^m$ norm, closed and dense in $L^2$, with compact inverse. Its eigenfunctions are smooth up to endpoints by the interior constant-coefficient $2m$-order ODE. Vertical spectral projections on the first $M$ eigenfunctions converge in the vertical form norm for every vertical slice and are $L^2$-contractions, commuting with horizontal weak derivatives. Applied to $u\in V_{k,j}$, they therefore converge in both $L^2(W;H^m(-1,0))$ and $H^m(W;L^2(-1,0))$. The two norms together control all mixed $H^m(\Omega)$ derivatives: apply fixed bounded extension operators in each factor, then use the full-space Fourier inequality
$(1+|\xi|^2+|\eta|^2)^m\le C_m[(1+|\xi|^2)^m+(1+|\eta|^2)^m]$.
Thus vertical projections converge in $H^m(\Omega)$. Each finite projection is separated with horizontal coefficients in $H^m(W)\cap H_0^k(W)$ (the horizontal traces of orders $<k$ commute with integration against the vertical eigenfunction). Approximate these coefficients by smooth functions on $\overline W$ with their first $k$ boundary normal traces zero. This follows by smooth $H^m$ approximation on the fixed smooth $W$ and subtracting a bounded smooth-preserving right inverse for their vanishing normal trace vector. Such a right inverse is the standard smooth-boundary Sobolev jet extension, with traces in $H^{m-l-1/2}(\partial W)$, $l<k$. Tangential differentiation gives all desired Cartesian traces. The resulting separated functions are dense in $V_{k,j}$ and extend smoothly across the top by extending vertical factors; lateral traces of orders $<k$ remain zero. We work with such a fixed finite smooth sum $u$ and later use a diagonal density argument.

For $\alpha>1$, set $t=z-g_\epsilon(x)$ and choose a smooth cutoff $\chi(t/\epsilon)$ equal to one on a neighborhood of zero and supported in $(-2,1)$. A roof trace lift of data $\delta_l(x)$ is
$$
 \mathcal L_{\epsilon,l}\delta_l
     =\delta_l(x)\frac{t^l}{l!}\chi(t/\epsilon),
       \qquad 0\le l\le n.                                  \tag{18}
$$
Its derivatives $\partial_z^r$ at the roof, for $r\le n$, equal $\mathbf1_{r=l}\delta_l$. If $|\partial_x^\gamma\delta_l|\le C_\gamma\epsilon^{a-|\gamma|}$ for $|\gamma|\le m$, the lift's $H^m(\Omega_\epsilon)$ norm is at most
$$
 C\epsilon^{a+l-m+1/2}.                                     \tag{19}
$$
Indeed in the strip $|t|\le 2\epsilon$, each derivative in $x,z$ costs at most $\epsilon^{-1}$; derivatives of $g_\epsilon$ have bounds $C_\gamma\epsilon^{\alpha-|\gamma|}$, no worse than $\epsilon^{1-|\gamma|}$ when $\alpha>1$. The amplitude is $\epsilon^{a+l}$, and strip measure $O(\epsilon)$. If the data have lateral zero traces below order $k$, the lift does as well. The bottom is untouched for small $\epsilon$. The vertical jets through order $n$ of a smooth-enough function being zero on the roof imply all Cartesian derivatives of orders $<k$ vanish there: differentiate the roof trace identity in tangential coordinates repeatedly and use the higher vertical vanishing to eliminate chain terms. The same argument for $H^m$ functions follows using the Sobolev trace chain rule in a fixed smooth graph chart for each $\epsilon$. Together with lateral and bottom trace vanishing this yields membership in $H_0^k(\Omega_\epsilon)$ by the zero-extension argument of §2. No uniform change-of-variable estimates for the entire domain are used.

## 6. Recovery away from the critical exponents

Suppose $\alpha_j<\alpha<\alpha_{j-1}$, $j<m$. Then $\alpha>\alpha_j>1$. Extend the smooth separated $u\in V_{k,j}$ across top as above. Its roof residual $\delta_l=\partial_z^l u(x,g_\epsilon(x))$, $l\le n$, is $O(\epsilon^{(j-l)\alpha})$ with horizontal derivative of order $|\gamma|\le m$ bounded by $C_\gamma\epsilon^{(j-l)\alpha-|\gamma|}$. Indeed Taylor from the top vanishing jets factors the roof height to power $j-l$, times a bounded smooth function of $x,g_\epsilon(x)$; differentiation of the profile and height gives the stated powers. The data have all lateral traces below $k$ zero because the horizontal smooth separated coefficients do. Subtracting the sum of lifts (18) makes every roof jet through $n$ exactly zero. By (19) the norm costs are
$$
 O(\epsilon^{(j-l)\alpha-s_l}),\qquad
 (j-l)\alpha_j-s_l=(n-l)(\alpha_j-1)\ge0.
$$
Since $\alpha>\alpha_j$, all vanish. The smooth extension's energy approaches the bulk energy, proving recovery.

If $j=m$, simply extend $u$ by zero above the flat top. All vertical jets through $m-1$ vanish there, so this is a valid $H^m$ extension by iterated weak differentiation across the top, with all desired $H_0^k$ traces. Its energy is exactly the bulk for every $\epsilon$, regardless of roof slope. This works also for nonsmooth $u\in V_{k,m}$.

## 7. Exact critical recovery

Now $\alpha=\alpha_j=S/p$ for $j<m$. Let $c(x)=\partial_z^j u(x,0)$, smooth with all horizontal lateral traces through $k-1$ zero. Choose minimizing $\beta_q$ in (4), $q=1,\ldots,p-1$, and define
$$
 h(y)=b(y)^p/p!-\sum_{q=1}^{p-1}\beta_q b(y)^q/q!-\mu,\quad
 \mu=\int_Y [b^p/p!-\sum\beta_q b^q/q!].
$$
By a fixed smooth vertical cutoff $\vartheta$ equal to one near the top and zero near the bottom, make the slow correction
$$
 U_\epsilon(x,z)=u(x,z)
 -c(x)\vartheta(z)\left[
     \sum_{q=1}^{p-1}\beta_q\epsilon^{(p-q)\alpha}
                 \frac{z^{n+q}}{(n+q)!}
     +\mu\epsilon^{p\alpha}\frac{z^n}{n!}\right].             \tag{20}
$$
Its $H^m$ difference from the smooth extension tends to zero. The highest roof residual is
$$
 \partial_z^n U_\epsilon(x,g_\epsilon(x))
       = \epsilon^S c(x)h(x/\epsilon)+r_{n,\epsilon}(x),      \tag{21}
$$
where $|\partial_x^\gamma r_{n,\epsilon}|\le C_\gamma\epsilon^{(p+1)\alpha-|\gamma|}$. Indeed differentiation $n$ times in $z$ of the slow powers gives the exact roof polynomial of degrees $1,\ldots,p-1,0$; the base Taylor expansion starts at degree $p$ with coefficient $c/p!$. Its remainder has the next power. For each $l<n$, separately,
$$
 |\partial_x^\gamma\partial_z^l U_\epsilon(x,g_\epsilon(x))|
   \le C_\gamma\epsilon^{(j-l)\alpha-|\gamma|}.               \tag{22}
$$
This includes the slow terms: their coefficients have powers $(p-q)\alpha$ and their evaluations contribute $(n+q-l)\alpha$, for a total $(j-l)\alpha$.

Let $V(y,t)$, $t\le0$, be the periodic mean-zero minimizing half-space cell with jet values $V_{t^l}(y,0)=0$ for $l<n$ and $V_{t^n}(y,0)=h(y)$, higher free. Explicitly with the polynomial solution $v_{m,k}$ of (9),
$$
 V(y,t)=\sum_{\nu\ne0}h_\nu |2\pi\nu|^{-n}
             v_{m,k}(|2\pi\nu|t)e^{2\pi i\nu\cdot y}.
$$
Parseval and scaling give
$$
 \int_{Y\times(-\infty,0)}|D^m V|^2=C_{m,k}|h|_S^2.         \tag{23}
$$
The corresponding lower derivatives are square integrable as well because the nonzero frequencies are bounded away from zero, and the energy controls them mode by mode. Its prescribed traces follow directly from the formula (or by Sobolev continuity of the Fourier series). The assumed profile regularity ensures $h\in H^S$. On the roof domain use the shifted layer
$$
 v_\epsilon(x,z)=\epsilon^{m-1/2}c(x)\vartheta(z)
         V\left(x/\epsilon,\frac{z-g_\epsilon(x)}{\epsilon}\right).          \tag{24}
$$
It is defined only on the permitted half-space argument $t\le0$ and need not extend microscopically to $t>0$. At the roof its vertical traces below $n$ vanish exactly; the trace of order $n$ equals $\epsilon^S c h_\epsilon$. The base top cutoff is constant there, so no lower derivative terms intervene.

We justify the energy limit of (24). Substitution $t=(z-g_\epsilon(x))/\epsilon$ gives $dz=\epsilon\,dt$, with lower limit going uniformly to $-\infty$. After factoring $\epsilon^{-1}$ per physical derivative, tangential differentiation of $V$ has leading $\partial_y$ and an extra coefficient $-\partial_{x_i}g_\epsilon\partial_t=O(\epsilon^{\alpha-1})\partial_t$; its rescaled derivatives of every order through $m-1$ are also $O(\epsilon^{\alpha-1})$. Terms differentiating $c,\vartheta$ cost extra positive powers of $\epsilon$. Repeated chain rules for a finite mode truncation show that the rescaled order $m$ derivative has principal part $c\vartheta D^mV$ and remainder bounded, in the rescaled integral, by $o(1)$ times the combined squared norms of derivatives of $V$ through order $m$. The constants depend on finitely many uniform derivatives of $b,c,\vartheta$. Standard periodic cell covering gives uniform bounds for these norms evaluated at $x/\epsilon$ and integrated in $x,t$: cover bounded $W$ by $O(\epsilon^{-d})$ cells and integrate the nonnegative periodic functions on whole cells. Consequently the estimate extends from finite Fourier modes to the full $V\in H^m$ in the periodic half-space. In particular (24) is $H^m$ for each $\epsilon$. Periodic $L^1$ averaging with the continuous bounded coefficient $|c|^2$ then yields
$$
 \|D^m v_\epsilon\|_2^2\longrightarrow
     \|c\|_{L^2(W)}^2\int_{Y\times(-\infty,0)}|D^mV|^2
     =K_{m,k,j}\|c\|_2^2.                                   \tag{25}
$$
One can first truncate $t$ to a bounded interval (there $\vartheta=1$ eventually), and let the truncation tend to infinity using the same cell-cover bound on the $L^1$ derivative tails. For derivative order $r<m$ the squared norm has extra factor $\epsilon^{2(m-r)}$, hence tends to zero. The highest derivative energy also concentrates near the top: below any fixed negative $z$ the rescaled variable tends uniformly to $-\infty$, so its derivative-tail integral tends to zero. Thus the zero-extended $D^m v_\epsilon$ converges weakly to zero in the common containing space by boundedness and localization. Its pairing against the smooth base derivatives tends to zero.

It remains to enforce the roof constraints exactly. Use the lower residual data in (22) and the highest residual $r_{n,\epsilon}$ from (21), and set
$$
 u_\epsilon=U_\epsilon-v_\epsilon
  -\sum_{l=0}^{n-1}\mathcal L_{\epsilon,l}
         [\partial_z^l U_\epsilon(\cdot,g_\epsilon)]
  -\mathcal L_{\epsilon,n}r_{n,\epsilon}.                    \tag{26}
$$
The highest residual lift tends to zero in $H^m$ by exponent $(p+1)\alpha-S=\alpha>0$. Each lower lift tends to zero since its exponent $(j-l)\alpha-s_l=(n-l)(\alpha-1)>0$. They enforce the roof jets through $n$ exactly by (18), (21), (24); the bottom is unchanged. The lateral traces are all zero through order $n$ for each summand because the slow smooth separated data and $c$ have those horizontal traces zero. For the microscopic layer and its $H^m$ completion this can first be checked for Fourier truncations, whose derivatives are regular, then passed by the fixed-$\epsilon$ trace continuity. Hence $u_\epsilon\in V_\epsilon$. The lower derivatives of the microscopic layer vanish in norm; its top-order cross energy with the base tends to zero; the base smooth extension and slow correction have the original limiting bulk energy. Equations (25),(26) therefore give exactly (5) and strong zero-extended $L^2$ recovery. The density proved in §5 extends this to all $u\in V_{k,j}$ by choosing fixed smooth approximants and diagonalizing the recovery, since the limiting trace penalty is continuous in $H^m$. No uniform smooth norm estimate across approximants is required.

## 8. Norm resolvents and source scope

The preceding compactness and lower/recovery arguments prove compact Mosco convergence on a fixed ambient $L^2(W\times(-1,M+1))$, $M=\|b\|_\infty$, with forms extended by $+\infty$ outside their zero-extension images. All original forms are closed and coercive on their individual domains; the limit form is closed by fixed-domain norm equivalence and trace continuity, with domain dense in $L^2(\Omega)$. For bounded weakly convergent forcing $f_\epsilon\rightharpoonup f$ in the common space, the minimizers of $a_\epsilon(u)-2\operatorname{Re}\langle f_\epsilon,u\rangle$ have uniformly bounded energy and hence strong subsequential $L^2$ compactness. The lower and recovery inequalities imply every limit is the unique minimizer of the limiting form functional, since weak forcing pairs continuously with strong competitors. Therefore $R_\epsilon f_\epsilon\to Rf$ strongly. The operator $R$ is compact, and choosing a weakly convergent subsequence of unit vectors witnessing any failure of $\|R_\epsilon-R\|\to0$ contradicts this strong convergence. The inverses are positive compact on their original $L^2$ spaces; zero extension introduces only extraneous zero spectrum. Compact self-adjoint minmax bounds give convergence of every fixed-index positive inverse eigenvalue, and taking reciprocals yields Theorem 1.

The source [1] already proves the strong-intermediate trichotomy for all orders and general spectral stability above $m-k+1/2$; the earlier $m=2$ results are classical. We explicitly distinguish our arbitrary weak/intermediate multi-threshold theorem from those established results. The new feature is the full hierarchy for all $k<m-1$, not a new proof claim for the existing strong trichotomy. The triharmonic case [2,3] is separately credited. Our proof uses the exact tensor Frobenius energy and oscillatory cylinder, with positive smooth nonconstant periodic $b$. It does not give all arbitrary variable-coefficient operators discussed elsewhere in [1], nor extensions to rough curved boundaries or nonperiodic roofs.

## References

[1] F. Ferraresso and P. D. Lamberti, On a Babuška paradox for polyharmonic operators: spectral stability and boundary homogenization for intermediate problems, Integral Equations and Operator Theory 91 (2019), article 55, DOI:10.1007/s00020-019-2552-0, arXiv:1911.10965, https://arxiv.org/abs/1911.10965. Their Theorems 2 and 4, and Theorem 7 give the cited established regimes. The explicit discussion after the introduction's outline of Theorem 7 (arXiv PDF p.5) describes the unresolved degeneration problem for arbitrary $m,k$.

[2] F. Ferraresso, On the spectral instability for weak intermediate triharmonic problems, Mathematical Methods in the Applied Sciences 45 (2022), 5864–5891, DOI:10.1002/mma.8144, arXiv:2201.07636, https://arxiv.org/abs/2201.07636. Theorem 1 and Remark 2 give the earlier triharmonic regimes and missing interval.

[3] B. Stone, The missing spectral-instability threshold for weak intermediate triharmonic problems: exact 5/4 transition and second strange term, 1 January 2027, companion manuscript, https://github.com/blakestone-x/math/blob/4554a0cd329dd0cc91d23770a03b0aebb354930c/Mathematical-Physics/Ferraresso-WeakIntermediateTriharmonic-OpenOscillatingBoundaryPhase-ExactFiveFourthsSecondStrangeTerm-20270101/paper.md. The exact weak-triharmonic phase diagram, including the optimized $K_2$, is already established there. The present theorem proves all $m,k$ including the additional lower-jet constraints in §4.

[4] J. M. Arrieta and P. D. Lamberti, Higher order elliptic operators on variable domains. Stability results and boundary oscillations for intermediate problems, Journal of Differential Equations 263 (2017), 4222–4266. General domain convergence and hinged-plate critical homogenization are prior.

## Independent reviews and reproducibility

The all-order triangular Taylor and scaled mean identities, lower-jet suppression, vector Fourier critical energy extraction, exact phase constraints, shifted critical recovery, and compact norm-resolvent argument were independently reconstructed in two mathematical reviews. The direct current scope check verified the original 2019 all-order source statement and its strong-intermediate theorem, the 2022 weak-triharmonic sequel, and adjacent earlier stability results; no matching general multi-threshold result was identified. The exact rational diagnostic PolyharmonicIntermediateCellDiagnostic-20270101.py solves the natural-boundary linear systems (9) for every $k=1,\ldots,m-1$ at $m=2,\ldots,6$, and independently integrates the polynomial energy against the exact exponential moments. Its output PolyharmonicIntermediateCellDiagnostic-20270101.txt reproduces the constants displayed in §3, including 28/15, 5, 165/76, 95/11, and 11. The proof does not depend on this diagnostic. Source SHA-256 b9670670524620eaa488916505b81b009b7d4d4e170a1c50e852320621da7dca; output SHA-256 cdbfa93c350001fce0fd7f087b9c08566c5fc1f9ae2fce5bdb7eb34c686cd078.
