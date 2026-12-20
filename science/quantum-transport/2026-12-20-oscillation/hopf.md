# A reciprocal path with a stable autonomous oscillation

Use the [floating Fermi balances](../2026-12-19-bistability/roots.md) with the instantaneous flat-density inventory law, one unit of density per probe. In flux units the particle and energy inventories of a probe are
$$
           \mu,\qquad (\mu^2+cT^2)/2,\qquad c=\pi^2/3 .
$$
Each time derivative is minus the corresponding outgoing current. All temperatures are positive. This is an ideal instantaneous thermalization and storage model.

**Theorem.** Two floating probes are sufficient and necessary for a nonconstant periodic orbit in this model with fixed leads and static scattering. With two probes, a reciprocal one-mode path has a supercritical Hopf bifurcation and an attracting periodic orbit. A symmetric rational four-port with six simple determinant poles can also have an attracting periodic orbit, even under an arbitrarily small uniform bound on total off-diagonal transmission per port.

The finite-interval example has two leads $L,R$ and two probes $A,B$. Set $T_L=T_R=2$, $\mu_L=-M$, $\mu_R=M$. Each listed gate is a deterministic swap on the interval of **full** width shown. Elsewhere reflect. At zero energy two disjoint pairs swap simultaneously.

| Pair | Center | Width |
|---|---:|---:|
| $L,A$ | $0$ | $0.001834$ |
| $L,A$ | $2$ | $0.000684$ |
| $A,B$ | $-10$ | $0.2$ |
| $A,B$ | $10$ | $0.2$ |
| $B,R$ | $-2$ | $0.000684$ |
| $B,R$ | $0$ | $0.001834$ |

The circuit is independent of $M$. The Hopf point satisfies
$$
                    |M_*-6.00075553429678|<10^{-8}.
$$
Every sufficiently small **constant** $M-M_*>0$ gives an orbitally exponentially attracting cycle. Both probe temperatures and both chemical potentials oscillate, and so does the terminal current. Both temperatures stay below the common lead temperature and the probe potentials stay strictly between the lead potentials. This device consumes electrical work.

## 1. Two invariant linear blocks

Put $F(t)=(1+e^t)^{-1}$, $g=F(1-F)$ and $u=2$. Write the state of $A$ as
$$
 X=-\mu_A-u,\quad Y=(\mu_A^2+c T_A^2-u^2-c)/2,
 \quad m=u+X,\quad T=\sqrt{1+(2Y-2uX-X^2)/c}.
$$
Use the same coordinates for $B$ after reflecting its chemical potential. Reflection of energy and potentials complements occupations. This and the mirrored swaps make the vector field equivariant under exchange of the two coordinate pairs. Consequently equality of these pairs defines an invariant plane. There $\mu_B=m$, $\mu_A=-m$, and $T_A=T_B=T$. At each point on the plane, the derivative separates into the block of equal perturbations and the block of opposite perturbations.

Take $x=10$, $y=2$, $w_0=0.00917$, $w=0.00342$, $\epsilon=0.2$, $s=g(8)$. Use time $\epsilon s$ times the original time. For $t$ uniform on $[-1,1]$ write
$$
 E_0=\epsilon w_0t/2,\qquad E_y=y+\epsilon wt/2,\qquad
 E_x=x+\epsilon t/2.
$$
Use angle brackets for this average. Write $f(E)=F((m+E)/T)$, $l(E)=F((M+E)/2)$, and
$$
             v=w_0(f(E_0)-l(E_0)),\qquad j=w(f(E_y)-l(E_y)).
$$
On the invariant plane the exact two-dimensional vector field is
$$
 \mathcal F(X,Y,M)=\frac1s\left\langle
 \begin{pmatrix}
  v+j+2(f(E_x)+f(-E_x)-1)\\
  -E_0v-E_y j
 \end{pmatrix}\right\rangle .                                     \tag{1}
