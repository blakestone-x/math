# A250582: proof of Hardin's empirical recurrence

## Theorem and source

For the sequence in [OEIS A250582](https://oeis.org/A250582), the recurrence printed as empirical by R. H. Hardin (November25,2014) is valid for every n>=20:

    a(n)=8a(n−1)−20a(n−2)−5a(n−3)+113a(n−4)−184a(n−5)
         −13a(n−6)+366a(n−7)−407a(n−8)+49a(n−9)+244a(n−10)
         −210a(n−11)+59a(n−12)+7a(n−13)−7a(n−14)+a(n−15).

It fails at n=19, with left side minus right side equal to5. Thus20 is the least permanent onset for this particular recurrence. We do **not** claim that order15 is minimal.

This is an exact, finite computer-assisted transfer proof, not Lean. The method is standard; the recurrence and sequence belong to Hardin. On December11,2026 the canonical page still labels this formula empirical. Searches of main in blakestone-x/math and lefttosolve2/open-math-agents found no A250582 result; targeted web searches for the A-number, recurrence and defining monotonicity found no proof. This records the search scope, not a guarantee that no unpublished or unindexed proof exists. The source has no linked author proof.

## 1. Exact local condition and transfer matrix

The objects are ordered binary arrays with n+1 rows and **eight columns**. For every adjacent pair of columns, the horizontal pair maximum is nondecreasing down rows; for every adjacent pair of rows, the vertical pair minimum is nondecreasing across columns. No wraparound, quotient by symmetry or boundary padding is imposed.

Equivalently, every 2x2 subarray, written in row-major order (p,q,r,s), satisfies

    max(p,q)<=max(r,s),       min(p,r)<=min(q,s).       (1)

Adjacent inequalities imply the full monotonicity in each direction by transitivity. The six forbidden row-major patterns are 0100,1000,1010,1011,1100,1110.

Encode a row r by the integer sum_(j=0)^7 r_j 2^j, where j increases from left to right. There are256 states. Define M_(b,a)=1 if appending row b below row a satisfies (1) at all seven adjacent column positions, and0 otherwise. Exactly1428 ordered row pairs are allowed. Let v_0 be the all-ones column vector in Z^256, and v_n=M^n v_0. Inductively, v_n(b) is the number of valid arrays of n+1 rows whose last row is b, because each extension adds precisely the seven newly relevant 2x2 tests. Thus

    a(n)=1^T v_n,   n>=1.

For algebra only, extend by a(0)=256, the number of unrestricted single rows.

## 2. A sparse exact invariant proves the recurrence forever

Let

    q=(1,−8,20,5,−113,184,13,−366,407,−49,−244,210,−59,−7,7,−1)

and w_n=sum_(j=0)^15 q_j v_(n−j), for n>=15. Matrix linearity gives w_(n+1)=M w_n. The attached standalone integer checker verifies the following exact identity after computing only v_0,...,v_20:

    w_20=−e_85−e_170+e_234+e_245−e_251−e_252+e_254+e_255=:w,
    M w=w.                                             (2)

Here e_t is the unit column vector at row-mask t; all other coordinates are zero. The sum of the eight displayed coefficients is0. Therefore by induction w_n=w for every n>=20, and

    sum_(j=0)^15 q_j a(n−j)=1^T w_n=0

for every n>=20, exactly the claimed recurrence. The checker additionally gives the scalar residuals at n=15,...,19 as115,53,−60,−10,5. In particular n=19 cannot be included.

The crucial certificate is the entire256-coordinate identity (2), not agreement of some initial scalar terms. It is reproducible from the local definition with integer additions only, without guessed characteristic polynomials, numerical ranks, or a minimal-polynomial assumption.

As a second, independent finite-to-infinite certification route, the checker also verifies scalar residuals vanish for all256 positions n=20,...,275. Each residual is 1^T M^(n−20) w_20. By Cayley–Hamilton, this scalar sequence obeys the monic degree256 characteristic recurrence of M, regardless of whether its true order is smaller. A block of256 zero initial values consequently forces every later value zero. The sparse fixed-vector certificate already proves the result without invoking this second route.

## 3. Rational generating function

With the artificial a(0)=256 and F(x)=sum_(n>=0) a(n)x^n, the same theorem gives F=P/Q, where Q has coefficient vector q above and P, in ascending order of degree, is

    (256,−620,−2295,7114,4134,−27271,11784,37632,−38590,−9042,
     25142,−6090,−2475,−400,620,115,53,−60,−10,5).

Indeed coefficients of QF up to degree19 are those listed, by finite convolution, and all higher coefficients vanish by the theorem. The ordinary series with OEIS offset1 is P/Q−256. This is not claimed to be a reduced rational expression.

## 4. Exact replay

Run `python check.py` (Python3 standard library only). The checker builds the transition graph in two independent ways: directly via max/min on all65536 row pairs, and via the explicit six forbidden 2x2 patterns. It checks all24 printed terms, every coordinate in (2), the256-zero Cayley–Hamilton window, the onset residuals and the generating-function numerator. It also compares transfer counts against literal enumeration for all binary grids of dimensions h,w with h*w<=16 and h,w<=4. Finite validations establish the stated matrix identities; the induction above supplies the unbounded conclusion.
