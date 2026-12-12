# Odd Franel differences by finite polynomials

This note checks the [binary difference argument](https://github.com/blakestone-x/math/tree/main/Franel-dyadic-differences) for positive odd exponents. It keeps the signed moments and replaces analytic interpolation in the exponent by a direct divided difference. All congruences use $R=\mathbb Z_{(2)}$, the rationals with odd denominator. No assertion about analytic continuation is needed.

For distinct positive odd $r,t$ and $q\ge4$ the target is

$$
\frac{F_q(r)-F_q(t)}{2^{3q-3}(r-t)}
\equiv3(r+t-1)\pmod8,\qquad
F_q(e)=\sum_{k=0}^{2^q-1}\binom{2^q-1}{k}^e.
\tag{1}
$$

## Moments for a pair of exponents

Use $n_q=2^q-1$ and $u_q(k)=(-1)^k\binom{n_q}{k}$. For a test function $P$ define

$$
L_q(P)=\sum_{k=0}^{n_q}u_q(k)P(k),\qquad
D_q^{r,t}(P)=\sum_{k=0}^{n_q}\frac{u_q(k)^r-u_q(k)^t}{r-t}P(k),
\qquad d_q^{r,t}=2^{3-2q}D_q^{r,t}.
$$

The weights of $D$ are integral in $R$ by repeated differences of squares. Reflection gives $D(1)=0$ and $D_q(X^2)=n_qD_q(X)$. For $P\in R[X]$, $L_s(P)$ belongs to $n_s!R$ by the finite difference identity on falling factorials. Thus it has order at least $2^s-1-s$.

We prove simultaneously for every pair and $q\ge5$ that $d_q^{r,t}$ is integral on $R[X]$ and

$$
d_q^{r,t}(X)\equiv2\pmod{16},\quad
d_q^{r,t}(X^3)\equiv1\pmod4,\quad
d_q^{r,t}(X^4)\equiv0\pmod2.
\tag{2}
$$

The finite bases for (1) and (2) are given below.

## Polynomial representatives for the split

Fix $q\ge6$, $s=q-1$. Work modulo $2^{3q}$ **before normalization**. Let $A_j=\prod_{i=0}^{j-1}(1-2^q/(2i+1))$. For $h=1,2$ let

$$
H_h(X)=\sum_{b=0}^{3q-1}\binom{-h}b2^b S_b(X),
\qquad S_b(j)=\sum_{i=0}^{j-1}i^b.
$$

Here $S_0(X)=X$. Expanding powers in falling factorials and summing divides each basis term by at most a factor $a+1$ for $0\le a\le b$. Hence $2^b S_b\in R[X]$. At nonnegative integers $j$, the finite polynomial $H_h(j)$ represents $\sum_{i<j}(2i+1)^{-h}$ modulo $2^{3q}$ by the truncated inverse expansion. Expanding the product to second order gives a representative for $A_j$,

$$
A(X)=1-2^q H_1(X)+2^{2q-1}(H_1(X)^2-H_2(X)).
$$

To represent the divided difference, set $Y=A(X)-1$ and

$$
K(X)=\sum_{i=1}^3
\frac{\binom ri-\binom ti}{r-t}Y^i.
$$

Each scalar coefficient has order at least $-v_2(i!)$ by polynomial division. Terms from $i=4$ onward vanish modulo $2^{3q}$ since $qi-i+1\ge3q$. Replacing $A_j-1$ by $Y(j)$ in degree $i$ costs order at least $3q+(i-1)q-v_2(i!)$. Thus $K(j)$ represents $(A_j^r-A_j^t)/(r-t)$ even when $r-t$ is highly divisible by two. In $R[X]$ we have coefficientwise

$$
A^r\equiv 1-r2^q H_1,\qquad K\equiv-2^q H_1
\pmod{2^{2q-1}}.
\tag{3}
$$

## Induction and the alternating test

Define $T(P,C)=C(X)P(2X)+C(X+1)P(2X+1)$. Use the identity
$u_q(2j+i)=u_s(j)A_{j+i}$ for $i=0,1$ from separating odd and even factors. Expanding the divided difference of a product gives, modulo $2^{3q}$,

$$
D_q^{r,t}(P)\equiv
D_s^{r,t}(T(P,A^r))
+L_s(T(P,K))+(t-1)D_s^{t,1}(T(P,K)).
\tag{4}
$$

Omit the last term whenever $t=1$. The coefficientwise factors of $2^q$ in $K$ and $A^r-1$ from (3) ensure that the $L_s$ term has order at least $2^s\ge3q$, and both corrections involving $D_s$ have order at least $q+2s-3$. Consequently

$$
d_q^{r,t}(P)\equiv \tfrac14 d_s^{r,t}(T(P,1))\pmod{16},
$$

since $q+2s-3-(2q-3)=q-2\ge4$. For each monomial the linear coefficient in $T(P,1)$ is even, higher coefficients are divisible by four, and the constant is killed. Thus the right side is integral. Writing $d_i=d_s^{r,t}(X^i)$, the right sides for degrees $1,3,4$ are

$$
d_1,\quad (6d_1+12d_2+16d_3)/4,\quad
(8d_1+24d_2+32d_3+32d_4)/4.
$$

With $d_2=n_sd_1\equiv-2\pmod{16}$, these give (2).

For $\varepsilon(k)=(-1)^k$ use (4) with $T(\varepsilon,C)=C(X)-C(X+1)$. By (3) the two tests for $A^r,K$, divided by $2^q$, are respectively $rG,G$ modulo 32 coefficientwise, where

$$
G=H_1(X+1)-H_1(X)=\sum_{b=0}^{3q-1}(-2X)^b.
$$

Indeed $2q-1-q\ge5$. The moments in (2) give for every pair
$d_s^{r,t}(G)\equiv -2d_1+4d_2-8d_3+16d_4\equiv12\pmod{32}$.
Dividing (4) by $2^{3q-5}=2^{q+2s-3}$ yields

$$
2^{5-3q}D_q^{r,t}(\varepsilon)\equiv12r+12(t-1)\pmod{32}.
$$

Division by four proves (1). This step explains why simply dropping the term weighted by $t-1$ would give a wrong unit.

## A small certificate in ordinary coefficients

Write $r=1+2z$, $t=1+2w$. For odd $x$ set

$$
p_x(Z)=\sum_{i=1}^7 \frac{x(x^2-1)^i}{2i!}(Z)_{\underline i},
\qquad (Z)_{\underline i}=Z(Z-1)\cdots(Z-i+1).
$$

Then $(x^r-x^t)/(r-t)$ equals the divided difference of $p_x$ at $z,w$ modulo $2^{16}$. In the binomial expansion each omitted coefficient has order at least $3i-1-v_2(i!)\ge2i\ge16$, and the divided difference of every falling factorial is integral. In particular, this truncation precedes evaluation of the divided difference.

Let $M_q(P)=\sum_{k=0}^{n_q}P(k)p_{u_q(k)}(Z)$. Ordinary coefficients computed in [check.py](check.py) give

- $M_q(\varepsilon)/2^{3q-3}\equiv3Z+6Z^2\pmod8$ for $q=4,5$.
- For $j=0,\ldots,7$ the minimum coefficient orders in $M_5((X)_{\underline j})$, capped at 16, are $(16,8,9,7,10,9,11,8)$. Every $j\ge8$ contributes at least $v_2(8!)+2=9$ since $(k)_{\underline j}$ is a multiple of $j!$ at integers. Falling factorials span $R[X]$.
- For $P=X,X^3,X^4$, respectively, $M_5(P)/128$ reduces to $2Z$ modulo 16, $Z$ modulo 4 and $0$ modulo 2.

Taking divided differences gives (1) for both initial rows and (2) at $q=5$. This coefficient check avoids the invalid inference that a polynomial vanishing pointwise modulo a power of two has a divided difference vanishing to the same precision. For instance $Z(Z-1)$ is always even at integers but its divided difference at 0 and 2 is odd.
