# Independent review of oscillating corrections at tied contacts, 26 December 2026

I checked the 167-line [contactoscillation.tex](contactoscillation.tex) draft against [multicontact.tex](multicontact.tex) and the moment bounds in [pc-real.tex](pc-real.tex). I found no gap. Both contacts can occur at the critical probability with exactly equal scale derivatives. The two normalized corrections oscillate in opposite directions. This is an internal proof review conditional on the preceding theorems.

## Existence of the law, lines 23–69

Let $N=\lfloor H/\delta\rfloor$. For fixed $H$ the mass $\omega\delta$ at $N$ changes the mean from two by $\omega\delta(N-2)\to\omega H$. Its contribution to $(\phi(\rho)-1)/\delta$ relative to the displaced mass at two is $\omega(\rho^N-\rho^2)\to\omega(e^H-1)$. The remaining tail changes both limits by zero since $\sum k^{-4}<\infty$. At $1-\delta b$ the corresponding limit for the decrement is $\omega(1-e^{-bH})$ and its derivative tends to $\omega H e^{-bH}$, locally uniformly. The probability at two stays positive. The power tail gives radius exactly $\rho$, and the first two derivatives are finite there.

The contact equation is equivalently
$$
 (m-1)(1-\phi(1-p_*))=\phi(\rho)-1-m\delta .
$$
The right side divided by $\delta$ tends to $\omega(e^H-1-H)>0$. The left side divided by $\delta$ at $p_*=\delta b$ converges locally uniformly to $(m_H-1)B_H(b)$, strictly increasing from zero to infinity. Bracketing the limiting root proves existence and convergence, and strict monotonicity gives uniqueness. As $H\to\infty$, the limiting right side tends to $1/2$ and $B_H(b)=2b+O(\omega)$ for all $b\ge0$. Thus $b_H\to1/4$.

In these successive limits $\phi'(1-p_*)\to2$ and $(\phi(\rho)-\phi(1-p_*))/\delta\to 5/2+1/2=3$. The two prescribed active moments consequently tend to $1+4=5$ and $3/((1/4)^2\cdot 1\cdot2)=24$. At $m=2$ the cross-section of the moment triangle at first coordinate five runs from $12$ to $8+(20\cdot2^{20}-8)/(2^{20}-4)>28$. Thus the target is strictly interior, and the three positive probabilities persist under small changes of the mass, both moments and $m$. The oscillatory tail is admissible since
$$
 -B'(x)=\frac{2+\sin(\log\log x)-\cos(\log\log x)}{x\log^2 x}
$$
is bounded between positive constants times $1/(x\log^2 x)$. Its first tilted moment is exactly $\zeta B(21)$ and the other two required contributions are bounded by it. This also shows that every tilted moment of order $1+\xi$, $\xi>0$, diverges, consistent with the higher-moment conclusion of the preceding section.

## Criticality and tied derivatives, lines 71–108

The integer generating function recursion gives $g_0=g_1=\rho$ by the first target and the equation for $p_*$. Because all positive inputs are at least two, $q_1=1-\phi(1-p_*)$. In particular $q_1/\delta\to B_H(b_H)$ at fixed $H$. The limiting value of $h_2/\delta$ is therefore
$$
 \frac{C_H-(m_H-1)B_H(B_H(b_H))}{m_H}\longrightarrow\frac{5/2-1}{2}=\frac34 .
