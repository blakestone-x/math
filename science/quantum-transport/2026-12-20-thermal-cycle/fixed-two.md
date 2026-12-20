# An attracting two-probe oscillator at every pair of distinct leads

Use the instantaneous unit flat-density inventory dynamics of [the autonomous oscillator](../2026-12-20-oscillation/README.md). Lead states and scattering are constant in time. All terminals have one mode.

**Theorem.** Fix two distinct positive-temperature lead states $H,C$. Let $T_H\ge T_C$ and choose $s$ strictly between these temperatures, or the common value when equal. Write $E_0=(\mu_H+\mu_C)/2$. Two floating probes suffice for a hyperbolic attracting periodic orbit and a hyperbolic unstable equilibrium. On both invariant sets the two temperatures can remain arbitrarily close to $s$ and both chemical potentials arbitrarily close to $E_0$. The hot particle current is nonconstant on the orbit.

* At unequal temperatures the hot heat input is positive throughout. If the chemical potentials differ one may choose either strictly positive or strictly negative average power at the **same** prescribed leads. All probe intensive parameters then stay strictly within the respective lead ranges. With equal chemical potentials the electrical work is zero.
* At equal temperatures the circuit consumes electrical power. We make no hot heat sign assertion in this case.

One may use seven disjoint reciprocal swap intervals with no direct lead exchange. Alternatively one may use a symmetric rational inner scattering matrix with **four simple determinant poles** and an arbitrarily small uniform upper bound on the total transmission to other ports at every energy and input. Two is the minimum number of floating probes for oscillation under this inventory law.

The proof is asymptotic and local. It uses a far contact with exponentially large weight before common scaling. No positive lower bound on signal, power magnitude or frequency is asserted.

## 1. A supercritical Hopf bifurcation

Put $c=\pi^2/3$. For any fixed $U>0$ consider
$$
\begin{aligned}
 Y'&=-Y+X,\\
 X'&=Y-2X-U Z,\\
 c Z'&=-U X-U^2 Z+K(1-e^{-Y}) .
\end{aligned}                                                     \tag{1}
$$
Let $A=3+U^2/c$, $\omega^2=1+2U^2/c$, $k=UK/c$. The characteristic polynomial at the origin is
$$
            P(\lambda)=\lambda^3+A\lambda^2+\omega^2\lambda+k .
$$
At $k=A\omega^2$ the roots are $-A,\pm i\omega$ and the pair crosses toward the right at real speed $1/[2(A^2+\omega^2)]$ with respect to $k$.

For the cubic sign let $M$ be the linearization at the crossing in the order $(Y,X,Z)$, $B=(0,0,K/c)^\top$ and $e=(1,0,0)^\top$. The nonlinear remainder is $B(\alpha Y^2+\beta Y^3+O(Y^4))$, with $\alpha=-1/2$ and $\beta=1/6$. Direct inversion gives
$$
       R(\lambda)=e^\top(\lambda I-M)^{-1}B=-k/P(\lambda).
$$
Normalize the right eigenvector for $i\omega$ to have first component one, possible by the first two equations of (1). The corresponding dual left eigenvector applied to $B$ is $\operatorname{Res}_{i\omega}R$. In a complex center coordinate $z$ with quadratic terms removed, the coefficients of $z^2,z\bar z$ in $Y$ are $\alpha R(2i\omega),2\alpha R(0)$ respectively. Indeed the quadratic vector equations have left matrices $2i\omega I-M,-M$ and right sides $\alpha B,2\alpha B$. Projecting the $z^2\bar z$ equation onto the dual left eigenvector therefore gives the resonant cubic
$$
   (\operatorname{Res}_{i\omega}R)
       \left[3\beta+2\alpha^2R(2i\omega)+4\alpha^2R(0)\right].
$$
Here $R(0)=-1$, $R(2i\omega)=A/[3(A+2i\omega)]$ and the residue is $k(1+iA/\omega)/[2(A^2+\omega^2)]$. Thus the cubic has real part
$$
     \frac{k}{2(A^2+\omega^2)}
       \left[-\frac12+\frac{A^2}{2(A^2+4\omega^2)}\right]<0 .
$$
By the supercritical Hopf theorem, taking $k$ just above $A\omega^2$ gives a small attracting hyperbolic periodic orbit and a hyperbolic unstable origin. On the orbit $X+UZ$ is nonconstant. Indeed its coefficient on the normalized eigenvector at the crossing is
$$
          1-(1+i\omega)^2 ,
$$
by the first two equations. Its leading harmonic is therefore nonzero. Fix one such $K$ after choosing $U$ below.

## 2. Four contact energies

