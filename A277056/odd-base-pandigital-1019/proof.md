# Exact odd-base extension of A277056

Classical proof, independently audited. This gives previously unlisted odd-base formulas, not the solution of a recorded odd-base conjecture.

Let A(b) be the least positive k such that k R_N contains every base-b digit, including zero, for every sufficiently large N, where R_N=(b^N-1)/(b-1). The current primary page https://oeis.org/A277056 states a conjecture only for even b>4. Its definition and odd values are the targets here. The entry is by Andrey Zabolotskiy and Altug Alkan (September 26, 2016). A targeted current search found no odd-base formula or proof; this is preliminary priority screening, not a comprehensive novelty guarantee.

## The exact formulas

All digit strings below are most significant first.

* For b=4m+1, m>=1, define L_0=1, L_1=0 when m>=2, and L_j=j for 2<=j<=m-1. Put

      Q=sum_(j=0)^(m-1) [L_j b^(2m-1-2j)+(2m+1+j)b^(2m-2-2j)].
      A(b)=(b-1)Q+2m.

  Equivalently Q alternates low digits 1,0,2,3,...,m-1 with high digits 2m+1,...,3m. For m=1 this means Q=[1,3]_5 (not [1,0,3]).

* For b=4m-1, m>=1, put h=(b-1)/2 and

      Q=2+sum_(j=2)^h j b^(h+1-j),
      A(b)=(b-1)Q+1.

  Thus Q=[2,3,...,h,2]_b for h>=3, while Q=[2]_3 for h=1.

An equivalent compact closed form for b=3 (mod 4), h=(b-1)/2, is

    A(b)=(2b-1)(b^h-1)/(b-1)-b(b-3)/2.

For b=4m+1>=9, an equivalent compact formula is

    A(b)=(b^(2m)-1)(b^2+1)/(2(b^2-1))+m
         +(b-1)(b^2-1)b^(2m-3).

The boundary b=5 has A(5)=34. These follow by summing the displayed finite digit expansions. For the latter identity, the alternating digit polynomial with low entries 1,2,...,m-1 is changed by adding b^(2m-1)-b^(2m-3); equivalently the first two terms are the independently proved A277059 formula, but the present proof does not depend on that other theorem.

Examples: A(3)=5, A(5)=34, A(7)=727, A(9)=9124, A(11)=338161, A(13)=6871290, matching every odd value printed on the primary page.

## 1. Exact eventual digits and the length lower bound

Write k=(b-1)q+r with 0<=r<=b-2. If r=0,q=1, only digit b-1 occurs. For r=0,q>1, the eventual set is the digits of q-1, their b-1 complements, and b-1, because

    k R_N=(q-1)b^N+(b^N-1-(q-1)).

If r>0,q=0 only r occurs. Otherwise write q with ell digits d_i, least significant first. Put e_0=0 and

    e_(i+1)=1 iff d_i+e_i>r,
    t_i=r-d_i-e_i+b e_(i+1).

For every N>=ell+2, the exact digit set is all d_i,t_i together with r,r-e_ell. This follows from kR_N=q b^N+rR_N-q: after the ell-th subtraction column any borrow immediately resolves. In particular there are at most 2ell+2 occurrences.

For b=2h+1, any successful nonmultiple has ell>=h, since ell<=h-1 gives at most 2h<b digits. Any successful multiple must have at least h+1 digits in q-1: it needs a representative of each of the h distinct complement pairs {j,2h-j}, j=0,...,h-1, as well as the fixed middle digit h. The extra middle digit b-1 does not eliminate the j=0 requirement, since zero must also occur. Both constructions above have q-length h, so all successful multiples are strictly larger than either constructed multiplier.

## 2. Critical-length solutions with final carry zero

Suppose ell=h and e_h=0. Then exactly 2h+1=b occurrences d_i,t_i,r are available; success means they are all distinct and comprise every digit. Thus the pairs {d_i,t_i} form a perfect matching after deleting vertex r from the graph on 0,...,b-1 having an edge between distinct x,y when x+y is congruent to r or r-1 modulo b.

This graph is a single path. For r=2t the vertex order is

    t,t-1,t+1,...,t-h,t+h (mod b),

and for r=2t+1 it is

    t,t+1,t-1,...,t+h,t-h (mod b).

The displayed lists enumerate all b vertices and precisely all edges of the two reflections, with loops omitted. A path of even order has a unique perfect matching (force an endpoint pair inductively); a path of odd order has none.

Vertex r occupies position 2t if r=2t, and position 2t+1 if r=2t+1, with positions zero-based. Hence deletion permits a perfect matching exactly for even r. For r=2t, the matching consists of:

