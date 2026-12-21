# Detecting real scatterers at two frequencies through an arbitrary angular window

## 1. Finite observations and a sharp exponent

In three dimensions let $q$ be real, bounded and supported in a fixed closed ball $B$ of positive radius. For wavenumber $k>0$ and incident direction $\theta$ let $u$ solve
$$
 (-\Delta+q-k^2)u=0,\qquad u=e^{ik\theta\cdot x}+u^{\rm out}.
$$
Use the outgoing solution, defined below by the volume equation. Write the far-field amplitude up to the fixed factor $-1/(4\pi)$ as
$$
 M(k,\omega,\theta)=\int_B e^{-ik\omega\cdot x}q(x)u(x)\,dx .
$$
Here $\omega$ is the observation direction. In particular the forward measurement uses $\omega=\theta$.

**Proposed theorem.** Fix any two distinct positive wavenumbers $k_1<k_2$ and any nonempty open patch $P$ of the direction sphere. There is a finite set $\mathcal L\subset\{k_1,k_2\}\times P\times P$ and constants $c,C>0$, depending only on $B,P,k_1,k_2$, such that
$$
 \|q\|_{H^{-2}(\mathbb R^3)}^2\le C\delta,\qquad
 \delta=\max_{(k,\omega,\theta)\in\mathcal L}|M(k,\omega,\theta)|,
 \qquad \|q\|_\infty\le c .                                      \tag{1}
$$
This uses the inhomogeneous Sobolev norm with Fourier weight $(1+|\xi|^2)^{-2}$ in the squared norm. In particular for $m>0$ and a fixed positive $C^m$ budget, using the ordinary Hölder convention for nonintegers,
$$
                  \|q\|_\infty\le C_m\delta^{m/(2m+7)}.            \tag{2}
$$
The exponent is sharp even for uniform amplitude observations in **all** directions on a compact frequency band containing both wavenumbers. Only the amplitude magnitudes enter the test. The finite set is existential, with no bound here on its size or conditioning. There is no uniformity as the patch shrinks or the two frequencies coalesce.

Section 6 removes the smallness assumption when a regularity budget is prescribed. As in the [boundary detection problem](zero.md), this tests against zero. Distinguishing two unknown real potentials is a different task, with [explicit exponentially close pairs](rotation.md). The proof below uses no Dirichlet spectral gap. It compares the second-order term to a positive convolution and absorbs the remaining compact contribution using finitely many additional observations.

## 2. Uniform bounds for the expansion

Write $f_\theta=e^{ik\theta\cdot x}$, $X=\|q\|_{H^{-2}}$, $b=\|q\|_\infty$, and let $G_k$ denote convolution with $e^{ik|x|}/(4\pi|x|)$. On $B$ the equation is
$$
            u=f_\theta-G_k(qu).
$$
The operator on $L^2(B)$ is bounded by the integrable kernel majorant and Schur's test. Thus a small $b$ gives a Neumann inverse for the volume equation. The kernel at infinity yields the amplitude above.

For sources supported in $B$, $G_k$ maps $H^{-2}(\mathbb R^3)$ boundedly to $L^2$ on a larger ball and $H^{-1}(\mathbb R^3)$ to $H^1$ there. To see both estimates subtract the kernel $e^{-|x|}/(4\pi|x|)$ of $(1-\Delta)^{-1}$, which has the bounds by Fourier transformation. Multiply the difference by a smooth cutoff equal to one for all relevant separations. It and its weak derivatives through order two are integrable, with the second derivatives at worst $O(|x|^{-1})$ near zero. Integrating by parts outside a shrinking ball gives these weak derivatives without point masses. Its Fourier transform is therefore $O((1+|\xi|^2)^{-1})$. All bounds are uniform for $k$ in the fixed band.

Plane-wave multiplication is bounded on $H^{-2}$ uniformly here. Consequently $\|G_k(q f_\theta)\|_{L^2(B)}\le C X$ and the Neumann inverse gives $\|u-f_\theta\|_{L^2(B)}\le C X$. In particular,
$$
      \left|M(k,\omega,\theta)-\int q(x)e^{ik(\theta-\omega)\cdot x}\,dx\right|
                      \le C b X .                                 \tag{3}
$$
For forward measurements substitute the equation once more. Symmetry of the kernel for the bilinear pairing gives
$$
 M(k,\theta,\theta)=\int q-\int q f_{-\theta}G_k(q f_\theta)+O(bX^2).
                                                                    \tag{4}
$$
Indeed the remainder pairs $G_k(q f_{-\theta})$ with $q(u-f_\theta)$, giving the stated bound by the two $L^2$ estimates. Retaining both factors of $X$ is important even when $b$ is tiny.

