# A necessary large sixth moment and a global bound below 3.831713

1 January 2027 · Blake Stone math repository · AI-assisted research with Codex

Let $K$ be an origin-symmetric convex body of area $\pi$ in the plane. Use the convention $T_K(t,\phi)=\pi^{-1}\int_K\cos(t e_\phi\cdot x)\,dx$ and let $\kappa$ be the distance to the first zero. Write $k=3.831712243963647954\ldots$ for the [verified value](../FourierZeros-Dodecagon-LocalStability-20270101/README.md) of the regular dodecagon.

**Theorem (computer-assisted).**

$$
k\le\sup_K\kappa(K)\ \le\ k+\frac{150\cdot10^{-9}}{0.201}\ <\ k+0.00000075\ <\ 3.831713 .
$$

Any body with $\kappa(K)\ge k$ satisfies $|\mu_6|\ge0.86$ and $|\mu_5|\le0.066$, where $\mu$ is the normalized curvature measure of its polar in the doubled angle variable. In particular, after rotation so that $\mu_6$ is real nonnegative, $\int (1-\cos(6\psi))\,d\mu(\psi)\le0.14$. The regular example has $|\mu_6|=1$ and $\mu_1=\cdots=\mu_5=0$.

This sharpens the [global localization bound](../FourierZeros-GlobalLocalization-20270101/README.md). That proof allowed an error of $0.00000518$. The [exact inequality](https://lefttosolve.com/p/isoperimetric-fourier-zeros-convex-bodies) in the problem of [Georgiev, Gómez-Serrano, Levitin, Platt and Polterovich](https://arxiv.org/abs/2609.10517v2) remains open. In the area-one convention with $2\pi$ in the exponential, divide all frequency bounds here by $2\sqrt\pi$.

## 1. The starting bounds

For a possible competitor take $\kappa(K)\ge k$, so $T_K(k,\phi)\ge0$. Write $Y=\rho^2$ for the squared radius of $K$ and $E$ for uniform angular mean. Set $X=1-Y^{-1/2}/E(Y^{-1/2})$, $M=E(1-X)^{-2}$. Then $Y=1/(M(1-X)^2)$. If $g=1-X$ as a function of the ordinary angle $\theta$, $g+g''$ is a positive measure of mass one in normalized angular coordinates. Write $\mu$ for its image under $\psi=2\theta$. With Fourier indices in $\psi$, we have

$$
\mu_j=\int e^{-ij\psi}\,d\mu,\qquad x_j=\widehat X_j=a_j\mu_j,\quad a_j=(4j^2-1)^{-1}\quad(j\ge1),\qquad E X=0 .
$$

Use the [refinement](../FourierZeros-GlobalLocalization-20270101/refinement.md) of the previous theorem, in particular its last [logged row](../FourierZeros-GlobalLocalization-20270101/all-checks.txt). Write $T=E_\phi T_K(k,\phi)$. We track upper bounds $u_j,T_+,W,l,h,P$ on $|x_j|,T,EX^2,-X,X,EX^3$ respectively. The initial bounds are

$$
10^6(u_1,\ldots,u_5)=(72,353,485,618,2625),\quad
10^9(T_+,W,l,h,P)=(1082,126250,16000000,30680000,990).
$$

All other $u_j$ start at $a_j$. Use $t=|\mu_5|$ and $v=|\mu_6|$ as two separate interval variables on $[0,0.26]\times[0,1]$. In each rectangle replace $|x_5|,|x_6|$ by $a_5t,a_6v$, retaining both endpoints.

We allow the extra hypothesis $T_K(k,\phi)\ge b$ for every $\phi$. In the first calculation $b=0$. In the second it is $150\cdot10^{-9}$. Only the bounds on angular coefficients change when $b$ changes.

### Angular bounds

Use the harmonic coefficients $c'_j,\beta_j,\gamma_j,d_j$ from the previous refinement, now with $1-1/M\le0.000401$ and $|X|\le0.03068$. Define

$$
V=(h-l)P+lhW,\qquad R_j=|\gamma_j|\sqrt{WV}+d_jV.
$$

Thus $EX^4\le V$. As in that proof, $c'_j,\beta_j$ are positive. At indices $1\le j\le5$,

$$
|x_j+\beta_j(X^2)_j|\le s_j=K_j/c'_j+R_j,\qquad
K_j=\begin{cases}T_+-b&j\le3,\\
\min(T_+-b,(T_+-b+D_j)/2)&j=4,5,
\end{cases}
\tag{1}
$$

where $D_j=4y_+(k^2y_+/4)^{2j}/((4j)!(2j+1))$ and $y_+=(1-0.03068)^{-2}$. This applies the angular test to the nonnegative function $T_K(k,\cdot)-b$. At index six the same test implies

$$
T\ge b+2c'_6\max(0,a_6v-\beta_6|(X^2)_6|-R_6)-D_6 . \tag{2}
$$

The code rejects a rectangle when this lower bound exceeds the current upper bound. The updates of $l,h$ by trigonometric interpolation with 5, 6 and 7 nodes, and of $T_+$ by the final quadratic maximization in the previous refinement, are unchanged.

## 2. Consecutive moments and their correlations

Rotate so $\mu_6=v$ and let $Z=e^{-i\psi}$ on the probability space with measure $\mu$. Write $U_j=u_j/a_j$. For $1\le j\le5$ and integers $r\ge1$ we may use both estimates

$$
|\mu_{6r+j}|\le U_j+r\sqrt{1-v^2},\qquad
|\mu_{6r+j}|\le (r+1)U_j+r U_{6-j}+r(r+1)(1-v).
\tag{3}
$$

For the first, subtract the product of the means in $\mathbb E Z^{6r}Z^j$ and apply Cauchy–Schwarz. The variance of $Z^{6r}$ is at most $r^2(1-v^2)$ by the independent-copy variance identity and telescoping. When $r=1$ replace $U_j$ by $vU_j$ in the first estimate. For the second, successive second differences of $w_r=\mu_{6r+j}$ have magnitude at most $\mathbb E|Z^6-1|^2=2(1-v)$. Sum these differences beginning at $w_{-1},w_0$. Similarly $t\le U_1+\sqrt{2(1-v)}$ by subtracting $Z^{-1}$ from $Z^5$.

Let $G_m=1+\max_{0\le i<m}\sum_{0\le j<m,\ j\ne i}U_{|i-j|}$. The sum of squared absolute moments in any block of $m$ is at most $G_m$. For $H$ the part of $X$ with $|j|\ge6$, and $1\le j\le6$,

$$
|(H^2)_j|\le 2\sum_{r\ge1}\min\left(G_6 a_{6r}a_{6r+j},\ \sum_{i=6r}^{6r+5}u_i u_{i+j}\right).
$$

Use both bounds through $r=6$, the first alone through $r=25$, and $2G_6a_6^2/(3\cdot25^3)$ for the rest. Add $\sum_{i=1}^{j-1}u_i u_{j-i}+2\sum_{i=1}^{5}u_i u_{i+j}$ to bound $|(X^2)_j|$.

### Sharpening the bound at index five

The separate block bounds lose the dependence between $\mu_{11}$ and the other moments. For $1\le j\le5$ put $e_j=\mu_{6+j}-v\mu_j$. By the Gram bound applied to $Z^6-v$,

$$
\sum_{j=1}^5 |e_j|^2\le G_5(1-v^2).
$$

Write $p=a_6 v a_{11}$, $m_j=a_{6+j}a_{11+j}$, $c=1-(m_5/m_1)^2>0$. Then

$$
\sum_{i=6}^{11}|x_i x_{i+5}|\le
v\left(pt+\sqrt{G_5\sum_{j=1}^5m_j^2U_j^2}\right)
+\sqrt{(p^2/c+G_5m_1^2)G_5(1-v^2)} . \tag{4}
$$

Indeed the term $i=6$ costs at most $p(vt+|e_5|)$. For the others use the norm bound $\sqrt{G_5}$ on the vector $(\mu_{12},\ldots,\mu_{16})$ and separate $(v\mu_j+e_j)$ by the triangle inequality. The remaining error terms are bounded by

$$
p|e_5|+\sqrt{G_5}m_1\sqrt{\sum|e_j|^2-c|e_5|^2},
$$

which gives (4) by Cauchy–Schwarz. Take the better estimate on $|(H^2)_5|$ and denote it by $Q$.

## 3. Controlling the cubic term

Let $B$ be the part at frequencies $\pm5$ and $L$ the part at $0<|j|\le4$. In $X=H+B+L$, write $y=|x_5|$. Define

$$
L_5=\sum_{i=1}^4u_i u_{5-i}+2\sum_{i=1}^4u_i u_{5+i},\qquad z_5=(s_5-y)/\beta_5 .
$$

If $z_5+Q+L_5+2y u_{10}<0$ then (1) is impossible. Otherwise

$$
E(H+B)^3\le EH^3+6y\left(\min(Q,z_5+L_5)+y u_{10}\right). \tag{5}
$$

To see this, the added terms are $6\Re(\overline{x_5}(H^2)_5+\overline{x_5}^2x_{10})$. The direct bound uses $Q$. For the other bound use $(X^2)_5=(H^2)_5+2\overline{x_5}x_{10}+\epsilon$, $|\epsilon|\le L_5$ and $\Re(\overline{x_5}(X^2)_5)\le yz_5$ from (1). This retains a negative contribution when the fifth coefficient is large.

For $L$ apply the signed cubic estimate (9) of the [previous proof](../FourierZeros-GlobalLocalization-20270101/refinement.md). With $w_j=6/\beta_j$, add to (5) at most

$$
\sum_{j=1}^4\frac{w_j^2s_j^2}{4(w_j-p_0)},\qquad
p_0=6\max_{1\le j\le4}\sum_{i=1}^4 u_{i+j}(1+\mathbf 1_{i+j\le4}).
$$

Here we have used the actual upper bounds $u_j$ on the coefficients of $H+B$. The denominators are checked positive. The new upper bound on $EX^3$ can be rounded up to zero when negative.

### Bounds on $EH^2$ and $EH^3$

We use the [weighted block proof](../FourierZeros-GlobalLocalization-20270101/refinement.md) with block size **six** and first moment bound $v$. We give the choices of constants so that all scalar checks can be reproduced.

For upper bounds $\widetilde U_j\ge U_j$ chosen from a finite table, define $d_i=a_{6+i}$ for $0\le i\le5$. The table uses a componentwise dominating row of `strata` in [six.py](six.py) for $u_1,\ldots,u_4$ in millionths and rounds $U_5$ up in steps of $1/200$. Take $L_0=(1.008a_7)^2$. Choose $J>L_0$ by eliminating all but the first entry in the symmetric matrix with diagonal

$$
J-d_0^2,\quad L_0-d_1^2,\quad\ldots,\quad L_0-d_5^2
$$

and off-diagonal entries $-(L_0+d_i d_j)\widetilde U_{|i-j|}$. The last pivot is affine in $J$ with slope one. Set $J$ just above the zero of that pivot and recheck the full matrix for positive definiteness. The norm of the first block at radial parameter $s$ is bounded by $s^6\sqrt{C+Fs^2}$ with $C=Jv^2,\ F=L_0(1-v^2)$. Its square is increasing in $v$, so the upper endpoint suffices here. The Euclidean coefficient norm has the same bound at $s=1$.

Write $\widetilde G$ for $G_6$ formed using the rounded bounds. For $r=2,\ldots,5$ take a factor $f_r\le\widetilde G$ bounding the largest eigenvalue of the product of $\operatorname{diag}(a_{6r+i}/a_{6r})$ and the matrix with unit diagonal and entries $\widetilde U_{|i-j|}$ elsewhere. For any positive vector $q$, the maximum of the coordinate ratios of this product applied to $q$ to the corresponding entries of $q$ is an upper bound. This follows from the maximum row sum after scaling by $\operatorname{diag}(q)$. The code uses 24 iterations from the all-ones vector. Only the ratio bound matters, so no convergence assumption is needed. The unscaled row bound also works. Taking absolute values before this comparison bounds the actual Hermitian matrix after the corresponding diagonal similarity. Thus these factors give exactly the block bounds $f_r a_{6r}s^{6r}$ used in the earlier proof. For $r>5$ take $f_r=\widetilde G$.

The program takes twice the sum of squared block bounds at $s=1$ for $EH^2$. It bounds $EH^3$ by integrating six times the square of their sum against $(1-s)ds/(4s^{3/2})$. The first-block cross terms use Jensen's inequality as before. It sums through block 20, with the same integral tail estimate using $\max(\widetilde G,1.008,\sqrt J/a_6)$.

## 4. Interval cover and final frequency estimate

[run.py](run.py) checks the input bounds against the last weighted step of the previous proof. It covers the entire rectangle by closed subrectangles with endpoint coordinates in millionths. In each pass it updates (3), the range, the variance bound $W$ by $EH^2+2\sum_{j=1}^5u_j^2$, the bounds (1)–(2), then $P$ by Section 3 and $T_+$ by the earlier quadratic maximization. It next updates $u_1,\ldots,u_4$ using (1) and the bounds for $(X^2)_j$. All updates retain the better of the previous and new estimates.

A rectangle with inconsistent bounds is excluded. After 15 passes an unresolved rectangle is bisected unless its entire enclosure satisfies the desired bounds. The program verifies the two closed rectangles $\{v\le0.86,t\le0.066\}$ and $\{t\ge0.066\}$, then handles $[0,0.066]\times[0.86,1]$. Shared edges are harmless. There are 314 terminal rectangles, with 148 excluded at index five and 127 by the mean comparison. All 39 retained boxes satisfy

$$
10^6(|x_1|,\ldots,|x_4|)\le(24.5,102,148,197),\qquad
10^9(T,EX^2,EX^3)\le(341,107600,740),\qquad -0.0125\le X\le0.0247 .
$$

[pad.py](pad.py) covers the full remaining parameter rectangle a second time, using up to 18 passes and the extra hypothesis $b=150\cdot10^{-9}$. All 31 terminal rectangles contradict the bounds. Thus some direction satisfies $T_K(k,\phi)<150\cdot10^{-9}$. This argument uses only finite covers, with no sampling or limiting inference.

To convert this conclusion to a frequency bound, note that the earlier Lipschitz variance estimate and the bounds on $M,X$ give

$$
v_Y=E(Y-1)^2\le\frac{4W}{(1-h)^6}<0.000501,\qquad Y>0.974.
$$

Put $c=\cos(\theta-\phi)$ and $g(y)=\sqrt y\,c\sin(k\sqrt y\,c)$. The difference between the frequency derivatives for $K$ and the disk at $k$ is $-E\int_1^Y g(y)\,dy$. We have

$$
E g(1)^2=\frac{1-J_0(2k)+J_2(2k)}4,\qquad
|g'(y)|\le (1/\sqrt{0.974}+k)/2\quad(y\ge0.974).
$$

The identity follows by expanding $c^2\sin^2(kc)$. Apply Cauchy–Schwarz to $E g(1)(Y-1)$ and the derivative bound to the remainder, using the computed lower bound on $Y$ in the code. The disk derivative is $-2J_2(k)/k$. Also $|\partial_t^2 T_K|\le\sup Y$ directly, and the stronger bound $|\partial_t^2 T_K|\le(1+v_Y)/2<1$ follows by integrating $|x|^2$ in polar coordinates. Thus in every direction the negative slope exceeds $0.201$ from $k$ through $k+0.00000075$. The claimed uniform bound follows by continuity.

## Reproduction and scope

With Python 3.10 or later and assertions enabled, run `python -B audit.py` in the [global localization directory](../FourierZeros-GlobalLocalization-20270101/README.md), then `python -B run.py` here. Keep the companion geometry folders in the same relative locations. The [certificate log](results.txt) shows the rectangle counts, worst retained bounds rounded upwards to billionths and the interval for the final estimate. All scalar enclosures use the same integer interval arithmetic as the earlier proof. These are computer-assisted mathematical arguments external to Lean.

Merely bounding the high part of the cubic by block norms leaves too much freedom at frequency five. The gain comes from imposing the fifth angular inequality on exactly the cross term where that frequency interacts with the high part. To reach equality one would need an error estimate that vanishes at the dodecagon. The fixed fourth-moment upper bound used here still has slack there.

**Further result, 1 January 2027.** [Proposed global comparison](../FourierZeros-GlobalComparison-20270101/README.md) uses the first rectangle calculation above and a test that varies the normal directions to obtain the sharp inequality and uniqueness. The new argument and its interval verifiers are open for review.