* t low pairs on vertices 0,...,r-1, each summing to r-1;
* h-t high pairs on vertices r+1,...,b-1, each summing to r+b.

These are disjoint allowed pairs covering the remaining vertices, so uniqueness proves the description. The identity d_i+t_i=r-e_i+b e_(i+1) forces low pairs to have transition 1->0 and high pairs 0->1. Since carries start and end at zero, pair types alternate high,low,...,high,low. Consequently h-t=t, or

    h=2t and r=h.

In particular final-carry-zero critical-length solutions exist only for b=1 (mod 4).

## 3. A universal remainder-one lemma

Suppose r=1, ell=h and the multiplier succeeds. If e_h=0, Section 2 already rules it out because r is odd. Thus e_h=1 and extras are 0,1. There are b+1 occurrences in total, so exactly one digit occurs twice and every other digit occurs once.

A transition 0->0 has pair {0,1}; these two extra occurrences repeat both existing extra digits, impossible. A transition 1->0 has pair {0,0}, again giving two excess zero occurrences. Therefore the first transition is 0->1 and every subsequent transition is 1->1. The first pair sums to b+1; each later pair sums to b. Including extras 0,1, the sum of all digit occurrences is

    (b+1)+(h-1)b+1=hb+2.

The sum of one copy of every digit is b(b-1)/2=hb. Hence the unique repeated digit is 2. The first pair must be {2,b-1}: digit b-1 cannot occur in any later sum-b pair because that would require another digit 1, which is not repeated. The remaining pairs are precisely

    {2,b-2}, {3,b-3}, ..., {h,h+1}.

Their orientations and order are free, since they all carry 1->1. To minimize q, orient the first pair with least-significant digit 2 and assign the smaller representatives 2,3,...,h to the more significant positions in ascending order. Thus the least q is

    Q_1=[2,3,...,h,2]_b,

with Q_1=[2]_3 when h=1. This proves both existence and exact minimization among all critical-length remainder-one solutions. The orientation of the first pair can be chosen independently of the more significant pairs, so choosing its smaller digit is valid for lexicographic minimization.

## 4. Global minimum when b=4m+1

Here h=2m. Section 2 forces r=2m for final-carry-zero solutions. Read most significant first, the pair types alternate low,high,...,low,high. High pairs have smaller representatives 2m+1,...,3m, and low pairs have smaller representatives 0,...,m-1.

The first digit cannot be zero. For m>=2 its smallest possible value is 1, using low pair {1,2m-2}; then the remaining low representatives minimize as 0,2,3,...,m-1. High representatives minimize in increasing order. For m=1, the sole low pair is {0,1}; the leading digit must be its larger representative 1. In both cases this gives exactly the Q in the theorem. Pair orientation is free and all required pairs occur, so it succeeds.

Any smaller successful nonmultiple has q<=Q, hence length exactly h and leading digit 1. If its final carry were one, the leading digit and incoming carry would force r=1. But Section 3 shows every critical-length remainder-one solution has q>=Q_1 with leading digit 2. This is impossible. All final-carry-zero competitors were already minimized above. Successful multiples are larger by Section 1. The formula is therefore the global minimum, including b=5.

## 5. Global minimum when b=4m-1

Here h is odd. The remainder-one construction Q_1 of Section 3 works. A smaller successful nonmultiple must have q<=Q_1, length h and leading digit at most 2. By Section 2 its final carry cannot be zero. For a leading digit at most 2 to produce final carry one, its remainder must be r=1 or r=2.

The r=1 solutions are already minimized by Section 3. In the r=2 case, final carry one requires the leading digit to be 2 and its incoming carry to be one. The top pair is {2,b-1} and the extras are {1,2}. Digit 2 is therefore the unique repeated digit. All remaining pairs must cover every remaining digit exactly once, including zero. But a pair containing zero must have its other digit equal to 1 or 2 (its sum is congruent to r-1 or r), and neither can occur again. This is impossible. For b=3 the only allowed positive remainder is already r=1, so the r=2 discussion is unnecessary; Q_1=2 gives k=5.

Successful multiples are again larger by Section 1. This proves the second formula for every b=3 (mod 4).

## 6. Verification, dependencies, and scope

The proof is self-contained and classical, not a Lean/kernel formalization. `check.py` uses Python >=3.8 and the standard library only. It validates the digit mechanism against literal products, path matching classification and carry counts, both constructions over a range of odd bases, and small minima by direct exhaustion and independent digit-mask dynamic programming. No data downloads or symbolic-algebra package are needed. The finite checks corroborate the analytic all-base argument, not replace it.

Together with the separate audited even-base proof and boundary values A(2)=2,A(4)=7, these formulas determine A277056 for every base b>=2. The literal primary conjecture concerned only even b>4; the present odd-base classification is an extension.
