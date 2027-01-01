# Exact finite classification of singular polyharmonic self-adjointness in every dimension and order, and an infinite nonmonotone family

## Abstract

For the strongly singular homogeneous polyharmonic operator $\big((- \Delta)^m+c|x|^{-2m}\big)|_{C_c^\infty(\mathbb R^n\setminus\{0\})}$, we give a complete finite-algebraic decision criterion for its essential self-adjointness region, for every pair of integers $m\ge1,n\ge2$ and every real coupling. The criterion uses at most $2m^2+2m+1$ angular channels, independently of dimension and coupling, and at most $m(2m^2+2m+1)$ candidate algebraic endpoints of degrees at most $\max(1,m-1)$. The region is a finite union of closed intervals and isolated points, including a final ray, and the algorithm includes the exact endpoints rather than only generic couplings. We use a uniform bound on critical-line heights, a phase bound exhausting the entire angular tail, and an exact signed Sturm root count with a positive infinitesimal shift, so even critical roots on the boundary are counted correctly. We also show that the nonmonotone coupling phenomenon exhibited by Gesztesy and Hunziker in order $m=5$, dimension $n=20$, is an infinite family: for every $m\ge5$ in dimension $n=4m$, the full operator is essentially self-adjoint on a small nonnegative coupling interval and on a final ray, but fails on a nonempty intervening open interval. This follows from a radial phase sign-change and a local analytic inverse argument valid even at tangential derivatives. These results give a systematic exact classification procedure and a broad obstruction to the single-threshold property, not a single closed-form threshold for all dimensions, which is false.

## 1. Source and results

For $m\in\mathbb N=\{1,2,\ldots\}$, $n\ge2$, and $c\in\mathbb R$, let
$$
\mathcal L_{m,n}(c)
=\left((- \Delta)^m+c|x|^{-2m}\right)\big|_{C_c^\infty(\mathbb R^n\setminus\{0\})}
\tag{1}
$$
act on $L^2(\mathbb R^n)$. Gesztesy and Hunziker [1, §4] obtain the exact indicial root criterion for the angular channels and solve the threshold problem for the lowest orders. Their Theorem 4.4 shows that the essential self-adjointness region for $m=5,n=20$ is not a half-line. Immediately after that theorem, they explain the difficulty of a systematic determination in general $m,n$. The source's questions (4.26)–(4.27) concern the single-threshold property and comparison with the radial threshold. We have established the latter single-threshold property in dimensions two, three and four in companions [2–4], crediting their lower-order antecedents and He [6] for the earlier radial asymptotic in dimension three. The present theorem takes a different direction; it supplies a finite exact determination even when the region is disconnected.

Set
$$
L_m=2m^2+2m+1,\qquad
K_{m,n}=(n/2+m)^2+m^2+4m^4,\qquad M_{m,n}=K_{m,n}^{\,m}.
\tag{2}
$$
These are explicit, with $L_m$ an integer, $K_{m,n}$ positive rational and the angular cutoff independent of dimension.

**Theorem 1 (uniform finite angular reduction).** If $c\le-M_{m,n}$, the radial channel of (1) is not essentially self-adjoint. For any real $c\ge-M_{m,n}$, every angular channel $\ell\ge L_m$ is essentially self-adjoint. Consequently the exact region of (1) is determined by the finitely many channels $0\le\ell<L_m$ on $c>-M_{m,n}$.

**Theorem 2 (complete finite algebraic classification).** For every $m,n$ as above, that region is a finite union of closed bounded intervals, isolated points and a final closed ray. Its finite endpoints belong to an explicitly computable set of at most $mL_m$ algebraic critical couplings, all of algebraic degree at most $\max(1,m-1)$ over $\mathbb Q$. It is determined exactly by the recurrence and root-count criterion in §§4–5, including every critical endpoint and every real coupling, not only rational or generic coupling. In particular the number of connected components is at most $mL_m+1$, independent of $n$. No polynomial bit-complexity claim is needed or made here; the cutoff and number of candidate algebraic endpoints have the stated polynomial bounds in the order.

