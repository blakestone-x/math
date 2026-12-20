# Two poles and a constant scattering term suffice for oscillation

Use the same four terminals, positive-temperature Fermi distributions and instantaneous flat unit-density equations as in [the three-site proof](three.md).

**Theorem.** Fix any distinct pair of positive-temperature lead states. With two floating probes, one mode per terminal, there exists a fixed symmetric rational inner scattering matrix with **two simple determinant poles** whose dynamics have a hyperbolic attracting periodic orbit and a hyperbolic unstable equilibrium. The outgoing particle current at the first lead is nonconstant on the cycle. The total probability for transmission to other ports can be uniformly as small as desired at every energy and input. The construction uses a constant scattering term at infinity, which may be arbitrarily close to the identity.

Let $T_H\ge T_C$. For unequal temperatures both probes can stay strictly between them on the two invariant sets, with temperatures arbitrarily near any chosen $T_C<s<T_H$. Hot heat input is positive throughout. At any nonzero voltage either sign of average power is possible at the same fixed leads. For equal temperatures the probes can stay arbitrarily close to that temperature and the design consumes power. Whenever the lead potentials differ the probe potentials can stay strictly between them. The choice of their common limiting potential is linked to the temperature.

The result uses spectral tails. The lower bound of [Section 1 of the three-site proof](three.md) rules out every oscillation when currents are carried on just two isolated energies, even with arbitrarily many probes. Here the constant term can cancel the far resonance's amplitude near the energy origin. A nonzero linear dependence on energy remains in that amplitude, giving a quadratic transmission profile in the scaled limit. We prove the estimates for this cancellation directly. We do not assert a useful lower bound on amplitude, frequency or power.

## 1. A pinned system

Let $F(x)=1/(1+e^x)$, $g=F(1-F)$ and $c=\pi^2/3$. Work in $E=\mu_*+\sigma x$, with $\mu_*,\sigma$ chosen in Section 2. Use a large fixed negative $r$ and $H_0=r^2+c$. The matrix
$$
    G=\begin{pmatrix}1&-r\\-r&H_0\end{pmatrix}
$$
is the flat-density capacity at logit $x$ in coordinates centered at $r$. Define
$$
 \begin{pmatrix}m&s_1\\s_1&t_1\end{pmatrix}
     =\int_{\mathbb R}(x+1)^2 g(x)
       \binom{1}{x-r}(1,x-r)\,dx .
$$
This matrix is positive definite, with $m=1+c$, $s_1=2c-rm$. Fix a number $\ell>0$ and set
$$
   n=m+\ell,\qquad
   \ell_0=-(c m+2c r)/H_0 >0.
$$
Thus $H_0 n+r s_1=H_0(\ell-\ell_0)$. In the proof $\ell$ is just below $\ell_0$.

Consider the three-variable system
$$
\begin{aligned}
 H_0 Y'&=-H_0 Y+s_1 X+t_1(Z-Y)-K(1-e^{-Y}),\\
 X'-rZ'&=-nX-s_1(Z-Y),\\
 -rX'+H_0Z'&=-s_1X-t_1(Z-Y)+K(1-e^{-Y}).
\end{aligned}                                                       \tag{1}
$$

### Linear crossing

At the origin its characteristic polynomial is
$$
 P(\lambda)=\lambda^3+A\lambda^2+B\lambda+C,\qquad
 A=a+K/H_0,\quad B=b+vK,\quad C=d,\quad v=(\ell-\ell_0)/c .
$$
Here $P_0(\lambda)=\lambda^3+a\lambda^2+b\lambda+d$ is the polynomial at $K=0$. Indeed the determinant
$$
 \det\begin{pmatrix}
 H_0(\lambda+1)+t_1+K&-s_1&-t_1\\
 -s_1&\lambda+n&s_1-r\lambda\\
 -t_1-K&s_1-r\lambda&H_0\lambda+t_1
 \end{pmatrix}
