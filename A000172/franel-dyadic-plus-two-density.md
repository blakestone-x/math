# A 3-adic density theorem for Sun’s Franel polynomials two past a power of two

Let
$$
f_n(X)=\sum_{j=0}^{\lfloor n/2\rfloor}\binom nj^2\binom{2n-2j}{n}X^j.
$$
**Theorem.** The set of positive integers $t$ for which $f_{2^t+2}$ is irreducible over $\mathbb Q$ has lower natural density at least
$$
\frac{33100598509789}{51467552979921}>0.6431.
$$
This is density in the exponent $t$, not density in $n$. The proof gives explicit finite congruence tests that certify individual exponents. It does not exclude rational roots at all exponents or give a reducible instance.

The ingredients are the repo’s [constant-term Frobenius](dyadic.tex) and [odd-prime digit law](digits.tex), elementary end-of-row $3$-adic valuation comparisons (including a mod 9 residual test), and [Yu’s multiplicative-form bound](https://doi.org/10.4064/aa-89-4-337-378) only to control the error in counting an infinite union of congruence classes.

## 1. Exact dyadic reduction to a rational root

Take $N=2^t$, $M=N/2$ and $t\ge7$. The translated polynomial $f_N(1+X)$ has $2$-adic polygon the straight edge from $(0,1)$ to $(M,2)$. Indeed,
$$
a_j=\binom{N}{2j}\binom{2j}{j}\binom{2N-2j}{N-j}
$$
gives $v_2(a_0)=1$, $v_2(a_j)\ge2$ for all $j>0$, and $v_2(a_M)=2$: the central-binomial valuation is the number of binary ones, and both central binomials for $j>0$ have positive index. Translation preserves the bounds, and therefore gives the asserted edge.

For the offset 2, put $A=z+z^{-1}$ and $P(X,z,w)=A^2+A(w+Xw^{-1})$. The defining polynomial is $\operatorname{CT}_{z,w}P^n$, by selecting $j$ copies of each $w$ term. Set $Q=P(1+X,z,w)$. Frobenius modulo 2, then $t-3$ further squarings, give
$$
 Q^N\equiv Q(X^8,z^8,w^8)^{N/8}\pmod{2^{t-2}}.
$$
Only the constant Laurent term of the additional $Q^2$ can contribute when taking constant terms, since it has Laurent exponents bounded by 4. Consequently
$$
 f_{N+2}(1+X)\equiv f_2(1+X)f_N(1+X)\pmod{2^{t-2}},\qquad
 f_2(1+X)=10+4X.
$$
The product polygon has vertices $(0,2),(M,3),(M+1,4)$ by the Newton polygon product rule. Since $t-2\ge5$, the congruence preserves all heights at most 4 and hence this exact polygon. The edge of slope $1/M$ has total width $M$; any factor using it has width a positive multiple of $M$. Thus one irreducible factor has degree at least $M$, and $f_{N+2}$ is irreducible as soon as it has no rational root. This exact fixed-offset conclusion does not use a prime-gap bound.

## 2. The $3$-adic end tests

Write $n=2^t+2=2d$, $a_j=[X^j]f_n(X)$, and $v=v_3$. The odd-prime digit law gives
$$
 f_n(X)\equiv 2^{\#\{1\text{ digits of }n\}}X^{\sum_{d_i=2}3^i}\pmod3,
 \qquad n=\sum_i d_i3^i,
$$
because $f_0,f_1,f_2$ reduce to $1,2,X$. Thus $f_n$ has no $3$-adic unit root; zero itself is not a root. In the three exponent classes used below, the remaining alternatives are handled as follows.

**Positive valuation.** If a root has valuation $e\ge1$, there is $j\ge1$ with
$$
v(a_j)-v(a_0)\le-ej.                                          \tag{1}
$$
Otherwise the constant term is the unique term of minimum valuation in the root evaluation. We only need $j\le v(a_0)\le\lfloor\log_3(2n)\rfloor$, because $v(a_j)\ge0$.

Here $n\bmod3$ is 0 or 1, so the $q=3$ layer contributes zero to $v(a_0)$. At any $q=3^h$, put $r=n\bmod q$, $s=j\bmod q$. The Legendre-floor contribution to $v(a_j)$ is
$$
2\mathbf 1_{s>r}+\left\lfloor\frac{2(r-s)}q\right\rfloor
                      -\left\lfloor\frac{r-2s}q\right\rfloor .
$$
The last difference, a binomial contribution, is nonnegative. Thus the layer can fall from the constant coefficient’s value only when the latter was 1 and the new layer is 0. This forces $s\le r$, $2s\le r$, and $2(r-s)<q$, so
$$
q\mid 2n-m,\qquad m=2r-q\quad\text{odd},\quad 1\le m\le2j-1.
$$
In particular the residue of $m$ modulo 3 is that of $2n$. This excludes $j=1$ in the three classes (where $2n\bmod3=0$ or 2). For $j\ge2$ let $Q=\lfloor\log_3(2j)\rfloor$. At most $Q-1$ layers with $h\le Q$ can fall. Since $ej>Q-1$, there is a falling layer above $Q$, and every falling layer there has the same $m$: their powers are nested and exceed $2j$, which is greater than the difference between any two possible $m$. To supply the $ej$ decreases in (1), the largest such $h$ must be at least $ej+1$. Therefore a necessary condition is
$$
 \boxed{\,3^{j+1}\mid 2n-m\text{ for some odd }m\in[1,2j-1].\,}   \tag{2}
$$

**Negative valuation.** Use the reciprocal polynomial $\sum_{s=0}^d R_s Z^s$, $R_s=a_{d-s}/a_d$. Its exact adjacent ratios are
$$
R_0=1,\qquad
\frac{R_s}{R_{s-1}}=\frac{(d-s+1)^2(2d+2s-1)}{s(d+s)(2s-1)}.
                                                                    \tag{3}
$$
A root of the original polynomial of valuation $-e<0$ gives a reciprocal evaluation at $Z=3^e u$ with $u$ a unit. At scale $q=3^h$ the valuation drop from $a_d$ to $a_{d-s}$ is at most 2, because the leading layer is twice the layer of the central binomial $\binom{2d}{d}$, and all layers of $a_{d-s}$ are nonnegative. If $3\mid d$, the first layer gives no drop at all. For $q>2s$, the product (3) has no denominator divisible by $q$ except possibly one $d+m$ with $1\le m\le s$. Consequently those layers can drop by at most one each, and if any fall at such powers they select the same $m$.

In particular, if $v(R_s)+es\le b$, put $Q=\lfloor\log_3(2s)\rfloor$. Whenever $es-b>2Q$, one class of high layers is necessary and its highest power satisfies
$$
3^{es-b-Q}\mid d+m,\qquad 1\le m\le s,\quad 3^{Q+1}\mid d+m.     \tag{4}
$$
Indeed the low layers provide at most $2Q$ of the needed drop, and the high layers provide at most $v(d+m)-Q$. If $3\mid d$ and $Q\ge1$, replace $2Q$ by $2(Q-1)$, improving the first exponent in (4) by two and relaxing the high-layer prerequisite to $es-b>2(Q-1)$. We will use $s>2Q$ for $s\ge3$, and $s-1>2Q$ for $s\ge6$; these follow from $3^{s/2}>2s$ for $s\ge4$ and $3^{(s-1)/2}>2s$ for $s\ge6$, using the initial values and then the ratio $\sqrt3$ of successive left sides. The first assertion at $s=3$ is direct.

## 3. Congruences that can obstruct the local exclusion in each class

When stating a congruence at the minimal witness index $m$ or $(m+1)/2$, we may replace a larger index by that minimum: $s-\lfloor\log_3(2s)\rfloor$ is nondecreasing, as is $j+1$. Using a smaller exponent in a divisibility condition only enlarges the exceptional class.

### Even $t$

Then $3\mid d,n$. A positive valuation, by (2), requires some $m=3+6r$, $r\ge0$, with
$$
3^{3+3r}\mid 2n-m.
$$
For a negative valuation there must be some $s\ge1$ with $v(R_s)+es\le0$. No $s=1,2$ works: the leading carry contributes zero at $q=3$, and in higher layers a negative contribution requires $3\mid m$ with $1\le m\le s$. For $s\ge3$ apply the improved (4) with $b=0$. Thus some $m=3r$, $r\ge1$, must satisfy
$$
3^{m-\lfloor\log_3(2m)\rfloor+2}\mid d+m.
$$

### $t\equiv3\pmod6$

Now $d\equiv5\pmod9$ and $2n\equiv2\pmod9$. A positive valuation requires $m=11+18r$ in (2), hence $3^{7+9r}\mid 2n-m$.

For a negative valuation the first three scaled reciprocal terms at $e=1$ reduce to $1+u+2u^2$: since $d\equiv5\pmod9$, (3) gives $v(R_1)=-1,\ v(R_2)=-2$, and
$$
3R_1\equiv \frac{d^2(2d+1)}{(d+1)/3}\equiv1,\qquad
3R_2/R_1\equiv\frac{(d-1)^2(2d+3)}{2(d+2)}\equiv2\pmod3 .
$$
The quadratic has no root at $u=1$ or $-1$ modulo 3. For $e\ge2$ even the first two nonconstant terms vanish modulo 3. Thus some $s\ge3$ must satisfy $v(R_s)+es\le0$, or no negative valuation can give a root. Use (4) with $b=0$. The high layer is at least $q=9$, so $m=4+9r$ and the necessary congruence is
$$
3^{m-\lfloor\log_3(2m)\rfloor}\mid d+m .
$$

### $t\equiv1\pmod6$

Now $d\equiv2\pmod9$ and $2n\equiv8\pmod9$. A positive valuation requires $m=17+18r$ in (2), hence $3^{10+9r}\mid 2n-m$.

For negative valuations, put $a=3R_1,\ b=9R_2$. Formula (3) gives both units, with
$$
a\equiv 2/((d+1)/3),\qquad b\equiv 2a\pmod9 .
$$
The first identity uses $d\equiv2\pmod9$, and the second comes from $3R_2/R_1\equiv7/8\equiv2\pmod9$. The residual polynomial at $e=1$ modulo 3 is $(1+u)^2$, so the only unit possibility is $u\equiv-1\pmod3$. Its value modulo 9 is then $1-a+b=1+a$, independent of the lift of $u$: the derivative at $u=-1$ is $a-2b\equiv0\pmod3$. The value can be zero modulo 9 only when $(d+1)/3\equiv7\pmod9$, i.e. $d\equiv20\pmod{27}$. For $e\ge2$ the first two nonconstant terms vanish modulo 3. Outside that one class of $d$, negative valuation can therefore give a root only if a term with $s\ge3$ satisfies $v(R_s)+es\le1$.

In fact the terms $s=3,4,5$ cannot do so. The three ratios in (3) have $3$-valuations respectively at least $5$, exactly $-1$, and exactly $-2$: at $s=3$ use $v(d-2)\ge2,\ v(2d+5)\ge2$ and the denominator’s valuation 1; at the next two steps reduction modulo 9 gives the assertions. Since $v(R_2)=-2$, their scaled valuations are at least $6,6,5$ when $e=1$. Thus $s\ge6$. In (4) use $b=1$ and $s-1>2Q$. The high layer forces $m\equiv7\pmod9$ and
$$
3^{m-\lfloor\log_3(2m)\rfloor-1}\mid d+m.
$$
The first $m=7$ already implies $d\equiv20\pmod{27}$ and need not be counted again. The remaining $m$ are $7+9r$ with $r\ge1$.

## 4. Counting the exceptional exponent classes without an infinite-union assumption

In these congruences $2n-m=2^{t+1}-(m-4)$ and $d+m=2^{t-1}-(-1-m)$. All the constants $c=m-4$ or $-1-m$ involved are $3$-adic units. A witness has $j\le v(a_0)$ or $s\le v(a_d)+1$ and $v(a_d)\le2\lfloor\log_3 n\rfloor$; hence $m=O(t)$, and these differences are nonzero for $t\ge7$. More concretely, $|c|\le5t+5<2^{t-1}$ in this range.

[Yu, Acta Arithmetica 89 (1999), Theorem 1](https://doi.org/10.4064/aa-89-4-337-378) bounds the valuation of a nonzero multiplicative form minus 1 by a constant times the product of the modified logarithmic heights and the logarithm of the exponent bound. Here the number field is $\mathbb Q$, the prime is 3, and the two bases are $2,c$ with respective exponents $t\pm1,-1$. Both bases are units, and the field condition is satisfied by $3\equiv3\pmod4$. The theorem's general bound does not require the optional Kummer hypothesis. Thus
$$
 v_3(2^{t\pm1}-c)=v_3(2^{t\pm1}c^{-1}-1)
       \ll (1+\log|c|)\log(2t)\ll \log^2(2t).
$$
Each witness exponent $h$ above grows at least linearly in its witness $j$ or $s$, up to the displayed $\lfloor\log_3(2s)\rfloor$ correction. Consequently, for $t\le T$ only $O(\log^2(2T))$ witness indices, and thus only $O(\log^2(2T))$ of the grouped candidate $m$ values in each class, can occur. This is the reason it is legitimate to sum the densities of the infinitely many congruence classes below: the total finite counting errors are $o(T)$. No assertion about countable subadditivity of upper natural density is needed.

For an even exponent, write $t=2a$. The multiplicative order of 4 modulo $3^h$ is exactly $3^{h-1}$ by the lifting-the-exponent formula applied to $4^a-1$. For either $t\equiv1,3\pmod6$ use $t=6a+r$; the order of 64 modulo $3^h$ is $3^{h-2}$ for $h\ge2$. Thus any displayed congruence with exponent $h$ has at most one class in $a$ modulo the corresponding order. For $t\le T$ its contribution inside the base exponent class is at most the reciprocal order times the number of exponents in that class, plus 1. In the $t\equiv1\pmod6$ class $d=64^a+1$ takes residues $2,11,20$ modulo 27 as $a$ runs modulo 3, accounting for one conditional third.

The resulting upper bounds for bad proportions, conditional on the three base classes, are:
$$
\begin{array}{c|c|c}
 t&\text{positive valuation}&\text{negative valuation}\\ \hline
 0\pmod2 & 3/26 &\displaystyle\sum_{r\ge1}3^{-3r+\lfloor\log_3(6r)\rfloor-1}\\[2pt]
 3\pmod6 & \displaystyle\frac{3^{-5}}{1-3^{-9}}&
       \displaystyle\frac13+\sum_{r\ge1}18(4+9r)3^{-(4+9r)}\\[2pt]
 1\pmod6 & \displaystyle\frac{3^{-8}}{1-3^{-9}}&
       \displaystyle\frac13+\sum_{r\ge1}54(7+9r)3^{-(7+9r)} .
\end{array}
$$
For the last two tail bounds use $3^{\lfloor\log_3(2m)\rfloor}\le2m$. Apply the same inequality to the first row's negative tail for $r\ge5$, using $\sum_{r\ge5}2r/27^r$, and keep its first four terms exactly. All residual sums are geometric or their first moments. The [exact density replay](verify_franel_dyadic_plus_two_density.py) evaluates the rational bounds and independently checks the local exclusions on a bounded sample of selected exponent rows by exact factorial valuations and the residues at the reciprocal endpoint.

Subtracting the two bad proportions in each row from one, then weighting the rows by their disjoint densities $1/2,1/6,1/6$, gives the stated lower bound. These retained rows have no root in $\mathbb Q_3$, hence no rational root. The exact $2$-adic polygon from §1 promotes the exclusion to irreducibility. No assertion is made about the remaining rows.
