# Oscillation at arbitrarily small fixed bias, with interior probe states

Use [the instantaneous inventory dynamics](ring.md) of three floating Fermi probes in a reciprocal elastic five-terminal network. The two lead states are fixed and each terminal has one mode.

**Theorem.** Suppose $T_H>T_C>0$ and choose any $T_C<s<T_H$. Let the two chemical potentials be arbitrary, including equal. Write $E_0=(\mu_H+\mu_C)/2$. One can arrange a hyperbolic attracting periodic orbit and a hyperbolic unstable equilibrium, with **every probe temperature arbitrarily close to $s$ and every probe chemical potential arbitrarily close to $E_0$** throughout both invariant sets. The hot particle current is nonconstant on the orbit, and hot heat input is positive throughout.

* At any nonzero fixed voltage, one may choose either **strictly positive or strictly negative** average output power. For both choices all probe intensive parameters can be kept strictly inside their respective lead ranges. No direct lead contact is needed for the deterministic realization.
* The pure thermal gradient case permits an arbitrarily small open neighborhood of the common chemical potential. Electrical power is then zero.
* For equal lead temperatures and arbitrary nonzero voltage the oscillation and proximity conclusions hold with $s$ the common temperature. This device consumes electrical power. We make no hot heat sign claim in the equal-temperature case.

One may use either deterministic swaps on fifteen disjoint finite intervals or a symmetric rational inner device with nine simple determinant poles and arbitrarily small uniform transmission at all ports. The construction is asymptotic. In particular its contact weights before the final common scaling may be exponentially large. No lower bound on delivered power, signal amplitude or frequency is asserted.

## 1. A three-variable limit with one nonlinear term

Write $F(z)=1/(1+e^z)$ and $H(z)=1/2-F(z)$. We will approximate the autonomous system
$$
  V_1'=-V_1+\kappa H(V_3),\qquad
  V_2'=-V_2+V_1,\qquad
  V_3'=-V_3-V_2 .                                                 \tag{1}
$$
For $\kappa>32$ sufficiently close to 32 it has an arbitrarily small attracting hyperbolic periodic orbit and a hyperbolic unstable equilibrium at zero.

Indeed the characteristic equation at zero is $(\lambda+1)^3+\kappa/4=0$. At $\kappa=32$ the eigenvalues are $-3,\pm i\sqrt3$, and the pair crosses transversely with real derivative $1/96$. Set $(V_1,V_2,V_3)=(4z_1,-2z_2,-z_3)$. The linearization at crossing is $-I-2P$, where $(Pz)_i=z_{i-1}$ cyclically. The only cubic term is $z_3^3/6$ in the first equation, since $H(z)=z/4-z^3/48+O(z^5)$. There is no quadratic term. Let $q$ be an eigenvector of $P$ for $\omega=-1/2-i\sqrt3/2$ with entries of unit modulus. Using center component $Zq+\overline{Zq}$ and projection $q^*/3$ as in [the oscillator calculation](ring.md), the resonant cubic coefficient is $\overline q_1 q_3/6=\omega/6$, with real part $-1/12$. The supercritical Hopf theorem proves the assertion. The coordinate $V_3$ must vary on a nonconstant periodic orbit by (1). Fix one such $\kappa$ with an orbit as small as desired.

## 2. Three pinning energies on one side of the leads

Take $E=E_0+sN x$, where $N$ will be large. Put $u=s/T_H$. For a small $0<\delta<1/4$ choose
$$
       r_1=-\delta^{-2},\quad r_2=-\delta^{-1},\quad r_3=-1,
       \qquad x_1=2r_1,\quad x_2=r_2/2,\quad x_3=0.
$$
Use logits $N[a_i+b_i(x-r_i)]$ and let
$$
 a_i^*=B_i r_i,\qquad b_i=B_i+\frac{Y_i}{N r_i},\qquad
       (Y_1,Y_2,Y_3)=(\delta V_1,\sqrt\delta V_2,V_3).              \tag{2}
$$
At the pinned intercepts $a_i^*$ the physical temperatures and potentials are
$$
                T_i=s/b_i,\qquad \mu_i=E_0+sY_i/b_i.               \tag{3}
$$
Thus small excursions of $V$ keep the chemical potentials close to $E_0$ even if the pinning energies are very far away.

Choose the reference slopes $B_i$ as follows.