$$
Indeed $f_B(E)=1-f(-E)$, so the internal difference is even. Its energy moment vanishes. In the transverse block a state variation $\delta f(E)$ of probe $A$ instead gives an internal difference variation $\delta f(E)-\delta f(-E)$, which is odd. Thus the transverse derivative acts by differentiating the external terms of (1) normally and replacing the internal column by
$$
               \binom{0}{-2E_x(\delta f(E_x)-\delta f(-E_x))}
$$
inside the average. These formulas require no elimination of a fast variable.

## 2. Locating and classifying the Hopf point

Let $J=D_{X,Y}\mathcal F$ and solve
$$
                 \mathcal F=0,\qquad \operatorname{tr}J=0.        \tag{2}
$$
The [integer interval checker](bands.py) proves a unique solution in the closed maximum-norm box of radius $10^{-8}$ centered at
$$
    (-0.00034294467008,-0.00127704420533,6.00075553429678) .
$$
Use the inverse of the midpoint matrix of the enclosed derivative of (2) as a fixed preconditioner. The identity minus the preconditioned residual has Lipschitz bound below $0.000087$, and its center displacement divided by the radius is below $0.000107$. It is therefore a contraction of the box into its interior.

At that solution the transverse block has trace in $(-58,-57)$ and determinant in $(191,192)$. Both transverse eigenvalues have negative real parts. The equal block has eigenvalues $\pm i\omega$ with $1.79616<\omega=\sqrt{\det J}<1.79617$. In particular the equilibrium continues smoothly in $M$. Its critical real-part slope is
$$
 \gamma=\tfrac12\nabla_{X,Y}(\operatorname{tr}J)\cdot
                (-J^{-1}\partial_M\mathcal F)
           \in(0.61955,0.61957).
$$
There is no direct $M$ derivative of $J$ since the lead terms in (1) are additive.

Write $a=J_{11}$, $b=J_{12}\ne0$. Translate the solution to zero and use $p=\delta X$, $q=-(a\,\delta X+b\,\delta Y)/\omega$. The planar system at criticality becomes
$$
           p'=-\omega q+U(p,q),\qquad q'=\omega p+V(p,q),
$$
with nonlinear terms starting in degree two. All derivatives in the following first Lyapunov coefficient are at the origin.
$$
\begin{aligned}
16\ell={}&U_{ppp}+U_{pqq}+V_{ppq}+V_{qqq}\\
 &+\big[U_{pq}(U_{pp}+U_{qq})-V_{pq}(V_{pp}+V_{qq})
              -U_{pp}V_{pp}+U_{qq}V_{qq}\big]/\omega .
\end{aligned}
$$
The checker gives $-4.493<\ell<-4.492$.

For completeness, in polar coordinates let $e=(\cos\theta,\sin\theta)$, $e^\perp=(-\sin\theta,\cos\theta)$. Let $N_i$ be the degree-$i$ part of $(U,V)$ evaluated at $e$, and set $A=e\cdot N_2$, $B=e\cdot N_3$, $C=e^\perp\cdot N_2$. Then
$$
 \frac{dr}{d\theta}=r^2 A/\omega+
             r^3(B/\omega-AC/\omega^2)+O(r^4).
$$
The mean of $A$ vanishes by oddness, so iterating the quadratic term gives zero net cubic term over one turn too. Averaging $B-AC/\omega$ gives the displayed $\ell$, using the circle means of $\cos^4\theta$, $\cos^2\theta\sin^2\theta$, $\cos^6\theta$ and $\cos^4\theta\sin^2\theta$, respectively $3/8,1/8,5/16,1/16$.

Center at the smoothly continued equilibrium and set $\nu=M-M_*$. The return displacement on the positive $p$ ray has expansion
$$
 \frac{2\pi r}{\omega}
       \big[\gamma\nu+\ell r^2+O(\nu^2+|\nu|r+r^3)\big].
