# Alternating all-pass channels for a small peak-delay cost

Let $\mathcal R(D)$ be the supremum of $R=M/(2\sqrt3\,\sigma)$ over the [causal rational switches](../2026-12-19-delay/README.md) with mean zero, $\sqrt3\,\sigma=1$ and peak proper delay at most $D$. Here $M=\int W$, and moments use $W/M$. There is no bound on order. We construct symmetric switches giving

$$
 \boxed{\displaystyle
 \limsup_{D\to\infty}D^2[1-\mathcal R(D)]<2.2466.}
$$

The construction uses $O(\sqrt D)$ poles counted with multiplicities. Its two eigenchannels alternate their resonances at opposite edges of the same window. Smoothing the final group of centers suppresses a spurious tail that could otherwise dominate the second moment. The numerical constant uses an integer and rational arithmetic certificate. No claim of optimality is made.

## 1. A family of transition functions

Put $s_j=(-1)^{j+1}$, $y_j=\pi^2j^2/4$. Choose increasing positive $v_j=y_j+d_j$ with only finitely many nonzero $d_j$, satisfying $\sum s_j d_j=0$. Define
$$
 F(q)=\sum_{j\ge1}s_j\arctan(q/v_j),\qquad
 E(q)=\sin^2(\pi/4-F(q))\quad(q\ge0),\qquad
 C=2\sum_{j\text{ odd}}1/v_j.
$$
The sum defining $F$ converges locally uniformly and is odd. The balancing condition gives
$$
 F(q)=\pi/4+O(q^{-3})\quad(q\to+\infty).
 \tag{1}
$$
Indeed, with all $d_j=0$ the angle $F_0$ is the continuous argument of the ratio
$$
 \frac{\prod_{j\text{ odd}}(1+iq/y_j)}
 {\prod_{j\text{ even}}(1+iq/y_j)}
 =w\coth w,\qquad w=\sqrt{iq}.
$$
This follows from the Euler products of $\cosh w$ and $\sinh w/w$. For $q>0$ put $z=\sqrt{2q}$. The real and imaginary parts of $\tanh w$ are proportional to $\sinh z$ and $\sin z$ with a common positive factor. Hence
$$
 \pi/4-F_0(q)=\arctan(\sin z/\sinh z).
$$
The changes to $F_0$ give the exact identity
$$
 \pi/4-F(q)=\arctan(\sin z/\sinh z)+
 \sum_j s_j\arctan\frac{qd_j}{q^2+y_j v_j}.
 \tag{2}
$$
Equivalently each added arctangent is $\arctan(v_j/q)-\arctan(y_j/q)$. Their leading $q^{-1}$ terms cancel, proving (1).

## 2. Finite physical realizations

Let $r\to\infty$, $N=\lceil\sqrt r\rceil$. Choose a $C^4$ function $a$ equal to one up to 1 and zero from 2 onwards, with values in $[0,1]$. On $[1,2]$ use
$$
 a(1+t)=\frac{\int_t^1 u^4(1-u)^4\,du}{\int_0^1 u^4(1-u)^4\,du}.
$$
For $1\le j<2N$ take an all-pass factor of half-width $v_j/r$ at each of the centers $\pm a_j$ with $a_j=a(j/N)$. A factor at $c$ is
$$
 B_{j,c}(x)=\frac{x-c-i v_j/r}{x-c+i v_j/r}
 =-\exp[2i\arctan(r(x-c)/v_j)]\quad(x\in\mathbb R).
$$
Channel $U_+$ multiplies factors with centers $s_j a_j$, and $U_-$ those with centers $-s_j a_j$. Each is rational and contractive above the line. Conjugate $\operatorname{diag}(U_+,U_-)$ by the real normalized Hadamard matrix, then use the resulting symmetric two-by-two block twice in the two off-diagonal positions of the four-port switch. In port order $(H,B,A,C)$ the $HC$ and $AB$ links use the difference of the two eigenchannels and the $HA$ and $BC$ links use the sum. Thus the through probability is
$$
 W_r(x)=\frac14|U_+(x)-U_-(x)|^2=\sin^2\phi_r(x),
$$
$$
 \phi_r(x)=\sum_{j<2N}s_j
 \left[\arctan\frac{r(x-a_j)}{v_j}-
       \arctan\frac{r(x+a_j)}{v_j}\right].
$$
It is even and has $O(x^{-4})$ tails for each fixed $r$. The determinant counts $4(2N-1)$ poles with multiplicities.

