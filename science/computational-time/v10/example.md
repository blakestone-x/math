# A nonrotational test with an unknown boundary force

A cavity whose angular length element varies by 28 percent from its mean also has a varying ground-state normal derivative. Can one separate the two effects, and see the potential behind them? In a manufactured test at a single radius, the first three terms of the shape Hessian give three distinct pieces of information. A fit to synthetic data separates the angular length and the boundary potential with small errors, but deliberately perturbing one frequency exposes severe noise sensitivity.

![Angular length, boundary potential and maximum recovery errors on narrowing windows.](probe.png)

Panels A and B use only the second variations, the unperturbed eigenvalue and the known unit curvature of this particular test circle. Panel C also uses the first variation. The horizontal coordinate in A and B is the initial geodesic direction, shown over one 90-degree period. Open circles show every fifth one of 120 estimates. Panel C shows maximum errors over all 120 directions. This is a finite test of the boundary calculation in the [local analysis](local.md). It does not test a full integration in radius.

## 1. A manufactured ground state

Use geodesic polar coordinates on a disk, with metric
$$
 dr^2+h(r,\theta)^2 d\theta^2,\qquad
 h=r(1+0.28\chi(r)\cos4\theta).
$$
Choose a smooth nondecreasing cutoff $\chi$ equal to zero up to radius $0.3$ and one from $r_0=0.55$ onwards. Gaussian curvature $-h_{rr}/h$ varies with angle in the transition. The center is smooth and radial lines have length coordinate $r$. In the outer collar the angle
$$
 \phi=\theta+0.07\sin4\theta-\pi/8,\qquad
 H=\phi'=1+0.28\cos4\theta
$$
makes the metric $dr^2+r^2 d\phi^2$. The unit circle has length element $H\,d\theta$ and geodesic curvature one. Its labeled directions still remember the angular distortion accumulated in the interior.

Take $j$ the first positive zero of $J_0$ and put
$$
 u=C J_0(jr)(1+0.25\chi(r)\cos4\phi),\qquad
 V=j^2+\Delta_g u/u .
$$
Here $C$ normalizes the positive eigenfunction. Near the unit boundary the quotient extends smoothly since $V=q(\phi)/r^2$, with
$$
 b(\phi)=1+0.25\cos4\phi,\qquad q=b''/b=16(1/b-1).
$$
Thus the lowest eigenvalue is $j^2$, with outward derivative $-c b$, $c=-CjJ_0'(j)>0$. The unknown constant $c^2$ cancels from the inversion. Extend the collar slightly to allow both signs of the perturbation.

## 2. Computing the forward responses by separation in the collar

