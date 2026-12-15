# Exact motion of the two moving-anchor Franel roots

**Abstract.** We compute the first displacement digits of both ordinary exponent roots on rows $(p-b)p^q-1$. For each $b\ge2$ and even $e\ge2$, outside an explicit finite set of primes, both normalized displacements converge to the same harmonic scalar times individually specified units. We prove that the rational factors controlling those units never vanish identically. At harmonic units both root displacements have order $3n$ from level $n-1$ to level $n$, starting at $n=1$. At exceptional primes a split double residue can accelerate both roots to order $3n-1$, or one of two distinct residues can slow to $3n+2$ while the other keeps order $3n$. We give complete exceptional tables for offsets 2 and 3 in classes 2 and 4 under the stated prime bound. We do not assume general nonvanishing of a $p$-adic $L$-value.

## 1. Notation, velocities and scope

Fix integers $b\ge2$, even $e\ge2$, $d=be$, a prime $p>d+3$ (so $p\ge11$), and $a=p-b$. For $r\in\mathbb Z_p$ let
$$
 W(u;r)=\omega(u)^e\exp_p(r\log_p(u/\omega(u))),\quad
 L_q(r)=\frac{1-ap^q r}{p^q}
 \sum_{j=0}^{ap^q-1}W\left(\binom{ap^q-1}j;r\right),\qquad q\ge0.
$$
Here $\omega$ denotes the Teichmüller representative, and the entries are units by Lucas' theorem. The sum is the ordinary Franel sum at nonnegative integer $r\equiv e\bmod p-1$. For $q\ge1$ its roots are those of $L_q$. At level zero we always use the **corrected** $L_0=(1-ar)S$, where $S=\sum_{j=0}^{a-1}W(\binom{a-1}j;r)$.