Each channel's delay is the sum of the Lorentzians $2(v_j/r)/((x-c)^2+(v_j/r)^2)$, and these proper delays are each duplicated in the switch. For $x\ge0$ the terms with $j\le N$ and $c=1$ contribute at most $r C$ to either channel, since $\sum_{j\text{ even}}1/v_j\le\sum_{j\text{ odd}}1/v_j$. The terms there with $c=-1$ total $O(\sum_{j\le N} j^2/r)=O(\sqrt r)$. All $j>N$ contribute at most $O(r/N)$. Reflection exchanges the channels. Evaluating at $x=1$ gives the corresponding lower bound, so the actual unstandardized peak is
$$
 r C+O(\sqrt r). \tag{3}
$$

## 3. Controlling the last poles

The convenient infinite comparison is
$$
 \psi_r(x)=F(r(x-1))-F(r(x+1)).
$$
We claim the global estimate
$$
 |\phi_r(x)-\psi_r(x)|=O\!\left(\frac{r^{-3/2}}{1+x^2}\right).
 \tag{4}
$$
Take $N$ larger than the last edited index. For $s>N$ set $y=\pi^2s^2/4$ and
$$
 g(s)=-r\int_{a(s/N)\le |u|\le1}
      \frac{y}{y^2+r^2(x-u)^2}\,du ,
$$
extending by zero for $s\le N$. Then $\psi_r-\phi_r=\sum_{j\in\mathbb Z}s_jg(j)$ by integrating each arctangent difference. For $s>N$,
$$
 |g^{(4)}(s)|\le \frac{K r s^{-6}}{1+(rx/s^2)^2}
$$
with an absolute constant $K$. In detail, the integrand without $r$ is $s^{-2}h(r(x-u)/s^2)$ with $h(w)=(\pi^2/4)/[(\pi^2/4)^2+w^2]$. Derivatives in $s$ of order $k$ produce an extra $s^{-k}$ and combinations of $w^l h^{(l)}(w)=O((1+w^2)^{-1})$. Derivatives in $u$ preserve this bound since $r/s^2\le1$, and $|u|\le1$ allows $w$ to be replaced by $rx/s^2$ in the estimate. Derivatives of order $k\ge1$ of the moving endpoint are $O(s^{-k})$, supported on $[N,2N]$.

Shifting an alternating sum by one changes its sign. Taking four forward differences and integrating each difference gives
$$
 \left|\sum s_j g(j)\right|
 \le 2^{-4}\sum_{j\in\mathbb Z}|\Delta^4g(j)|
 \le 2^{-4}\int_{\mathbb R} |g^{(4)}(s)|\,ds.
$$
For the last inequality write the differences as integrals over $[0,1]^4$ and sum over $j$ with one integration variable. The integral is bounded both by $O(r/N^5)$ and by $O(1/(r x^2 N))$ for $x\ne0$, proving (4).

## 4. The cost and normalization