$$
Indeed the linear return multiplier is the exponential of the real part times the linear period. The radial equation in angle is smooth near zero since the angular speed stays positive. The implicit function theorem after dividing by $r$ gives $\nu=-(\ell/\gamma)r^2+O(r^3)$, increasing for small positive $r$. The radial multiplier is $1+4\pi\ell r^2/\omega+O(r^3)$, strictly inside the unit circle. The transverse multipliers approach those of the stable transverse block over one linear period. The resulting cycles are therefore hyperbolic and attracting in all four variables.

The small orbit surrounds the equilibrium in the invariant plane. Both $m$ and $T$ have nonzero gradients there. The terminal particle current $I_L=-\epsilon\langle v+j\rangle$ has nonzero derivative in $m$ at fixed temperature by strict decrease of $F$. Therefore each quantity varies around the orbit. At equilibrium $\langle v+j\rangle>0$ by (1) since $m>0$ and $f(E)+f(-E)<1$. For sufficiently small positive $\nu$ the current stays strictly negative. The other terminal current is its opposite by symmetry, giving negative output $2M I_L$.

One floating probe could not do this. In its affine logit coordinates the residual vector has symmetric derivative, being a sum of integrals of the outer product of $(1,E)$ with itself times a scalar. This remains true for directional routing with fixed leads. On the convex positive-slope domain it has a potential. The positive definite inventory matrix makes the derivative of that potential strictly positive away from zeros under the dynamics $G\dot z=R$. A nonconstant periodic solution is impossible.

## 3. Replaying the rigorous test

Run Python 3 with assertions enabled.

~~~sh
python3 -B bands.py
~~~

The [output](bands.txt) uses integer arithmetic rounded outward to multiples of $10^{-42}$, including integer square root for positive radicals. The Machin formula for $\pi$ uses alternating sums of 50 and 51 terms. For $e$ use the sum through order 50 with remainder below $2/51!$. At the integration nodes, exponential arguments are an integer plus a remainder of modulus below $1/4$. Degree 24 in that remainder costs below $10^{-39}$ by the exponential Taylor bound.

For a state direction $(P,Q)$ write
$$
 R=2(Q-mP)/(cT^2),\qquad S=-P^2/(cT^2).
$$
Along this direction the probe logit at energy $E$ becomes
$$
   ((m+E)/T+\xi P/T)(1+R\xi+S\xi^2)^{-1/2}.
$$
The script expands through degree three in $\xi$ by the binomial formula, then uses $F'=-g$, $F''=g(1-2F)$ and $F'''=-g(1-6g)$. The linear and quadratic coefficients give the derivative of (2). Mixed derivatives for the Lyapunov test come from directions $(1,1)$ and $(1,-1)$ together with the two coordinate axes in the planar normal coordinates.

For the averages use a positive rational 33-node rule on $[-1,1]$. The weights are exact integrals of Lagrange polynomials divided by two, checked for positivity and exactness through degree 32. The following bound justifies the common quadrature padding $10^{-14}$.

On the complex disk $|t|\le10$ every listed energy has $|E|\le11$ and $|\Im E|\le1$. Throughout the box $0.95<T<1.05$ and $1.95<m<2.05$. All Fermi arguments have imaginary part of modulus below $\pi/2$. The occupations and vacancies therefore have modulus at most one. For all sampled directions the script checks $|P|,|Q|\le4$. Hence $|R|<10$, $|S|<6$. The three positive-degree logit coefficients have moduli below $80,610,5400$ by the binomial formula. The three resulting occupation coefficients are bounded by $10^6$ using the displayed derivatives. In particular every scalar integrand averaged by the checker, including energy factors and division by $s>0.0003$, is bounded by $10^{15}$ on the disk. The Taylor tail beyond degree 32 on $[-1,1]$ is at most $10^{15}10^{-33}/(1-1/10)$ by Cauchy's estimate. Twice this bounds the error since both averages are positive and normalized.

## 4. A numerical cycle at fixed bias

The optional [shooting test](orbit.py) uses NumPy and SciPy, separate 16-node Gauss–Legendre integration on each band, and a transverse section at the equilibrium energy inventory. Run it with

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B orbit.py
~~~