Use $E=E_0+s x$, $F(z)=1/(1+e^z)$ and $g=F(1-F)$. Write $f_H(x),f_C(x)$ for the fixed lead occupations. For equal temperatures take $\mu_H<\mu_C$ first. The opposite orientation follows by reflection.

Choose $U>0$ such that $F(U)$ is strictly between $f_H(U)$ and $f_C(U)$. For distinct chemical potentials this holds for all sufficiently small $U>0$ by strict bracketing at zero. For common chemical potential and unequal temperatures it holds at every $U>0$.

Choose a small $p\le0$ and a lead $D$ with $f_D(p)>F(p)$. If the chemical potentials differ use $p=0$ and the lead of larger potential. Otherwise take $p<0$ arbitrarily close to zero and $D=C$. Choose $b>1$ close to one. The occupation $F(p+bU)$ remains strictly bracketed by the leads at $p+U$. We will let $p\to0$ and $b\to1$ after the other limits.

For large finite $Q,L$ use the logits
$$
\begin{aligned}
  A:\ &a+b_A(x+L),\qquad a_*=-L,\qquad b_A=1+\frac{Y}{QL},\\
  B:\ &p+\frac{K/U+X}{Q}+\left(b+\frac ZQ\right)(x-p).
\end{aligned}                                                      \tag{2}
$$
Initially impose $a=a_*$ and later allow it to evolve. At this intercept,
$$
\begin{aligned}
 T_A&=s/b_A,& \mu_A&=E_0-sY/(Q b_A),\\
 T_B&=s/(b+Z/Q),&
 \mu_B&=E_0+s\left[p-\frac{p+(K/U+X)/Q}{b+Z/Q}\right].
\end{aligned}                                                      \tag{3}
$$
Use a point contact of weight $w$ to give particle current $w(f_i-f_j)$ from $i$ to $j$, with the opposite contribution at $j$. In the following table $R=(Q+1)L$ and $h>0$ will tend to zero at fixed $Q,L,p,b$.

| Site $x$ | Pair or contact | Total weight |
|:--|:--|:--|
| $-R$ | $AB$ | $K e^R/(QR)$ |
| $-L$ | $A$ to both leads | $h^{-2}$ |
| $p$ | $AB$ | $1/g(p)$ |
| $p$ | $AD$ | $K/[UQ(f_D(p)-F(p))]$ |
| $p+U$ | $B$ to both leads | $w_B=1/g(p+bU)$ |

At $-L$ split the weight between the leads to realize the effective occupation $F(-L)$. This lies strictly between the two lead occupations for sufficiently large $L$. In the unequal-temperature case the two lead logits there have leading terms $-sL/T_H$ and $-sL/T_C$. In the equal-temperature case they equal $-L\pm(\mu_C-\mu_H)/(2s)$. At $p+U$ split the weight to give effective occupation
$$
                  m=F\left(p+bU+\frac{K}{UQ}\right)
                          -\frac{K}{UQ w_B}.
$$
This is strictly bracketed for sufficiently large $Q$ at fixed $p,b$. All weights are positive and independent of state.

## 3. Pinned equations

Write $J_f,J_0$ for the two $AB$ particle currents from $A$ at $-R,p$ respectively. Write $j_A$ for the $AD$ particle current from $A$ and $j_B=w_B(f_B(p+U)-m)$. Use particle and centered first-moment residuals $P_i,S_i$, with outgoing sign and respective multipliers $1,x-r_i$, where $r_A=-L$, $r_B=p$. Then
$$
\begin{aligned}
 P_A&=h^{-2}(F(a)-F(-L))+J_f+J_0+j_A,\\
 S_A&=-QL J_f+(p+L)(J_0+j_A),\\
 P_B&=j_B-J_f-J_0,\\
 S_B&=Uj_B+(R+p)J_f .
\end{aligned}                                                      \tag{4}
$$

For logit $a_i+b_i(x-r_i)$ take the filled sea below $r_i$ as reference. In units of $s$ the flat-density inventories with the same multipliers are
$$
      N_i=-a_i/b_i,\qquad W_i=(a_i^2+c)/(2b_i^2).
$$
In time $\theta=t/s$ their derivatives are $-P_i,-S_i$. Their negative Jacobian in the affine logit coefficients is
$$
 G_i=\frac1{b_i}
    \begin{pmatrix}
       1&-a_i/b_i\\
       -a_i/b_i&(a_i^2+c)/b_i^2
    \end{pmatrix}>0 .
$$
At fixed intercept $a=a_*$ the slow equations use $W_A'=-S_A$ and both $B$ inventories. Thus
$$
    Y'=\frac{QL b_A^3}{L^2+c}\,S_A,\qquad
    \binom{X'}{Z'}=QG_B^{-1}\binom{P_B}{S_B}.                     \tag{5}
$$