* For unequal lead temperatures take $u<B_1<B_2<B_3<s/T_C$ all arbitrarily close to 1. Both bias signs are permitted. Then choose $\delta$ sufficiently small.
* For equal temperatures use $\mu_H<\mu_C$, reflecting energies and all potentials for the opposite sign. Put $K=(\mu_C-\mu_H)/(2s)>0$. Fix $0<d<K$ and take
$$
       B_i=1+\gamma_i/N,\qquad (\gamma_1,\gamma_2,\gamma_3)=(0,\delta d,d).
$$

In both cases the lead logits at $r_i$ strictly bracket $N a_i^*$ for sufficiently large $N$ with $\delta$ fixed. At unequal temperatures their leading coefficients are $u r_i$ and $(s/T_C)r_i$. At equal temperatures they are $Nr_i\pm K$, and the selected offset $\gamma_i r_i$ is either zero or $-d$.

## 3. Two nearly linear transfers and one nonlinear transfer

For a contact at $x$ define $t_i(x)=(x-r_i)/r_i$. At the pinned intercepts the logit of probe $i$ at $x$ equals
$$
                         NB_i x+t_i(x)Y_i .
$$
Write
$$
        m_1=2/\delta-1,\qquad m_2=1/(2\delta)-1 .
$$
Then $t_1(x_1)=1$, $t_2(x_1)=m_1$, $t_2(x_2)=-1/2$, $t_3(x_2)=m_2$, and $t_i(0)=-1$. Define positive coefficients
$$
        c_1=\frac{1}{\sqrt\delta B_2 m_1},\qquad
        c_2=\frac{2}{\sqrt\delta B_3 m_2},\qquad
        c_3=\frac{\delta\kappa}{B_1}.
$$
Use reciprocal point contacts on the pairs $12,23,31$ at $x_1,x_2,x_3$ respectively, of weights
$$
        w_1=\frac{c_1}{N e^{N B_1 x_1}},\qquad
        w_2=\frac{c_2}{N e^{N B_2 x_2}},\qquad
        w_3=c_3/N .
$$
As usual these are intermediate point masses to be scaled to physical widths after all parameters are fixed.

Write $P_i,S_i$ for particle and centered first-moment residuals, using $1,x-r_i$ as multipliers at probe $i$. The internal part is denoted by a superscript $\mathrm{int}$. Choose
$$
       D_i=r_i^2/B_i,\qquad d_i=B_i-S_i^{\mathrm{int}}(a^*,B)/D_i.
$$
For fixed $\delta$ as $N\to\infty$, each internal current at $Y=0$ is $O(1/N)$ because at $x_i<0$ the vacancy of the second probe in that contact is smaller than that of the first. Thus $d_i=B_i+O_\delta(1/N)$.

At $r_i\pm h$ use total external weight $D_i/(2h^2 N g(Na_i^*))$, $g=F(1-F)$. Split the weight between the two leads to give effective occupation $F(N[a_i^*\pm d_i h])$. Strict bracketing ensures positive weights for small $h$ after fixing $N,\delta$. As in [the original construction](ring.md), symmetric summation gives smooth extensions
$$
\begin{aligned}
 h^2 P_i&=D_i\frac{F(Na_i)-F(Na_i^*)}{N g(Na_i^*)}+O(h^2),\\
 S_i&=D_i\left[d_i-b_i\frac{g(Na_i)}{g(Na_i^*)}\right]
          +S_i^{\mathrm{int}}(a,b)+O(h^2).
\end{aligned}
$$
On the critical graph $a=a^*$ the limiting centered moment is
$$
        L_i=-\frac{D_i}{N r_i}Y_i+
          S_i^{\mathrm{int}}(a^*,b)-S_i^{\mathrm{int}}(a^*,B).       \tag{4}
$$

The two inventories of [the oscillator proof](ring.md) use the physical reference pin $E_0+sNr_i$. On the critical graph,
$$
               X_i=-sN B_i r_i/b_i,\qquad
               W_i=\frac{sN(B_i^2r_i^2+c/N^2)}{2b_i^2},
               \qquad c=\pi^2/3 .
$$
Therefore in the time $\theta=t/(sN)$ the slow equation $\dot W_i=-L_i$ gives
$$
       Y_i'=\frac{N r_i b_i^3}{B_i^2 r_i^2+c/N^2}L_i .             \tag{5}
$$
With $\delta$ fixed, the multiplier is asymptotic to $NB_i/r_i$, with the same approximation in first state derivatives after dividing by $N$. The first term in (4) produces the limiting diagonal damping $-Y_i$.