At $M=6.01$ it finds the following [numerical orbit](orbit.txt).

| Quantity | Approximate value |
|---|---:|
| Initial $(X,Y)$ on the section | $(0.0355811,0.0014575)$ |
| Period in scaled time | $3.51232$ |
| Period in the original flux units | $52385.55$ |
| Radial multiplier | $0.96056$ |
| Larger transverse multiplier in modulus | $0.00000383$ |
| Sampled $\mu_B$ range | $1.96486$ to $2.03614$ |
| Sampled common probe temperature range | $0.97808$ to $1.02045$ |
| Sampled left particle current range | $-0.00014811$ to $-0.00011565$ |

The smaller transverse multiplier is below reliable relative numerical resolution. This is a diagnostic beyond the local theorem. A separate [annular enclosure](annulus.md) proves a stable cycle at this precise voltage. No certified lower bound on the width of the attracting branch in $M$ is implied.

## 5. Six simple poles with weak transmission

For this separate realization start with point contacts at the same energies and weights $1$ at each of $\pm x$. At zero and $y$ on the left, mirrored for the right, take respectively
$$
\begin{aligned}
 w_0&=\frac{2[F(x-u)-F(x+u)]}{F(u)-F(3)},\\
 w_*&=-\frac{
 w_0(u^2+c)g(u)+2\sum_{\pm}(u^2+c\pm ux)g(u\pm x)}
 {((u+y)^2+c)g(u+y)} .
\end{aligned}
$$
Both are strictly positive. Use (1) with these weights and all energies fixed at the centers. At $M=6$, $X=Y=0$ both components vanish. The trace vanishes by the formula for $w_*$. The same derivative and return calculation, now without quadrature, gives
$$
 \omega\in(1.79,1.80),\qquad \gamma\in(0.619,0.620),
                 \qquad \ell\in(-4.50,-4.49).
$$
The transverse trace is below $-57$ and the transverse determinant exceeds $191$. Run [the point checker](hopf.py) for the [enclosures](hopf.txt). The bias slope is the last line. The additional slope reported earlier in that log corresponds to replacing $w_*$ by $(1-\nu)w_*$ at $M=6$.

Fix a sufficiently small positive bias increment, giving a hyperbolic attracting periodic orbit. Separate the two zero-energy contacts by shifting them to opposite sufficiently small nonzero energies. This small smooth perturbation preserves the hyperbolic cycle. Indeed the fixed point on a transverse section continues under sufficiently small $C^1$ perturbations of the vector field by invertibility of identity minus the return derivative, and its nontrivial multipliers stay inside the unit circle.

Now use the [six-row weak resonance construction](../2026-12-20-multistability/poles.md) at these distinct physical energies $z_j$. For an isolated pair with weight $w_j$ put entries $b w_j/d,b w_j$ at its two ports in a row $X_j$, zero elsewhere, with $b=(1+d)/2$ and small $d>0$. For small $\lambda>0$ take
$$
 V_{ji}=\sqrt{\lambda X_{ji}/(2\pi)},\qquad
 S(z)=I-2iV^{\mathsf T}(zI-\operatorname{diag}(z_j)+iVV^{\mathsf T})^{-1}V .
$$
The symmetric rational inner scattering matrix has six simple lower determinant poles by the distinct centers. By Sections 2 and 3 of the cited proof the total off-diagonal probability at any port is bounded uniformly by $4d/(1+d)^2+o(1)$. After division by $\lambda$, currents and their state derivatives converge uniformly on compact state neighborhoods to the point-contact quantities. This gives $C^1$ convergence of the rescaled inventory fields in a neighborhood of the cycle, since the temperatures stay positive. Hence the attracting cycle persists for sufficiently small $\lambda$. The resonance parameters and the bias are all held fixed during the oscillation.

This last construction gives no lower bound on frequency or signal strength as the couplings weaken. It does not establish that six poles are necessary. All conclusions concern the stated instantaneous probe dynamics.
