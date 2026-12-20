# Four channels suffice with local thermal contacts

**Proposed analytic result and reproducible interval certificates.** A two-probe electronic bridge at temperatures 2 and 1 must generate at least .02 power with efficiency at least .475. The [electrically contacted model](../2026-12-20-steady-emulation/bridge/README.md) needs six internal electronic channels. Here we let each floating electronic probe exchange heat with the reservoir on its own side. All heat supplied by the hot reservoir is charged. This changes the resource budget. The sharp minimum is **four electronic channels**. For eight channels the best possible steady allowance for direct heat leakage rises from about 81.2 to 207.2 attowatts at a 1 K cold bath. The [finite-filter proof](construction.md) guarantees 172.6 attowatts under specified errors.

The optimization below gives the leakage limit as a function of channel count. With unbounded strength of the added thermal contacts the limit grows as the square of the natural logarithm of that count. The [original topology](thermalbound/README.md) has a finite ceiling even at unbounded channel count. Both claims refer to ideal steady systems with no material constraints. The extra heat ports are essential to the difference.

## 1. Admissible engines

Energies and temperatures are in units with cold temperature, Boltzmann's constant and Planck's constant equal to one. The hot and cold Fermi reservoirs have potentials $0,V$ and temperatures $2,1$. Use $V>0$ by particle-hole reflection. Each reservoir swaps one electronic mode completely with a floating probe, A and B respectively. The two probes exchange electrons through a time-independent measurable transmission $0\le\tau\le n$. This means $n$ internal modes on each side. The system has $2n+2$ probe modes. Let $F(x)=1/(1+e^x)$, $c=\pi^2/3$.

A hot-side heat contact injects $H(T)$ into A, a cold-side one extracts $C(U)$ from B at their actual temperatures $T,U$. These are passive monotone couplings with $H(2)=C(1)=0$, $H$ nonincreasing and $C$ nondecreasing. There is no extra driving. Optional passive heat leaks connect A to B, A to the cold bath, the hot bath to B, and the two baths directly. Write their rates $d_{AB},d_{AC},d_{HB},d_{HC}$ in the indicated directions, and $d$ for their sum. Ordinary passive heat links are zero at equal temperatures and direct heat toward the colder endpoint. They carry no charge. The sharp leakage limit is for forward operation $T>U$ and includes the case with only direct leakage. We address the other ordering separately for the minimum channel count.

At a steady operating point let $I>0$ be the particle rate and $P=VI$ the delivered power. The full contact moments give $\mu_A=-I,\mu_B=V+I$. Put
$$
 j(E)=F((E+I)/T)-F((E-V-I)/U),\qquad (I,Q)=\int (1,E)\tau j\,dE.
$$
Here $Q$ is electronic energy across the bridge. The total hot heat rate is $Q+d$. In fact
$$
 \frac c2(4-T^2)+H(T)=Q+I^2/2+d_{AB}+d_{AC},
$$
$$
 \frac c2(U^2-1)+C(U)=Q-P-I^2/2+d_{AB}+d_{HB}. \tag{1}
$$
These follow by subtracting full-line moments $\mu,(\mu^2+cT^2)/2$. The extra hot energy directed to B or to the cold bath must also be counted. The efficiency target is exactly $d\le(40/19)P-Q$ for positive heat input.

For $T>U$ positivity of electronic entropy on the bridge gives
$$
 (Q-P-I^2)/U>(Q+I^2)/T .
$$
This follows by integrating the occupation difference times the difference of inverse Fermi arguments, strict since $I>0$. Thus $Q>P+I^2$, and (1) forces $T\le2$, $U\ge1$. If $T>2$ both leaks out of A are nonnegative, contradicting the first balance. If $U<1$ both leaks into B are nonnegative, contradicting the second.

