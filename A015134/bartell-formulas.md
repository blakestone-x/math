# A015134: exact spectrum and Stephen Bartell's named formulas

This companion proves the 12 specialized formulas (August 20, 2023) and
six specialized formulas (August 16, 2024) attributed to Stephen Bartell
on [A015134](https://oeis.org/A015134). The same page separately states
two all-prime formulas; §3 gives their precise dependence on the
first-lift obstruction and their unconditional replacements.
The all-modulus inequality and its equality cases are in [proof.md](proof.md).

This is an application of the classical local-matrix and CRT machinery
credited in the main note, especially Brown and Vaughan. We do not claim
that the general spectral machinery itself is new.

## 1. Exact local spectra

A spectrum lists the length and number of cycles with that length; it
always includes the one zero cycle of length 1. When separate layers
have the same length their multiplicities add. Throughout, \(M\) denotes
the integer matrix of \(T(x,y)=(y,x+y)\), and \(I\) is the identity.

For \(p=2\), \(M^3=I+2M\) and
\(M^6=I+4(2M+I)\), so the respective exact depths of the differences
are 1 and 2. For \(b\ge2\), squaring \(I+2^bA\) with an odd entry
in \(A\) raises this exact depth by one. Order reduction from
\(\pi(2)=3\), together with \(\pi(2^{j+1})\mid2\pi(2^j)\),
therefore gives \(\pi(2^j)=3\cdot2^{j-1}\).
Since \(X^2-X-1\) is irreducible modulo 2, every primitive pair has
this length by the unit argument in the main proof. In particular
the nonzero spectrum modulo \(2^e\) is
\[
(3\cdot2^{j-1},\,2^{j-1}),\qquad 1\le j\le e.
\]
Thus \(a(2^e)=2^e\), also verifying the separate displayed formula
attributed to Thomas Anton if it is desired as part of the review.

For \(p=5\), the main proof gives the nonzero spectrum
\[
(4\cdot5^{j-1},\,5^{j-1}),\quad
(4\cdot5^j,\,5^{j-1}),\qquad 1\le j\le e.
\]

For every odd prime \(p\ne5\), let \(d=\pi(p)\) and let \(w\) be
the exact minimum \(p\)-adic valuation of the four entries of \(M^d-I\).
This integer is finite: \(M\) has the real eigenvalue \((1+\sqrt5)/2>1\)
so \(M^d\ne I\) over the integers. The binomial theorem for
\(I+p^wA\) gives
\[
\pi(p^j)=d_j:=d\,p^{\max(0,j-w)}.
\]
Indeed, the \(p\)-th power raises the exact depth by one for odd \(p\):
the linear term of \((I+p^bA)^p-I\) has depth \(b+1\), while every
higher term is divisible by \(p^{b+2}\). A prime-to-\(p\) power
leaves the depth unchanged by its linear term. Every order modulo
\(p^j\) is a multiple of \(d\), which proves the formula.

If \(p\) is inert, layer \(j\) is all of length \(d_j\), with
multiplicity \((p^{2j}-p^{2j-2})/d_j\).
If \(p\) is split, let the two root orders modulo \(p\) be \(d_1^*,d_2^*\).
Their least common multiple is \(d\).
Each root lifts uniquely modulo all powers of \(p\): given a root \(z\)
modulo \(p^j\), the correction \(z+cp^j\) solves one linear equation
modulo \(p\) with coefficient \(2z-1\ne0\).
At every depth the two lifts are distinct modulo \(p\), and the
Chinese remainder map in the polynomial quotient identifies them
with the two scalar coordinates of the dynamics.
Their product is \(-1\); as \(d\) is even, their \(d\)-th powers
are mutual inverses. The exact depth of either \(d\)-th power minus 1
is therefore \(w\), since the Vandermonde change of coordinates is
invertible and preserves the minimum depth of the operator.
The exponent \(d/d_i^*\) is prime to \(p\) and so does not change
the depth of the \(d_i^*\)-th power minus 1. A scalar coordinate
of conductor \(p^j\), that is, exact additive order \(p^j\), has
cycle length \(d_i^*p^{\max(0,j-w)}\), and there are
\(\varphi(p^j)\) points of that conductor on each axis.

If neither scalar coordinate is zero, let \(j\) be the larger of
their two conductor exponents. The length is \(d_j\), since
the two component lengths have prime-to-\(p\) parts \(d_1^*,d_2^*\).
The count of such points is
\(p^{2j}-p^{2j-2}-2\varphi(p^j)\):
start with all points with maximum conductor \(p^j\), then remove the axes.
Consequently the split total is
\[
a(p^e)=1+\sum_{j=1}^e
\frac{p^{2j}-p^{2j-2}+\delta_p\varphi(p^j)}{d_j},
\qquad \delta_p=\frac{d}{d_1^*}+\frac{d}{d_2^*}-2 .
\tag{1}
\]
For inert primes the same formula holds with \(\delta_p=0\).
Although the notation \(d_j\) refers to the ordinary period at depth
\(j\), separate root orders \(d_1^*,d_2^*\) are needed only in the split case.

## 2. The 18 named formulas

The finite moduli \(p\) and \(p^2\) certify \(w=1\) for each
odd \(p\ne5\) in this table. The fourth column is the vector
\((F_d,F_{d+1})\bmod p^2\), which differs from \((0,1)\);
the assertion that \(d\) is the period modulo \(p\) can be verified
by the same recurrence. The reproducible checker prints the vectors.

| \(p\) | \(d\) | \(\delta_p\) | proof of the period lift |
|---:|---:|---:|---|
| 3 | 8 | 0 | \( (3,7)\bmod 9\) |
| 7 | 16 | 0 | \( (7,29)\bmod 49\) |
| 11 | 10 | 1 | \( (55,89)\bmod 121\) |
| 13 | 28 | 0 | \( (91,131)\bmod 169\) |
| 17 | 36 | 0 | \( (34,18)\bmod 289\) |
| 19 | 18 | 1 | \( (57,210)\bmod 361\) |
| 23 | 48 | 0 | \( (368,185)\bmod 529\) |
| 29 | 14 | 1 | \( (377,610)\bmod 841\) |

The inert status for \(3,7,13,17,23\) and root orders
\(5,10\) at \(11\), \(9,18\) at \(19\), and \(7,14\) at \(29\)
are finite tests of \(X^2-X-1\) modulo the indicated prime.

With \(w=1\), summing (1) gives
\[
a(p^e)=1+
\frac{(p+1)(p^e-1)+e\,\delta_p(p-1)}{\pi(p)}.
\tag{2}
\]
This proves the five named prime-power formulas for
\(p=3,7,13,17,23\), all \((p^e+1)/2\); the three named formulas
for \(p=11,19,29\), respectively
\((6\cdot11^e-1)/5+e\), \((10\cdot19^e-1)/9+e\), and
\((15\cdot29^e-8)/7+2e\); and the separately ramified formula
\(a(5^e)=(5^e+1)/2\) supplies the ninth.
All these formulas also hold at \(e=0\).

For the mixed formulas, a nonzero cycle modulo \(3^e\) has length
\(8\cdot3^{j-1}\) and multiplicity \(3^{j-1}\) at depth \(j\);
modulo \(7^e\) it has length \(16\cdot7^{j-1}\) and multiplicity
\(3\cdot7^{j-1}\). Let \(B_p=(p^e-1)/2\).
For each row, the contribution of adding a coprime factor is the sum of
the gcds with its local lengths, using the spectrum product rule.
Here is the exact count for all nine mixed formulas.

| modulus | calculation and value | range |
|---|---|---|
| \(3\cdot2^e\) | \(2^e+1+\sum_{j=1}^e2^{j-1}\gcd(3\cdot2^{j-1},8)=9\cdot2^e-42\) | \(e\ge3\) |
| \(2\cdot3^e\) | \(2+B_3+[1+3(B_3-1)]=2(3^e-1)\) | \(e\ge1\) |
| \(5\cdot3^e\) | \(3+B_3(1+4+4)=(3^{e+2}-3)/2\) | \(e\ge0\) |
| \(10\cdot3^e\) | \(6+9(4B_3-2)=6(3^{e+1}-5)\) | \(e\ge1\) |
| \(2\cdot5^e\) | \(2(1+B_5)=5^e+1\) | \(e\ge0\) |
| \(3\cdot5^e\) | \(2+5B_5=(5^{e+1}-1)/2\) | \(e\ge0\) |
| \(4\cdot5^e\) | \(4+6B_5=3\cdot5^e+1\) | \(e\ge0\) |
| \(6\cdot5^e\) | \(4+10B_5=5^{e+1}-1\) | \(e\ge0\) |
| \(2\cdot7^e\) | \(2(1+B_7)=7^e+1\) | \(e\ge0\) |

For clarity, in the first row the first three summands in the sum are
\(1,4,16\), and the rest contribute \(8(2^e-8)\).
For \(10\cdot3^e\), first form \(2\cdot3^e\). Its zero-\(3^e\)
component gives one cycle each of lengths \(1,3\); both have gcd 1
with \(1,4,20\) from mod 5. Every other cycle has length divisible
by 8 and uses only prime factors 2 and 3, hence gives multiplier
\(1+4+4=9\) against these same three mod-5 lengths. The count of
these cycles is \(4B_3-2\) by the second row.
For \(4\) the length multiset is \(1,3,6,6\);
for \(6\) it is \(1,3,8,24\), as follows from the mod-2 and mod-3 spectra.
These give the multipliers \(6\) and \(10\) in the two corresponding rows.

## 3. The precise correction at a potentially exceptional prime

For odd split primes the relation between the roots is
\(\mu=-\alpha^{-1}\). Thus either both orders equal \(d\) (if
\(4\mid d\)), or the orders are \(d/2,d\) (if \(d\equiv2\pmod4\)).
To check this, pick a root of larger order (then of order \(d\),
as follows by applying the relation to a root of odd order,
or one of even order). In its cyclic group
\(\mu=\alpha^{d/2-1}\); the gcd of \(d\) and \(d/2-1\) is 1
when \(4\mid d\), and 2 otherwise. Thus \(\delta_p\) is 0 or 1.

For odd \(p\ne5\), the set [A053032](https://oeis.org/A053032)
consists of the primes such that \(F_k\equiv0\pmod p\) first recurs at
\(k=d\), rather than at a proper divisor of \(d\). Over the splitting
field, \(F_k=0\) is equivalent to \(\alpha^k=\mu^k\) by the distinct-root
Binet formula. For an inert prime the roots have common order \(d\)
divisible by 4, and their ratio has smaller order, since
\(\alpha/\mu=\alpha^{1-p}\) is an even power. For a split prime
the ratio (using the root of order \(d\)) equals
\(-\alpha^2=\alpha^{d/2+2}\); it has order \(d\) exactly when
\(d/2\) is odd, because
\(\gcd(d,d/2+2)=1\) then, and is at least 2 otherwise.
This proves \(\delta_p=1_{\{p\in{\rm A053032}\}}\).

Thus (2) gives exactly the two displayed all-prime conjectures in A015134
for every odd \(p\ne5\) with \(w=1\); the non-A053032 formula at \(p=2\)
was proved separately in §1. If \(w>1\), the \(j=2\) summand in
(1) is strictly larger than in (2), and no summand is smaller.
Hence for any fixed odd \(p\ne5\), either the stated all-depth
formula holds (if \(w=1\)), or it fails already at \(p^2\) (if \(w>1\)).
No assertion is made that no Wall–Sun–Sun prime exists. Formula (1),
which depends on the exact first-lift depth \(w\), is unconditional.