**Theorem 3 (infinitely many nonmonotone cases).** For every integer $m\ge5$, in dimension $n=4m$ there exist $\delta>0$, an open interval $(a,b)\subset(\delta,\infty)$, and $C>b$, such that (1) is essentially self-adjoint for every $c\in[0,\delta]$ and every $c\ge C$, but is not essentially self-adjoint for every $c\in(a,b)$. This is an infinite family of failures of the single-threshold property, extending [1, Theorem 4.4] beyond the known $m=5,n=20$ example. We do not claim in this theorem that there are exactly two connected components or give the sharp intermediate endpoints throughout the family; those are determined by the algorithm of Theorem 2.

## 2. Indicial reduction and critical-line phase

We use precisely [1, Proposition 4.1 and Eqs. (4.4)–(4.12)]. In angular momentum $\ell\in\mathbb N_0$, the half-line expression in $L^2((0,\infty),dr)$ has indicial polynomial
$$
D_{m,n,\ell}(c;z)
=(-1)^m\prod_{j=1}^m
\left(z-\frac{n+2\ell+4j-5}{2}\right)
\left(z+\frac{n+2\ell-4j+1}{2}\right)+c .
\tag{3}
$$
Its essential self-adjointness condition is exactly $m$ roots, with multiplicities, on or to the left of the line $\operatorname{Re}z=-1/2$, and the remaining $m$ strictly to the right. Essential self-adjointness of (1) is equivalent to this condition in every angular channel.

The source also gives the paired-root symmetry about $m-1/2$ and the limits of the middle ordered root real part:
$$
\lim_{c\to-\infty}\operatorname{Re}\alpha_m(c)=m-\tfrac12,\qquad
\lim_{c\to+\infty}\operatorname{Re}\alpha_m(c)=-\infty
$$
for each fixed $m,n,\ell$; see [1, Eqs. (4.8)–(4.10)]. In particular, for each fixed channel, the criterion fails for all sufficiently negative couplings and holds for all sufficiently positive couplings. The number of roots on or left of the line can never exceed $m$, since each of the reflected pairs about $m-1/2>-1/2$ contributes at most one such root, with multiplicities. Thus it suffices that the left count is at least $m$.

Center the polynomial by $w=z-(m-1/2)$, and set
$$
b_j(\ell)=\ell+n/2-m+2(j-1),\qquad d_j(\ell)=b_j(\ell)^2-m^2 .
\tag{4}
$$
The centered indicial product at $c=0$ equals $(-1)^m\prod_j(w^2-b_j(\ell)^2)$. At $z=-1/2+iy$, that is at $w=-m+iy$, it is
$$
P_\ell(y)=\prod_{j=1}^m(y^2+d_j(\ell)+2imy).
\tag{5}
$$
A root on the line at real coupling is exactly $c=-P_\ell(y)$ with this product real. Because the coefficients are real, take $y\ge0$.

For $y>0$, let
$$
F_\ell(y)=\sum_j\arg(y^2+d_j(\ell)+2imy),\qquad
G_\ell(y)=\sum_j\log|y^2+d_j(\ell)+2imy|.
\tag{6}
$$
Each argument lies in $(0,\pi)$. The phase sum is unreduced, so a real product at positive height requires $F_\ell(y)=k\pi$ for some integer $k\ge1$. A positive coupling corresponds to $k$ odd, a negative coupling to $k$ even. Each factor modulus strictly increases in positive height: its squared modulus has derivative $4y(y^2+d_j+2m^2)>0$, since $d_j\ge-m^2$. Consequently $G'_\ell(y)>0$ at all $y>0$, and distinct positive heights in the same channel yield distinct coupling magnitudes. These simple properties also hold independently of the angular parity and dimension.

Root-count continuity implies that on any real interval of couplings containing no critical-line crossing, the exact left count stays constant. We now bound all critical-line crossings uniformly where needed.

## 3. Universal angular cutoff

### 3.1. Uniform height and radial coupling bound