## 3. The positive term and the finite correction

Choose finitely many $\theta_i\in P$ and real weights $c_i$ with
$$
                   \sum_i c_i\theta_i\theta_i^{\mathsf T}=I_3 .
$$
Such matrices span the symmetric matrices. An annihilating quadratic form would vanish on the open cone over $P$, hence identically. Taking the trace gives $\sum_i c_i=3$. The weights can have either sign.

Put $D=k_2^2-k_1^2>0$ and form
$$
      S=\sum_i c_i\,\operatorname{Re}
       \big(M(k_1,\theta_i,\theta_i)-M(k_2,\theta_i,\theta_i)\big).
$$
The linear terms cancel. Since $q$ is real, symmetrizing in $x,y$ and taking real parts in (4) gives
$$
        S=\iint q(x)K(x-y)q(y)\,dx\,dy+O(bX^2),
$$
where, writing $r=|z|$,
$$
  K(z)=\frac{\cos(k_2 r)\sum_i c_i\cos(k_2\theta_i\cdot z)
              -\cos(k_1 r)\sum_i c_i\cos(k_1\theta_i\cdot z)}
             {4\pi r}.
$$
The numerator is $-2D r^2+O(r^4)$ by the matrix identity. The kernel $J(z)=e^{-r}/(8\pi)$ of $(1-\Delta)^{-2}$ satisfies
$$
            \iint q(x)J(x-y)q(y)\,dx\,dy=X^2 .
$$
The kernel formula follows by differentiating $e^{-\sqrt{\mu}r}/(4\pi r)$ in $\mu$ at one and changing sign. Thus $K-4DJ$ has no linear radial cusp. Near zero it equals a smooth polynomial of degree at most two plus a remainder whose derivatives of orders $j\le4$ are $O(r^{3-j})$. Indeed the analytic numerator after the quadratic term vanishes to order four, and the constant and quadratic radial terms of $J$ are smooth. The fourth derivative bound $O(r^{-1})$ is locally square integrable in dimension three. The bounds also hold weakly by integration on punctured balls.

Let $\chi$ be a smooth compactly supported function equal to one near $B$. It follows that
$$
        L(x,y)=\chi(x)\chi(y)(K-4DJ)(x-y)
                     \in H^2_x H^2_y ,
$$
the Hilbert tensor product with squared Fourier weight $(1+|\xi|^2)^2(1+|\zeta|^2)^2$. In particular an approximation to $L$ within $\eta$ in this norm changes its pairing with $q\otimes q$ by at most $\eta X^2$.

We claim that for any $\eta>0$ such an approximation exists by finite sums
$$
       \sum_\ell a_\ell\chi(x)e^{i\xi_\ell\cdot x}
                             \chi(y)e^{i\zeta_\ell\cdot y},
 \qquad \xi_\ell,\zeta_\ell\in k_1(P-P).                           \tag{5}
$$
The difference set contains an open subset of $\mathbb R^3$. At two nonparallel directions the differential of the difference map has range the sum of their tangent planes, hence is onto. Any continuous linear functional on the tensor space annihilating all the products in (5) also annihilates the products with arbitrary real frequencies. Indeed its evaluation on the products is real analytic in all six frequency variables, by compact support of $\chi$. Fourier inversion then gives annihilation of $\chi(x)\chi(y)$ times every smooth compactly supported function of $(x,y)$. The integral converges in the tensor norm by rapid Fourier decay. This includes $L$ by approximation, first multiplying $(K-4DJ)(x-y)$ by a larger cutoff and then smoothing in the tensor norm. Separation by continuous linear functionals proves the claim.

Fix $\eta=D$. Add to the forward probes the finitely many pairs at $k_1$ realizing all the frequencies of (5). By (3) the absolute pairing of (5) with $q\otimes q$ is bounded by $C_\eta(\delta+C b X)^2$. Since $|S|\le C\delta$,
$$
       4D X^2\le C\delta+D X^2+C_\eta(\delta+C b X)^2+C b X^2 .
$$
Choose the smallness bound on $b$ **after** the approximant is fixed. The terms in $X^2$ on the right can then be absorbed, and $\delta\le1$ by the volume equation. This proves (1).

For $\epsilon=\|q\|_\infty>0$ and a fixed $C^m$ budget, $q$ has constant sign and absolute value at least $\epsilon/2$ on a ball of radius $h=c_m\epsilon^{1/m}$ about a point of maximum absolute value. For $m\le1$ use the modulus of continuity. For $m>1$ mollify at scale $\epsilon^{1/m}$ using a smooth compact kernel of integral one with moments vanishing through order $\lfloor m\rfloor$ except the constant moment. The smoothed gradient is $O(\epsilon^{1-1/m})$, and the gradient error is of the same order by Taylor expansion. Test against a nonnegative fixed smooth bump scaled to this ball. Its $H^2$ norm is $O(h^{-1/2})$, so $\epsilon h^3\le C X h^{-1/2}$. This proves (2).