$$
divided by $c H_0$ has the asserted coefficients of $K$. All three roots of $P_0$ are negative real. The mass matrix is positive definite, and the constant matrix at $K=0$ has quadratic form
$$
        H_0Y^2+nX^2+2s_1 X(Z-Y)+t_1(Z-Y)^2>0
$$
away from zero. In particular $a,b,d>0$ and $ab>d$, also at $\ell=\ell_0$.

For $0<\ell<\ell_0$, $AB-C$ is quadratic in $K$ with negative leading coefficient and positive constant term. Its unique positive root $K_*$ has negative derivative there. At this crossing $P=(\lambda+A)(\lambda^2+\omega^2)$, with $\omega^2=B=d/A>0$, and the pair moves to the right at speed $-(AB-C)'/[2(A^2+B)]>0$. When $\ell\uparrow\ell_0$, the quadratic coefficient tends to zero while the linear coefficient tends to a strictly positive limit. Thus $K_*\to\infty$, $A\to\infty$ and $\omega\to0$.

### A supercritical crossing with nonconstant readout

The only nonlinear dependence in (1) is the scalar $1-e^{-Y}$ multiplied by a fixed vector. The rank-one determinant and cubic argument of [Section 2 of the three-site proof](three.md) applies, with response
$$
                   R(\lambda)=-1+P_0(\lambda)/P(\lambda).
$$
The normalized right eigenvector has $Y=1$, possible because when $Y=0$ the last two rows form a positive definite symmetric pencil at real nonnegative $\lambda$ and its generalized eigenvalues are negative real. Since $R(0)=0$, the resonant cubic is exactly
$$
  \frac{P_0(i\omega)}{2i\omega(A+i\omega)}
       \frac{P_0(2i\omega)}{2P(2i\omega)} .
$$
Use $P(2i\omega)=-3\omega^2(A+2i\omega)$ and $A=d/\omega^2$. As $\ell\uparrow\ell_0$ the two factors are
$$
 -\frac{i\omega}{2}+\frac{b\omega^2}{2d}+O(\omega^3),\qquad
 -\frac16-\frac{i b\omega}{3d}+O(\omega^2).
$$
Hence the real cubic is $-b\omega^2/(4d)+O(\omega^3)<0$ for $\ell$ close enough to $\ell_0$. Fixing such an $\ell$ and taking $K$ just above $K_*$ gives a hyperbolic attracting small cycle by the supercritical Hopf theorem. The origin is then hyperbolic and unstable.