Recall the rational data of [the moving-anchor theorem, 3139](https://github.com/blakestone-x/math/blob/d8b1a12b6bddce820807594660eb08e7f4ff2b9e/Franel-lifts/moving-anchor-cofinite-odd-prime-roots-3139/theorem.md):
$$
 G(X)=\left(\frac1{b!}\prod_{j=1}^b(X+j)\right)^e,\quad
 I(X^k)=B_k,\quad U=I(G),\quad
 C=\sum_{j=2}^b\int_{-j}^{-1}\frac{G(t)}{t+j}\,dt,
$$
$$
 \lambda=(e-1)/e,\quad J=C-\lambda U,\quad D=J+dC,\qquad
 P(r)=(1+br)(-eC+Jr)\equiv L_q(r)/p\pmod p.                  \tag{1}
$$
$B_k$ are the Bernoulli numbers with $B_1=-1/2$. Throughout, series congruences are coefficientwise in $\mathbb Z_p\langle r\rangle$.

Define $c=-(b+1)/2$, $y(X)=X-c$, $\Delta=(b^2-1)/24$, and the following additional rational data:
$$
 A=I(y^2G),\qquad H(X)=\int_{-1}^X y(t)G(t)\,dt,\qquad
 C_2=\sum_{j=2}^b\int_{-j}^{-1}\frac{y(t)^2G(t)}{t+j}\,dt,\qquad
 E=C_2-\frac2e I(H),
$$
$$
 Z=(d+1)(E-\Delta C)-\lambda(A-\Delta U),\qquad
 W_*=EU-AC,\qquad T=3J+dC.                                 \tag{2}
$$
All the integrands are polynomials. For a prime in our range, the rationals in (1)–(2) have unit denominators, since the Bernoulli and integration indices use at most $d+3$ (also $p\nmid24$).

**Theorem 1.** For every $b,e$ as above, the rational product $CJDZW_*T$ is nonzero. Call a prime in our range **generic** if it divides none of its reduced numerator factors. At any such prime, for every $q\ge0$ there are exactly two simple roots $\rho_q,\sigma_q$ of $L_q$ in $\mathbb Z_p$, in the residues $-1/b$ and $eC/J$, respectively. Each converges to the corresponding simple root of $L_\infty$. Put
$$
 \eta=\lim_{m\to\infty}\frac1{p^m}
             \sum_{\substack{1\le j<p^m\\p\nmid j}} j^{-2}\in\mathbb Z_p .
$$
For $\tau=\rho,\sigma$ there are units $u_\tau\in\mathbb Z_p^\times$ such that
$$
 \lim_{n\to\infty}\frac{\tau_n-\tau_{n-1}}{p^{3n}}=\eta u_\tau,\qquad
 \lim_{n\to\infty}\frac{\tau_\infty-\tau_{n-1}}{p^{3n}}
       =\frac{\eta u_\tau}{1-p^3},                          \tag{3}
$$
with
$$
 u_\rho\equiv-\frac{Z}{bD},\qquad
 u_\sigma\equiv\frac{beC\,T(e-1)W_*}{2J^3D}\pmod p .        \tag{4}
$$
No nonvanishing assumption on $\eta$ is needed in (3). If $s=v_p(\eta)<\infty$, then both displacements in (3) have **exact** order $3n+s$ and digit $(\eta/p^s)u_\tau\bmod p$ after division by $p^{3n+s}$ in all the following ranges:

| Harmonic order | Guaranteed steps |
|---|---|
| $s=0$ | every $n\ge1$ |
| $s=1$ | $n\ge2$, also $n=1$ if $p>d+5$ |
| $s=2$ | $n\ge2$ |
| $s=3$ | $n\ge3$, also $n=2$ if $p>d+5$ |
| $s\ge4$ finite | $n\ge2(s+2)$ |

At $\eta=0$ the normalized velocities in (3) tend to zero and no exact finite order is asserted. Offset one has an exact stationary zero in every nontrivial even class and is intentionally excluded. The inequality $p>d+3$ is strict; at $p=d+3$ the second moment need not vanish even modulo $p$.

The generic condition holds **simultaneously** for every $b\ge2$, even $e\ge2$, $be\le\sqrt p/(\log p\log\log p)$ on a relative-density-one set of primes. This density statement is for the units in (3), not the condition $s=0$.

## 2. The weighted short-row digit

Put
$$
 M(r)=\sum_{j=0}^{a-1}\left(j-\frac{a-1}2\right)^2
 W\left(\binom{a-1}j;r\right).
$$
Then
$$
 S/p\equiv-eC+Jr=:s_1(r),\qquad
 M/p\equiv-eE+(E-\lambda A)r=:m_1(r)\pmod p.                \tag{5}
$$
The first formula is 3139, Theorem 1. To prove the second, the weight $y(j)-p/2$ squared may be replaced by $y(j)^2$ modulo $p^2$ in the sum. Indeed modulo $p$ the binomial powers reduce to $G(j)$, and $\sum y(j)G(j)=0\bmod p$ by extending across the missing zeros to the full field; $d+1<p-1$.

Here is the calculation for this new weight. Write $H_k^{(1)}=\sum_{j=1}^k j^{-1}$ and $Q(u)=(u^{p-1}-1)/p$. At $0\le j<a$ the signed binomial is $f(j)\prod_{i=b+1}^{b+j}(1-p/i)$ for $f=G^{1/e}=\binom{X+b}{b}$. Its analytic weight, unchanged by the sign, is
$$
 G(j)\left[1+p((e-r)Q(f(j))-r(H_{j+b}^{(1)}-H_b^{(1)}))\right]\pmod{p^2}.
$$
Let $B=y^2G$. Its degree is $d+2<p-1$. As in 3139, Section 2, $\sum B(j)\equiv p I(B)\bmod p^2$ and $\sum B(j)(H_{j+b}^{(1)}-H_b^{(1)})\equiv I(B)\bmod p$. In detail, $B$ has double zeros at all the omitted residues $-1,\ldots,-b$. Translate by $b$ and interchange the harmonic and polynomial sums: the surviving constant term is that of $h^{-1}\sum_{j=0}^{h-1}B(j-b)$, namely $I(B(X-b))=I(B)$ by $I(R(X+1)-R(X))=R'(0)$ and those double zeros.

For the remaining coefficient write $Q(f(j))=\sum_{i=1}^bQ(j+i)-Q(b!)\bmod p$. The constant term drops out. For each $i$, shift to the unit argument $j+i$ and use $\sum_{k=1}^{p-1} k^m Q(k)\equiv-B_m/m\bmod p$ for $1\le m\le d+2$, from Section 2 of 3139. This gives
$$
 \sum_j B(j)Q(f(j))\equiv-\sum_{i=1}^b I(R_i(X-i))
 =-\sum_{i=1}^b I(R_i(X)),\qquad
 R_i(X)=\int_{-i}^X \frac{B(t)}{t+i}\,dt .
$$
The translations preserve $I$ since $R_i'(-h)=0$ for $1\le h\le i$. Differentiation and the value at $-1$ give $\sum_i R_i=B/e-2H/e+C_2$. Hence $M/p\equiv(1-r)A-(e-r)(A/e+E)$, proving (5).

For use below define the actual analytic short expression, with $x=ar$,
$$
 \mathcal H(r)=\frac{x(3-x)}2 M(r)+
       \frac{x(3x^3-2x^2-3x+3-a^2)}{24}S(r).                \tag{6}
$$
Let $R(r)$ denote the polynomial over $\mathbb F_p$ obtained from $\mathcal H/p$ by (5), so $x=-br$ in the reduction. Directly,
$$
 R(-1/b)=-Z/b,\qquad R(eC/J)=
    -\frac{beC\,T(e-1)W_*}{2J^3}\quad(J\not\equiv0).          \tag{7}
$$
In fact $x=1$ leaves $m_1-\Delta s_1$ at the center, and $s_1=0$ leaves $x(3-x)m_1/2$ at the other root, with $m_1(eC/J)=(e-1)W_*/J$.

## 3. Nonvanishing for all offsets and classes

By 3139, $J,D\ne0$, and $C>0$ by its integral. We prove $Z,W_*,T\ne0$ without imposing separate arithmetic hypotheses on each pair.

### 3.1. Three linked integrals

Write $Y(t)=|f(c+it)|^e$, and $w(t)=\operatorname{sech}^2(\pi t)$ at even $b$, $\operatorname{csch}^2(\pi t)$ at odd $b$. Put $\varepsilon=1$ at even $b$ and $\varepsilon=(-1)^{1+e/2}$ at odd $b$. Define the positive reals
$$
 N=\pi\int_0^\infty w(t)Y(t)\,dt,\qquad
 m=\frac\pi N\int_0^\infty t^2w(t)Y(t)\,dt,\qquad
 R_*=\pi\int_0^\infty w(t)\int_0^t uY(u)\,du\,dt .
$$
Then
$$
 U=\varepsilon N,\qquad A=-mU,\qquad
 E=E_0+2\varepsilon R_*/e,\quad
 E_0=C_2+\frac2e\int_c^{-1}y(t)G(t)\,dt .                  \tag{8}
$$
To justify (8), apply the [Bernoulli integral, Dixit–Moll–Vignat (2.20)](https://arxiv.org/pdf/1209.4110#page=5) to $G,y^2G,H-H(c)$ and shift the line from $-1/2+i\mathbb R$ to $c+i\mathbb R$ as in 3139, Section 3.2. The first two have zeros of order at least two at all crossed kernel poles. For **the primitive** $H-H(c)$ the interior poles need not be removable. Their residues nevertheless vanish: the translated $\operatorname{sech}^2$ kernel has no simple Laurent term, and $H'(-j)=0$ at each pole. Any pole on the final line is removable because both the subtracted value and the derivative vanish there. Exponential decay handles the ends. On the new line
$$
 H(c+it)-H(c)=-\int_0^t uG(c+iu)\,du .
$$
The sign after including the kernel is exactly the same $\varepsilon$ as for $G$, with the indicated extra minus sign. This proves (8), since $H(c)=-\int_c^{-1} yG$.

Set $L=(b-1)/2$. On $[-b,-1]$, $|y|\le L$ and the aggregate reciprocal weight in $C$ is at least 1 almost everywhere. Therefore
$$
 0<E_0\le (L^2+2L/e)C,\qquad
 W_*=U(E+mC),\qquad
 Z=(d+1)(E_0-\Delta C)+\varepsilon
       \left[\frac{2(d+1)}eR_*+\lambda N(m+\Delta)\right].  \tag{9}
$$

Two useful comparisons follow from the polynomial $Y$. Its coefficients in $t$ are nonnegative: the symmetric factors give powers of $t^2+\alpha^2$, and odd $b$ supplies $t^e$. Its degree is $d$, so termwise integration gives $R_*\ge mN/(d+2)$. At odd $b$ the lowest degree is $e$, giving also $R_*\le mN/(e+2)$ and
$$
 \frac{(e+1)(e+2)}{8\pi^2}\le m\le
 \frac{(d+1)(d+2)}{4\pi^2}.                                \tag{10}
$$
Indeed $\operatorname{csch}^2(\pi t)=4\sum_{n\ge1}n\exp(-2\pi nt)$ for $t>0$. By nonnegativity and the gamma integral the moment ratio for a single $t^k$ is $(k+1)(k+2)\zeta(k+2)/(4\pi^2\zeta(k))$, between the bounds (10) since $1\le\zeta(k+2)\le\zeta(k)\le2$ for $k\ge2$. The ratio for $Y$ is a positive weighted average.

### 3.2. Concentration near the two outer intervals

For $b\ge7$ we have the lower bound
$$
 \frac{E_0}{C}\ge\frac{C_2}{C}\ge
 \frac{(b-3)^2}{4(1+4/(b-2))}>\Delta.                       \tag{11}
$$
In the integrals set $x=-k-t$, $1\le k\le b-1$, $0<t<1$, and pair with $x=-(b-k)-(1-t)$. The polynomial $G$ is unchanged by reflection. The paired reciprocal weight is
$$
 D_k(t)=\sum_{j=1}^{b-k}\frac1{j-t}+
         \sum_{j=1}^k\frac1{j-1+t}.
$$
Use $1\le k\le\lfloor b/2\rfloor$, halving the last weight if $2k=b$. For each such $k$, $D_k(t)\le D_1(t)+H_{k-1}^{(1)}\le2 D_1(t)$. For $k\ge2$,
$$
 \left|\frac{f(-k-t)}{f(-1-t)}\right|
 =\prod_{j=1}^{k-1}\frac{j+t}{b-j-t}
 \le \frac{k}{\binom{b-2}{k-1}}\le\frac2{b-2}.
$$
The last bound holds by consecutive ratios $(k+1)/(b-k-1)\le1$ up to the middle. Since $e\ge2$, the nonouter pairs together have mass at most $2(\lfloor b/2\rfloor-1)(2/(b-2))^2\le4/(b-2)$ times that of the outer pair. The latter has $|y|\ge(b-3)/2$. This proves (11); the last inequality follows at $7$ and then by monotonicity after dividing by $b^2-1$. In particular for $b\ge24$ the lower bound exceeds $b^2/8$, by division by $b^2$ and checking $24$.

### 3.3. All signs and bounds needed

For $\varepsilon=+1$, (9) gives $W_*>0$ and (11) gives $Z>0$ for $b\ge7$.

**For $e\ge8$** there is a stronger comparison. By 3139, Section 3.3,
$$
 N>\frac1{972b^3},\qquad C\le
 \frac{5b^{1-e}}{4e\binom{2e}e}.
$$
Consequently
$$
 \frac{2N}{e(d+2)C}>
 \frac{8\binom{2e}e b^{e-4}}{5\cdot972(be+2)}>2b^3.          \tag{12}
$$
For the final inequality use $be+2\le b(e+1)$ and check $e=8$; $\binom{2e}e/(e+1)$ increases. Here $E_0/C\le3b^2/8$ and $\Delta\ge b^2/32$. Thus $\lambda N/((d+1)C)>(e-1)b^3\ge56$ implies that the sign of $Z$ is $\varepsilon$, even for small $b$. When $\varepsilon=-1$, (10) gives $m>1$, and (12) gives
$$
 \frac{2R_*}{e m C}\ge \frac{2N}{e(d+2)C}>2b^3>
 1+\frac{E_0}{mC}.
$$
Thus $E+mC<0$ and $W_*\ne0$ also in that case.

**For $e=4$, odd $b\ge24$** we instead have $N<4\cdot4^{-b}/b<C/10$. To see this, the proof of 3139, Section 3.4, via its midpoint bound (7), gives
$$
 Y(t)\exp(-2\pi t)\le
 \frac{3\cdot4^{-b}}{16b^2}\min(1,\exp(b-t))
$$
irrespective of parity. For $t\ge b/10$, $w(t)\le5\exp(-2\pi t)$. For $0<t<b/10$, the central factor yields $Y(t)\le(10t/b)^4Y(b/10)$, while $w(t)\le1/(\pi t)^2$ and $Y(b/10)\le3\cdot4^{-b}/(16b^2)$ from the same bound on $\phi(1/10)$ in 3139. Integrating gives $N\le15\pi(b+1)4^{-b}/(16b^2)<4\cdot4^{-b}/b$. Compare with (5) there using $4^b>11200 b^7$ from $24$ onward. Now $R_*\le mN/6$ and $m<b^2$ by (10). Hence $E+mC\ge E_0+m(C-N/12)>0$. Also $E_0-\Delta C>b^2 C/12$ by (11), so
$$
 Z>(d+1)b^2 C/12-\big((d+1)/12+1\big)b^2 N>0.
$$

For $T=3J+dC$, if $e\ge6$ then $\lambda N>(d+1)C$ by 3139, Section 3.3, enough to make $T\ne0$. For every $e=2$ pair and also for $e=4$ with $b\ge24$, use $J>0$ from its Section 3.4. The remaining finite sign checks from rational polynomial integration in (1)–(2) are:

| $e$ | $b$ | $Z$ | $W_*$ | $T$ |
|---|---|---|---|---|
| 2 | 2 through 6 | positive | positive | positive |
| 4 | 2 through 23 | negative at 3, 5 only | $(-1)^b$ in sign | negative at 2, 4 only |
| 6 | 2 through 6 | positive | positive | negative |

This completes the nonvanishing proof. For uniformity, the reduced numerators of the additional factors have log size $O(d\log(d+2))$: clearing $(b!)^e$ makes $G$ integral, the factors $y^2$ cost a 4, and the polynomial integrations and Bernoulli evaluation cost at most two factors of $(d+3)!$ by the denominator argument in 3139, Section 4. Coefficients before integration are bounded by $(b+1)^d$ times a polynomial in $d$ (use the product at $X=1$, also after deleting any one factor). Evaluation at integral endpoints of size $\le b$ costs at most $(b+1)^{d+3}$, and $|B_k|\le k!$; fixed sums and products in (2) preserve the claimed log bound. The same count as in 3139 now applies: for $be\le Y$ the log product is $O(Y^2\log^2 Y)$, so in $[\sqrt X,X]$ with $Y=4\sqrt X/(\log X\log\log X)$ at most $O(X/(\log X(\log\log X)^2))$ primes are excluded. Together with the smaller primes this is $o(\pi(X))$.

## 4. Transfer to the two roots

Here are the earlier results used, in the normalization of this note. The exact files and Git blobs are listed in `antecedents.tsv`. Write $A_n=(L_n-L_{n-1})/p^{3n}$ for $n\ge1$.

* The [normalized limit](https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Franel-prime-power-rows/normalized-defect-limit.md), Section 1, gives $A_n\to a^4\eta V$, with agreement modulo $p^h$ for $n\ge2h$; $\eta\bmod p=\sum_{i=1}^{p-1}i^{-2}/p\bmod p$, where the sum is formed before division. The [short-anchor formula](https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Franel-prime-power-rows/ordinary-wolstenholme-roots.md), (1), gives $a^4 V\equiv\mathcal H\bmod p^3$ after collecting terms as in (6).
* [Shifted defect digits](https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Franel-prime-power-rows/bernoulli-neighbor-roots.md), (2), give $A_n\equiv\eta\mathcal H$ modulo $p^2$ at $n=1$ and modulo $p^3$ at $n\ge2$. At $n=1$ the [bottom correction](https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Franel-prime-power-rows/bottom-franel-correction.md), (1), upgrades this to $p^3$ if $p>d+5$. Indeed its residue is a weighted anchor polynomial of degree at most four, annihilated since $G$ supplies degree $d$ and $d+4<p-1$.
* At $n\ge2$ the [fourth digit](https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Franel-prime-power-rows/franel-fourth-digit-transfer.md), (1)–(2), gives $A_n\equiv a^4\eta V\bmod p^4$ and $a^4V\equiv\mathcal H\bmod p^4$ when $p>d+5$ for the **second** congruence (again a weighted polynomial of degree at most four). The first congruence needs no extra inequality.
* The [fifth digit](https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Franel-prime-power-rows/franel-fifth-digit-transfer.md), (1), gives $A_n\equiv a^4\eta V\bmod p^5$ for $n\ge3$. At $n=2$ the [level-two correction](https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Franel-prime-power-rows/franel-q2-fifth-obstruction.md), (1)–(2) and Section 3, is again annihilated if $p>d+5$: the sum of the weights vanishes and the remaining weighted polynomial has degree at most four.

For clarity, at the boundary $p=d+5$ the two potentially missing corrections are computable. Put $\theta_0=(\sum_{i=1}^{p-1}i^{-4})/p\bmod p$ and $x=ar$. Then
$$
 \frac{A_1-\eta\mathcal H}{p^2}\equiv
 \frac{A_2-a^4\eta V}{p^4}\equiv
 -\frac{\theta_0 x(5-x)}{4(b!)^e}\pmod p.                    \tag{13}
$$
In the cited two corrections the quartic coefficient is $r(5-ar)/(4a^3)$ before the outside factor $a^4$ and the harmonic weight. The top monomial after multiplication by $G$ has degree $p-1$, with field sum $-1$. The fourth-harmonic limit reduces to $\theta_0$ by the same complete-block translation as for the second harmonic, or the harmonic expansion in Section 1 of the fifth-digit theorem. There is no blanket omission of this term in the $s=1,n=1$ or $s=3,n=2$ tests.

By these transfers, $A_n\in p\mathbb Z_p\langle r\rangle$ for every $n$, and throughout the ranges in Theorem 1
$$
 A_n/p^{s+1}\equiv(\eta/p^s)R\bmod p.                      \tag{14}
$$
For $s\ge4$ use $h=s+2$. Formula (13) supplies the additional term to be **added** on the right of (14) at the two missing boundary tests. A zero digit then gives only a lower bound.

For $p\nmid JD$ the two simple roots and their convergence follow from (1) and 3139, including at $q=0$ for $L_0/p$. Define $B_n=L_n/p$ and the divided difference $D_n^*$ of $B_n$ between $\tau_{n-1}$ and $\tau_n$ (the derivative if equal). It is a unit reducing to $P'(\bar\tau)$, and tends to $B_\infty'(\tau_\infty)$ by convergence of the restricted series and both arguments. Subtracting values gives the exact identity
$$
 \frac{\tau_n-\tau_{n-1}}{p^{3n}}=
   -\frac{A_n(\tau_{n-1})}{pD_n^*}.
$$
Thus the first limit in (3) has factor
$$
 u_\tau=-\frac{(a^4V/p)(\tau_\infty)}{B_\infty'(\tau_\infty)}.
$$
Equations (7) and $P'(-1/b)=-D,\ P'(eC/J)=D$ give (4). In particular the first digit of the center velocity is nonzero exactly when $Z$ is a unit, and that of the second velocity exactly when $CW_*T$ is a unit, after removing the harmonic scalar. This is a root-by-root criterion, not merely a sufficient simultaneous test. If $J\equiv0$, $D\not\equiv0$, the center calculation alone is unchanged. The second limit in (3) follows by summing the successive normalized steps with weights $1,p^3,p^6,\ldots$: the steps are bounded and the tail tends uniformly to zero. Within each stated range (14) gives the exact order and digit; every later step has strictly larger order, so the same leading digit holds for displacement to the limit. This proves Theorem 1.

## 5. Double residues can accelerate or disappear

Suppose $D\equiv0$, $JZ\not\equiv0\bmod p$. Write $\rho=1/a$ and $\beta=S(\rho)/p^2\bmod p$. By 3139, Section 5,
$$
 B_q^*(z):=L_q(\rho+pz)/p^3\equiv-az(\beta+Jz)\pmod p       \tag{15}
$$
for all $q\ge1$, also for $q=0$ by the anchor term in that proof.

If $\beta\ne0$, the two simple lifts in $z=0,-\beta/J\bmod p$ obey, in the **original** coordinate $r$,
$$
 v_p(\tau_n-\tau_{n-1})=v_p(\tau_\infty-\tau_{n-1})=3n+s-1,\qquad
 \frac{\tau_n-\tau_{n-1}}{p^{3n+s-1}}
 \equiv\frac{(\eta/p^s)R(-1/b)}{a(\beta+2J\bar z)}\pmod p. \tag{16}
$$
The digit to the limit is the same. Here $s<\infty$ and $n$ is in the ranges of Theorem 1. Indeed subtract (15) at consecutive levels before reducing; the exact difference of the series is $p^{3n-3}A_n(\rho+pz)$. The divided difference in the scaled disc reduces to $-a(\beta+2J\bar z)$. Apply (14), then multiply the step by $p$ to return to $r$. The two digits are opposite.

If $\beta=0$ and $\eta$ is a unit, **neither root survives** at any positive level. For $r\not\equiv\rho\bmod p$ the valuation of the uncorrected sum is $q+1$ by (1). For $v_p(r-\rho)=1$ it is $q+3$ by (15). For $v_p(r-\rho)\ge2$ it is exactly $q+4$: here $S(r)\equiv0\bmod p^3$ since $S/p$ is integral, so $L_0(r)\equiv0\bmod p^5$. The first increment $p^3A_1$ has order four with digit $\eta R(-1/b)$, a unit by (7), and later increments have higher order. This last criterion does not assert that such a prime exists.

## 6. Complete exceptional lists for $b=2,3$ and $e=2,4$

Still assume $p>be+3$. The absolute reduced numerators from (1)–(2) are

| $(b,e)$ | $C$ | $J$ | $D$ | $Z$ | $W_*$ | $T$ |
|---|---:|---:|---:|---:|---:|---:|
| 2,2 | 1 | 1 | 7 | 125 | 11 | 23 |
| 2,4 | 1 | 3 | 1 | $9\cdot61$ | 1 | 37 |
| 3,2 | 13 | 8 | 61 | 443 | 887 | 41 |
| 3,4 | 41 | $17\cdot41\cdot61$ | $23\cdot41\cdot79$ | $73\cdot131$ | $41\cdot103$ | $41\cdot1297$ |

Consequently every prime not listed below is generic in this range. Theorem 1 covers it subject to its exact harmonic conditions. The possible boundary primes $p=d+5$ among these four pairs are $11,13,17$, with $\bar\eta=10,12,14$, respectively, so the general boundary proviso is not needed for these pairs. Every exceptional prime in the table below is also a harmonic unit, checked directly. In the tables $(j,u)$ means that **both** the step from level $n-1$ and the displacement from there to the limit have exact order $3n+j$ and digit $u$ for every $n\ge1$, unless a separate first step is shown.

### Two distinct simple residues

| $(b,e)$ | $p$ | Center $\rho$ | Second $\sigma$ |
|---|---:|---|---|
| 2,2 | 11 | $(0,4)$ | $(2,8)$ at $n=1$, $(2,9)$ thereafter |
| 2,2 | 23 | $(0,8)$ | $(1,4)$ |
| 2,4 | 37 | $(0,5)$ | $(1,18)$ |
| 2,4 | 61 | $(1,46)$ | $(0,53)$ |
| 3,2 | 13 | $(0,12)$ | fixed zero |
| 3,2 | 41 | $(0,39)$ | $(1,26)$ |
| 3,2 | 443 | $(1,229)$ | $(0,193)$ |
| 3,2 | 887 | $(0,304)$ | $(1,832)$ |
| 3,4 | 73 | $(1,11)$ | $(0,16)$ |
| 3,4 | 103 | $(0,99)$ | $(1,40)$ |
| 3,4 | 131 | $(1,30)$ | $(0,109)$ |
| 3,4 | 1297 | $(0,1269)$ | $(1,874)$ |

To verify the entries, other than the fixed-zero and extra-depth cases, evaluate (6) at the two level-zero roots modulo $p^2$, keeping $\mathcal H\bmod p^3$. All levels share these root digits and in fact agree modulo $p^3$ in $r$ since $A_n\in p\mathbb Z_p\langle r\rangle$. Also $\mathcal H\in p\mathbb Z_p\langle r\rangle$, so this precision suffices. All these entries satisfy $p>d+5$. The all-level transfer to precision $p^3$ from Section 4 now gives the asserted order and digit, namely if $v_p(\mathcal H)=j+1$ the digit is
$$
 -\bar\eta\ \overline{\mathcal H/p^{j+1}}\,/\,P'(\bar\tau).
$$
The root representatives, two literal shape residues, $\bar\eta$ and $D$ are recorded in `replay.txt`. Only a short anchor of length $a$ is needed.

At $(b,e,p)=(2,2,11)$, $\sigma_0\equiv813\bmod11^3$, $\mathcal H(\sigma_0)\equiv13310=10\cdot11^3\bmod11^4$. The fourth-digit transfer for $p>d+5$ gives digit $-10\cdot10/6=9\bmod11$ at $n\ge2$. At $n=1$ the direct corrected-row lifts are $\sigma_0\equiv380148$ and $\sigma_1\equiv1668556\bmod11^6$; their difference is $8\cdot11^5$. This proves the different bottom digit without extrapolating a fourth-digit transfer to level one.

### Split, single and collapsed branches

In the next table the two entries refer to $z=0$ and $z=-\beta/J$, **not** to different residue discs in $r$.

| $(b,e,p)$ | $(\beta,J,\bar\eta,R(-1/b))\bmod p$ | residues in $z$ | respective steps |
|---|---|---|---|
| 3,2,61 | $(53,45,5,58)$ | 0, 30 | $(-1,7),(-1,54)$ |
| 3,4,23 | $(7,22,10,12)$ | 0, 7 | $(-1,14),(-1,9)$ |
| 3,4,79 | $(56,71,41,72)$ | 0, 7 | $(-1,5),(-1,74)$ |

These follow from (15)–(16). At $(3,4,17)$ and $(3,4,61)$ only the center root occurs, with $(0,5)$ and $(0,47)$ respectively, by (4) for the center.

At $(3,4,41)$ the three simple roots in $r=0,1,27\bmod41$ from 3139 have, respectively, a fixed zero and steps $(-1,35),(-1,13)$. Indeed $L_q/p^2$ reduces to $(1+3r)(28t^2+9t+8)$ with $t=4-r\bmod41$; at $1,27$ the derivatives in $r$ are $30,10$, and $R$ is $14,40$. Apply (14) with $\bar\eta=7$ and divide the row increment by $p^2$ rather than $p$. This argument also covers $q=0$ for the reduced row polynomial.

For the fixed zeros at $(3,2,13)$ and $(3,4,41)$, take primitive residues $g=2,6$, respectively. The multiplicities of $\left(\binom{a-1}j\right)^e\bmod p$ among successive powers of $g^e$, starting at 1, are
$$
 (2,0,4,0,2,2),\qquad (6,2,8,2,2,4,4,6,4,0).
$$
Subtract the second half from the first. The resulting coefficients alternate between a constant and its negative, and sum to zero when weighted by successive powers of the Teichmüller lift of $g^e$: it has order $2m$ with $m=3$ or $5$, so its negative has order $m$. Hence $S(0)=0$ exactly. Lucas and evenness give $L_q(0)=S(0)$ for all $q$, as each short weight occurs $p^q$ times before normalization.

## 7. Scope and reproduction

Run `python3 -B verify.py`. It uses exact rational polynomial coefficients, literal integer binomial rows and modular arithmetic. The direct Hensel check computes finite differences on the actual corrected rows; it does not use (4) or (5) to choose the lifted digits. In the split branch its printed root coordinates are $z$ but the printed displacement orders refer to $r$. A printed `None` means no displacement visible at the tested precision, not a proof of exact stationarity. The infinite-level statements use the proofs above.

The new points relative to the cited repository inputs are the two rational velocity factors with uniform nonvanishing, the integrated-kernel argument, the order change at splitting, and the finite exceptional classifications. Offsets or classes with failed tests outside the tables are not globally classified. Searches on 2026-12-15 for related weighted binomial congruences, Franel roots and Bernoulli integral representations did not establish priority. No external review or formal verification is claimed.
