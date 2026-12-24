# Differentiable transition in absorbed power

24 December 2026 · Candidate proof

The inverted harmonic oscillator transition is classical. The issue here is resolving a difference an order smaller than its leading term. Subtracting two separate approximations with uncontrolled errors of order $h$ would not do that.

## Setup and conclusion

For $h=1/k\downarrow0$ consider
$$
 -h^2 u''+(U+h^2V_0+h\beta W)u=(U_p+h\lambda)u,\qquad W=V_1-V_0.
$$
The two physical experiments have $\beta=0,h$, respectively. The auxiliary parameter $\beta$ runs in a fixed bounded interval about zero. Write $x_p$ for a unique global maximum of $U$,
$U_p=U(x_p)>0$, $a=-U''(x_p)/2>0$, and $W_p=W(x_p)$. Take fixed smooth real potentials. As $x\to-\infty$ the three potentials $U,V_0,V_1$ and their spatial derivatives through order three vanish exponentially. As $x\to+\infty$ suppose
$$
 \partial_x^j U=O(x^{-2-j}),\qquad
 \partial_x^j(V_i-V_{i,\infty})=O(x^{-1-j}),\qquad 0\le j\le3 .
$$
Other extrema strictly below the peak are allowed. All estimates are local uniform estimates for $(\lambda,\beta)$ on fixed compact rectangles and may depend on the fixed potentials.

