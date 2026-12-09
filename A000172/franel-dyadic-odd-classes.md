# A positive-density odd-exponent subfamily on the two Franel rays

Let $f_n(X)=\sum_{j=0}^{\lfloor n/2\rfloor}\binom nj^2\binom{2n-2j}{n}X^j$ be Sun's polynomial. Previous [published density arguments](https://github.com/blakestone-x/math/blob/1005fd9c291e85b17092db8a618f369169aace40/A000172/franel-dyadic-plus-three.md) use only even $t$ for the ray $n=2^t+3$ and for simultaneous irreducibility of $f_{2^t+2}$ and $f_{2^t+3}$. This note certifies a positive-density set of **odd** $t$ for each result, using explicitly named residue classes.

The additional lower densities **among all positive exponents** contributed by the odd classes are at least
$$
 (1-10^{-30})\frac{1457}{2\cdot3^{16}}
 \quad\hbox{on the plus-three ray, and}\quad
 (1-10^{-30})\frac{727}{2\cdot3^{16}}
 \quad\hbox{for both rays simultaneously}.
$$
The resulting total lower densities, combining with the published even-class results, exceed $0.4615467$ and $0.3831904$, respectively. In addition, the odd exponent $t=54339$ is individually certified for the plus-three ray, and $t=14973$ is individually certified for **both** rays. Neither entire ray is claimed.

## 1. Specified classes and exact local prefixes

Write $d=2^{t-1}+1$ and $n=2d+c$, with $c=1$ for $2^t+3$ and $c=0$ for $2^t+2$. In each class impose $t$ odd and
$$
 2^{t+1}\equiv7+u3^h\pmod{3^{h+1}}.
 \tag{1}
$$
The plus-three classes are $(h,u)=(10,1)$ and all $11\le h\le16$, $u=1,2$. The joint classes are all $11\le h\le15$, $u=1,2$, together with $(16,2)$. Put $L=h+1$ and $q=3^L$. Equation (1) fixes $4d\equiv11+u3^h\pmod q$; in particular $d\equiv23\pmod{81}$. For $k=(t+1)/2$, the residue (1) fixes exactly one class modulo $3^h$, since 4 generates the subgroup of units congruent to 1 modulo 3 (its order modulo $3^{h+1}$ is $3^h$, by lifting the exponent). Thus each class of $t$ has density $1/(2\cdot3^h)$ among all exponents. The classes listed are disjoint: the nonzero unit $u\bmod3$ certifies the *exact* value $h=v_3(2^{t+1}-7)$.

Write $a_j=[X^j]f_n$ and normalize both ends by $P_j=a_j/a_0$ and $R_s=a_{d-s}/a_d$. The recurrence ratios are
$$
\begin{split}
 \frac{P_j}{P_{j-1}}
 &=\frac{(n-j+1)^2(n-2j+2)(n-2j+1)}
         {j^2(2n-2j+2)(2n-2j+1)},\\
 \frac{R_s}{R_{s-1}}
 &=\frac{(d-s+1)^2(2d+2s+2c-1)}
         {s(d+s+c)(2s+2c-1)} .
\end{split}                                                     \tag{2}
$$
Both follow by dividing the binomial formula at consecutive indices. In the second ratio, for $c=1$ use the adjacent coefficients of $\binom{2d+2+2s}{2d+1}$, and for $c=0$ use $\binom{2d+2s}{2d}$.

Our [exact local checker](verify_franel_dyadic_odd_classes.py) computes (2) to index 24 on each side using the positive representative $d_0=(11+u3^h)4^{-1}\bmod q$. Every factor used has $3$-valuation less than $L$. This is verified individually, for both numerator and denominator. In consequence the individual factor valuations and unit parts modulo 3 are the same for every actual $d$ in the residue class: replacing $d_0$ by $d$ changes the factor by a multiple of $q$, even when the factor is already divisible by a proper power of 3. Consequently both prefix tables hold exactly in the entire class, for all actual $d\ge24$.

For a positive integer slope parameter $e$ and either normalized end polynomial, the local test is at $Z=3^e z$ with $z$ a $3$-adic unit. Let $\mu=\min_j(v_3(P_j)+ej)$ for the positive-valuation end, or use $R_j$ for the negative-valuation end. Reducing the normalized sum after division by $3^\mu$ retains precisely the minimum terms, with their unit parts. The checker verifies that the resulting prefix polynomial is nonzero at each of $z=1,-1$ in $\mathbb F_3$ for $e=1,2,3$. It also verifies strict positivity of every nonconstant valuation plus $3j$, so all $e>3$ follow immediately. For clarity, the important near ties are:

