# 2. High frequencies in blocks of six

Use [Section 1](angular.md) with $D>0$, $d=D^2$, $u=\sqrt{1-d}$, $e=1/(1+u)$. Thus $1-u=ed$. The symbol $B$ will always be an upper bound on $ER^2/d$. In the formulas of this section $N$ is a truncation index for blocks. All remainders beyond it are included.

## 2.1 Multiples of six

Let $m_r=\mu_{6r}$, $A_r=a_{6r}$ for $r\ge1$, and $Q_r=(1-|m_r|^2)/d$. Then

$$
Q_1=1,\qquad \Re m_2=1-qd,\qquad Q_2\ge2q u^2 .
$$

Indeed $|m_2-u^2|=|\mathbb E_\mu(e^{-6i\psi}-u)^2|\le d$, so $(\Im m_2)^2\le d^2 q(2-q)$, giving the last inequality. Take $\sigma_1=u,\ \sigma_2=\sqrt{1-2qu^2d}$ and $\sigma_r=1$ for $r>2$. These are upper bounds on $|m_r|$.

For an upper bound on $Q_r$ first use $Q_r\le r^2$. If $Z$ and $Z'$ are independent copies of $e^{-6i\psi}$ under $\mu$, the variance of $Z^r$ is $\mathbb E|Z^r-(Z')^r|^2/2$, bounded by $r^2$ times the variance of $Z$. Also put

$$
Y_r=\lfloor r^2/4\rfloor q+\mathbf 1_{r\ {\rm odd}} e .
$$

We claim $1-\Re m_r\le dY_r$. For even $r=2n$ use $|\sin(nz)|\le n|\sin z|$ and $\mathbb E_\mu \sin^2(6\psi)=qd/2$. For odd $r=2n+1$ sum

$$
\cos((2i-1)z)-\cos((2i+1)z)=2\sin(2iz)\sin z\le4i\sin^2z
$$

from $i=1$ to $n$, then average. Consequently with $v_r=\min(Y_r,1/d)$,

$$
Q_r\le Q_r^+=\min(r^2,2v_r-dv_r^2).
$$

The code uses $Q_1^+=1$. For an interval with lower endpoint $d_-$ one may maximize $2v-d_-v^2$ on $0\le v\le (Y_r)_+$, including when $d_-=0$.

Write $\Delta= (E X_*^2-E V^2)/d=2\sum A_r^2 Q_r$. We use

$$
\Delta\le\min\left(.000161,\ 2\sum_{r=1}^N A_r^2 Q_r^+
 +2 A_1^2\min\left(\frac1N,\frac1{3N^3d}\right)\right). \tag{6}
$$

Indeed $A_r\le A_1/r^2$. The constant .000161 follows from $Q_r\le r^2$ using 100 terms and the first tail bound. This is verified in [gap.py](../FourierZeros-FiveVanishingMoments-20270101/gap.py) and again in the scalar checks. The same argument before dividing by $d$ also covers $D=0$.

## 2.2 Between the multiples

Let $z_j$ bound $|x_j|/D$ for $1\le j\le5$ and put $U_j=z_j/a_j$, $U_0=0$, $J^2=\sum_{j=1}^5 U_j^2$. Initialize these $z_j$ using (4) of [Section 1](angular.md), the absolute bounds divided by $D$, and $|x_5|/D=t/99$. Write

$$
w_m=\max_{0\le i<m}\sum_{k=0}^{m-1} U_{|i-k|},\quad
G_5=\min(1.02,1+Dw_5),\qquad
G_6=\min(1.086,1+Dw_6).
$$

The Gram matrix of $m$ consecutive exponentials in $L^2(\mu)$ has entries $\mu_{i-j}$, up to conjugation. Its norm is at most $G_m$ for $m=5,6$ by row sums. The fixed bounds follow from the absolute low coefficients.

Let $y_{rj}$ bound $|x_{6r+j}|/D$ for $r\ge0,\ 1\le j\le5$, and $b_r$ bound the Euclidean norm of these five scaled coefficients. Use $y_{0j}=z_j,\ b_0^2=\sum z_j^2$. For $r\ge1$ and $p=6r$, take

