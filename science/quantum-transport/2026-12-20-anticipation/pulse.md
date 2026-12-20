# Quantitative signatures of a voltage pulse

## 1. The two responses

Use the unit-temperature full swap in [the nonlinear theorem](nonlinear.md), with one floating channel of density $N>0$. First take an arbitrary smooth nonzero voltage drive $U$ supported on a compact subset of $[0,\infty)$. Write
$$
  a=1/(48\pi^2),\quad c=\pi^2/3,\quad
  A=Nc/a,\qquad B=v/(4a),\qquad
  r(t)=\frac1N\int_{-\infty}^t e^{-(t-s)/N}U(s)\,ds .
$$
Here $v$ is the variance of the incident profile in that theorem. The particle equation gives probe potential $r$ both in the confined whole-line solution and from causal equilibrium data. Set $f=(U-r)^2/v$ and $z=T^{-1/2}$. The temperature equation is
$$
      z''=A z^{-4}z'+B[(1+f)z-z^{-3}].                         \tag{1}
$$
The forcing $f$ vanishes before zero and decays exponentially after the drive. It does not vanish identically since $N r'=U-r$.

We give an explicit lower bound on the confined temperature signal before the drive, a threshold time bound for the causal solution, and asymptotically exact predictions for pulses of small amplitude. All statements concern the instantaneous flux and unbounded continuum model of (1). They do not assert that a laboratory thermometer follows that law.

## 2. Before the drive, using only the applied voltage

Put
$$
  m=(1+4\|U\|_\infty^2/v)^{-1/4},\qquad
  C_+=A m^{-4},\qquad D_+=B(1+m^{-1}+m^{-2}+m^{-3}).
$$
Define positive rates by
$$
 \lambda_+^2=C_+\lambda_++D_+,\qquad
 \rho_+^2+A\rho_+=D_+,\qquad
 \lambda^2=A\lambda+4B,\qquad
 \rho_-^2+C_+\rho_-=4B .
$$
For every $t\le0$ the confined solution obeys
$$
 \boxed{\displaystyle T(t)-1\ge
   \frac{2 Bm\,e^{\lambda_+ t}}{v(\lambda_++\rho_+)}
       \left(\frac{N\lambda_+}{2+N\lambda_+}\right)^2
            \int_0^\infty e^{-\lambda_+ s}U(s)^2\,ds .}           \tag{2}
$$
For instance if $|U|\ge U_0$ throughout $[t_0,t_0+d]$, the integral is at least $U_0^2 e^{-\lambda_+ t_0}(1-e^{-\lambda_+ d})/\lambda_+$. Thus the right side can be compared directly with an assumed temperature resolution. The exponential suppression over a finite gap can be severe.

To prove (2), note $m\le z\le1$ by the confined bounds in the nonlinear theorem, since $|r|\le\|U\|_\infty$. With $x=1-z$ equation (1) becomes
$$
 \mathcal L x=Bfz,\qquad
 \mathcal L=-\partial_t^2+C(t)\partial_t+D(t),\qquad
 C=A z^{-4},\qquad D=B\sum_{j=0}^3 z^{-j}.
$$
In particular $A\le C\le C_+$ and $4B\le D\le D_+$. For positive $p,r_0$ define
$$
 G_{p,r_0}(t,s)=\frac1{p+r_0}\begin{cases}
      e^{p(t-s)},&t\le s,\\
      e^{-r_0(t-s)},&t>s .
 \end{cases}
$$
The negative of the jump in the first derivative is one. Direct substitution on either side gives
$$
    \mathcal L_t G_{\lambda_+,\rho_+}\le\delta_s,\qquad
    \mathcal L_t G_{\lambda,\rho_-}\ge\delta_s .
$$
Consequently on the entire line
$$
  Bm\int G_{\lambda_+,\rho_+}(t,s) f(s)\,ds
      \ \le\ x(t)\ \le\
  B\int G_{\lambda,\rho_-}(t,s) f(s)\,ds .                        \tag{3}
$$
Indeed the integrals are bounded and twice continuously differentiable. A bounded function with nonnegative $\mathcal L$ is nonnegative. Add $\eta\cosh(\epsilon t)$ with $\epsilon>0$ small enough that its image is positive. The sum goes to positive infinity at both ends and cannot have a negative minimum. Then send $\eta\downarrow0$.

For any $p>0$,
$$
 \int e^{-ps}(U-r)^2\,ds
      =\int e^{-ps}U^2\,ds-(1+Np)\int e^{-ps}r^2\,ds .
$$
This follows by $U=N r'+r$ and integration by parts. Cauchy–Schwarz applied to the identity $\int e^{-ps} Ur=(1+Np/2)\int e^{-ps}r^2$ gives
$$
 \left(\frac{Np}{2+Np}\right)^2\int e^{-ps}U^2\,ds
 \le\int e^{-ps}(U-r)^2\,ds\le\int e^{-ps}U^2\,ds .
$$
Together with (3) and $T-1\ge2x$ this proves (2).

## 3. Cooling from a causal start

Use $z(0)=1,z'(0)=0$. The region $z\ge1,z'\ge0$ is forward invariant. This follows from (1) at the two boundary faces and local uniqueness, or the first-order integral equations with nonnegative right sides there. The solution exists globally, since the right side grows at most linearly there. Put $\omega=\sqrt B$. From $z-z^{-3}\ge z-1$ and the positive Green function of the initial value problem,
$$
     z(t)\ge1+\omega\int_0^t\sinh(\omega(t-s))f(s)\,ds .
