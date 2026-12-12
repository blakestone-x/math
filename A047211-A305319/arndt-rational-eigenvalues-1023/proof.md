# Complete rational-eigenvalue classification for Arndt matrices

## Scope and provenance

Let M_n(i,j)=1 if i+j>n or i+j=n-1, and 0 otherwise, with indices 1..n.
For every n>=1 its rational eigenvalues are exactly as follows:

* +1, simple, when n=0,1,3 modulo 10;
* -1, simple, when n=5,6,8 modulo 10;
* none when n=2,4,7,9 modulo 10.

Consequently, for n>=2 the characteristic polynomial is reducible whenever
n=0,1,3 modulo 5. In those cases its unique rational linear factor occurs
exactly once; the quotient has no rational roots. For n=2,4 modulo 5 the
whole polynomial has no rational roots. **Irreducibility of those remaining
polynomials, or of the quotients in the other classes, is not proved.**

This is an all-index structural result, not a full solution of the
Arndt irreducibility conjecture. No Lean kernel proof is claimed.

Primary sources checked on 2026-12-11:
* https://oeis.org/A047211 : Joerg Arndt's 2011 conjecture, tested through 177.
* https://oeis.org/A305319 : Gheorghe Coserea's 2018 characteristic-polynomial
  recurrence and generating function. Our proof below does not assume either.
* https://math.stackexchange.com/questions/1699487/a-conjecture-concerning-the-irreducibility-of-characteristic-polynomials-of-arnd
  : John M. Campbell's 2016 original question; F. C.'s 2021 comment reports
  empirically that every reducible example through 200 has a factor x+1 or x-1.
  The observed linear factors are therefore **not newly discovered here**.
* https://github.com/lefttosolve2/open-math-agents/blob/main/proofs/oeis-a047211.lean
  : existing proof refutes only the n=1 version (a degree-one exception).
* https://github.com/lefttosolve2/open-math-agents/blob/main/statements/oeis-a305319.lean
  : faithful n>=2 conjecture remains `sorry` in the inspected file,
  blob 40cf6e65acd6269baca55eabfa0094a7a2fe5172.

The exact classification and independent proof below are the contribution;
no comprehensive literature originality claim is made.

## 1. The determinant is a unit

Let J reverse coordinate order and T=M_n J. Then T has 1 on and below its
main diagonal, 1 on its second superdiagonal, and zero elsewhere. Let L
be the lower shift matrix. Multiplying T on the left by D=I-L subtracts
each preceding row from the next. DT is upper triangular with all diagonal
entries 1: its second superdiagonal is 1, its first superdiagonal is -1
except for the first entry, which is 0. Thus det T=1, and

    det M_n=(-1)^(n(n-1)/2).

Every rational eigenvalue of the integral matrix M_n is an integer, since
its characteristic polynomial is monic. Its constant coefficient is a unit,
so the rational-root theorem restricts it to +1 or -1.

## 2. Interior transfer for these two possible eigenvalues

Fix lambda in {+1,-1} and suppose M_n v=lambda v. Put v_0=0. Subtracting
row i-1 from row i gives, for 2<=i<=n,

    lambda (v_i-v_(i-1)) = v_(n+1-i)-v_(n-i)+v_(n-1-i),                 (1)

where out-of-range lower coordinates are zero. For 3<=i<=n-3 set j=n+1-i.
Subtract the equation (1) at i+1 from the equation at i. Its right side is
u_j-u_(j-1)+u_(j-2), where u_k=v_k-v_(k-1). Multiply by lambda and apply
(1) at j,j-1,j-2 (all between 2 and n). Since lambda^2=1, the result is

    2v_i-v_(i-1)-v_(i+1)
      =v_(i+2)-2v_(i+1)+3v_i-2v_(i-1)+v_(i-2).

Hence

    v_(i+2)-v_(i+1)+v_i-v_(i-1)+v_(i-2)=0.                          (2)

For n>=6 this determines v_1,...,v_(n-1) from their first four values.
The characteristic polynomial of (2) is

    t^4-t^3+t^2-t+1,  whose product with t+1 is t^5+1.

Thus the infinite sequence w obtained by continuing those four values by
(2) satisfies w_(i+5)=-w_i, is 10-periodic, and has zero sum over every
10 consecutive terms. Every possible eigenvector has the form

    v=(w_1,...,w_(n-1),z),

with just five parameters (w_1,w_2,w_3,w_4,z). This is a necessary condition;
we impose the original eigen-equations next, so no spurious solutions remain.

## 3. A finite exact boundary classification

For rows 1<=i<=n-2 the original eigen-equation on this five-parameter
space is

    z + sum_(j=n+1-i)^(n-1) w_j + w_(n-1-i) - lambda w_i = 0,          (3)

with an empty sum when i=1. The last two rows are

    z+sum_(j=2)^(n-1) w_j-lambda w_(n-1)=0,
    sum_(j=1)^(n-1) w_j+(1-lambda)z=0.                              (4)

If i is increased by 10 while remaining <=n-2, (3) is unchanged, because
w is 10-periodic and the added block sums to zero. Increasing n by 10 also
leaves the coefficients of rows 1..10 and of the two equations (4)
unchanged: the added complete blocks sum to zero and all endpoints have
the same residues. Therefore for n>=12 the entire original eigenproblem
is equivalent to a 12-by-5 rational system determined solely by n modulo 10.
Use representatives n=12,...,21. Exact row reduction gives the following
nonzero kernels; every omitted (residue,lambda) pair has rank 5.

| n mod 10 | lambda | generator (w1,w2,w3,w4,z) |
|---|---|---|
| 0 | +1 | (2,0,-1,1,1) |
| 1 | +1 | (1,1,0,0,1) |
| 3 | +1 | (1,-1,-1,1,0) |
| 5 | -1 | (-2,0,1,-1,1) |
| 6 | -1 | (-1,-1,0,0,1) |
| 8 | -1 | (1,-1,-1,1,0) |

Each displayed kernel has dimension exactly one. The finite row reductions
are reproducibly certified by `check.py`, using only Python rational arithmetic,
with the matrices constructed literally from (3)-(4), equivalently from M_n
on the five basis vectors. Dimensions 1..11 are checked directly from M_n;
they give the same residue rule. These finite exact calculations complete
the all-index proof because the preceding reduction covers every n>=12.

Finally M_n is real symmetric. The spectral theorem equates its algebraic
and geometric eigenvalue multiplicities, so every displayed rational root
is simple. This proves the stated classification and reducible direction.

## Replay and dependencies

Run `python3 check.py` with standard-library Python >=3.8. No network,
CAS, downloaded data or other local file is used. `replay.txt` records the
expected deterministic output. Beyond the exact 20 boundary systems and
22 small kernels, the checker validates the compression directly for all
12<=n<=111 and both signs. This last finite range is a diagnostic, **not**
the basis for extrapolation: the periodic-transfer proof supplies that step.