On any fixed compact neighborhood of the cycle and zero take successively $L\to\infty$, $Q\to\infty$, $b\downarrow1$ and $p\to0$. For the first limit take $Q$ large enough that $b+Z/Q$ exceeds one by a fixed positive margin throughout the neighborhood. At $-R$ the logit of $A$ is exactly $-R-Y$, whereas the vacancy of $B$ is exponentially smaller, including after first differentiation. Thus at fixed $Q,b,p$
$$
                      QRJ_f\longrightarrow -K e^{-Y}
$$
in $C^1$. At $p$ the $A$ logit equals $p+(1+p/L)Y/Q$. Taylor expansion at the two bounded sites gives, in $C^1$ as $L$ and then $Q$ tend to infinity,
$$
 QJ_0\longrightarrow K/U+X-Y,\qquad
 Qj_A\longrightarrow-K/U,\qquad
 Qj_B\longrightarrow K/U-X-UZ .
$$
The factor $1/(f_D(p)-F(p))$ is fixed in these limits, even when the potentials agree. It need not stay bounded as $p\to0$.

The far transfer therefore drops out of the first equation of (5), where its contribution is $O_Q(1/L)$, but contributes $-K e^{-Y}$ to the limit of $QS_B$. Altogether
$$
 Y'\longrightarrow X-Y,\quad
 QP_B\longrightarrow Y-2X-UZ,\quad
 QS_B\longrightarrow K(1-e^{-Y})-UX-U^2Z .
$$
The matrix $G_B$ tends to $\operatorname{diag}(1,c)$ after the remaining limits in $b,p$. This proves $C^1$ convergence to (1). By ordinary hyperbolic continuation, the orbit and the unstable equilibrium persist for $p$ sufficiently close to zero, $b>1$ sufficiently near one, then $Q$ sufficiently large and finally $L$ sufficiently large. The proximity requirements in (3) hold strictly. These choices do not require uniform convergence in all parameters simultaneously.

## 4. Releasing the intercept

Fix the parameters through $L$. Use $a,W_A,X,Z$ as coordinates, smooth and invertible since $b_A>0$. Equations (4) and the inventory law give
$$
       h^2a'=(G_A^{-1})_{11}(F(a)-F(-L))+O(h^2),\qquad
       W_A'=-S_A
$$
and the $B$ equation in (5) with the current occupations. The fields in fast time are smooth in $h^2$. At $h=0$ the critical graph $a=-L$ is normally attracting with transverse derivative $-(G_A^{-1})_{11}g(-L)<0$ uniformly separated from zero on compact neighborhoods at these fixed parameters. Its reduced field is exactly (5).

For clarity, one can extend the slow coordinates on a slightly enlarged neighborhood of the invariant sets to a torus, cutting off the slow field and joining the fast equation outside the neighborhood to $-(a+L)$ in fast time. A smooth convex combination preserves the common critical graph and strict negativity of its transverse derivative. The normally hyperbolic slow manifold theorem gives an attracting invariant graph converging in $C^1$ to $a=-L$ with reduced field converging in $C^1$ to (5). Both invariant sets persist within the unchanged neighborhoods by hyperbolicity, with one additional stable direction. The motions on the cycles and their derivatives converge up to phase alignment and identification of the converging periods. In particular all strict state requirements persist for sufficiently small positive $h$.

## 5. Measurement and signs

Let $\rho_A,\rho_B$ be the hot fractions at $-L,p+U$, respectively. Subtracting a state-independent constant, the hot particle current is
$$
  -\rho_A(P_A-J_f-J_0-j_A)
    -\mathbf1_{\{D=H\}}j_A-\rho_B j_B .                           \tag{6}