For completeness $T=U$ makes $j$ negative everywhere. If $T<U$, the same entropy inequality gives $Q<-I^2$. Then $T\ge1$ by the first balance and $U\le2$ by the second. This ordering is impossible in the absence of both opposite-bath paths. Even if allowed, reflecting energy $E'=V-E$ and exchanging A and B puts the electronic integrals in forward form with temperatures $U,T$, the same $I$ and energy $Q'=P-Q$. Actual hot input is
$$
 Q' + (c/2)(3+U^2-T^2)+H(T)+C(U)-d_{AB}+d_{HC}\ \ge\ Q' .
$$
This follows by eliminating $d_{HB}$ from (1). The upper bound for the electronic margin below therefore still excludes three channels. In this reversed case we make no claim about maximizing the sum of signed leakage terms.

## 2. Exact reduction to a single passband

Set $p=.02$, $a_0=2/19$, $a=a_0+\lambda$, $b=3+2a$ with $0\le\lambda\le1/4$. We maximize the supported objective $(2+a)P-Q$. Subtracting $\lambda p$ gives an upper bound on the desired margin at $P\ge p$. Define
$$
 h=V+2I,\quad x=2V+3I,\quad t=E-x,\qquad
 f(h,t)=F(h+t/2)-F(h+t).
$$
The actual crossing energy is $[TV+(T+U)I]/(T-U)\ge x$. Wherever $j$ is positive, $t>0$ and $j\le f(h,t)$, by $T\le2,U\ge1$. At $t<0$ the current density is nonpositive. For a forward engine at the efficiency target, $Q/I$ exceeds its actual crossing because the first centered moment is positive. To use a supporting line when the actual crossing exceeds $x$, put its excess equal to $\delta\ge0$. For any $r>0$ we claim
$$
 rI-\int t\,\tau j\,dE\ \le\ n A(h,r),\qquad
 A(h,r)=\int_0^r (r-t)f(h,t)\,dt . \tag{2}
$$
Indeed if $\delta\le r$ only $\delta<t<r$ gives a positive contribution. If $\delta>r$, centering at $\delta$ gives left side strictly below $(r-\delta)I<0$. No truncation of negative spectral currents is assumed.

Write $K(h,r)=\partial_r A=\int_0^r f(h,t)\,dt$. The objective is
$$
 ahI-bI^2-\int t\,\tau j\,dE
 \le nA(h,r)+(ah-r)^2/(4b).
$$
Choose the unique $0<r<ah$ with
$$
 r+2bnK(h,r)=ah . \tag{3}
$$
Equality in the temperature-clamped limit $T=2,U=1$ is obtained with $I=nK(h,r)$, $V=h-2I>0$ and full transmission on $0<t<r$ only. This selection is self-consistent because the band can be positioned after $I$ and $V$ have been determined. Thus the upper envelope at $h$ is exactly $L(h)=nA+bI^2$ in the limit. It is approachable with finite contacts by Section 5.