$$
y_{rj}=a_{p+j}\min\left(\frac1D,\ U_j+\sqrt{Q_r^+},\
 (r+1)U_j+rU_{6-j}+r(r+1)eD\right).
$$

The second entry follows after subtracting $m_r\mu_j$ from $\mu_{p+j}$ and using Cauchy–Schwarz. The third follows by summing second differences from indices $j-6,j$. Their absolute values are at most $\mathbb E_\mu|Z-1|^2=2ed$.

In addition to the norm of this vector of bounds, use the two estimates

$$
b_r\le \frac{a_{p+1}\sqrt{G_5}}{D},\qquad
b_r\le \sqrt{\sum_{j=1}^5 a_{p+j}^2 U_j^2}+a_{p+1}\sqrt{G_5 Q_r^+}.
$$

Here and below an inequality for a stored upper bound means we may decrease the bound to the indicated quantity. Apply the Gram estimate to the vector of inner products of five consecutive exponentials with $Z^r$, then with $Z^r-m_r$. In the second case restore the constant component by the triangle inequality. Cap each $y_{rj}$ at the resulting $b_r$. Thus

$$
B=\min\left(.0007,\,2\sum_{r=0}^N b_r^2+B_{\rm tail}\right),\quad
B_{\rm tail}=2 A_1^2\min\left(\frac{(\sqrt{G_5}+J/(N+1))^2}{N},\
 \frac{G_5}{3N^3d}\right) \tag{7}
$$

is valid, using the two norm estimates beyond $N$. The bound .0007 follows as in the scaling argument.

For $1\le j\le5$, a bound $Z_j$ on $|(X^2)_j|/D$ is the smaller of $2\sqrt{WB}$ and

$$
2\sum_{r=1}^N A_r\sigma_r(y_{rj}+y_{r-1,6-j})
+2\sqrt{\frac{2A_1^2}{3N^3}\left(B_{\rm tail}+2b_N^2\right)}+DB. \tag{8}
$$

Expand $X^2=V^2+2VR+R^2$. The first term vanishes at $j$, the last has magnitude at most $dB$. In the middle term use the displayed coefficient bounds, then Cauchy–Schwarz on the remaining multiples of six and the shifted coefficients of $R$. These latter terms include part of block $N$. The same bounds hold for the square of $H$, where $H$ is the part of $X$ with $|j|\ge6$, since the deleted terms lie in $R$ and all bounds used only norms or absolute values. The entire construction has uniform upper bounds on boxes meeting $D=0$. When a positive upper bound contains $1/D$ or $1/d$ and the box meets zero, that entry of a minimum can be discarded.

## 2.3 The cubic deficit

For $0<v<1$ define

$$
A(v,\psi)=\sum_{j\ge6}x_jv^j e^{ij\psi},\quad
U(v)=\sum_{r\ge1} A_r v^{6r},\quad
d\omega(v)=\frac{1-v}{4v^{3/2}}\,dv .
$$

As $\int_0^1 v^j\,d\omega=a_j$ for $j\ge1$, multiplying the series gives

$$
EH^3=6\Re\int_0^1\mathbb E_\mu[A(v,\psi)^2]\,d\omega(v),\qquad
EX_*^3=6\int_0^1 U(v)^2\,d\omega(v).
$$

Indeed two positive frequencies $i,j$ are coupled to $a_{i+j}\overline{\mu_{i+j}}$ and there are three choices of the opposite sign, together with conjugation. Absolute convergence follows from $\sum_{j\ge1} a_j<\infty$. Let $A^{(r)}$ be the block with positive indices $p=6r$ through $p+5$. Weighted Cauchy–Schwarz in $L^2(\mu)$ gives

$$
\Re\mathbb E_\mu A^2\le \|A\|_2^2\le U(v)\sum_{r\ge1}
\frac{\|A^{(r)}\|_2^2}{A_r v^{6r}} . \tag{9}
$$

