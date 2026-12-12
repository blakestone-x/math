# Nested constant terms for Su's B_t family

This note establishes a Laurent constant term, Lucas congruences at
every prime, and Dwork congruences for a fixed-parameter family
containing [A376461](https://oeis.org/A376461) and
[A220119](https://oeis.org/A220119). The two named OEIS constant terms
were proposed by Frédéric Chapoton and proved by Lien-Hung Su. The
extension here is to every integer parameter t ≥ 0, particularly
t ≥ 2, not a new proof claim for either individual OEIS conjecture.

## Family and result

Take n,t ≥ 0 and write
```
K_n(i) = sum[j=0..n] binom(n,j)^2 binom(n+j,n) binom(i+j,n),
B_t(n) = sum[i=0..n] binom(n,i)^2 binom(n+i,n)^t K_n(i).
```
This is the family already defined in §2 of [Su,
*Binomial-Kernel Supercongruences and Laurent Constant-Term
Identities*](https://doi.org/10.5281/zenodo.23980342). That section identifies
B_0 and B_1 and does not give an all-t constant-term theorem.

With variables a,b,c,d,e_1,...,e_t, put
```
A=1+a, C=1+c+d, Q_j=A+c+d+e_1+...+e_j (0≤j≤t).
Λ_t = (1+c) C A (A+b) (Q_t+b) (Q_1 ... Q_t)
      / (a b c d e_1 ... e_t).
```
An empty product is 1. For all n,t ≥ 0,
```
B_t(n) = CT Λ_t^n .
```
The denominator means that the constant term is the coefficient of
a^n b^n c^n d^n e_1^n...e_t^n in the numerator power.
For t=0,1 the polynomials are precisely those already proved in
Su's Theorems 5.1 and 10.1. Su's n-dependent inner Whipple identity is
reused below; the new part of the constant-term proof is the nested
variable elimination adding an arbitrary power of the weight.

## Constant-term proof

The numerator coefficient of b^n is obtained from the two factors
containing b. In detail
```
[b^n] (A+b)^n (Q_t+b)^n
  = sum[i=0..n] binom(n,i)^2 A^(n-i) Q_t^i.
```
Fix i and remove e_t down to e_1. At level j the relevant factor is
`Q_j^(n+i)`: one exponent n comes from the j-th factor of the product,
and exponent i is carried from the preceding elimination (or from
the b-extraction for j=t). Because Q_j=Q_(j-1)+e_j,
```
[e_j^n] Q_j^(n+i) = binom(n+i,n) Q_(j-1)^i.
```
All lower factors are independent of e_j. This gives one identical
weight for each nested variable. The remaining coefficient is
```
G_n(i) = [a^n c^n d^n] A^(2n-i) (1+c)^n C^n (C+a)^i
       = sum[h=0..i] binom(i,h) binom(n+h,n)^2 binom(2n-i,n-h).
```
For the last identity, choose C^h a^(i-h) in (C+a)^i. Extracting d^n
from C^(n+h) leaves (1+c)^h with coefficient binom(n+h,n);
extracting c^n from (1+c)^(n+h) gives the same coefficient. The
remaining a coefficient is binom(2n-i,n-i+h)=binom(2n-i,n-h).

It remains to match G_n(i)=K_n(i), the inner identity in Su §10.
For completeness, the n=0 case is immediate, and for n≥1 the form
convenient here is
```
G_n(i) = binom(2n-i,n) · 4F3(-i,-n,n+1,n+1; 1,1,n-i+1; 1).
```
In the [balanced terminating transformation, DLMF
16.4.14](https://dlmf.nist.gov/16.4.E14), use terminating index i,
upper parameters u=-n,v=w=n+1 and lower d=e=1,f=n-i+1 (in the
notation with prefactor (e-u)_i (f-u)_i / ((e)_i (f)_i)).
The balancing equation is d+e+f=1-i+u+v+w; both sides are n-i+3.
This converts G_n(i) to
```
binom(2n,n) binom(n+i,n)
  · 4F3(-i,-n,-n,-n; 1,-n-i,-2n; 1).
```
All denominators are nonzero through the terminating index i≤n.
The prefactor follows by replacing the four rising factorials by
factorial ratios. Substituting j=n-h into K_n(i) gives precisely
this sum: its nonzero terms have 0≤h≤i, and its h=0 term is the
prefactor. This proves the required equality and the constant term.

## Lucas and Dwork congruences

There are D=t+4 variables and D+1 numerator factors, each linear with
constant 1. Thus every Laurent support vector u has each u_i≥-1 and
sum(u_i)≤1, and every monomial in Λ_t^a has u_i≥-a and sum(u_i)≤a.
For a base-p digit 0≤a<p, the only support vector of Λ_t^a in pZ^D
can be zero: each coordinate must be nonnegative, and any nonzero
coordinate is at least p. In the Laurent ring mod p, Frobenius now
gives for every m≥0
```
B_t(a+pm) = CT Λ_t^a Λ_t^(pm)
          ≡ (CT Λ_t^a)(CT Λ_t^m)
          = B_t(a) B_t(m) (mod p).
```
Indeed Λ_t^(pm) is congruent to Λ_t(x^p)^m, whose exponents are
multiples of p, so cancellation is possible only at zero on each
side. Iterating proves the full base-p digit product, for every p and t.

The same support constraints also give the prime-power result.
The Newton polytope has 0 as its sole interior lattice point.
To see that 0 is interior, exhibit each ±coordinate unit vector.
At t=0 the numerator selections in factor order
`(1+c), C, A, (A+b), (Q_0+b)` are:
```
    +a : c d a b a             -a : c d 1 b 1
    +b : c d a b b             -b : c d a 1 1
    +c : c c a b d             -c : 1 d a b 1
    +d : c d a b d             -d : c 1 a b 1
```
Passing from t to t+1 extends Q_t+b with the new variable, adds
factor Q_(t+1), and adds the new variable to the denominator. All old
support vectors lift with last coordinate zero by selecting e_(t+1)
in the added factor. For the new ±coordinate vectors, select
c,d,a,b in the first four factors and e_j in each old Q_j. Select
e_(t+1) in both remaining factors for the plus sign, or 1 in both for
the minus sign. Positivity prevents cancellation. The polytope
therefore contains the full-dimensional cross-polytope. An interior
lattice vector must have u_i>-1 and sum(u_i)<1, so it is zero.

Apply [Mellit–Vlasenko, Theorem 1, equations (1)–(2)](https://arxiv.org/pdf/1306.5811).
For each fixed t and prime p, put
`F_s(X)=sum[0≤n<p^s] B_t(n) X^n`. Then for all s≥1,
```
F_(s+1)(X) F_(s-1)(X^p) ≡ F_s(X) F_s(X^p) (mod p^s)
```
as coefficientwise polynomial congruences. This is the classical
unique-interior-point theorem applied to the new t-family; no
stronger cubic supercongruences at t≥2 are asserted.

## Attribution and replay

The parameter family, identification of its first two specializations,
and Whipple inner identity are Su's, the named constant-term
conjectures are Chapoton's as credited in OEIS, and the Dwork theorem
is Mellit–Vlasenko's. The nested Laurent representation at arbitrary
t≥2 and its consequences above go beyond the cited Su proof. No
assertion of exhaustive priority search is made. The verified Su PDF
was Zenodo record 23980342 (v1; original file MD5
`11af0f717aeeefef94dc37553e03981c`), §§2, 5, 10, and 11.

The optional Python script directly expands the linear factors in
finite truncations, rather than repeating the nested extraction. It
also checks the inner identity independently using binomial arithmetic,
the unit-vector support certificates, and a small grid of Lucas and
Dwork congruences. These are diagnostics; the preceding proofs are
all-index and do not rely on extrapolation.

```sh
python3 check.py | diff -u replay.txt -
```