* On the plus-three ray the negative-valuation end at $e=1$ has residue $1+z+2z^4=z$ on $\mathbb F_3^\times$. At the positive end, in class $(10,1)$, the residue at $e=1$ is $1+2z+z^7=1$. For $11\le h\le16$, its unique minimum at $e=1$ is $j=7$, of valuation $10-h$. At $e\ge2$ the constant term is the unique prefix minimum.
* On the joint classes the plus-two negative end at $e=1$ has residue $1+z+2z^2+z^5=2z$ on $\mathbb F_3^\times$. Its positive end has a unique negative minimum at index 6 when $e=1$. In the sole included $h=16$ class, the positive end at $e=2$ has residue $1+z^6=2$ on the units; at smaller $h$ and $e=2$ the constant term is the unique minimum.

A unit root of the original polynomial cannot intervene: the [odd-prime digit law](digits.tex) reduces every $f_n$ at 3 to a nonzero monomial, since the three digit polynomials reduce to $1,2,X$.

## 2. Why all other witnesses must occur very far out

It suffices that every omitted term at either end has valuation plus $ej$ strictly greater than zero, even where an already certified prefix has negative minimum. Suppose otherwise, at an omitted index $j\ge25$ (positive-valuation end) or $s\ge25$ (negative-valuation end), with some integer $e\ge1$.

For the positive end, the following Legendre-floor comparison works for either parity of $n$. At scale $3^\ell$, a decrement from the valuation layer of $a_0$ to that of $a_j$ is at most one, and a decrement requires that $3^\ell\mid2n-m$ for some odd $1\le m\le2j-1$. In detail, write $r=n\bmod3^\ell,\ b=j\bmod3^\ell$. The new layer is
$$
 2{\bf1}_{b>r}+\left\lfloor\frac{2r-2b}{3^\ell}\right\rfloor
 -\left\lfloor\frac{r-2b}{3^\ell}\right\rfloor,
$$
while the old one is $\lfloor2r/3^\ell\rfloor$. A decrement requires $2r\ge3^\ell$, $2b\le r$ and $2r-2b<3^\ell$, giving $m=2r-3^\ell$. Put $Q=\lfloor\log_3(2j+1)\rfloor$. The scales through $Q$ supply at most $Q$ decrements and $ej>Q$. At all higher scales the same $m$ is forced by nesting and by their moduli exceeding $2j-1$. Thus $v_3(P_j)+ej\le0$ implies
$$
 3^{ej}\mid2n-m,\qquad 1\le m\le2j-1,\quad m\text{ odd}.          \tag{3}
$$
Here $ej\ge j\ge25>L$, so (1) gives $m\equiv11+2c+u3^h\bmod q$. That residue has least positive representative greater than $3^h$. In particular any such witness requires $j\ge100$.

For the negative end, at every scale the old leading coefficient contributes at most two. This is immediate for $c=0$, where $a_d=\binom{2d}d^2$. For $c=1$, $a_d=(2d+2)\binom{2d+1}d^2$; at a scale that divides $d+1$ the binomial carry vanishes, so the two possible contributions cannot add. Put $Q=\lfloor\log_3(2s+1)\rfloor$. The low scales contribute at most $2Q$ to the drop, and $es>2Q$ for $s\ge25$. At higher scales the only denominator factor in the product of (2) that can be divisible is a unique $d+m$ with $1\le m\le s+1$; the denominators involving only $j$ or $2j+2c-1$ are too small. Nesting again forces the same $m$ throughout. Thus
$$
 v_3(R_s)+es\le0\ \Longrightarrow\ 
 3^{es-Q}\mid d+m\quad\hbox{for some }1\le m\le s+1.              \tag{4}
$$
For $s\ge25$, $s-\lfloor\log_3(2s+1)\rfloor\ge22>L$, so (1) gives
$4m+11+u3^h\equiv0\bmod q$. This positive left-hand side is at least $q$, and hence $s\ge(3^h-15)/4>100$.

## 3. Conditional tail density and explicit exponents

