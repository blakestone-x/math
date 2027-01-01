# 3. The normal average and the fifth coefficient

Use [Section 1](angular.md) and [Section 2](blocks.md). The goal is to contradict $S_0\ge0$ for every remaining parameter box. Two estimates are useful. One preserves the exact zero at the regular dodecagon. The other bounds the mean transform directly and is effective farther from equality.

## 3.1 Comparison to the regular dodecagon

For $m$ between $M$ and $M_*$ put $y=(1-x)^{-2}/m$ and

$$
\lambda=J_0(k)-10^{-9},\qquad B_m(x)=F_0(y)+\lambda(1-y).
$$

The notation $B_m$ with subscript denotes a scalar function, distinct from the variance bound $B$. Write $\mathcal S_m(X)$ for the normal average formed with mean $E B_m(X)$ and the nonconstant harmonics formed with this $y$ at $x=X$. Thus $\mathcal S_M(X)=S_0$ and $\mathcal S_{M_*}(X_*)=0$. Set

$$
D_2=E X_*^2-E V^2,\qquad B_2=E R^2.
$$

The estimates up to (15) use the absolute inputs from Section 1 only. They are valid also at $D=0$.

### The denominator and the quadratic term

The negative derivative of $\mathcal S_m(X)$ in $m$ lies between $0$ and $.000354$ by [the coefficient checks](verification.md). Jensen's inequality for the average $V$ of translates of $X_*$, applied to $3.316x^2-(1-x)^{-2}$, and the Taylor lower bound for $(1-x)^{-2}$ at $V$ imply

$$
M_*-M\le 3.316 D_2-2.854 B_2. \tag{12}
$$

Indeed the second derivative of $(1-x)^{-2}$ divided by two is between $2.854$ and $3.316$ throughout $[-l,h]$, and the linear term at $V$ averages to zero.

Write $b_i$ for the coefficients of $B_{M_*}$. We have $-.000937<b_2<-.000936$ and $1.9676<b_3<1.9677$. In comparing the mean at fixed $M_*$ the constant and linear terms cancel. The quadratic difference is $b_2(B_2-D_2)$. Adding the denominator cost of at most $.000354\max(0,3.316D_2-2.854B_2)$, and allowing an additional $5\cdot10^{-9}D_2$ for a tail below, gives the upper bound

$$
\max\left(.002112 D_2-.001946 B_2,\ .000938 D_2-.000936 B_2\right).
\tag{13}
$$

### Terms from the fourth power on

Set $G(x)=B_{M_*}(x)-\sum_{i=0}^3 b_i x^i$. On $[-l,h]$, $G''(x)\le 12\cdot7.52 x^2$. The function $7.52x^4-G(x)$ is convex. Apply the tangent bound at $V$, average, and use $E R\,f(V)=0$ to obtain

$$
E(G(X)-G(V))\le7.52 E R^2(X^2+2XV+3V^2)
 \le 7.52(h^2+2h h_V+3h_V^2)B_2
$$

where $h_V=.022952-2A_1(1-u)-2A_2(1-\sigma_2)$ bounds $|V|$ by its Fourier series. At the scaling step one can simply use $h_V\le.022952$.

We have $b_4>6.89$ and $b_i>0$ for $5\le i\le8$. For each power the moment of $V$ is at most the reference moment, term by term in the constant Fourier coefficient. Indeed the reference coefficients are nonnegative and dominate the absolute values of those of $V$. The remainder from degree nine onward has absolute second derivative at most $10^{-8}$. By Jensen's inequality applied after adding or subtracting $5\cdot10^{-9} x^2$ its cost is at most $5\cdot10^{-9}D_2$, already allowed in (13).

For $D>0$ retain four families of terms in the fourth moment. Denote the lower bound $2qu^2$ on $Q_2$ by $z_2$. Then

$$
\begin{aligned}
E(G(V)-G(X_*))&\le-d\mathcal A+5\cdot10^{-9}D_2,\\
\mathcal A=6.89\big[&6A_1^4(1+u^2)
 +24 A_1^2 A_2^2(1+z_2u^2)\\
 &+8 A_1^3 A_3 (1+u+u^2)/(1+u)
 +24 A_1^2 A_3^2\big].
\end{aligned} \tag{14}
$$

