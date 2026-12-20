# An explicit passive rational circuit for large current pulses

Use the [instantaneous unit-density Fermi inventory law](../2026-12-20-oscillation/hopf.md), $T_L=T_R=2$, $\mu_L=-11$, $\mu_R=11$ and one channel at each of the four ports $L,A,B,R$. Both $A$ and $B$ float in potential and temperature. This test replaces the six rectangular swaps of the [high-contrast example](../2026-12-20-contrast/strong.md) by a particular symmetric rational inner matrix. All parameters and external states are fixed in time.

**Proposed computer-assisted result.** With 26 determinant poles counted with multiplicities the causal four-port below gives an orbitally exponentially attracting periodic orbit in the inventory model. In the stated symmetric annulus it is the only periodic orbit. Oscillation is powered by the electrical supply. All numbers in the table are outward bounds at the given finite parameters.

| Quantity | Lower | Upper |
|---|---:|---:|
| Period in original inventory units | 1,129,599.0 | 1,160,239.3 |
| Minimum common probe temperature | 0.464142 | 0.464522 |
| Maximum common probe temperature | 1.691937 | 1.692206 |
| Minimum current magnitude in units of $10^{-6}$ | 0.7484 | 0.7513 |
| Maximum current magnitude in units of $10^{-6}$ | 833.2694 | 833.3136 |

The ratio of peak to trough exceeds **1,109**. There is no asymptotic narrowing or undetermined resonance parameter in this claim. The construction proves a causal scattering law. The dynamics still use the instantaneous current from that law. Finite carrier transit, internal relaxation and loading need separate tests.

## 1. The circuit

Use exact constants
$$
      a=0.0008255901,\qquad b=0.0003079217,\qquad k=0.19672633.
$$
In the central pair $A,B$ use the two-port
$$
       D(z)=\prod_{j=0}^4(P-\xi_j W),\qquad
       B(z)=\frac{1}{D(z)}
         \begin{pmatrix}P^5&i W^5\\i W^5&P^5\end{pmatrix},
$$

$$
P=z^2-100,\quad W=kz,\quad \xi_j=e^{-i(2j+1)\pi/10}.
$$
As $z-100/z$ has positive imaginary part in the upper half-plane, all ten roots of $D$ are strictly below the real line. Also $D\bar D=P^{10}+W^{10}$ as polynomial identity, with a bar denoting conjugation of coefficients. Thus this two-port is unitary on the real line with determinant $\bar D/D$.

For a side pair in the order lead, probe define
$$
  U(z)=d(z)^{-1}\begin{pmatrix}p&-q\\q&p\end{pmatrix},\qquad
  p=z^2(z-2)^2,\quad q=a^2(z-2)^2+b^2 z^2.
$$
Here $d$ is the monic polynomial comprising the four lower-half-plane roots of $p^2+q^2$, counting multiplicities. There are no real roots since $p,q$ are real with no common zero. Thus $U$ is unitary on the real line and $\det U=\bar d/d$. Let $V$ act by $U(z)$ on $L,A$ and by $\bar U(-z)$ on $R,B$. Use the full four-port
$$
          S(z)=V(z)^\top\operatorname{diag}(-1,B(z),-1)V(z)
$$
in the physical order $L,A,B,R$. This is a static symmetric rational inner matrix, proper, analytic and unitary on the boundary. Contractivity follows by applying the maximum principle to scalar matrix elements between arbitrary unit vectors. The determinant degree is exactly $10+2(4+4)=26$. Each side factor contributes twice. There is no pole-zero cancellation between the upper and lower half-planes.

## 2. What actually transmits

On the real axis put
$$
 t=\frac{W^{10}}{P^{10}+W^{10}},\quad r=P^5/D,\quad
 y=\frac{q^2}{p^2+q^2},\quad y_-=y(-E),\quad g=y(1-y)|1+r|^2 .
$$
Direct multiplication gives the six unordered transmission probabilities
$$
 \begin{aligned}
  T_{LA}&=g, &T_{RB}&=g(-E),\\
  T_{AB}&=t(1-y)(1-y_-), &T_{LR}&=t yy_-,\\
  T_{LB}&=t y(1-y_-), &T_{RA}&=t y_-(1-y).
 \end{aligned}                                                    \tag{1}
$$
The diagonal is fixed by conservation of probability. Here $t$ and $|1+r|^2$ are even, using $r(-E)=\overline{r(E)}$. Thus energy and potential reflection together with the interchange of the two leads and the two probes remains an exact symmetry. In particular the symmetric plane $\mu_A=-\mu_B$, $T_A=T_B$ remains invariant and its variational equations split into the same two blocks.