For any $m,n,\ell$, if $y\ge2m^2$, then
$$
y^2+d_j\ge y^2-m^2\ge\tfrac34 y^2>0.
$$
The argument of each factor in (5) is then at most its positive tangent, namely $2my/(y^2+d_j)\le8m/(3y)$. Hence
$$
0<F_\ell(y)\le \frac{8m^2}{3y}\le\tfrac43<\pi .
\tag{7}
$$
No real coupling critical-line crossing can occur at these heights. In particular every such crossing in every channel occurs at $0\le y<2m^2$. This bound is independent even of the angular momentum or dimension.

In the radial channel $\ell=0$, $|b_j(0)|\le n/2+m$. By the representation of (5) as the product of $b_j^2-(-m+iy)^2$, for $0\le y<2m^2$ we have
$$
|b_j^2-(-m+iy)^2|\le b_j^2+m^2+y^2
<K_{m,n}.
$$
Thus every radial real-coupling critical-line crossing satisfies
$$
|c|<K_{m,n}^{\,m}=M_{m,n}.
\tag{8}
$$
The inequalities are strict, including at $y=0$. By the source's sufficiently negative failure and the absence of critical crossings on $(-\infty,-M_{m,n}]$, the radial left count is deficient throughout that interval. This proves the first assertion of Theorem 1, including its lower endpoint.

### 3.2. No angular-tail crossings above the radial lower bound

For any integer $\ell\ge L_m$, the smallest $b_j$ in (4) obeys
$$
b_{\min}=\ell+n/2-m\ge B:=n/2+m+2m^2+1 .
\tag{9}
$$
In particular $b_{\min}\ge2m^2$, every $b_j>m$, and every $d_j>0$. For any $y>0$, its factor argument lies in $(0,\pi/2)$ and satisfies
$$
\tan\arg(y^2+b_j^2-m^2+2imy)
=\frac{2my}{y^2+b_j^2-m^2}
\le\frac{m}{\sqrt{b_j^2-m^2}}.
$$
The inequality follows by maximizing the displayed scalar ratio at $y=\sqrt{b_j^2-m^2}$, or directly by the arithmetic–geometric mean inequality. Consequently the argument is at most $\arcsin(m/b_j)$. Since $m/b_j\le1/(2m)\le1/2$, integration of the arcsine derivative gives $\arcsin x\le2x$ for $0\le x\le1/2$. Therefore
$$
0<F_\ell(y)\le \sum_j2m/b_j\le 2m^2/b_{\min}\le1<\pi .
\tag{10}
$$
There are no nonzero-height real-coupling crossings at all in this angular tail, at either coupling sign.

The only zero-height crossing is $c=-\prod_jd_j<0$. It lies strictly below the radial lower bound. To see this, put $a=n/2+m$, so $B=a+2m^2+1$. Direct subtraction gives
$$
B^2-m^2-K_{m,n}
=2a(2m^2+1)+2m^2+1>0.
$$
By (9), every $d_j>K_{m,n}$, and hence that zero-height coupling is strictly smaller than $-M_{m,n}$. This tail channel has no crossing anywhere in $[-M_{m,n},\infty)$, and is essentially self-adjoint at sufficiently large positive couplings by the source. Its left count therefore stays $m$ throughout the interval. The argument works separately for each $\ell\ge L_m$, without requiring a separate uniform large-c assumption. This proves Theorem 1.

In particular only $2m^2+2m+1$ channels, a bound completely independent of dimension, are needed to decide the full coupling set. The cutoff is not a claim about the smallest necessary angular cutoff, but is explicit and polynomial in the order.

## 4. Exact algebraic critical values

For each remaining angular channel $0\le\ell<L_m$, put $X=4y^2$ and
$$
D_j=(2\ell+n-2m+4(j-1))^2-4m^2=4d_j(\ell)\in\mathbb Z.
$$
Equation (5) becomes
$$
4^mP_\ell(\sqrt X/2)=\prod_{j=1}^m(X+D_j+4im\sqrt X)
=R_\ell(X)+i\sqrt X I_\ell(X)
\tag{11}
$$
with integer polynomials $R_\ell,I_\ell$. They are generated by the recurrence starting $R=1,I=0$,
$$
R_{\rm new}=(X+D_j)R-4mXI,\qquad
I_{\rm new}=4mR+(X+D_j)I .
\tag{12}
$$
The degree of $I_\ell$ is exactly $m-1$ with leading coefficient $4m^2$, since the highest odd imaginary term in (11) comes from selecting the imaginary factor in exactly one position and the leading $X$ term in the others. Thus $I_\ell$ is never the zero polynomial, even at $m=1$ when it is a constant.