In units of frequency six these terms have index multisets $\{1,1,-1,-1\}$, $\{1,-1,2,-2\}$, $\{1,1,1,-3\}$ and its negative, and $\{1,-1,3,-3\}$. Use $1-u^4=d(1+u^2)$, $1-u^2|m_2|^2\ge d(1+u^2 z_2)$, $1-u^3=d(1+u+u^2)/(1+u)$, and $1-u^2|m_3|^2\ge d$. One may always discard the gain, including at $D=0$.

### Nonconstant angular terms

In these terms at fixed $m=M_*$, first replace $X$ by $V$. The first variation integrates to zero because each retained phase and each function of $V$ has period $2\pi/6$. The sum of the remaining Taylor errors is at most $.000163 B_2$. Next replace $V$ by $X_*$. We claim the cost is bounded by $84\cdot10^{-9}d$. Here are the estimates behind the [scalar verification](verification.md).

Use indices in units of six. A product of coefficients in a Fourier expansion of $V^j$ differs in real part from its reference value by a nonnegative amount at most

$$
(1-u)(|i_1|+\cdots+|i_j|)^2\prod_{\nu=1}^j A_{|i_\nu|}.
$$

Indeed express the product of $m_{i_\nu}$ by independent copies of $Z=e^{-6i\psi}$. Telescope the product and use $\|Z^i-1\|_2\le |i|\sqrt{2(1-u)}$. For every prescribed sum of the indices the displayed bounds sum to at most $(1-u)j^2 A_1(.022952)^{j-1}$. Use $(\sum |i_\nu|)^2\le j\sum i_\nu^2$, $i^2 A_{|i|}\le A_1$ and sum freely over the other $j-1$ indices. The code uses the actual interval for $2\sum A_i$ here.

For the quadratic term of $f_6$ use the sharper identity

$$
1-\Re(m_i\overline{m_{i+1}})
=\frac{1-|m_i|^2+1-|m_{i+1}|^2+|m_i-m_{i+1}|^2}{2}
\le d(i^2+i+1.04).
$$

The last estimate follows from the independent-copy bounds and $|m_i-m_{i+1}|^2\le2(1-u)$. Thus the coefficient cost at this place before the scalar Taylor multiplier is at most $2d\sum_{i\ge1} A_i A_{i+1}(i^2+i+1.04)$. The integrated Bessel series then gives the claimed bound.

### Combined comparison

We have shown, with $h_V$ as above,

$$
\begin{aligned}
S_0\le{}&b_3(EX^3-EX_*^3)+84\cdot10^{-9}d-d\mathcal A\\
&+\max(.002112D_2-.001946B_2,\ .000938D_2-.000936B_2)\\
&+\left(.000163+7.52(h^2+2h h_V+3h_V^2)\right)B_2 .
\end{aligned}\tag{15}
$$

The two estimates for $D=0$ use $d\mathcal A=0$. This proves the estimate used in the scaling argument without dividing by $d$.

From now on $d>0$. Divide (15) by $d$, replace $D_2/d$ by its upper bound in (6), and replace $B_2/d$ by $B$ from (7). The total expression is increasing in both of those arguments. Use (11) to obtain an estimate of the form

$$
S_0/d\le C+c(EX^3-EH^3)/d. \tag{16}
$$

In this first choice $c=b_3$ and $C$ is the right side of (15) divided by $d$ with its first term replaced by $-b_3\mathcal L$ and the indicated upper bounds substituted.

## 3.2 Direct comparison

For this second choice of $(C,c)$ we sharpen $[-l,h]$ to a possibly smaller $[-l',h']$. Recall the degree-five upper and lower interpolation polynomials in $\cos\psi$ for $(\pi/2)|\sin(\psi/2)|$ in the [localization proof](../FourierZeros-GlobalLocalization-20270101/README.md). We may increase the lower polynomial by $.00377(1-\cos6\psi)$ and decrease the upper one by $.00187(1+\cos6\psi)$.