## 4. Convergence to the oscillator

For the contact at $x_i$, $i=1,2$, the particle current from $i$ to $i+1$ minus its value at $Y=0$, multiplied by $N$, is
$$
 c_i\left[-(e^{t_i(x_i)Y_i}-1)
        +e^{N(B_{i+1}-B_i)x_i}(e^{m_iY_{i+1}}-1)\right]+o(1)
$$
as $N\to\infty$ at fixed $\delta$. This follows by expanding the vacancies at negative logits. It holds in $C^1$ on compact $V$ sets for each fixed $\delta$. At unequal temperatures the second exponential term vanishes in this limit. At equal temperatures its prefactors for the first and second contacts are respectively
$$
       e^{-2d/\delta},\qquad e^{-d(1-\delta)/(2\delta)} .
$$
The second term is therefore negligible as $\delta\to0$, even with any fixed polynomial loss in $1/\delta$, on a bounded neighborhood with $|V_3|<d/2$. Indeed $m_1Y_2=O(1/\sqrt\delta)$ and $m_2Y_3\le d/(4\delta)$. These bounds also control first derivatives. For this case the orbit in (1) is taken small enough to lie strictly inside that neighborhood.

At $x_3=0$ the occupation at probe $i$ is exactly $1/2+H(Y_i)$. Substitution in (4) and (5) gives the following terms, with the reverse tail corrections just estimated suppressed. In this display the $B_i,c_i$ denote their limits at fixed $\delta$ as $N\to\infty$.
$$
\begin{aligned}
 Y_1'&=-Y_1-B_1c_1(e^{Y_1}-1)+B_1c_3[H(Y_3)-H(Y_1)],\\
 Y_2'&=-Y_2+B_2c_1 m_1(e^{Y_1}-1)+\tfrac12 B_2c_2(e^{-Y_2/2}-1),\\
 Y_3'&=-Y_3+B_3c_2 m_2(e^{-Y_2/2}-1)+B_3c_3[H(Y_1)-H(Y_3)] .
\end{aligned}
$$
In the coordinates (2), as $\delta\to0$, $c_1,c_2=O(\sqrt\delta)$, $B_2c_1m_1=1/\sqrt\delta$, $B_3c_2m_2=2/\sqrt\delta$ and $B_1c_3=\delta\kappa$. This gives convergence in $C^1$ to (1), including the discarded terms. Thus choosing $\delta$ small, then $N$ sufficiently large, yields the desired hyperbolic orbit and unstable equilibrium in the slow dynamics.

For each fixed pair $\delta,N$ these objects persist for small positive $h$. Indeed in the $(a,W)$ coordinates of [Section 4 of the oscillator proof](ring.md), the critical graph has transverse derivatives $-D_i(G_i^{-1})_{11}$, uniformly negative on the compact neighborhoods at fixed parameters. The same normally attracting graph argument gives $C^1$ convergence of the reduced fields and hyperbolic continuation, with three additional stable directions. The pointwise bounds (3) are strict in the desired open neighborhoods after the choice of a small enough orbit, $B_i$ near one, and large $N$. They persist on the actual invariant sets.

## 5. A nonconstant lead current

As in [Section 5 of the oscillator proof](ring.md), let
$$
 \rho_i(x)=\frac{F(N[a_i^*+d_i(x-r_i)])-f_C(x)}{f_H(x)-f_C(x)} .
