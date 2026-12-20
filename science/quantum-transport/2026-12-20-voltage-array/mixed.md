# A sharp two-polarity inequality at the interval transition

Use the critical interval and notation of Section 2 of the [second-band opening law](opening.md), at any fixed $r_c<r<1$. Thus
$$
 \Phi(z)=F(x_1+z)-F(y_1+z/r),\qquad
 G(z)=e^{-z}-c e^{-z/r},\qquad
 c=\frac{1-e^{-\ell}}{1-e^{-\ell/r}},\qquad
 m=\frac{\eta}{e^{-x_1}(1-c)} .
$$
Write $A_i=e^{-x_i}$, $B_i=e^{-y_i}$ for the endpoint odds and
$$
     \theta_*=\frac{1-m}{1+(A_1A_2)^{-1}},\qquad
     \Phi_\theta(z)=(1-\theta)\Phi(z)+\theta\Phi(\ell-z).
$$

**Lemma.** For every $0\le\theta\le\theta_*$,
$$
          \Phi_\theta(z)-mA_1G(z)
          \begin{cases}
             >0 & z<0\ \text{or}\ z>\ell,\\
             <0 & 0<z<\ell .
          \end{cases}                                             \tag{1}
$$
The only zeros are $0,\ell$, both simple. The bound on $\theta$ is sharp since the coefficient of $e^{-z}$ at the right end is $A_1(1-m)-\theta(A_1+A_2^{-1})$.

By linearity it suffices to prove the assertion at $\theta_*$. The pure inequality at $\theta=0$ is (2) of the opening law, with simple endpoint zeros because its ratio crosses one on strict decreasing and increasing branches. We keep hot endpoint occupations $p_i=F(x_i)$ and cold occupations $q_i=p_i-\eta$, with
$$
            0<p_2<p_1<1/4,\qquad
            \eta=\frac{2p_1p_2}{1+p_1+p_2}.
$$

## 1. The left half

With $X=(x_1+x_2)/2$, $Y=(y_1+y_2)/2$ and $t=1/r-1$, the sign of
$\Phi(\ell/2+w)-\Phi(\ell/2-w)$ for $w>0$ is that of
$$
 \frac{\cosh X\,\sinh((1+t)w)+\sinh(tw)}{\sinh w}-\cosh Y.
$$
This follows by subtracting the two Fermi differences. The ratio increases strictly, since the ratios of the coefficients of $w^j$ in its numerator and denominator,
$\cosh X(1+t)^j+t^j$, increase strictly over odd $j\ge1$. Indeed the first term increases by more than $2t$ at each step and the second loses at most $t$, since $0<t<1$. The power-series ratio assertion follows by differentiating and pairing terms of interchanged indices. As both endpoint values are $\eta$, the sign is that of $w-\ell/2$.

For $z<\ell/2$ the change $\Phi(\ell-z)-\Phi(z)$ thus reinforces the pure signs, and preserves simplicity at $z=0$. At $\ell/2$ the pure strict sign is unchanged.

## 2. A derivative on the right half

Put
$$
 a=\sqrt{A_1A_2},\quad b=\sqrt{B_1B_2},\quad
 h=e^{\ell/2-z}\in(0,1],\qquad
 \rho=\frac{\theta_*}{(1-\theta_*)a^4}.
$$
Here $0<b<a<1/3$. Write $s=(p_1+p_2)/2$ and $d=\sqrt{p_1p_2}$. Substitution in the endpoint formulas gives
$$
     a^2=\frac{d^2}{1-2s+d^2},\quad b^2=\frac{d^2}{1+2s+d^2},\quad
     \rho=\frac{(1-2s)(1-2s+d^2)}{1-4s^2+(3+2s)d^2}\in(0,1).
                                                                    \tag{2}
$$
Let $D(x)=x/(1+x)$. The mixed profile divided by $1-\theta_*$ is
$$
       D(ah)-\rho a^4D(h/a)
          -D(bh^{1+t})+\rho a^4D(h^{1+t}/b).
$$
Subtract $mA_1G(z)/(1-\theta_*)$. Its hot term cancels the linear term in $h$ by the definition of $\theta_*$. Its cold term becomes constant after division by $h^{1+t}$. Thus the derivative in $h$ of the resulting quotient is $-a^2 h^{-t}$ times
$$
 \begin{aligned}
  K(h)&=F_0(h)-t H_0(h)-(1+t)h^{2t} G_0(h^{1+t}),\\
  F_0(h)&=\frac1{(1+ah)^2}-\frac{\rho a^2}{(a+h)^2},\\
  H_0(h)&=\frac1{1+ah}-\frac{\rho a}{a+h},\\
  G_0(h)&=\frac{(b/a)^2}{(1+bh)^2}-\frac{\rho a^2}{(b+h)^2}.
 \end{aligned}                                                     \tag{3}
$$
We will prove $K(h)>0$ throughout $0<h\le1$. Since the difference in (1) vanishes at $z=\ell$, strict decrease of the quotient in $h$ then gives both signs and simplicity on this half.