Indeed in $x=\cos\psi$ the two Hermite node polynomials are positive multiples of $T_6(x)-1$ and $T_6(x)+1$ for the Chebyshev polynomial $T_6$. The error divided by the node polynomial is a sixth divided difference of $(\pi/2)\sqrt{(1-x)/2}$. It is negative and nonincreasing in the last argument because the sixth and seventh derivatives are negative. This follows also by taking the difference of two such divided differences, which is the difference of their final arguments times a seventh divided difference. Smooth at 1 by replacing $1-x$ with $1+\epsilon-x$ and pass to the limit. Thus the minimum absolute ratio to $1\mp T_6$ occurs at $x=-1$. For the lower polynomial evaluate the ratio of the derivatives there, using $T_6'(-1)=-36$, and for the upper evaluate the ratio of the values. This gives the two stated constants.

Convolution with $\mu$ and the absolute coefficient bounds give

$$
\begin{aligned}
l'&=\min(l,.011516-.00187(1-u)+10^{-5}D\, (64955,11958,4518,2038,827)\cdot U),\\
h'&=\min(h,.022952-.00377(1-u)+10^{-5}D\, (69928,15543,7015,3623,1598)\cdot U),
\end{aligned}
$$

where $U=(U_1,\ldots,U_5)$ is from Section 2. The programs round these range bounds outwards before use.

For the mean at $m=M$, put $W_X=E X^2$. The coefficient estimates in [constants.py](constants.py) give

$$
T\le -1.3188\cdot10^{-6}+
 (.0000097-8.71W_X)W_X+1.9712 EX^3+7.264 EX^4 . \tag{17}
$$

Here $EX^3>0$. Indeed the cubic coefficient is positive and, with a nonpositive cubic moment, even $W_X\le W$ and $EX^4\le4.225\cdot10^{-8}$ would give $T<0$. For the quadratic coefficient use $1-1/M\ge(3+2l)W_X/((1+l)^2 M)$ in the linear upper bound from the power series in $1-1/M$.

Take $a=-.0026$. The nonnegative expression $(X+l')(h'-X)(X+a)^2$ gives

$$
EX^4\le(h'-l'-2a)EX^3+(h'l'+2a(h'-l')-a^2)W_X+a^2h'l'.
$$

This is a useful improvement near the transition between comparisons. Set

$$
\begin{aligned}
c&=1.9712+7.264(h'-l'-2a),\\
L_0&=.0000097+7.264(h'l'+2a(h'-l')-a^2),\\
W_0&=\min(W,.000105768-2d(A_1^2+z_2A_2^2)+Bd),\\
T_0&=-1.3188\cdot10^{-6}+7.264a^2h'l'
+\max_{0\le w\le W_0}(L_0 w-8.71w^2)+c(.000000690851-\mathcal L d).
\end{aligned}
$$

By Parseval and the first two losses in $V$, $W_X\le W_0$. By (11) and (17), $T\le T_0+c(EX^3-EH^3)$.

For the angular subtraction use

$$
\Re(X^2)_6\ge 2A_1 A_2 u(1-qd)-.00000386-Bd=:Q.
$$

Indeed the cross term $VR$ vanishes at this index. The first pair of terms at index six in $V^2$ gives the displayed product, and $2\sum_{i\ge2} A_iA_{i+1}<.00000386$. Now set

$$
H_6=2 C_6\left(a_6 u+\beta_6 Q-36.964\sqrt{W\cdot4.225\cdot10^{-8}}-168\cdot4.225\cdot10^{-8}\right)-10^{-12}.
$$

The expression in parentheses is positive, and the last subtraction covers the later multiples of six. Thus $S_0\le T-H_6$, giving the second choice in (16) with $C=(T_0-H_6)/d$. Omit this choice in boxes touching $D=0$.

## 3.3 Isolating the fifth coefficient

Use $Z_j$ from (8), and $r_j$ from (1). Start with the upper bound $S$ on $S_0/d$ from (5) and, if available, $341\cdot10^{-9}/d$. In (3) take a trial $A$ close to $\sqrt{S/(g_j^2 L)}$, clipped to the allowed range, or bound the minimum algebraically. Write $K_j$ for the best bound used on $|f_j|/D$, including the absolute bounds of Section 1. Then

$$
|x_j+\beta_j(X^2)_j|/D\le s_j=K_j/C_j+r_j,\qquad
|x_j|/D\le s_j+\beta_j Z_j . \tag{18}
$$

For $j=5$ the left side of the second inequality is $y=t/99$. A contradiction here already excludes a box.

Write $X=H+F+L_{\rm low}$ in this subsection only, where $F$ has frequencies $\pm5$ and $L_{\rm low}$ has $0<|j|\le4$. Put $w_j=6/\beta_j$ for $1\le j\le4$ and use

