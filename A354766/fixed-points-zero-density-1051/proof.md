# A354766: exact fixed points and zero density

## Statement and provenance
Let T(n) be one quarter of the number of ordered integer quadruples with sum n and sum of squares n², for positive n. Coordinates can be negative or zero. This is the normalization in the title and displayed values of https://oeis.org/A354766 (also /internal).

**Theorem.** T(n)=n if and only if n=m or n=2m, where every prime divisor of m is congruent to 1 modulo 3. The choice m=1 is allowed. Consequently these fixed points have natural asymptotic density zero, refuting the separate positive-density conjecture in the canonical comments.

We do not claim the multiplicativity or prime-power formulas as new. They are already established in the main-branch proof https://github.com/lefttosolve2/open-math-agents/blob/main/proofs/oeis-a354766.lean (inspected blob 08790778f0be87d7d766a5f73d0322b8c1b55b2d), with statement in statements/oeis-a354766.lean (blob f0613ba50c201bd5c32d4e5c7a028790394bb045). The associated prior work is https://github.com/lefttosolve2/open-math-agents/pull/84175, credited to @gitcommit90. That formal statement covers the multiplicativity and prime-power claims, not the separate density assertion. Entry-specific searches for density and fixed-point proofs found the canonical conjecture and this prior arithmetic proof, not a density result; this is a bounded search, not an exhaustive priority claim.

## Known arithmetic input
We use the established multiplicativity of T and, for primes p and a>=1,

    T(2^a)=2,
    T(3^a)=1+3+...+3^a,
    T(p^a)=p^a                         if p=1 mod3,
    T(p^a)=p^a+2(1+p+...+p^(a-1))      if p=2 mod3 and p odd.

Also T(1)=1, from the four permutations of (1,0,0,0). The prior proof cited above supplies these inputs. No unproved OEIS conjecture is being assumed. The separate elementary deduction below is the new scope of this packet.

## Exact classification
For every odd prime p and a>=1, T(p^a)=1 mod3. For p=3 or p=1 mod3 this follows immediately. For p=2 mod3 the expression is (-1)^a+2 sum_(j=0)^(a-1)(-1)^j, which equals1 modulo3. The factor at2 is2. Hence T(n) is never divisible by3. A fixed point cannot be divisible by3.

Write a prospective fixed point n=2^k m with m odd and coprime to3. Each odd-prime local factor of T(m) is odd, since it is an odd power plus an even integer. Thus v_2(T(n)) is0 when k=0 and1 when k>=1. Equality T(n)=n forces k=0 or1.

For these two possible k, T(2^k)=2^k. For an odd prime p dividing m, its local ratio T(p^a)/p^a is1 if p=1 mod3 and strictly greater than1 if p=2 mod3. Multiplicativity therefore gives T(n)/n=1 precisely when all prime divisors of m are1 modulo3. This proves both directions and covers n=1,2 explicitly.

## Elementary proof of density zero
Write S for the positive integers whose prime factors are all1 modulo3, including1. We first show that the sum of reciprocals of primes congruent to2 modulo3 diverges, without invoking a prime number theorem.

Let chi be the real character modulo3: chi(3j)=0, chi(3j+1)=1, chi(3j+2)=-1. For real s>1 the absolutely convergent Euler products give

    log zeta(s)-log L(s,chi)
       = 2 sum_(p=2 mod3) p^(-s) + O(1),

where the O(1) is uniform as s decreases to1. Indeed, the first-order term at3 is bounded and all terms of degree>=2 have absolute sum bounded by a constant times sum_p p^(-2). For real s>1, L(s,chi)>0, so the real logarithm is legitimate.

Moreover

    L(s,chi)=sum_(j>=0) [(3j+1)^(-s)-(3j+2)^(-s)].

For 1<=s<=2 each difference is positive and, for j>=1, at most 2/(3j+1)^2 by the mean value theorem. This proves uniform convergence down to1. The limit is finite and strictly positive (already the j=0 term tends to1/2). Thus log L(s,chi) stays bounded, while zeta(s) tends to infinity as s decreases to1. The displayed Euler-product identity implies sum_(p=2 mod3) p^(-s) is unbounded. If sum_(p=2 mod3) 1/p were finite this would be impossible by termwise domination. The reciprocal sum therefore diverges.

For any finite set P of primes2 modulo3, S avoids divisibility by every p in P. By the Chinese remainder theorem the set avoiding them has density product_(p in P)(1-1/p). Hence the upper density of S is at most this product. It tends to0 as P exhausts these primes, because log(1-1/p)<=-1/p. Therefore S has density0. The fixed-point set is S union 2S, whose counting function is bounded by #S up to X plus #S up to X/2, and so also has density0.

## Exact replay and limitations
Run `python3 check.py`; stdout should equal replay.txt. Python3.10+ standard library only; no network or third-party dependency. It checks all84 displayed canonical terms, independently enumerates literal quadruples for n<=150, and verifies the classification and the mod3/parity controls through100000. The literal enumerator loops over the first two coordinates, then solves the exact discriminant equation for the remaining two ordered coordinates, counting a double root once. Bounds follow from each coordinate having absolute value at most n.

Finite tests validate conventions and arithmetic, not the infinite density conclusion. The all-index classification follows from the credited prior arithmetic theorem; the analytic argument above proves density zero. No sharper counting asymptotic or Lean formalization of this new consequence is claimed.
