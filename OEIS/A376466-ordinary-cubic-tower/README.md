# Peter Bala's ordinary A376466 cubic tower

For a positive integer N put
```
B(N) = sum[k=0..N] W_N(k),
W_N(k) = (-1)^(N+k) binom(N,k) binom(N+k,k)^2 T(N-1,k),
```
where T denotes the square array [A108625](https://oeis.org/A108625).
This is Peter Bala's [A376466](https://oeis.org/A376466). We prove that
for every prime p ≥ 5 and every positive multiple N of p,
```
B(N) ≡ B(N/p) (mod p^(3 v_p(N))).
```
In particular `B(np^r) ≡ B(np^(r−1)) (mod p^(3r))` for every
positive n,r. This resolves the **ordinary** conjecture. The separate
shifted conjecture is false: R. Bajaj's
[companion note](https://github.com/rbajaj5/a183068-supercongruence/blob/main/related-results/A376AperyCompanionReduction.md)
already shows `B(9)−B(1) ≡ 3 (mod 5)`.

Bajaj's
[ordinary-tower note](https://github.com/rbajaj5/a183068-supercongruence/blob/main/related-results/A376466OrdinaryTower.md)
introduced the quadratic Cartier target and the two-moment unit-shell
architecture. Here a generating-series argument proves the all-digit
target, and a higher-precision signed-row argument proves the entire
scaled shell, including its endpoints. The complete proof requires
no invocation of Straub's multivariate theorem or of a Jacobsthal
binomial quotient estimate.

## 1. Setting and theorem

Use the positive form of the [A108625](https://oeis.org/A108625) rows:
```
T(m,k) = sum[j≥0] binom(m,j)^2 binom(m+k-j,k-j)
        (m,k≥0; terms with j>k are omitted).
```
Let p be an odd prime, N=pM a positive multiple of p, e=v_p(N),
and H_p(u)=sum[1≤h≤u, p not dividing h] 1/h (in Z_p). Then for every
integer k≥0, including multiples of p and k≥N,
```
T(N-1,k) ≡ (1-N H_p(k)) T(M-1,floor(k/p))  (mod p^(2e)).       (1)
```

Define, for k≥0,
```
D_N(k)=(-1)^(N+k-1) binom(N-1,k) binom(N+k,k)^2 T(N-1,k),
```
extended by zero when k≥N (as in Bajaj's definition). Then
```
D_N(k) ≡ D_M(floor(k/p))  (mod p^(2e)).                        (2)
```
This proves both the scaled boundary and the all-digit statement of
Bajaj's Lemma 2, at actual depth e (and also for p=3).

## 2. Three elementary ingredients

Write a_j=binom(M-1,j)^2 for j≥0, c_v=binom(M+v-1,v) for v≥0,
and f_u=a_floor(u/p) for u≥0.

* For each u≥0, separate the factors indexed by multiples of p in
  binom(N-1,u)=(-1)^u prod[1≤h≤u](1-N/h), and square. The
  squared product of the multiples is f_u exactly. All remaining
  factors are p-integral and give
  `binom(N-1,u)^2 ≡ f_u(1-2N H_p(u)) mod p^(2e)`.
  This is valid also for u≥N: both sides are zero. No division by a
  binomial coefficient is needed.
* For j≥1, `a_j-a_(j-1)=a_(j-1)((1-M/j)^2-1)`, so
  `v_p(a_j-a_(j-1)) ≥ max(0,e-1-v_p(j))`.
  If v_p(j)>e-1 the asserted bound is just integrality; for j≥M the
  equality also holds at j=M (factor 1-M/j is zero) and after both
  sides vanish. Likewise for v≥1,
  `c_v=(M/v)binom(M+v-1,v-1)`, so
  `v_p(c_v) ≥ max(0,e-1-v_p(v))`.
* For nonnegative endpoints b and b+L with L= p·z and z≥1, write
  d=1+v_p(z). The unit reciprocal sum over (b,b+L] is divisible by
  p^d: each residue modulo p^d occurs equally often, and the unit
  residues cancel in opposite pairs modulo p^d because p is odd.
  **No** stronger 2d bound for arbitrary endpoint b is used.

## 3. Coefficient proof of (1)

Set L(x)=sum[p∤h, h≥1] x^h/h ∈ Z_p[[x]]. By taking formal logarithms
in Q_p[[x]],
```
(1-x)^(-N) = (1-x^p)^(-M) exp(N L(x)).
```
Modulo p^(2e) the exponential is 1+N L(x). For completeness,
v_p(j!)≤j−2 for odd p and j≥2: j=2 is immediate, j=3 follows by
inspection, and for j≥4 Legendre's formula gives
v_p(j!)≤(j−1)/(p−1)≤(j−1)/2≤j−2. Hence
v_p(N^j/j!)≥je−(j−2)≥2e for j≥2. The series is formal, and for
each coefficient only finitely many exponential degrees occur.

The generating series of T(N-1,k) is
`(1-x)^(-N) sum[u≥0] binom(N-1,u)^2 x^u`.
Multiplying the coefficient expansions just established gives, with
q=floor(k/p) and u=k-pv in the term indexed by v,
```
T(N-1,k) ≡ sum[v=0..q] c_v {
          f_u (1-2N H_p(u)) + N sum[1≤h≤u, p∤h] f_(u-h)/h }
                                                        mod p^(2e). (3)
```

Let m=floor(u/p). For each summand in the inner sum,
`f_(u-h)=a_m-sum[floor((u-h)/p)<j≤m](a_j-a_(j-1))`.
For a fixed j in 1..m, the condition is exactly `h>u-pj`;
the endpoint u-pj is nonnegative. Swapping the finite sums therefore
gives the residual after subtracting (f_u H_p(u)) as
```
-sum[j=1..m](a_j-a_(j-1)) sum[u-pj<h≤u, p∤h] 1/h.
```
Each product has valuation at least
`max(0,e-1-v_p(j))+1+v_p(j) ≥ e`.
When m=0 the residual is empty. Substitution into (3) gives
`sum[v=0..q] c_v f_(k-pv)(1-NH_p(k-pv))` modulo p^(2e).
For v≥1, `H_p(k)-H_p(k-pv)` is a unit sum over a length-pv interval.
After multiplying by c_v its valuation is at least e by the same
calculation. For v=0 there is no change. Thus H_p(k-pv) can be replaced
by H_p(k) in all terms. The remaining sum
`sum[v=0..q] c_v a_(q-v)` is T(M-1,q) by its positive definition.
This proves (1) at every stated endpoint.

## 4. Cartier descent and the ordinary unit shell

The exact outer product in D_N(k) is
`(-1)^(N-1) prod[1≤h≤k] (1-N/h)(1+N/h)^2`.
Separating multiples of p gives the lower outer product at q, since
N and M have the same parity. The remaining product is
`1+NH_p(k) mod p^(2e)`; multiplication with (1) cancels the linear
term. The argument works for k<N; for k≥N both D's vanish. This
proves (2). In particular the scaled case k=pq is no exception.

Write the k-th ordinary summand as
```
W_N(k)=(-1)^(N+k) binom(N,k) binom(N+k,k)^2 T(N-1,k).
```
For p∤k its exact relation to D_N is
`W_N(k)=N D_N(k)/(k-N)`, since 1≤k<N. From (2) it follows that
```
W_N(k) ≡ (N/k + N^2/k^2) D_M(floor(k/p)) (mod p^(3e)).        (4)
```

For p≥5, on a complete aligned block ((L p^s,(L+1)p^s])
with s≥1 the sums of unit reciprocals and of unit reciprocal squares
have valuations ≥2s and ≥s respectively. For squares, residues form
the whole unit group mod p^s and scaling by 2 leaves it invariant.
Since 4-1 is a p-unit, the square sum vanishes mod p^s. For reciprocals,
pair h with ((2L+1)p^s-h) within the units. If C=(2L+1)p^s,
then the pair contributes (-C/h^2) modulo p^(2s). One representative
from each pair has reciprocal-square sum zero modulo p^s: its double
is the complete reciprocal-square sum modulo p^s. This proves the
reciprocal bound.

For a=1,2, start with the weighted sum of k^(-a) over 1≤k≤N and
p∤k, using the D_M weight in (4). At scale s it is constant on each
aligned p^s block with weight `D_(N/p^s)(floor(k/p^s))`.
When s<e, (2) replaces the weight by the next coarser one
modulo p^(2(e-s)). The error after summing one block has valuation
at least `2(e-s)+2s=2e` for a=1 and `2(e-s)+s≥e` for a=2.
The final scale s=e gives the same respective valuations by the
unweighted block estimates. All blocks are complete since p^e divides
N; a boundary endpoint is either not summing or is a multiple of p.
Multiplying by N and N² in (4) therefore yields
```
sum[1≤k≤N, p∤k] W_N(k) ≡ 0  (mod p^(3e)),  p≥5.             (5)
```

## 5. The signed row and harmonic blocks

Bajaj's signed row, equation (35) of the companion note, is
```
T(N−1,k) = Σ_{j=0}^k (−1)^(k−j) binom(N−1,k−j) binom(N+j−1,j)^2.   (6)
```

For a direct derivation, let `m=N−1` and differentiate
`x^m(1−x)^(−m−1)` exactly m times, dividing by m!. The coefficient of
`x^j` in the result is `binom(m+j,m)^2`. The product rule expresses the
same result as
```
Σ_{h=0}^m binom(m,h) binom(m+h,h) x^h (1−x)^(−m−h−1).
```
After multiplication by `(1−x)^(2m+1)` this is a polynomial of degree at
most m. Its coefficient of `x^j` for `0≤j≤m` is
`binom(m,j) Σ_{h=0}^j (−1)^(j−h) binom(j,h) binom(m+h,m)`.
The inner sum is the j-th forward difference at zero of `binom(m+h,m)`,
which Pascal's rule gives as `binom(m,m−j)=binom(m,j)`. It follows that
multiplying the differentiated series by just `(1−x)^m` gives the
positive generating series in §3. This is (6).

Write `H_{a,p}(u)=Σ_{1≤h≤u, p∤h} h^(−a)` and set `v_p(0)=∞`. For
`g≥1`, §4 gives `v_p(H_{1,p}(p^g))≥2g` and
`v_p(H_{2,p}(p^g))≥g`. For any integer `a≥1` the weaker bound
`v_p(H_{a,p}(p^g))≥g−1` follows by induction. Modulo `p^(g−1)`
each class modulo `p^(g−1)` contributes p equal summands. The base
case `g=1` is integrality.

If `A≥0`, `p|A` and `J>0` with `g=v_p(J)≥1`, then
```
v_p(Σ_{A<h≤A+J, p∤h} 1/h) ≥ g+min(g,v_p(A)).                     (7)
```
For length `p^g`, expand the sum as
`Σ_{b≥0} (−A)^b H_{b+1,p}(p^g)`. The constant term has valuation at
least `2g`, the linear term at least `g+v_p(A)`, and higher terms at
least `g−1+2v_p(A)≥g+v_p(A)`. If A=0 only the constant term remains.
For general J, split into blocks of length `p^g`; each start has
valuation at least `min(g,v_p(A))`. Also, an initial interval whose
length is a multiple of `p^g` has first and second reciprocal
moments of valuations at least `2g` and `g`, by aligned subdivision.

## 6. Higher scaled-row precision

For `p≥5`, `N=pM`, `e=v_p(N)` and a positive multiple k of p, put
`F=min(e,v_p(k))`. We prove for all such k, including k>N, that
```
T(N−1,k) ≡ (1−N H_p(k)) T(M−1,k/p) (mod p^(2e+F)).                (8)
```

**Unit indices j in (6).** The summand is `N² j^(−2) V(j)`, where
```
V(j) = ∏_{1≤h≤k−j}(1−N/h) ∏_{1≤h<j}(1+N/h)^2.
```
This is an integer since its factors are
`(−1)^(k−j) binom(N−1,k−j)` and `binom(N+j−1,j−1)^2`.
For `1≤s≤F`, V(j) is constant modulo `p^(e−s+1)` on unit indices
within any aligned block of length `p^s`. Indeed, for two such indices
`j_1<j_2`, the changed factors use `j_1≤h<j_2` and
`k−j_2<h≤k−j_1`. As `p^s|k`, neither interval includes a
multiple of `p^s`. Every changed factor is therefore a unit
congruent to 1 modulo `p^(e−s+1)`; a common zero factor poses no
problem.

At scale F, replace the weight in each block by a representative unit
weight. The weighted reciprocal-square sum is divisible by `p^F` by
§4. Refine down one scale at a time, using the actual j at scale zero.
Each change from scale s to s−1 is constant on a child block and has
weight difference of valuation at least `e−s+1`. The child
reciprocal-square sum has valuation at least `s−1` (zero as a bound
for singleton blocks), so the refinement error has valuation at
least `e≥F`. All blocks are complete because `p^F|k`; their
endpoints are not unit indices. Thus the unit j contribution in
(6) vanishes modulo `p^(2e+F)`.

**Multiples j of p in (6).** For `j=pv>0`, separate the multiples of
p in the two products defining V(j) and use `N/j=M/v`. The summand is
exactly the lower signed summand L for v in `T(M−1,k/p)`, times a
product U of unit factors. This factorization also holds with j=0
by omitting the second product and its leading ratio. For `j>0`,
`g=v_p(j)` gives
```
v_p(L) ≥ 2 max(0,e−g),                                           (9)
```
because `binom(M+v−1,v)=(M/v)binom(M+v−1,v−1)` is squared and the
other factor is integral.

The linear term of U is `N(2H_p(j)−H_p(k−j))`, as the positive j
endpoint is a nonunit. After changing it to `−NH_p(k)`, the error
inside the factor N is `2H_p(j)+H_p(k)−H_p(k−j)`. The first term has
valuation at least `2g`, and (7) gives the difference valuation at
least `g+min(g,F)`, since `v_p(k−j)≥min(g,F)`. After including N
and L the error thus has valuation at least
```
e + 2 max(0,e−g) + g + min(g,F) ≥ 2e+F.
```
Indeed, for `g≤F` the left side is `3e`; for `F<g<e`
it is `3e−g+F`; for `g≥e` it is `e+g+F`. If j=0 the
linear term is exactly `−NH_p(k)`.

Writing the unit factors as `1+N b_h` with repetitions, the
coefficient of N² is `((Σ b_h)^2−Σ b_h²)/2`. The initial unit
intervals ending at j and k−j have first and second reciprocal
moment bounds giving this coefficient valuation at least
`min(g,F)`. Empty intervals contribute zero. Together with (9)
this gives the required F, because if `g<F` then
`2(e−g)+g≥F`. At j=0 the coefficient has valuation at least F
directly from the interval ending at k. Terms of degree at least
three in N have valuation at least `3e≥2e+F`. Therefore each
nonunit j term is congruent to `L(1−NH_p(k))` modulo `p^(2e+F)`.
Summing these terms and the vanishing unit part proves (8).

## 7. The scaled ordinary summands

Let `0<k≤N` with `p|k` and put `q=k/p`. Use
```
binom(N,k)   = (−1)^(k−1)(N/k) ∏_{h=1}^{k−1}(1−N/h),
binom(N+k,k) = ∏_{h=1}^k (1+N/h).
```
Separate multiples of p in all three products in the outer
coefficient of `W_N(k)`. Since `N/k=M/q` and the signs agree for
odd p, the lower coefficient is exactly the integer
`C_M(q)=(−1)^(M+q)binom(M,q)binom(M+q,q)^2`.
This holds even if `v_p(k)>e` or k=N; no ratio involving k−N
is used. The unit factors in the two endpoint ranges are identical
as sets since k is a nonunit. The unit-factor product has linear term
`NH_p(k)`, quadratic coefficient of valuation at least F by the
two aligned moment bounds, and higher-degree terms of valuation at
least `3e`. It is therefore `1+NH_p(k)` modulo `p^(2e+F)`.

Multiply with (8) to cancel the linear terms. The cross term has
valuation at least `2e+F` since `v_p(H_p(k))≥2F`. The difference
of the actual summands has valuation at least `2e+F+v_p(C_M(q))`.
Here `v_p(C_M(q))≥max(0,e−v_p(k))=e−F` by
`binom(M,q)=(M/q)binom(M−1,q−1)` when the lower bound is positive.
Thus each scaled term agrees modulo `p^(3e)`, including k=N.
At k=0 the terms are exactly equal, since they are `(−1)^N` and
`(−1)^M`. Adding the scaled terms and the unit shell (5) proves
the ordinary tower.

## Attribution and replay

- OEIS [A376466](https://oeis.org/A376466), Peter Bala, revision 12
  (authoritative oeisdata blob `e0a00dc5f0a9e89329fc55f3b2d173c536bd13b2`),
  contains the two conjectures.
- Bajaj's related results supply the negative-row representation (35),
  the shifted counterexample, and the quadratic Cartier / reciprocal
  shell framework. The prior article left the scaled Cartier
  boundary unresolved. The present proof proves the uniform
  quadratic comparison, the necessary stronger scaled-row precision,
  and the actual scaled-term comparison explicitly.
- The odd-prime quadratic result includes p=3; the stronger
  scaled-row conclusion fails there, for example N=6,k=3 where the
  difference in (8) is 9 modulo 27. No p=3 cubic tower is claimed.

```sh
python3 check.py | diff -u replay.txt -
```
The stdlib checker uses both the positive and signed binomial row
formulas, checks the stronger scaled-row precision (including k>N),
and compares every scaled ordinary summand and the full unit shell
in its stated finite boxes. The proof above is all-index. The independent Node checker uses
the Newton-basis formula instead, and checks 2,117 uniform rows,
351 strengthened rows, 335 scaled summands and 16 complete towers:

```sh
node check-independent.cjs | diff -u independent.out -
```
