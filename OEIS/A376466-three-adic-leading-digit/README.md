# Exact leading three-adic digit of A376466 at pure depths

Let B be Peter Bala's [A376466](https://oeis.org/A376466). For every
integer e ≥ 1,
```
B(3^e) − B(3^(e−1)) ≡ 3^(3e−1)  (mod 3^(3e)).
```
In particular the valuation is exactly 3e−1, and the leading ternary
digit is 1. This refines the known p=3 lower bound on the pure-power
line only. It does not assert exactness at mixed multipliers. Bala's
original ordinary conjecture specified primes p≥5; the present result
is a further statement outside that range.

## Definitions and used prior results

Write N=3^e, M=N/3. For other depths use A=3^d, C=A/3.
All congruences below are three-adic. Interpret the valuation of zero
as +infinity. Use the A108625 row T in its positive and signed forms:
```
T(A−1,k) = sum[j=0..k] binom(A−1,j)^2 binom(A+k−j−1,k−j)
          = sum[j=0..k] (−1)^(k−j) binom(A−1,k−j) binom(A+j−1,j)^2.
W_A(k) = (−1)^(A+k) binom(A,k) binom(A+k,k)^2 T(A−1,k).
D_A(k) = (−1)^k binom(A−1,k) binom(A+k,k)^2 T(A−1,k).
B(A) = sum[k=0..A] W_A(k).
```
The signed row is [Bajaj's equation (35)](https://github.com/rbajaj5/a183068-supercongruence/blob/main/related-results/A376AperyCompanionReduction.md#lemma-7-negative-coordinate-row-identity)
and also follows by differentiating the binomial series as in §5 of the
[ordinary-tower proof](https://github.com/blakestone-x/math/blob/28b57673bd70bd137d0cffd30f1a1659768ee7fd/OEIS/A376466-ordinary-cubic-tower/README.md).
From that proof's quadratic row and Cartier formulas (1) and (2),
which also hold at 3, we use
```
T(A−1,k) ≡ (1−A H(k)) T(C−1,floor(k/3))  (mod 3^(2d)),
D_A(k) ≡ D_C(floor(k/3))                 (mod 3^(2d)).
```
Here H=H_1 and H_a(k)=sum[1≤h≤k,3∤h] h^(−a). We also use the harmonic
bounds from the [prime-three companion](https://github.com/blakestone-x/math/blob/abaf54f1a1c8f9fcf6f23df334afc1eeb3517f27/OEIS/A376466-three-adic/README.md).
In particular, if A0≥0 is divisible by 3 and g=v_3(J)≥1, then
```
v_3(sum[A0<h≤A0+J,3∤h] 1/h) ≥ g + min(g,v_3(A0)) − 1.
```
These are lower-bound inputs; the normalized calculations below
supply the exact new digit.

We frequently use two elementary residue facts. For P a positive
power of 3, the first P coefficients of (1+x)^(P−1) reduce modulo 3
to those of (1+x)^(−1), since (1+x)^P ≡ 1+x^P. Hence
binom(P−1,i) ≡ (−1)^i for 0≤i<P. Also
binom(P+i−1,i−1) ≡ 1 for 1≤i≤P, and
binom(P+i,i) ≡ 1 for 0≤i<P, by multiplying (1+x)^P and inspecting
the coefficient of degree i−1 or i respectively.

## 1. The harmonic digits over aligned blocks

For s≥1 and L≥0 let R_a(s,L) sum the a-th inverse powers of the
units in (L·3^s,(L+1)·3^s]. Then
```
R_2(s,L) / 3^(s−1)  ≡ −1   (mod 3),
R_1(s,L) / 3^(2s−1) ≡ L−1  (mod 3).                       (H)
```
For R_2 inversion permutes the units modulo 3^s, so use their
squares. The complete square sum at s=1 is 5. Above that scale
the lifts a+j·3^(s−1), j=0,1,2, have square sum congruent to
3a² modulo 3^s (the linear sum contains an extra 3, and the
quadratic term is divisible by 3^s). Hence the square sum is
−3^(s−1) modulo 3^s by induction. Translation by L·3^s does not
change it at that precision. In the initial block, reflection
about 3^s gives
`R_1(s,0) ≡ −3^s R_2(s,0)/2 (mod 3^(2s))`.
Translation changes this by `−L·3^s R_2(s,0)` at the same precision.
After dividing and reducing this is L+1/2=L−1. It follows also that
for J=t·3^g, 3∤t,
```
H_2(J)/3^(g−1) ≡ −t,
H(J)/3^(2g−1)  ≡ t²/2                                     (mod 3).
```
The second formula follows by summing L−1 for L=0,...,t−1, whose
sum is (t²−3t)/2.

## 2. A local Cartier digit

For A=3^d, C=A/3, d≥1 and 0≤q<C we prove
```
D_A(3q+2) − D_A(3q) ≡ A² (mod 3A²).                        (L)
```
For d=1, D_3(0)=1 and D_3(2)=100·19=1900, so the difference is
9 modulo 27. Suppose d≥2 henceforth, and put k=3q.

Let a_i=binom(C−1,i)^2, c_v=binom(C+v−1,v), and
f_u=a_floor(u/3). For all u<A the residue f_u is 1. For 0<v<C,
c_v is divisible by 3. Let J(w)=1/(w+1)+1/(w+2) for 3|w. It is
divisible by 3. For every w≥3ℓ with 3|w and ℓ>0,
```
J(w)−J(w−3ℓ) ≡ −6ℓ  (mod 3^(2+v_3(ℓ))).
```
This is the two exact reciprocal differences with each
product of denominators reduced modulo 3 (both inverse squares
are 1). For 1≤ℓ<C let r=d−1−v_3(ℓ)≥1. From the binomial product
recurrences and the pure-depth residue facts,
```
a_ℓ−a_(ℓ−1) ≡ −2C/ℓ,     c_ℓ ≡ C/ℓ   (mod 3^(r+1)).
```
Thus multiplying the J difference by either of these two
coefficients gives A modulo 3A: the two main products are
12C=4A and −6C=−2A, and all errors have valuation at least d+1.
This is the required precision of the division by ℓ.

Set L(x)=sum[3∤h,h≥1] x^h/h. Factoring the positive generating
series as in the quadratic proof uses the exact formal identity
`(1−x)^(-A)=(1−x^3)^(-C) exp(A L(x))`.
Truncate the exponential at degree 2 in A, modulo 3^(2d+1):
for j≥3, the valuation of A^j/j! is at least
jd−(j−1)/2 ≥ 2d+1. Separating 3-divisible factors in
binom(A−1,u)^2 gives its unit expansion as
```
f_u [1−2A H(u)+A²(2H(u)^2−H_2(u))]  (mod 3^(2d+1)).
```
Consequently the coefficient indexed by u before convolution
with (1−x^3)^(-C) has form f_u+A F_1(u)+A² F_2(u). Its linear
part is
```
F_1(u) = −2f_u H(u) + sum[1≤h≤u,3∤h] f_(u−h)/h.
```
Write u=3j or 3j+2. The finite summation by parts of the
quadratic proof gives
```
F_1(3j+2)−F_1(3j)
 = −a_j J(3j) − sum[ℓ=1..j] (a_ℓ−a_(ℓ−1))
                                      [J(3j)−J(3j−3ℓ)].
```
Indeed the finite tail of h for a given ℓ is h>u−3ℓ, so it
has nonnegative endpoints for both values of u. Convolving
this difference at k with c_v, u=k−3v, gives
```
sum[v=0..q] c_v (F_1(k−3v+2)−F_1(k−3v)) + J(k) T(C−1,q)
                                                        ≡ 0 (mod 3A).
```
To see this, the discrepancy between J(k) and J(k−3v) has one
term A modulo 3A for each v=1,...,q, using c_v and a_(q−v)≡1.
On the subtracted side each term of the inner ℓ sum is A modulo
3A. Only v=0 survives there, since c_v is divisible by 3 for v>0.
Its q terms therefore cancel the first q terms. For q=0 both
lists are empty. The constant f_u terms have zero difference.

For the quadratic comparison only v=0 matters modulo 3, and
all f_u reduce to 1. Let G(u) be the ordered sum of 1/(hh')
over positive 3-units with h+h'≤u. The exponential contributes
G(u)/2; the product of the two linear terms contributes
−2G(u); the squared-binomial term contributes
2H(u)^2−H_2(u). Thus
```
F_2(u) ≡ −(3/2)G(u)+2H(u)^2−H_2(u) (mod 3).
```
At u=k and u=k+2 the first moment is zero modulo 3, while
the second moment increases by 2 modulo 3. The quadratic
difference is therefore 1. We have established
```
T(A−1,k+2) − T(A−1,k)
  ≡ −A J(k) T(C−1,q) + A²  (mod 3A²).
```

The outer factor in D_A is
`O_A(k)=prod[h=1..k](1−A/h)(1+A/h)^2`; it is 1 modulo 3
for k<A by the pure-depth residue facts. Its ratio from k to
k+2 has linear term A·J(k); its quadratic coefficient is
`(J(k)^2−3[(k+1)^(-2)+(k+2)^(-2)])/2`, divisible by 3.
Higher terms have valuation at least 3d. Thus
`O_A(k+2)=O_A(k)(1+A J(k)) mod 3A²`. In multiplying by the row,
replace T(A−1,k+2) in the term with A·J(k) by T(C−1,q) modulo
3^d. The quadratic row congruence gives exactly this precision
and J(k) contributes the extra factor 3. The linear terms
cancel and O_A(k)≡1, proving (L).

## 3. Leading digit of the ordinary unit shell

On unit k, exact products and the quadratic D descent give
```
W_N(k) ≡ (N/k + N²/k²) D_M(floor(k/3))  (mod 3^(3e)).
```
For a=1,2 let S_a be the weighted sum with k^(-a) in this
formula. At scale s the weight on an aligned 3^s block is
D_(3^(e−s))(floor(k/3^s)), for 1≤s≤e. Passing from scale s
to s+1 uses the quadratic D descent modulo 3^(2(e−s)).
For a=2 the block sum contributes at least s−1, so every
replacement error has valuation at least e (s<e). Therefore
`S_2/3^(e−1) ≡ −1 mod 3` by (H) at the final scale e,
where the constant is D_1(0)=1.

For a=1, at s<e let d=e−s and group three child blocks with
indices 3Q+t, t=0,1,2. After division by 3^(2e−1), their
weight replacement error is
```
sum[t=0..2] (t−1)
   (D_(3^d)(3Q+t)−D_(3^(d−1))(Q)) / 3^(2d)           (mod 3).
```
Each numerator is divisible by the denominator, by quadratic
descent. The t=1 term vanishes, and the normalized t=2
minus t=0 difference is 1 by (L). The number of parent blocks
is 3^(d−1), so only the scale d=1 contributes modulo 3.
The final unweighted block contributes −1 by (H). Thus
`S_1/3^(2e−1) ≡ −1` when e=1 (no replacements), or 0 when
e≥2. The ordinary unit shell, after division by 3^(3e−1),
therefore has digit 1 for e=1 and digit −1 for e≥2.

## 4. Each interior scaled term contributes digit 1

Let 0<k<N with 3|k, write f=v_3(k)<e, t=k/3^f, and q=k/3.
We first compute the stronger shifted-row error exactly:
```
T(N−1,k) − (1−N H(k)) T(M−1,q)
       ≡ t·3^(2e+f−1)  (mod 3^(2e+f)).                       (I)
```
Use the signed row. For a unit j the term is N²·j^(-2) V(j),
with the integer
```
V(j)=prod[h=1..k−j](1−N/h) prod[h=1..j−1](1+N/h)^2.
```
Its residue modulo 3 is 1. Indeed the first product is
(−1)^(k−j) binom(N−1,k−j), and the second is
binom(N+j−1,j−1)^2; the two pure-depth residue facts apply.
On unit indices in one aligned 3^s block, for 1≤s≤f, it is
constant modulo 3^(e−s+1): changes of either product range
over h with v_3(h)≤s−1, because 3^s|k. This only compares via
unit factors. Replacing block representatives between scales
s and s−1 gives errors of valuation at least
(e−s+1)+(s−2)=e−1 for s≥2, using (H) on the child square sum.
For s=1 the singleton error is divisible by 3^e. Since
e−1≥f, these errors do not affect the digit. At scale f,
the t complete blocks of unit reciprocal squares give leading
digit −t after division by 3^(f−1).

For a divisible j with 0<j≤k, put g=v_3(j)≤e−1 and v=j/3.
Factor out the exact lower signed summand
```
𝓛_v = (−1)^(q−v) binom(M−1,q−v) binom(M+v−1,v)^2.
```
It has valuation 2(e−g), since the last binomial is
(M/v) binom(M+v−1,v−1) with the latter factor 1 modulo 3,
and the first binomial with its sign is also 1 modulo 3.
After removing 1−NH(k) from the unit-factor product, its
linear discrepancy is
`N[2H(j)+H(k)−H(k−j)]`.
The inner discrepancy has valuation at least g+min(g,f)−1
by the translated estimate. Including the lower summand
and N gives valuation at least 2e+f: for g≤f it is at
least 3e−1, and for g>f it is at least 3e−g+f−1.
The quadratic coefficient has valuation at least
min(g,f)−1, from the initial first and second moments for
intervals ending at j and k−j. With the lower summand,
its valuation is at least f, and degrees at least 3 are
divisible by 3^(3e). Thus these interior divisible j do
not contribute the leading digit. At j=0 the lower
signed summand is 1 modulo 3. Its only relevant defect
is the quadratic term −N² H_2(k)/2, since the product is
prod(1−N/h) over units h≤k. This contributes t/2.
Combining the −t from unit j with t/2 gives t modulo 3.
This proves (I).

In the actual ordinary summand, separating multiples of 3
produces the lower outer integer
`C_M(q)=(−1)^(M+q) binom(M,q) binom(M+q,q)^2`. The unit
product equals 1+NH(k) modulo 3^(2e+f): its quadratic
coefficient is (H(k)^2−3H_2(k))/2, divisible by 3^f,
and the higher terms meet the modulus. In multiplying
(I) with this unit product the cross term in NH(k) meets
the modulus too. Finally
```
C_M(q)/3^(e−f) ≡ t^(−1) (mod 3).
```
Indeed q=k/3, so M/q=3^(e−f)/t, and the factors in
`binom(M,q)=(M/q) binom(M−1,q−1)` and the signed outer
coefficient give unit part 1 by the pure-depth residue
facts. This is an exact quotient by the stated power of
3, not division by a nonunit modulo 3. Thus
```
(W_N(k)−W_M(k/3)) / 3^(3e−1) ≡ 1 (mod 3)
```
for every such k.

## 5. The endpoint k=N contributes zero

We show the full endpoint row comparison modulo 3^(3e):
```
T(N−1,N) − (1−N H(N)) T(M−1,M) ≡ 0 (mod 3^(3e)).
```
Use the signed row again. For the unit j part, the preceding
V(j) has the exact ratio for units j1<j2 in a common
3^s block,
```
V(j2)/V(j1) = prod[j1≤h<j2](1−N/h)(1+N/h)^2 .
```
The identity follows by reflecting the changed first-product
indices via h ↦ N−h; its changed minus factors are inverses
of the minus factors at reflected indices. These indices
have no multiple of 3^s; V is a unit throughout the
endpoint unit range, so the ratio is valid.

At scale s≥2 choose the first unit in each block as
representative, both for a parent and for its children.
Inside a parent with index L, the multiples of 3^(s−1)
crossed en route to each child first unit are
(3L+i)·3^(s−1), for i=1,...,t and child digit t=0,1,2.
The linear coefficient of the displayed product is N/h.
After division by 3^(e−s+1) the relative changes are
therefore 0,1,0 modulo 3, since 1+1/2=0 modulo 3.
Other h and all quadratic terms have at least one more
factor of 3. The parent V is 1 modulo 3. The child
reciprocal-square digit is −1 at its own scale s−1,
so the normalized refinement error is −1 per parent
after division by 3^(e−1) in the weighted-square sum.
There are 3^(e−s) parents; only s=e contributes modulo 3.
The final refinement s=1 contributes zero, because its
weight errors are divisible by 3^e. The complete
coarsest square block contributed −1 by (H). Hence the
endpoint signed unit-j shell has normalized digit −1 if
e=1, and −2 if e≥2.

For 0<j<N divisible by 3, let g=v_3(j)<e and t_j=j/3^g.
The lower signed summand now has digit t_j^(−2) upon
division by 3^(2(e−g)), by the same binomial quotient
as in §4. In the linear discrepancy, reflection of
units in (N−j,N] gives
`H(N)−H(N−j) ≡ −H(j) mod 3^(2g)`: the first correction
has valuation at least e+g−1≥2g, using H_2(j).
Consequently the inner linear discrepancy is H(j)
modulo 3^(2g), with digit t_j²/2 after division by
3^(2g−1), by (H). Including N and the lower signed
summand gives digit 1/2 for each such j. The quadratic
coefficient has valuation at least g−1, and with the
lower signed summand it has at least e, so it does not
contribute. Cubic and higher terms do not contribute.
There are 3^(e−1)−1 such interior j, giving net digit
0 if e=1 and −1/2 if e≥2.

At j=0 the summand is zero both above and below:
binom(N−1,N)=binom(M−1,M)=0. At j=N the lower signed
summand is binom(2M−1,M)^2≡1 modulo 3: indeed
binom(2M−1,M)=binom(2M−1,M−1). The unit product now
has linear coefficient 2H(N), and changing it to
−H(N) makes a difference 3H(N), which gives valuation
at least 3e after multiplying by N. The quadratic
coefficient is 2H(N)^2−H_2(N), of normalized digit 1.
Therefore the endpoint shifted-row digit is
−1+0+1=0 if e=1, or −2−1/2+1=0 modulo 3 if e≥2.
This proves the endpoint comparison. Its ordinary
outer factors transfer as in §4, with f=e: no
division by k−N occurs, since the exact outer
comparison uses the binomial (N/k)=1. Thus the
endpoint ordinary term also has digit zero.

## 6. Summation, scope, and replay

The k=0 summands agree exactly. If e=1 there are no
interior scaled summands, and the unit shell contributes
1. For e≥2 there are 3^(e−1)−1 interior scaled summands,
each of digit 1, so their net digit is −1. The unit
shell also has digit −1, and the endpoint digit is 0.
The total is therefore −2=1 modulo 3, as required.

The conjecture and sequence are Bala's; Bajaj supplied
the signed row and the broader two-moment architecture.
The linked 883 and 884 immutable proofs supply quadratic
Cartier descent and the p=3 lower-bound estimates. The
new facts here are the normalized local digit (L) and
the exact unit, scaled-interior and endpoint digits.
All statements of exactness are on the pure-depth line.

```sh
python3 check.py | diff -u replay.txt -
sha256sum -c SHA256SUMS
```
The stdlib checker compares the positive and signed binomial
row definitions and replays the normalized local, harmonic,
ordinary unit and scaled digits. The finite replay is a
diagnostic, not the proof.