$$
For integer inputs the first tilted moment obeys the exact formula
$$
 M_{1,i+1}=\frac{\phi'(g_i)}m M_{1,i}
       -\frac{\phi(g_i)-\phi(1-q_i)}m .
$$
This remains valid at the radius by finiteness of $\phi'(\rho)$. The contribution of the exceptional degree to $\phi'(\rho)$ is at most $\omega H e^H=H/2$, so $M_{1,2}=O(H^2\delta)$ since $M_{1,0}/\delta\to6$ in successive limits. At $1+0.9\delta$ the exceptional contribution to $\phi''$ is at most $H^2 e^{-H/10}/(2\delta)$. The remaining contributions are uniformly bounded. It follows that $K_0M_{1,2}\le C(H^2\delta+H^4 e^{-H/10})$. One can first choose a large fixed $H$ and then a small fixed $\delta$ making this smaller than both $c_0/2$ and $(c_0/2)\log(9/8)$ while meeting the moment and $h_2$ conditions. No uniform interchange of limits is necessary.

While $h_i\le0.9\delta$, convexity and the derivative bound give the two inequalities in the draft. For integers the loss in the displayed moment identity is even at least $h_i$. Summing the losses and multiplying the growth bounds keeps all subsequent $h_i$ strictly below $0.9\delta$ and makes their sum finite. This argument does not invoke the strict subcritical test across the earlier contacts. It proves $F_\infty=0$ directly, for example by $\mathbb E X_i\le h_i/\log m$. For larger parameters $g_0>\rho$, whence $g_1=\infty$ in contradiction with the moment bound at zero free energy. This identifies $p_c=p_*$ and excludes all further contacts.

With $D_*=(\phi(\rho)-\phi(1-p_c))/m$ the exact identity gives $M_1=uM_0-D_*>0$. Positivity follows also from $g_1=\rho>1$. Differentiating the integer recursion from the left, equality of $\gamma_0$ and $\gamma_1$ reduces to
$$
 \frac{\delta D_*}{p_c M_0}=\frac{a}{m}\phi'(1-p_c).
$$
Substituting $M_0=p_c\mathbb E[X_0^*m^{X_0^*}]$ gives precisely the second prescribed target. Thus this is an exact tie at the chosen finite parameters.

## Selection of the active contact and oscillation, lines 110–166

The finite first tilted moment and exact tie give $\theta\sim\gamma d$ by the preceding section. In the nonlinear remainder of the initial tilt, the low part $k\le\theta^{-1/2}$ after division by $\theta$ costs $O(\sqrt\theta)$. From there through $1/\theta$ the bound is $O(1/L^2)$ by $\log k\ge L/2$. Above $1/\theta$ the difference from the telescoping tail is bounded by $C\theta^{-1}L^{-2}\sum_{k>1/\theta}k^{-2}=O(L^{-2})$. Rounding the threshold costs $O(\theta/L^2)$. The finite atoms and the mixed perturbation contribute $O(\theta^2+d\theta)$ before division. This gives the claimed $R$ with positive lower bound $p_c\zeta\theta/L$.

In the expansion of $G_1$ the terms beyond $u(G_0-\rho)$ to first order are $D_*\theta-a\phi'(1-p_c)d/m=D_*t$. The second derivative at $\rho$ is finite, and all evaluations of $\phi$ stay on the permitted side of the boundary. If $G_0=\rho$ along a sequence, $G_1-\rho=(D_*/M_0)R+o(\theta/L)>0$, impossible. Thus $G_1=\rho$ and $G_0-\rho=-D_*R/M_1+o(\theta/L)$. Using $\rho\mu_0=M_0$ and $\theta K\sim3L$ gives
$$
 \frac K{\mu_0}\log(G_0/\rho)
 =-\frac{3D_*p_c\zeta}{M_0M_1}s+o(1).
$$
The later derivative multiplier for contact zero is $u$ and that for contact one is one. This proves the stated $c(p)$, with $\ell=1$ and $c_D=\delta^2$.

Multiplication by $\gamma d/\theta=1-u p_c\zeta s/(M_1 L)+o(1/L)$ changes the correction by $-3u p_c\zeta s/M_1+o(1)$, before the shift $3(L-L_d)=-3\log\gamma+o(1)$. Since $0<D_*<uM_0$, the derivative of $T_*$ is strictly between zero and $\lambda<3u p_c\zeta/M_1$. The second limiting function is therefore strictly decreasing. For example $d=\exp(-\exp(2\pi n+\pi/2))$ and $d=\exp(-\exp(2\pi n+3\pi/2))$ yield limiting phases three and one. Each correction has two distinct subsequential limits.