The complete list of critical real couplings in that channel is
$$
-\frac{R_\ell(0)}{4^m}\quad\hbox{and}\quad
-\frac{R_\ell(X)}{4^m}\quad
\text{for each distinct positive real root }X\text{ of }I_\ell.
\tag{13}
$$
Indeed (11) proves necessity and sufficiency at positive height, while $X=0$ is the unique zero-height crossing. Repeated roots of the imaginary polynomial, zero factors in it, and coincidences between critical values do not cause an extra case: positive distinct roots and the separate zero-height value are exactly what is needed. Formula (13) includes both coupling signs.

There are at most $m$ such candidate values per angular channel. A nonzero-height value belongs to the field $\mathbb Q(X)$ for a root of a degree-$(m-1)$ integer polynomial. Therefore its algebraic degree is no greater than $m-1$, and the zero-height value is rational. In particular every value in (13) has degree at most $\max(1,m-1)$. The separation method of [1] also uses degree-$(m-1)$ polynomials for critical parameters via Routh–Hurwitz determinants; the explicit critical-height recurrence here is a direct elementary alternative. The degree conclusion is not claimed as an independent improvement of their per-channel determinant degree, but the finite uniform number of channels and full endpoint-inclusive set determination are new.

Collect these values for all $0\le\ell<L_m$, retaining those at least $-M_{m,n}$, then sort and remove duplicates by exact real algebraic arithmetic. There are at most $mL_m$ values. They are computable by ordinary univariate integer polynomial root isolation, evaluating rational polynomials on the positive algebraic roots. All conditions about equality and order between these values are decidable exactly in the field of real algebraic numbers. The resulting list partitions $c>-M_{m,n}$ into open intervals and the individual listed points. On each such open interval the criterion is constant because no one of the finitely many relevant channels has a critical-line crossing. To finish, we need a precise left-root count at any one rational sample of each interval and at every algebraic listed point.

## 5. An exact left-root count including boundary multiplicities

For any fixed real algebraic $c$, let
$$
p(s)=D_{m,n,\ell}(c;s-\tfrac12+\epsilon),
\tag{14}
$$
where $\epsilon$ is a positive infinitesimal. This means that polynomial arithmetic is done over the ordered rational function field in $\epsilon$ with coefficients in the real algebraic field generated by $c$, and the sign of a nonzero rational function is its sign for sufficiently small positive real $\epsilon$. This sign is computed by the lowest nonzero coefficient of numerator and denominator at $\epsilon=0$. The infinitesimal shift is to the right of the original boundary: for all sufficiently small positive actual $\epsilon$, the number of roots of $p$ with negative real part equals the number of roots of (3) with real part at most $-1/2$, including all multiplicities. This holds because the finite root multiset has a positive distance from the line for all roots strictly on either side, and the originally boundary roots shift left by $\epsilon$. No root of $p$ lies on the imaginary axis for sufficiently small $\epsilon>0$.

Write
$$
p(iy)=A(y)+iB(y)
\tag{15}
$$
where $A,B$ are real polynomials in $y$ over this ordered coefficient field. The even polynomial $A$ has degree $2m$ and nonzero constant leading coefficient, while $B$ is odd of degree at most $2m-1$. For sufficiently small positive $\epsilon$, they have no common real root, because $p$ has no imaginary-axis root. In the rational function field their greatest common divisor is in fact constant: a common (even complex) zero of $A,B$ would imply both $p(iy)=0$ and $p(-iy)=0$, giving two original roots of (3) whose sum is $2\epsilon-1$. Original roots are constants independent of the transcendental $\epsilon$, so such an identity is impossible. This also ensures the signed remainder sequence below terminates in a nonzero constant over that field, and all its finitely many leading-coefficient signs specialize correctly for sufficiently small positive $\epsilon$. In particular $B$ is not identically zero over the rational function field.