## 4. Sharpness with the full angular and frequency data

Choose a nonzero real smooth bump $\psi$ in the unit ball with vanishing moments of degrees below an integer $J_0\ge m+2$, for instance a derivative of order $J_0$ of a bump. Fix $x_0$ in the interior of $B$ and small $b_0>0$. For small $h$ put
$$
        \eta=b_0 h^{m+2}\psi((x-x_0)/h),\qquad
        \gamma=1+\eta,\qquad a=\sqrt\gamma,\qquad q_h=\Delta a/a .
$$
On rescaling to the unit ball, $q_h$ equals $b_0 h^m\Delta\psi/2+O(h^{2m+2})$ in each fixed smooth norm. Thus $\|q_h\|_\infty\asymp h^m$ and its $C^m$ norm can be held below any prescribed positive budget. The leading term is nonzero since a compactly supported harmonic function vanishes.

Write $u=av$. Then
$$
          (-\Delta-k^2)v=\operatorname{div}(\eta\nabla v)+k^2\eta v .
$$
Outside the support $v=u$, so the outgoing amplitude is unchanged. Apply $G_k$ to this source. The resulting perturbation is bounded on $H^1$ of a fixed larger ball by $C\|\eta\|_\infty$ by the $H^{-1}$ estimate in Section 2. Its action on $f_\theta$ is bounded by $C\|\eta\|_2$ since the incident wave and gradient are uniformly bounded. Hence $\|v-f_\theta\|_{H^1}\le C\|\eta\|_2$. Testing the outgoing source and integrating by parts gives
$$
       M(k,\omega,\theta)
          =\int \eta(\nabla f_{-\omega}\cdot\nabla v-k^2 f_{-\omega}v).
$$
The part with $v-f_\theta$ is $O(\|\eta\|_2^2)=O(h^{2m+7})$. For $v$ replaced by $f_\theta$ the moment cancellations and Taylor's theorem give $O(h^{m+5+J_0})$. All bounds hold uniformly on the entire band and direction spheres. Consequently the exponent in (2) cannot be improved by these additional observations.

## 5. A single positive frequency

The conclusion changes even with all angular data if only one frequency is used. Use the [radial construction](radial.md) at $E=k^2$ inside a small origin-centered ball with free and perturbed Dirichlet spectra above this energy. Translate the ball into $B$ if necessary, which changes a far-field amplitude only by a phase. The construction supplies real radial $q_N$ with bounded $C^m$ norm, $\|q_N\|_\infty\asymp N^{-m}$, and inner Dirichlet-to-Neumann maps equal to the free one on each angular degree $\ell<N$.

The corresponding regular free spherical wave of any such degree can be retained unchanged outside the inner ball and filled inside by the perturbed solution with the same trace. The normal derivatives match, so this is a global solution with zero scattered field. Uniqueness follows from smallness and the volume equation. Rotational symmetry makes the scattering map diagonal in the spherical harmonic degrees, because the spherical harmonic projection of the equation decouples at each degree. Hence all nonzero coefficients have both degrees at least $N$.

For degree $\ell$ in both entries the [plane wave calculation](rotation.md) bounds the coefficient by $C\|q_N\|_\infty ((kR)^\ell/(2\ell+1)!!)^2$, where $R$ is the fixed support radius. Indeed the incident harmonic superposition is $4\pi i^\ell j_\ell(k|x|)Y_\ell(\widehat x)$, the Bessel series gives the indicated factorial decay, the volume inverse is uniformly bounded, and testing the outgoing amplitude supplies the second identical factor. Multiplicities and harmonic supremum norms grow at most polynomially by the addition formula. Stirling's bound and summation therefore give
$$
           \sup_{\omega,\theta}|M_{q_N}(k,\omega,\theta)|
                              \le (C/N)^{2N}
$$
for large $N$. This last assertion uses the separate radial construction. The two-frequency estimate and its sharpness are independent of it.

## 6. Removing the smallness restriction for any fixed regularity budget

**Global extension.** For any prescribed $m>0$, $L>0$, one can enlarge the finite list in Section 1 so that (1) and (2) hold for **every** real potential supported in $B$ with $\|q\|_{C^m(\mathbb R^3)}\le L$. Now the constants and list depend on $m,L$ as well. The additional directions need only use $k_1$ in the same open patch. The power remains sharp. Here is a proof of the compactness step and of the qualitative uniqueness input it requires.