Send a unit of flux from the right, with no incoming flux from the left. Let $T_h(\lambda,\beta)$ be the transmitted flux fraction, equivalently one minus the reflected power fraction. The left end represents an absorbing horizon. Use the current $\operatorname{Im}(\bar u\,u')$ with time convention $\exp(-i\omega t)$, and use **flux** normalization on each side. The long-range phase at the right end is included in the bases defined below. There is no requirement that the phase approaches a free phase plus a finite constant.

With $L(z)=(1+\exp(-\pi z/\sqrt a))^{-1}$ the claim is
$$
 \|T_h-L(\lambda-\beta W_p)\|_{C^1_{\lambda,\beta}}
       \le C h^{1/3}(1+|\log h|).                                      \tag{1}
$$
In particular, for $T_i$ at the two physical settings,
$$
 T_1(\lambda)-T_0(\lambda)
   =-h W_p L'(\lambda)+O(h^{4/3}(1+|\log h|)).                          \tag{2}
$$
Integrate the $\beta$ derivative in (1) from zero to $h$ and Taylor expand the logistic function to get (2).

For $\theta$ in a fixed compact subinterval of $(0,1)$, choose a fixed $\lambda$ interval with limiting values strictly bracketing all these targets for the two physical settings. For sufficiently small $h$ each target has a unique crossing **in that interval**, since $L'$ has a positive minimum there. The crossing difference is
$$
 \lambda_{1,\theta}-\lambda_{0,\theta}
 =h W_p+O(h^{4/3}(1+|\log h|)).
$$
Indeed the crossing positions differ from the limiting inverse by $O(h^{1/3}(1+|\log h|))$, and division of (2) by the intermediate derivative gives the claim. Thus when physical squared frequency is $\omega^2=k^2 U_p+k\lambda$, the difference of squared frequencies at equal power tends to $W_p$. These conclusions do not identify a crossing outside the stated transition range.

## Flux transfer

Use $t=(x-x_p)/\sqrt h$. This variable is spatial. In the scaled equation
$$
 u_{tt}+q_h(t)u=0,\qquad q_h=(U_p-U(x_p+\sqrt h\, t))/h+\lambda-hV_0-\beta W ,
$$
the limit on fixed compact intervals is $q_*=a t^2+\lambda-\beta W_p$. Spatial flux in $t$ differs from spatial flux in $x$ by a common positive factor. Choose $R$ large and fixed so both tails $s=|t|\ge R$ have strictly positive $q_h,q_*$, for all parameters considered and small $h$. Indeed Taylor expansion gives quadratic separation near the top, and there is a fixed height gap outside any given neighborhood. On each tail separately write $p=\sqrt q$ and
$$
 b_\pm=p^{-1/2}\exp(\pm i\Theta),\qquad
 \Theta(s)=\int_R^s p(v)\,dv .
$$
Define the column matrix $B$ by the values and $s$ derivatives of $b_+,b_-$. Its determinant is $-2i$ and the columns have unit outward and inward fluxes in magnitude. Represent the exact data by $(u,u_s)^{\mathsf T}=B c$. Since $b_\pm''+q b_\pm=F b_\pm$ with
$F=3(p'/p)^2/4-p''/(2p)$, variation of constants gives
$$
 c'=M c,\qquad
 M=\frac{iF}{2p}
 \begin{pmatrix}1&e^{-2i\Theta}\\-e^{2i\Theta}&-1\end{pmatrix}.           \tag{3}
$$
Primes in this calculation are $s$ derivatives. In particular $|c_+|^2-|c_-|^2$ is conserved. The integrable matrix in (3) gives a transfer from $R$ to infinity with bounded inverse by solving the integral equation in either direction. Its endpoint coefficients define the flux amplitudes. The exponential left tail gives the usual purely ingoing horizon condition $c_-=0$ there. The right tail permits a logarithmic phase because $V_i$ can have a $1/x$ term.

We prove the $L^1(ds)$ difference of the matrices and their first parameter derivatives is $O(h^{1/3}(1+|\log h|))$. The estimates are in the bases whose phases are fixed at $R$.

**Near the peak.** On $R\le s\le d/\sqrt h$ with $d$ fixed sufficiently small, $p_h,p_*\asymp s$ and for $0\le j\le2$,
$$
 |\partial_s^j p|\le C s^{1-j},\qquad
 |\partial_s^j(p_h-p_*)|\le C\sqrt h\,s^{2-j}.
$$
Indeed the Taylor residual in $q_h-q_*$ and its first two derivatives is bounded by $C\sqrt h\,s^{3-j}$, and divide by $p_h+p_*$. Parameter derivatives of $q$ are $1,-W$ or $1,-W_p$, with $j$th derivatives bounded by $C s^{-j}$. The corresponding differences are $O(\sqrt h\,s^{1-j})$. Thus the displayed $p$ estimates improve by two inverse powers of $s$ after one parameter derivative, by differentiating the square root. It follows that $F/p=O(s^{-3})$ and its difference is $O(\sqrt h\,s^{-2})$, also valid for first parameter derivatives. The phase has parameter derivatives bounded by $C(1+\log s)$. The phase difference and its first parameter derivatives are bounded by $C\sqrt h\,s^3$. The exponential difference can also be bounded trivially. Consequently
$$
 \|M_h-M_*\|_{C^1_{\lambda,\beta}}
 \le C s^{-3}(1+\log s)\min(1,\sqrt h\,s^3).
$$
Integrating with a split at $s=h^{-1/6}$ gives the claimed rate. The individual matrices have integrable majorant $C s^{-3}(1+\log s)$ through first derivatives.

**Farther out.** Write $y=\sqrt h\,s\ge d$ and $p_h=h^{-1/2}P(y)$ with
$P^2=U_p-U+h\lambda-h^2V_0-h\beta W$ on the relevant side. Then $P$ is bounded above and away from zero. Each $\partial_y^j P$ for $1\le j\le3$ is bounded by $C(1+y)^{-1-j}$, by the tail assumptions and compactness in the middle. The same bounds hold for its parameter derivatives, with an additional factor $h$, and the undifferentiated parameter derivatives are $O(h)$. Thus $|F/p|ds\le Ch(1+y)^{-3}dy$, also valid through first parameter derivatives of the prefactor. The phase's parameter derivatives grow at most as $C(1+|\log h|+y)$ by integrating the bounds from $R$. This costs only $O(h(1+|\log h|))$ in the matrix integral. The Weber tail beyond the same cutoff costs the same or less by its direct $s^{-3}(1+\log s)$ estimate.

**Completion of transfer.** The integral equation for (3) and its first differentiated equation form a block triangular linear system with uniformly integrable coefficients. Variation of constants gives the stated convergence rate for the tail transfers, inverses and first parameter derivatives. On $[-R,R]$ the data equations in $(u,u_t)$ differ by $O(\sqrt h)$ in $C^1_{\lambda,\beta}$ by Taylor expansion, so the central transfers differ by this amount as well. The endpoint basis matrices and inverses converge at the same rate. Reverse the sign of the derivative row on the left to convert $s$ to $t$ there. Starting with unit outward amplitude on the left and no inward amplitude gives coefficients $A,B_{\rm in}$ on the right, with $|B_{\rm in}|^2=1+|A|^2$ by flux. Thus $T=1/|B_{\rm in}|^2$ inherits the $C^1$ bounds without division by small numbers.

## Limiting constant

Put $y=a^{1/4}t$, $\rho=(\lambda-\beta W_p)/\sqrt a$, $z=\sqrt2\,e^{-i\pi/4}y$ and $\eta=-i\rho/2$. The Weber equation is $u_{yy}+(y^2+\rho)u=0$. Denote the standard parabolic cylinder function by $\mathcal U(\eta,z)$ to distinguish it from the potential. The function $\mathcal U(\eta,z)$ is outgoing on the right by [DLMF 12.9.1](https://dlmf.nist.gov/12.9#E1). Its asymptotic phase is $y^2/2+(\rho/2)\log y$ up to a constant, with amplitude proportional to $y^{-1/2}$. The derivative asymptotic follows by the same expansion on a slightly wider sector and Cauchy estimates on the factored amplitude. Hence the solution has only the outgoing coefficient in the limiting basis. Its reflection $\mathcal U(\eta,-z)$ has equal outward flux magnitude on the left. By [DLMF 12.2.19](https://dlmf.nist.gov/12.2#E19), taking the minus signs with argument $-z$,
$$
 \mathcal U(\eta,-z)=-i e^{-i\pi\eta}\mathcal U(\eta,z)
                           +B\,\mathcal U(-\eta,iz).
$$
The last function is the conjugate of the right outgoing one on the real $y$ axis. The reflected coefficient magnitude squared is $\exp(-\pi\rho)$ when the transmitted coefficient is normalized to one. Conserved flux gives $|B|^2=1+\exp(-\pi\rho)$. This proves (1).

## Detector convention and locality

One may truncate the right side at any fixed $x_d>x_p$ and prescribe or measure the two amplitudes using the local value and derivative columns above. Anchor the phase wherever convenient since only magnitudes matter. In physical coordinates these columns obey
$$
 u_x/u=-P_x/(2P)\ \pm i P/h,\qquad P^2=U_p+h\lambda-U-h^2V_0-h\beta W.
$$
Use amplitudes normalized to equal unit flux. No unknown interior derivative enters this split if the detector sits in a known exterior. For this experiment truncate (3) there, treating its coefficient as zero beyond that point for the transfer estimate. The omitted limiting tail obeys the same far bound. This establishes (1) for the local split as well. This measures the ratio from the complex local Cauchy data, or from a calibrated separation of incoming and outgoing channels. An unsplit intensity of a standing wave is not that measurement.

A stronger locality fact is useful. If two problems agree throughout a fixed open collar of the peak in aligned $x$ coordinates, including their full potentials, their flux fractions differ by $O(h^2)$ uniformly for bounded $\lambda,\beta$, using the stated bases. This is a value estimate. On $y\ge d$ outside a smaller shared collar, (3) in $y$ has diagonal coefficients purely imaginary and off-diagonal coefficients of form
$h\,b(y)\exp(\pm 2i\Theta)$ with $|b|+|b'|\le C(1+y)^{-3}$ and $\Theta_y=P/h$. The whole matrix has $L^1$ norm $O(h)$. Its transfer is identity plus its integral plus $O(h^2)$ by the iterated integral series. Integration by parts once against the phase, using $P$ bounded below and the derivative bounds, makes each integrated off-diagonal entry $O(h^2)$, including any finite endpoint contribution. Exponentiating the integrated diagonal costs only $O(h^2)$. Each outer transfer is therefore a diagonal unitary matrix up to $O(h^2)$. The shared middle transfer is uniformly bounded by the preceding proof. Multiplication on either side by diagonal phases does not affect $|B_{\rm in}|$, proving locality. Equivalently this shows that truncating at the specified detector changes the infinite-end flux fraction by at most $O(h^2)$.

Dropping the real amplitude derivative $-P_x/(2P)$ at a finite detector generally introduces an order $h$ amplitude mixing. One cannot use the locality estimate for such a split without checking the resulting interference. A second peak at exactly the same height would also invalidate the tail separation in this proof.