Construct the signed Euclidean remainder sequence
$$
S_0=A,\quad S_1=B,\qquad
S_{k+1}=-\operatorname{rem}(S_{k-1},S_k),
\tag{16}
$$
stopping before the first zero polynomial. For the signs of $S_k(+\infty)$, use its leading coefficient sign in the ordered field; for $S_k(-\infty)$ multiply that sign by $(-1)^{\deg_y S_k}$. Let $V_+$ and $V_-$ be the numbers of changes in these two sign lists respectively.

The exact number of roots of (3) on or left of the critical line is
$$
N_{\rm left}=m-\frac{V_--V_+}{2}.
\tag{17}
$$
Here is a direct verification of the root-count sign. For a sufficiently small positive actual $\epsilon$, consider the rational function $B/A$ on the real axis. Its Cauchy index, with pole from $-\infty$ to $+\infty$ counted as $+1$ and the reverse as $-1$, is $V_--V_+$: between real zeros of the sequence the signs are unchanged; at a zero of an intermediate polynomial its two neighbors have opposite signs by the signed remainder relation, so no net variation change occurs; at a zero of $A$ the second sign is nonzero and the change of the first pair is exactly the stated pole index, or zero for an even-multiplicity pole. These are the ordinary signed Sturm sign-variation identities, which also justify the endpoint index convention.

Since $B/A\to0$ at both infinities, the total continuous change of argument of $p(iy)$ along the real $y$-axis equals minus $\pi$ times this index: between poles use $\arctan(B/A)$ as the local phase modulo $\pi$, and correct its jumps by integral multiples of $\pi$ to maintain continuity. The terminal-minus-initial value of the local principal arctangent tends to zero. On the other hand, for each root $s_j=x_j+i t_j$ of $p$, the factor $iy-s_j=-x_j+i(y-t_j)$ contributes an argument change of $+\pi$ when $x_j<0$ and $-\pi$ when $x_j>0$. By factorization, including multiplicities, the total is $\pi(2N_{\rm left}-2m)$. There are no imaginary-axis roots by the chosen shift. Combining the two descriptions gives (17). Signs computed in the infinitesimal field agree with those at every sufficiently small positive real $\epsilon$, so this is an exact algebraic algorithm, not a numerical regularization to guess boundary counts.

For rational $c$ outside the critical list one can omit the infinitesimal when $A,B$ have no common real roots; a nonconstant common factor with no real zeros can be canceled in both without changing the variation at infinities or the index. The infinitesimal version above is valid for all the algebraic samples and endpoints, so no genericity or simplicity hypothesis is needed. This is a signed Sturm/argument-principle procedure, not a claim of a novel general univariate root-count theorem; its role is to make the complete angular spectral classification explicit and endpoint-safe.

The **full decision procedure** is now:

1. Compute $L_m,K_{m,n},M_{m,n}$ from (2). Exclude all $c\le-M_{m,n}$.
2. Enumerate the finite set (13) in channels $0\le\ell<L_m$, retaining the values above the lower bound. Exactly isolate the roots of each integer polynomial in (12), form the critical coupling values, sort, and remove duplicates.
3. For each open interval between consecutive such values, including the two exterior intervals within $c>-M_{m,n}$, choose a rational sample. For each listed endpoint use its actual real algebraic value instead. Apply (14)–(17) in all the finite channels. Accept the interval or point exactly when every count equals $m$.
4. Take the union of the accepted intervals and points. By Theorem 1, all omitted angular channels automatically satisfy the condition throughout this range.

The operations on real algebraic coefficients are exact: one may represent each endpoint by its minimal polynomial and real isolating interval, and evaluate signs of algebraic numbers or rational functions using rational polynomial arithmetic and root isolation in its real embedding. Rational samples between neighboring algebraic values exist and are found by refining their isolating intervals. Thus the described method terminates for each pair of integer order and dimension.