The denominators in the outer pairs use a double-pole ratio $q/p=a^2/E^2+b^2/(E-2)^2$. A side transfer therefore has a *zero* exactly at its nominal center. A single measurement there cannot test the intended peak transmission. The internal contact peaks at $E=\pm10$.

## 3. Compact integrals and their residuals

For the analytic and interval estimates use the following auxiliary functions.

* Retain $g$ on $[-1/4,1/4]$ and $[2-1/4,2+1/4]$. Reflect this rule for the other side.
* Retain $t$ on $[10-5/4,10+5/4]$ and its reflection.
* Set all other compact contact functions to zero.

These functions are used only for estimating integrals. The actual routing at every energy is (1).

For $j=0,1,2$ measure an error by its absolute integral weighted by $|E|^j$. Let $X_j$ bound the omitted $g$ contribution, $C_j$ bound the whole product $ty$, and $B_j$ bound the tail of $t$ on the **positive** axis. Reflection preserves these bounds. The error on each of $T_{LB},T_{RA},T_{LR}$ is at most $C_j$, and that on $T_{AB}$ at most $2B_j+2C_j$.

For $g$ use $g\le4(q/p)^2$ and $(u+v)^2\le9u^2/8+9v^2$. At each center $i=0,2$ the integral of $|E|^j/|E-i|^4$ over $|E-i|>1/4$ is at most
$$
     H_j(i)=2\sum_{r=0}^j\binom jr i^{j-r}\frac{(1/4)^{r-3}}{3-r}.
$$
For $ty$, use $t<10^{-19}$ at $|E|\le4$, and $y\le (a^2+4b^2)^2/E^4$ elsewhere. For $t$ on $E>0$ change variable to $x=(E-100/E)/k$. Then $dE/dx\le k$, $E\le10+k|x|$ and the omitted parts have $|x|>11.9$. Consequently one may take the following bounds, using $a_+=0.000826$, $b_+=0.000308$, $k_+=0.197$.
$$
 \begin{aligned}
 X_j&=4\left(\tfrac98 a_+^4H_j(0)+9 b_+^4H_j(2)\right),\\
 C_j&=2\cdot4^{j+1}10^{-19}
      +2(a_+^2+4b_+^2)^2\frac{4^{j-3}}{3-j},\\
 B_j&=2k_+\sum_{r=0}^j\binom jr 10^{j-r}k_+^r\frac{11.9^{r-9}}{9-r}.
 \end{aligned}                                                   \tag{2}
$$
The [rational tail calculation](tails.py) checks the budgets below.

Use the same $X,Y,m,T$, $\epsilon=0.2$, $s=F(8)(1-F(8))$ and scaled time as in the [path proof](../2026-12-20-oscillation/hopf.md). Write $F(u)=(1+e^u)^{-1}$. The two components of the symmetric field have errors at most
$$
       \frac{X_0+C_0+2B_0+2C_0}{\epsilon s}<1.9\times10^{-6},
       \qquad \frac{X_1+C_1}{\epsilon s}<1.1\times10^{-6}.
$$
These use $|f_i-f_j|\le1$ and exact cancellation of the internal energy moment on the symmetric plane. The left current error is at most $X_0+2C_0<1.1\times10^{-10}$ in original units.

For either derivative block a lead contact involves one varying occupation, and an internal contact at most two. The derivative of $F((m+E)/T)$ in $Y$ is bounded by $(3.2+|E|)/(4\cdot3.28\cdot0.45^3)$ since $0<m<3.2$ and $T>0.45$ in the checked boxes. For the derivative in $X$, multiply the latter bound by $3.2$ and add $1/(4\cdot0.45)$. Thus in rows $j=0,1$ each $Y$-column error is bounded by
$$
    D_j=\frac{3.2 R_j+R_{j+1}}{4\cdot3.28\cdot0.45^3\epsilon s},
     \qquad R_j=X_j+C_j+2(2B_j+2C_j),
$$
and each $X$-column error by $3.2D_j+R_j/(4\cdot0.45\epsilon s)$. A pad of $0.00032$ covers every entry of either block.

## 4. The spectral moment certificate

On the compact intervals centered at $i=0,2,10$ with half widths $R_i=1/4,1/4,5/4$, take $\phi_i=g,g,t$ respectively. Put $v=(E-i)/R_i$. The [spectral integration](moments.py) first computes, to absolute error at most $2\times10^{-28}$,
$$
        m_{ij}=\epsilon^{-1}\int_{i-R_i}^{i+R_i} v^j\phi_i(E)\,dE,
                    \qquad 0\le j\le26 .
$$
For the two external rows divide by $w_i=0.00917,0.00342$ respectively before converting the intervals to outward integer endpoints in units $2^{-53}$. The internal row needs no extra normalization. Reflection handles its negative-energy partner with the negative half width in the formulas for the powers of $E$. The file moments.dat gives the first numbers in units $10^{-28}$. The C++ verifier uses intervals.dat.

