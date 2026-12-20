# Counting growing real modes for one resonant channel

Use the single-pole example of [the thermal clock](thermal_clock.md), Section 5. The pole is at $-i\epsilon$, $\gamma=2\pi\epsilon>0$, the probe density is $N>0$, and both reservoirs are at unit temperature and zero potential. Write $c=\pi^2/3$. Keep the instantaneous inventory law and local fluxes.

**Proposed theorem.** For each of the exact Fermi and compact sine-window profiles there is **exactly one** positive real characteristic root. It is simple and increases strictly with $N$. At fixed $N$ the sine-window root decreases strictly with the thermal coherence duration $\ell$, tending to the exact Fermi value as $\ell\to\infty$. At short coherence the growth rate is asymptotic to a positive constant divided by $\ell$. Thus this particular truncation sends the obstruction to higher frequencies. The assertions count positive real roots only.

## 1. Reduction to a scalar function

Use $k(r)$ and $b_s(r)$ of the thermal-clock proof. Put
$$
 \begin{aligned}
 H(r)&=2\pi r k(r)=\frac{2\pi^2r}{\sinh(2\pi^2r)}W(r),\\
 L_H(s)&=\int_0^\infty e^{-\gamma r} H(r)
                                  \frac{1-e^{-sr}}r\,dr .
 \end{aligned}
$$
Here $W=1$ for the exact Fermi profile. For the sine profile, $W(r)=W_0(r/\ell)$ with $W_0(z)=(1-z)\cos(\pi z)+\sin(\pi z)/\pi$ on $[0,1]$ and zero above. In either case $H$ decreases from one to zero, strictly while positive.

The particle and temperature columns decouple since the reflection impulse is real. The potential column of the incident variation is real symmetric and the temperature column imaginary antisymmetric. The particle response is
$$
                   J_{11}(s)=2\gamma\frac{s+\gamma}{s+2\gamma}
                                           \frac{L_H(s)}s>0 .
$$
Indeed the two single convolutions contribute $2\gamma L_H(s)/s$. For the double convolution integrate in the smaller lag $u$ and the difference of lags $r$, with the two possible time orders. The common factor $e^{-(s+2\gamma)u}$ gives the subtraction $2\gamma^2 L_H(s)/(s(s+2\gamma))$. Thus the particle equation including $Ns$ has no positive real root.

Integrate by parts in $I_s=\int_0^\infty e^{-\gamma r}b_s(r)\,dr$ using $k(r)\sim1/(2\pi r)$ at zero. The boundary term is essential, giving
$$
  2\pi I_s=\left(\tfrac12+\frac\gamma s\right)L_H(s)-1,\qquad
  J_{22}(s)=-\frac{\gamma(s+\gamma)}{2\pi}I_s .
$$
Consequently the thermal equation $Ncs+J_{22}(s)=0$ is
$$
 Q_H(s):=\left(1+\frac\gamma s\right)
          \left[\left(\tfrac12+\frac\gamma s\right)L_H(s)-1\right]
                =\frac{4\pi^2Nc}{\gamma}.                         \tag{1}
$$

## 2. A strictly increasing characteristic function

All derivatives below hold for $s>0$ by domination locally in $s$. Consider the constant auxiliary weights zero and one. We have $Q_0'(s)=\gamma/s^2>0$. With weight one, $L_1(s)=\log(1+s/\gamma)$ by differentiation and evaluation at zero. In $t=s/(s+\gamma)$ we obtain
$$
        Q_1=\frac1t\left[\left(\frac1t-\frac12\right)
               \log\frac1{1-t}-1\right]
            =\sum_{j\ge1}\frac{j t^j}{2(j+1)(j+2)},
$$
so $Q_1'(s)>0$ as well.

