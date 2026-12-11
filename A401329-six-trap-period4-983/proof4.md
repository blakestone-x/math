# A401329: complete all-height classification of exact period four

**Theorem.** For T(n)=n+D(n)-D(n+1), where D(n) is the largest proper positive divisor of n>=2, the unique cycle of exact period four is

    54214 -> 70478 -> 82224 -> 106891 -> 54214.

This cycle was already discovered and recorded by Adrien Washington. The result here is all-height uniqueness, not discovery of the cycle. The Six-Trap Conjecture remains open; periods greater than four and unbounded orbits are not resolved. This is a classical computer-assisted proof, not a Lean formalization.

## Dependencies

The companion `proof.md` establishes the exact E/O affine branch formulas, the cycle equation x=B/(A-1), the universal bound B<=(3/2)^k-1, and a terminating exact rational prime-tail interval partition. `check4.py` imports only the elementary next-prime helper from `check.py`; it independently implements its own partition and does not rerun the period-three computation. Both use only the Python standard library.

Odd states strictly decrease, and even states other than the fixed point2 strictly increase. A four-cycle therefore has both parities; its parity word is, up to rotation, one of EEEO, EEOO, EOEO, EOOO.

## 1. Exact interval partition for k=4

Use the companion algorithm, with B<=65/16. Partition a prime tail p,p',... into the singleton p and the tail starting at p'. At each split select the largest slope-interval width, resolving ties by the first index. The exact replay yields:

| Word | Visited boxes | Leaves | Maximum state bound | Leaves with bound > 1,000,000 |
|---|---:|---:|---:|---:|
| EEEO | 3393 | 1697 | 10,778,235 | 6, all four primes fixed |
| EEOO | 162645 | 81323 | 169,206,766,755/23 | 152, each with exactly one prime tail |
| EOEO | 162655 | 81328 | 169,206,766,755/23 | 152, each with exactly one prime tail |
| EOOO | 1 | 1 | no possible cycle | 0 |

The EOOO exclusion also follows directly from (3/2)(5/6)^3=125/144<1. For the other words, every leaf not in the final column forces its initial state to be at most1,000,000. The remaining310 leaves are treated algebraically, with no arbitrary cutoff on their unfixed prime.

## 2. Exact single-tail elimination

In a high-bound leaf with no unfixed prime, calculate A,B exactly. The only possible initial state is x=B/(A-1); keep it only if it is an integer >=2, then check the actual recurrence and branch conditions.

For a leaf with one unfixed prime q, the slope and intercept of that one branch are affine in 1/q, and the other branches are fixed. Therefore the composed coefficients have the form

    A(q)=A0+A1/q,     B(q)=B0+B1/q.

These four rational constants can be calculated by composing the branches at formal reciprocal values0 and1. The value1 is only an algebraic evaluation, not a claimed admissible prime. Clearing positive denominators and removing a common integer factor gives integers u,v,w,z such that

    x = (u*q+v)/(w*q+z).

The coefficient w is nonzero: A0 is the limiting slope product with one prime tending to infinity, and the odd-numerator/even-denominator argument proves A0!=1. Write K=w*v-u*z. If x and q are integers, then

    W=w*q+z divides K,

because w(uq+v)-u(wq+z)=K. When K!=0, enumerate every positive and negative divisor W of K, retain q=(W-z)/w only if integral and no smaller than the tail's lower bound, and retain x=(uq+v)/W only if integral and >=2. This is an exhaustive finite superset: it is safe not to require q prime during this algebraic screen, since the actual least-prime conditions are checked afterward.

For completeness, if K=0, x is the constant u/w and may simply be checked in the original recurrence. No such constant leaf occurs in this replay.

The exact replay inspects108,896 signed divisors. The largest absolute determinant is526,285,386,840. It produces892 integer candidate instances, including245 with x>1,000,000. Every candidate is checked using independent trial division for the actual least prime factors, the specified branch's parity and fixed/tail prime conditions, exact return after four steps, and four distinct states. **None of these310 high-bound leaves supports an exact four-cycle.** Counts are instances across boxes, not claims that all candidates are distinct.

## 3. Independent bounded dynamics and final audit

It remains to test even initial states4 through1,000,000. A separately evaluated original map, using a smallest-prime-factor sieve, gives exactly

    (54214,70478,82224,106891)

up to cyclic rotation. Four distinct states are required, excluding lower periods. The sieve extends through3,375,002; the bound T(n)<=3n/2-1 ensures that every n and n+1 required for four transitions lies within it. Finally every edge of the returned cycle is checked by literally enumerating all proper divisors, independently of the sieve and affine formulas.

Every exact four-cycle has a representative in one of the four parity-word classes. Its prime tuple lies in a terminal partition box. It is either in the fully checked bounded range or in one of the exhaustively eliminated high-bound boxes. This proves uniqueness at all heights.

## Reproduction and prior work

Run `python3 check4.py` from the folder containing `check.py`. The successful executed output is in `replay4.txt`. No third-party Python packages, network calls, floating-point calculations, or borrowed census outputs are used by the checker.

Primary source and attribution are as in the companion `proof.md`: Adrien Washington, *The Six-Trap Conjecture*, Version1.0, https://doi.org/10.5281/zenodo.23357210 . The source repository was inspected at commit `a65d45d934bb6836981e3ccfbe28ae9a44aca365`, especially `RESEARCH_NOTE.md`, `KNOWN_RESULTS.md`, and `SIX_CYCLES.md`. Washington's recorded cycle and billion-start census are credited, but the census is not a dependency of this proof. The inspected source proves exclusion of period two, not this all-height period-four uniqueness statement. Global historical originality is not certified.
