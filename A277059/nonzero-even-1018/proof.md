# Even-base branch of OEIS A277059

Independently audited classical proof and exact checker. This settles only the even-base branch, not either odd-base conjecture.

Let R_N=(b^N-1)/(b-1), and let A(b) be the least positive integer k for which kR_N contains every nonzero base-b digit for all sufficiently large N. For every even b=2m>=2,

    A(b)=(b^m-1)/(b-1)+m-1.

The exact conjecture appears at https://oeis.org/A277059 and https://oeis.org/A277059/internal, attributed to Zabolotskiy and Alkan, September 26, 2016. Zero digits are allowed but not required; the target is to contain all digits 1,...,b-1.

## Exact digit mechanism

For k=(b-1)q+r, 0<=r<=b-2, the eventual digits are as follows.

* r=0,q=1: only b-1. For r=0,q>1: the digits of q-1, their b-1-complements, and b-1. This follows from kR_N=(q-1)b^N+(b^N-1-(q-1)).
* r>0,q=0: only r.
* r>0,q>0 of length ell, with digits d_i in least-significant-first order: start e_0=0 and put t_i=r-d_i-e_i+b e_(i+1), where e_(i+1)=1 exactly if d_i+e_i>r. For N>=ell+2, the digit set is precisely all d_i, all t_i, and r,r-e_ell. Indeed kR_N=q b^N+rR_N-q, and the subtraction borrow resolves immediately after the ell-th column.

## Multiples and candidate

For b=2 the multiplier 1 already works and is minimal. Assume b=2m>=4. Complement pairs are {j,b-1-j}, j=0,...,m-1. The extra middle digit b-1 covers the only required digit in {0,b-1}. To cover all other pairs, q-1 must contain at least one representative of each of the m-1 pairs indexed j=1,...,m-1.

The smallest such integer is s=[1,2,...,m-1]_b. A shorter integer misses a pair; lexicographic minimization chooses the smaller representative of each pair in increasing order. Thus the least successful multiple is

    k_*=(b-1)(s+1)=(b^m-1)/(b-1)+m-1.

The final equality follows by telescoping the digit sum. This construction contains all required digits.

## A path matching fact

On vertices 0,...,b-1 put an edge between distinct x,y if x+y is congruent to r or r-1 modulo b. For 1<=r<=b-2, this is a single path. If r=2t its vertex order is t,t-1,t+1,t-2,t+2,...,t-m modulo b. If r=2t+1 its order is t,t+1,t-1,t+2,t-2,...,t+m. These orders list all vertices and all possible edges.

After deleting 0 and r, the remaining graph has a perfect matching if and only if r is odd. For even r=2t, the deleted positions in the first path are 2t-1 and 2t, so an odd initial component remains. For odd r=2t+1, their positions are 2t and 2t+1, leaving only even components. In the odd case the unique matching is x -> r-x modulo b: this involution has no fixed point, and the deleted set {0,r} is one of its pairs. In particular, every edge has sum congruent to r. Since r<=b-2 is odd, r<=b-3, and there is at least one edge of sum r+b, pairing the vertices r+1,...,b-1.

Uniqueness and existence on path components follow by repeatedly matching an endpoint to its unique neighbor.

## Excluding smaller nonmultiples

Suppose 0<k<k_* and r>0. Then q<=s. If q=0 the single repdigit fails because b>=4. For q>0 its length ell is at most m-1. If ell<=m-2, at most 2ell+2<=b-2 digits occur, insufficient for the b-1 required digits. Hence ell=m-1 and, because q<=s, its leading digit is 1.

If e_ell=1, the leading digit 1 plus incoming borrow e_(ell-1)<=1 can exceed r only when r=1 and e_(ell-1)=1. The extra digits after q are then 0 and 1, and the leading q digit is also 1. Among the total 2ell+2=b digit occurrences there are a zero and a repeated one, so at most b-2 distinct nonzero digits occur. This is impossible.

If e_ell=0, there are exactly 2ell+1=b-1 available occurrences: d_i,t_i and the extra digit r. To cover all required digits, these occurrences must be precisely 1,...,b-1 with no repetitions or zeros. Therefore the pairs {d_i,t_i} give a perfect matching of the graph after deleting 0,r.

The path fact implies r is odd and every pair has sum congruent to r. But d_i+t_i=r-e_i+b e_(i+1), so every input carry e_i is zero. A high-sum pair has outgoing carry one; it cannot be followed by another column (whose input carry must be zero). It therefore must be the final column, contradicting e_ell=0. At least one such pair exists. This excludes every smaller nonmultiple and proves the theorem.

## Boundaries, verification, and attribution

The formula gives A(2)=1 and A(4)=6. There is no exclusion of b=4 in this sibling, unlike A277056. The formulas for b=4m+1 and b=4m-1 printed on A277059 remain separate open targets here.

`check.py` is a standalone standard-library checker. It checks the exact eventual digit set against direct multiplication, verifies the path-deletion classification, directly exhausts small multipliers, and independently minimizes by digit-mask dynamic programming in even bases through 18. The all-base theorem rests on the proof, not the finite checks.

Current OEIS still labels all three formulas conjectural. Targeted proof/Lean searches and a default-branch search of blakestone-x/math returned no A277059 proof. This is preliminary priority screening only. The nearby A277060 has an unrelated 2026 supercongruence proof by Andrew R. Epstein and is not being claimed as new work.