Let $a(\theta)$ be smooth, real, and periodic under quarter-turns. Take integer $n\equiv2\pmod4$. Write $\lambda'[\rho]$ and $\lambda''[\rho]$ for the derivatives of the first eigenvalue along $r=1+\epsilon\rho(\theta)$. Use the following common normalization.
$$
 A=-\frac{\lambda'[a^2]}{2\pi c^2},\qquad
 B_n=\frac{\lambda''[a\cos n\theta]+\lambda''[a\sin n\theta]}{4\pi c^2}.
$$
The factor $c^2$ could be omitted in both. Denote uniform angular averages by brackets with the corresponding angle as subscript. The first derivatives on both oscillatory tests vanish by quarter-turn antisymmetry. The shape derivative identities give
$$
 A=\langle H b^2 a^2\rangle_\theta,\qquad
 B_n=\langle\overline z\,\mathcal D z\rangle_\phi+A/2,\qquad
 z=b(\phi)a(\theta)e^{in\theta}.
$$
Here $\mathcal D$ takes prescribed boundary values to the outer normal derivative for $-\Delta_g+V-j^2$ on the antisymmetric sector. This sector excludes the ground state. The two real tests combine into a complex quadratic form. The curvature contribution has sign plus for the stated radial graph convention.

We bracket the unknown disk response using only the collar. In the inner disk a function $v$ with prescribed trace satisfies the identity
$$
 \int_{r<r_0} (|\nabla v|^2+(V-j^2)|v|^2)\,d\mathrm{vol}
 =\int_{r<r_0} u^2|\nabla(v/u)|^2\,d\mathrm{vol}
    +\beta\int_{r=r_0}|v|^2\,dS,qquad
 \beta=jJ_0'(jr_0)/J_0(jr_0).
$$
Drop the nonnegative volume term. Minimizing in the collar then gives the lower response with inner condition $\partial_r v=\beta v$. For the upper response use zero extension from the collar, imposing zero inner trace. The variational principle applies because variations of zero outer trace give a positive form in the sector. For the lower comparison this follows also by the ground-state substitution in the collar, with the inner term canceled and equality excluded by antisymmetry.

The angular operator is $T=-\partial_\phi^2+q$. It is strictly positive in the sector by the same substitution with $b$. For each eigenvalue $\nu^2$ of $T$ put
$$
 \begin{gathered}
 p(r)=J_\nu(jr)/J_\nu(j),\qquad d(r)=rp'(r)/p(r),\\
 I=\int_{r_0}^1(p(r_0)/p(r))^2\,dr/r,\quad G=d(r_0)-r_0\beta .
 \end{gathered}
$$
Comparison with the order-zero eigenvalue gives $p>0$. Using $p(r)\int_r^1 ds/(sp(s)^2)$ as second solution gives the two outer derivative multipliers
$$
 d_-=d(1)-p(r_0)^2 G/(1-GI),\qquad
 d_+=d(1)+p(r_0)^2/I .
$$
The denominator in the first expression is nonzero by positivity of the homogeneous comparison problem. Thus the comparison forms are diagonal in the angular eigenbasis. This gives forward calculations independent of fitting the high-frequency expansion. The shape variation identities themselves are assumed throughout. We do not simulate a physical experiment or evaluate finite differences of deformed-domain eigenvalues.

## 3. Why three terms separate the effects in this example

For each fixed envelope the prediction is
$$
 B_n=n\langle b^2a^2\rangle_\theta
       +\frac12\langle H b^2 a^2\rangle_\theta
       +\frac1{2n}\langle H^2 b^2 a^2(q-j^2)\rangle_\theta+O_a(n^{-2}).
$$
Here is a direct check in this geometry. The Bessel series with the leading power removed is $1-j^2r^2/(4(\nu+1))+O(\nu^{-2})$ with its first derivative on the collar. Hence $p(r_0)=O(r_0^\nu)$, $I\sim1/(2\nu)$, $G\sim\nu$ and both multipliers are $\nu-j^2/(2\nu)+O(\nu^{-2})$. In the last estimate the error as a quadratic form is bounded by a constant times $T^{-1}$.

For completeness put $D=-i\partial_\phi$, $s=d\theta/d\phi=1/H$, and $L=T$ or $D^2$ in this sector. An approximation to $(L+t)^{-1}z$ for $t\ge0$ is $w=z/(n^2s^2+t)$. Applying $L+t$ gives residual norm $O(n/(n^2+t))$ by differentiating the smooth amplitude. Thus the inverse error is $O(n/((n^2+t)(1+t)))$ by positivity. At $t=0$, pairing the residual with the exact solution gives $\langle z,T^{-1}z\rangle=O(n^{-2})$. Inner products here use normalized angular measure.

By the scalar square-root integral formula and the resolvent identity the quadratic form of $\sqrt T-|D|$ equals
$$
 \frac1\pi\int_0^\infty\sqrt t\,
  \langle (T+t)^{-1}z,q(D^2+t)^{-1}z\rangle\,dt .
$$
Replacing each inverse solution by $w$ costs $O(n^{-2})$. The two error integrands are bounded by constants times
$\sqrt t(n/(1+t)+n^2/(1+t)^2)/(n^2+t)^2$, which gives this bound after splitting at $n^2$. The main term is $\langle q|z|^2/s\rangle_\phi/(2n)$. Likewise the form of $T^{-1/2}$ uses $t^{-1/2}/\pi$ and one resolvent. Pairing the residual with the exact solution costs at most a constant times
$$
 \int_0^\infty t^{-1/2}\frac{n}{(n^2+t)^2}
                    \left(1+\frac n{1+t}\right)dt=O(n^{-2}),
$$
so the main term is $\langle |z|^2/s\rangle_\phi/n$. Negative Fourier coefficients of $z$ at index $-p$ are $O_N((n+p)^{-N})$ for every $N$ by integration by parts since $s>0$. Thus $|D|$ can be replaced by $D$ in this quadratic form to arbitrary order. The real amplitude gives $\langle z,Dz\rangle=n\langle b^2a^2\rangle_\theta$. Converting the other averages to $\theta$ proves the expansion for both comparison forms, hence for the true response.

## 4. Numerical results and sensitivity

[The program](example_check.py) diagonalizes the Fourier compression of $T$ on indices $2\bmod4$ of magnitude below 2,496. It uses 8,192 angular quadrature nodes, 24 power-series corrections for the radial functions and 128 Gauss–Legendre nodes in log radius. A second calculation uses cutoffs 2,752 and 12,288. The plots and errors compare 120 equally spaced centers $\alpha$ over one quarter turn.

**Narrowing windows.** Use $a=\exp(\kappa(\cos(4(\theta-\alpha))-1))$, with $\kappa=l^2/(64\log l)$ for carrier pair $l,k$. The single estimate is $kA/B_k$. The pair estimate $(k-l)A/(B_k-B_l)$ cancels the curvature term. Use opposite comparison extremes when bounding the difference. The table reports the worse maximum absolute discrepancy of the two computed endpoints relative to $H(\alpha)$.

| Carriers | Single | Paired | Paired bracket width |
|---:|---:|---:|---:|
| 14, 30 | 0.09334 | 0.09172 | 0.00195 |
| 62, 126 | 0.01195 | 0.00718 | $2.14\times10^{-8}$ |
| 254, 510 | 0.00203 | 0.00056 | $1.16\times10^{-12}$ |
| 510, 1022 | 0.00092 | 0.00016 | $1.56\times10^{-14}$ |

The bracket widths are floating-point estimates. Radial factors exponentially small in angular order can round to zero. The smallest is at the scale of numerical resolution. The fixed-envelope expansion by itself gives no uniform asymptotic for these shrinking windows.

**Fixed windows, Hessian only.** Use $\kappa=16$ at eight frequencies 238, 302, 382, 474, 582, 726, 866 and 1022. For each center fit the upper responses by least squares with powers of $n/512$ from one down to minus four. After converting back to powers of $n$, take the first coefficient, twice the constant, and twice the inverse-frequency coefficient. Undo convolution with $a^2$ on harmonics $4p$, $|p|\le12$, by dividing each discrete Fourier coefficient by $e^{-32}I_{|p|}(32)$, where $I_p$ is the modified Bessel function. These operations approximate
$$
             P=b^2,\qquad Q=H b^2,\qquad S=H^2 b^2(q-j^2).
$$
Recover $H=Q/P$ and $q=j^2+SP/Q^2$. A common unknown multiplicative calibration on all responses cancels.

The six-term fit has maximum absolute errors about $1.8\times10^{-7}$ in $H$ and $1.7\times10^{-4}$ in $V(1,\theta)=q$. Changing angular resolution moves the potential estimate by about $1.5\times10^{-6}$. Replacing the upper responses by the lower ones makes no detectable difference in this fit. Varying the number of fit terms from three to eight gives nonmonotone errors. The additional fitted powers are a numerical extrapolation, with no assumed certified remainder.

**Adverse result.** Multiply only the responses at the last carrier by $1+10^{-8}$ and refit. The recovered length moves by as much as $0.00175$ and the recovered potential by about **3.02**. Extracting the subleading signal can be extremely ill-conditioned. This stress test concerns one estimator. It gives no lower bound for every estimator.

Run the script with Python, NumPy and SciPy. Add the optional flag `--plot` with Matplotlib installed to regenerate the figure. All numerical values are diagnostics without certified arithmetic, discretization or truncation bounds.
