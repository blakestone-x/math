# A401329: exact prime-pair restrictions and a 166-billion conditional height barrier

## Scope and definitions

Let D(n) be the largest proper positive divisor of n>=2 and let T(n)=n+D(n)-D(n+1). Consider a cycle of **exact period five**. We use the previously verified theorem that every such cycle has exactly three even states and two odd states. A standalone proof/checker for that dependency is `proof5scope.md` / `check5scope.py` in the preceding period-five packet; its checker uses only Python's standard library. The present theorem does not prove that the known five-cycle is unique or resolve the Six-Trap Conjecture.

For an even state e, its **selector** is p(e)=the least prime divisor of e+1. For an odd state o, its selector is p(o)=the least prime divisor of o. All selectors are odd primes. Let p0,p1,p2 be the selectors of the three even states; let r<=s be the sorted selectors of the two odd states. Define

    Δ = 27(r+2)(s+2) - 32rs = -5rs+54r+54s+108.

### Unconditional assertions

Every exact five-cycle satisfies:

1. Δ>0; indeed Δ is an odd integer and hence Δ>=1.
2. Either r is3,5,or7 (with no upper bound on s imposed by this test), or (r,s) belongs to the following **145 finite pairs**, with s prime and s>=r:

| r | largest permissible s | number of pairs |
|---:|---:|---:|
|11|701|122|
|13|73|16|
|17|31|5|
|19|23|2|

3. Each even selector satisfies the strict inequality

    p_i > 18(r+2)(s+2)/Δ.                         (1)

For the critical pair (r,s)=(11,701), Δ=1, so every even selector is at least164503. In particular the cycle minimum is at least164502. These conclusions do **not** assume that any prime-factor input is composite.

### Additional assertion under a separate hypothesis

**Only if all three numbers e+1 belonging to the even states are composite**, the critical pair (11,701) forces the cycle minimum to be at least

    166,864,897,080.

There is no additional assumption on the two odd states in this conditional assertion. If any one of the three even-state successors e+1 is prime, the conditional bound is not asserted. The checker supplies corresponding conditional bounds for all145 finite pairs. Examples:

| (r,s) | unconditional minimum even selector | minimum cycle state if all three even-state successors are composite |
|---|---:|---:|
|(11,701)|164503|166864897080|
|(11,691)|14747|1340357280|
|(13,73)|2897|51661872|
|(17,31)|179|189516|
|(19,23)|53|16128|

These are necessary bounds, not constructions. The displayed conditional minimum is sharp for the particular prime-cap upper-bound test below, **not claimed sharp for actual cycles**.

## 1. The affine product condition

For an even state x with selector p,

    T(x)=(3/2-1/p)x-1/p.

For an odd state x with selector q,

    T(x)=(1/2+1/q)x-1/2.

All five branches have form a*x-b with a>0 and b>0. Their composition is A*x-B with B>0. A positive periodic state therefore requires A>1. Since every even slope is strictly less than3/2,

    1 < A < M := 27(r+2)(s+2)/(32rs).

Thus Δ>0. For odd r,s the first term27(r+2)(s+2) is odd and32rs is even, so Δ is odd. The inequality is strict; no equality case has been silently admitted.

The function (q+2)/q decreases with q. If r>=23, then s>=23 and

    M <= (27/8)*(25/46)^2 = 16875/16928 < 1,

a contradiction. The remaining possible small odd prime values of r are3,5,7,11,13,17,19. Rewriting Δ>0 gives

    (5r-54)s < 54r+108.

For r=3,5,7 the coefficient5r-54 is negative and Δ is positive for every s>=r. For r=11,13,17,19 the upper bounds on s are respectively702,810/11,1026/31,1134/41, all **strict**. Restricting to primes yields the table above; exact enumeration gives122+16+5+2=145.

Holding one even selector p_i visible while bounding the other two even slopes strictly by3/2 gives

    1 < A < M*(1-2/(3p_i)).

Solving this strict inequality yields (1). For (11,701),

    27*13*703=246753, 32*11*701=246752,
    Δ=1, 18*13*703=164502.

The integer164503 is prime, so it is the least permissible even selector. The cyclic minimum is even, since an odd state strictly decreases under T. Its successor integer e+1 is at least its least prime factor, giving the unconditional minimum164502.

## 2. The conditional prime-cap bound

Now impose the stated additional hypothesis: each of the three even-state successor integers is composite. Let m be the minimum cycle state; it is even. List the even states in their cyclic order beginning at m as e0=m,e1,e2. Even moves increase by less than a factor3/2, while odd moves decrease. Consequently

    e_j <= floor((3/2)^j*m),      j=0,1,2.

A composite positive integer with least prime divisor p is at least p^2. Thus

    p_j <= sqrt(e_j+1) <= sqrt(floor((3/2)^j*m)+1).

Let Q_j(m) be the largest odd prime not exceeding the final square-root bound. If no such prime exists then no cycle under this hypothesis exists; the checker harmlessly uses2 as a relaxation in that tiny range. Each even slope increases with its selector. Therefore

    A <= U_{r,s}(m)
       := [(r+2)(s+2)/(4rs)] * product_{j=0}^2 (3Q_j(m)-2)/(2Q_j(m)).

Periodicity requires U_{r,s}(m)>1. The function U is nondecreasing in the integer m and tends to M>1. Its first admissible **even** m can therefore be found with exact doubling and binary search. To certify a resulting bound L, it suffices to check U(L-2)<=1<U(L); monotonicity then excludes every smaller even minimum, with no finite-height extrapolation.

For (r,s)=(11,701), the resulting L is166864897080=408491^2-1. The exact caps are:

    at L-2: (408479,500287,612727),
    at L:   (408491,500287,612727).

After multiplying by the positive denominator32rs*product(Q_j), the numerator-minus-denominator differences are respectively

    -938904062127,   +542453137341.

This proves the conditional bound for every possible cycle height. `finite-pairs.csv` records the exact analogues for all145 finite pairs. No cycle existence at those boundaries is asserted.

## 3. Reproduction, dependencies and prior work

Run `python3 check.py` in this folder. It uses exact integers, fractions, trial-division primality, and the Python standard library only; it regenerates `finite-pairs.csv`. The executed output is frozen in `replay.txt`.

Run `python3 audit.py` for a separately implemented sieve/Fraction audit of the critical pair and the145-pair count. It imports nothing from the main checker. Its executed output is `audit-replay.txt`. The two implementations agree on the critical arithmetic, prime caps and sign change.

The sole preceding mathematical dependency is the already verified exact-five parity classification. The present proof includes its own branch formulas and all new inequalities. It does not depend on the unfinished searches for EEEOO/EEOEO, the earlier experimental all-composite search, or Washington's billion-start census.

Primary source and credit: Adrien Washington, *The Six-Trap Conjecture*, Version1.0, https://doi.org/10.5281/zenodo.23357210 ; https://oeis.org/A401329 . The public source head was rechecked unchanged at `a65d45d934bb6836981e3ccfbe28ae9a44aca365`. The inspected primary files are `RESEARCH_NOTE.md`, `KNOWN_RESULTS.md`, and `SIX_CYCLES.md` at https://github.com/adrienlwashington/six-trap-conjecture . Washington supplies the recurrence, observed cycles, elementary parity-direction facts, and a reported billion-start census. The latter is finite evidence and is not used in this proof. No prior specific critical-pair bound was identified in those inspected public documents; historical originality beyond that search is not certified.