### Gaussian rule and complex bounds

Use a 64-point Gauss–Legendre rule on each affine panel $E=c+h u$, $-1\le u\le1$. Subdivide by halves until the panel passes the tests below. The code checks $h\le R_i/10$. On $|u|\le2$ we then have $|v|\le1.1$. Throughout all tests we use ordinary analytic continuations of the real rational transmission probabilities.

For $t$, on this disk $|E|\ge8$, so $|x'|<14$ for $x=(E-100/E)/k$. Require $28h\le0.06\max(1,|x(c)|)$. Then
$$
 |x(E)^{10}-x(c)^{10}|\le (1.06^{10}-1)\max(1,|x(c)|^{10}),
$$
so $t=(1+x^{10})^{-1}$ has modulus less than 5 and no poles on the disk.

For $g$, take $a_i=a,b$ on the respective intervals and require $2h\le0.06\max(a_i,|c-i|)$. Set $\Lambda=\max(a_i^2,|c-i|^2)$. In the ratio $q/p$ cancel the squared distance from the other center $l$ and write
$$
     p_0=(E-i)^2,\qquad q_0=a_i^2+a_l^2\frac{(E-i)^2}{(E-l)^2}.
$$
Then $|p_0|\le1.124\Lambda$, $|p_0^2-(c-i)^4|<0.263\Lambda^2$ and $|q_0-a_i^2|<10^{-6}\Lambda$ since $|E-l|>1.5$. Hence $|p_0^2+q_0^2|>0.73\Lambda^2$ and $|4p_0^2 q_0^2/(p_0^2+q_0^2)^2|<10$. For $u_0=W/P$, expanding $D$ gives the remaining factor
$$
    \frac{|1+r|^2}4=
    \frac{4+u_0^{10}-2(3+\sqrt5)u_0^2+2(1+\sqrt5)u_0^4}
    {4(1+u_0^{10})}
$$
on the real axis. Its rational extension has modulus less than 2 since $|u_0|<0.01$ here. In particular $|g|<20$.

Thus each integrand $v^j\phi_i$ has modulus below 250 on the panel disk. Cauchy's estimate bounds the error of Taylor truncation beyond degree 127 by $500\cdot2^{-128}$ on the real segment. Positivity and exactness through degree 127 bound the total normalized integration error by twice this times $2R_i/\epsilon$, below $4\times10^{-35}$.

### Rounding and verification