$$
For any $S>0$ with $F_S=\int_0^S f(s)\,ds>0$, the first time $t_\tau$ that $T$ drops to $\tau\in(0,1)$ satisfies
$$
             t_\tau\le S+\omega^{-1}\operatorname{arsinh}
                     \frac{\tau^{-1/2}-1}{\omega F_S}.           \tag{4}
$$
The exact asymptotic is
$$
     T(t)\sim a_+^{-2}e^{-2\omega t},\quad
     a_+=\tfrac12+\frac1{2\omega}\int_0^\infty e^{-\omega s}
            (A z^{-4}z'+Bfz-Bz^{-3})(s)\,ds>0 .
$$
Indeed $\int_0^\infty z^{-4}z'\le1/3$. Variation of constants for $z''-Bz$ bounds $e^{-\omega t}z(t)$ by a constant plus its convolution integral against $f$ in the form $C\int_0^t f(s)e^{-\omega s}z(s)\,ds$. Grönwall and integrability of $f$ give a uniform bound. Now the weighted inhomogeneity is absolutely integrable. The same formula and dominated convergence yield the displayed limit of $e^{-\omega t}z(t)$, positive by the previous lower bound. In particular cooling to zero takes infinite time.

## 4. Small pulses and a sharp delay

Fix the shape $U$ above and drive instead by $\epsilon U$, $\epsilon>0$. The forcing in (1) is now $\epsilon^2 f$ with $f$ still computed from the unscaled shape. Define
$$
           \rho=\lambda-A>0,\qquad
           H=\frac{B}{\lambda+\rho}\int_0^\infty e^{-\lambda s} f(s)\,ds>0.
$$
Two different observations give the same coefficient $H$.
* At each fixed $t\le0$ the confined temperature satisfies
$$
                  T(t)-1=2H\epsilon^2 e^{\lambda t}+o(\epsilon^2).
$$
  This follows by squeezing in (3), since $m\to1$ and both pairs of rates tend to $(\lambda,\rho)$.
* For the causal start and every fixed $0<\tau<1$,
$$
 \boxed{\displaystyle
     t_\tau=\frac{2}{\lambda}\log(1/\epsilon)
               -\frac1\lambda\log H+s_\tau+o(1).}                \tag{5}
$$
  Here $s_\tau$ depends only on $A,B,\tau$. It is the unique time when the unforced solution normalized below reaches $z=\tau^{-1/2}$. For example halving a sufficiently small pulse amplitude adds $(2/\lambda)\log 2+o(1)$ to the cooling delay.

We prove (5). For the causal solution let $x=z-1\ge0$. Both $x,x'$ are nonnegative and
$$
 x''-A x'-4B x=\epsilon^2 B f+\mathcal R,\qquad
 |\mathcal R|\le C\big[x^2+x x'+\epsilon^2 f x\big]
$$
for $0\le x\le1$. The homogeneous rates are $\lambda,-\rho$. The Green function for zero initial conditions is
$(e^{\lambda t}-e^{-\rho t})/(\lambda+\rho)$ at $t\ge0$. It and its derivative are bounded by $C_1 e^{\lambda t}$. Consequently, uniformly while $\epsilon^2 e^{\lambda t}\le c_0$ for a sufficiently small fixed $c_0$,
$$
  x+x'\le C_2\epsilon^2e^{\lambda t},\qquad
  (x,x')=\epsilon^2(X,X')+O(\epsilon^4e^{2\lambda t}),
$$
where $X$ is the zero-data convolution of the displayed Green function with $B f$. Indeed under the first estimate the remainder convolution and its derivative are bounded by $C_3(1+C_2)^2\epsilon^4 e^{2\lambda t}$ using boundedness of $f$. Take $C_2$ larger than twice the linear coefficient bound and then $c_0$ small. This improves the estimate strictly and proves it by continuation from time zero. Dominated convergence gives $e^{-\lambda t}(X,X')\to H(1,\lambda)$.

Translate time by $t_0=-\lambda^{-1}\log(\epsilon^2 H)$. On every bounded interval in the translated coordinate $s=t-t_0$ the solutions are uniformly bounded with two derivatives. Indeed on sufficiently negative intervals use the estimates just obtained. Continue forward over any fixed time length by linear growth on $z\ge1,z'\ge0$. Along subsequences they converge in $C^1$ locally on the whole line to an unforced solution $z_*(s)$ of (1), with
$$
          (z_*-1,z_*')=e^{\lambda s}(1,\lambda)+O(e^{2\lambda s})
                              \qquad(s\to-\infty).
$$
This normalization determines the solution uniquely. In fact the difference of two such solutions and their derivatives is $O(e^{2\lambda s})$ at $-\infty$. Write its zero-data integral formula starting at $-\infty$, justified by the linear propagator bound $C e^{\lambda(s-u)}$ for $u\le s$. The unforced nonlinear remainder has Lipschitz constant $O(e^{\lambda u})$ between the two states at negative $u$. Thus in the norm $\sup_{s\le s_0} e^{-2\lambda s}(|\Delta z|+|\Delta z'|)$ the difference is bounded by $C e^{\lambda s_0}$ times itself. For sufficiently negative $s_0$ the difference vanishes. Ordinary uniqueness extends equality forward.

It follows that the full translated family converges. The limiting solution has $z_*>1$ and $z_*'>0$ initially near $-\infty$, hence everywhere, with $z_*''>0$ and $z_*\to\infty$ forward. Uniform convergence across the unique crossing of $\tau^{-1/2}$ and monotonicity prove (5).

This is an AI-assisted derivation for independent review.