The argument uses the boxcar idea from [Whitney, Phys. Rev. Lett. 112, 130601](https://doi.org/10.1103/PhysRevLett.112.130601). The full-mode charge resistance and added heat contacts change the optimization. An upper bound for an isolated one-mode electronic terminal cannot be applied to the total heat of the enlarged system.

## 3. No missed voltage maxima

Let
$$
 D(h,t)=-\partial_h\log f=1-F(h+t/2)-F(h+t),\quad
 M(h,r)=-A_h/K.
$$
Then $M$ is the mean of $(r-t)D(h,t)$ on $[0,r]$ with density $f/K$. At the solution of (3) the derivative of $L$ is $nK(a-M)$ since the derivative of the right side of the support bound with respect to $r$ vanishes.

We show that $M(h,r(h))$ increases strictly from zero to infinity. First, $r(h)$ increases because $K_h<0$. For fixed $r\le ah$ the function $(r-t)D$ decreases strictly in $t$. Indeed $D\ge\tanh(h/2)$ and $D_t\le(3/8)\operatorname{sech}^2(h/2)$, while $3ah/8<\sinh(h)/2$. The differentiation formula for a normalized average gives
$$
 M_h=\mathbb E[(r-t)D_h]-\operatorname{Cov}((r-t)D,D)>0,
$$
using opposite monotonicities. This applies whenever $r\le ah$.

For fixed $h$, $M$ also increases strictly with $r$. The identity
$$
 f(h,t)=\frac{\sinh(t/4)}{2\cosh(h/2+t/4)\cosh(h/2+t/2)}
$$
shows strict log concavity in $t>0$. Thus $K(h,t)/f(h,t)$ increases, since it is the integral of $f(h,t-u)/f(h,t)$ from 0 to $t$, with increasing integrand at fixed $u$. For the quantile $s$ defined by $K(h,s)=qK(h,r)$ with $0<q<1$, differentiation gives
$$
 0<ds/dr=\frac{K(h,s)/f(h,s)}{K(h,r)/f(h,r)}<1 .
$$
Both $r-s$ and $D(h,s)$ therefore increase. Integrate over $q$. As $h\downarrow0$, $M\le ah$. For fixed $n$ and $h\to\infty$, $K\le e^{-h}$, $r\sim ah$ and the normalized mean $t$ remains bounded since $e^h f$ converges to $e^{-t/2}-e^{-t}$ with an integrable first-moment majorant. Hence $M\to\infty$. The single root $M=a$ is the unique global maximizer. The two root equations vary continuously with $a$.

## 4. The power constraint, for every channel count

At $a=a_0$ the maximizing power increases strictly with $n$. For fixed $h$ the root in (3) decreases with $n$, hence the maximizing $h$ increases by Section 3. At the maximum $M=a$ forces $r$ to decrease as $h$ increases. Consequently $I=(ah-r)/(2b)$ increases. Also $P=(h-2I)I$ increases in both variables throughout $0<I<ah/(2b)<h/4$. To compare the two values, increase $h$ first and then $I$.

The [rational checker](frontier.py) proves $P>.02$ for $n=9$ at $\lambda=0$. Therefore every $n\ge9$ uses this unconstrained optimizer. For $1\le n\le8$ the checker brackets two positive $\lambda$ values for which the maximizing powers straddle $.02$. By continuity some $\lambda$ gives $P=.02$. Its supported upper bound minus $\lambda p$ is attained in the clamped limit at this very power. Thus, writing $L_n(a)$ for the globally optimized support, the sharp signed margin is
$$
 \boxed{\ \min_{0\le\lambda\le1/4} [L_n(a_0+\lambda)-\lambda p]\ } . \tag{4}
$$
The margin is negative for $n\le3$. There is then no feasible nonnegative leakage. The first positive entry is $n=4$. Every lower nonnegative bypass than a positive entry is feasible, with arbitrarily many thermal conductance units allowed.

| $n$ | Lower bound on signed supremum | Upper bound |
|---|---|---|
| 3 | −.000168975468 | −.000168975330 |
| 4 | .000145315591 | .000145315698 |
| 5 | .000355503850 | .000355503930 |
| 6 | .000508518902 | .000508518958 |
| 7 | .000626231411 | .000626231444 |
| 8 | .000720369901 | .000720369913 |
| 9 | .000798934509 | .000798934510 |
| 12 | .001016240915 | .001016240917 |
| 16 | .001281390945 | .001281390947 |
| 64 | .003424735937 | .003424735940 |

**Reproducible arithmetic.** Run the checker with Python 3 and assertions enabled, [transcript here](frontier.txt). For each proposed parameter it brackets $h$ by $\pm10^{-10}$ around a numerical guess, solves (3) by outward bisection at both endpoints and checks the strict signs of $-A_h-aK$. The guessed points supply no assumptions. With $q=e^{-h}$ and $z=e^{-r/2}$, expand the Fermi factors geometrically. The contributions to $K,A,-A_h$ are $(-1)^{k+1}q^k$ times
$$
 (1-z^k)^2/k,\qquad B_k=r/k-(1-z^k)(3-z^k)/k^2,\qquad kB_k
$$
respectively. Every tested box has $q<1/20$, $r<1$. Truncating after 17 terms costs at most $\sum_{k\ge18}k/20^k<20/20^{18}$ in each sum. The exponential is enclosed by degree 23 Taylor sums at $1/16$ of the argument with twice the next term as remainder bound, four squarings and reciprocation. The checker uses monotonicity in $h,r$ to enclose $I$ and $A$. At either multiplier the dual gives an upper bound. The explicit optimum at the higher power gives a lower bound by subtracting $\lambda P$ from the support. This last step avoids treating a near-equality as a feasible design.

## 5. Attainability and local stability

For a fixed clamped optimizer choose slightly greater band width if needed to get $P>p$. With $h$ fixed, $I=nK$ increases and $I<h/4$ with slack. Keep this perturbed band and voltage fixed. At $T=2,U=1$ the scalar particle balance is a simple root as a function of $I$, since the integral of $\tau j$ strictly decreases when $\mu_A=-I,\mu_B=V+I$ move apart. At $T=2-\epsilon,U=1+\epsilon$ it has a nearby solution. Compute the new $Q$ by integration. In (1) set all leakage except $d_{HC}$ to zero. The required $H,C$ are both strictly positive for small $\epsilon$ by the strict crossing inequality. Linear laws with slopes of magnitude equal to the required flows divided by $\epsilon$ realize the states exactly. Their conductances tend to infinity, but each design is finite.


In $(\mu_i,T_i)$ coordinates particle inventories are $\rho_i\mu_i$ for constant positive densities $\rho_i$. After subtracting $\mu_i$ times the particle equation, the heat equations have positive left coefficients $\rho_i cT_i$. For fixed temperatures the outward particle Jacobian is
$$
 \begin{pmatrix}1+p_A&-p_B\\-p_A&1+p_B\end{pmatrix},
 \qquad p_i=\int\tau f_i(1-f_i)/T_i>0 .
$$
It has positive trace and determinant after positive row rescaling. The temperature block of the dynamics has negative diagonal of order $1/\epsilon$ from the linear heat contacts, plus bounded terms. All other blocks are bounded. The two fast eigenvalues lie in the left half-plane for small $\epsilon$ by scaling the matrix by $\epsilon$. For the remaining eigenvalues, every candidate in the closed right half-plane has temperature-block resolvent of norm $O(\epsilon)$ uniformly there by a diagonal inverse and Neumann series. The Schur complement is then an $O(\epsilon)$ perturbation of the stable fixed-temperature particle dynamics, whose resolvent on the closed right half-plane is uniformly bounded. Hence no such eigenvalue exists. This proves local exponential stability for all sufficiently small $\epsilon$ at each fixed pair of densities. It establishes equality of the suprema in (4) even under local stability. The finite-site construction below has a separate uniform stability check.

## 6. Large arrays

Let $R$ be the unique positive root of
$$
 R-\frac{\int_0^R t(e^{-t/2}-e^{-t})\,dt}{\int_0^R (e^{-t/2}-e^{-t})\,dt}=a_0 .
$$
The quantile argument above proves uniqueness. As $n\to\infty$, the maximizing $h$ increases without bound. Otherwise $r\ge a_0$ since $M\le r$, and (3) fails for large $n$. The maximizing $r$ decreases to $R$ by uniform convergence on bounded intervals of $e^h f$ and $D\to1$. Put $k=(1-e^{-R/2})^2$, $b_0=61/19$, $N=\log n$. Equation (3) implies
$$
 h=N-\log N+\log(61k)+o(1),\qquad I\sim h/61.
$$
Indeed $I=(a_0 h-r)/(2b_0)=n e^{-h}(k+o(1))$. At the maximizing pair the objective is $a_0 h I-b_0 I^2-I\bar t$ with the mean $\bar t\to R-a_0$. Thus the leakage supremum satisfies
$$
 L_n(a_0)=\frac{(N-\log N+\log(61k))^2}{1159}
 -\frac{R-a_0}{61}N+o(N).
$$
The ideal growth uses increased thermal conductances, bias and total heat throughput. It does not imply a finite-power-density or finite-material scaling advantage. Neither this asymptotic statement nor the finite enclosures allow hidden free energy from a third temperature.