First $F_0-tH_0>0$. Indeed for $x\ge0$ the function
$$
          \frac{1-t(1+x)}{(1+x)^2}
$$
is strictly decreasing while positive, then stays nonpositive. Apply this at $x=ah$ and $h/a$, with $0<\rho<1$ and $t<1/6$. Also $w^2G_0(w)$ is increasing where positive, with positivity persisting to the right. Factor out $((b/a)w/(1+bw))^2$ and use strict decrease of $(1+bw)/(b+w)$. Therefore it suffices to prove
$$
                 F_0(h)-G_0(h)>t[H_0(h)+G_0(h)].                 \tag{4}
$$

We reduce (4) to $h=1$. Write
$$
 \begin{aligned}
 F_0-G_0 &= N_+ +N_- , \qquad H_0+G_0= D_+-D_-,\\
 N_+&=\frac{(a-b)(a+b+2ab h)}{a^2(1+ah)^2(1+bh)^2},\qquad
 N_-=\frac{\rho a^2(a-b)(a+b+2h)}{(a+h)^2(b+h)^2},\\
 D_+&=\frac1{1+ah}+\frac{(b/a)^2}{(1+bh)^2},\qquad
 D_-=\frac{\rho a}{a+h}+\frac{\rho a^2}{(b+h)^2}.
 \end{aligned}
$$
The three ratios $N_+/D_+$, $N_-/D_+$ and $D_-/D_+$ all decrease. For the first, apart from constants the ratio is
$$
        \frac{a+b+2ab h}
           {(1+ah)[(1+bh)^2+(b/a)^2(1+ah)]},
$$
and $2ab/(a+b)<a$. For the others, the logarithmic derivatives of $N_-$ and $D_-$ are at most $-1/(1+a)$ on this interval. For $N_-$ use $2/(a+b+2h)\le1/(b+h)$. The logarithmic derivative of $D_+$ is at least $-2a>-1/(1+a)$. This proves the reduction after division of (4) by $D_+$.

## 3. The midpoint estimate

First,
$$
            t\le T(s),\qquad T(s)=\frac{2s(1-2s^2)}{1+s}.
$$
Indeed put $v=(p_1-p_2)/2$ and $A(z)=\sum_{j\ge0} z^j/(2j+1)$. Using
$$
 \frac{B_1}{A_1}
       =\frac{1-p_1}{1+p_1}\frac{1+2v}{1-2v}
$$
and its counterpart at the second endpoint gives
$$
 t=\frac{\log(B_1/A_1)-\log(B_2/A_2)}{\log(A_1/A_2)}
 =\frac{4A(4v^2)-A(v^2/(1+s)^2)/(1+s)-A(v^2/(1-s)^2)/(1-s)}
        {A(v^2/s^2)/s+A(v^2/(1-s)^2)/(1-s)} .
$$
The constant coefficient ratio is $T(s)$, and at order $v^{2j}$ for $j\ge1$ the ratio is at most $4s(4s^2)^j\le s<T(s)$.

Rationalize the two square roots in (2) by setting
$$
 k=\frac{\sqrt{1-2s+d^2}+\sqrt{1+2s+d^2}}2,\qquad
 p=s/k^2,\quad y=d/k.
$$
Since $d<s$, $k<1$ and $0<y<p$. Also $k^2\ge(1+\sqrt{1-4s^2})/2$, so $s<p\le 2-\sqrt3<.27$. We have
$$
 a=\frac{y}{1-p},\qquad b=\frac{y}{1+p},\qquad
 s=\frac{p}{1+p^2-y^2},\quad d^2=\frac{y^2}{1+p^2-y^2}.
$$
The function $T$ increases through $.27$ since $1-6p^2-4p^3>0$ there. Thus it suffices to verify (4) at $h=1$ with $T(p)$ in place of $t$. If $H_0+G_0\le0$, (4) holds directly as $N_++N_->0$.

Here is a polynomial check. Put
$$
     Z=(1+p^2-y^2)^2[1-4s^2+(3+2s)d^2]>0 .
$$
Substitute the preceding expressions and (2) into
$$
   \frac{(1+p)(1-p+y)^2(1+p+y)^2 Z}{4p(p-y)(1-p)}
      \,[F_0(1)-G_0(1)-T(p)(H_0(1)+G_0(1))].
$$
The result is a polynomial with constant one. Its negative monomials, grouped by total degree and with minus signs removed, are
$$
 \begin{aligned}
 &3p^2+y^2,\\
 &6p^3y,\\
 &4p^5+4p^4y+16p^3y^2+2p^2y^3+2y^5,\\
 &p^4y^2+6p^3y^3+y^6,\\
 &2p^8+2p^7y+4p^6y^2+2p^5y^3 .
 \end{aligned}
$$
Their sum is at most $4p^2+6p^4+28p^5+8p^6+10p^8<.37$ for $p\le.27$. This proves the required strict positivity and completes (1).
