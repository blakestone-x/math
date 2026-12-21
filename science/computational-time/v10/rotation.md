# An explicit real pair with exponential instability on an energy interval

## 1. Statement and comparison

The obstacle in passing from a complex oscillation to a real one is that a cosine shifts angular frequencies in both directions. Even a solution launched in the constant mode can return to it after two interactions. We compare **opposite signs of the same real oscillation**. Every response that returns to the original mode cancels exactly, including all multiple interactions. The argument uses covariance of the full operator.

Let $B$ be the unit ball in $\mathbb R^d$, $d\ge2$. For a potential $v$ let $\Lambda_v(E)$ be the outward Dirichlet-to-Neumann map for $(-\Delta+v-E)u=0$. Fix a nonempty compact set $I\subset\mathbb R$ disjoint from the free Dirichlet spectrum of $B$. It can contain whole energy intervals. Set
$$
 \mathcal D_s(v_1,v_2)
      =\sup_{E\in I}\|\Lambda_{v_1}(E)-\Lambda_{v_2}(E)\|_{H^{-s}\to H^s},
                    \qquad 0\le s<\infty .
$$
The norm is for the difference defined initially on smooth data. The individual maps need not have that mapping property. Fix $0<a<1$ and $m>0$. In the first two coordinates use cylindrical radius $\rho$ and angle $\theta$. Choose a nonnegative smooth rotation-invariant $W$ of supremum one, supported in $|x|\le a$, $\rho\ge a/3$, positive at points with $\rho$ arbitrarily close to $a$. For example take the product of $\exp[-1/(a^2-|x|^2)]$ and $\exp[-1/(\rho^2-a^2/9)]$ where both denominators are positive, extended by zero elsewhere and normalized.

**Proposed theorem.** Take $b>0$ fixed and for integers $N\ge1$ put
$$
                         v_\pm=\pm bN^{-m}W\cos(N\theta).
$$
For each fixed $s$ and all large $N$,
$$
 \begin{aligned}
     \|v_+-v_-\|_\infty&=2bN^{-m},\qquad \|v_\pm\|_{C^m}\le C b,\\
     \mathcal D_s(v_+,v_-)&\le C_s bN^{-m}(1+N)^{C_s}a^N .
 \end{aligned}                                                     \tag{1}
$$
If $0\in I$, the exact exponential rate for this pair is
$$
                   \lim_{N\to\infty}\mathcal D_s(v_+,v_-)^{1/N}=a. \tag{2}
$$
The dimension is arbitrary. For nonintegral $m$ use the usual Hölder norm, interpolating the adjacent integer derivative bounds. The support away from the axis ensures each angular derivative costs at most a constant times $N$. The amplitude and support can both be made arbitrarily small. The maps are labeled in fixed boundary coordinates. The initial pair is related by rotation. Section 4 removes the need for this symmetry of the whole experiment.

**Consequence.** In a bounded real $C^m$ class containing these examples, a uniform estimate of sup norm potential error by $C|\log \mathcal D_s|^{-\alpha}$ for small discrepancies cannot have $\alpha>m$. In separation units $\epsilon=2bN^{-m}$ the discrepancy is at most $\exp(-c\epsilon^{-1/m})$. Rounding $N$ down from $(2b/\epsilon)^{1/m}$ gives separation at least $\epsilon$ for all sufficiently small $\epsilon$ and each signed perturbation has size at most $\epsilon$.