For any fixed $0<\rho<1$ and $0<\theta<1$ we will observe
$$
        \mathcal O=\rho[rY'+nX+s_1(Z-Y)+rY]-\theta rY.            \tag{2}
$$
At the crossing, the normalized eigenvector satisfies
$$
   \frac1{K_*}\binom{X}{Z}
   =\left[
      \begin{pmatrix} n&s_1\\s_1&t_1\end{pmatrix}+i\omega G
     \right]^{-1}
       \binom{s_1/K_*}{1+t_1/K_*}.
$$
Here and below $\binom{X}{Z}$ denotes the column with entries $X,Z$. In particular $(X-rZ)/K_*$ tends to $-(s_1+r n)/(n t_1-s_1^2)$ evaluated at $\ell_0$, nonzero since there $s_1+r n=c s_1/H_0>0$. The coefficient of (2) on the eigenvector divided by $\omega K_*$ therefore has a nonzero limit, using $nX+s_1(Z-Y)=-i\omega(X-rZ)$ and $\omega K_*\to\infty$. This gives a nonzero leading harmonic on the small cycles for the specified successive choices.

## 2. Choice of reservoir scale

In physical energy let
$$
     U_l=\left(\mu_l,\,(\mu_l^2+cT_l^2)/2\right)
$$
for lead $l$. Fix $0<\theta<1$ and define $\mu_*,\sigma$ by
$$
  \left(\mu_*,(\mu_*^2+c\sigma^2)/2\right)
             =\theta U_H+(1-\theta)U_C,\qquad \sigma>0.           \tag{3}
$$
Thus $\sigma^2=\theta T_H^2+(1-\theta)T_C^2+
               \theta(1-\theta)(\mu_H-\mu_C)^2/c$.
For unequal temperatures choose $\theta$ giving $\sigma=s$ by continuity. In $E=\mu_*+\sigma x$, let $f_H,f_C$ be the lead occupations. For sufficiently large negative $r$ we have
$$
      f_H(r)<F(r)<f_C(r),\qquad \mu_*+\sigma r<\mu_H
$$
by the slopes of the logits. Choose it also with $\ell_0>0$. For equal temperatures first assume $\mu_H<\mu_C$. Fix a large negative $r$ as above for $\ell_0$ and with $\mu_C+T_C r<\mu_H$. Take $\theta>0$ sufficiently small. The hot logit at $r$ exceeds $r$ by strictness in the limit $\theta=0$. The cold logit is strictly below $r$ since $\mu_*<\mu_C$ and $\sigma>T_C$. This gives the same inequalities, and $\sigma$ can be arbitrarily close to the common temperature. Let $\rho=(F(r)-f_C(r))/(f_H(r)-f_C(r))$.

Write $L=(L_1,L_2)^\top$ for the integral of $(1,x-r)^\top(f_H-f_C)$ over $x$. It is nonzero by the flat-density moment formulas and distinct lead states. We require $L_2\ne0$. When the potentials agree it is automatically positive. Otherwise the dependence on $r$ is affine with nonzero slope, so one can vary $r$ slightly at fixed $\theta$. In addition choose $\ell$ sufficiently close to $\ell_0$ from below for Section 1, avoiding the possible single exception
$$
                     n L_2-s_1L_1=0 .
$$
Now fix a $K$ and cycle as in that section. By (3), the uniform exterior contact with hot fraction $\theta$ has the same two integrated moments as $F(x)$, with the common sea subtracted. Changing the hot fraction to $\theta+\eta$ adds $\eta L$ to its incoming moments.

## 3. The combination of point and continuous contacts

We first prescribe measures in the variable $x$ to give the desired limiting equations. For a large $Q$ put
$$
        z=Q^{1/4},\qquad f=r-Q,\qquad \gamma=Q^{-1/2}.
$$
Here $f$ without a subscript is the center of the far point contact. Choose real $t,q_B$ solving
$$
       nt+s_1 z=q_B L_1,\qquad
       s_1t+t_1 z+K=q_B L_2.
$$
The determinant is nonzero by Section 2. Set $q_A=q_B$. All three constants are $O(z)$.

Use logits centered at $r$,
$$
\begin{aligned}
  A:\ &a_A+b_A(x-r),& a_A&=r+V/Q,& b_A&=1+Y/Q,\\
  B:\ &a_B+b_B(x-r),& a_B&=r+(t+X)/Q,& b_B&=1+(z+Z)/Q .
\end{aligned}                                                       \tag{4}
$$
Use the following measures. They are auxiliary data for the limit in Sections 4–5, with no transmission bound imposed at this intermediate step.

| Site or density | Connection | Mass or density |
|:--|:--|:--|
| $r$ | $A$ to the leads, hot fraction $\rho$ | $h^{-2}$ |
| $r$ | $AB$ | $\ell/g(r)$ |
| $f$ | $AB$ | $w=K e^{-f}/Q^2$ |
| all $x$ | $AB$ | $(x+1)^2\,dx$ |
| all $x$ | $A$ to the leads, hot fraction $\theta+q_A/Q$ | $dx$ |
| all $x$ | $B$ to the leads, hot fraction $\theta-q_B/(\gamma Q)$ | $\gamma\,dx$ |

Both continuous hot fractions are strictly between zero and one for sufficiently large $Q$. The factor $h>0$ is a fixed small parameter. The sign of $q_A$ in the table is chosen to cancel the outgoing continuous and far currents at $A$.

### Currents

Let $P_i,S_i$ be the outgoing residuals with multipliers $1,x-r$ at either probe. On any fixed compact box of $V,Y,X,Z$, at fixed $h$, the following estimates hold in $C^1$ as $Q\to\infty$.

The continuous $AB$ moments from $A$, multiplied by $Q$, are
$$
    \begin{pmatrix}m&s_1\\s_1&t_1\end{pmatrix}
       \binom{t+X-V}{z+Z-Y}+o(1).
$$
Indeed the Fermi Taylor error integrates to $O((1+z)^2/Q)$ after this scaling, by the uniform exponential tails at slopes close to one. The same calculation for the two continuous exterior contacts gives scaled moments
$$
         -G\binom{V}{Y}-q_A L+o(1)
                \quad\text{and}\quad
         q_B L+o(1)
$$
respectively. For the second formula $\gamma(1+z)\to0$. The scaled particle currents from $A$ at the two contacts at $r$ are $-h^{-2}g(r)V+o(1)$ and $\ell(t+X-V)+o(1)$ with zero centered moments.

At $f$, the $A,B$ logits are $f+V/Q-Y$ and $f+(t+X)/Q-z-Z$ respectively. Expanding the vacancies gives the scaled particle and centered currents from $A$
$$
                    o(1),\qquad K e^{-Y}+o(1).
$$
Writing
$$
           U=n(X-V)+s_1(Z-Y),\qquad
           W=s_1(X-V)+t_1(Z-Y)-K(1-e^{-Y}),
$$
the cancellations in the two equations defining $t,q_B$ give
$$
\begin{aligned}
 QP_A&=-h^{-2}g(r)V+U-V+rY+o(1),\\
 QS_A&=W+rV-H_0Y+o(1),\\
 QP_B&=-U+o(1),\qquad
 QS_B=-W+o(1).
\end{aligned}                                                        \tag{5}
$$
The shifts of the two continuous hot fractions must have opposite signs for these identities.

### Dynamics

Divide inventories by $\sigma$ and work in time $t_{\rm phys}/\sigma$ for these auxiliary currents. For logit $a+b(x-r)$ the particle and centered energy inventories relative to the sea filled below $r$ are $-a/b,(a^2+c)/(2b^2)$ and their negative Jacobian is the capacity as in [the preceding proof](../2026-12-20-thermal-cycle/fixed-two.md). Both probe capacities tend to $G$ in $C^1$. Thus the limiting ordinary field at fixed $h$ is
$$
  G\binom{V'}{Y'}=\binom{-h^{-2}g(r)V+U-V+rY}{W+rV-H_0Y},
    \qquad G\binom{X'}{Z'}=\binom{-U}{-W}.                        \tag{6}
$$
Use $V,-rV+H_0Y,X,Z$ as coordinates. The first equation in fast time has derivative $-(G^{-1})_{11}g(r)<0$ at the critical graph $V=0$, and the other coordinates have bounded rates in ordinary time. The slow equations on that graph are precisely (1). By the normally attracting graph argument of [Section 4 of the two-probe proof](../2026-12-20-thermal-cycle/fixed-two.md), the indicated hyperbolic orbit and equilibrium persist in (6) for small positive $h$, with one additional stable direction. The motions converge in $C^1$ up to phase and period alignment as $h\to0$.

### Lead measurement

Consider the hot particle current multiplied by $Q$, modulo constants independent of state. The continuous lead contacts contribute $\theta(V-rY)+o(1)$ from $A$ and $o(1)$ from $B$, by the particle inventory formula. The pin gives $\rho h^{-2}g(r)V+o(1)$. On the invariant cycles of (6), first use the first row to represent
$$
          h^{-2}g(r)V=U-V+rY-V'+rY'.
$$
As $h\to0$ we recover (2), which has a strict difference at two phases. Consequently for fixed small enough $h$ the limiting signal on (6) varies. At that fixed $h$, without multiplying by $Q$, the pin contributes
$$
                  h^{-2}\rho[f_H(r)-F(r)]+o(1)
$$
to the hot particle current. It supplies positive hot heat because the site lies below $\mu_H$. The continuous lead contributions to both observables are bounded independently of small $h$ on the compact state neighborhoods. Fix $h$ small enough for the strictly negative particle and strictly positive heat signs to hold alongside the signal comparison for all sufficiently large $Q$.

## 4. Two rank-one resonances

We now realize the preceding fields and observables with uniform errors tending to zero after multiplication by $Q$. Work in the affine energy variable $x$. The physical integration measure is $dE=\sigma\,dx$. Our limiting measure comparison divides the physical currents by $\sigma\lambda$ for a common $\lambda>0$ chosen below.

Use the star rows of [Section 6 of the two-probe proof](../2026-12-20-thermal-cycle/fixed-two.md). For a star with prescribed masses $w_i$ from its hub to the leaves and a parameter $\delta>0$, let the diagonal weights be $(1+\delta)\sum_i w_i/(2\delta)$ at the hub and $(1+\delta)w_i/2$ at the leaves, zero elsewhere. Write $Z$ for the rank-one matrix whose entries are the geometric means of those diagonal weights. With a single Cayley term $\lambda Z/[2\pi(x-x_0)]$ the off-diagonal probabilities have integral divided by $\lambda$ equal to $2Z_{ii}Z_{jj}/\operatorname{tr}Z$. This gives exactly the hub masses and the extra leaf-pair masses $\delta w_iw_j/\sum_l w_l$. The width is $\lambda\operatorname{tr} Z/(2\pi)$ and the maximum probability of leaving an input port is at most $4\delta/(1+\delta)^2$ for $0<\delta<1$.

Use $Z_r$ for the star at $r$, with hub $A$, leaves $B,H,C$ and $\delta=Q^{-2}$. Thus $\|Z_r\|=O_h(Q^2)$ and all unintended pair masses there are $O_h(Q^{-2})$. For $Z_f$ take the single $AB$ edge of mass $w$ at $f$, with fixed small parameter $\delta_f>0$. Then $b_f=(Z_f)_{AB}$ is a fixed positive multiple of $w$, and $\|Z_f\|=O(b_f)$.

Let $B_Q$ be a real symmetric matrix with $AB$ entry $-1$. In each probe-to-lead entry use the square root of the corresponding constant continuous contact density in the table, after splitting the two hot fractions. Set all other entries to zero, keeping symmetry. Put
$$
 \sqrt{\lambda}=\frac{\pi f^2}{b_f},\qquad
 C_Q=\frac{\lambda Z_f}{2\pi f}+\frac{\sqrt\lambda}{2}B_Q .
$$
Define
$$
\begin{aligned}
 \mathcal K(x)&=C_Q+\frac{\lambda}{2\pi}
             \left(\frac{Z_f}{x-f}+\frac{Z_r}{x-r}\right),\\
 S(x)&=(I-i\mathcal K(x))(I+i\mathcal K(x))^{-1}.
\end{aligned}\tag{7}
$$
This is a fixed symmetric rational inner matrix. The imaginary part of $\mathcal K$ is nonpositive in the upper half-plane, which gives contractivity by comparing squared norms, and the Cayley transform is unitary on the real axis by continuity. As $Q\to\infty$, $\sqrt\lambda=O(Q^4 e^{-Q})$ and $\|C_Q\|=O(\sqrt\lambda Q)$. Thus the constant scattering term tends to the identity.

### The determinant and uniform transmission

Take the two rows of a real matrix $V_0$ to be the square roots of the diagonal weights multiplied by $\sqrt{\lambda/(2\pi)}$, in order $r,f$. The denominator determinant in (7), after canceling the apparent singularities, has its two roots at eigenvalues of
$$
       \operatorname{diag}(r,f)-i V_0(I+i C_Q)^{-1}V_0^\top .
$$
This follows by the determinant lemma. The roots are distinct for large $Q$ since the perturbation norm tends to zero and the separation grows. Both are strictly lower by positive definiteness of $V_0(I+C_Q^2)^{-1}V_0^\top$, since the two rows are independent. The numerator has conjugate roots, so no cancellation occurs.

On either unit neighborhood of a pole center the remaining terms in $\mathcal K$ after isolating that row have norm $O_h(\sqrt\lambda Q)$ for large $Q$. Here $\lambda b_f=\pi f^2\sqrt\lambda$. The corresponding real-axis Cayley transforms differ uniformly by at most twice the perturbation norm, by the resolvent identity. Away from both neighborhoods the full kernel has norm $O_h(\sqrt\lambda Q^2)$. Taking $\delta_f$ sufficiently small before $Q$ large therefore gives the stated uniform transmission bound.

## 5. The spectral estimates

We prove convergence of all particle and centered energy residuals and hot observables to the auxiliary measures with error $o(1/Q)$, after the division by $\sigma\lambda$. The comparison includes first derivatives in the four scaled state variables, uniformly on the chosen compact boxes. The constants may depend on all previously fixed parameters, including $h,\delta_f$.

Every probability is tested against occupation differences times polynomials of degree at most one in $x$. These tests, their first state derivatives, and their first $x$ derivatives including mixed derivatives are uniformly bounded by $C e^{-\eta |x|}$ for some $\eta>0$. This follows from the fixed leads and the probe logits in (4), with slopes uniformly positive. For the $AB$ tests one has the sharper bound
$$
                   C(1+z)e^{-\eta |x|}/Q                       \tag{8}
$$
by the difference from the common reference profile. Constants and the exponent may be enlarged and decreased respectively to absorb polynomial factors.

### Central region and pin

On $|x|\le Q/2$ the exact identity
$$
    \frac{2\mathcal K(x)}{\sqrt\lambda}
       =B_Q+\frac{Z_f}{b_f}\frac{f x}{x-f}
                            +\frac{\sqrt\lambda Z_r}{\pi(x-r)}    \tag{9}
$$
uses the constant term in (7). Exclude $|x-r|<\tau=\lambda^{1/4}$. The last term is uniformly exponentially small there, even after any fixed polynomial factor in $Q$. The first two terms are $O(1+|x|)$. Since $S=I-2i\mathcal K+O(\|\mathcal K\|^2)$, the off-diagonal probabilities divided by $\lambda$ are the squared off-diagonal entries of the sum of the first two terms, up to errors smaller than any inverse power of $Q$. Only the $AB$ pair has a nonzero second term. There
$$
          -1+\frac{f x}{x-f}=-1-x+\frac{x^2}{x-f}.
$$
Its square differs from $(x+1)^2$ by at most $C(1+|x|)^4/Q$. By (8) the integrated error is $O((1+z)/Q^2)=o(1/Q)$. This proves the desired continuous densities in that region. Omitting the interval of length $2\tau$ and the distant tails from the auxiliary continuous integrals costs $o(1/Q)$.

On $|x-r|<\tau$ the other terms perturb the isolated-row scattering matrix by $O(\sqrt\lambda)$ by (9). Write $\gamma_r=\lambda\operatorname{tr} Z_r/(2\pi)=O_h(\lambda Q^2)$. The isolated off-diagonal amplitudes are bounded by $C\gamma_r/(\gamma_r+|x-r|)$. Integrating the resulting squared-amplitude error and dividing by $\lambda$ gives
$$
         O_h\left(\tau+
            \frac{\gamma_r}{\sqrt\lambda}\log(1+\tau/\gamma_r)\right)
                         =o(1/Q).
$$
The isolated Lorentzian, divided by $\lambda$, has bounded mass at fixed $h$ and the fraction of mass missed is $O(\gamma_r/\tau)$. Replacing tests by their center values costs $O_h(\tau)$. The unintended masses $O_h(Q^{-2})$ are negligible at the required scale. This gives exactly the pin contributions to the stated accuracy.

### Far center and tails

In $|x-f|<1$ write $\gamma_f=\lambda\operatorname{tr} Z_f/(2\pi)=O(\sqrt\lambda Q^2)$. The isolated-row amplitude comparison now uses $O_h(\sqrt\lambda Q)$ for the perturbation. The integrated probability error divided by $\lambda$ is bounded by
$$
           O_h\left(Q^2+
          \frac{Q\gamma_f}{\sqrt\lambda}\log(1+1/\gamma_f)\right),
$$
which grows at most polynomially. All tests are exponentially small there. Hence the contribution of this error is $o(1/Q)$.

For the isolated far Lorentzian the sole off-diagonal pair is $AB$, with scaled mass $w=K e^{-f}/Q^2$. The omitted fraction at distance greater than one is $O(\gamma_f)$. On this neighborhood the $AB$ tests and their $x$ derivatives are $O(Qe^f)$, including after first state differentiation, by the two explicit far logits in Section 3 and bounded slopes. Replacing by the full point mass thus costs at most
$$
         O\left(w Q e^f \gamma_f
                         [1+\log(1+1/\gamma_f)]\right)=o(1/Q)
$$
by the first absolute moment estimate on the unit neighborhood. Finally on $|x|>Q/2$ outside this neighborhood the off-diagonal probabilities divided by $\lambda$ are polynomially bounded by Section 4. The exponential test tails suffice there. This proves all claimed comparisons.

## 6. Conclusion

The time change for the physical device is $\theta_{\rm time}=\lambda t_{\rm phys}$, since the physical currents are divided by $\sigma\lambda$ and the dimensionless inventories are the physical ones divided by $\sigma$ with the same moment multipliers. The scaled fields converge in $C^1$ to (6) at the already fixed $h$. The two hyperbolic invariant sets persist. The strict state bounds follow by (4) since the two physical temperatures and potentials tend to $\sigma,\mu_*$, respectively. The nonconstant signal follows from the two-phase comparison after multiplication by $Q$ and subtraction of state-independent constants, and the signs follow without this multiplication. All hold at finite $Q$ for the same fixed device.

For either sign of current at unequal temperatures use the given construction and the one obtained by first negating the potentials and then reflecting back all energies and potentials. In physical energy the scattering reflection is $\overline{S(-\bar E)}$. Complementing occupations reverses particle currents, preserves heat and conjugates the inventory equations. This transformation also covers the opposite bias orientation at equal temperatures. The mean power is $(\mu_C-\mu_H)\overline{I_H}$ by periodicity of the inventories. This completes the proof.

## 7. Numerical checks

Run `OPENBLAS_NUM_THREADS=1 python3 -B two_poles.py` with NumPy, SciPy and mpmath. The [script](two_poles.py) and [log](two_poles.txt) give two independent diagnostics.

* With $r=-4,\ell=0.45\ell_0$, the characteristic polynomial and resonant cubic of Section 1 agree with direct matrix calculations. The crossing has $K_*=1421.705859768\ldots$, $\omega=0.790192520\ldots$ and cubic real part about $-0.156873238$. At $K=1.01K_*$ a shooting calculation for (1) gives period about $8.1978785$. The larger nontrivial Floquet magnitude is about $0.881$, the smaller is below numerical resolution. For $T_H=2,T_C=1$, both potentials zero and $\theta=0.4$, the sampled span of (2) over the cycle is about $6.6493$.
* Using the same parameters with $h=0.01,\delta_f=0.01$ and $Q=10^{10},10^{12},10^{14}$, a 70-digit calculation evaluates the full Cayley formula. At seven bounded energies $x=-6,-3,-1,0,1,3,6$ the largest absolute discrepancy of off-diagonal probabilities divided by $\lambda$ from the target continuous densities is about $504/Q$. At offsets $\pm1,\pm100$ half-widths from each resonance center the relative discrepancies of the intended pair probabilities from the isolated Lorentzians are below $10^{-55}$ at this working precision. The calculation uses separate detunings to resolve the exponentially narrow lines.

The first calculation concerns the limiting system. The second tests individual frequencies. Neither simulates the cycle of a finite physical device or certifies a particular bandwidth.