For $x\ge0$ one has $F(r(x+1))=\pi/4+O(r^{-3}(1+x)^{-3})$. Put $H=\mathbf1_{|x|<1}$. From (4), oddness of $F$, and the Lipschitz property of absolute sine and cosine,
$$
 \left|\sqrt{|W_r(x)-H(x)|}-
 \sqrt{E(r|x-1|)}\right|
 \le \frac{K' r^{-3/2}}{1+x^2}.
$$
Indeed the amplitude of the error uses cosine inside and sine outside the window. The right side has squared integral $O(r^{-3})$ with weight $1+x^2$. In the weighted norm with weight $|x^2-1|$, the comparison amplitude squared integrates over both half-lines to
$$
 \frac{2}{r^2}\int_{-r}^\infty |q|(2+q/r)E(|q|)\,dq
 \sim \frac{8}{r^2}\int_0^\infty qE(q)\,dq.
$$
Here (1) gives $E(q)=O(q^{-6})$. The norm triangle inequality now gives the same equivalent for $\int |x^2-1||W_r-H|$. With weight $1+x^2$ the comparison instead gives $O(r^{-1})$, so $M_r\to2$ and $I_r=\int x^2W_r\to2/3$.

The function $M^{3/2}/(2\sqrt{3I})$ is convex as the perspective of a convex power. Its tangent at $(2,2/3)$ yields the exact bound
$$
 1-R(W_r)\le \tfrac34\int |x^2-1|\,|W_r-H|.
$$
Rescaling $W_r(x)$ to $W_r(x\sqrt{3I_r/M_r})$ standardizes variance without changing $R$ and multiplies (3) by $1+o(1)$. For any fixed $0<\eta<1$ take $r=(1-\eta)D/C$, which is feasible for all sufficiently large $D$. Send $\eta$ to zero after taking the limit superior. This proves
$$
 \limsup_{D\to\infty}D^2[1-\mathcal R(D)]
 \le 6 C^2\int_0^\infty q E(q)\,dq.
 \tag{5}
$$

## 5. A certified instance

The list in **check_lag.py** specifies $10^8d_j$ for $1\le j\le20$ and $d_j=0$ beyond that list. The proof requires no search algorithm or unverified fitted parameters. Run `python3 check_lag.py` with assertions enabled. The output in **check_lag.txt** verifies that the right side of (5) is below $2.2466$ using the following bounds.

### Tails and peak

Use $Q=2^{24}$. On $[0,1/Q]$ bound $E$ by one. For $q\ge Q$, the first term in (2) is bounded by $4e^{-z}\le q^{-3}$ since $z=\sqrt{2q}>128$. For the edits use $|\arctan t-t|\le t^3/3$ for $t\ge0$ and the cancellation of signed offsets. The script verifies $1+\sum_{j\le20}(v_j^3+y_j^3)/3<2\cdot10^9$. Hence $E(q)\le(2\cdot10^9)^2/q^6$. The unedited value of $C$ is one by the odd reciprocal-square sum. Each edited increment uses $1/v_j-1/y_j$, a decreasing function of $y_j$ for $d_j<0$. The script verifies ordering, positivity, cancellation and $C<23.262$ using the Machin arctangent formula for $\pi$.

### Interpolation error

On each dyadic interval $[2^k,2^{k+1}]$, $-24\le k<24$, take 32 equal panels of length $h$ and integrate the degree-19 interpolant at 20 equally spaced closed nodes on each panel. For any real $q>0$ and complex $|w-q|\le q/4$, pairing consecutive terms gives
$$
 |F'(w)|\le\int_0^\infty
 \left|\frac{\partial}{\partial v}\frac{v}{v^2+w^2}\right|\,dv
 \le \frac{25}{4}\int_0^\infty\frac{dv}{v^2+q^2}<\frac{10}{q}.
$$
The paired intervals are disjoint because the $v_j$ increase. The second comparison uses $\operatorname{Re} w^2\ge q^2/2$ and $|w|\le5q/4$. The series of analytic arctangents converges locally uniformly in the right half-plane. Thus $|\operatorname{Im}F(w)|\le5/2$ and $|w\sin^2(\pi/4-F(w))|\le(5q/4)e^5<200q$. Cauchy's derivative estimate for $f(q)=qE(q)$ gives $|f^{(20)}(q)|/20!\le 200q(4/q)^{20}$.

For equally spaced nodes the product of the 20 distances is at most $19!(h/19)^{20}$. In units of the node spacing the interval from $i$ to $i+1$ gives the bound $(i+1)!(19-i)!\le19!$. Since $4h/q\le1/8$ everywhere in a panel, and the total length is at most $Q$, the integrated interpolation error is at most
$$
 200 Q^2\frac{19!}{19^{20}8^{20}}.
$$

### Node values

The arithmetic uses $S=10^{42}$ and $P=\lfloor S\pi\rfloor$ certified by alternating series. Replacing $\pi$ with $P/S$ in each $y_j$ incurs error below $700/S$. The edited $v_j$ exceed $0.09$. At fixed $q>0$ the absolute derivative of $\arctan(v/q)$ in $v$ is at most $1/(2v)$. Thus the total phase error from these substitutions is below $20\cdot12\cdot700/S$.

For $z\le128$ compute $\sin z/z$ and $\sinh z/z$ by 321 terms, using $z^2=2q$ and flooring each nonnegative term to scale $10^{120}$ before applying the alternating signs. Each rounding error propagates into subsequent terms by a sum of multipliers at most $e^{128}$, by comparison to the factorial series starting at degree zero. The total per series is at most $321e^{128}10^{-120}$ plus the omitted tail below $2\cdot10^{-100}$. The true denominator is at least one. For $z>128$ substitute zero for $\sin z/\sinh z$, with error below $4e^{-128}$. Rounding the ratio down to scale $S$ then costs less than two units including previous errors.

Multiply complex factors of the form $1+it$ with $t$ each signed argument of an arctangent in (2), rounded down on scale $S$. Each such rounding costs at most $1/S$ in phase. The products use integers up to an irrelevant common scale. The squared imaginary part divided by the squared modulus gives $E$, since the phase is (2). Its final rounding costs less than $1/S$. As $\sin^2$ is one-Lipschitz, the node error in $E$ is below $10^{-36}$. The exact rational quadrature weights on a unit panel have sum of absolute values below 1000, checked by the script. Hence the integrated arithmetic error is bounded by $1000 Q^2 10^{-36}$. Adding the preceding errors and multiplying by the upper bound on $6C^2$ completes the certificate.