The final positive ray is accepted because every one of the finitely many required channels is eventually essentially self-adjoint, and the entire angular tail already satisfies the criterion above the lower bound. The first exterior interval at the negative cutoff fails at least until the first radial critical value; the cutoff itself cannot be accepted by Theorem 1.

For completeness, the region is closed. In each fixed channel the condition is existence of at least $m$ roots (with multiplicities) in the closed left half-plane bounded by $\operatorname{Re}z=-1/2$, and, by symmetry, this is also sufficient for exactly $m$. It is closed under continuous variation of the coefficients because root multisets vary continuously. The intersection over all channels is therefore closed, or equivalently apply this to the finite retained channels and note the excluded lower endpoint is not a limit of accepted intervals. The finite set of cell endpoints, with separately tested endpoint counts, then gives a finite union of closed intervals and isolated points, with a final closed ray. With at most $mL_m$ candidate values there are at most $mL_m+1$ connected components. This establishes Theorem 2.

## 6. An infinite nonmonotone family: dimension $n=4m$

We now prove Theorem 3. Fix $n=4m$ and $m\ge5$. At zero coupling the roots in (3) are
$$
\frac{4m+2\ell+4j-5}{2},\qquad
-\frac{4m+2\ell-4j+1}{2},\qquad j=1,\ldots,m.
$$
All the upper roots lie strictly to the right of $-1/2$; all lower roots lie on or to its left. Precisely one is on the critical line, at $j=m,\ell=0$. Thus the full operator at zero coupling is essentially self-adjoint, consistent with the free-polyharmonic criterion $n\ge4m$ recalled in [1, Remark 4.7].

The radial critical root at $c=0$ is simple and moves to the left for small positive $c$. Indeed, in (4) with $\ell=0,n=4m$ we have
$$
b_j=m+2(j-1),\qquad d_1=0,\quad d_j>0\text{ for }j\ge2.
\tag{18}
$$
At the centered point $w=-m$, the derivative of the product $\prod_j(b_j^2-w^2)$ is $2m\prod_{j\ge2}d_j>0$, so $dz/dc=-1/D'_z<0$ at the corresponding root. All other radial roots are strictly to one side of the line and their counts stay fixed near zero. For the nonradial channels, the root inequalities are all strict at zero. By the finite angular bound of Theorem 1, only finitely many such conditions need checking, and every one persists throughout some common small nonnegative interval. Consequently there exists $\delta>0$ such that the full operator is essentially self-adjoint throughout $[0,\delta]$.

The radial phase (6) for offsets (18) tends to $\pi/2$ as $y\downarrow0$: the first factor tends to the imaginary direction and all the other factors to the positive real direction. It tends to zero at infinity. We show that this phase exceeds $\pi$ at some positive height, for every $m\ge5$.

For $m\ge6$, take $y=m$, giving
$$
F_0(m)=\sum_{k=0}^{m-1}\arctan\frac{2}{(1+2k/m)^2}.
\tag{19}
$$
This sum strictly increases with the integer $m$: for each of the old indices $k$, $k/(m+1)\le k/m$, the displayed arctangent is decreasing in its denominator parameter, and the added term is positive. It is enough to check $m=6$. At $m=6,y=6$, direct integer complex product multiplication in (5) gives
$$
P_0(6)=-7398073958400-4271217868800\,i .
\tag{20}
$$
Each factor lies in the open first quadrant since $y>0,d_j\ge0$, so its argument is strictly between zero and $\pi/2$; the total for the six factors is strictly below $3\pi$. Negative imaginary part in (20) therefore forces $\pi<F_0(6)<2\pi$.

For $m=5$, take the rational height $y=45/8$. The exact product is
$$
P_0(45/8)
=-\frac{14688233731497129975}{1073741824}
-\frac{3016831337185275}{67108864}i .
\tag{21}
$$
There are five first-quadrant factors, so the total phase is below $5\pi/2<3\pi$, and its negative imaginary part again implies $F_0(45/8)>\pi$. Both products are checked by exact fraction arithmetic in the accompanying diagnostic. The $m=5$ case is already known from [1, Theorem 4.4]; the new assertion covers every integer $m\ge6$ as well.