First the outgoing volume inverse exists for all bounded real $q$ at any positive $k$. The operator $G_k q$ restricted to a ball containing the support is compact on $L^2$ by square integrability of the kernel there. A homogeneous solution extends by $u=-G_k(qu)$ to the outgoing global solution. Integration by parts on a large ball gives zero imaginary part of the flux by reality. At infinity this imaginary part tends to $k$ times the squared far-field norm, by expansion of the volume kernel and its radial derivative. Thus the outgoing field vanishes outside a ball. Indeed every angular coefficient in that exterior region solves the free radial equation, is a multiple of the outgoing spherical Hankel function, and its outgoing leading coefficient is zero. A compactly supported solution of $(-\Delta+q-k^2)u=0$ is zero, by the cube estimate below applied to $e^{-\zeta\cdot x}u$ with $\zeta\cdot\zeta=0$ and real part of arbitrarily large magnitude. This proves invertibility by the Fredholm alternative. The inverse and all the observed amplitudes are continuous in the sup norm on potentials by the resolvent identity.

Suppose all amplitudes at $k=k_1$ vanish on $P\times P$. They are real analytic in the two directions by the integral formula, bounded support and linearity of the volume inverse in the incident field. Hence all amplitudes vanish on the full product of spheres. For each plane wave the total solution $u$ then agrees with its incident wave $f_\theta$ outside a ball by the same exterior argument. Let $v$ be **any** solution of $(-\Delta+q-k^2)v=0$ on a larger ball. Pair $v$ with the compactly supported difference $u-f_\theta$ and integrate by parts to get
$$
                        \int q v f_\theta=0 .
$$
The identity extends to $f=e^{\zeta_2\cdot x}$ for every complex $\zeta_2$ with $\zeta_2\cdot\zeta_2=-k^2$. Indeed writing $\zeta_2=a+i b$, $a,b$ are orthogonal and $|b|^2=k^2+|a|^2$. Continue the incident direction along the complexified great circle through $b/|b|$ with tangent parallel to $a$. At an imaginary parameter its imaginary and real components have precisely the required hyperbolic sine and cosine factors, choosing the sign of the tangent appropriately. The integral is entire in that parameter.

For completeness the needed cube estimate follows from a shifted Fourier basis as in the [two-coefficient proof](third.md). Fix $\xi\in\mathbb R^3$, choose two orthogonal unit vectors $e_1,e_2$ perpendicular to it and set
$$
      \zeta_{1,2}=\pm \tau e_1+i\left(\xi/2
                          \pm\sqrt{\tau^2+k^2-|\xi|^2/4}\ e_2\right).
$$
These have bilinear square $-k^2$. In a centered cube of side $2D$ aligned to the chosen axes and strictly containing the ball use the orthonormal exponential basis with frequencies $\pi(n+e_1/2)/D$, $n$ ranging over the aligned integer lattice. The symbol of $-\Delta-2\zeta_1\cdot\nabla$ has imaginary part of modulus at least $\pi\tau/D$. Division gives a right inverse on $L^2$ for the interior equation of norm at most $D/(\pi\tau)$, with two derivatives for fixed $\tau$ by quadratic growth at high frequencies. The same estimate bounds the norm of a compactly supported function by $D/(\pi\tau)$ times the norm of its image, by integration by parts. This proves the earlier compact-support assertion with the bounded multiplier $q-k^2$ absorbed, using a null $\zeta$ instead.

For large $\tau$ the inverse and a Neumann series give $v=e^{\zeta_1\cdot x}(1+r)$ with $\|r\|_2=O(1/\tau)$, solving the required equation since the conjugated right side is $-q(1+r)$. Taking the limit in $\int q v e^{\zeta_2\cdot x}=0$ gives $\int q e^{i\xi\cdot x}=0$. Thus $q=0$. This is the classical complex geometrical optics mechanism, used here solely for qualitative separation.

Finally, potentials in the uniform closure of the given class with $\|q\|_\infty\ge c$ form a compact set by equicontinuity. Each has a nonzero reading in the window at $k_1$. Open neighborhoods on which that particular reading stays above half its value in modulus cover this set. A finite subcover gives finitely many readings and a common strictly positive floor for their maximum. On this set both desired inequalities now follow by the a priori bound. On $\|q\|_\infty\le c$ the original list suffices. The finite subcover is used only **away** from zero. At zero a compactness argument alone would give neither the finite list nor the power.

This conclusion concerns a real energy-independent Schrödinger potential. The same unknown must appear at both frequencies. The proof does not automatically apply to a refractive contrast multiplied by $k^2$, phased differences between two unknown scatterers, or an experiment without the permitted directional pairs.