$$
This is an identity before any limit, by decomposing the lead contributions into effective occupations and offsets. At fixed finite $Q,L,b,p$, as $h\to0$ the total particle residual $P_A=-N_A'$ tends on the orbit to
$$
                  -\frac{d}{d\theta}\frac L{b_A}
                         =\frac{Y'}{Q b_A^2}.
$$
In the subsequent limits of Section 3, both $QP_A$ and $Q(J_f+J_0+j_A)$ therefore tend to $X-Y$, and $Qj_A$ tends to a constant. The second hot fraction tends to
$$
                 \rho_*=\frac{F(U)-f_C(U)}{f_H(U)-f_C(U)}
                     \ \in (0,1).
$$
Thus phase differences of (6) multiplied by $Q$ tend to those of $\rho_*(X+UZ)$, nonconstant by Section 1. Choose two phases with strict separation. A nonzero difference holds for the finite parameters in the specified order and sufficiently small $h>0$. This argument does not require bounds on the subtracted constants.

For unequal temperatures $f_H(-L)<F(-L)<f_C(-L)$ and $E_0-sL<\mu_H$ for large $L$. At the pin the hot particle current is strictly negative of order $h^{-2}$ at fixed $L$, uniformly on the continued cycles as $h\to0$. Its contribution to hot heat is strictly positive of the same order. The other sites contribute bounded amounts at fixed parameters. Thus the full particle current is negative and the full hot heat input positive throughout. At equal temperatures with $\mu_H<\mu_C$ the same particle sign holds.

To obtain the other sign of particle current at any fixed unequal temperatures, first apply the construction with potentials $-\mu_H,-\mu_C$ and then negate all energies and potentials, complementing occupations. This transformation reverses particle currents and preserves heat currents. The particle inventory changes sign and the centered energy inventory is unchanged with reflected references, so the dynamics are conjugate. The same reflection treats the opposite bias for equal temperatures. The average power is $(\mu_C-\mu_H)\overline{I_H}$ since both probe inventories return to their starting values. This proves the stated power choices.

## 6. Fixed devices and minimality

The table has seven pair weights after the two lead splits. Replace each weight by a swap interval of physical width $\epsilon$ times its weight, putting intervals sharing a center adjacent. All interiors can be disjoint for small enough $\epsilon>0$. Currents divided by $\epsilon$, including heat and first derivatives, converge on compact state neighborhoods by smoothness. This division is a constant change of time. Hyperbolic persistence preserves the conclusions, including the strict comparisons of lead observables.

For the rational version group the contacts into four rows at the four distinct energies in the table. Use the construction of [the weak-coupling theorem](../2026-12-20-multistability/poles.md), Sections 2–3. In each row one dominant port has incident weights $w_j$ to the other active ports. At $p$ the dominant port is $A$, with edges to $B,D$. At $-L$ and $p+U$ the corresponding probes are dominant. At $-R$ either probe may be dominant. For $0<d<1$ put $b_0=(1+d)/2$, and take row entries $b_0\sum_jw_j/d$ at the dominant port and $b_0w_j$ at the other ports. The limiting pair weights give exactly the prescribed edges, plus $d w_iw_j/\sum_l w_l$ between each two nondominant active ports.

At fixed parameters including $h>0$ all these extra terms are $O(d)$, also in first state derivatives. In particular the extra $BD$ contact at $p$ perturbs the probe equations by arbitrarily little. Choose $d$ small enough for hyperbolic continuation, the strict signal and heat or power comparisons, and $4d/(1+d)^2$ below the desired transmission bound with slack. Now use the common narrow-width limit of that theorem at fixed $d$. The symmetric rational inner matrix has four simple determinant poles. Its scaled currents and derivatives converge to the just described four-row model on the required neighborhoods, and the uniform transmission bound holds. As before the positive scale affects only time and observable magnitudes. For reflected energies use $\overline{S(-\bar z)}$.

Finally a single floating probe cannot sustain a periodic orbit. In its two inventory variables the rate Jacobian is $-H G^{-1}$, with $G$ the positive capacity and
$$
        H=\int p(E)g(a+bE)(1,E)^\top(1,E)\,dE
$$
in physical energy and reference zero, where $p(E)$ is its total transmission to the leads. This follows by differentiating the rates and inventories in the affine logits. Its trace is strictly negative if the probe couples on positive measure. The inventory domain $W>N^2/2$ is simply connected, so the Bendixson criterion applies. An isolated probe is stationary. This proves minimality.

## 7. Numerical diagnostic

Run `python3 fixed_two.py` using NumPy and SciPy. The [script](fixed_two.py) solves the quadratic vector equations in Section 1 independently of the residue formula. At $U=1$ it gives $K_*=17.477531503$ and real cubic coefficient $-0.039316501$. It then shoots for cycles at $K=1.01K_*$, first in (1) and then in (5). Variational integration uses complex-step derivatives. See the [recorded output](fixed_two.txt).

For the four pinned cases it takes $E_0=0$, $s=(T_H+T_C)/2$, $b=1.00005$, $Q=10^8$ and $L=10^6$. The generator and consumer labels use $T_H=2$, $T_C=1$ and $\mu_H=0.12,-0.12$ respectively. The bias-only row has both temperatures $1.5$ and $\mu_H=-0.12$. The thermal-only row has temperatures $2,1$, common potential zero and $p=-0.0002$. In each case $\mu_C=-\mu_H$ and $p=0$ unless specified. The sampled span uses $X+UZ$ for the limit and $Q$ times (6) for the pinned runs. The larger nontrivial Floquet magnitudes range from $0.9792$ to $0.9866$.

The calculations use scaled vacancies to avoid forming the huge far weight. They are floating-point diagnostics of the reduced fields. They neither certify the orbits numerically nor specify $h$ and physical widths for a finite realization. The sign labels refer to the continuation at sufficiently small $h$.