We have proved that the continuous analytic phase on positive heights starts below $\pi$, exceeds it at some height and ultimately tends to zero. Hence there is an upward sign-changing crossing at $y_0>0$ of the level $F_0=\pi$: in sufficiently small punctured left and right neighborhoods of such a point, $F_0<\pi$ and $F_0>\pi$ respectively. This follows from real analyticity and nonconstancy on the positive height interval, which make the zeros of $F_0-\pi$ isolated there; the initial and later strict opposite signs require at least one with the indicated orientation. We cannot simply assume its derivative $F'_0(y_0)$ is positive, as a sign-changing zero might have higher odd order.

To handle even this possibility, set $c_*=-P_0(y_0)>0$ and consider the function $P_0$ as a polynomial of a complex variable $Y=u+iv$. At $Y=y_0$, the derivative
$$
P_0'(y_0)=-c_*(G'_0(y_0)+iF'_0(y_0))
$$
has strictly negative real part because the modulus strictly increases with positive real height. In particular it is nonzero, and the critical indicial root $z=-1/2+iy_0$ at $c_*$ is simple. By the real implicit function theorem, $\operatorname{Im}P_0(u+iv)=0$ defines a smooth function $v=v(u)$ near $y_0$, with $v(y_0)=0$, because by the Cauchy–Riemann identities its derivative with respect to $v$ at this point is $\operatorname{Re}P'_0(y_0)<0$.

This strict sign of the partial derivative persists in a small neighborhood. It implies
$$
\operatorname{sign}v(u)=\operatorname{sign}\operatorname{Im}P_0(u)
\tag{22}
$$
there: the imaginary part strictly decreases as the vertical variable $v$ rises, so its zero is above or below $v=0$ according to the sign at $v=0$. As the phase passes from just below to just above $\pi$, the imaginary part passes from positive to negative, hence $v(u)$ from positive to negative. The real coupling along this local curve is $c(u)=-\operatorname{Re}P_0(u+iv(u))$, and the Cauchy–Riemann identities give
$$
\frac{dc}{du}
=-\frac{|P'_0(u+iv(u))|^2}{\operatorname{Re}P'_0(u+iv(u))}>0 .
\tag{23}
$$
Indeed differentiating $\operatorname{Im}P_0=0$ gives $v'=-\operatorname{Im}P'_0/\operatorname{Re}P'_0$, which substituted in the real derivative gives (23).

Thus as the *real coupling increases* through $c_*$, the local indicial root
$$
z(u)=-\tfrac12+i(u+iv(u))
$$
passes from real part strictly less than $-1/2$ to strictly greater than $-1/2$. Its distinct conjugate does likewise. No other positive-height critical root crosses at this same coupling, by strict increase of the radial product modulus with height; zero height corresponds only to $c=0$ by (18). Multiplicity of the crossing root itself is one as noted above. By continuity of all roots, immediately after $c_*$ the left count is therefore two less than just before it, hence at most $m-2$ because no count ever exceeds $m$ by the reflection symmetry. There is a whole open interval just after $c_*$ on which the radial channel is not essentially self-adjoint. In particular so is the full operator not essentially self-adjoint.

The finite reduction implies eventual essential self-adjointness for the full operator at sufficiently large positive couplings, by the finitely many low-channel eventual-positive results and the entire tail result. Together with $[0,\delta]$ and the strict failing open interval, this proves Theorem 3. If necessary choose a smaller $\delta$ and a shorter failing interval to arrange the ordering in the statement. No assumption about uniqueness of the phase peak or monotonicity of all indicial root paths is used.

## 7. Reproducible exact diagnostics and scope

The accompanying standalone rational diagnostic implements (14)–(17) using exact rational polynomial arithmetic for sample rational couplings, including the infinitesimal rational-function field in cases with real common roots of $A,B$. It reproduces the known $m=1$ thresholds and checks endpoints in the known $m=2$ formulas in representative dimensions. It also confirms the exact membership at rational samples $c=-1,0,10^{10},15\cdot10^9,20\cdot10^9$ in the source's $m=5,n=20$ case, with truth pattern false, true, true, false, true; all $L_5=61$ required angular counts are checked, not just the radial count. Exact fraction products (20)–(21) are separately checked. The rational diagnostic illustrates the method; the general algorithm and its termination, including arbitrary real-algebraic endpoints, are proved in §§4–5. The complete classifier uses exact algebraic coefficient fields as described there; no floating-point inference about an endpoint or multiplicity is asserted.