The reference attains equality. This estimate allows *separate* choices of bounds on the squared block norms.

Define for $i=0,1,2$

$$
L_{ri}=\frac6{A_r}\sum_{s\ge1} A_s a_{6(r+s)+i}.
$$

Let $\zeta_1=1,\ \zeta_2=2qu^2,\ \zeta_r=0$ for $r\ge3$. The direct estimate is

$$
\ell_r=L_{r0}A_r^2\zeta_r-2L_{r1} A_r\sigma_r
 \min\left(J b_r,\sum_{j=1}^5 U_j y_{rj}\right)-L_{r2}G_5 b_r^2 .
\tag{10}
$$

To see this, divide the squared block norm by $v^{2p}$. The first diagonal contributes $A_r^2|m_r|^2\le A_r^2(1-d\zeta_r)$. The cross terms with that entry are bounded by $2d v A_r\sigma_r\sum U_j y_{rj}$, also with the inner sum replaced by $Jb_r$ by Cauchy–Schwarz on the actual entries. The remaining terms contribute at most $dv^2G_5 b_r^2$. Substitution in (9), subtraction from the reference and integration after dividing by $d$ give (10).

### A spectral bound for long tails

Write $\Gamma$ for the six-term Gram matrix and let $F$ be the diagonal matrix with entries $d_i=a_{p+i}/A_r$ for $0\le i\le5$. In particular $d_0=1$. Let $\Lambda$ be the norm of $F^{1/2}\Gamma F^{1/2}$. Then

$$
\|A^{(r)}\|_2\le v^p A_r\Lambda .
$$

Indeed if $T$ is synthesis by the six exponentials in this block, its Gram matrix is $T^*T=\Gamma$. The vector $T^*1$ has entries $\mu_{p+i}$. Thus the block is $v^p A_r T F\operatorname{diag}(v^i)T^*1$. The positive operator after the scalar has norm at most that of $TFT^*$, equal to $\Lambda$ by the squared operator norm of $TF^{1/2}$. This also works for singular Gram matrices.

Set $J_r^2=\sum_{j=1}^5 d_j U_j^2$. For a unit vector let $b$ be the length of its last five entries. Its quadratic form is at most

$$
1-(1-d_1)b^2+D(2J_r b\sqrt{1-b^2}+w_5 b^2).
$$

This follows by bounding the off-diagonal entries incident to the first coordinate by $D\sqrt{d_j} U_j$ and the off-diagonal norm of the lower block by $Dw_5$. By Cauchy–Schwarz the parentheses are at most $2b\sqrt{J^2+w_5^2/4}$. Alternatively, bound the whole lower block by $G_5 d_1$. Completing squares gives $\Lambda\le1+d\,F_r$ with

$$
F_r=\min\left((3r+3/4)(J^2+w_5^2/4),\ \frac{J_r^2}{1-G_5d_1}\right),
$$

where the second entry is used only when its denominator is positive. We used $1/(1-d_1)=3r+3/4$. Since $\Lambda\le G_6$, a second lower bound for the contribution in (10) is

$$
\ell'_r=-L_{r0}A_r^2\min\left((1+G_6)F_r,\frac{G_6^2-1}{d}\right).
$$

Altogether we obtain

$$
\frac{EX_*^3-EH^3}{d}\ge
\mathcal L=\sum_{r=1}^{N}\max(\ell_r,\ell'_r)
-3(1+G_6)(J^2+w_5^2/4)A_1^2\cdot.022952
 \left(\frac3{2N^2}+\frac1{4N^3}\right).
\tag{11}
$$

For the tail use $L_{r0}\le6\sum A_s\le3\cdot.022952$, $A_r\le A_1/r^2$, then the integrals of $x^{-3}$ and $x^{-4}$. In computing $L_{ri}$ through summand $s=m$, add an interval from zero to $6 A_1^2/(3m^3 A_r)$ for the tail. This makes all bounds uniform down to $D=0$ despite division by $d$ in the deficit.

Continue to [the normal average and the fifth coefficient](comparison.md).