Node guesses use mpmath, rounded to a grid of spacing $10^{-52}$. The script checks $64$ disjoint sign brackets of radius $10^{-50}$ by evaluating $j!S^j P_j(u)$ via the exact integer Legendre recurrence, $S=10^{64}$. Each calculated weight $2/[(1-u^2)P'_{64}(u)^2]$ is within $10^{-39}$ of the correct weight. This check uses the exact derivative at the center, $\|P''_{64}\|_\infty\le64^4$ by Markov's inequality twice, and rational endpoint bounds.

Panel centers and half widths are exact multiples of $1/S$, with positive integer half widths checked by the splitting construction. Bisection to half width below $10^{-6}$ suffices for every test, so $h>10^{-7}$ for each accepted panel. Rounding $E$ down to that grid therefore moves the local argument by less than $10^{-56}$. Including the node error, the displacement is less than $2\times10^{-50}$. The derivative of the integrand on this real range is bounded by 500 by Cauchy's estimate, using a radius $1/2$ disk. Direct integer evaluation of the rational expression for $t$ and $g$ rounds down on the same grid. In $g$ the extra error from replacing $\sqrt5$ with $\lfloor S\sqrt5\rfloor/S$ is below $2/S$ by the preceding factorization. The repeated integer floors used to add powers of $v$ cost at most 26 integer units per summand in units $S^{-3}$. Thus node, weight and arithmetic errors before final conversion together are below $10^{-32}$, using $64$ terms per panel, $\sum h=R_i$ and fewer than $10^8$ panels. The last conversion floors the resulting number on the $10^{-28}$ grid. This proves the padding rule.

## 5. From spectral integrals to a certified orbit

Use the trapping annulus, cubic guide, time convention, derivative tests and signed-boundary interpolation of the [large pulse proof](../2026-12-20-contrast/strong.md) and the [underlying annulus proof](../2026-12-20-oscillation/annulus.md), with these changes.

1. The [guide](guide.py) uses a numerical ten-point Gaussian reduction of each trimmed weight. All orbit and quadrature errors in this proposal are immaterial to the proof. Its outputs specify 32,768 Hermite panels encoded in units of $2^{-50}$ with eight slices per panel. The center is $C=(0.886298,1.449995)$, with $\delta=10^{-4}$.
2. The [integer checker](rational.cpp) integrates the compact field by the same Riccati recurrence as in the annulus proof, now through degree 24, multiplying each coefficient by the appropriate spectral moments rather than uniform moments. The field formula uses the actual zeroth moment of the internal positive row when subtracting the constant in the reflected occupation. For real states $0.45<T<1.75$, $0<m<3.2$ are verified. On the complex disk $|v|\le4$ the external probe logits have imaginary part of modulus at most $1/0.45<2.23$, so the occupations and their complements have modulus below 2. For the internal row use $|\Re(m+E)|\ge10-5-3.2=1.8$, so $|\Re((m+E)/T)|>1$ gives the same bounds. The external lead terms also satisfy these modulus bounds. The product of an occupation and its complement thus has modulus below 4. For the integrated Taylor tails with weights $1,v,v^2$, padding by $64\cdot2^{-53}$ suffices since $1.01\cdot4\cdot4^{-25}/(1-1/4)<64\cdot2^{-53}$ and each normalized mass is below $1.01$.
3. For the complex boundary argument keep the disk of radius 16 in the local affine panel coordinate. The polynomial checks give $|Z_i-P_{0i}|<0.006$ and $|Z'_i|<10$ on either boundary. Here $P_0$ is the guide point at the panel start and $Z=C+(1+\rho G)(P-C)$, $\rho=\pm\delta$. In fact $0.0039+6\delta(3+0.0039)<0.006$. Thus $|T^2/T_0^2-1|<0.072$ and $|T_0/T-1|<0.039$ by $T_0^2>0.21$ and $|2+P_{01}|<3.1$. For the **compact** field the logit imaginary parts are bounded by $(0.006\cdot1.039+14.35\cdot0.039)/\sqrt{0.21}<\pi/2$. The same bound $10^6$ on the compact boundary determinants is valid. Indeed the compact particle rate is bounded by $21,000$, the energy rate by $100$, using the spectral masses and Section 2 of the annulus proof. First apply the 17-node interpolation and error estimate to the compact boundary determinants. Then subtract $3\times10^{-5}$ for the full-field error by Section 3 and $|Z'_i|<10$.
4. Bound the phase speed and the time integrals using the compact field plus the errors of Section 3. Use the derivative pads in both stability tests. For the current on a slice, let $q$ be its guide midpoint, $N$ the total slice count, $d=P-C$, and $A_1$ the first transverse derivative row with the pads. Before padding, this row is also the derivative of the compact left current divided by $-\epsilon s$. Integrate that derivative along the guide from $q$, then along the radial displacement. Thus the current error from the compact midpoint value is bounded by
$$
    1.1\times10^{-10}+\epsilon s
    \left(\frac{|A_1 P'|}{2N}+\delta G |A_1d|\right),
$$
using interval upper bounds throughout.

The [verified log](result.txt) gives strict inward signs, positive phase speed and exactly one turn of the guide. It bounds the integrated planar divergence above by $-152.631628$ and the integrated transverse logarithmic norm in the weighted maximum norm with weights $(1,3)$ above by $-8.942624$. Hence the scalar radial return map has exactly one fixed point and no higher cycles, and the orbit is exponentially attracting in all four variables, by Section 3 of the annulus proof. The readout ratio follows from $8332694/7513>1109$. The left current is negative throughout and the right current is its opposite by symmetry. The electrical input is positive throughout.

## Reproduce

Use Python 3 with mpmath, NumPy and SciPy and C++17 with signed 128-bit integers, arithmetic right shifts and assertions. Run from this directory.

~~~sh
set -e
python3 -B tails.py
python3 -B moments.py
OPENBLAS_NUM_THREADS=1 python3 -B guide.py
OPENBLAS_NUM_THREADS=1 python3 -B independent.py
g++ -std=c++17 -O3 -fsanitize=undefined -fno-sanitize-recover=all \
    rational.cpp -o verify
cat intervals.dat guide.dat | ./verify
~~~

A separate [numerical comparison](independent.py) integrates full four-port matrices on $[-120,120]$, dropping only unit-modulus common side phases. It uses two different grids of 9,504 and 19,008 Gauss points and checks the compact substitution at 128 guide phases on both derivative blocks, both field components and the current. The [results](independent.txt) lie inside the error budgets. This test does not enter the proof. The interval argument above covers the full line.

Compare the logs for the [tails](tails.txt), [spectral masses](moments.txt), [numerical guide](guide.txt) and [orbit proof](result.txt). The last two can vary with the numerical libraries. The guard bands for the previous [four-dimensional disturbance result](tube.md) were for the original rectangular swaps. They are not asserted for this rational circuit.