**Prior work.** [Mandache](https://doi.org/10.1088/0266-5611/17/5/313) established exponential instability for the Schrödinger inverse problem. [Isaev, Theorem 2.3](https://arxiv.org/pdf/1012.2193#page=4) gives a real pair by an entropy argument for energy intervals with exponent $1/(2m)$ in the exponential. His [Theorem 2.4 and the discussion following it](https://arxiv.org/pdf/1012.2193#page=4) give the stronger power $1/m$ for an explicit **complex** angular oscillation compared with zero and point out the difficulty of a real example. Here both potentials are real and both vary. At a single energy a different [radial construction](radial.md) works against zero. On an interval the [positive two-energy identity](zero.md) precludes the same rate against zero for small real potentials in this class. Section 4 treats a fixed compactly supported background, with constants depending on the available free space. We have not established priority or a matching positive stability estimate.

## 2. The exact angular cancellation

Use complex orthonormal spherical harmonics adapted to rotation in the first two coordinates, with degree $\ell$ and integer rotation weight $j$. Then $|j|\le\ell$, since they are restrictions of homogeneous harmonic polynomials. Rotation is unitary and commutes with the spherical Laplacian. Each degree has multiplicity polynomially bounded in $\ell$.

Write $T=\Lambda_{v_+}(E)-\Lambda_{v_-}(E)$. Let $U$ act on boundary functions by rotation through $\pi/N$. The potentials interchange under this rotation and under its inverse, so
$$
                  U T U^{-1}=-T .
$$
Between weights $j$ and $j'$ this gives
$$
    T_{\ell' j',\ell j}=0
        \quad\text{unless}\quad j'-j\in (2\mathbb Z+1)N .          \tag{3}
$$
Extra multiplicity labels are suppressed. Consequently every surviving coefficient has $\ell+\ell'\ge N$. In particular all matrix elements with both angular degrees below $N/2$ vanish **exactly**. This holds at every common nonresonant energy regardless of amplitude.

## 3. Propagation through the outer annulus

For a normalized harmonic $Y_\ell$ the free solution is
$$
    u_0(r,\omega)=Y_\ell(\omega)r^\ell
                       \frac{A_\ell(r,E)}{A_\ell(1,E)},\qquad
    A_\ell(r,E)=\sum_{k\ge0}
       \frac{(-E r^2/4)^k}{k!(\ell+d/2)_k} .
$$
Here $(x)_k=x(x+1)\cdots(x+k-1)$, with $(x)_0=1$. Substitute into the radial equation to check the formula. The series is $1+O((1+\ell)^{-1})$ uniformly on $[0,1]\times I$ as $\ell\to\infty$. For the remaining finitely many degrees the denominators are bounded away from zero by the assumption on $I$. Hence
$\|u_0\|_{L^2(B_a)}\le C a^\ell$, where $B_a=\{|x|<a\}$.

For either perturbed equation subtract the free solution. The correction with zero boundary value is
$$
       -(-\Delta_D+v_\pm-E)^{-1}v_\pm u_0 .
$$
The inverse on $L^2$ is bounded uniformly in $E,N$ for all large $N$ by the spectral distance and small sup norm. Thus each perturbed solution with boundary input $Y_\ell$ has $L^2(B_a)$ norm at most $C a^\ell$. Green's identity pairing opposite potentials yields
$$
       |\langle Y_{\ell'}, T Y_\ell\rangle|
                       \le C bN^{-m} a^{\ell+\ell'} .                \tag{4}
$$
Use a conjugated second solution for the Hermitian pairing. Combining (3)–(4), the squared Hilbert–Schmidt norm after weighting the two sides by the Sobolev factors is at most
$$
       C_s b^2 N^{-2m}\sum_{p\ge N} (1+p)^{C_s} a^{2p}.
$$
This proves (1), including the claimed extension between the indicated spaces.

For (2) set $E=0$. Use boundary input one and test against the real harmonic polynomial $\rho^N\cos(N\theta)$ on the sphere. Its $L^2$ norm is bounded above independently of $N$. The free solution is this polynomial itself. The two signed outputs against this test are opposite by rotation. With $u_+$ the solution for $v_+$ and input one, Green's identity against the free polynomial gives the absolute difference
$$
           2bN^{-m}\int_B W\rho^N\cos^2(N\theta)\,u_+\,dx .
$$
For large $N$, $u_+\ge1/2$. Indeed the zero-Dirichlet Poisson solution operator maps bounded sources to bounded functions with norm at most $1/(2d)$ on the unit ball by comparison with $(1-|x|^2)/(2d)$. Apply this to $u_+-1$ and use smallness. For each $a'<a$ sufficiently close to $a$, restrict the integral to $\rho>a'$. The integral of $W\cos^2(N\theta)$ on this rotation-invariant set is a fixed positive number, one half of the integral of $W$. Taking roots and then $a'\uparrow a$ proves the lower rate in (2).

## 4. Arbitrary fixed backgrounds with a free interior ball

Let $v_0$ be any fixed bounded real potential with closed support inside $B_{1/3}$. Take $I$ compact disjoint from its Dirichlet spectrum on $B$. Choose an open ball $D$ with closure in $B_{1/3}$ disjoint from that support and small enough that the first Dirichlet eigenvalue of $-\Delta$ on $D$ exceeds $\sup I+1$. Such a ball exists since the support is strictly inside. Put the two previous perturbations inside $D$ in rescaled coordinates, with $a<1$ fixed, adding them to $v_0$. Call the resulting potentials $p_\pm$. For each finite $s\ge0$ we still have
$$
   \mathcal D_s(p_+,p_-)\le C_s(1+N)^{C_s} a^N,\qquad
                 \|p_+-p_-\|_\infty=2bN^{-m}.                      \tag{5}
$$
The constants may depend on $D,v_0,I,b$. Both $C^m$ perturbation norms can be made smaller than any prescribed positive bound by choosing $b$ small after fixing $D$. For a background with no nonidentity orthogonal symmetry fixing its pattern, one can arrange that the total pair is unrelated by any isometry of the ball. For example use $d$ disjoint radial bumps of distinct large peak heights centered at linearly independent points. Any orthogonal identification for large $N$ must fix each peak.

To prove (5), solve the two outer problems with boundary harmonics of degrees $\ell,\ell'$ respectively. Their traces on $\partial D$ have $L^2$ norms at most $C r_0^\ell,C r_0^{\ell'}$ for some fixed $r_0<1$. For this bound the free solution is exponentially small on a ball strictly inside $B$ containing both supports and $\overline D$. The resolvent correction now uses $p_\pm$ and is uniformly bounded in $H^2$ times that free interior norm by the gap from the background spectrum and elliptic estimates. For the free term use an interior trace estimate in a slightly larger ball. If $I$ meets the free spectrum on $B$, the following modification avoids that resolvent entirely. For all sufficiently high degrees the displayed free radial formula is still a solution with the stated bounds since the corresponding denominators stay nonzero. For the finitely many low degrees use fixed smooth trace lifts corrected by the perturbed resolvent. These bounds suffice uniformly.

The global Green pairing is supported in $D$, so it equals the Green pairing of the inner boundary map difference with the two traces. The estimate (1) for the inner problem after fixed rescaling, with $s=0$, bounds the resulting coefficient by
$$
                  C(1+N)^C a^N r_0^{\ell+\ell'} .
$$
Summing proves (5). This is a local construction. The exterior can have no symmetry at all. When the background approaches the support constraint, no uniform lower bound on the available ball size is asserted.

## 5. Positive conductivities

The same cancellation works directly for the real conductivity equation $\operatorname{div}(\gamma\nabla u)=0$. On the unit ball let $\gamma_\pm=1+v_\pm$, uniformly positive for large $N$. Test against harmonic boundary modes. The difference of the solution from its harmonic extension has gradient norm bounded by $C\|v_\pm\nabla u_0\|_2$ by the energy inequality. For degree $\ell\ge1$ the harmonic extension has squared gradient integral $\ell a^{2\ell+d-2}$ on $B_a$ by integration by parts. For degree zero the gradient vanishes. The conductivity Green identity thus gives (4) up to polynomial factors. Equation (3) is unchanged. This yields the same exponential upper bound and obstruction to exponents above $m$ for positive scalar conductivities in a bounded $C^m$ class. In this case one may take integer $m$ arbitrarily large. No conversion through a differentiated potential is necessary.

## 6. Real scattering potentials on a band in three dimensions

In $d=3$ let $k$ vary in a fixed compact interval $0<k_0\le k\le k_1$. Use the far-field kernel for the outgoing Schrödinger scattering problem on $\mathbb R^3$ at energy $k^2$. The normalization is immaterial up to a fixed factor. Write $a_{\ell' p',\ell p}(k)$ for the difference of the two scattering operators in orthonormal spherical harmonics on the input and output direction spheres. Take any fixed real $s_1,s_2$. In the weighted norm of [Isaev, equation (2.5)](https://arxiv.org/pdf/1012.5526#page=3), the square is the sum of squares of these coefficients times the squared weights
$$
    \left(\frac{2\ell+1}{e k}\right)^{\ell+s_1}
    \left(\frac{2\ell'+1}{e k}\right)^{\ell'+s_2}.
$$
Changing to a complex harmonic basis or conjugating the input basis does not change the norm. For the two real potentials of Section 1 the supremum of this weighted norm on the band is bounded by
$$
                            C (1+N)^C a^N .                         \tag{6}
$$
In ordinary uniform norm on both directions, the bound improves to $(C/N)^N$ for large $N$. Both claims include a single positive frequency.

Here are details. On the support ball $B_a$ the volume equation for the wave with incident field $u^{\rm in}$ is
$$
        u=u^{\rm in}-G_k(vu),\qquad
        G_k(x,y)=\frac{e^{ik|x-y|}}{4\pi|x-y|}.
$$
The integral operator is uniformly bounded on $L^2(B_a)$ by the integrable majorant and Schur's test. Smallness of $v$ gives a uniform Neumann inverse. For a normalized incident angular harmonic of degree $\ell$, the Herglotz incident field is $4\pi i^\ell j_\ell(k|x|)Y_\ell(\widehat x)$ by the plane wave expansion. The usual spherical Bessel series is the radial series in Section 3 at $d=3$, times $(k r)^\ell/(2\ell+1)!!$. This bounds its norm on $B_a$ by
$$
                      C\frac{(k a)^\ell}{(2\ell+1)!!}.
$$
The total wave has the same bound up to a constant. The outgoing amplitude is a constant times the integral of $e^{-ik\omega\cdot x}v(x)u(x)$, by expansion of the outgoing Green kernel at infinity. Testing the output against a harmonic of degree $\ell'$ supplies the second Bessel factor. Thus each coefficient is bounded by the product of the two displayed factors times $C bN^{-m}$. These plane wave estimates can also be obtained by expanding the exponential in Legendre polynomials and integrating its coefficients by parts via Rodrigues' formula.

The scattering operator is rotation covariant, so (3) holds exactly for the difference. Stirling's formula shows that after applying the weights each product is bounded by $C(1+\ell+\ell')^C a^{\ell+\ell'}$. This proves (6) by summing. Without the weights the bound for $p=\ell+\ell'$ is $(C/p)^p$, using $\ell^\ell(\ell')^{\ell'}\ge(p/2)^p$ with $0^0=1$. Harmonic multiplicities and sup norms grow at most polynomially by the addition formula. Summing from $p=N$ proves the uniform estimate with a larger constant.

In fact the weighted estimate with $a^N$ replaced by $\exp(-cN)$ holds around any fixed sufficiently small real bounded background supported strictly inside $B_{1/2}$. Place a rescaled pair in a free ball $D$ as in Section 4 with first Dirichlet energy above $k_1^2+1$. The global volume equation on $B_{1/2}$ has a uniformly bounded inverse by smallness. Thus the two distorted waves have interior $L^2$ bounds as above with $a$ replaced by $1/2$. Interior elliptic and trace estimates on $D$ give the same bounds on its boundary. For the outgoing test use an incident superposition of $e^{-ik\omega\cdot x}$ with the conjugated test harmonic. The difference of scattering pairings is a fixed factor times the integral of $(p_+-p_-)u_+u_-$ with these two distorted waves. Indeed the bilinear transpose of $G_k$ equals $G_k$ and
$$
 \begin{aligned}
 &p_+(1+G_k p_+)^{-1}-p_-(1+G_k p_-)^{-1}\\
 &\hspace{12mm}=(1+p_-G_k)^{-1}(p_+-p_-)(1+G_kp_+)^{-1}.
 \end{aligned}
$$
The integral over $D$ is again a local Dirichlet-to-Neumann difference pairing. The two trace factors absorb the angular weights with exponential room. The inner bound supplies $\exp(-cN)$, proving the claim. Here the constant depends on the free ball. We have made no estimate uniform over all backgrounds.

[Isaev's scattering Theorem 2.2 and Remark 2.1](https://arxiv.org/pdf/1012.5526#page=3) give the respective interval and single-energy entropy obstructions with powers $\alpha>2m$ and $\alpha>5m/3$ in $\exp(-\epsilon^{-1/\alpha})$. Our explicit family rules out uniform logarithmic exponents above $m$ in the stated weighted norm on a class containing these examples. For the ordinary uniform norm even a pure power $|\log\delta|^{-m}$ fails, since $\delta\le(C/N)^N$ and the separation is $2bN^{-m}$. This comparison concerns different measurement norms.

## 7. Why exact ground-branch determination can be unstable

Take the two rescaled real perturbations inside a small concentric ball $D\subset B_{1/4}$ in the unit ball, with zero background. Allow any smooth Dirichlet domain between $B_{1/2}$ and $B$, or indeed any such larger bounded domain with the same inner ball included. For the latter statement the outer domain must still contain $B_{1/2}$. For every one of these domains the two ground eigenvalues differ by at most $C e^{-cN}$ with constants independent of the shape of its outer wall.

Indeed the ground values are in $[-1,\lambda_1(-\Delta,B_{1/2})+1]$ by the energy principle for large $N$. Choose $D$ small enough that this interval lies strictly below both inner Dirichlet spectra. For a normalized ground state of the first problem at energy $E$, keep the exterior portion and replace its part inside $D$ by the solution in the second potential at the **same** $E$ with the same trace. Its quadratic form minus $E$ times its squared norm changes by exactly a difference of inner boundary pairings, bounded by $C e^{-cN}$. The trace is uniformly bounded by the energy bound and a fixed interior trace estimate. The new squared norm is bounded below because at least half the original mass is outside $D$ if $D$ is sufficiently small. In detail, zero extension gives a uniform $H^1(\mathbb R^d)$ bound and the Sobolev embedding into some $L^p$, $p>2$, makes the mass of a small ball uniformly small. Rayleigh comparison and interchanging signs prove the claim.

Thus even observing the lowest branch for **all** smooth outer wall changes in that range with worst-case absolute error $\delta$ incurs sup norm error at least $c'|\log\delta|^{-m}$ on a bounded $C^m$ class. Choose $N$ just large enough that the upper bound on the discrepancy falls below $\delta$ and use the same records for either truth. This includes the specially encoded shrinking walls of the [global uniqueness theorem](one-tone.md) in a Euclidean ball. Even perfect identification at infinite precision does not make deep oscillations easy to measure.

## 8. A diagnostic with a negative control

![Response of the two selected angular channels](rotation.png)

[The disk calculation](rotation_check.py) uses $E=0$, $b=m=1$, a smooth radial bump of height one on $(1/4,3/5)$, and a constant incident mode. It solves the integral equation separately with each sign, using Fourier harmonics and a split quadrature at the corner of the radial Green kernel. For angular order $j>0$ the kernel against $t\,dt$ is $((\min(r,t)/\max(r,t))^j-(rt)^j)/(2j)$ and for order zero it is $-\log\max(r,t)$. The paired constant output cancels on every grid, as predicted by symmetry. The plotted comparison uses **different output channels**. It shows how the constant output survives when comparing one potential with zero, and how small the first permitted paired output becomes. The grid preserves the sign symmetry, so exact numerical zeros mainly test implementation. Neither curve measures the full operator norm.