$$
p=6\max_{1\le j\le4}\sum_{i=1}^4 |x_{i+j}|(1+\mathbf1_{i+j\le4})
$$

or its upper bound from the coefficient estimates. The signed cubic calculation in the [preceding argument](../FourierZeros-SixthMoment-20270101/README.md) gives

$$
(EX^3-E(H+F)^3)/d\le
\mathcal P=\sum_{j=1}^4 \max_{0\le r\le z_j}\{ w_j s_j r-(w_j-p)r^2\}. \tag{19}
$$

For clarity, expand the difference as $3 E X^2 L_{\rm low}-3 E(H+F)L_{\rm low}^2-2 E L_{\rm low}^3$. The first term uses (18) after multiplication by $\overline{x_j}$. The last two terms use $2|x_i x_j|\le |x_i|^2+|x_j|^2$ with the row sum $p$. The computation checks $w_j>p$.

Write $x_5=Dy\omega$ with $|\omega|=1$, choosing any such phase when $y=0$. Define

$$
Q_H=\Re(\overline\omega (H^2)_5)/D,\quad
r=\Re(\overline\omega^2 x_{10}),\quad
Q_L=\sum_{i=1}^4\left(D z_i z_{5-i}+2 z_i |x_{5+i}|\right).
$$

Use coefficient upper bounds for $|x_{5+i}|$. Then

$$
\begin{aligned}
\left|\Re(\overline\omega(X^2)_5)/D-Q_H-2yr\right|&\le Q_L,\\
\frac{E(H+F)^3-EH^3}{d}&=6y(Q_H+yr).
\end{aligned}
$$

We have $|Q_H|\le Q_+=\min(Z_5,.0000361/D)$ by (8) and the block convolution bound $2G_6\sum_{r\ge1}a_{6r}a_{6r+5}<.0000361$. Write $X_{10}^+=D y_{1,4}$ for an upper bound on $|r|$. As a first test, (16), (18) and (19) imply

$$
S_0/d\le C+c\left[\mathcal P+6y\left(yX_{10}^++
\min\left(Q_+,(s_5-y)/\beta_5+Q_L\right)\right)\right]. \tag{20}
$$

This gives a new upper bound on $S$. The test below is stronger in some boxes because it chooses an angular average specifically to compensate for the cross term $Q_H$.

## 3.4 A test with the cross term canceled

For any $0\le A\le 1/D$, use (2) at $j=5$ with $\alpha=AD$ and the projection of $f_5$ in the direction $\omega$. This gives

$$
\frac{S_0}{d}\ge
2A C_5\left[y+\beta_5(Q_H+2yr-Q_L)-r_5\right]-LA^2-2A\eta .
$$

If the bracket is negative the lower bound on the magnitude before subtracting the costs is trivial. Otherwise $c_5\ge C_5$ justifies the replacement.

Set $K=3c/(C_5\beta_5)$, $y_0=\min(y,1/(KD))$ and $A=K y_0$. Subtract this lower bound from the upper bound (16) with (19) and the exact fifth contribution. The coefficient of $Q_H$ becomes $6c(y-y_0)$, and the absolute coefficient of $r$ is at most $6cy^2$. With $Q_D=\min(.0000361,DQ_+)$, we obtain the necessary inequality

$$
\begin{aligned}
0\le{}& C+c\mathcal P+6cy^2X_{10}^+
 +2 A\left(C_5(r_5+\beta_5Q_L)+\eta\right)\\
&-K(2C_5-LK)y_0^2
 -(2C_5-6cQ_D)\frac{y-y_0}{D}. 
\end{aligned} \tag{21}
$$

For the last term use $A=1/D$ whenever $y>y_0$. Both subtracted coefficients are positive, as checked on every box. On a box touching zero one may simply discard the last term and use $1/(KD_+)$ in the lower bound for $y_0$, with $D_+$ the positive right endpoint. Thus the comparison remains uniform at arbitrarily small positive scales.

We apply (20)–(21) with the two choices from (16), retain the best upper bound on $S$, and decrease each $z_j$, $1\le j\le4$, by (18) whenever possible. The [finite verification](verification.md) shows that every box is excluded. This closes the comparison.
