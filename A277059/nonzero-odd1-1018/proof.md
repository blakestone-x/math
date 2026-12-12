# A277059: the b = 1 (mod 4) branch

Independently audited classical proof and exact checker. This packet does not claim the b=3 (mod 4) branch.

For b=4m+1, m>=1, the least positive multiplier k for which k(b^N-1)/(b-1) contains every nonzero base-b digit for every sufficiently large N is

    A(b)=(b^(2m)-1)(b^2+1)/(2(b^2-1))+m.

This is the literal second conjecture on https://oeis.org/A277059 (internal record https://oeis.org/A277059/internal), attributed to Andrei Zabolotskiy and Altug Alkan, September 26, 2016. This is a nonzero-digit requirement: zeros are allowed. Primary status was checked for the adjacent even-base packet; no priority beyond that preliminary search is claimed.

## 1. Exact eventual digits

Write k=(b-1)q+r with 0<=r<=b-2. If r=0 and q=1, the only digit is b-1. If r=0 and q>1, the digits are those of q-1, their b-1 complements, and b-1, by

    k R_N=(q-1)b^N+(b^N-1-(q-1)).

If r>0 and q=0, only r occurs. Otherwise write q in ell digits d_0,...,d_(ell-1), least significant first. Start e_0=0 and define

    e_(i+1)=1 iff d_i+e_i>r,
    t_i=r-d_i-e_i+b e_(i+1).

For N>=ell+2 the exact digit set consists of all d_i, all t_i, and r,r-e_ell. Indeed kR_N=q b^N+rR_N-q; above the ell-th subtraction column the borrow resolves at once. In particular at most 2ell+2 digits occur.

## 2. The critical-length matching lemma (all odd bases)

Write b=2h+1>=5. Suppose r>0 and q has ell<=h-1 digits and the product contains all 2h nonzero digits. Necessarily ell=h-1, e_ell=1 and r>=2: otherwise fewer than 2h distinct nonzero digits are available. All 2ell+2 displayed occurrences must be distinct and nonzero.

Put an edge between distinct x,y in {0,...,b-1} when x+y is congruent to r or r-1 modulo b. This graph is a single path. For r=2t its order is

    t,t-1,t+1,...,t-h,t+h  (mod b),

and for r=2t+1 it is

    t,t+1,t-1,...,t+h,t-h  (mod b).

These orders enumerate all b vertices; their consecutive edges give all the edges of the two reflections (loops omitted). Each connected path has a unique perfect matching if its order is even, and none if odd, as follows by matching an endpoint and induction.

The digit pairs {d_i,t_i} give a perfect matching after deleting {0,r-1,r}. If r=2t, these vertices occupy positions 2t-2,2t-1,2t (zero-based), leaving even components. If r=2t+1>=3, they occupy positions 2t-1,2t,2t+1, leaving an odd initial component. Thus r must be even.

For r=2t, the unique matching is explicitly:

* t-1 low pairs on vertices 1,...,r-2, each with sum r-1;
* h-t high pairs on vertices r+1,...,b-1, each with sum r+b.

These disjoint pairs cover every remaining vertex and are edges of the path, proving the description by uniqueness. A low pair must have (e_i,e_(i+1))=(1,0), and a high pair must have (e_i,e_(i+1))=(0,1), because d_i+t_i=r-e_i+b e_(i+1).

Carries start at zero and finish at one. Consequently the pair types alternate high,low,...,high, and their counts obey h-t=(t-1)+1=t. Hence

    h=2t, r=h.

This also proves that NO nonmultiple with ell<=h-1 can work when h is odd (b=3 mod 4); that is only a length obstruction, not the other branch's solution.

## 3. Lexicographic minimum when b=4m+1

Here h=2m, so the only successful short-length remainder is r=2m and ell=2m-1. The high pairs have sum 6m+1 and smaller representatives 2m+1,...,3m. The low pairs have sum 2m-1 and smaller representatives 1,...,m-1. Pair types alternate high,low,...,high also in most-significant-first order. Each pair can be oriented freely, because its sum fixes its carry transition independently of orientation.

To minimize q, choose each pair's smaller representative and put these representatives in increasing order within the high slots and within the low slots. This is forced by lexicographic minimization. Thus the unique least q of the critical length is

    Q=[2m+1,1,2m+2,2,...,3m]_b,

where there are m high slots and m-1 low slots. All pairs occur once, and the prescribed alternating carries certify that this Q succeeds. The candidate is K=(b-1)Q+2m. Explicitly

    Q=sum_(j=0)^(m-1) (2m+1+j)b^(2m-2-2j)
      +sum_(j=1)^(m-1) j b^(2m-1-2j).

Using b=4m+1 and telescoping, equivalently

    2(b^2-1)K=(b^(2m)-1)(b^2+1)+2m(b^2-1),

which gives the stated formula.

Any smaller nonmultiple has q<=Q, hence at most 2m-1 digits. Section 2 and the lexicographic argument exclude it. Any successful multiple requires q-1 to contain a representative of every one of the h-1 nontrivial complementary pairs and also the fixed middle digit h. These are h separate requirements, so q-1 has at least h digits, whereas Q has h-1 digits. Thus every successful multiple is strictly larger than K. The q=0 and r=0,q=1 exceptions plainly fail for b>=5. This proves global minimality.

## 4. Verification and scope

The smallest base is b=5 (m=1): Q=3, K=14, with the sole high pair {3,4} and extra digits {1,2}. No empty-sum issue occurs. Values at b=9 and b=13 are 3364 and 2442138.

The standalone checker uses only Python integers and the standard library. It checks actual products, all-odd-base deletion graphs, the matching pair sums, the closed formula and constructions, and exact small-base minima. Finite checks corroborate rather than replace the all-index proof. No Lean/kernel formalization is claimed. The even-base branch has a separate audited proof; the b=3 (mod 4) branch remains unproved here.