Condition on any one of the classes (1). For a congruence (3) with a fixed $j,m$, or (4) with a fixed $s,m$, there is at most one allowed residue for $k$ modulo $3^{v-1}$ where $v=ej$ or $es-Q$ is the required valuation: write $2n-m=2^{t+1}+2c+4-m$ or $d+m=2^{t-1}+1+m$, and use the order of 4. If it meets the base class modulo $3^h$, its conditional density is at most $3^{L-v}$. We may use the weakest $e=1$ congruence and need not separately count roots of different valuations.

The infinite union is estimated with controlled counting error, not by an unqualified countable upper-density bound. The original minimum requirement gives $j\le v_3(a_0)$ or $s\le v_3(a_d)$, both $O(t)$ by the factorial-layer bounds; thus the constants in $2^{t\pm1}-b$ in (3) and (4) are $O(t)$, nonzero $3$-adic units, and the differences are nonzero for sufficiently large $t$. [Yu’s bound for multiplicative forms](https://doi.org/10.4064/aa-89-4-337-378), Theorem 1 with bases $2,b$ in $\mathbb Q$ at 3 and exponents $t\pm1,-1$, gives $v_3(2^{t\pm1}-b)=O(\log^2(2t))$, uniformly in such constants: at fixed degree and prime the height of the second base and the logarithm of the exponent bound are both \(O(\log(2t))\). If the two rational bases are multiplicatively dependent, then the integer second base is \(\pm 2^k\), and the same bound (indeed \(O(\log(2t))\)) follows directly by factoring out the smaller power of 2 and using lifting the exponent at 3. This implies only $O(\log^2(2T))$ possible witness indices and $O(\log^4(2T))$ index-and-$m$ pairs for $t\le T$. Counting these residue classes in an interval and dividing by the count of the fixed base class leaves an $o(1)$ error in conditional density.

For an upper bound on the entire conditional failure rate, we may start both tails at 100 and allow at most $j$ possible odd $m$ in (3), or $s+1$ possibilities in (4). Since $3^Q\le2s+1$ and $L\le17$, the joint failure of any of the four possible end tests (both ends, both rays) has conditional upper density at most
$$
 B=2\cdot3^{17}
 \left(\sum_{j\ge100}j\,3^{-j}
       +\sum_{s\ge100}(s+1)(2s+1)3^{-s}\right)<10^{-30}.
$$
The [checker](verify_franel_dyadic_odd_classes.py) obtains this last inequality by exact rational geometric moments. The same estimate applies when only the plus-three ray is required. Thus the claimed conditional success lower bounds follow. The total scale factors of the two finite lists (1) are respectively $1457/(2\cdot3^{16})$ and $727/(2\cdot3^{16})$. Combining with the even-class bounds $13817209/29937843$ and $68829863/179627058$ from the previous theorem is valid by disjoint parity.

For the explicit plus-three case $t=54339$, the class $(10,1)$ has $d\equiv14765\bmod 177147$. An omitted (3) witness has odd $m\equiv59062\bmod 177147$, so $j\ge118105$. In (4), $m\equiv-14765\bmod 177147$ requires $s\ge162381$. But $v_3(a_0)\le t+1$ and $v_3(a_d)\le2(t+1)$, excluding both witnesses. For the joint case $t=14973$ in class $(12,2)$, the general bounds from Section 2 already force $j\ge(3^{12}+1)/2$ and $s\ge(3^{12}-15)/4$, again exceeding the same endpoints on both rays. The checker computes the class residues by successive lifting of the equation for $4^k$, and verifies these integer comparisons.

Finally, absence of a $\mathbb Q_3$ root excludes any rational linear factor. The exact translated $2$-adic polygons in the [plus-two](https://github.com/blakestone-x/math/blob/403bc8f52d59e109fe4f2253490e0fa8fb961672/A000172/franel-dyadic-plus-two-density.md) and [plus-three](https://github.com/blakestone-x/math/blob/1005fd9c291e85b17092db8a618f369169aace40/A000172/franel-dyadic-plus-three.md) proofs force a factor of degree at least $2^{t-1}$ for every $t\ge7$, leaving room for at most one linear factor. This promotes the local exclusions, including the individual examples, to irreducibility. The density statements do not assert that every sufficiently large member of these progressions is irreducible.