For every fixed $s$ put $P(s)=(1+\gamma/s)(1/2+\gamma/s)$. The logarithmic derivative of the positive part of the integrand, multiplied by $s$, is
$$
          \frac{sP'(s)}{P(s)}+\frac{sr}{e^{sr}-1}.
$$
This expression decreases strictly with $r$. Hence as the upper endpoint $R$ of a truncated integral increases, the derivative $Q_{\mathbf1_{[0,R]}}'(s)$ can only increase and then decrease, allowing a missing portion. Its infimum is at one of the endpoints $R=0,\infty$. Every decreasing weight $H$ here is a probability mixture of such indicators, by the positive measure $-dH$. Therefore
$$
                      Q_H'(s)\ge\min(Q_0'(s),Q_1'(s))>0 .
$$
At zero, $L_H(s)/s\to\int e^{-\gamma r}H(r)\,dr<1/\gamma$, so $Q_H\to-\infty$. At infinity,
$$
       L_H(s)=\log(1+s/\gamma)-D_H+o(1),\qquad
       D_H=\int_0^\infty e^{-\gamma r}\frac{1-H(r)}r\,dr<\infty ,
$$
by dominated convergence using $1-H(r)=O(r^2)$ at zero. Thus $Q_H\to+\infty$. This proves uniqueness, simplicity and strict increase of the root with $N$. It also gives the explicit high-density law
$$
         \log(s/\gamma)=8\pi^2Nc/\gamma+2+D_H+o(1).
$$

## 3. The short coherence limit

Increasing $\ell$ increases $H$ pointwise, strictly on part of the integration range. Formula (1) gives the stated strict ordering of roots and convergence to the exact Fermi root by dominated convergence at each fixed $s$. As $\ell\downarrow0$ set $s=\sigma/\ell$ with fixed $\sigma>0$. Rescaling $r=\ell z$ in (1) gives
$$
    Q_H(\sigma/\ell)\longrightarrow
      \frac12\int_0^1 W_0(z)\frac{1-e^{-\sigma z}}z\,dz-1 .
$$
The integrand is bounded by $\sigma$. The limit function increases continuously from $-1$ to $+\infty$, the latter by monotone convergence since $W_0(0)=1$. Denote the unique solution equating this limit to $4\pi^2Nc/\gamma$ by $\sigma_*$. By bracketing with fixed $\sigma$ on either side one gets $\ell s\to\sigma_*$.

## 4. An independent sign test with passive cross coupling

Specialize to the exact Fermi profile and $\gamma=2\pi^2$. At $s_n=4\pi^2 n$, integer $n\ge1$, one has
$$
      L_H(s_n)=\int_0^1\frac{1-x^n}{1-x}\,dx
              =\sum_{j=1}^n 1/j=H_n
$$
by $x=e^{-4\pi^2r}$. The two entries of the flux derivative simplify to
$$
 J_{11}=\frac{2n+1}{2n+2}\frac{H_n}n,\qquad
 \frac{J_{22}}{\pi^2}=-(2n+1)\left(\frac{n+1}{2n}H_n-1\right).
$$
Replace flat storage by the passive admittance
$$
          Y(s)=\frac{s}{100\pi^2}\operatorname{diag}(1,c)
                    +\begin{pmatrix}0&5/2\\-5/2&0\end{pmatrix}.
$$
Its Hermitian part is positive definite in the right half-plane. At the displayed frequencies
$$
 \det(J+Y)=25/4+\pi^2\left(J_{11}+n/25\right)
                              \left(J_{22}/\pi^2+n/75\right).
$$
The elementary bounds $9<\pi^2<10$ give a positive sign at $n=2$ and a negative sign at $n=3$. Thus this nonsymmetric example has a real growth rate in $(8\pi^2,12\pi^2)$, in agreement with [the general passive obstruction](passive.md). The [challenge checker](finite_test.py) verifies the two signs with rational arithmetic. The real-root count in Sections 1–3 pertains to ordinary flat storage.

These results concern linearized feedback in a model with unlimited frequency range. They do not test a physical device or specify nonlinear time evolution.
