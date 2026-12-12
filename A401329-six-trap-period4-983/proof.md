# A401329: effective finiteness at every fixed period and the unique 3-cycle

**Status.** Classical theorem with an exact, reproducible computer-assisted period-three corollary. Not Lean-formalized. The Six-Trap Conjecture itself remains open. The 3-cycle was already discovered by Adrien Washington; the contribution here is an all-height uniqueness argument, not a new cycle.

## Definitions and theorem

For n >= 2, let p(n) be its least prime divisor and D(n)=n/p(n). Set

    T(n) = n + D(n) - D(n+1).

1. For every positive integer k, an algorithm terminates with a finite bound on every state of every cycle whose period divides k. Consequently, there are only finitely many cycles of any specified period, and they can all be computed exactly.
2. The unique cycle of exact period three is

    5182 -> 7700 -> 8983 -> 5182.

The first assertion is NOT finiteness of the total set of cycles, and supplies no universal upper bound on their periods or any proof of eventual capture of nonperiodic orbits.

## 1. Exact affine branches

If x is even, q=p(x+1) is an odd prime and

    T(x) = E_q(x) = (3/2 - 1/q)x - 1/q.

If x is odd, q=p(x) is an odd prime and

    T(x) = O_q(x) = (1/2 + 1/q)x - 1/2.

Both branches map the positive-integer domain n≥2 to itself: D(n)≥1 and D(n+1)≤(n+1)/2 give T(n)≥(n+1)/2, hence T(n)≥2. Write each branch as a*x-b. Always 0<a<=3/2 and 0<b<=1/2. Composing k branches gives

    T^k(x) = A*x - B,   A=product(a_i),   0<B<=(3/2)^k-1.

Thus a periodic state requires A>1 and

    x = B/(A-1) <= ((3/2)^k-1)/(A-1).                 (1)

Using arbitrary odd primes, without imposing least-factor or orbit-consistency conditions, only enlarges the possibilities and hence is valid for an upper bound.

## 2. Why A stays uniformly away from 1 at fixed k

The possible slopes of an even branch form the compact set

    {3/2-1/q: q odd prime} union {3/2},

and odd slopes form

    {1/2+1/q: q odd prime} union {1/2}.

Compactness follows because any unbounded sequence of distinct primes tends to infinity, whereas a bounded sequence has a constant subsequence. In either set every member is a rational with odd numerator and denominator twice an odd integer, before cancellation. This includes the limiting slopes 3/2 and 1/2. A product of k such members has odd numerator and denominator divisible by 2^k, so it cannot equal 1.

For any specified parity word, the continuous product on the compact Cartesian product of these slope sets therefore has positive distance from 1. There are finitely many parity words, so a positive separation delta_k works for all of them. Equation (1) proves a finite state bound.

The argument concerns a fixed k: delta_k is not asserted to have a positive lower bound as k grows.

## 3. Effective rational partition, with termination proof

The following exact algorithm computes such a bound without a nonconstructive compactness oracle. Each prime variable is either fixed at an odd prime p, or ranges over all odd primes >=p. A tail interval has slope enclosure

    E-tail: [3/2-1/p, 3/2],
    O-tail: [1/2, 1/2+1/p].

A fixed variable has its exact singleton slope interval. Let L,U be the products of lower and upper endpoints.

- If U<1, the box contains no cycle.
- If L>1, record the state bound ((3/2)^k-1)/(L-1).
- Otherwise select a nonfixed variable with greatest slope-interval width (first index resolves ties). Partition its prime tail into the singleton p and the tail beginning at the next odd prime. Recurse on both children.

All arithmetic is rational. Endpoint products cannot equal 1, for the same parity-of-numerator reason used above; a fully fixed box must terminate.

For completeness, this algorithm terminates, not merely when the supplied finite replay happens to finish. Suppose its finitely branching recursion tree were infinite. It would have an infinite path. Along that path, a coordinate either eventually becomes fixed, or its tail lower bound tends to infinity. To see the latter assertion, a tail retaining a positive width cannot be ignored forever by the greatest-width selection rule: every coordinate split infinitely often has width tending to zero, and there are only finitely many coordinates. Hence all slope intervals along the path shrink to single values in the compact sets in Section 2. Their product tends to a number other than 1. Eventually both product endpoints are on the same side of 1, forcing termination of that path, a contradiction. Thus the tree is finite. Its finitely many recorded bounds yield an effective universal state bound. Running the ordinary integer map through that bound enumerates its periodic states.

## 4. Explicit period-three certificate

For odd x>=3, T(x)<x; for even x>=4, T(x)>x. These follow immediately from the branch formulas (q>=3). Also T(2)=2. Thus a nonconstant three-cycle has both parities. Up to rotation its parity word is EEO or EOO.

Applying the algorithm above with k=3 and numerator bound (3/2)^3-1=19/8 gives:

| Word | Visited boxes | Terminal boxes | Largest split prime | Universal bound on initial state |
|---|---:|---:|---:|---:|
| EEO | 4303 | 2152 | 4139 | 20,368,019/3 |
| EOO | 15 | 8 | 13 | 2907 |

Every three-cycle therefore has an even state <=6,789,339. The supplied checker independently evaluates the original T, using a smallest-prime-factor sieve, at every even a from 4 through 6,789,339 and checks T^3(a)=a with three distinct states. It finds exactly the cycle (5182,7700,8983). The sieve extends through 15,276,014: T(x)<=3x/2-1 guarantees that the inputs needed to compute the first three iterates, including n+1 for each divisor lookup, lie in that range. All reported cycle edges are additionally verified by enumerating every proper divisor, independently of the sieve and affine formulas.

The finite enumeration is now exhaustive over all heights because of the preceding bound. No reliance on Washington's billion-seed computation is required.

## 5. Reproduction and provenance

Run `python3 check.py`. It uses only Python's standard library. `replay.txt` records the executed successful replay.

Primary source: Adrien Washington, *The Six-Trap Conjecture*, Version 1.0, 2026, https://doi.org/10.5281/zenodo.23357210 . Source repository pinned at commit `a65d45d934bb6836981e3ccfbe28ae9a44aca365`:

- https://github.com/adrienlwashington/six-trap-conjecture/blob/a65d45d934bb6836981e3ccfbe28ae9a44aca365/RESEARCH_NOTE.md
- https://github.com/adrienlwashington/six-trap-conjecture/blob/a65d45d934bb6836981e3ccfbe28ae9a44aca365/KNOWN_RESULTS.md
- https://github.com/adrienlwashington/six-trap-conjecture/blob/a65d45d934bb6836981e3ccfbe28ae9a44aca365/SIX_CYCLES.md
- OEIS: https://oeis.org/A401329

Washington already supplies the recurrence, the observed 3-cycle, parity direction, unique fixed point, and exclusion of period two. Those are not new claims here. The inspected primary documents give a finite billion-seed census, not the all-height exact-period-three classification proved above. No global historical originality claim is made. The latest available review tree of blakestone-x/math, `f64749b028d235abd6e252243e4a7213df250b07` (batch980), was checked recursively (not truncated) and has no paths matching A401329 or six-trap. A default-branch GitHub search for A401329 likewise returned no matches.