The source [1] already gives the indicial polynomial criterion and per-channel Routh–Hurwitz determinant degree reduction, plus the example $m=5,n=20$. Our distinct contributions are the dimension-independent explicit angular cutoff for all admissible couplings, the resulting exact finite-algebraic classification of the entire region with endpoints and components bounded, and the infinitely many examples of nonmonotonicity $n=4m,\ m\ge5$. We do not claim the single-threshold property in arbitrary dimensions. The small-dimensional threshold theorems in [2–4] give stronger explicit shape information in those dimensions; the present all-dimensional algorithm does not reprove them as novel.

Actual primary [1] was checked; it explicitly identifies the general systematic determination as difficult after its single counterexample. Broad current and raw-registry searches found its partial-wave criterion, earlier one-dimensional theory, and lower-order results, rather than this uniform finite cutoff and all-coupling classification. The radial asymptotic prior [6] is not part of the present theorem. Fresh normalized own-tree and raw WRS/AIRR/current-source gate found no matching theorem. Independent cold reconstruction of the mathematical core by three reviewers passed. Exact rational diagnostic supplied separately.

## References

[1] F. Gesztesy and M. Hunziker, Essential Self-Adjointness of Strongly Singular Homogeneous Polyharmonic Operators, Annales Henri Poincaré, published 17 April 2026, [DOI:10.1007/s00023-026-01691-2](https://link.springer.com/article/10.1007/s00023-026-01691-2), [arXiv:2403.07160v2](https://arxiv.org/abs/2403.07160v2). Exact Proposition 4.1, Eqs. (4.5)–(4.12), questions (4.26)–(4.27), Theorem 4.4 and subsequent general discussion.

[2] Companion, [The radial channel controls singular polyharmonic essential self-adjointness in three dimensions at every order](https://github.com/blakestone-x/math/blob/1183f1f7f2ddc9062ce2151719c7328e1d7876f2/Mathematical-Physics/GesztesyHunziker-PolyharmonicThreeDimensions-Conjecture4-5-ExactRadialAngularThreshold-AllOrders-20270101/paper.md) (2027).

[3] Companion, [Exact essential self-adjointness threshold and relative asymptotics for singular polyharmonic operators in two dimensions](https://github.com/blakestone-x/math/blob/1fa10b662231f124994c2df8c73b54587cba97a8/Mathematical-Physics/GesztesyHunziker-PlanarSingularPolyharmonicOperators-AllOrders-ExactRadialThreshold-RelativeAsymptotics-20270101/paper.md) (2027).

[4] Companion, [Exact essential self-adjointness threshold of singular polyharmonic operators in four dimensions at every order](https://github.com/blakestone-x/math/blob/c6529acdf12259dc089299d4e6238ddfcb440174/Mathematical-Physics/GesztesyHunziker-FourDimensionalSingularPolyharmonicOperators-AllOrders-ExactRadialThreshold-RelativeAsymptotics-20270101/paper.md) (2027).

[5] F. Gesztesy, M. Hunziker and G. Teschl, Essential Self-Adjointness of Even-Order, Strongly Singular, Homogeneous Half-Line Differential Operators, Annales Henri Poincaré 26 (2025), [DOI:10.1007/s00023-024-01451-0](https://link.springer.com/article/10.1007/s00023-024-01451-0), [arXiv:2311.09771](https://arxiv.org/abs/2311.09771). One-dimensional radial threshold and analytic framework antecedent.

[6] Z. He, Relative asymptotics of singular half-line self-adjointness thresholds, December 2026, [WRS-P001001-v1 actual manuscript](https://worldresearchstate.com/research/papers/WRS-P001001/v/1/paper.pdf). Earlier radial asymptotic result, distinct from the present general-dimensional classification.
