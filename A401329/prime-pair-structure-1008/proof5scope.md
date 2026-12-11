# A401329: every exact five-cycle has three even states

**Theorem.** For T(n)=n+D(n)-D(n+1), every cycle of exact period five contains precisely three even states and two odd states.

The known cycle3286 ->4756 ->7063 ->4540 ->6571 ->3286, discovered by Adrien Washington, has this composition. This theorem does not show that it is the only five-cycle. The parity necklaces EEEOO and EEOEO remain unresolved at arbitrary heights. The Six-Trap Conjecture remains open.

## Proof and certificate

For even x and odd prime q=p(x+1), T(x)=(3/2-1/q)x-1/q. For odd x and odd prime q=p(x), T(x)=(1/2+1/q)x-1/2. Every branch is a*x-b with 0<a<=3/2 and 0<b<=1/2. Five-fold composition gives A*x-B with 0<B<=((3/2)^5-1). A periodic positive x therefore requires A>1 and x<=((3/2)^5-1)/(A-1).

An even prime-tail variable q>=p has slope interval[3/2-1/p,3/2]; an odd one has[1/2,1/2+1/p]. Fixed variables have singleton intervals. Products of endpoints cannot equal1: each factor has odd numerator and twice an odd denominator, including the infinite-prime limits3/2 and1/2. A prime-tail split into singleton p and the tail starting at the next odd prime is an exhaustive disjoint partition.

Odd states n>=3 decrease, while even states n>=4 increase. The state2 is fixed and cannot occur in an exact five-cycle. Consequently all-odd and all-even five-cycles are impossible; a nontrivial cycle has both parities. The mixed binary necklaces of length five are

    EEEEO, EEEOO, EEOEO, EEOOO, EOEOO, EOOOO.

It suffices to eliminate the first, fourth, fifth and sixth. We use the prime-tail partition and the single-tail determinant sieve described fully below.

For each box, form lower/upper slope products L,U. Discard it if U<1. If L>1 and ((3/2)^5-1)/(L-1)<=1,000,000, classify it as bounded. Otherwise, if only one prime tail remains, stop splitting and solve its linear-fractional cycle equation by signed divisor enumeration. Otherwise split the widest nonfixed slope interval, resolving ties by first index. This partition is exhaustive. Its termination for these four words is established by the complete finite traversal below; no general termination claim for this adaptive stopping rule is needed.

For the EOOOO word, the upper product (3/2)(5/6)^4=625/864<1 excludes every tuple immediately. The other words have the following exact statistics:

| Word | Visited boxes | Terminal boxes | Bounded leaves | Single-tail leaves | Maximum bound among bounded leaves |
|---|---:|---:|---:|---:|---:|
| EEEEO |9|5|4|1|28485/139|
| EEOOO |801|401|7|177|139205773/2249|
| EOEOO |803|402|7|177|139205773/2249|
| EOOOO |1|1|0|0|none|

Other leaves are discarded by U<1. No terminal box requires more than one unfixed prime in the arithmetic phase.

With only one prime q unfixed, composition is affine in its reciprocal: A(q)=A0+A1/q and B(q)=B0+B1/q. These constants are obtained exactly by formal evaluations at reciprocal0 and1. Substituting in x=B/(A-1), clearing denominators and removing a common integer factor gives, for each of the355 single-tail leaves, the cycle equation

    x=(u*q+v)/(w*q+z),

with integral coefficients after clearing denominators and removing a common factor. The limiting product argument ensures w!=0. Put K=wv-uz. Any integral solution requires wq+z to be a signed divisor of K, since w(uq+v)-u(wq+z)=K. The denominator is nonzero for a genuine cycle, as its original B is positive. If K=0 the equation makes x the constant u/w, which can be checked directly; none of the actual leaves has K=0. Enumerate every such divisor; retain integral q at least the tail lower bound and integral x>=2. Then verify the actual least prime factors, parity word, branch constraints, return in five steps, and five distinct states. This arithmetic phase examines141,960 signed divisors, with maximum absolute K335,898,423,000. It produces1035 candidate instances, including219 above1,000,000. None is an exact five-cycle in the stated boxes. No K=0 case occurs.

The remaining bounded leaves have an even initial state <=1,000,000. An independent smallest-prime-factor sieve computes the original recurrence for every even initial value in that range. The only exact five-cycle in this bounded scan is the already known cycle with minimum3286; it has three evens, so none belongs to the four excluded necklaces. The inputs to the five transitions are n0,...,n4, with n0<=1,000,000 and n4<=(3/2)^4*1,000,000=5,062,500, by T(n)<=3n/2-1. Thus the sieve limit5,062,502 covers every required n and n+1 lookup. All initial even states tested are>=4; the omitted state2 is fixed. This completes the all-height exclusion of the four necklaces and proves the theorem.

## Verification and attribution

Run `python3 check5scope.py`. It is standalone and has no imports from the other checkers or any external mathematical/computational dependencies. The standard-library checker and executed `replay5scope.txt` are the complete certificate. No floating-point decisions, network access, or prior billion-seed census are used by the checker. This is a classical computer-assisted proof, not Lean formalization.

Primary source: Adrien Washington, *The Six-Trap Conjecture*, Version1.0, https://doi.org/10.5281/zenodo.23357210 and https://github.com/adrienlwashington/six-trap-conjecture . The canonical repository head was rechecked during this extension and remains `a65d45d934bb6836981e3ccfbe28ae9a44aca365`. Its observed cycle and elementary direction results are credited. The inspected `RESEARCH_NOTE.md`, `KNOWN_RESULTS.md`, and `SIX_CYCLES.md` do not contain this all-height exact-five parity restriction. Global historical originality is not certified.
