# How much can the prime 3 certify on the odd plus-three Franel ray?

Let $f_n(X)=\sum_{j=0}^{\lfloor n/2\rfloor}\binom nj^2\binom{2n-2j}{n}X^j$, and consider $n=2^t+3$ with **odd** $t$. The [previous odd-class theorem](https://github.com/blakestone-x/math/blob/83f7947451c9cf5a058288c39bb3c39972415c48/A000172/franel-dyadic-odd-classes.md) found $3$-adic exclusions on specified classes of odd exponents. We extend those classes and also prove a method limit:

* Among **odd exponents**, the upper natural density of $t$ for which $f_{2^t+3}$ has **no** root in $\mathbb Q_3$ is less than $0.000033855$. In particular more than $99.9966145\%$ of odd exponents have a $3$-adic root in lower density. A local root is not a rational root, so this is not a bound on the irreducibility density.
* Add the new odd classes $v_3(2^{t+1}-7)=h$ for $18\le h\le23$, with either unit value, to the previously certified classes. Outside an exceptional set of relative upper density below $10^{-30}$ within each class, they certify irreducibility. The same holds for **both** Franel rays except in the new class $h=22$ with unit 1. The old and new odd classes together account for **more than $99.999968\%$** of the upper bound obtained here for the possible $3$-adic exclusions.
* At the individual odd exponent $t=151298511$, both polynomials $f_{2^t+2}$ and $f_{2^t+3}$ are irreducible with **no tail exception**.

The additional lower densities among **all** positive exponents are $(1-10^{-30})(3^{-17}-3^{-23})/2$ for the plus-three ray and $(1-10^{-30})(3^{-17}-3^{-23}-3^{-22})/2$ jointly. They are small, as the upper bound for the $3$-adic method predicts. There is no all-exponent claim.

## 1. The two simple-root candidates and what it takes to remove them

Put $d=2^{t-1}+1$, $n=2d+1=2^t+3$, and $a_j=[X^j]f_n$. For odd $t$, $d\equiv n\equiv2\bmod3$. Use $P_j=a_j/a_0$ and the reciprocal $R_s=a_{d-s}/a_d$, so
$$
P_1=\frac{n^2(n-1)}{2(2n-1)},\qquad
R_1=\frac{d^2(2d+3)}{3(d+2)}.
$$
Let $h_0=v_3(2n-1)\ge1$. These ratios have valuations $-h_0$ and $-1$, respectively. If every $j\ge2$ satisfies $v_3(P_j)+h_0j>0$, then at $X=3^{h_0}z$ the residual polynomial of $f_n/a_0$ is linear $1+uz$ with $u$ a unit. Its simple unit root lifts by Hensel's lemma to an original root in $\mathbb Q_3$. Likewise, if every $s\ge2$ satisfies $v_3(R_s)+s>0$, then $Z=3z$ in the reciprocal polynomial gives a simple unit residual root, hence a root of the original polynomial of valuation $-1$. Therefore $3$-adic rootlessness requires competitors at both ends.

For the positive side, the [published layer comparison](franel-dyadic-odd-classes.md) gives the following precise necessary condition for any such competitor:
$$
 3^{h_0j}\mid 2n-m,\qquad
 1\le m\le 2j-1,\quad m\text{ odd}.
 \tag{1}
$$
Indeed each Legendre layer can drop by at most one from $a_0$, and a drop at scale $q$ requires $q\mid2n-m$ for such an $m$. Above $Q=\lfloor\log_3(2j+1)\rfloor$ these powers are nested and force the same $m$; there must be at least one such layer because $h_0j>Q$. The highest must reach $h_0j$ even allowing all $Q$ low-layer units. The case $m=1$ is impossible since $v_3(2n-1)=h_0<h_0j$ for $j\ge2$. Hence $m\equiv1\bmod3$ and $m\in\{7,13,19,\ldots\}$. Moreover $h_0=v_3(m-1)$ since $v_3(m-1)\le\log_3(2j-2)<j\le h_0j$ and $2n-1=(2n-m)+(m-1)$. Thus the exponent required in (1) is at least
$$
 H_+(m)=v_3(m-1)(m+1)/2.                                      \tag{2}
$$

For the reciprocal, the exact adjacent ratio is
$$
 \frac{R_s}{R_{s-1}}=
 \frac{(d-s+1)^2(2d+2s+1)}{s(d+s+1)(2s+1)}.
$$
At $s=2$ the multiplier has positive valuation since $3\mid2d+5$ and none of its denominator factors is divisible by 3. Thus $v_3(R_2)+2>0$, and a competitor has $s\ge3$. Put $Q=\lfloor\log_3(2s+1)\rfloor$. In the leading coefficient $a_d=(2d+2)\binom{2d+1}d^2$, the layer at 3 contributes only one (no carry), and every higher layer contributes at most two. In fact if $3^\ell\mid d+1$, that layer of the binomial is zero. Thus at most $2Q-1$ units of loss occur at scales through $Q$. Since $s>2Q-1$, some larger scale must contribute. In the reciprocal ratios above its only possible denominator is $d+m'$ for $2\le m'\le s+1$, and nesting forces the same $m'$ at every high decrement. The valuation reaches at least $s-Q+1$. Consequently $m'\equiv1\bmod3$, $m'\ge4$, with necessary exponent
$$
 H_-(m')=m'-\lfloor\log_3(2m'-1)\rfloor.                        \tag{3}
$$
Here we used that $s-\lfloor\log_3(2s+1)\rfloor$ is nondecreasing.

Because $2n=4d+2$, simultaneous witnesses must satisfy the compatibility
$$
 3^{\min(H_+(m),H_-(m'))}\mid m+4m'-2.                         \tag{4}
$$
The same positive-side argument applies at any scale $e\ge h_0$, with exponent $ej$ in (1), hence still with the weaker bound (2). We will use this to exclude an extra competitor when exhibiting a root at scale 2.

## 2. Classification up to remote congruences

Let the first remote event mean a positive-end witness with $m\ge67$, at a scale $e\ge h_0$. Let the second mean a negative-end witness with $m'>100$ (at scale $1$). Both are necessary-type congruences only, not assertions that there is an associated root. Apart from these events, the exact compatibility checker rules out all pairs with $19\le m\le61$ and $4\le m'\le100$ in the respective residue classes; it tests divisibility (4) for every such pair. Thus a rootless exponent outside the remote sets has a positive witness at $m=7$ or $13$.

**Case $m=7$.** Equation (2) gives $H_+(7)=4$, so $d\equiv5/4\bmod81$. Equation (3) gives $H_-(m')\ge3$, whence $m'\equiv19\bmod27$. If $m'\ne19$ this is a third remote event, $m'\ge46$ in that residue class. For $m'=19$, the required $v_3(d+19)\ge16$ gives $d\equiv-19\bmod3^{16}$. In particular $v_3(2n-7)=v_3(4d-5)=4$ and $h_0=1$. For the positive side at $e=1$, there is no competitor at $j\ge5$ except in the first remote event: by (1) a witness would have $m\equiv-74\bmod3^5$, whose least positive representative is $169$. The exact prefix through index 4, evaluated at $d=-19\bmod3^5$, has minimum residue $1+z+z^4$, with simple root $z=1$. It therefore lifts: this case is not rootless absent a remote event.

**Case $m=13$.** Here $h=v_3(2n-13)\ge7$, $h_0=1$, and the two possible unit subclasses for exact $h$ are $d\equiv(11+u3^h)/4\bmod3^{h+1}$ with $u=1,2$. If $7\le h\le9$, the exact prefix through $h$ has only $j=0,1$ at its minimum at scale $1$. At $h=10,u=2$ the prefix through $h$ gives the residue $1+2z+2z^7$, with simple root $z=-1$. In either case any further competitor at index $j>h$ would require $m\ne13$ with $m\equiv13\bmod3^h$ and hence $m\ge67$. Thus there is a simple Hensel lift absent the first remote event. This leaves $h=10,u=1$, both units for $11\le h\le16$, or $h\ge17$. For the exact $h=17$ classes, use the positive end at scale $e=2$: its prefix through 40 has precisely the residue $1+u' z^7$ for a unit $u'$, again with a simple unit root. An omitted competitor then needs $3^{2j}\mid2n-m$ at $j>40$, so as above $m\ne13$ and $m\equiv13\bmod3^{17}$, another first remote event. Therefore $h=17$ is excluded from the nonremote rootless cases.

All prefix claims here come from the exact rational adjacent ratios
$$
\frac{P_j}{P_{j-1}}=
 \frac{(n-j+1)^2(n-2j+2)(n-2j+1)}
      {j^2(2n-2j+2)(2n-2j+1)},\qquad
\frac{R_s}{R_{s-1}}=
 \frac{(d-s+1)^2(2d+2s+2c-1)}
      {s(d+s+c)(2s+2c-1)}
$$
where the second is written for either ray $n=2d+c$, $c=0,1$. The first ratio is valid for both too. The companion checks that all linear factors of these ratios have valuations smaller than the modulus precision used, so their valuations and unit parts are stable on the entire congruence. It then checks the minimum coefficients and their simple residue roots exactly.

## 3. Density upper bound for all $3$-adic exclusions

Among odd exponents any fixed congruence for $2^{t+1}$ or $2^{t-1}$ modulo $3^\ell$ has conditional density at most $3^{1-\ell}$: write $t=2k+1$ and use $\operatorname{ord}_{3^\ell}(4)=3^{\ell-1}$. To sum infinite families without assuming countable subadditivity of natural density, use the same [Yu theorem](https://doi.org/10.4064/aa-89-4-337-378), Theorem 1, as in the prior proofs. Any actual competing index $j$ or $s$ is $O(t)$, by the endpoint valuation bounds and the fact that its scaled valuation does not exceed the constant-reference one. Thus the $3$-adic unit constant $b$ in each high congruence $2^{t\pm1}-b$ has magnitude $O(t)$; the difference is nonzero for all sufficiently large exponents. Yu over $\mathbb Q$ at 3 gives $v_3(2^{t\pm1}-b)=O(\log^2(2t))$ uniformly. For the dependent rational bases (the other integer is a signed power of two), the same bound follows immediately by lifting the exponent after factoring out the smaller power of two. Equations (1) and (3) consequently bound the witness indices for $t\le T$ by $O(\log^2(2T))$ and the number of actual residue-class candidates by $O(\log^4(2T))$. The total finite counting error is $o(T)$.

Let $x=1/3$ and $L(a,d)=\sum_{r\ge0}6(a+dr)x^{a+dr}$. The three remote event densities are at most:
* first: $3^{-33}/(1-3^{-3})$, using $m=67,73,\ldots$ and $H_+(m)\ge(m+1)/2$;
* second: $L(103,3)$;
* third: $L(46,27)$.

The latter two follow from $3^{1-H_-(m')}\le 6m'3^{-m'}$. The nonremote old classes described above have total conditional density $1457/3^{16}$, and $h\ge18$ has density $3^{-17}$. Thus the desired conditional upper bound is
$$
 U=\frac{1457}{3^{16}}+3^{-17}+\frac{3^{-33}}{1-3^{-3}}
       +L(103,3)+L(46,27)
   <0.000033855 .
$$
Every term refers to odd-exponent density, not to a density of arbitrary integer rows. The method cannot certify a substantially larger odd irreducibility family by requiring absence of a $\mathbb Q_3$ root.

## 4. Additional classes and an exact large odd exponent

For $18\le h\le23$, $u=1,2$, take the odd classes
$$
 2^{t+1}\equiv 7+3^h u\pmod{3^{h+1}}.
$$
Equivalently $4d\equiv11+3^h u$. Exact prefix tests through index 40 at both ends show, for the plus-three ray, that at scales 1 through 4 every minimum residual polynomial is nonzero at both unit residues. All nonconstant valuations plus $4j$ are strictly positive, so scales $e>4$ are safe too. The same is true for the plus-two ray except $(h,u)=(22,1)$, which we omit from the joint assertion. The digit law already excludes unit roots. These checks are exact integer valuations and residual units on a single representative per congruence class, with precision stability of every factor as above.

For any omitted term at $j,s\ge41$, the same valuation-loss argument as in the [first odd-class theorem](franel-dyadic-odd-classes.md) applies. On either ray the constant loses at most one unit per Legendre layer, so a competitor uses an odd $m\le2j-1$ with $v_3(2n-m)\ge ej\ge j$. On either reciprocal ray the leading layer is at most two, hence if $Q=\lfloor\log_3(2s+1)\rfloor$ a competitor uses $m'\le s+1$ with $v_3(d+m')\ge es-Q$. Both requested valuations exceed the new precision $h+1\le24$. Setting $q=3^{h+1}$, the former forces $m\equiv11+2c+u3^h\bmod q$, with least positive representative above $3^h$. The latter forces $4m'+11+u3^h\equiv0\bmod q$, hence $s\ge(3^h-15)/4$. These are well beyond 100. Conditioned on each base class, counting via the order of 4 and the same Yu tail control gives failure rate for both rays at most
$$
2\cdot3^{24}\left(\sum_{j\ge100}j3^{-j}
             +\sum_{s\ge100}(s+1)(2s+1)3^{-s}\right)<10^{-30}.
$$
The multiplier 2 covers both rays and the bound uses $3^Q\le2s+1$. Both geometric inequalities and the residue stability are in the exact [checker](verify_franel_dyadic_odd_sharp.py).

Each of the new classes has conditional odd density $3^{-h}$. Thus their conditional odd scale is $C_{\rm new}=3^{-17}-3^{-23}$ and the joint scale is $C_{\rm new}-3^{-22}$. Divide by two and multiply by $1-10^{-30}$ for the claimed new lower-density additions. The lower bound for $3$-adic exclusions among odds is now at least $(1-10^{-30})(1457/3^{16}+C_{\rm new})$. Exact comparison shows it exceeds $99.999968\%$ of $U$. This is a near saturation of the possible odd exclusions at **this prime**, not a near saturation of the true irreducibility density.

In class $(h,u)=(20,1)$ the exponent $t=151298511$ is the least nonnegative class representative (modulo $6973568802$), with $d\equiv871696103\bmod3^{21}$. In either ray the least possible odd $m$ in a remote witness forces $j\ge6973568808>t+1$, and the reciprocal residue forces $s\ge9588657099>2(t+1)$. The endpoint valuation bounds exclude both outright. Thus both polynomials at this particular exponent have no $\mathbb Q_3$ root, without using a density exception. The exact $2$-adic Newton polygons in the [plus-two](franel-dyadic-plus-two-density.md) and [plus-three](franel-dyadic-plus-three.md) proofs leave at most one linear complementary factor; exclusion of rational roots therefore proves the asserted irreducibility.