$$
We use its values and first derivatives at the pins. Subtracting state-independent constants, the hot particle current as $h\to0$ at fixed $N,\delta$ is represented on the slow orbit by
$$
        \sum_i\left[
             \rho_i(r_i)(P_i^{\mathrm{int}}-P_i)
               +\rho_i'(r_i)\frac{D_i Y_i}{N r_i}\right].         \tag{6}
$$
This follows by affine interpolation between the two external sites and the external term in (4). The total particle residuals in this limit are $P_i=-\dot X_i$, and hence $NP_i=-(B_i/b_i^2)Y_i'$ in slow time. These expressions converge on the cycles after phase alignment and identification of the converging periods. Only phase differences of (6) are needed, so constants that may diverge do not enter.

### Unequal temperatures

At each pin the vacancy of the cold lead is exponentially smaller than the effective one, which in turn is exponentially smaller than the hot vacancy. Direct differentiation then gives
$$
     \log\rho_i(r_i)=-N(B_i-u)|r_i|+O(1),\qquad
     \frac{\rho_i'(r_i)}{N\rho_i(r_i)}\to B_i-u .
$$
For small $\delta$, $(B_3-u)|r_3|$ is strictly the smallest of the three exponents. Divide (6) by $\rho_3(r_3)$ and take $N\to\infty$ at fixed $\delta$. Since the particle residuals are $O_\delta(1/N)$, what remains is
$$
                    -(B_3-u)Y_3/B_3 .
$$
This varies along the limiting cycle for all sufficiently small $\delta$, by continuation from the nonconstant coordinate $V_3$ of (1).

### Equal temperatures

Here $B_i=1+\gamma_i/N$. Write $D=e^K-e^{-K}$ and
$$
        \ell_i=\lim_{N\to\infty} N(d_i-B_i)
                 =-\lim_{N\to\infty} N S_i^{\mathrm{int}}(a^*,B)/D_i
$$
at fixed $\delta$. The two lead vacancies and the effective vacancy at $r_i$ have respective prefactors $e^K,e^{-K},e^{\gamma_i r_i}$ multiplying $e^{Nr_i}$, up to exponentially small relative errors. Differentiating the quotient shows
$$
            \rho_i'(r_i)\longrightarrow
                 (\gamma_i+\ell_i)e^{\gamma_i r_i}/D.
$$
In particular the large common logarithmic derivative $N$ of the lead vacancies cancels.

To compute the $\ell_i$, the reference particle currents in the first two contacts, multiplied by $N$, tend to $-c_i(1-\xi_i)$, with $\xi_1=e^{-2d/\delta}$ and $\xi_2=e^{-d(1-\delta)/(2\delta)}$. The third reference current is zero. Using $x_i-r_j=r_j t_j(x_i)$ gives
$$
\begin{aligned}
     r_1\ell_1&=c_1(1-\xi_1)=O(\sqrt\delta),\\
     r_2\ell_2&=-m_1c_1(1-\xi_1)-c_2(1-\xi_2)/2=O(1/\sqrt\delta),\\
     r_3\ell_3&=-m_2c_2(1-\xi_2)=-2(1-\xi_2)/\sqrt\delta .
\end{aligned}
$$
Again $c_i$ here are their limits at $N\to\infty$.

Multiply (6) by $N\sqrt\delta$, then let $N\to\infty$ followed by $\delta\to0$. The particle terms vanish because the limiting $NP_i$ are bounded by the slow field and the limiting $NP_i^{\mathrm{int}}$ are bounded by the estimates in Section 4. In the derivative terms $D_i/r_i\to r_i$ at fixed $\delta$. Only index 3 survives because $Y_1=\delta V_1$ and $Y_2=\sqrt\delta V_2$. The limiting observable is
$$
                        -\frac{2e^{-d}}{D}V_3 .
$$
Thus a nonzero difference between two phases persists after fixing small enough $\delta$, large enough $N$, and small enough positive $h$.

## 6. Power signs and finite devices

At unequal lead temperatures all external sites lie far below $\mu_H$. The hot occupation is strictly below the probe occupation and the cold occupation is strictly above it there, by the strict inequalities at the pins and continuity. The hot particle current is therefore negative and the hot heat input positive throughout. This already gives positive power when $\mu_H>\mu_C$. To obtain the opposite current sign at the **same** fixed leads apply the construction first at $-\mu_H,-\mu_C$, then reflect all energies and potentials in zero, complementing the occupations. The affine-logit and inventory equations transform by the same diagonal sign matrix after the reference shift. Particle currents reverse and heat inputs are preserved. The temperature and chemical potential neighborhoods are preserved under reflection. In the equal-temperature case $\mu_H<\mu_C$ the bracketing also gives negative hot particle current, hence power consumption. The same conclusion holds after reversal for the opposite voltage. The two total lead particle currents are opposite on average because all probe inventories are periodic.

For fixed parameters now use [Section 6 of the oscillator proof](ring.md). The three internal and twelve external contacts become disjoint reciprocal swaps of proportional, sufficiently short widths. Alternatively the three two-port and six three-port contacts give nine simple lower determinant poles with arbitrarily weak uniform transmission. At the six external centers the extra direct lead weights in the rational limit add state-independent negative current in the unreflected orientation and positive hot heat in the unequal-temperature case. They do not affect the probe equations or current separation. Upon reflection use $\overline{S(-\bar z)}$ for rational amplitudes. After the common positive time change both realizations give $C^1$ convergence on compact state neighborhoods. All stated strict conclusions persist.
