# Exactly three odd prime bases in Krizek's second divisor identity

Write \(H(n)=\sum_{d\mid n}d\tau(d)\) and \(U(n)=n\tau(n)\). This note concerns the identity \(H(n)+\sigma(n)=2U(n)\), conjecturally restricted to powers of two in [OEIS A245212](https://oeis.org/A245212).

**Theorem 1.** Fix any odd prime \(p\). All solutions of the shape \(2^ap^bq^cr^d\), with \(p<q<r\) distinct odd primes, \(a\ge0\) and \(b,c,d\ge1\), are effectively enumerable in a finite search. In particular, fixing \(a\) instead of \(p\) also gives effective finiteness, as does requiring divisibility by any specified odd prime (the smallest prime is then at most that prime). Neither claim assumes an upper bound on either larger prime or on any odd exponent.

**Theorem 2.** No odd integer with exactly three distinct prime divisors satisfies the identity. The proof uses a short replay of exact rational and integer arithmetic on three explicit prime supports.

These statements are distinct from the [previous finite-support and fixed-exponent-pattern reductions](https://github.com/blakestone-x/math/blob/e4f5c2489caca4624e5b0d4ecfe08abee8157e8f/A245212/prime-rays.tex). They do not settle the full three-odd-prime class with unbounded dyadic exponent and unbounded smallest prime.

## Normalization and the mixed freeze

For an odd prime \(v\) and exponent \(e\ge1\), define
\[
 S_v(e)=\frac{\sigma(v^e)}{U(v^e)},\qquad h_v(e)=\frac{H(v^e)}{U(v^e)}
       =\frac{v-S_v(e)}{v-1},\qquad L_v=\frac v{v-1}.
\]
The geometric sum gives \(1/(e+1)<S_v(e)<2/(e+1)\), \(S_v(e)\le S_v(1)\le2/3\), \(1<h_v(e)<L_v\le3/2\), and \(h_v(e)\) increases to \(L_v\). Write \(A=a+1,\ t=2^A,\ G=at+1,\ J=t-1,\ \alpha=G/t,\ \beta=J/t\). Our normalized identity is
\[
 A=\alpha h_p(b)h_q(c)h_r(d)+\beta S_p(b)S_q(c)S_r(d).
 \tag{1}
\]
The ratio \(R=(1-\prod S_v)/(\prod h_v-1)\) therefore equals \(a+A/(t-1)\le A\). Also
\[
 \prod h_v-1\ge h_p(b)-1\ge h_p(1)-1=\frac1{2p},
\]
so \(a<R<2p\), giving \(A\le2p\). Conversely \(1-\prod S_v\ge19/27\) and \(\prod h_v-1\le(1+1/(p-1))^3-1\le19/[4(p-1)]\). Hence \(p\le1+27A/4\).

The following nonresonance is the essential extra input: for distinct odd primes \(u,v\), \(e\ge1\), and \(1\le A\le2\min(u,v)\),
\[
 A\ne\alpha L_u h_v(e).
 \tag{2}
\]
If equality held, writing \(E=e+1\) and clearing fractions would give
\[
 t A E (u-1)v^e=G u H(v^e).
 \tag{3}
\]
Thus \(u\mid AE\), and \(v^e\mid G\), because \(H(v^e)\equiv1\bmod v\) and \(u\ne v\). If \(A=ku\), then (3) contradicts both \(H(v^e)>E v^e\) and \(G/t=ku-1+1/t>k(u-1)\). In the other case \(u\mid E\), so \(e\ge u-1\).

Put \(w=\min(u,v)\), so \(G\le(2w-1)4^w+1<2w4^w\). If \(w\ge7\) and \(u>v\), then \(v^e\ge v^{v+1}>2v4^v\). If \(w\ge7\) and \(u<v\), then \(v^e\ge9^{u-1}>2u4^u\); the last inequality holds at \(u=7\) and persists with each integer increase of \(u\). For \(w=5\), in the first orientation \(v^e\ge5^6>9\cdot4^5+1\). In the second orientation only \(v=7,e=4\) remains by size, and none of \(G\) for \(1\le A\le10\) is divisible by \(7^4\). For \(w=3\), the list of \(G\) is \(1,5,17,49,129,321\). The only odd prime square dividing any entry is \(7^2\); since \(e\ge u-1\ge2\), this forces \(u=3,v=7,e=2,A=4\). The two sides of (3) are 18,816 and 23,814. This also is impossible.

We use two simpler nonresonances: \(A\ne\alpha L_p\), and \(A\ne\alpha L_p L_q\). Clearing denominators in either equality gives an even integer on the left but \(Gp\) or \(Gpq\), respectively, on the right. These are full normalized identities with \(G=at+1\); there is no corresponding automatic parity argument if the dyadic term is removed.

## Effective finiteness with only the smallest prime fixed

Fix \(p\) and one of the finitely many \(1\le A\le2p\). Each positive gap below is a rational number in already fixed inputs. Throughout \(\ll\) in the following list can be replaced by the common explicit coefficient \(32A\). Indeed a telescoping change in any one of at most three \(h\)-factors contributes at most \(4A\) times the change, with \(0<L_v-h_v(e)\le2/(e+1)\) and \(0<h_v(e)-1\le1/(v-1)\). The \(S\)-product is bounded by \(2/(e+1)\) if one specified exponent grows, and by \(4/((e+1)(f+1))\) if two do. When the exponent \(e\) is fixed and the prime base grows, \(0<S_v(e)-1/(e+1)\le1/((e+1)(v-1))\).

1. Freeze \(h_p(b)\) to \(L_p\) and replace the larger-prime \(h\)-factors by 1. From (1),
\[
 0<|A-\alpha L_p|\ll \frac1{b+1}+\frac1{q-1}.
\]
   Thus either \(b\) or \(q\) is bounded and can be enumerated. More generally a bound \(0<\delta\le32A\sum_{i=1}^k1/x_i\) gives \(x_i\le32Ak/\delta\) for some \(i\). Keep all such branches.
2. If \(b\) is fixed but \(q\) is not, the gap \(A-\alpha h_p(b)\) must be strictly positive in any solution. It is \(\ll 1/(q-1)+1/((c+1)(d+1))\). Hence either \(q\) is bounded, or both larger-prime exponents can be fixed from a bounded list. With all three exponents now fixed, still treating \(q,r\) as unknown, replace their \(h\)-factors by 1 and their \(S\)-factors by \(1/(c+1),1/(d+1)\). This leaves the positive gap \(A-\alpha h_p(b)-\beta S_p(b)/((c+1)(d+1))\ll1/(q-1)\), bounding \(q\).
3. If \(q\) is fixed but both \(b,c\) are not, then
\[
 0<|A-\alpha L_p L_q|\ll \frac1{b+1}+\frac1{c+1}+\frac1{r-1}.
\]
   Thus at least one of \(b,c,r\) is bounded. For bounded \(r\), the full prime support is fixed. If \(b\) or \(c\) is bounded, fix it and apply (2) to the other odd exponent in the \(p,q\) pair (with the still-variable base \(r\) replaced by infinity). When \(b\) is fixed the gap is \(|A-\alpha L_q h_p(b)|\ll1/(c+1)+1/(r-1)\); when \(c\) is fixed it is \(|A-\alpha L_p h_q(c)|\ll1/(b+1)+1/(r-1)\). Hence either both smaller prime powers or all three prime bases can finally be fixed. These cases also handle the branch with \(b,q\) both fixed in step 2.

For completeness, the terminal reductions can be performed as follows. When \(m=2^ap^bq^c\) is fixed, the identity at \(mr^d\) requires
\[
 0< 2U(m)-H(m)
   = H(m)\frac{1-S_r(d)}{r-1}+\sigma(m)S_r(d)
   \le \frac{H(m)}{r-1}+\frac{2\sigma(m)}{d+1}.
\]
So either \(r\) or \(d\) is bounded. At fixed \(d\), the exact equation in \(1/r\) has positive coefficients after dividing the original identity by \(r^d\), so it is strictly monotone and has at most one candidate. To determine it, compare the target to the value at zero first; if the target exceeds that limit, search until crossing the target, and equality is an exact integer test.

For fixed prime support, one can use the following rational box argument. With some prime powers fixed, the left of (1) has form \(C\prod_{v\in I}(1-S_v/v)+B\prod_{v\in I} S_v\), with fixed rationals \(C>0,B>0\) and remaining primes \(I\). For all remaining exponents at least \(E\), the \(S_v\) lie in the box \([0,S_v(E)]\); the expression is separately affine, so it lies between its vertex values. Its actual value has positive convex weight at the vertex with every coordinate at the upper endpoint, since every \(S_v>0\). Thus one can reject the box if all vertex values are at least the target (or all at most it) and the vertex with all upper endpoints is strict. If \(C\ne A\), this condition eventually holds as \(E\) increases. If \(C=A\) and at least two primes remain, all nonzero vertices except possibly the all-upper vertex are strictly below the target. At the latter vertex the loss from the first product is at least \(C S/\max I\), where \(S=\max S_v(E)\), and the second product contributes at most \(B S^{|I|}\); hence all-upper is eventually strictly below too. We can therefore bound one remaining exponent, enumerate that prime and exponent, and recurse.

With one prime \(v\) remaining and fixed cofactor \(m\), the identity requires
\[
 v^e\mid (v-1)\sigma(m)-H(m)
 \tag{4}
\]
by reducing its formula with \((v-1)^2\) cleared modulo \(v^e\). A nonzero right side bounds \(e\) directly. If it vanishes, the ray expression is constant in \(S_v(e)\), so any solution would require \(2U(m)=v\sigma(m)\). As \(v\nmid2m\), this gives \(v\mid\tau(m)\). But \(v=1+H(m)/\sigma(m)>j+1\) for every exponent \(j\) of \(m\). Indeed each local \(H(w^j)/\sigma(w^j)\) is \(j+1\) minus the mean of \(0,\ldots,j\) with weights \(w^{-k}\); the mean is strictly less than the infinite geometric mean \(1/(w-1)\le1\). The remaining local ratios are at least one. This contradicts \(v\mid\tau(m)\). The proof of Theorem 1 is complete.

## A uniform preliminary bound outside the resonance \(A=p\)

The first step of the preceding proof yields a polynomial bound in \(A,p\) unless \(A=p\). Indeed
\[
 \left|A-\alpha L_p\right|=\frac{|p-A-p/t|}{p-1}.
\]
If \(p<A\), the numerator is at least 1. If \(p>A\) with \(A\ge3\), then \(p/(p-A)\le A+1\le t/2\), making the numerator at least \(1/2\); for \(A=1,2\) the numerator is at least \(1/4\) by substitution. Hence every solution with \(A\ne p\) satisfies
\[
 \min(b+1,q-1)\le256 A(p-1).
\]
In the remaining case \(A=p\), positivity of \(A-\alpha h_p(b)\) in (1) gives \(\alpha S_p(b)>p/t\), and thus \(b+1<2t\). A further bound there is \(q>(p-1)(b+1)/9\). In fact, with \(V=h_q(c)h_r(d)\) and \(W=S_q(c)S_r(d)\), rearrange (1) to get
\[
 p(V-1)+\frac{pV}{t(p-1)}
     =S_p(b)\left(\frac{\alpha V}{p-1}-\beta W\right).
\]
Its left side is greater than \(p/(2q)\) and its right side is less than \(9p/[2(b+1)(p-1)]\). These are conditional bounds, not an absolute dyadic cutoff.

## Odd integers with exactly three prime divisors

Now \(a=0\). Set \(u_v=1-S_v(e)\in(0,1)\). On the unit cube the expression \(H(n)/U(n)+\sigma(n)/U(n)\) is
\[
 \prod_{v\in\{p,q,r\}}\left(1+\frac{u_v}{v-1}\right)+\prod_{v\in\{p,q,r\}}(1-u_v).
\]
It is separately affine. At the origin it is 2, and at any other vertex it is the product of \(L_v\) over the nonempty support of that vertex. If \(L_pL_qL_r\le2\), it is strictly less than 2 everywhere in the open cube, since all vertices are at most 2 and the singleton vertices are strictly less. If \(p\ge5\), the product is at most \(L_5 L_7 L_{11}=77/48<2\) (equivalently, \(5\cdot7\cdot11<2\cdot4\cdot6\cdot10\)). If \(p=3,q\ge7\), the upper bound is \(L_3 L_7 L_{11}=77/40<2\). For \(p=3,q=5\), the necessary strict inequality \(15r/[8(r-1)]>2\) is exactly \(r<16\). The only supports to check are therefore \((3,5,7),(3,5,11),(3,5,13)\).

The [exact checker](verify_three_odd_primes.js) evaluates the preceding rational box test starting at \(E=1\) and doubling until rejection. It fixes each possible prime and exponent \(1\le e<E\), allowing repeated coverage, and uses (4) at each last-prime ray. It tests the original integer equality for every exponent surviving that divisibility. The observed counters are:

| Largest prime | Recursive nodes | Last-prime rays | Exact equality tests | Largest box threshold |
|---:|---:|---:|---:|---:|
| 7 | 2,734 | 2,688 | 1,402 | 256 |
| 11 | 8,852 | 8,758 | 3,754 | 512 |
| 13 | 36,136 | 35,946 | 17,252 | 2,048 |

All tests are negative. The replay also checks the unique finite mixed-freeze arithmetic candidate in (3) and a positive dyadic equality control. The proof covers arbitrary exponents on these three prime supports, not just a search of odd integers up to a size cutoff.
